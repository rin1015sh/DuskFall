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
