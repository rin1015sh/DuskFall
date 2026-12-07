extends "res://tests/test_case.gd"
## 반응 '묻기'(2026-12-05, B15): 리허설로 AI 턴을 미리 돌려 첫 질문을 찾고 상태를 되돌린다.
## 답을 넣고 다시 돌리면 그 답대로(방패를 쓰면 빗나감), 리허설 중 생긴 생물·EventBus 연결은 지워진다.

const AI := preload("res://scripts/ai/simple_ai.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Rehearsal := preload("res://scripts/rules/rehearsal.gd")


func _setup() -> Dictionary:
	var w := make_world(["......", "......"])
	var spec := Builder.default_spec("wizard", 1)
	spec.merge({"spells": ["shield", "magic_missile", "sleep"]}, true)
	var wz: Node = own(Builder.build(spec)["creature"])
	wz.team = "party"
	wz.hp_max = 60
	wz.hp = 60
	wz.reaction_settings["shield"] = "ask"
	wz.reset_turn()
	var gob: Node = own(MF.spawn("goblin_warrior"))
	gob.reset_turn()
	w["grid"].place(wz, Vector2i(1, 0))
	w["grid"].place(gob, Vector2i(2, 0))
	return {"w": w, "wz": wz, "gob": gob}


func _fp(s: Dictionary) -> Array:
	var wz: Node = s["wz"]
	var gob: Node = s["gob"]
	return [wz.hp, wz.resource("spell_slot_1"), wz.turn.duplicate(), gob.turn.duplicate(), s["w"]["grid"].cell_of(gob),
		Dice.get_state(), Dice.roll_log.size(), s["w"]["reactions"].history.size()]


func _first_shield_question(s: Dictionary) -> Dictionary:
	# 방패로 빗나갈 수 있는 명중 굴림을 찾는다(고정 굴림 — 목표 AC 안쪽 5칸)
	var wz: Node = s["wz"]
	for nat in range(2, 20):
		Dice.force([nat, 3, 3, 3, nat, 3, 3, 3])
		var q := Rehearsal.probe(s["w"], func() -> void: AI.monster_turn(s["w"], s["gob"]), [])
		if q.has("reaction"):
			q["nat"] = nat
			return q
		Dice.clear_forced()
	assert_true(false, "방패 질문이 나오는 굴림이 없다(AC %d)" % wz.ac())
	return {}


func test_probe_finds_question_and_restores() -> void:
	var s := _setup()
	var before := _fp(s)
	var q := _first_shield_question(s)
	assert_eq(q.get("reaction"), "shield")
	assert_eq(q.get("creature_name"), str(s["wz"].name))
	assert_true(str(q["text"]["ko"]).contains("쓸까요"), str(q["text"]))
	Dice.clear_forced()
	assert_eq(_fp(s), before, "되돌리면 HP·슬롯·턴·자리·난수·기록이 그대로")


func test_answer_decides_real_run() -> void:
	var s := _setup()
	var q := _first_shield_question(s)
	var nat: int = q["nat"]
	var slots: int = s["wz"].resource("spell_slot_1")
	# 예: 방패를 쓴다 → 빗나감, 슬롯 1개
	var rq: Node = s["w"]["reactions"]
	Dice.force([nat, 3, 3, 3, nat, 3, 3, 3])
	rq.begin_script([true])
	AI.monster_turn(s["w"], s["gob"])
	rq.end_script()
	Dice.clear_forced()
	assert_eq(s["wz"].resource("spell_slot_1"), slots - 1, "방패 슬롯")
	assert_eq(rq.asked[0]["reaction"], "shield", "같은 순서로 물음")
	# 아니오: 새 세계에서 같은 굴림 → 맞는다, 슬롯 그대로(앞 세계 반응 창은 EventBus에서 떼어 낸다)
	rq.free()
	s["w"]["turns"].free()
	var s2 := _setup()
	var rq2: Node = s2["w"]["reactions"]
	var hp2: int = s2["wz"].hp
	Dice.force([nat, 3, 3, 3, nat, 3, 3, 3])
	rq2.begin_script([false, false, false])
	AI.monster_turn(s2["w"], s2["gob"])
	rq2.end_script()
	Dice.clear_forced()
	assert_eq(s2["wz"].resource("spell_slot_1"), slots, "쓰지 않으면 슬롯 그대로")
	assert_true(s2["wz"].hp < hp2, "쓰지 않으면 맞는다")


func test_new_creatures_and_connections_removed() -> void:
	var s := _setup()
	var w: Dictionary = s["w"]
	var count: int = w["grid"].creatures().size()
	var conns: int = EventBus.on_damage_taken.get_connections().size()
	var parent := Node.new()
	own(parent)
	var extra: Array = []
	Rehearsal.probe(w, func() -> void:
		var m := make_creature({"team": "party"})
		_owned.erase(m)
		parent.add_child(m)
		w["grid"].place(m, Vector2i(4, 1))
		w["summons"] = [m]
		extra.append(m)
		EventBus.on_damage_taken.connect(func(_i: Dictionary) -> void: pass), [])
	assert_eq(w["grid"].creatures().size(), count, "리허설 중 소환은 사라진다")
	assert_false(w.has("summons"), "세계 사전도 되돌림")
	assert_false(is_instance_valid(extra[0]), "새 생물은 지움")
	assert_eq(parent.get_child_count(), 0)
	assert_eq(EventBus.on_damage_taken.get_connections().size(), conns, "리허설 중 연결은 끊김")


## 리허설 중 칸이 바뀌어도(벽·재질·구역 — 같이 쓰는 배열, GridWorld._own) 되돌리면 원래대로, 되돌린 뒤 고쳐도 찍어 둔 것은 그대로(렉 줄이기 2026-12-07).
func test_terrain_change_in_rehearsal_restored() -> void:
	var s := _setup()
	var g: Node = s["w"]["grid"]
	var c := Vector2i(4, 1)
	var snap := Rehearsal.take(s["w"])
	g.set_flag(c, "wall")
	g.set_material(c, "lava")
	g.add_zone(c, "z_test")
	assert_true(g.has_flag(c, "wall"))
	Rehearsal.restore(s["w"], snap)
	assert_false(g.has_flag(c, "wall"), "벽 플래그가 되돌아감")
	assert_eq(g.material(c), "stone", "재질이 되돌아감")
	assert_false(g.zones(c).has("z_test"), "구역이 되돌아감")
	g.set_flag(c, "difficult")  # 되돌린 뒤 실제로 고친다
	Rehearsal.restore(s["w"], snap)
	assert_false(g.has_flag(c, "difficult"), "같은 찍기로 다시 되돌려도 원본 그대로")
	assert_true(g.can_step(Vector2i(3, 1), c), "걸음 기억도 되돌아감")
