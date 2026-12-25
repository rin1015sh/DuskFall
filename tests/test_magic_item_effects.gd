extends "res://tests/test_case.gd"
## 모든 마법 물품의 착용 효과가 실제로 붙는지(2026-12-08, BG3 아이템 3단계 점검):
## 데이터 equip 키마다 장착 전후 값을 견주고(능력치·기술·내성·속도·주문 DC/명중·저항·면역·암시야·주문·태그),
## 명중 효과는 강제 명중으로 추가 피해·상태가 붙는지, 벗으면 모두 처음으로 돌아오는지 본다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const ABIS := ["str", "dex", "con", "int", "wis", "cha"]


func _pc(class_id: String) -> Node:
	var r := Builder.build(legacy_spec(class_id, 5))
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	return own(r["creature"])


func _snap(c: Node) -> Dictionary:
	var s := {"abilities": c.abilities.duplicate(), "skills": c.skill_bonuses.duplicate(), "speed": c.speed(), "ac": c.ac(),
		"res": c.damage_resistances.duplicate(), "imm": c.damage_immunities.duplicate(), "cimm": c.condition_immunities.duplicate(),
		"dv": c.darkvision_tiles, "saveprof": c.save_proficiencies.duplicate(), "spells": c.spells.duplicate(), "caps": c.caps.duplicate(),
		"sadv": c.save_advantage_vs.duplicate(), "wprof": c.weapon_proficiencies.duplicate(), "res_keys": c.resources.keys(),
		"dc": Spellcasting.spell_dc(c) if c.spellcasting_ability != "" else 0,
		"sa": Spellcasting.spell_attack_bonus(c) if c.spellcasting_ability != "" else 0, "mods": c.extra_modifiers.size()}
	for a: String in ABIS:
		s["save_" + a] = c.save_bonus(a)
	return s


func _mod(score: int) -> int:
	return floori((score - 10) / 2.0)


## 장착된 상태에서 데이터대로 붙었는지. 틀린 점을 글로 돌려준다.
func _check(e: Dictionary, c: Node, b: Dictionary, a: Dictionary) -> Array:
	var bad: Array = []
	var eq: Dictionary = e.get("equip", {})
	var gr: Dictionary = eq.get("grants", {})
	var mods: Array = eq.get("modifiers", []).filter(func(m: Dictionary) -> bool: return not m.has("when"))  # 조건부는 test_gear_traits.gd
	for ab: String in eq.get("ability_bonus", {}):
		var want := mini(maxi(int(b["abilities"][ab]), int(eq.get("ability_min", {}).get(ab, 0))) + int(eq["ability_bonus"][ab]), 30)
		if eq.get("ability_cap", {}).has(ab):
			want = maxi(int(b["abilities"][ab]), mini(want, int(eq["ability_cap"][ab])))
		if int(a["abilities"][ab]) != want:
			bad.append("능력치 %s %d ≠ %d" % [ab, a["abilities"][ab], want])
	for ab: String in eq.get("ability_min", {}):
		if int(a["abilities"][ab]) < int(eq["ability_min"][ab]):
			bad.append("능력치 하한 %s" % ab)
	for sk: String in eq.get("skill_bonus", {}):
		var dmod := 0  # 기술 보너스는 능력치 수정치를 따로 더하지 않는다(skill_bonuses는 숙련·장비 몫만)
		if int(a["skills"].get(sk, 0)) - int(b["skills"].get(sk, 0)) != int(eq["skill_bonus"][sk]) + dmod and not sk in gr.get("skills", []):
			bad.append("기술 %s" % sk)
	for ab: String in ABIS:
		var want := int(eq.get("saves", 0)) + _mod(int(a["abilities"][ab])) - _mod(int(b["abilities"][ab]))
		for m: Dictionary in mods:
			if str(m.get("stat", "")) == "saving_throw_flat" and str(m.get("ability", ab)) == ab:
				want += int(m["add"])
		if ab in gr.get("save_proficiencies", []) and not ab in b["saveprof"]:
			want += c.proficiency_bonus
		if int(a["save_" + ab]) - int(b["save_" + ab]) != want:
			bad.append("내성 %s %+d ≠ %+d" % [ab, int(a["save_" + ab]) - int(b["save_" + ab]), want])
	if not Equipment.kind_of(e["id"]) in ["armor", "shield"]:  # 갑옷은 근력 모자람 감속이 섞인다
		var sp := int(gr.get("speed_tiles", 0))
		for m: Dictionary in mods:
			if str(m.get("stat", "")) == "speed_tiles" and (m.get("add") is int or m.get("add") is float):
				sp += int(m["add"])
		if int(a["speed"]) - int(b["speed"]) != sp:
			bad.append("속도 %+d ≠ %+d" % [int(a["speed"]) - int(b["speed"]), sp])
		if Equipment.kind_of(e["id"]) != "weapon" and int(a["ac"]) - int(b["ac"]) != int(eq.get("ac", 0)) and not eq.has("requires") \
				and a["abilities"]["dex"] == b["abilities"]["dex"]:  # 민첩이 바뀌면 방어도도 따라 바뀐다
			bad.append("방어도")
	if c.spellcasting_ability != "" and not eq.has("ability_bonus") and not eq.has("ability_min"):
		var dc := 0
		var sa := 0
		for m: Dictionary in mods:
			dc += int(m["add"]) if str(m.get("stat", "")) == "spell_dc" else 0
			sa += int(m["add"]) if str(m.get("stat", "")) == "spell_attack" else 0
		if int(a["dc"]) - int(b["dc"]) != dc:
			bad.append("주문 DC")
		if int(a["sa"]) - int(b["sa"]) != sa:
			bad.append("주문 명중")
	for k: Array in [["resistances", "res"], ["damage_immunities", "imm"], ["condition_immunities", "cimm"], ["save_advantage_vs", "sadv"], ["caps", "caps"]]:
		for v: String in gr.get(k[0], []):
			if not v in a[k[1]]:
				bad.append("%s %s" % [k[0], v])
	for m: Dictionary in mods:
		if str(m.get("stat", "")) == "damage_resistance":
			for d: String in m.get("damage_types", []):
				if not c.extra_modifiers.any(func(x: Dictionary) -> bool: return x["effect"] == m):
					bad.append("저항 수정치 %s" % d)
	for cap: String in eq.get("caps", []):
		if not c.has_cap(cap):
			bad.append("태그 %s" % cap)
	if int(gr.get("darkvision_tiles", 0)) > 0 and int(a["dv"]) < int(gr["darkvision_tiles"]):
		bad.append("암시야")
	for sid: String in gr.get("at_will", []) + gr.get("innate_spells", []):
		if not sid in a["spells"]:
			bad.append("주문 %s" % sid)
	for sp: Dictionary in eq.get("spells", []):
		var sid := str(sp["id"])
		if not sid in a["spells"] or not c.resources.has("innate_" + sid) or str(c.resources["innate_" + sid]["recharge"]) != str(sp.get("recharge", "long")):
			bad.append("주는 주문 %s" % sid)
	for sk: String in gr.get("skills", []):
		if int(a["skills"].get(sk, 0)) < c.proficiency_bonus:
			bad.append("기술 숙련 %s" % sk)
	if not mods.is_empty() or not eq.get("advantage", []).is_empty():
		if int(a["mods"]) - int(b["mods"]) < mods.size() + eq.get("advantage", []).size():
			bad.append("수정치가 붙지 않음")
	return bad


## 명중 효과: 강제 명중 한 번에 데이터의 추가 피해·상태가 붙는가(only가 맞는 공격으로).
func _check_hits(e: Dictionary, c: Node) -> Array:
	var eq: Dictionary = e.get("equip", {})
	var list: Array = (eq.get("on_hit", []) + eq.get("on_weapon_hit", [])).filter(func(h: Dictionary) -> bool: return not h.has("if"))
	if list.is_empty():
		return []
	var bad: Array = []
	var onlys := {}
	for h: Dictionary in list:
		onlys[str(h.get("only", ""))] = true
	for only: String in onlys:
		var keep: Dictionary = c.weapon_sets.duplicate(true)
		var keep_set: String = c.active_set
		if only == "unarmed":
			c.weapon_sets["melee"]["main"] = ""
			c.active_set = "melee"
		elif only == "ranged" or (eq.has("on_hit") and Combat.is_ranged_weapon(Combat.weapon_data(e["id"]))):
			if str(c.weapon_sets["ranged"]["main"]) == "":
				c.weapon_sets["ranged"]["main"] = "shortbow"
			c.active_set = "ranged"
		else:
			c.active_set = "melee"
			if str(c.weapon_sets["melee"]["main"]) == "":
				c.weapon_sets["melee"]["main"] = "dagger"
		var w := make_world([".....", ".....", "....."])
		w["grid"].place(c, Vector2i(0, 1))
		var g := make_creature({"team": "enemy", "hp_max": 500, "creature_type": "humanoid"})
		w["grid"].place(g, Vector2i(1, 1) if c.active_set == "melee" else Vector2i(4, 1))
		c.turn = {"action": true, "attacks_left": 1}
		Dice.force([19])
		var r := Combat.attack(w, c, g)
		Dice.clear_forced()
		if not r.get("hit", false):
			bad.append("명중 안 됨(%s): %s" % [only, r.get("reason", "")])
		else:
			for h: Dictionary in list:
				if str(h.get("only", "")) != only:
					continue
				match str(h["type"]):
					"damage":
						if not r.get("extra_damage", []).any(func(x: Dictionary) -> bool: return x["damage_type"] == h["damage_type"]):
							bad.append("추가 피해 %s(%s)" % [h["damage_type"], only])
					"apply_condition":
						if not g.has_condition(str(h["id"])) and not str(h["id"]) in g.condition_immunities:
							bad.append("상태 %s" % h["id"])
		w["grid"].remove(c)
		c.weapon_sets = keep
		c.active_set = keep_set
	return bad


func test_every_magic_item_effect_applies() -> void:
	var pcs: Array = []
	for cid: String in ["fighter", "wizard", "cleric", "rogue", "monk", "barbarian", "paladin", "ranger", "druid", "bard", "sorcerer", "warlock"]:
		if RulesDB.ids("class").has(cid):
			pcs.append(_pc(cid))
	var problems: Array = []
	var checked := 0
	for e: Dictionary in RulesDB.entries("item"):
		if e.get("category", "") != "magic":
			continue
		for c: Node in pcs:
			var before := _snap(c)
			var worn: Dictionary = c.equipment.duplicate()
			c.inventory[e["id"]] = 1
			var r := Equipment.equip({}, c, e["id"])
			if not r.get("ok", false):
				c.inventory.erase(e["id"])
				continue
			checked += 1
			var bad := _check(e, c, before, _snap(c))
			bad.append_array(_check_hits(e, c))
			Equipment.unequip({}, c, r["slot"])
			c.inventory.erase(e["id"])
			for sl: String in worn:  # 갈아입혀 빠진 원래 장비(갑옷·두손 무기에 밀린 방패)를 되돌린다
				if c.equipment.get(sl, "") != worn[sl] and int(c.inventory.get(worn[sl], 0)) > 0:
					Equipment.equip({}, c, worn[sl])  # 밀린 장비는 소지품에 돌아와 있다
			c.extra_modifiers = c.extra_modifiers.filter(func(m: Dictionary) -> bool: return not str(m.get("source", "")).begins_with("gear:"))  # 몇 턴짜리 발동 효과는 벗어도 턴이 다해야 풀린다
			for cd: Dictionary in c.conditions.duplicate():
				if cd.get("turns_left", -1) > 0:
					c.remove_condition(str(cd["id"]))
			var after := _snap(c)
			for k: String in before:
				if str(before[k]) != str(after[k]):
					bad.append("벗어도 남음: %s" % k)
			if not bad.is_empty():
				problems.append("%s (%s): %s" % [e["id"], c.class_id, ", ".join(bad)])
			break
	assert_true(checked > 400, "점검한 물품 %d" % checked)
	assert_eq(problems, [], "효과가 데이터대로 붙지 않은 마법 물품")
