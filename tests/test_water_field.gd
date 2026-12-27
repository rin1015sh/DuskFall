extends "res://tests/test_case.gd"
## 물 수심·흐름 자료(scenes/battle/water_field.gd)


const WF := preload("res://scenes/battle/water_field.gd")


func _river(w: int, h: int, y0: int, y1: int, block := {}) -> Dictionary:
	var out := {}
	for y in range(y0, y1):
		for x in w:
			if not block.has(Vector2i(x, y)):
				out[Vector2i(x, y)] = false
	return out


func test_river_flows_along_its_bed_and_ponds_stay_still() -> void:
	var f := WF.build(Vector2i(30, 12), _river(30, 12, 4, 8), func(_c: Vector2i) -> float: return 0.0, [])
	var v: Vector2 = f["flow"][Vector2i(15, 5)]
	assert_true(v.x > 0.3 and absf(v.y) < 0.2, "가로 강은 동쪽으로 흐른다")
	var pond := WF.build(Vector2i(12, 12), _river(6, 12, 3, 9), func(_c: Vector2i) -> float: return 0.0, [])
	assert_true(pond["flow"].is_empty(), "네모난 못은 흐르지 않는다")


func test_river_turns_around_an_island() -> void:
	var isle := {}
	for y in range(5, 8):
		for x in range(12, 16):
			isle[Vector2i(x, y)] = true
	var f := WF.build(Vector2i(30, 12), _river(30, 12, 3, 10, isle), func(_c: Vector2i) -> float: return 0.0, [])
	assert_true((f["flow"][Vector2i(10, 4)] as Vector2).y < 0.0, "섬 앞 북쪽 물은 북으로 비킨다")
	assert_true((f["flow"][Vector2i(10, 8)] as Vector2).y > 0.0, "섬 앞 남쪽 물은 남으로 비킨다")


func test_water_runs_downhill() -> void:
	var f := WF.build(Vector2i(30, 12), _river(30, 12, 4, 8), func(c: Vector2i) -> float: return float(c.x / 15), [])
	assert_true((f["flow"][Vector2i(7, 5)] as Vector2).x < 0.0, "동쪽이 높으면 서쪽으로 흐른다")


func test_depth_follows_the_banks() -> void:
	var cells := _river(20, 12, 3, 9)
	cells[Vector2i(10, 5)] = true  # 깊은 물 칸
	var h := func(c: Vector2i) -> float: return 3.0 if c.y < 3 else 0.0  # 북쪽은 벼랑, 남쪽은 모래톱
	var d: Dictionary = WF.build(Vector2i(20, 12), cells, h, [])["depth"]
	assert_true(float(d[Vector2i(5, 3)]) > float(d[Vector2i(5, 8)]) + 0.2, "벼랑 밑은 깊고 모래톱은 얕다")
	assert_true(float(d[Vector2i(5, 7)]) > float(d[Vector2i(5, 8)]), "안으로 갈수록 깊다")
	assert_true(float(d[Vector2i(10, 5)]) >= WF.DEEP_MIN, "깊은 물 칸은 깊다")


func test_rocks_and_falls_are_found_in_water() -> void:
	var cells := _river(10, 10, 2, 6)
	var art := {"props": [{"id": "rock", "v": "medium_a", "at": [4, 3]}, {"id": "rock", "v": "medium_a", "at": [4, 8]}, {"id": "bush", "at": [5, 3]}],
		"ruin_build": [{"kind": "falls", "x0": 1.0, "x1": 2.0, "top": 3, "bot": 0, "z": 2.0}]}
	var r := WF.find_rocks(art, cells)
	assert_eq(r.filter(func(q: Array) -> bool: return not q[2]).size(), 1, "물 위 바위만")
	assert_eq(r.filter(func(q: Array) -> bool: return q[2]).size(), 2, "폭포 밑")
	var img: Image = WF.build(Vector2i(10, 10), cells, func(_c: Vector2i) -> float: return 0.0, r)["rocks"]
	assert_true(img.get_pixel(4, 3).b > 0.0 and img.get_pixel(9, 9).b == 0.0, "바위 곁 칸에만 적는다")
