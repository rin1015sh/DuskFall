extends "res://tests/test_case.gd"
## AI 환경 해법(scripts/ai/hazards.gd — 2026-12-19): 몬스터도 쐐기·화약통을 쏘고, 효과 칸에 같은 편·중립이 있으면 쏘지 않는다.

const Tactics := preload("res://scripts/ai/tactics.gd")
const Hazards := preload("res://scripts/ai/hazards.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")


func _archer(team: String = "enemy") -> Node:
	var m := make_creature({"team": team, "hp_max": 20, "ac_base": 12, "weight_kg": 60.0, "abilities": {"dex": 14}})
	m.set_meta("monster", {"id": "test_archer", "actions": [
		{"id": "shortbow", "type": "attack", "kind": "ranged", "bonus": 4, "range_tiles": [16, 16],
			"damage": [{"dice": "1d6+2", "damage_type": "piercing"}]}]})
	m.reset_turn()
	return m


func _hero() -> Node:
	var c := make_creature({"team": "party", "hp_max": 40, "ac_base": 10, "weight_kg": 70.0, "abilities": {"dex": 0}})
	c.reset_turn()
	return c


func _world() -> Dictionary:
	var w := make_world(["..........", "..........", "..........", ".........."])
	w["surfaces"].world_ref = w
	var g: Node = w["grid"]
	g.place_object(Vector2i(0, 1), {"id": "boulder", "material": "stone", "hp": 60, "ac": 17,
		"roll": {"dir": [1, 0], "max": 10, "damage": "10", "damage_type": "bludgeoning", "save": "dex", "dc": 30}})
	g.place_object(Vector2i(0, 0), {"id": "wedge", "material": "wood", "hp": 1, "ac": 5, "blocks_movement": false,
		"on_break": [{"roll": "boulder"}]})
	return w


func test_monster_shoots_wedge_when_hero_in_roll_path() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var m := _archer()
	var h := _hero()
	g.place(m, Vector2i(5, 3))
	g.place(h, Vector2i(5, 1))
	assert_eq(Hazards.pick(w, m), Vector2i(0, 0), "굴러갈 길에 적 하나 → 쐐기")
	Dice.force([15, 1])
	assert_true(Tactics.pre_turn(w, m))
	assert_eq(int(m.turn.get("action", 0)), 0, "행동을 썼다")
	assert_true(g.object_at(Vector2i(0, 0)).is_empty(), "쐐기가 부서졌다")
	assert_true(h.hp < 40, "바위에 맞았다")


func test_skips_when_ally_in_path() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var m := _archer()
	g.place(m, Vector2i(5, 3))
	g.place(_hero(), Vector2i(5, 1))
	g.place(_archer(), Vector2i(7, 1))
	assert_eq(Hazards.pick(w, m), Vector2i(-1, -1), "같은 편이 길에 있으면 쏘지 않는다")


func test_powder_keg_needs_two_foes() -> void:
	var w := make_world(["..........", "..........", ".........."])
	var g: Node = w["grid"]
	var m := _archer()
	g.place(m, Vector2i(0, 0))
	g.place_object(Vector2i(7, 1), {"id": "powder_keg", "material": "wood", "hp": 1, "ac": 5,
		"burst": {"radius": 2, "damage": "3d6", "damage_type": "fire", "save": "dex", "dc": 13}})
	g.place(_hero(), Vector2i(6, 1))
	assert_eq(Hazards.pick(w, m), Vector2i(-1, -1), "화약통은 적 하나로는 쏘지 않는다")
	g.place(_hero(), Vector2i(8, 2))
	assert_eq(Hazards.pick(w, m), Vector2i(7, 1))
	assert_eq(Hazards.pick(w, m, 3), Vector2i(-1, -1), "사거리 밖은 고르지 않는다")


func test_monster_attack_object_checks_action_and_range() -> void:
	var w := make_world(["...................."])
	var g: Node = w["grid"]
	var m := _archer()
	m.get_meta("monster")["actions"][0]["range_tiles"] = [3, 3]
	g.place(m, Vector2i(0, 0))
	g.place_object(Vector2i(10, 0), {"id": "crate", "material": "wood", "hp": 5, "ac": 5})
	assert_false(CombatMonster.monster_attack_object(w, m, "shortbow", Vector2i(10, 0)).get("ok", false), "사거리 밖")
	assert_false(CombatMonster.monster_attack_object(w, m, "claw", Vector2i(10, 0)).get("ok", false), "없는 행동")
	g.place_object(Vector2i(2, 0), {"id": "crate2", "material": "wood", "hp": 5, "ac": 5})
	Dice.force([20, 6])
	var r := CombatMonster.monster_attack_object(w, m, "shortbow", Vector2i(2, 0))
	assert_true(r.get("ok", false) and r.get("hit", false))
	assert_true(g.object_at(Vector2i(2, 0)).is_empty(), "상자가 부서졌다(6+2 ≥ 5)")
