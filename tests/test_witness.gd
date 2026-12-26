extends "res://tests/test_case.gd"
## 목격과 전투 시작(witness.gd, 2026-12-26): 들키지 않은 공격은 전투를 열지 않고, 본 사람이 있으면 연다. 시체를 보면 찾아다닌다.

const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const Witness := preload("res://scripts/rules/witness.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


## p는 (0,0), a는 (1,0). 둘 다 방 하나 안. facing_b = 둘째 사람이 보는 쪽
func _room(team: String, faction: String, a_hp: int, facing_b: Vector2i, b_at := Vector2i(6, 0)) -> Dictionary:
	var w := make_world(["............", "............"])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.add_zone(c, "room")
	var p := make_creature({"team": "party", "name": "Hero"})
	p.is_player_character = true
	var a := make_creature({"team": team, "faction": faction, "hp_max": a_hp, "ac_base": 1, "name": "Aaa"})
	var b := make_creature({"team": team, "faction": faction, "hp_max": 30, "name": "Bbb"})
	a.creature_type = "humanoid"
	a.facing = Vector2i(1, 0)
	b.facing = facing_b
	g.place(p, Vector2i(0, 0))
	g.place(a, Vector2i(1, 0))
	g.place(b, b_at)
	w["party"] = [p]
	EventBus.reaction_queue.world = w if EventBus.reaction_queue != null else {}
	own(ExplorationScript.new().setup(w, [p]))
	return {"w": w, "g": g, "p": p, "a": a, "b": b}


func _hit(r: Dictionary, dice: Array) -> Dictionary:
	Dice.clear_forced()
	Dice.force(dice.slice(0, 1))  # 명중 굴림만 정한다
	return Actions.execute(r["w"], r["p"], "attack", Vector2i(1, 0), true)


func test_unseen_kill_opens_no_combat() -> void:
	var r := _room("enemy", "gang", 1, Vector2i(1, 0), Vector2i(11, 0))  # 등 돌리고 시야 거리 밖
	_hit(r, [15, 4])
	assert_true(r["a"].dead)
	assert_false(r["w"]["turns"].in_combat, "본 사람이 없으면 전투가 없다")
	assert_true(r["a"].has_meta("slain"))
	assert_true(r["a"].get_meta("xp_given", false), "몰래 쓰러뜨려도 경험치는 받는다")


func test_watched_kill_opens_combat() -> void:
	var r := _room("enemy", "gang", 1, Vector2i(-1, 0), Vector2i(6, 0))
	r["b"].awareness.clear()
	_hit(r, [15, 4])
	assert_true(r["a"].dead and r["w"]["turns"].in_combat, "보고 있던 사람이 있으면 전투")


func test_melee_survivor_opens_combat() -> void:
	var r := _room("enemy", "gang", 30, Vector2i(1, 0), Vector2i(11, 0))
	_hit(r, [15, 4])
	assert_true(r["w"]["turns"].in_combat, "바로 옆에서 맞고 살아남으면 전투")


## 볼 수 있는 자리에 등을 돌린 사람이 있으면 은신(불리) 대 지각으로 갈린다
func test_stealth_contest_decides() -> void:
	var r := _room("enemy", "gang", 1, Vector2i(1, 0), Vector2i(5, 0))
	var t: Node = r["a"]
	Resolver.apply_damage(t, [{"amount": 9, "damage_type": "slashing"}], {"attacker": r["p"]})
	Dice.force([1, 20, 20])  # 지각 1, 은신 둘 다 20
	assert_eq(Witness.strike(r["w"], r["p"], t), "unseen")
	assert_eq(r["b"].awareness[r["p"]]["state"], "searching", "들키지 않아도 찾아다닌다")
	var r2 := _room("enemy", "gang", 1, Vector2i(1, 0), Vector2i(5, 0))
	Resolver.apply_damage(r2["a"], [{"amount": 9, "damage_type": "slashing"}], {"attacker": r2["p"]})
	Dice.force([20, 1, 1])
	assert_eq(Witness.strike(r2["w"], r2["p"], r2["a"]), "combat")
	assert_true(r2["w"]["turns"].in_combat)


## 중립: 들키지 않으면 무리가 돌아서지 않고, 들키면 돌아선다
func test_neutral_group_turns_only_when_seen() -> void:
	var r := _room("neutral", "mill_folk", 1, Vector2i(1, 0), Vector2i(11, 0))
	_hit(r, [15, 4])
	assert_true(r["a"].dead)
	assert_eq(r["b"].team, "neutral", "모르는 일로 적이 되지 않는다")
	assert_false(r["w"]["turns"].in_combat)
	var r2 := _room("neutral", "mill_folk", 1, Vector2i(-1, 0), Vector2i(6, 0))
	_hit(r2, [15, 4])
	assert_eq(r2["b"].team, "enemy")
	assert_true(r2["w"]["turns"].in_combat)


## 시체를 본 이웃은 살피다가, 파티가 보이면 추궁한다. 치워 두면 아무 일도 없다
func test_body_found_leads_to_questions() -> void:
	var r := _room("neutral", "mill_folk", 1, Vector2i(1, 0), Vector2i(11, 0))
	_hit(r, [15, 4])
	r["b"].facing = Vector2i(-1, 0)
	r["g"].move_creature(r["b"], Vector2i(7, 0))
	r["p"].sneaking = true
	r["g"].move_creature(r["p"], Vector2i(0, 1))
	r["w"].erase("pending_dialogue")
	Witness._find_bodies(r["w"])
	assert_true(r["a"].has_meta("body_found") and r["b"].has_meta("inquest"), "시체를 보면 살피러 간다")
	r["p"].sneaking = false
	Witness._inquests(r["w"])
	assert_eq(str(r["w"].get("pending_dialogue", {}).get("id", "")), "law_body")
	var r2 := _room("neutral", "mill_folk", 1, Vector2i(1, 0), Vector2i(11, 0))
	_hit(r2, [15, 4])
	assert_true(Interact.pick_up_corpse(r2["w"], r2["p"], r2["a"])["ok"])
	r2["b"].facing = Vector2i(-1, 0)
	Witness.tick(r2["w"])
	assert_false(r2["b"].has_meta("inquest"), "시체를 치우면 발견되지 않는다")


func test_inquest_ends() -> void:
	var r := _room("neutral", "mill_folk", 30, Vector2i(1, 0), Vector2i(11, 0))
	r["b"].set_meta("inquest", {"cell": [9, 0], "home": [11, 0], "left": 2, "kind": "murder"})
	r["b"].facing = Vector2i(1, 0)
	r["g"].move_creature(r["p"], Vector2i(0, 1))
	for i in 3:
		Witness.tick(r["w"])
	assert_false(r["b"].has_meta("inquest"), "못 찾으면 흩어진다")
	assert_false(r["w"].has("pending_dialogue"))


## 멀리서 맞고 살아남은 이도 쏜 사람을 못 보았으면 굴림으로 갈린다. 들키지 않으면 찾기만 한다
func test_ranged_survivor_contest() -> void:
	for seen: bool in [false, true]:
		var r := _room("enemy", "gang", 30, Vector2i(1, 0), Vector2i(11, 0))
		r["g"].move_creature(r["a"], Vector2i(8, 0))
		r["a"].facing = Vector2i(1, 0)
		Resolver.apply_damage(r["a"], [{"amount": 3, "damage_type": "piercing"}], {"attacker": r["p"]})
		Dice.clear_forced()
		Dice.force([20, 20, 1, 1] if seen else [1, 1, 20, 20])
		assert_eq(Witness.strike(r["w"], r["p"], r["a"]), "combat" if seen else "unseen")
		Dice.clear_forced()
		assert_eq(r["w"]["turns"].in_combat, seen)
		if not seen:
			assert_eq(r["a"].awareness[r["p"]]["state"], "searching")
			assert_true(r["p"].has_meta("strike_wait"), "한 턴에 한 번")
			Witness.tick(r["w"])
			assert_false(r["p"].has_meta("strike_wait"))
