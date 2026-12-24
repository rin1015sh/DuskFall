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


## 몬스터 역할(2026-12-05): 데이터 ai.role이 목표 점수 가중치를 바꾼다.
func _foe(values: Dictionary) -> Node:
	return _target(values)


func test_role_from_data() -> void:
	const Tactics := preload("res://scripts/ai/tactics.gd")
	assert_eq(Tactics.role_of(_spawn("troll")), "brute")
	assert_eq(Tactics.role_of(_spawn("wolf")), "assassin")
	assert_eq(Tactics.role_of(_spawn("goblin_warrior")), "skirmisher", "보통부터 옛 style을 역할로(2026-12-24)")
	assert_eq(Tactics.role_of(_spawn("goblin_warrior"), {"options": {"difficulty": "story"}}), "melee", "이야기 난이도는 기본")
	assert_eq(Tactics.role_of(_spawn("goblin_warrior"), {"options": {"difficulty": "hard"}}), "skirmisher", "어려움이면 옛 style을 역할로")
	assert_eq(Tactics.role_of(_spawn("troll"), {"options": {"difficulty": "hard"}}), "brute", "role이 있으면 그대로")
	assert_eq(Tactics.role_of(_target()), "melee", "몬스터가 아니면 기본")
	assert_false(Tactics.intelligence_ok(_spawn("wolf")), "지능 3")


func test_brute_hits_nearest_assassin_hits_weak_backliner() -> void:
	const Tactics := preload("res://scripts/ai/tactics.gd")
	var w := make_world([".........", ".........", "........."])
	var tank := _foe({"hp_max": 100, "ac_base": 18})
	var mage := _foe({"hp_max": 100, "ac_base": 10})
	mage.hp = 40
	mage.spells = ["magic_missile"]
	w["grid"].place(tank, Vector2i(1, 1))
	w["grid"].place(mage, Vector2i(5, 1))
	var troll := _spawn("troll")
	w["grid"].place(troll, Vector2i(0, 0), int(troll.get_meta("cells", 1)))
	assert_eq(Tactics.pick_target(w, troll), tank, "돌격: 가장 가까운 적")
	w["grid"].remove(troll)
	var cat := _spawn("panther")
	w["grid"].place(cat, Vector2i(0, 1))
	assert_eq(Tactics.pick_target(w, cat), mage, "암살: 약한·가벼운 갑옷의 시전자")


func test_defender_protects_engaged_ally() -> void:
	const Tactics := preload("res://scripts/ai/tactics.gd")
	var w := make_world(["..........", "..........", ".........."])
	var near := _foe({"hp_max": 100})
	var threat := _foe({"hp_max": 100})
	w["grid"].place(near, Vector2i(2, 0))
	w["grid"].place(threat, Vector2i(4, 2))
	var ally := _spawn("goblin_warrior")
	w["grid"].place(ally, Vector2i(5, 2))
	var hob := _spawn("hobgoblin_warrior")
	w["grid"].place(hob, Vector2i(0, 0))  # 붙지 않게(붙어 있으면 기회 공격 위험이 더해진다 — test_tactics)
	assert_eq(Tactics.pick_target(w, hob), threat, "방어: 아군에게 붙은 적")
	assert_eq(Tactics.role_score(w, hob, near, "melee") < Tactics.role_score(w, hob, threat, "melee"), true, "기본 역할이면 가까운 적")
