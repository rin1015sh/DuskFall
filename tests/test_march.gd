extends "res://tests/test_case.gd"
## 마지막 행렬(march.gd) — 2026-12-27

const March := preload("res://scripts/rules/march.gd")


func _world() -> Dictionary:
	var b: Dictionary = preload("res://scripts/rules/world_builder.gd").build("calledan", {"story": {"flags": {}, "dialogue_tags": {}, "party": []}})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = {}
	w["turns"].world = w
	w["turns"].start_combat("festival_street")
	return w


func _foes(w: Dictionary) -> Array:
	return w["turns"].order.filter(func(c: Node) -> bool: return c.team == "enemy" and not c.dead)


func test_they_walk_out_of_turn_order_and_carry_light() -> void:
	var w := _world()
	var who := March.walkers(w)
	assert_eq(who.size(), 6)
	assert_true(who.all(func(c: Node) -> bool: return not c in w["turns"].order and c.team == "party"))
	var at: Vector2i = w["grid"].cell_of(who[0])
	March.after_turn(w)
	assert_eq(w["grid"].cell_of(who[0]), at + Vector2i(0, -1))
	assert_true(preload("res://scripts/rules/shadow.gd").source_lit(w["grid"], w["grid"].cell_of(who[0])), "등은 든 사람을 따라간다")
	for i in 30:
		March.after_turn(w)
	assert_eq(int(w["march"]["steps"]), 8, "한 라운드에 여덟 걸음까지")


func test_a_foe_in_the_road_stops_them_and_a_friend_does_not() -> void:
	var w := _world()
	var who := March.walkers(w)
	var foe: Node = _foes(w)[0]
	w["grid"].move_creature(foe, Vector2i(31, 96))
	for i in 5:
		March._step(w)
	assert_eq(w["grid"].cell_of(who[0]), Vector2i(31, 97))
	w["grid"].move_creature(foe, Vector2i(24, 70))
	w["grid"].move_creature(w["party"][0], Vector2i(31, 96))
	March._step(w)
	assert_eq(w["grid"].cell_of(who[0]), Vector2i(31, 95), "우리 편은 비켜 지난다")


func test_those_who_arrive_light_the_square_and_end_the_fight() -> void:
	var w := _world()
	for f: Node in _foes(w):
		w["grid"].move_creature(f, w["grid"].cell_of(f) + Vector2i(-2, 0))
	March.walkers(w)[2].dead = true
	for i in 60:
		if w.has("march"):
			March._step(w)
	assert_false(w["turns"].in_combat, "마지막 등이 빠져나가면 남은 적은 물러난다")
	assert_eq(w["turns"].result, "victory")
	assert_true(w["flags"].has("fest_march_done") and w["flags"].has("march_lamp_5") and not w["flags"].has("march_lamp_6"))
	var lit: Array = w["grid"].light_sources.filter(func(l: Dictionary) -> bool: return str(l["id"]).begins_with("march_lamp_") and not l.get("off", false))
	assert_eq(lit.size(), 5)


func test_all_lost_goes_on_as_a_plain_fight() -> void:
	var w := _world()
	for c: Node in March.walkers(w):
		c.dead = true
	March._step(w)
	assert_true(w["turns"].in_combat)
	assert_eq(March.round_start(w), [], "걷는 이가 없으면 새로 일어나지 않는다")
	for f: Node in _foes(w):
		f.dead = true
	w["turns"].check_end()
	assert_true(w["flags"].has("fest_march_done") and not w["flags"].has("march_lamp_1"))


func test_rising_stops_after_its_share() -> void:
	var w := _world()
	var n := 0
	for i in 10:
		for c: Node in March.round_start(w):
			n += 1
			assert_true(c.get_meta("xp_given", false), "새로 일어난 적은 경험치를 주지 않는다")
			c.dead = true
		for c: Node in March.walkers(w):  # 제자리로
			w["march"]["steps"] = 8
	assert_true(n > 0 and n <= 4, "보통 난이도는 네 번까지: %d" % n)
