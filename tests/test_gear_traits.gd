extends "res://tests/test_case.gd"
## 마법 물품의 조건부 효과(2026-12-25, item_traits.gd·item_fx.gd·gear_actions.gd): 데이터가 모두 아는 말로 적혔는지,
## 사건마다 실제로 발동하는지, 벗으면 사라지는지.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Traits := preload("res://scripts/rules/item_traits.gd")
const Fx := preload("res://scripts/rules/item_fx.gd")
const Gear := preload("res://scripts/rules/gear_actions.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Features := preload("res://scripts/rules/features.gd")
const RQ := preload("res://scripts/rules/reaction_queue.gd")

const EVENTS := ["hit", "crit", "miss", "hit_taken", "missed_by", "deal", "damaged", "kill", "down", "save_ok", "save_fail", "foe_saved", "foe_failed", "heal_other", "cast",
	"inflicted", "got_condition", "incoming", "steal", "turn_start", "turn_end", "near_turn", "dash", "feature", "combat_start"]
const IF_KEYS := ["self", "foe", "kind", "types", "adv", "magic", "melee_range", "thrown", "offhand", "school", "conc", "conds", "features", "spells", "min_level", "smite", "unseen",
	"sneak", "reaction", "resource", "min_damage", "no_dis", "weapon_action", "breath", "abilities"]
const TESTS := ["bloodied", "wounded", "concentrating", "obscured", "hidden", "cond", "type", "size", "species", "cap", "crowded", "not_acted", "unarmored", "off_empty", "beast_form",
	"disguised", "temp_hp", "spell", "surface", "pact", "res", "casting", "castspell", "shillelagh", "monster", "shapechanger", "hit_foe"]
const FX := ["damage", "heal", "temp_hp", "apply_condition", "remove_condition", "save", "push", "pull", "modify", "resource", "turn", "surface", "cast", "swap", "stay_up", "rush", "halve",
	"reflect", "hide", "surge", "summon", "souvenir", "say", "attack", "command"]
const TARGETS := ["self", "foe", "allies", "party", "foes", "near_foe", "all_near_foe", "line"]


func _pc(class_id: String, items: Dictionary = {}, lv: int = 5, extra: Dictionary = {}) -> Node:
	var spec := legacy_spec(class_id, lv)
	spec.merge(extra, true)
	var r := Builder.build(spec)
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	var c: Node = own(r["creature"])
	for slot: String in items:
		c.inventory[items[slot]] = 1
		var q := Equipment.equip({}, c, items[slot], slot)
		assert_true(q["ok"], "%s 장착: %s" % [items[slot], q.get("reason", "")])
	c.active_set = "melee"
	return c


func _arena(c: Node, foe_vals: Dictionary = {}) -> Dictionary:
	var w := make_world(["...........", "...........", "...........", "...........", "..........."])
	var rq: Node = own(RQ.new())
	rq.setup(w)
	EventBus.reaction_queue = rq
	w["party"] = [c]
	w["grid"].place(c, Vector2i(3, 2))
	var foe := make_creature({"team": "enemy", "hp_max": 500, "creature_type": "humanoid"}.merged(foe_vals, true))
	foe.hp = int(foe_vals.get("hp", 500))
	w["grid"].place(foe, Vector2i(4, 2))
	w["foe"] = foe
	c.turn = {"action": 1, "bonus": 1, "reaction": 1, "attacks_left": 3, "movement": 6}
	return w


func _strike(w: Dictionary, c: Node, die: int = 19) -> Dictionary:
	Dice.force([die])  # 유리면 둘째 눈은 아무거나(높은 쪽이 남는다)
	var r := Combat.attack(w, c, w["foe"])
	Dice.clear_forced()
	return r


func _types(r: Dictionary) -> Array:
	return r.get("extra_damage", []).map(func(x: Dictionary) -> String: return str(x["damage_type"]))


# ---------------------------------------------------------------- 데이터 점검

func _known_tests(l: Array, where: String, bad: Array) -> void:
	for t: String in l:
		var k := t.trim_prefix("!").get_slice(":", 0)
		if not k in TESTS:
			bad.append("%s: 모르는 상태시험 %s" % [where, t])
		if k == "cond":
			for id: String in t.get_slice(":", 1).split("|"):
				if not RulesDB.has_entry("condition", id):
					bad.append("%s: 없는 상태 %s" % [where, id])
		if k in ["spell", "castspell"]:
			for id: String in t.get_slice(":", 1).split("|"):
				if not RulesDB.has_entry("spell", id):
					bad.append("%s: 없는 주문 %s" % [where, id])
		if k == "surface":
			for id: String in t.get_slice(":", 1).split("|"):
				if not RulesDB.has_entry("surface", id):
					bad.append("%s: 없는 표면 %s" % [where, id])


func _known_if(cond: Dictionary, where: String, bad: Array) -> void:
	for k: String in cond:
		if not k in IF_KEYS:
			bad.append("%s: 모르는 조건 %s" % [where, k])
	_known_tests(cond.get("self", []) + cond.get("foe", []), where, bad)
	for id: String in cond.get("conds", []):
		if not RulesDB.has_entry("condition", id):
			bad.append("%s: 없는 상태 %s" % [where, id])
	for id: String in cond.get("spells", []):
		if not RulesDB.has_entry("spell", id):
			bad.append("%s: 없는 주문 %s" % [where, id])


func _known_fx(list: Array, where: String, bad: Array) -> void:
	for e: Dictionary in list:
		if not str(e["type"]) in FX:
			bad.append("%s: 모르는 효과 %s" % [where, e["type"]])
		if e.has("to") and not str(e["to"]).get_slice(":", 0) in TARGETS:
			bad.append("%s: 모르는 대상 %s" % [where, e["to"]])
		if str(e["type"]) == "apply_condition" and not RulesDB.has_entry("condition", str(e["id"])):
			bad.append("%s: 없는 상태 %s" % [where, e["id"]])
		if str(e["type"]) == "cast" and not RulesDB.has_entry("spell", str(e["spell"])):
			bad.append("%s: 없는 주문 %s" % [where, e["spell"]])
		if str(e["type"]) == "summon" and not RulesDB.has_entry("monster", str(e["monster"])):
			bad.append("%s: 없는 몬스터 %s" % [where, e["monster"]])
		_known_fx(e.get("on_fail", []) + e.get("on_success", []) + e.get("do", []), where, bad)


func test_no_omitted_effects_and_all_words_known() -> void:
	var bad: Array = []
	var used := {}
	for e: Dictionary in RulesDB.entries("item"):
		var id := str(e["id"])
		if "[생략]" in str(e.get("notes_ko", "")):
			bad.append("%s: 생략 남음" % id)
		var eq0: Dictionary = e.get("equip", {})
		for eq: Dictionary in [eq0] + eq0.get("parts", []):
			var hidden: bool = eq.has("procs") or eq.has("strikes") or eq.has("impose") or eq.has("gear_aura") or eq.has("while") or eq.has("spell_rider") or eq.has("resource_bonus")
			for p: Dictionary in eq.get("procs", []):
				if not str(p["on"]) in EVENTS:
					bad.append("%s: 모르는 사건 %s" % [id, p["on"]])
				if p.has("to") and not str(p["to"]).get_slice(":", 0) in TARGETS:
					bad.append("%s: 모르는 대상 %s" % [id, p["to"]])
				if p.has("react") and not RulesDB.has_entry("weapon_action", str(p["react"])):
					bad.append("%s: 없는 반응 %s" % [id, p["react"]])
				_known_if(p.get("if", {}), id, bad)
				_known_fx(p["do"], id, bad)
			for l: Array in [eq.get("strikes", []), eq.get("on_hit", []), eq.get("on_weapon_hit", [])]:
				for s: Dictionary in l:
					_known_if(s.get("if", {}), id, bad)
			for i: Dictionary in eq.get("impose", []):
				_known_if(i, id, bad)
			for l: Array in [eq.get("modifiers", []), eq.get("reduce", []), eq.get("damage_bonus", []), eq.get("spells", [])]:
				for m: Dictionary in l:
					_known_tests(m.get("when", []), id, bad)
			_known_tests(eq.get("while", {}).get("when", []), id, bad)
			for a: String in eq.get("actions", []):
				used[a] = true
				if not RulesDB.has_entry("weapon_action", a):
					bad.append("%s: 없는 행동 %s" % [id, a])
			if hidden and eq0.get("text", []).is_empty() and eq.get("actions", []).is_empty():
				bad.append("%s: 설명 줄이 없다" % id)
	for wa: Dictionary in RulesDB.entries("weapon_action"):
		if str(wa.get("group", "")) == "gear":
			_known_fx(wa.get("do", []) + wa.get("on_hit_do", []), wa["id"], bad)
			_known_tests(wa.get("when", []), wa["id"], bad)
			if str(wa.get("kind", "")) != "passive" and not used.has(wa["id"]):
				bad.append("%s: 주는 장비가 없다" % wa["id"])
	assert_eq(bad, [], "장비 조건부 효과 데이터")


## 모든 발동·행동의 효과 묶음을 실제로 한 번씩 돌린다(뭔가 바뀌어야 한다).
func _print(c: Node, w: Dictionary) -> String:
	var s := ""
	for o: Node in [c, w["foe"]]:
		s += str([o.hp, o.temp_hp, o.conditions.map(func(x: Dictionary) -> Array: return [x["id"], x["turns_left"]]), o.extra_modifiers.size(), w["grid"].cell_of(o), o.turn, o.resources, o.inventory])
	return s + str(w["grid"].creatures().size()) + str(w["grid"].surface_id(Vector2i(4, 2))) + str(w["grid"].cloud_id(Vector2i(3, 2)))


func test_every_proc_and_action_does_something() -> void:
	var bad: Array = []
	var n := 0
	var rows: Array = []
	for e: Dictionary in RulesDB.entries("item"):
		var eq0: Dictionary = e.get("equip", {})
		for eq: Dictionary in [eq0] + eq0.get("parts", []):
			for p: Dictionary in eq.get("procs", []):
				rows.append([str(e["id"]), p["do"], str(p.get("to", "foe"))])
	for wa: Dictionary in RulesDB.entries("weapon_action"):
		if wa.has("do"):
			rows.append([str(wa["id"]), wa["do"], str(wa.get("to", "self" if str(wa.get("target", "")) == "self" else "foe"))])
	for row: Array in rows:
		if row[1].any(func(e: Dictionary) -> bool: return str(e["type"]) in ["say", "attack", "command", "surge", "cast", "souvenir", "remove_condition", "halve", "pull"]):
			continue  # 아래 개별 시험
		if row[0] == "wa_g_reel_in":
			continue  # 이미 붙어 있으면 끌 데가 없다 — test_reel_in
		var c := make_creature({"team": "party", "hp_max": 60, "abilities": {"str": 14, "dex": 14, "con": 14, "int": 14, "wis": 14, "cha": 14}})
		c.hp = 20
		c.resources["focus"] = {"current": 0, "max": 5, "recharge": "short"}
		var w := _arena(c)
		var mate := make_creature({"team": "party", "hp_max": 60})
		w["grid"].place(mate, Vector2i(3, 3))
		mate.hp = 10
		w["foe"].hp = 300
		var before := _print(c, w) + str([mate.hp, mate.temp_hp])
		var got := false
		for die: int in [1, 1, 1]:
			Dice.force([die, die, die, die, die, die])
			Fx.run(c, row[1], {"foe": w["foe"], "atk": {"damage": [{"dice": "1d6", "damage_type": "slashing"}]}}, row[2], "x")
			Dice.clear_forced()
			got = got or _print(c, w) + str([mate.hp, mate.temp_hp]) != before
		n += 1
		if not got:
			bad.append(row[0])
		cleanup_world(w)
	assert_true(n > 120, "돌린 묶음 %d" % n)
	assert_eq(bad, [], "아무 일도 하지 않는 장비 효과")


func cleanup_world(w: Dictionary) -> void:
	for o: Node in w["grid"].creatures():
		w["grid"].remove(o)


# ---------------------------------------------------------------- 사건마다 하나씩

func test_hit_procs_and_unequip() -> void:
	var c := _pc("fighter", {"head": "helm_of_battle_focus", "hands": "gloves_of_heavy_knuckles"})
	var w := _arena(c)
	assert_true(_strike(w, c)["hit"])
	assert_true(c.has_condition("arcane_acuity"), "무기 명중 → 비전 예리함")
	_strike(w, c)
	assert_eq(int(c.condition_instance("arcane_acuity")["turns_left"]), 4, "턴이 쌓인다")
	Resolver.apply_damage(c, [{"amount": 3, "damage_type": "fire"}], {"attacker": w["foe"]})
	assert_eq(int(c.condition_instance("arcane_acuity")["turns_left"]), 2, "피해를 받으면 2턴 준다")
	Equipment.unequip({}, c, "head")
	c.remove_condition("arcane_acuity")
	c.turn["attacks_left"] = 1
	_strike(w, c)
	assert_false(c.has_condition("arcane_acuity"), "벗으면 발동하지 않는다")


func test_damage_reduction_and_attackers_pay() -> void:
	var c := _pc("fighter", {"armor": "adamantine_scale_mail"})
	var w := _arena(c)
	var was: int = c.hp
	Resolver.apply_damage(c, [{"amount": 5, "damage_type": "slashing"}], {"attacker": w["foe"]})
	assert_eq(was - c.hp, 4, "받는 피해 −1")
	Dice.force([19])
	Resolver.attack(w["foe"], c, {"kind": "melee", "weapon": true, "bonus": 20, "damage": [{"dice": "1", "damage_type": "slashing"}]})
	Dice.clear_forced()
	assert_true(w["foe"].has_condition("unsteady"), "근접으로 맞힌 적이 휘청인다")


func test_conditional_modifiers() -> void:
	var c := _pc("fighter", {"hands": "gloves_of_the_cornered_beast", "feet": "boots_of_the_haughty_stride", "head": "diadem_of_majesty"})
	var w := _arena(c)
	var g2 := make_creature({"team": "enemy", "hp_max": 50})
	assert_eq(c.check_flat("cha"), 1, "매력 판정 +1")
	assert_eq(int(_strike(w, c)["mode"]), 0)
	w["grid"].place(g2, Vector2i(3, 1))
	assert_eq(int(_strike(w, c)["mode"]), 1, "적 둘에 둘러싸이면 유리")


func test_weapon_traits() -> void:
	var c := _pc("fighter", {"melee_main": "deepforged_longsword"})
	var w := _arena(c)
	w["foe"].damage_resistances.append("slashing")
	var was: int = w["foe"].hp
	Dice.force([15, 8])
	Combat.attack(w, c, w["foe"])
	Dice.clear_forced()
	assert_true(was - w["foe"].hp >= 8, "베기 저항을 무시한다: %d" % (was - w["foe"].hp))
	var tw := _pc("fighter", {"melee_main": "titanfeller_greatsword"})
	var plain := _pc("fighter", {"melee_main": "greatsword"})
	var a := Combat.build_weapon_attack(tw, "titanfeller_greatsword")
	var b := Combat.build_weapon_attack(plain, "greatsword")
	assert_true(str(a["damage"]) != str(b["damage"]), "근력 두 배")
	var xb := _pc("ranger", {"ranged_main": "unerring_hand_crossbow"})
	assert_eq(str(Combat.build_weapon_attack(xb, "unerring_hand_crossbow")["damage"][0]["damage_type"]), "force", "역장 피해")


func test_foe_conditions_on_strikes() -> void:
	var c := _pc("fighter", {"melee_main": "sunflare_rapier"})
	var w := _arena(c, {"creature_type": "undead"})
	assert_eq(int(_strike(w, c)["mode"]), 1, "언데드에게 유리")
	var v := _pc("fighter", {"melee_main": "verdict_warhammer"})
	var w2 := _arena(v, {"creature_type": "undead"})
	assert_true("bludgeoning" in _types(_strike(w2, v)), "언데드 +1d6")
	var w3 := _arena(v)
	assert_false("bludgeoning" in _types(_strike(w3, v)), "사람에게는 없다")


func test_crit_kill_and_scarlet_stacks() -> void:
	var c := _pc("rogue", {"melee_main": "scarlet_requiem_dagger"})
	for want: String in ["scarlet_1", "scarlet_2", "scarlet_3", "scarlet_3"]:
		var w := _arena(c, {"hp": 1})
		assert_true(_strike(w, c)["hit"])
		assert_true(w["foe"].dead or w["foe"].hp <= 0, "죽었다")
		assert_true(c.has_condition(want), "처치 → %s" % want)
		cleanup_world(w)
	assert_eq(c.conditions.filter(func(x: Dictionary) -> bool: return str(x["id"]).begins_with("scarlet_")).size(), 1, "하나만 남는다")
	var w4 := _arena(c)
	assert_eq(Actions.unavailable(w4, c, "wa_g_scarlet_feast"), "")
	var r := Gear.use(w4, c, "wa_g_scarlet_feast", RulesDB.get_entry("weapon_action", "wa_g_scarlet_feast"), null)
	assert_true(r["ok"], str(r))
	assert_eq(int(c.temp_hp), 15)
	assert_false(c.has_condition("scarlet_3"))
	var v := _pc("fighter", {"melee_main": "cruel_battleaxe"})
	var w5 := _arena(v)
	var was: int = w5["foe"].hp
	Dice.force([20, 1, 1])
	Combat.attack(w5, v, w5["foe"])
	Dice.clear_forced()
	assert_true(was - w5["foe"].hp >= 9 + v.ability_mod("str"), "치명타 +7")


func test_down_stays_up_once() -> void:
	var c := _pc("cleric", {"melee_main": "dawnblood_mace"})
	var w := _arena(c)
	Resolver.apply_damage(c, [{"amount": c.hp + 2, "damage_type": "fire"}], {"attacker": w["foe"]})
	assert_true(c.hp > 0, "버틴다")
	Resolver.apply_damage(c, [{"amount": c.hp + 2, "damage_type": "fire"}], {"attacker": w["foe"]})
	assert_true(c.hp <= 0, "긴 휴식마다 한 번뿐")


func test_absorb_and_saves_and_spells() -> void:
	var c := _pc("wizard", {"cloak": "spellthread_cloak", "armor": "robe_of_woven_arcana"})
	var w := _arena(c)
	var was: int = c.hp
	Resolver.apply_damage(c, [{"amount": 10, "damage_type": "fire"}], {"attacker": w["foe"]})
	assert_eq(was - c.hp, 5, "원소 흡수: 절반")
	assert_true(c.has_condition("absorbed_fire"))
	was = c.hp
	Resolver.apply_damage(c, [{"amount": 10, "damage_type": "fire"}], {"attacker": w["foe"]})
	assert_eq(was - c.hp, 10, "짧은 휴식마다 한 번")
	was = c.hp
	Dice.force([20])
	Resolver.saving_throw(c, "dex", 10, {"source": w["foe"], "magic": true})
	Dice.clear_forced()
	assert_true(c.hp > was, "주문 내성 성공 → 회복")


func test_cast_and_free_slot() -> void:
	var c := _pc("wizard", {"feet": "boots_of_the_vital_current", "melee_main": "staff_of_arcane_might"})
	var w := _arena(c)
	c.spells.append("bless")
	var slots: int = c.resource("spell_slot_1")
	assert_true(Gear.use(w, c, "wa_g_arcane_battery", RulesDB.get_entry("weapon_action", "wa_g_arcane_battery"), null)["ok"])
	assert_true(c.has_condition("arcane_battery"))
	var r := Spellcasting.cast(w, c, "bless", Vector2i(3, 2), {"targets": [c]})
	assert_true(r.get("ok", false), str(r))
	assert_eq(c.resource("spell_slot_1"), slots, "슬롯이 들지 않았다")
	assert_false(c.has_condition("arcane_battery"), "하나 쓰면 사라진다")
	assert_eq(int(c.temp_hp), 8, "집중 주문 → 임시 체력 8")


func test_silenced_blocks_verbal() -> void:
	var c := _pc("wizard")
	var w := _arena(c)
	c.apply_condition("silenced", 2, null)
	assert_true(Spellcasting.cast(w, c, "magic_missile", Vector2i(4, 2), {"targets": [w["foe"]]}).get("ok", false) == false, "음성 주문은 막힌다")


func test_wild_shape_and_features() -> void:
	var c := _pc("druid", {"armor": "moonbather_leather", "head": "wildgrowth_hat"})
	var plain := _pc("druid")
	assert_eq(int(c.resources["wild_shape"]["max"]), int(plain.resources["wild_shape"]["max"]) + 1, "야생 형상 +1")
	var w := _arena(c)
	var fid := ""
	for f: String in c.feature_data:
		if f in ["wild_shape", "combat_wild_shape"] and c.feature_data[f].has("script"):
			fid = f
	var r := Features.use(w, c, fid, null, {"form": "wolf"})
	assert_true(r.get("ok", false), "%s %s" % [fid, r])
	assert_true(c.temp_hp >= 22, "임시 체력 22: %d" % c.temp_hp)
	var b := _pc("barbarian", {"head": "spined_bone_helm"})
	var w2 := _arena(b)
	var was: int = w2["foe"].hp
	Dice.force([1, 1, 1, 1])
	assert_true(Features.use(w2, b, "rage").get("ok", false))
	Dice.clear_forced()
	assert_true(w2["foe"].hp < was, "격노 → 둘레 정신 피해")


func test_reactions_shield_bash_and_reflect() -> void:
	var c := _pc("fighter", {"melee_main": "longsword", "melee_off": "walking_bastion"})
	assert_true("wa_g_rebuke" in c.known_reactions, "반응 목록에 뜬다")
	assert_true(str(Actions.reaction_name(c, "wa_g_rebuke")["ko"]).contains("응징"))
	var w := _arena(c)
	var was: int = w["foe"].hp
	Dice.force([19])
	Resolver.attack(w["foe"], c, {"kind": "melee", "weapon": true, "bonus": 20, "damage": [{"dice": "1", "damage_type": "slashing"}]})
	Dice.clear_forced()
	assert_true(w["foe"].hp < was, "역장 2d4")
	assert_eq(int(c.turn["reaction"]), 0, "반응을 썼다")
	c.apply_condition("mirror_shell", 2, c)
	was = c.hp
	var foe_was: int = w["foe"].hp
	Dice.force([19, 6])
	var r := Resolver.attack(w["foe"], c, {"kind": "ranged", "weapon": true, "bonus": 20, "damage": [{"dice": "1d8", "damage_type": "piercing"}]})
	Dice.clear_forced()
	assert_false(r["hit"], "되돌아갔다")
	assert_eq(c.hp, was)
	assert_true(w["foe"].hp < foe_was, "쏜 이가 맞는다")


func test_turn_events_and_rupture() -> void:
	var c := _pc("fighter", {"head": "helm_of_the_old_hero", "melee_main": "ravening_broken_flail"})
	var w := _arena(c)
	c.hp = 10
	Traits.on_turn_start(c)
	assert_eq(c.hp, 12, "턴 시작 회복 2")
	Traits.fire("turn_end", c)
	assert_true(c.hp < 12, "못 맞히면 광기")
	var hp: int = w["foe"].hp
	w["foe"].apply_condition("ruptured", 3, c)
	w["foe"].turn = {"movement": 6}
	c.turn["reaction"] = 0  # 기회 공격이 섞이지 않게
	Combat.move(w, w["foe"], Vector2i(6, 2))
	assert_eq(hp - w["foe"].hp, 4, "두 칸 = 관통 4")


func test_auras_spells_when_and_caps() -> void:
	var c := _pc("rogue", {"armor": "bloodletter_studded_leather", "feet": "boots_of_the_veiled_step", "amulet": "mindspark_pendant"})
	var w := _arena(c)
	assert_true("piercing" in Traits.aura_types(w["foe"], "vulnerable"), "관통 취약 오라")
	assert_eq(Spellcasting.innate_left(c, "misty_step"), 0, "밝은 곳에서는 못 쓴다")
	w["surfaces"].place_cloud([Vector2i(3, 2)], "fog", {"turns": 5})
	assert_eq(Spellcasting.innate_left(c, "misty_step"), 1, "가려지면 쓴다")
	assert_true(c.has_cap("extra_dart"))
	var before: int = c.resource("innate_magic_missile")
	assert_eq(before, 1)
	var log_n: int = w["foe"].hp
	Dice.force([1, 1, 1, 1, 1, 1])
	var r := Spellcasting.cast(w, c, "magic_missile", Vector2i(4, 2), {"targets": [w["foe"]]})
	Dice.clear_forced()
	assert_true(r.get("ok", false), str(r))
	assert_eq(log_n - w["foe"].hp, 8, "다트 넷 × (1+1)")


func test_reel_in() -> void:
	var c := _pc("fighter", {"ranged_main": "infernal_engine_arbalest"})
	c.active_set = "ranged"
	var w := _arena(c)
	w["grid"].remove(w["foe"])
	w["grid"].place(w["foe"], Vector2i(10, 2))
	Dice.force([1])
	assert_true(Actions.execute(w, c, "wa_g_reel_in", Vector2i(10, 2)).get("ok", false))
	Dice.clear_forced()
	assert_true(w["grid"].distance_between(c, w["foe"]) <= 2, "끌려온다")


func test_gear_actions_all_usable() -> void:
	var bad: Array = []
	for wa: Dictionary in RulesDB.entries("weapon_action"):
		if str(wa.get("group", "")) != "gear" or str(wa.get("kind", "")) == "passive":
			continue
		var item := ""
		for e: Dictionary in RulesDB.entries("item"):
			if wa["id"] in e.get("equip", {}).get("actions", []):
				item = str(e["id"])
				break
		var cid := "monk" if "res:focus" in wa.get("when", []) else ("fighter" if str(wa.get("weapon_kind", "")) != "" else "cleric")
		var c := _pc(cid, {Equipment.slots_for(item)[0]: item})
		if str(wa.get("weapon_kind", "")) == "ranged" or str(Equipment.slots_for(item)[0]) == "ranged_main":
			c.active_set = "ranged"
		var w := _arena(c)
		if str(wa.get("weapon_kind", "")) == "ranged":
			w["grid"].remove(w["foe"])
			w["grid"].place(w["foe"], Vector2i(7, 2))
		if "cond:symbiotic_entity" in wa.get("when", []):
			c.apply_condition("symbiotic_entity", 10, c)
		if "cond:scarlet_3" in wa.get("when", []):
			c.apply_condition("scarlet_3", -1, c)
		var mate := make_creature({"team": "party", "hp_max": 60, "weapons": ["dagger"]})
		w["grid"].place(mate, Vector2i(3, 3))
		mate.turn = {"reaction": 1}
		var cell: Vector2i = w["grid"].cell_of(w["foe"])
		if str(wa.get("target", "")) == "self":
			cell = Vector2i(3, 2)
		elif str(wa.get("target", "")) == "ally":
			cell = Vector2i(3, 3)
		var pv: Dictionary = Actions.preview(w, c, str(wa["id"]), cell)
		if not pv.get("valid", false):
			bad.append("%s(%s) 미리보기: %s" % [wa["id"], item, pv.get("lines", [])])
			continue
		var r: Dictionary = Actions.execute(w, c, str(wa["id"]), cell)
		if not r.get("ok", false):
			bad.append("%s(%s): %s" % [wa["id"], item, r])
		cleanup_world(w)
	assert_eq(bad, [], "쓸 수 없는 장비 행동")


func test_base_weapon_actions_inherited() -> void:
	for id: String in ["wailing_longsword", "bonecrusher_maul", "zealots_warhammer", "lilting_rapier", "colossus_greatsword", "gloomgrip_shortsword", "skullbore_shortsword", "ponderous_greataxe"]:
		var c := _pc("fighter", {"melee_main": id})
		var base := _pc("fighter", {"melee_main": Equipment.base_of(id)})
		var got := Actions.weapon_actions_for(c)
		assert_true(got.size() > 0, "%s 무기 동작 있음" % id)
		assert_eq(got, Actions.weapon_actions_for(base), "%s 무기 동작" % id)
