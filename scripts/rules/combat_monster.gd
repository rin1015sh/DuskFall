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
	if e.has("charged_tiles") and not load("res://scripts/rules/monster_traits.gd").charged(m, int(e["charged_tiles"])):
		return  # 달려와 들이받았을 때만(멧돼지·코뿔소)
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
			if e.get("grapple", false):
				params["grapple"] = true  # 몸으로 붙든 것 — 붙든 이가 죽으면 풀린다(monster_traits.gd release)
			if e.has("repeat_save"):
				params["repeat_save"] = (e["repeat_save"] as Dictionary).duplicate()  # 턴 끝마다 다시 내성(on_fail_apply면 실패할 때 다음 상태로 — 굳어 감 → 석화)
			if e.has("dice"):
				params["dice"] = str(e["dice"])  # 턴 시작 피해가 상태 정의와 다를 때
			t.apply_condition(e["id"], int(e.get("turns", -1)), m, params)
		"advantage":
			var mod := {"effect": {"type": "advantage", "roll": e["roll"], "side": e["side"], "value": e["value"]}, "source": m.name}
			if e.get("consume", "") == "attacked":
				mod["consume_on_attacked"] = true
			if e.get("until", "") == "start_of_attacker_next_turn":
				mod["until_turn_start_of"] = m
			t.extra_modifiers.append(mod)
		"push":
			if e.get("toward", false):
				if not t.has_cap("push_immune"):
					preload("res://scripts/rules/spell_util.gd").pull({"world": world, "self": m}, t, world["grid"].cell_of(m), int(e.get("tiles", 1)))  # 끌어당기기
			else:
				Combat._push_up_to(world, m, t, int(e.get("tiles", 1)))  # 망치 던지기 등
		"damage":
			var r := Dice.roll(e["dice"], "몬스터 효과")
			var out := Resolver.apply_damage(t, [{"amount": r["total"], "damage_type": e["damage_type"]}], {"attacker": m})
			var by: Variant = m.get_meta("summoner") if e.has("heal_summoner") and m.has_meta("summoner") else null
			if by is Node and is_instance_valid(by):
				Resolver.heal(by, int(int(out["total"]) * float(e["heal_summoner"])), m)  # 넋 삼키기: 부른 이가 피해의 절반만큼
			if e.get("heal_self", false):
				Resolver.heal(m, int(out["total"]), "life_steal")  # 피를 빨아 제 몸을 채운다
			if e.get("reduce_hp_max", false) and int(out["total"]) > 0 and not t.dead:
				t.hp_max = maxi(t.hp_max - int(out["total"]), 0)  # 생명 흡수: 최대 HP 감소(긴 휴식까지 — 7단계)
				t.set_meta("hp_max_lost", int(t.get_meta("hp_max_lost", 0)) + int(out["total"]))
				t.hp = mini(t.hp, t.hp_max)
				if t.hp_max == 0:
					Resolver._die(t, "최대 HP 0")


static func _monster_save_action(world: Dictionary, m: Node, a: Dictionary, target: Node) -> Dictionary:
	var grid: Node = world["grid"]
	var rng: Variant = a.get("range_tiles", 1)
	var reach: int = int(rng) if typeof(rng) != TYPE_ARRAY else int(rng[0])
	if reach <= 0 and a.has("area"):
		reach = self_reach(a)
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
		if a.get("steals_name", false):
			load("res://scripts/rules/name_theft.gd").steal(world, m, target)
	return {"ok": true, "save": s}


## 사거리 0인 범위 행동(별 터짐·쏟아지는 모래): 자기 몸에서 나온다 — 닿는 거리는 범위의 크기(2026-12-25 — 전에는 적이 사거리 0 안에 있을 수 없어 한 번도 안 썼다)
static func from_self(a: Dictionary) -> bool:
	var rng: Variant = a.get("range_tiles", 1)
	return a.has("area") and (int(rng) if typeof(rng) != TYPE_ARRAY else int(rng[0])) <= 0


static func self_reach(a: Dictionary) -> int:
	return int(a["area"].get("length_tiles", a["area"].get("radius_tiles", 1)))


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
			cov = Area.cov_circle(grid, origin if from_self(a) else grid.cell_of(target), int(ar.get("radius_tiles", 1)))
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


## 몬스터가 물체를 원거리 행동으로 친다(2026-12-19 — AI가 쐐기·화약통·매단 짐을 쏜다, scripts/ai/hazards.gd).
## 행동 하나를 쓴다(여러 번 공격과 섞지 않음). 명중 = d20 + 행동 bonus ≥ 물체 AC(20은 늘 명중, 1은 늘 빗나감), 피해는 행동 첫 피해 주사위.
static func monster_attack_object(world: Dictionary, m: Node, action_id: String, cell: Vector2i) -> Dictionary:
	var MF := preload("res://scripts/rules/monster_factory.gd")
	var grid: Node = world["grid"]
	var a := MF.action(m, action_id)
	var obj: Dictionary = grid.object_at(cell)
	if a.is_empty() or obj.is_empty() or not str(a.get("kind", "")) in ["ranged", "both"]:
		return {"ok": false, "reason": "쏠 수 없다"}
	var rng: int = int(a.get("range_tiles", [6, 6])[0])
	if grid.distance(grid.cell_of(m), cell) > grid.effective_range(m, cell, rng) or not grid.has_line_of_sight(grid.cell_of(m), cell):
		return {"ok": false, "reason": "닿지 않거나 보이지 않는다"}
	if not Combat.spend(m, "action"):
		return {"ok": false, "reason": "행동이 없다"}
	var d := Dice.d20(0, "%s → 물체" % m.label())
	var total: int = int(d["natural"]) + int(a.get("bonus", 0))
	var hit: bool = d["natural"] == 20 or (d["natural"] != 1 and total >= int(obj.get("ac", 10)))
	Dice.log_text("%s → %s: %d vs AC %d → %s" % [m.label(), obj.get("id", "물체"), total, int(obj.get("ac", 10)), "명중" if hit else "빗나감"])
	if hit and world.get("surfaces") != null:
		var dm: Dictionary = a.get("damage", [{"dice": "1d6", "damage_type": "piercing"}])[0]
		world["surfaces"].tile_damage([cell], str(dm["damage_type"]), maxi(1, int(Dice.roll(str(dm["dice"]), "물체 피해")["total"])), m)
	if world.get("turns") != null:
		world["turns"].notify_hostile_action(m)
	return {"ok": true, "hit": hit}
