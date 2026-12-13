extends RefCounted
## 몬스터 행동의 명중 효과·내성 행동·범위 내성(monster_action 보조).
## combat.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Combat.

const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const CombatExtra := preload("res://scripts/rules/combat_extra.gd")


static func _monster_on_hit(world: Dictionary, m: Node, target: Node, a: Dictionary, res: Dictionary) -> void:
	if not res.get("hit", false) or target.dead:
		return
	for e: Dictionary in a.get("on_hit", []):
		_monster_effect(world, m, target, e)


## 몬스터 효과 하나(크기 제한·제외·내성 포함).
static func _monster_effect(world: Dictionary, m: Node, t: Node, e: Dictionary) -> void:
	var order := ["tiny", "small", "medium", "large", "huge", "gargantuan"]
	if e.has("max_size") and order.find(t.size) > order.find(e["max_size"]):
		return
	var ex: Dictionary = e.get("exclude", {})
	if t.creature_type in ex.get("creature_type", []) or t.species_id in ex.get("species", []):
		return
	if e.has("save"):
		var s := Resolver.saving_throw(t, e["save"]["ability"], int(e["save"]["dc"]), {"source": m,
			"against_conditions": [e.get("id", "")]})
		if s["success"]:
			return
	match e["type"]:
		"apply_condition":
			var params := {}
			if e.has("escape_dc"):
				params["escape_dc"] = int(e["escape_dc"])
			t.apply_condition(e["id"], int(e.get("turns", -1)), m, params)
		"advantage":
			var mod := {"effect": {"type": "advantage", "roll": e["roll"], "side": e["side"], "value": e["value"]}, "source": m.name}
			if e.get("consume", "") == "attacked":
				mod["consume_on_attacked"] = true
			if e.get("until", "") == "start_of_attacker_next_turn":
				mod["until_turn_start_of"] = m
			t.extra_modifiers.append(mod)
		"push":
			Combat._push_up_to(world, m, t, int(e.get("tiles", 1)))  # 망치 던지기 등
		"damage":
			var r := Dice.roll(e["dice"], "몬스터 효과")
			var out := Resolver.apply_damage(t, [{"amount": r["total"], "damage_type": e["damage_type"]}], {"attacker": m})
			if e.get("reduce_hp_max", false) and int(out["total"]) > 0 and not t.dead:
				t.hp_max = maxi(t.hp_max - int(out["total"]), 0)  # 생명 흡수: 최대 HP 감소(긴 휴식까지 — 7단계)
				t.hp = mini(t.hp, t.hp_max)
				if t.hp_max == 0:
					Resolver._die(t, "최대 HP 0")


static func _monster_save_action(world: Dictionary, m: Node, a: Dictionary, target: Node) -> Dictionary:
	var grid: Node = world["grid"]
	var rng: Variant = a.get("range_tiles", 1)
	var reach: int = int(rng) if typeof(rng) != TYPE_ARRAY else int(rng[0])
	if target == null or grid.distance_between(m, target) > reach or not grid.can_see(m, target):
		return Combat._fail("대상이 사거리 밖")
	if a.has("area"):
		return _monster_area_save(world, m, a, target)
	EventBus.on_monster_action.emit({"monster": m, "action": a, "target": target})  # 화면: 판정 전에(피해 숫자를 효과 박자에 맞추게)
	var s := Resolver.saving_throw(target, a["ability"], int(a["dc"]), {"source": m,
		"against_conditions": a.get("fail", []).filter(func(e: Dictionary) -> bool: return e["type"] == "apply_condition").map(
			func(e: Dictionary) -> String: return e["id"])})
	if not s["success"]:
		for e: Dictionary in a.get("fail", []):
			_monster_effect(world, m, target, e)
	return {"ok": true, "save": s}


static func _monster_area_save(world: Dictionary, m: Node, a: Dictionary, target: Node) -> Dictionary:
	var grid: Node = world["grid"]
	var ar: Dictionary = a["area"]
	var sz: int = grid.size_of(m)
	var cell: Vector2i = grid.cell_of(m)
	var origin := cell + Vector2i((sz - 1) / 2, (sz - 1) / 2)
	var aim := Vector2(grid.cell_of(target)) + Vector2(0.5, 0.5)
	var cov: Dictionary = {}
	match str(ar["shape"]):
		"cone":
			cov = Area.cov_cone(grid, origin, aim, int(ar["length_tiles"]))
		"line":
			cov = Area.cov_line(grid, origin, aim, int(ar["length_tiles"]), 0.5 * int(ar.get("width_tiles", 1)))
		_:
			cov = Area.cov_circle(grid, grid.cell_of(target), int(ar.get("radius_tiles", 1)))
	var cells: Array[Vector2i] = []
	var own_cells: Array[Vector2i] = grid.occupied_cells(m)
	for c: Vector2i in cov:
		if not c in own_cells:
			cells.append(c)
	var targets: Array = Area.creatures_in(grid, cells).filter(func(o: Node) -> bool: return o != m and not o.dead)
	EventBus.on_monster_action.emit({"monster": m, "action": a, "target": target, "origin": origin, "cells": cells})  # 화면: 판정 전에
	var rolled := {}
	var results := Resolver.save_effect(targets, {"ability": a["ability"], "dc": int(a["dc"])}, a.get("fail", []), a.get("success", []),
		{"source": m, "attacker": m, "rolled": rolled})
	var dtype := ""
	for e: Dictionary in a.get("fail", []):
		if e["type"] == "damage":
			dtype = str(e["damage_type"])
			break
	if dtype != "" and world.get("surfaces") != null and not cells.is_empty():
		var amount := 0
		for k: String in rolled:
			amount = maxi(amount, int(rolled[k]))
		world["surfaces"].tile_damage(cells, dtype, amount, m)
	Dice.log_text("%s %s: %d명" % [m.label(), a["name"]["ko"], targets.size()])
	return {"ok": true, "results": results, "cells": cells}
