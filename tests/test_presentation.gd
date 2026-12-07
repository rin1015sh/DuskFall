extends "res://tests/test_case.gd"
## 4단계 표현 계층: 쿼터뷰 좌표, 바닥 타일맵 정렬, 입력 상태기계(마우스·터치 같은 의미 신호).

const V := preload("res://scenes/battle/view3d.gd")
const InputRouter := preload("res://scenes/battle/input_router.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")


func test_view3d_coords_and_pick() -> void:
	assert_eq(V.pos(Vector2i(0, 0)), Vector3(0.5, 0, 0.5), "칸 가운데")
	assert_eq(V.pos(Vector2i(2, 1), 2), Vector3(2.5, 2, 1.5), "높이 1단계 = 1유닛")
	assert_near(cos(V.PITCH) * V.T, V.STEP_PX, 0.01, "높이 1단계는 화면 40px(옛 2D와 같다)")
	var g := make_grid(["....", "..2.", "...."])
	var r: Array = V.ray_through(V.pos(Vector2i(1, 2)))
	assert_eq(V.pick(g, r[0], r[1]), Vector2i(1, 2), "바닥 칸")
	r = V.ray_through(V.pos(Vector2i(2, 1), 2))
	assert_eq(V.pick(g, r[0], r[1]), Vector2i(2, 1), "높은 칸은 올라간 윗면으로 고른다")
	# 높은 칸 앞면(절벽)을 누르면 뒤 칸이 아니라 그 높은 칸
	r = V.ray_through(Vector3(2.5, 1.0, 2.0))
	assert_eq(V.pick(g, r[0], r[1]), Vector2i(2, 1), "절벽 면은 그 높은 칸")
	var w := make_grid(["...", ".#.", "..."])
	r = V.ray_through(V.pos(Vector2i(1, 1), V.WALL_H))
	assert_eq(V.pick(w, r[0], r[1]), Vector2i(1, 1), "벽은 꼭대기로 고른다")
	var room := make_grid(["...", "###"])
	assert_true(V.is_low_wall(room, Vector2i(1, 1)), "방 남쪽 벽은 낮게 자른다")
	assert_eq(V.cell_top(room, Vector2i(1, 1)), V.LOW_WALL_H)
	r = V.ray_through(V.pos(Vector2i(1, 0)))
	assert_eq(V.pick(room, r[0], r[1]), Vector2i(1, 0), "낮은 벽 뒤 바닥 칸도 고를 수 있다")
	var hill := make_grid(["###", "1..", "..."])
	assert_eq(V.wall_base(hill, Vector2i(0, 0)), 1.0, "고지대 앞 벽은 고지대 바닥 위에 선다")
	assert_eq(V.cell_top(hill, Vector2i(0, 0)), 1.0 + V.WALL_H)
	assert_eq(V.wall_base(hill, Vector2i(1, 0)), 0.0, "옆 벽은 제 앞 바닥 높이")


func test_camera_matches_view3d() -> void:
	var cam: Camera3D = own(Camera3D.new())
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	var target := Vector3(5, 0, 5)
	cam.transform = V.camera_transform(target)
	assert_true(cam.transform.basis.z.y > 0.7 and cam.transform.basis.z.z > 0.5, "남쪽 위에서 내려다본다")
	assert_near((-cam.transform.basis.z).angle_to(Vector3(0, 0, -1)), V.PITCH, 0.001, "내려다보는 각")
	assert_near(V.pan_delta(Vector2(64, 0), 1.0).x, 1.0, 0.001, "가로 64px = 1칸")


## 실제 카메라로: 칸 윗면 가운데를 화면에 투영한 점을 누르면 그 칸(가려진 칸 — 높은 칸 바로 북쪽 — 은 뺀다)
func test_camera_pick_round_trip() -> void:
	var g := make_grid(["......", "..22..", "..22..", "......", ".#....", "......"])
	var cam: Camera3D = own(Camera3D.new())
	tree.root.add_child(cam)
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.near = 1.0
	cam.far = V.CAM_DIST * 2.0
	cam.transform = V.camera_transform(Vector3(3, 0, 3))
	cam.size = V.ortho_size(cam.get_viewport().get_visible_rect().size.y, 0.92)
	cam.make_current()
	var hidden := [Vector2i(2, 0), Vector2i(3, 0), Vector2i(1, 2), Vector2i(1, 3)]  # 높은 칸·벽(2.8) 바로 북쪽
	for c: Vector2i in g.all_cells():
		if c in hidden:
			continue
		var sp := cam.unproject_position(V.top(g, c))
		assert_eq(V.pick(g, cam.project_ray_origin(sp), cam.project_ray_normal(sp)), c, "왕복 %s" % str(c))
	# 높이 1단계 = 화면 40px(확대 1)
	cam.size = V.ortho_size(cam.get_viewport().get_visible_rect().size.y, 1.0)
	var a := cam.unproject_position(V.pos(Vector2i(0, 5), 0))
	var b := cam.unproject_position(V.pos(Vector2i(0, 5), 1))
	assert_near(a.y - b.y, V.STEP_PX, 0.5, "높이 1단계 = 40px")


func test_dungeon_kit_loads() -> void:
	var kit: RefCounted = DungeonKit.open()
	assert_eq(kit.px, 64, "키트 한 칸 64px")
	assert_true(kit.has("floor_flag") and kit.has("wall_stone") and kit.has("brazier"))
	assert_true(kit.texture("brazier", "lit") != null, "키트 그림")


func test_map_view_builds_terrain() -> void:
	var g := make_grid(["....", "..2.", "...."])
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {})
	var floors: ArrayMesh = view.chunk_mesh("floor")
	assert_true(floors.get_surface_count() == 1, "바닥 그물")
	var verts: PackedVector3Array = floors.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	assert_eq(verts.size(), 12 * 4, "칸마다 네모 하나")
	assert_true(verts.has(Vector3(2, 2, 1)) and verts.has(Vector3(3, 2, 2)), "높은 칸 바닥은 높이 2에")
	var arrs: Array = floors.surface_get_arrays(0)
	var uv: PackedVector2Array = arrs[Mesh.ARRAY_TEX_UV]
	var uv2: PackedVector2Array = arrs[Mesh.ARRAY_TEX_UV2]
	assert_eq(uv2.size(), uv.size(), "바닥 변형 b 조각(UV2) — 셰이더가 a·b를 섞는다")
	assert_true(uv2[0] != uv[0], "기본 돌바닥(floor_flag)은 변형 a·b가 다른 조각")
	assert_true(view._chunk_mi(Vector2i.ZERO, "floor").material_override.shader.resource_path.ends_with("floor.gdshader"))
	# 셰이더용 칸 데이터: 높이·바닥 있음, 바닥 조각(종류 경계 섞기)
	var info: Image = view._info_tex.get_image()
	assert_eq(info.get_size(), Vector2i(4, 3))
	assert_eq(info.get_pixel(2, 1).r8, 2, "칸 높이")
	assert_eq(info.get_pixel(0, 0).g8, 1, "바닥 있음")
	var cells: Image = view._cells_tex.get_image()
	var flag_a: Vector2i = view.kit.tile_of("floor_flag.a")["base"]
	assert_eq(Vector2i(cells.get_pixel(0, 0).r8, cells.get_pixel(0, 0).g8), flag_a, "변형 a 묶음 첫 조각")
	var faces: ArrayMesh = view.chunk_mesh("face")
	assert_true(faces.get_surface_count() == 1, "높은 칸 남쪽 절벽 면")
	var fv: PackedVector3Array = faces.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	for v: Vector3 in fv:
		assert_near(v.z, 2.0, 0.001, "절벽 면은 높은 칸 남쪽 변에 세운다")


## 물 표면: 표면 칸과 둘레에 네모(셰이더가 흔든 가장자리를 그림), 칸 데이터에 팔레트 번호
func test_map_view_water_edges() -> void:
	var g := make_grid([".....", ".....", "....."])
	var surfaces: Node = make_surfaces(g)
	surfaces.place_surface([Vector2i(2, 1)], "water", {"turns": -1})
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {})
	var verts: PackedVector3Array = view.chunk_mesh("water").surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
	assert_eq(verts.size(), 9 * 4, "물 칸 + 둘레 8칸")
	var surf: Image = view._surf_tex.get_image()
	assert_eq(surf.get_pixel(2, 1).b8, 1, "물 칸 팔레트 1")
	assert_eq(surf.get_pixel(0, 0).b8, 0, "표면 없음")


## 자연 지형: 그려진 면은 칸 가운데에서 규칙 높이 가까이, 평지는 그대로, 2단계 차는 가파른 바위(가파름 높음),
## 2칸마다 1단계씩 오르는 길은 계단 없이 고르게 오르고, 절벽 외곽선은 칸 경계에 붙지 않는다(흔들림)
func test_natural_terrain_slopes_and_cliffs() -> void:
	const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")
	var g := make_grid(["000000", "033330", "033330", "033330", "000000", "000000"])
	var t: RefCounted = TerrainNatural.new(g)
	assert_near(t.ground_at(Vector2(2.5, 2.5)), 3.0, 0.3, "고원 가운데 ≈ 3")
	assert_near(t.ground_at(Vector2(0.5, 5.5)), 0.0, 0.05, "먼 평지는 그대로")
	assert_true(t.linked(Vector2i(0, 4), Vector2i(0, 5)), "같은 높이는 이어짐")
	assert_false(t.linked(Vector2i(2, 3), Vector2i(2, 4)), "높이 차 3은 절벽")
	assert_true(t.cliff_edges().has([Vector2i(2, 3), Vector2i(2, 4)]), "절벽 변 목록")
	assert_true(t.steep_at(Vector2(2.5, 4.0)) > 0.5, "절벽 자리는 가파르다")
	assert_true(t.steep_at(Vector2(0.5, 5.5)) < 0.01, "평지는 가파르지 않다")
	# 절벽 외곽선이 칸 경계(z = 4)를 따라 곧지 않다: 경계 위 높이가 x마다 다르다
	var hs := []
	for k in 13:
		hs.append(t.ground_at(Vector2(1.5 + k * 0.25, 4.0)))
	assert_true(hs.max() - hs.min() > 0.3, "외곽선이 흔들린다(%.2f)" % (hs.max() - hs.min()))
	var zero := PackedFloat32Array()
	zero.resize(7 * 7)
	var mesh: ArrayMesh = t.build_floor(zero, Rect2i(0, 0, 6, 6))
	assert_true(mesh.get_surface_count() == 1, "바닥·절벽 한 그물")
	assert_true(mesh.surface_get_arrays(0)[Mesh.ARRAY_NORMAL].size() > 0, "법선(바위 그림 고르기)")
	# 계단 없는 비탈: 높이 3,3,2,2,1,1,0,0 길을 따라 내려가는 기울기가 고르다(평평한 층이 없다)
	var r := make_grid(["3", "3", "2", "2", "1", "1", "0", "0", "0"])
	var tr: RefCounted = TerrainNatural.new(r)
	var prev: float = tr.ground_at(Vector2(0.5, 1.5))
	for k in range(1, 21):
		var y := 1.5 + k * 0.25
		var hgt: float = tr.ground_at(Vector2(0.5, y))
		assert_true(prev - hgt > 0.02, "비탈 중간에 평평한 층이 없다(y %.2f)" % y)
		prev = hgt


## 자연 지형 계산 기억(렉 줄이기 3차): 같은 높이·벽이면 기억한 결과 = 계산한 결과, 높이가 바뀌면 다시 계산한다(파일 기억도 같은 값).
func test_natural_terrain_cache() -> void:
	const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")
	var rows := ["000000", "033330", "032130", "033330", "000000"]
	TerrainNatural.cache_on = false
	var plain: RefCounted = TerrainNatural.new(make_grid(rows))
	TerrainNatural.cache_on = true
	var first: RefCounted = TerrainNatural.new(make_grid(rows))
	var again: RefCounted = TerrainNatural.new(make_grid(rows))
	for k: String in ["_h", "_pos", "_nrm", "_steep", "_ao", "_shadow", "_valid", "_calm", "_sun_max"]:
		assert_eq(hash(again.get(k)), hash(plain.get(k)), "기억 = 계산 %s" % k)
		assert_eq(hash(first.get(k)), hash(plain.get(k)), "처음 계산도 같음 %s" % k)
	assert_eq(str(again.vh), str(plain.vh), "비탈 층 같음")
	assert_near(again.ground_at(Vector2(2.3, 2.6)), plain.ground_at(Vector2(2.3, 2.6)), 0.0001, "그려진 높이 같음")
	# 높이가 다르면 다른 결과
	var g2 := make_grid(rows)
	g2.set_height(Vector2i(3, 2), 3)
	var changed: RefCounted = TerrainNatural.new(g2)
	assert_true(hash(changed._h) != hash(plain._h), "높이가 바뀌면 다시 계산")
	# 파일 기억: 쓰고 메모리를 비운 뒤 읽어도 같다(시험 폴더 대신 user:// — 끝나고 지운다)
	TerrainNatural.disk_cache = true
	TerrainNatural._mem.clear()
	TerrainNatural._mem_order.clear()
	var wrote: RefCounted = TerrainNatural.new(make_grid(rows))
	TerrainNatural._mem.clear()
	TerrainNatural._mem_order.clear()
	var read: RefCounted = TerrainNatural.new(make_grid(rows))
	var key: String = read._cache_key()
	DirAccess.remove_absolute("%s/%s.bin" % [TerrainNatural.CACHE_DIR, key])
	TerrainNatural.disk_cache = false
	assert_eq(hash(wrote._shadow), hash(plain._shadow), "파일에 쓴 것 = 계산")
	assert_true(read.from_cache and again.from_cache and not first.from_cache, "기억에서 꺼냄(파일·메모리)")
	assert_eq(hash(read._pos), hash(plain._pos), "파일에서 읽은 것 = 계산")
	assert_eq(str(read.vh), str(plain.vh), "파일에서 읽은 비탈 층 같음")


## 자연 지형 맵: 바닥·바위 면·장식·사다리, 하이라이트가 쓰는 바닥 높이
func test_map_view_natural_terrain() -> void:
	var g := make_grid(["33333", "33333", "00000", "00000"])
	g.set_flag(Vector2i(2, 2), "climb")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "natural"}})
	assert_true(view.natural != null, "art.terrain = natural")
	assert_true(view.chunk_mesh("floor").get_surface_count() == 1, "지형 그물(바닥·절벽)")
	assert_near(view.ground_at(Vector2(1.5, 0.5)), 3.0, 0.3)
	var ladder := false
	for n: Node in sorted.get_children():
		ladder = ladder or n.get_meta("kit_id", "") == "ladder"
	assert_true(ladder, "오르기 지점 절벽 면에 사다리")


## 자연 지형 비탈: 그려진 바닥(쌍선형 언덕 면)을 누르면 그 칸 — 규칙 정수 높이 기둥으로 고르면 비탈에서 이웃 칸이 잡혀 클릭이 씹혔다(2026-12-06)
func test_pick_drawn_follows_natural_slope() -> void:
	var g := make_grid(["4444444", "3333333", "2222222", "1111111", "0000000", "0000000"])
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "natural"}})
	var bad_old := 0
	for c: Vector2i in g.all_cells():
		for off: Vector2 in [Vector2(0.5, 0.5), Vector2(0.3, 0.75), Vector2(0.7, 0.25)]:
			var pt := Vector2(c) + off
			var r: Array = V.ray_through(Vector3(pt.x, view.ground_at(pt), pt.y))
			assert_eq(V.pick_drawn(g, r[0], r[1], view.ground_at, {}, 6.0), c, "그려진 비탈 %s %s" % [str(c), str(off)])
			if V.pick(g, r[0], r[1]) != c:
				bad_old += 1
	assert_true(bad_old > 0, "옛 기둥 고르기는 비탈에서 어긋났다(이 시험이 의미 있음)")
	# 서 있는 그림(상자) 윗부분을 눌러도 그 칸
	var box := Vector2i(3, 3)
	var gb: float = view.ground_at(Vector2(box) + Vector2(0.5, 0.5))
	var rb: Array = V.ray_through(Vector3(3.5, gb + 0.6, 3.5))
	assert_eq(V.pick_drawn(g, rb[0], rb[1], view.ground_at, {box: 0.7}, 6.0), box, "상자 그림 윗부분")


func test_touch_second_tap_near_first_confirms_across_cell_edge() -> void:
	var rg := _router()
	var r: RefCounted = rg[0]
	var got: Array = rg[1]
	r.handle(_touch(0, Vector2(195, 150), true), 0)
	r.handle(_touch(0, Vector2(195, 150), false), 100)
	var sticky := []
	r.confirm.connect(func(_p: Vector2) -> void: sticky.append(r.sticky))
	r.handle(_touch(0, Vector2(210, 152), true), 300)
	r.handle(_touch(0, Vector2(210, 152), false), 400)
	assert_eq(got.back()[0], "confirm", "첫 탭 가까이(칸 경계 너머) 두 번째 탭도 실행")
	assert_eq(sticky, [true], "받는 쪽은 미리본 칸을 쓴다")
	assert_false(r.sticky, "실행 뒤 되돌림")


func _router() -> Array:
	var r: RefCounted = InputRouter.new()
	r.cell_at = func(pos: Vector2) -> Vector2i: return Vector2i(int(pos.x) / 100, int(pos.y) / 100)
	var got: Array = []
	r.preview.connect(func(p: Vector2) -> void: got.append(["preview", p]))
	r.confirm.connect(func(p: Vector2) -> void: got.append(["confirm", p]))
	r.info.connect(func(p: Vector2) -> void: got.append(["info", p]))
	r.pan.connect(func(d: Vector2) -> void: got.append(["pan", d]))
	r.zoom.connect(func(f: float, _p: Vector2) -> void: got.append(["zoom", f]))
	return [r, got]


func _touch(index: int, pos: Vector2, pressed: bool) -> InputEventScreenTouch:
	var e := InputEventScreenTouch.new()
	e.index = index
	e.position = pos
	e.pressed = pressed
	return e


func _drag(index: int, pos: Vector2, rel: Vector2) -> InputEventScreenDrag:
	var e := InputEventScreenDrag.new()
	e.index = index
	e.position = pos
	e.relative = rel
	return e


func test_mouse_hover_previews_click_confirms() -> void:
	var rg := _router()
	var r: RefCounted = rg[0]
	var got: Array = rg[1]
	var mv := InputEventMouseMotion.new()
	mv.position = Vector2(150, 150)
	r.handle(mv, 0)
	assert_eq(got[0][0], "preview", "올리기 = 미리보기")
	var down := InputEventMouseButton.new()
	down.button_index = MOUSE_BUTTON_LEFT
	down.pressed = true
	down.position = Vector2(150, 150)
	r.handle(down, 10)
	var up := down.duplicate()
	up.pressed = false
	r.handle(up, 20)
	assert_eq(got.back()[0], "confirm", "클릭 = 실행")


func test_touch_first_tap_previews_second_confirms() -> void:
	var rg := _router()
	var r: RefCounted = rg[0]
	var got: Array = rg[1]
	r.handle(_touch(0, Vector2(150, 150), true), 0)
	r.handle(_touch(0, Vector2(150, 150), false), 100)
	assert_eq(got.map(func(x: Array) -> String: return x[0]), ["preview"], "첫 탭 = 미리보기")
	r.handle(_touch(0, Vector2(160, 140), true), 300)
	r.handle(_touch(0, Vector2(160, 140), false), 400)
	assert_eq(got.back()[0], "confirm", "같은 칸 두 번째 탭 = 실행")
	r.handle(_touch(0, Vector2(350, 150), true), 600)
	r.handle(_touch(0, Vector2(350, 150), false), 700)
	assert_eq(got.back()[0], "preview", "다른 칸 탭은 다시 미리보기")


func test_touch_ignores_emulated_mouse() -> void:
	# 창·버튼이 터치를 받도록 마우스 흉내를 켰다: 흉내 낸 마우스는 상태기계가 버려야 두 번 실행되지 않는다
	assert_true(ProjectSettings.get_setting("input_devices/pointing/emulate_mouse_from_touch"), "터치 → 마우스 흉내 켬(GUI 터치)")
	var rg := _router()
	var r: RefCounted = rg[0]
	var got: Array = rg[1]
	var mv := InputEventMouseMotion.new()
	mv.position = Vector2(150, 150)
	mv.device = InputEvent.DEVICE_ID_EMULATION
	r.handle(mv, 0)
	var down := InputEventMouseButton.new()
	down.button_index = MOUSE_BUTTON_LEFT
	down.pressed = true
	down.position = Vector2(150, 150)
	down.device = InputEvent.DEVICE_ID_EMULATION
	r.handle(down, 10)
	var up := down.duplicate()
	up.pressed = false
	r.handle(up, 20)
	assert_eq(got.size(), 0, "흉내 낸 마우스는 무시")
	r.handle(_touch(0, Vector2(150, 150), true), 30)
	r.handle(_touch(0, Vector2(150, 150), false), 40)
	assert_eq(got.map(func(x: Array) -> String: return x[0]), ["preview"], "터치는 그대로 받는다")


func test_touch_long_press_drag_and_pinch() -> void:
	var rg := _router()
	var r: RefCounted = rg[0]
	var got: Array = rg[1]
	r.handle(_touch(0, Vector2(50, 50), true), 0)
	r.update(600)
	assert_eq(got.back()[0], "info", "길게 누르기 = 정보")
	r.handle(_touch(0, Vector2(50, 50), false), 700)
	assert_eq(got.back()[0], "info", "길게 누른 뒤 떼도 실행하지 않는다")
	got.clear()
	r.handle(_touch(0, Vector2(50, 50), true), 1000)
	r.handle(_drag(0, Vector2(90, 50), Vector2(40, 0)), 1010)
	r.handle(_drag(0, Vector2(120, 50), Vector2(30, 0)), 1020)
	r.handle(_touch(0, Vector2(120, 50), false), 1030)
	assert_eq(got.map(func(x: Array) -> String: return x[0]), ["pan", "pan"], "끌기 = 화면 이동(탭 아님)")
	got.clear()
	r.handle(_touch(0, Vector2(100, 100), true), 2000)
	r.handle(_touch(1, Vector2(200, 100), true), 2001)
	r.handle(_drag(1, Vector2(300, 100), Vector2(100, 0)), 2010)
	assert_eq(got.back()[0], "zoom")
	assert_near(got.back()[1], 2.0, 0.001, "핀치 = 확대")


## 표현 계층 스크립트가 모두 컴파일되는지(화면을 띄우지 않는 테스트에서 놓치기 쉽다).
func test_all_scene_scripts_compile() -> void:
	for path: String in ["res://scenes/battle/battle_scene.gd", "res://scenes/battle/actor_view.gd", "res://scenes/battle/map_view.gd",
			"res://scenes/battle/input_router.gd", "res://scenes/ui/character_creation.gd", "res://scenes/battle/test_roster.gd",
			"res://scenes/ui/hotbar.gd", "res://scenes/ui/ui_style.gd", "res://scenes/ui/character_sheet.gd", "res://scenes/ui/minimap.gd", "res://scenes/battle/vfx.gd", "res://scenes/ui/action_icons.gd",
			"res://scenes/battle/view3d.gd", "res://scenes/kit/kit3d.gd", "res://scenes/battle/terrain_natural.gd",
			"res://scenes/ui/screen_fade.gd", "res://scenes/ui/defeat_screen.gd", "res://scenes/ui/crest_icon.gd", "res://scenes/ui/level_up_window.gd"]:
		var s: Script = load(path)
		assert_true(s != null and s.can_instantiate(), "%s 컴파일 실패" % path)
