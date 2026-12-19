extends "res://tests/test_case.gd"
## 층 사이 연결(scripts/rules/floor_links.gd — 맵 전면 개편 C, 결정 기록 3_combat.md 2026-12-19):
## 계단·사다리·동굴 입구 양 끝 물체, 옆 칸에서 쓰면 건너편으로, 탐험은 묶인 파티원이 함께, 전투는 이동력 소모,
## 층 구역(floors)·보이는 구역, 맵 점검이 연결을 건넌다, 층 사이는 벽으로 시야가 끊긴다.

const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")

# 왼쪽 본 지역(0..3) | 벽 띠(4..6) | 오른쪽 층(7..10)
const ROWS := ["....###....", "....###....", "....###....", "....###...."]
const A := Vector2i(1, 1)
const B := Vector2i(9, 2)


func _world(kind: String = "stairs", levels: int = 2) -> Dictionary:
	var w := make_world(ROWS)
	for pair: Array in FloorLinks.link_objects({"a": [A.x, A.y], "b": [B.x, B.y], "kind": kind, "levels": levels,
			"name": {"ko": "지하실로", "en": "To the cellar"}}):
		w["grid"].place_object(pair[0], pair[1])
	w["floors"] = [{"id": "cellar", "rect": [7, 0, 4, 4], "kind": "cellar", "name": {"ko": "지하실", "en": "Cellar"}}]
	w["world_rect"] = [0, 0, 4, 4]
	return w


func test_link_objects_both_ends() -> void:
	var w := _world()
	var g: Node = w["grid"]
	assert_true(FloorLinks.is_stair(g.object_at(A)), "a 끝")
	assert_true(FloorLinks.is_stair(g.object_at(B)), "b 끝")
	assert_eq(g.object_at(A)["stair"]["to"], [B.x, B.y], "a → b")
	assert_eq(g.object_at(B)["stair"]["to"], [A.x, A.y], "b → a")
	assert_false(g.blocks_movement(A), "연결 칸은 막지 않는다(그 위에 설 수 있다)")
	assert_eq(g.object_at(A)["art"], "stairs_down.stone", "계단 기본 그림")
	var cave := FloorLinks.link_objects({"a": [0, 0], "b": [1, 1], "kind": "cave"})
	assert_false((cave[0][1] as Dictionary).has("art"), "동굴 입구 바깥 끝은 그림 없음(지형이 그림)")


func test_use_adjacent_and_followers() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var q := make_creature({"team": "party"})
	g.place(p, Vector2i(3, 3))
	g.place(q, Vector2i(0, 0))
	assert_false(FloorLinks.use(w, A, p)["ok"], "멀면 못 쓴다")
	g.move_creature(p, Vector2i(2, 1))
	var r := FloorLinks.use(w, A, p, [q])
	assert_true(r["ok"], "옆 칸에서 쓴다")
	assert_eq(g.cell_of(p), B, "건너편 끝으로")
	assert_true(g.cell_of(q) != Vector2i(0, 0), "탐험: 같이 건넌다")
	assert_true(FloorLinks.rect_of(FloorLinks.floor_of(w, g.cell_of(q))).has_point(g.cell_of(q)), "따라온 이도 층 안")
	assert_eq(int(r["cost"]), 0, "탐험은 비용 없음")
	# 되돌아오기: 끝 칸 위에 선 채로 쓴다
	assert_true(FloorLinks.use(w, B, p)["ok"])
	assert_eq(g.cell_of(p), A)


func test_combat_costs_movement() -> void:
	var w := _world("ladder", 3)
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var q := make_creature({"team": "party"})
	g.place(p, Vector2i(2, 1))
	g.place(q, Vector2i(0, 0))
	assert_eq(int(g.object_at(A)["stair"]["cost"]), 4, "사다리 = 1칸 + 오르는 높이 3단계(오르기 지점 규칙)")
	w["turns"].in_combat = true
	p.turn["movement"] = 3
	assert_false(FloorLinks.use(w, A, p)["ok"], "이동력이 모자라면 못 오른다")
	p.turn["movement"] = 6
	var r := FloorLinks.use(w, A, p, [q])
	assert_true(r["ok"])
	assert_eq(int(p.turn["movement"]), 2, "이동력 4 소모")
	assert_eq(g.cell_of(q), Vector2i(0, 0), "전투: 쓰는 캐릭터만 건넌다")


func test_occupied_end_lands_near() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var blocker := make_creature({"team": "party"})
	g.place(p, A)
	g.place(blocker, B)
	assert_true(FloorLinks.use(w, A, p)["ok"])
	var c: Vector2i = g.cell_of(p)
	assert_true(c != B and g.distance(c, B) == 1, "끝 칸에 누가 있으면 옆 빈칸")
	assert_true(c.x >= 7, "벽 건너 본 지역이 아니라 층 안")


func test_view_rect_and_sight() -> void:
	var w := _world()
	var g: Node = w["grid"]
	assert_eq(FloorLinks.view_rect(w, B), Rect2i(7, 0, 4, 4), "층 안이면 층 구역")
	assert_eq(FloorLinks.view_rect(w, A), Rect2i(0, 0, 4, 4), "밖이면 world_rect")
	assert_false(g.has_line_of_sight(A, B), "층 사이는 벽으로 시야가 끊긴다")
	var p := make_creature({"team": "party"})
	g.place(p, A)
	assert_true(g.find_path(p, B).is_empty(), "길찾기는 연결을 지나지 않는다(층을 바꾸는 건 연결을 쓸 때만)")


func test_map_check_crosses_links() -> void:
	var g: Node = make_grid(ROWS)
	var map := {"spawns": [{"id": "fighter", "cell": [0, 0]}], "links": [{"a": [A.x, A.y], "b": [B.x, B.y], "kind": "stairs"}]}
	var r := MapCheck.run(g, map)
	assert_true(r["reached"].has(Vector2i(10, 3)), "연결 건너 층도 닿는다")
	assert_eq(int(r["isolated"]), 0)
	var r2 := MapCheck.run(g, {"spawns": map["spawns"]})
	assert_false(r2["reached"].has(Vector2i(10, 3)), "연결이 없으면 못 닿는다")
