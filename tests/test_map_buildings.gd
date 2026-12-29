extends "res://tests/test_case.gd"
## 건물 층(맵 art.buildings, scenes/battle/map_buildings.gd — 2026-12-22): 그림만 집으로, 규칙 칸은 그대로. 지붕은 다가가면 걷힌다.

const MapView := preload("res://scenes/battle/map_view.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Style := preload("res://scenes/battle/building_styles.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const MapAir := preload("res://scenes/battle/map_air.gd")

const MAPS := ["amber_fields", "vartan_march", "house_of_evening", "ashbrook_vale", "tithe_cells", "sunken_ruin", "ember_road", "camp"]
const ROWS := ["..........", ".#######..", ".#.....#..", ".#.....#..", ".#.....#..", ".###.###..", "..........", ".........."]


func _view(style := "cottage") -> Array:
	var g := make_grid(ROWS, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "buildings": [
		{"rect": [1, 1, 7, 5], "style": style, "lit": true, "roof": {"type": "ew", "key": "slate", "rise": 0.6, "chimneys": [[5.0, 3.0]]}}]}})
	return [g, view]


## 규칙은 안 바뀐다: 벽 칸은 그대로 막히고 방 안·문은 걸을 수 있다. 맡은 벽은 돌 상자로 또 그리지 않는다.
func test_rules_untouched() -> void:
	var plain := make_grid(ROWS, "grass")
	var gv := _view()
	var g: Node = gv[0]
	for c: Vector2i in plain.all_cells():
		assert_eq(g.has_flag(c, "wall"), plain.has_flag(c, "wall"), "벽 %s" % c)
		assert_eq(g.height(c), plain.height(c), "높이 %s" % c)
	var b: RefCounted = gv[1].bld_b
	assert_true(b.owns(Vector2i(1, 1)) and not b.owns(Vector2i(4, 5)), "벽 칸만 맡는다(문은 아님)")
	assert_true(b.roofed(Vector2i(3, 3)) and not b.roofed(Vector2i(0, 0)), "지붕 덮인 방")
	assert_eq(b.floor_key(Vector2i(3, 3)), "floorboard", "마루")
	assert_eq(b.smokes.size(), 1, "불 땐 집 굴뚝 연기 자리")
	for ch: Vector2i in gv[1]._chunks:
		assert_false((gv[1]._chunks[ch] as Dictionary).has("rt_masonry"), "돌 상자 벽 없음")


## 안쪽 벽은 모두 같은 높이로 이어지고, 사람이 있는 방을 가리는 칸만 낮아진다(2026-12-23)
## 벽이 비치는 도중 다시 바뀌어도 지금 비치던 정도에서 이어 간다. 그 안에 있는 동안에는 마우스가 벽을 바꾸지 않는다.
func test_walls_do_not_flicker() -> void:
	var gv := _view()
	var b: RefCounted = gv[1].bld_b
	var out := Vector2i(-99, -99)
	b.update(1.0, [Vector2i(3, 3)], out)
	b.update(3.0, [Vector2i(3, 3)], out)
	var d: Dictionary = b.list[0]
	assert_true(d["front_down"], "안에 있으면 앞벽이 걷힌다")
	for i in 12:  # 문턱을 드나든다
		b.update(0.1, [Vector2i(4, 4) if i % 2 == 0 else Vector2i(4, 6)], out)
		assert_true(d["front_down"], "문을 드나드는 동안 벽은 그대로 %d" % i)
	for i in 6:
		b.update(0.1, [Vector2i(3, 3)], Vector2i(i, 1))
		assert_true(d["front_down"], "마우스가 스쳐도 그대로 %d" % i)


func test_inner_walls() -> void:
	var g := make_grid(["..........", ".#######..", ".#.....#..", ".#.....#..", ".###.###..", ".#.....#..", ".#.....#..", ".#.....#..", ".#.....#..", ".#.....#..", ".###.###..", "..........", ".........."], "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "buildings": [
		{"rect": [1, 1, 7, 10], "style": "cottage", "roof": {"type": "ew", "key": "slate", "rise": 0.6}}]}})
	var b: RefCounted = view.bld_b
	var d: Dictionary = b.list[0]
	var out := Vector2i(-1, -1)
	b.update(1.0, [Vector2i(9, 12)], out)
	assert_false((d["nodes"]["inner"] as Node3D).visible, "지붕이 닫히면 안쪽 벽은 안 그린다")
	b.update(1.0, [Vector2i(3, 8)], out)
	assert_true((d["nodes"]["inner"] as Node3D).visible, "걷히면 보인다")
	assert_near(b._wall_y(d, Vector2i(2, 4)), b._wall_y(d, Vector2i(2, 1)), 0.001, "칸막이 = 뒷벽 높이")
	assert_true(b._wall_y(d, Vector2i(2, 4)) - g.height(Vector2i(2, 4)) > 3.0, "책장보다 높다")
	b.update(1.0, [Vector2i(3, 2)], out)
	assert_true(b._wall_y(d, Vector2i(3, 4)) - g.height(Vector2i(3, 4)) < 0.2, "북쪽 방에 들어가면 가리는 칸막이가 사라진다")
	for x in range(2, 7):
		if g.has_flag(Vector2i(x, 4), "wall"):
			assert_true(d["low"].has(Vector2i(x, 4)), "가리는 벽은 한 면이 통째로 %d" % x)
	assert_false(d["low"].has(Vector2i(1, 2)), "안 가리는 옆벽은 그대로")
	assert_true(d["front_down"], "방을 막 옮긴 동안에는 앞벽을 다시 세우지 않는다(문을 드나들 때 깜빡임)")
	assert_eq((d["ghosts"] as Array).size(), 1, "사라지는 벽이 비치는 중")
	b.update(1.0, [Vector2i(3, 2)], out)
	assert_eq((d["ghosts"] as Array).size(), 0, "다 사라지면 비치는 그물을 치운다")
	assert_false(d["front_down"], "잠시 뒤에는 앞벽이 선다")
	b.update(1.0, [Vector2i(3, 8)], out)
	assert_true(d["low"].has(Vector2i(3, 4)), "막 나온 방의 칸막이는 잠시 그대로")
	b.update(2.0, [Vector2i(3, 8)], out)
	assert_near(b._wall_y(d, Vector2i(3, 4)), b._wall_y(d, Vector2i(2, 1)), 0.001, "나가면 다시 선다")
	assert_true(d["front_down"], "남쪽 방에서는 앞벽이 사라진다")
	b.update(1.0, [Vector2i(3, 2)], out)
	assert_true(b._wall_y(d, Vector2i(3, 1)) > 3.0, "뒷벽은 그대로")


## 파티가 들어가거나 마우스를 올리면 지붕·앞벽이 걷히고, 떠나면 닫힌다. 고르기 광선용 벽 높이도 따라간다.
func test_roof_opens() -> void:
	var gv := _view()
	var b: RefCounted = gv[1].bld_b
	var out := Vector2i(-1, -1)
	b.update(1.0, [Vector2i(9, 7)], out)
	assert_near(b.list[0]["fade"], 1.0, 0.001, "닫힘")
	var closed: float = gv[0].get_meta("wall_vis")[Vector2i(2, 5)]
	b.update(1.0, [Vector2i(3, 3)], out)
	assert_near(b.list[0]["fade"], 0.0, 0.001, "안에 들어가면 걷힘")
	assert_true(gv[0].get_meta("wall_vis")[Vector2i(2, 5)] < closed, "앞벽 낮아짐")
	b.update(2.0, [Vector2i(9, 7)], out)
	b.update(1.0, [Vector2i(9, 7)], out)
	assert_near(b.list[0]["fade"], 1.0, 0.001, "나가면 다시 닫힘")
	b.update(1.0, [], Vector2i(4, 3))
	assert_near(b.list[0]["fade"], 0.0, 0.001, "마우스를 올려도 걷힘")


## 모든 양식이 그려지고, 양식이 쓰는 재질 그림이 다 있다.
func test_styles_and_textures() -> void:
	var keys := TerrainRuin.mat_keys() + TerrainRuin.INK_ONLY  # 먹선 화풍에만 있는 재질까지
	for id: String in Style.STYLES:
		var st: Dictionary = Style.STYLES[id]
		for k: String in ["wall", "inner", "trim", "cap", "plinth", "gable", "floor"]:
			if String(st.get(k, "")) != "":
				assert_true(keys.has(String(st[k])), "%s.%s 재질 %s" % [id, k, st[k]])
		if [st["wall"], st["inner"], st["gable"]].any(func(k: Variant) -> bool: return String(k) in TerrainRuin.INK_ONLY):
			continue  # 그림은 먹선 맵에서만 — 아래 갈래는 맵 시험이 본다
		var gv := _view(id)
		assert_true(gv[1].bld_b.list[0]["mats"].size() > 0, "%s 그림" % id)


## 맵 데이터: 건물 네모는 맵 안, 네 귀퉁이가 벽, 안에 걸을 수 있는 칸, 바깥으로 난 문이 있다.
func test_map_data() -> void:
	for id: String in ["amber_fields", "vartan_march", "house_of_evening"]:
		var g := _grid_of(id)
		var art: Dictionary = RulesDB.get_entry("map", id).get("art", {})
		assert_true((art.get("buildings", []) as Array).size() > 0, id)
		for d: Dictionary in art["buildings"]:
			var r: Array = d["rect"]
			var doors := 0
			var room := 0
			assert_true(Style.STYLES.has(d["style"]), "%s 양식" % id)
			for y in range(int(r[1]), int(r[3]) + 1):
				for x in range(int(r[0]), int(r[2]) + 1):
					var c := Vector2i(x, y)
					assert_true(g.in_bounds(c), "%s %s 맵 안" % [id, c])
					var rim: bool = x == int(r[0]) or x == int(r[2]) or y == int(r[1]) or y == int(r[3])
					if not g.has_flag(c, "wall"):
						room += 1
						doors += 1 if rim else 0
			for c: Vector2i in [Vector2i(int(r[0]), int(r[1])), Vector2i(int(r[2]), int(r[3]))]:
				assert_true(g.has_flag(c, "wall"), "%s 귀퉁이 벽 %s" % [id, c])
			assert_true(room > 0 and (doors > 0 or int(d.get("storey", 0)) != 0), "%s %s 방·문" % [id, d["note_ko"]])  # 위층·지하는 계단으로만


func _grid_of(id: String) -> Node:
	var b := WorldBuilder.build(id, {})
	for n: Node in b.get("nodes", []):
		own(n)
	return own(b["world"]["grid"])


## 공기: 종류는 모두 아는 것, 끌 수 있다.
func test_air_config() -> void:
	for id: String in MAPS:
		for m: Array in MapAir.config(RulesDB.get_entry("map", id)).get("motes", []):
			assert_true(MapAir.KINDS.has(m[0]), "%s 티끌 %s" % [id, m[0]])
	assert_true(MapAir.config({"art": {"air": false}}).is_empty(), "끔")


## 마우스 광선 → 건물 칸: 바닥에 닿는 점이 집 안이면 그 칸, 아니면 (-1, -1)
func test_hover_cell() -> void:
	var b: RefCounted = _view()[1].bld_b
	var y: float = b._base(Vector2i(4, 3))
	var dir := Vector3(0, -0.78, -0.62)
	assert_eq(b.hover_cell(Vector3(3.5, y, 3.5) - dir * 20.0, dir), Vector2i(3, 3), "방 안")
	assert_eq(b.hover_cell(Vector3(9.5, y, 7.5) - dir * 20.0, dir), Vector2i(-1, -1), "집 밖")
	assert_eq(b.hover_cell(Vector3(3.5, y, 3.5), Vector3.RIGHT), Vector2i(-1, -1), "눕힌 광선")


## 지붕 있는 집은 바닥이 한 단 높은 방의 벽도 처마 높이까지만(지붕을 뚫고 나오지 않게)
func test_walls_under_eave() -> void:
	var g := make_grid(ROWS, "grass")
	for x in range(1, 8):
		g.set_height(Vector2i(x, 1), 1)
		g.set_height(Vector2i(x, 2), 1)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "buildings": [{"rect": [1, 1, 7, 5], "style": "cottage", "roof": {"type": "ew", "key": "slate"}}]}})
	var b: RefCounted = view.bld_b
	assert_true(b.wall_top(Vector2i(3, 1)) <= float(b.list[0]["eave_y"]) + 0.001, "높은 방의 벽도 처마 밑")


## 지붕 재질은 화면 도트와 1:1(가로 32도트/칸, 세로 = 화면 세로 도트) — 처진 지붕에서도 늘어나지 않는다
func test_roof_uv_matches_screen() -> void:
	var b: RefCounted = _view()[1].bld_b
	var n := 0
	for mi: Node in (b.list[0]["nodes"]["roof"] as Node3D).get_children():
		if mi.name != "slate":
			continue
		var arr: Array = (mi as MeshInstance3D).mesh.surface_get_arrays(0)
		var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
		var u: PackedVector2Array = arr[Mesh.ARRAY_TEX_UV]
		for i in range(0, v.size() - 2, 3):
			for k: int in [1, 2]:
				var d := v[i + k] - v[i]
				var w := (u[i + k] - u[i]) * 256.0
				n += 1
				assert_near(absf(w.x), absf(d.x) * 32.0, 0.05, "가로 도트")
				assert_near(absf(w.y), absf(d.z * 25.0 - d.y * 20.0), 0.05, "세로 도트")
	assert_true(n > 100, "지붕 조각을 셌다")
