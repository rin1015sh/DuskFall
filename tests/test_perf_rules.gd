extends "res://tests/test_case.gd"
## 렉 줄이기(2026-11-29): 빠르게 바꾼 규칙 계산이 옛 계산과 똑같은 결과를 내는지.

const Stealth := preload("res://scripts/rules/stealth.gd")
const Area := preload("res://scripts/rules/area.gd")


## 시야 원뿔: 대상 칸만 재는 cone_fraction == 원뿔 전체(cone_coverage)에서 고른 값.
## 벽·높이·대각선 방향·큰 생물(2×2)·맵 가장자리를 섞어 모든 칸에서 비교.
func test_cone_fraction_matches_full_coverage() -> void:
	var rows := [
		"..............",
		"....#.........",
		"....#....1....",
		"..........2...",
		"......##......",
		"..............",
		".#........#...",
		"..............",
		"...2..........",
		"..............",
	]
	var g := make_grid(rows)
	var obs := make_creature({"hp_max": 10})
	var small := make_creature({"hp_max": 10})
	var big := make_creature({"hp_max": 10, "size": "large"})
	var checked := 0
	var seen := 0
	for oc: Vector2i in [Vector2i(6, 5), Vector2i(0, 0), Vector2i(12, 8), Vector2i(3, 3)]:
		for face: Vector2i in [Vector2i(1, 0), Vector2i(-1, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(0, 0)]:
			g.place(obs, oc)
			obs.facing = face
			var full: Dictionary = Stealth.cone_coverage(g, obs)
			for y in rows.size():
				for x in rows[0].length():
					var cell := Vector2i(x, y)
					for t: Node in [small, big]:
						var sz := 2 if t == big else 1
						if not g.in_bounds(cell + Vector2i(sz - 1, sz - 1)) or Rect2i(cell, Vector2i(sz, sz)).has_point(oc):
							continue
						g.place(t, cell, sz)
						var want := Area.creature_cover(g, full, t)
						var got := Stealth.cone_fraction(g, obs, t)
						if not is_equal_approx(want, got):
							assert_true(false, "원뿔 %s→%s 대상 %s(%d): 옛 %.3f 새 %.3f" % [oc, face, cell, sz, want, got])
							return
						checked += 1
						seen += 1 if got > 0.0 else 0
						g.remove(t)
			g.remove(obs)
	assert_true(checked > 1000, "비교한 경우 %d" % checked)
	assert_true(seen > 50, "원뿔 안에 든 경우도 있어야 함 %d" % seen)


## 표면·구름이 있는 칸 목록(layer_cells)은 맵 전체를 훑어 찾은 것과 같다(라운드 끝 처리가 이것만 본다).
func test_layer_cells_match_scan() -> void:
	var g := make_grid([".......", ".......", "......."])
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	for i in 60:
		var c := Vector2i(rng.randi_range(0, 6), rng.randi_range(0, 2))
		var inst: Variant = null if rng.randf() < 0.4 else {"id": "water", "turns_left": 2, "source": null, "dc": 12}
		if rng.randf() < 0.5:
			g.set_surface(c, inst)
		else:
			g.set_cloud(c, inst)
		var want: Array[Vector2i] = []
		for cell: Vector2i in g.all_cells():
			if g.surface(cell) != null or g.cloud(cell) != null:
				want.append(cell)
		if g.layer_cells() != want:
			assert_eq(g.layer_cells(), want, "%d번째 바꿈 뒤" % i)
			return
	assert_true(true)


## 렉 줄이기 5차(2026-12-20): 탐험 6초 틱을 프레임마다 n마리씩 나눠 돌려도(tick_start·tick_step) 한 번에 돈 tick()과 결과가 같다
func _tick_world() -> Array:
	var w := make_world(["......", "......"])
	var cs: Array = []
	for i in 5:
		var c := make_creature({"team": "party" if i == 0 else "enemy"})
		w["grid"].place(c, Vector2i(i, i % 2))
		c.apply_condition("blinded" if i % 2 == 0 else "poisoned", 3)
		c.cooldowns["x"] = 2
		cs.append(c)
	return [w, cs]


func _tick_state(cs: Array) -> Array:
	var out: Array = []
	for c: Node in cs:
		out.append([c.conditions.duplicate(true), c.cooldowns.duplicate(), c.turn.get("movement", -1)])
	return out


func test_split_tick_matches_tick() -> void:
	var a := _tick_world()
	a[0]["turns"].tick()
	var b := _tick_world()
	var tm: Node = b[0]["turns"]
	assert_true(tm.tick_start())
	assert_true(tm.tick_pending())
	assert_false(tm.tick_step(2), "5마리 중 2마리 — 아직")
	assert_false(tm.tick_step(2))
	assert_true(tm.tick_step(2), "끝")
	assert_false(tm.tick_pending())
	assert_eq(_tick_state(b[1]), _tick_state(a[1]), "같은 결과")


## 나눠 도는 중 전투가 시작되면 남은 생물은 버리고, 한 번에 부른 tick()은 남은 것부터 끝낸다
func test_split_tick_combat_and_flush() -> void:
	var b := _tick_world()
	var tm: Node = b[0]["turns"]
	tm.tick_start()
	tm.tick_step(1)
	tm.tick()  # 남은 4마리를 먼저 끝내고 새 틱 한 번
	assert_false(tm.tick_pending())
	var a := _tick_world()
	a[0]["turns"].tick()
	a[0]["turns"].tick()
	assert_eq(_tick_state(b[1]), _tick_state(a[1]), "틱 두 번과 같음")
	tm.tick_start()
	tm.tick_step(1)
	tm.in_combat = true
	assert_true(tm.tick_step(1), "전투 — 끊고 끝")
	assert_false(tm.tick_pending())


## 렉 줄이기 5차: RulesDB.entries·ids 기억 — 정렬 순서 그대로, 항목을 넣고 빼면 새로 만들고, 돌려준 배열을 고쳐도 기억은 그대로
func test_rules_db_list_cache() -> void:
	var ids: Array = RulesDB.ids("action")
	var sorted := ids.duplicate()
	sorted.sort()
	assert_eq(ids, sorted, "정렬")
	var es: Array = RulesDB.entries("action")
	assert_eq(es.size(), ids.size())
	for i in ids.size():
		assert_eq(str(es[i]["id"]), str(ids[i]))
	es.clear()  # 복사본
	assert_eq(RulesDB.entries("action").size(), ids.size(), "돌려준 배열을 고쳐도 기억은 그대로")
	RulesDB._entries["action"]["zz_test_action"] = {"id": "zz_test_action"}
	assert_true("zz_test_action" in RulesDB.ids("action"), "넣으면 새로")
	RulesDB._entries["action"].erase("zz_test_action")
	assert_false("zz_test_action" in RulesDB.ids("action"), "빼면 새로")
	assert_true(is_same(RulesDB.entries_ro("action"), RulesDB.entries_ro("action")), "같은 목록이면 같은 배열(파생 기억 열쇠)")


## Actions.defs·def_of 기억이 데이터와 같다
func test_actions_defs_cache() -> void:
	var Actions := load("res://scripts/rules/actions.gd")
	var d: Dictionary = Actions.defs()
	assert_eq(d.size(), RulesDB.ids("action").size())
	for id: String in RulesDB.ids("action"):
		assert_true(is_same(d[id], RulesDB.get_entry("action", id)))
	var f: Dictionary = Actions.def_of("feature:second_wind")
	assert_true(str(f.get("name", {}).get("ko", "")) != "second_wind", "기능 이름 찾음")


func test_grid_has_creature() -> void:
	var w := make_world(["..."])
	var c := make_creature()
	assert_false(w["grid"].has_creature(c))
	w["grid"].place(c, Vector2i(1, 0))
	assert_true(w["grid"].has_creature(c))
	assert_false(w["grid"].has_creature("not a creature"), "문자열 source도 됨")
	w["grid"].remove(c)
	assert_false(w["grid"].has_creature(c))
