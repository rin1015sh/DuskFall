extends "res://tests/test_case.gd"
## 몬스터 AI 행동(2026-12-05): 다중 공격은 목록의 여러 행동을 쓰고, 공격을 대신하는 내성 행동도 쓰며,
## 원거리형은 쏜 뒤 붙지 않고, 날렵한 탈출 원거리형은 붙어 있으면 이탈해 물러나 쏜다.

const AI := preload("res://scripts/ai/simple_ai.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")


func _target(values: Dictionary = {}) -> Node:
	var v := {"team": "party", "hp_max": 500, "ac_base": 5}
	v.merge(values, true)
	var c := make_creature(v)
	c.reset_turn()
	return c


func _spawn(id: String) -> Node:
	var m: Node = own(MF.spawn(id))
	m.reset_turn()
	return m


func test_multiattack_uses_each_action() -> void:
	var w := make_world(["......", "......"])
	var bear := _spawn("brown_bear")
	var p := _target()
	w["grid"].place(bear, Vector2i(0, 0), int(bear.get_meta("cells", 1)))
	w["grid"].place(p, Vector2i(2, 0))
	AI.monster_turn(w, bear)
	var used: Array = bear.turn.get("ai_multi_used", [])
	assert_true("bite" in used and "claw" in used, "물기·할퀴기 둘 다(%s)" % str(used))


func test_replaces_attack_save_used() -> void:
	var w := make_world(["......"])
	var wight := _spawn("wight")
	var p := _target()
	w["grid"].place(wight, Vector2i(0, 0))
	w["grid"].place(p, Vector2i(1, 0))
	AI.monster_turn(w, wight)
	var used: Array = wight.turn.get("ai_multi_used", [])
	assert_true("life_drain" in used, "생명 흡수(공격 대신)를 쓴다(%s)" % str(used))


func test_ranged_monster_keeps_distance() -> void:
	var w := make_world(["..............."])
	var b := _spawn("bandit")
	var p := _target()
	w["grid"].place(b, Vector2i(0, 0))
	w["grid"].place(p, Vector2i(8, 0))
	AI.monster_turn(w, b)
	assert_true(b.turn.get("ai_ranged_used", false), "쇠뇌를 쏜다")
	assert_true(w["grid"].distance_between(b, p) > 1, "쏜 뒤 붙지 않는다(거리 %d)" % w["grid"].distance_between(b, p))


func test_nimble_archer_steps_back_and_shoots() -> void:
	var w := make_world(["...............", "...............", "..............."])
	var g := _spawn("goblin_warrior")
	var p := _target()
	w["grid"].place(g, Vector2i(5, 1))
	w["grid"].place(p, Vector2i(6, 1))
	AI.monster_turn(w, g)
	assert_true(w["grid"].distance_between(g, p) > 1, "이탈해 물러났다(거리 %d)" % w["grid"].distance_between(g, p))
	assert_true(g.turn.get("ai_ranged_used", false), "물러나 단궁을 쏜다")
	assert_true(g.turn.get("disengaged", false), "이탈(보너스 행동)")
