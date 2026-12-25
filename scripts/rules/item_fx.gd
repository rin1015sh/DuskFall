extends RefCounted
## 장비 발동·장비 행동의 효과 실행(2026-12-25 — item_traits.gd·gear_actions.gd가 부른다). 아이템 이름은 적지 않는다.
## 효과 종류: damage heal temp_hp apply_condition remove_condition{ids} save{on_fail,on_success} push pull modify{effect,turns,once,attacked}
##   resource turn{key,add} surface cast{spell} swap rush(붙기) stay_up attack{unarmed} command hide summon{monster} surge(야생 마법)
##   halve{absorb}·reflect(들어온 피해 절반·쏜 공격 되돌림) souvenir(훔칠 때 쌓이는 물건) say(한마디)

const Traits := preload("res://scripts/rules/item_traits.gd")
const SIZES := ["tiny", "small", "medium", "large", "huge", "gargantuan"]


## 효과 목록을 실행한다. info.foe = 상대. to = 기본 대상.
static func run(c: Node, list: Array, info: Dictionary, to: String = "foe", item: String = "") -> void:
	for e: Dictionary in list:
		for t: Node in targets(c, str(e.get("to", to)), info):
			if str(e.get("only_type", "")) != "" and not str(t.creature_type) in str(e["only_type"]).split("|"):
				continue
			if e.has("not_type") and str(t.creature_type) in str(e["not_type"]).split("|"):
				continue
			_do(c, t, e, info, item)


static func targets(c: Node, to: String, info: Dictionary) -> Array:
	var foe: Variant = info.get("foe")
	var n := int(to.get_slice(":", 1)) if ":" in to else 0
	match to.get_slice(":", 0):
		"self":
			return [c]
		"foe":
			return [foe] if foe is Node and is_instance_valid(foe) and not foe.dead else []
	var g: Variant = Traits.world().get("grid")
	if g == null or not g.has_creature(c):
		return [c] if to.begins_with("party") else []
	var out: Array = []
	var kind := to.get_slice(":", 0)
	var mid: Node = foe if kind in ["near_foe", "all_near_foe"] and foe is Node and g.has_creature(foe) else c
	for o: Node in g.creatures():
		if o.dead or g.distance_between(mid, o) > n:
			continue
		var hostile: bool = o.is_hostile_to(c)
		var ok := false
		match kind:
			"allies":
				ok = o != c and str(o.team) == str(c.team)
			"party":
				ok = str(o.team) == str(c.team)
			"foes", "near_foe":
				ok = hostile
			"all_near_foe":
				ok = o != c
			"line":
				ok = hostile and foe is Node and _in_line(g, c, foe, o)
		if ok:
			out.append(o)
	return out


## 나에게서 상대 쪽으로 곧게 뻗은 줄(반 칸 안)에 걸친 생물인가.
static func _in_line(g: Node, c: Node, foe: Node, o: Node) -> bool:
	var a := Vector2(g.cell_of(c))
	var d := (Vector2(g.cell_of(foe)) - a).normalized()
	var v := Vector2(g.cell_of(o)) - a
	return v.dot(d) > 0.0 and absf(v.cross(d)) <= 0.6 and g.can_see(c, o)


static func expr(c: Node, dice: String) -> String:
	if not "@" in dice:
		return dice
	var s := dice.replace("@prof", str(c.proficiency_bonus)).replace("@level", str(c.level))
	for a: String in ["str", "dex", "con", "int", "wis", "cha"]:
		s = s.replace("@" + a, str(maxi(1, c.ability_mod(a))))
	return s.replace("@spell", str(maxi(1, load("res://scripts/rules/spellcasting.gd").spell_mod(c))))


static func dc_of(c: Node, v: Variant) -> int:
	if v is String:
		if v == "spell":
			return load("res://scripts/rules/spellcasting.gd").spell_dc(c)
		return 8 + c.proficiency_bonus + maxi(c.ability_mod("str"), c.ability_mod("dex"))  # "weapon"
	return int(v)


static func _roll(c: Node, e: Dictionary, why: String) -> int:
	return int(Dice.roll(expr(c, str(e["dice"])), why)["total"])


static func _do(c: Node, t: Node, e: Dictionary, info: Dictionary, item: String) -> void:
	var R: Variant = load("res://scripts/rules/resolver.gd")
	var w: Dictionary = Traits.world()
	match str(e["type"]):
		"damage":
			var dt := str(e["damage_type"])
			if dt == "weapon":
				dt = str(info.get("atk", {}).get("damage", [{"damage_type": "slashing"}])[0]["damage_type"])
			R.apply_damage(t, [{"amount": _roll(c, e, "장비"), "damage_type": dt}], {"attacker": c, "gear": true})
		"heal":
			R.heal(t, _roll(c, e, "장비"), "gear")
		"temp_hp":
			R.grant_temp_hp(t, _roll(c, e, "장비"))
		"apply_condition":
			t.apply_condition(str(e["id"]), int(e.get("turns", 0)), c)
		"remove_condition":
			for id: String in e["ids"]:
				t.remove_condition(id)
		"save":
			if t.dead:
				return
			var sv: Dictionary = R.saving_throw(t, str(e["ability"]), dc_of(c, e.get("dc", 13)), {"source": c})
			for f: Dictionary in e.get("on_success" if sv["success"] else "on_fail", []):
				_do(c, t, f, info, item)
		"push":
			if w.has("grid") and not t.dead and (not e.has("max_size") or SIZES.find(str(t.size)) <= SIZES.find(str(e["max_size"]))):
				load("res://scripts/rules/combat.gd")._push_up_to(w, c, t, int(e["tiles"]))
		"pull":
			if w.has("grid") and not t.dead and not t.has_cap("push_immune"):
				var U: Variant = load("res://scripts/rules/spell_util.gd")
				U.pull({"world": w, "self": c}, t, w["grid"].cell_of(c), int(e["tiles"]))
		"modify":
			var src := "gear:%s:%s" % [item, str(e["effect"].get("stat", e["effect"].get("roll", "")))]
			for old: Dictionary in t.extra_modifiers.duplicate():
				if str(old.get("source", "")) == src:
					t.extra_modifiers.erase(old)  # 같은 장비의 같은 효과는 다시 걸릴 뿐 겹치지 않는다
			var m := {"effect": (e["effect"] as Dictionary).duplicate(true), "source": src, "turns_left": int(e.get("turns", 1))}
			if m["effect"].has("add") and m["effect"]["add"] is String and "@" in str(m["effect"]["add"]):
				m["effect"]["add"] = int(expr(c, m["effect"]["add"]))
			if e.get("once", false):
				m["consume_on_attack"] = true
			if e.get("attacked", false):
				m["consume_on_attacked"] = true  # 이 생물을 노리는 다음 공격 하나에만
			t.extra_modifiers.append(m)
		"resource":
			var rid := str(e["resource"])
			if t.resources.has(rid):
				var r: Dictionary = t.resources[rid]
				r["current"] = mini(int(r["max"]), int(r["current"]) + (_roll(c, e, "장비") if e.has("dice") else int(e.get("amount", 1))))
		"turn":
			t.turn[str(e["key"])] = int(t.turn.get(str(e["key"]), 0)) + int(e.get("add", 1))
		"surface":
			if w.get("surfaces") != null and w["grid"].has_creature(t):
				var cells: Array = load("res://scripts/rules/area.gd").circle(w["grid"], w["grid"].cell_of(t), int(e.get("radius", 0)))
				var sopts := {"turns": int(e.get("turns", 2)), "source": c}
				if str(RulesDB.get_entry("surface", str(e["id"])).get("layer", "ground")) == "cloud":
					w["surfaces"].place_cloud(cells, str(e["id"]), sopts)
				else:
					w["surfaces"].place_surface(cells, str(e["id"]), sopts)
		"cast":
			if w.has("grid") and w["grid"].has_creature(t):
				var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
				Sp.cast(w, c, str(e["spell"]), w["grid"].cell_of(t), {"free": true, "no_slot": true, "fresh": true, "targets": [t]})
		"swap":
			if w.has("grid") and w["grid"].has_creature(t) and w["grid"].has_creature(c) and not t.dead:
				_swap(w["grid"], c, t)
		"stay_up":
			info["prevented"] = true  # 쓰러지지 않고 버틴다(사건 down)
			t.hp = maxi(1, mini(t.hp_max, _roll(c, e, "장비")))
		"rush":
			if w.has("grid"):
				rush(w["grid"], c, t)
		"halve":
			for k: String in info.get("raw", {}):
				if k in info.get("types", []):
					info["raw"][k] = int(info["raw"][k]) / 2
					if e.get("absorb", false):
						c.apply_condition("absorbed_" + k, int(e.get("turns", 10)), c)  # 흡수한 원소를 다음 근접 명중에
		"reflect":
			var parts: Array = []
			for p: Dictionary in info.get("atk", {}).get("damage", []):
				parts.append({"amount": int(Dice.roll(str(p["dice"]), "되돌림")["total"]), "damage_type": str(p["damage_type"])})
			R.apply_damage(t, parts, {"attacker": c, "gear": true})
		"hide":
			c.apply_condition("invisible", -1, "hide", {"stealth_total": 10 + int(c.skill_bonuses.get("stealth", 0)) + c.ability_mod("dex")})
		"surge":
			load("res://scripts/rules/sorcery.gd").surge(w, c)
		"summon":
			if w.has("grid") and w["grid"].has_creature(c):
				load("res://scripts/rules/effects/summon.gd")._creature({"world": w, "self": c, "aim": w["grid"].cell_of(c),
					"instance": {"id": Time.get_ticks_msec(), "targets": []}}, str(e["monster"]), false)
		"say":
			EventBus.on_bark.emit(c, (e["lines"] as Array)[Dice.die((e["lines"] as Array).size()) - 1])  # 깃든 넋의 한마디
		"souvenir":
			var it := str(e["item"])
			load("res://scripts/rules/interact.gd").gain(w, it, 1, c)
			if int(c.inventory.get(it, 0)) >= int(e["at"]):
				load("res://scripts/rules/interact.gd").give(w, it, -int(e["at"]), c)
				run(c, e["do"], info, "self", item)
		"attack":
			_free_attack(w, c, t, e)
		"command":
			_command_ally(w, c, t, e)


## 상대 곁 가장 가까운 빈칸으로 곧장 뛰어든다(이동력·기회 공격 없음). 붙었으면 true.
static func rush(g: Node, c: Node, t: Node) -> bool:
	if g.distance_between(c, t) <= 1:
		return true
	var best := Vector2i(-1, -1)
	for y in range(-1, g.size_of(t) + 1):
		for x in range(-1, g.size_of(t) + 1):
			var cell: Vector2i = g.cell_of(t) + Vector2i(x, y)
			if g.in_bounds(cell) and not g.blocks_movement(cell) and g.creature_at(cell) == null \
					and (best.x < 0 or g.distance(g.cell_of(c), cell) < g.distance(g.cell_of(c), best)):
				best = cell
	if best.x < 0 or g.size_of(c) > 1:
		return false
	g.move_creature(c, best)
	return true


static func _swap(g: Node, c: Node, t: Node) -> void:
	var a: Vector2i = g.cell_of(c)
	var b: Vector2i = g.cell_of(t)
	if int(c.get_meta("cells", 1)) != 1 or int(t.get_meta("cells", 1)) != 1:
		return
	g.remove(t)
	g.move_creature(c, b)
	g.place(t, a)


## 비용 없는 근접 공격 한 번(빗나간 공격자에게 되받아치기). e.unarmed면 맨손.
static func _free_attack(w: Dictionary, c: Node, t: Node, e: Dictionary) -> void:
	if not w.has("grid") or t.dead or not w["grid"].has_creature(t):
		return
	var C: Variant = load("res://scripts/rules/combat.gd")
	var wid: String = "unarmed" if e.get("unarmed", false) else str(c.weapon_sets.get("melee", {}).get("main", ""))
	var atk: Dictionary = C.build_weapon_attack(c, wid if wid != "" else "unarmed")
	atk["opportunity"] = true
	C._do_attack(w, c, t, atk)


## 지휘: 아군 하나가 반응으로 가장 가까운 적을 친다.
static func _command_ally(w: Dictionary, c: Node, ally: Node, e: Dictionary) -> void:
	if not w.has("grid") or ally == c or not ally.can_react():
		return
	var g: Node = w["grid"]
	var C: Variant = load("res://scripts/rules/combat.gd")
	var best: Node = null
	for o: Node in g.creatures():
		if not o.dead and o.is_hostile_to(ally) and (best == null or g.distance_between(ally, o) < g.distance_between(ally, best)):
			best = o
	if best == null or ally.weapon("main") == "":
		return
	var atk: Dictionary = C.build_weapon_attack(ally, ally.weapon("main"))
	if e.has("dice"):
		atk["damage"] = atk["damage"] + [{"dice": expr(c, str(e["dice"])), "damage_type": atk["damage"][0]["damage_type"]}]
	atk["opportunity"] = true
	var r: Dictionary = C._do_attack(w, ally, best, atk)
	if r.get("ok", false):
		ally.turn["reaction"] = int(ally.turn.get("reaction", 1)) - 1
