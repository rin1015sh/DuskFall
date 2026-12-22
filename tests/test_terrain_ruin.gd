extends "res://tests/test_case.gd"
## 유적 지형(art.terrain = "ruin", scenes/battle/terrain_ruin.gd — 2026-12-19): 규칙 높이는 그대로, 그림만 바위 기둥·쌓은 돌·계단.

const MapView := preload("res://scenes/battle/map_view.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")


func _ruin_rows() -> Array:
	return ["......", "......", "......", "......"]


## 유적 지형 맵은 재질 키마다 rt_ 그물을 만들고, 옛 바닥 그물은 만들지 않는다.
func test_ruin_chunk_meshes() -> void:
	var g := make_grid(_ruin_rows(), "grass")
	for x in 6:
		g.set_height(Vector2i(x, 0), 3)
		g.set_height(Vector2i(x, 1), 3)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false}})
	assert_true(view.ruin_t != null, "유적 지형")
	assert_true(view.natural == null)
	var d: Dictionary = view._chunks.get(Vector2i(0, 0), {})
	assert_true(d.has("rt_rock"), "높이 3 절벽은 바위 기둥(기본 — 풀 윗면)")
	assert_true(d.has("rt_grass"), "풀 윗면")
	assert_false(d.has("floor"), "옛 바닥 그물 없음")
	assert_true((d["rt_rock"] as MeshInstance3D).mesh.get_surface_count() > 0)


## 바닥 높이는 칸 높이 그대로(윗면은 평평 — 흔들림은 가로만), 계단은 높은 쪽 끝 ~ 낮은 쪽 끝 비탈.
func test_ruin_ground_and_stairs() -> void:
	var g := make_grid(_ruin_rows(), "grass")
	for x in 3:
		for y in 4:
			g.set_height(Vector2i(x, y), 4)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_stairs": [[2, 1, "<"]]}})
	assert_near(view.ground_at(Vector2(0.5, 2.5)), 4.0, 0.001, "평평한 윗면")
	assert_near(view.ground_at(Vector2(4.5, 2.5)), 0.0, 0.001)
	var hi: float = view.ground_at(Vector2(2.05, 1.5))
	var mid: float = view.ground_at(Vector2(2.5, 1.5))
	var lo: float = view.ground_at(Vector2(2.95, 1.5))
	assert_true(hi > mid and mid > lo, "계단은 서쪽(오르는 쪽)이 높다")
	assert_near(mid, 2.0, 0.01, "가운데 = 반 높이")
	var d: Dictionary = view._chunks.get(Vector2i(0, 0), {})
	assert_true(d.has("rt_rock_top") or d.has("rt_block_top"), "계단 디딤판(바위 윗면 또는 다듬은 돌 — 2026-12-20)")


## 절벽 종류: art.ruin_cliff 글자가 정하고, 없으면 박석·판석 윗면 = 쌓은 돌, 나머지 = 바위.
func test_ruin_cliff_kind() -> void:
	var g := make_grid(_ruin_rows(), "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_cliff": ["mnnnnn"]}})
	var rt: RefCounted = view.ruin_t
	assert_eq(rt.cliff_kind(Vector2i(0, 0)), "m")
	assert_eq(rt.cliff_kind(Vector2i(1, 0)), "n")
	assert_eq(TerrainRuin.FLOOR_KEYS["floor_flag"], "flag")
	assert_true("flag" in TerrainRuin.BUILT)


## 바위 벽(art.ruin_walls rock): 벽 칸은 쌓은 돌이 아닌 바위 덩어리 — 안쪽일수록 높고 이끼 윗면.
func test_ruin_rock_walls() -> void:
	var g := make_grid(["######", "######", "######", "......", "......"], "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_walls": "rock"}})
	var rt: RefCounted = view.ruin_t
	assert_true(rt.rock_walls)
	assert_eq(rt.cliff_kind(Vector2i(2, 2)), "n")
	assert_eq(rt.top_key(Vector2i(2, 2)), "rock_top")
	assert_eq(rt.top_key(Vector2i(2, 0)), "moss")
	assert_true(rt.rock_h(Vector2i(2, 0)) > rt.rock_h(Vector2i(2, 2)) - 0.71)
	assert_true(rt.rock_h(Vector2i(2, 2)) >= 1.5)


## ruin_walls_built 재질의 벽(건물·담)은 바위가 아닌 쌓은 돌로 남는다.
func test_ruin_rock_walls_keep_built() -> void:
	var g := make_grid(["######", "#....#", "######", "......"], "grass")
	for x in 6:
		g.set_material(Vector2i(x, 2), "stone")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_walls": "rock", "ruin_walls_built": ["stone"]}})
	var rt: RefCounted = view.ruin_t
	assert_true(rt.is_rock(Vector2i(2, 0)))
	assert_false(rt.is_rock(Vector2i(2, 2)))
	assert_eq(rt.cliff_kind(Vector2i(2, 2)), "m")


## 시범 맵 sunken_ruin은 유적 지형이고 계단 칸은 오르기 지점이다(높이 2 차이를 걸어서 오르내림).
func test_sunken_ruin_map_data() -> void:
	var m: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/sunken_ruin.json"))
	assert_eq(String(m["art"]["terrain"]), "ruin")
	var climbs := {}
	for fl: Dictionary in m["flags"]:
		if "climb" in fl["flags"]:
			climbs[Vector2i(int(fl["cell"][0]), int(fl["cell"][1]))] = true
	for s: Array in m["art"]["ruin_stairs"]:
		assert_true(climbs.has(Vector2i(int(s[0]), int(s[1]))), "계단 %s는 오르기 지점" % [s])


## 유적 소품(art.ruin_build — scenes/battle/ruin_props.gd, 3단계): 다리는 갑판 높이를 칸에 남기고, 소품은 재질 키별 그물로 쌓인다.
func test_ruin_props_build() -> void:
	var g := make_grid(["........", "........", "........", "........"], "grass")
	for x in 8:
		g.set_height(Vector2i(x, 0), 3)
	for x in [0, 7]:
		g.set_height(Vector2i(x, 2), 2)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var build := [
		{"kind": "column", "x": 2.5, "z": 1.5, "h": 2.0},
		{"kind": "tree", "x": 5.5, "z": 1.5},
		{"kind": "bridge", "z": 2.5, "x0": 0.6, "x1": 7.4, "deck": 2, "piers": [3.0, 5.0], "water": [[3, 2]]},
		{"kind": "falls", "x0": 3.0, "x1": 4.0, "top": 3.0, "bot": 0.0, "z": 1.0},
	]
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_build": build}})
	var names := []
	for ch: Node in view.get_children():
		names.append(String(ch.name))
	for ch: Node in sorted.get_children():
		names.append(String(ch.name))
	assert_true(names.has("ruin_masonry") or _has_desc(root, "ruin_masonry"), "다리·기둥 돌 그물")
	assert_false(_has_desc(root, "ruin_bark"), "나무는 그물이 아니라 키트 그림(kit_trees)")
	assert_eq(float(view._bridge_h.get(Vector2i(7, 2), -1.0)), 2.0, "땅이 갑판 높이인 다리 끝 칸")
	assert_eq(String(view._bridge_vis.get(Vector2i(3, 2), "")), "water", "물 위 다리 칸")


func _has_desc(n: Node, nm: String) -> bool:
	if String(n.name) == nm:
		return true
	for ch: Node in n.get_children():
		if _has_desc(ch, nm):
			return true
	return false


## 4단계 옮긴 맵(tools/style_lab/ruin/dress_maps.py): 유적 지형·물 색, 소품이 막는 칸(art.ruin_block)은 모두 규칙에서도 막힘.
func test_dressed_map_blocks() -> void:
	var m: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/ashbrook_vale.json"))
	var art: Dictionary = m["art"]
	assert_eq(String(art["terrain"]), "ruin")
	assert_true(art.has("water"), "물 색")
	assert_true((art["ruin_build"] as Array).size() > 0, "건축 소품")
	var imp := {}
	for fl: Dictionary in m["flags"]:
		if "impassable" in fl["flags"]:
			imp[Vector2i(int(fl["cell"][0]), int(fl["cell"][1]))] = true
	for c: Array in art["ruin_block"]:
		assert_true(imp.has(Vector2i(int(c[0]), int(c[1]))), "소품 칸 %s 막힘" % [c])


func _stair_view(gap_key := "") -> RefCounted:
	var g := make_grid(["........", "........", "........", "........", "........", "........", "........", "........"], "grass")
	for y in 8:
		for x in range(y, 8):
			if gap_key != "":
				g.set_material(Vector2i(x, y), gap_key)
			else:
				g.set_height(Vector2i(x, y), 2)  # 오른쪽 위가 높은 계단꼴
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false}})
	return view.ruin_t


## 계단꼴(대각) 절벽 곁 평지 칸은 네모 하나로 그리지 않는다 — 네 꼭짓점 중 움직이는 점이 있으면
## 안 움직인 네모와 틈이 나 배경이 비쳤다(2026-12-20 절벽 마루 검은 화살촉).
func test_ruin_uniform_quad_checks_all_corners() -> void:
	var ct: RefCounted = _stair_view().contour
	assert_false(ct.is_flat(Vector2i(4, 3)), "움직이는 꼭짓점이 있으면 네모 하나로 그리지 않는다")
	assert_true(ct.is_flat(Vector2i(7, 0)), "경계에서 먼 칸은 네모 하나")


## 경계선(2026-12-22): 계단꼴 절벽·재질 경계가 한 줄로 펴진다 — 계단 꼭짓점들이 대각선에서 0.12칸 안(안 펴면 ±0.35), 칸 가운데는 안 넘는다
func test_ruin_contour_straightens_steps() -> void:
	for key: String in ["", "dirt"]:
		var ct: RefCounted = _stair_view(key).contour
		for i in range(3, 6):
			for c: Vector2i in [Vector2i(i, i), Vector2i(i, i + 1)]:  # 오목·볼록 꼭짓점
				var p: Vector2 = Vector2(c) + ct.at(c.x * 3, c.y * 3)
				assert_true(absf(p.y - p.x - 0.5) / sqrt(2.0) < 0.16, "%s 꼭짓점 %s → %s" % [key, c, p])
		for i in ct._d.size():
			assert_true(ct._d[i].length() <= 0.421, "칸 가운데를 넘지 않는다")


## 쌓은 돌 절벽과 계단은 곧다(상자·디딤판이 경계점과 어긋나면 틈) — 평평한 포석 길 가장자리는 펴진다
func test_ruin_contour_keeps_masonry() -> void:
	var g := make_grid(["......", "......", "......", "......", "......", "......"], "grass")
	for y in 3:
		for x in range(y + 1, 6):
			g.set_height(Vector2i(x, y), 2)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_cliff": ["mmmmmm", "mmmmmm", "mmmmmm", "mmmmmm", "mmmmmm", "mmmmmm"]}})
	assert_eq(view.ruin_t.contour.at(6, 3), Vector2.ZERO, "쌓은 돌 꼭짓점 그대로")


## 유적 건축 목록의 나무·덤불은 키트 그림으로 선다(2026-12-22 — 잎 판 뭉치 대신), 붉은 잎은 tree_russet
func test_ruin_trees_are_kit_props() -> void:
	var RP := preload("res://scenes/battle/ruin_props.gd")
	var kit: RefCounted = preload("res://scenes/kit/dungeon_kit.gd").open()
	var ps: Array = RP.kit_trees([{"kind": "tree", "x": 5.5, "z": 1.5, "leaf": "leaves_red"}, {"kind": "tree", "x": 2.5, "z": 1.5}, {"kind": "column", "x": 1, "z": 1}])
	assert_eq(ps.size(), 2)
	assert_eq(String(ps[0]["id"]), "tree_russet")
	assert_eq(String(ps[1]["id"]), "tree_broadleaf")
	for p: Dictionary in ps:
		assert_true(kit.has(p["id"]) and String(p["v"]) in kit.variants(p["id"]), "키트에 있는 그림")
	assert_eq(ps[0]["at"], [5, 1])


## 환경 재질 생성기(tools/art/make_env_textures.py) 결과: 바닥·벽 재질은 256도트(8칸) 이음매 없는 판.
func test_env_textures_size() -> void:
	for k: String in ["flag", "cobble", "grass", "grass_dry", "moss", "dirt", "rock_top", "rock", "masonry", "ashlar"]:
		var tex: Texture2D = load(TerrainRuin.TEX_DIR + k + ".png")
		assert_true(tex != null, k)
		assert_eq(tex.get_width(), 256, k)
		assert_eq(tex.get_height(), 256, k)


## 재질 경계(2026-12-20): 위 겹만 사라지고 밑깔개는 맞닿은 이웃 재질 — 흙·판석 경계에 초록 풀 띠가 끼지 않는다.
func test_ruin_blend_underlay_is_neighbour() -> void:
	assert_eq(TerrainRuin.under_key({"dirt": 2, "grass": 1}), "dirt")
	assert_eq(TerrainRuin.under_key({"dirt": 1, "grass": 1}), "grass", "같으면 풀")
	assert_eq(TerrainRuin.under_key({}), "grass")
	assert_true(TerrainRuin._rank("flag") > TerrainRuin._rank("dirt") and TerrainRuin._rank("dirt") > TerrainRuin._rank("grass"))


## 바위 벽 윗면 높이: 이웃 칸끼리 대개 같은 단(칸마다 따로 흔들던 모자이크 아님).
func test_ruin_rock_tops_grouped() -> void:
	var rows: Array = []
	for y in 12:
		rows.append("############")
	rows.append("............")
	var g := make_grid(rows, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "ruin_walls": "rock"}})
	var rt: RefCounted = view.ruin_t
	var same := 0
	var all := 0
	for y in range(0, 8):
		for x in 11:
			all += 1
			if is_equal_approx(rt.rock_h(Vector2i(x, y)), rt.rock_h(Vector2i(x + 1, y))):
				same += 1
	assert_true(same * 2 > all, "가로 이웃 절반 넘게 같은 높이(%d/%d)" % [same, all])


## 칸에 맞추지 않는 눕힌 바닥 무늬는 세로 1/sin P(그림 1도트 = 화면 1도트), 깔개(가구·칸에 맞춘 판)는 그대로(2026-12-20).
func test_free_decals_stretched() -> void:
	var K3 := preload("res://scenes/kit/kit3d.gd")
	var kit: RefCounted = preload("res://scenes/kit/dungeon_kit.gd").open()
	var a: Node3D = own(K3.make(kit, "footprints", ""))
	var b: Node3D = own(K3.make(kit, "carpet", ""))
	assert_near(a.scale.y, 1.0 / 0.7806247498, 0.001, "발자국 펴짐")
	assert_near(b.scale.y, 1.0, 0.001, "깔개 그대로")


## 다리·쌓은 돌 틈(2026-12-20): 홍예 채움·바닥 판석은 틈 없이, 쌓은 돌 뒤판(줄눈)은 검정이 아니다.
func test_ruin_no_hairline_gaps() -> void:
	var src := FileAccess.get_file_as_string("res://scenes/battle/ruin_props.gd")
	assert_true(src.contains("Vector3(w * 0.5, 0.06, hw + 0.05)"), "다리 판 틈 없음(홍예 채움은 test_ruin_bridge_arch_smooth)")
	assert_true(src.contains("Vector3(w * 0.5, 0.14, 0.09)"), "난간 조각 틈 없음(2026-12-20 — 틈으로 세로 실선)")
	var tr := FileAccess.get_file_as_string("res://scenes/battle/terrain_ruin.gd")
	assert_false(tr.contains("Color(0.3, 0.3, 0.32)"), "검은 줄눈 뒤판 없음")


## 쌓은 돌·바위 판(2026-12-20): 돌 경계는 세계 위치 수열 — 칸 경계에서 잘린 두 조각은 틈 없이 같은 돌, 진짜 경계만 1도트 틈
func test_ruin_wall_blocks_continuous() -> void:
	var a: Array = TerrainRuin.course_blocks(3, 17, 5.0, 6.0, 0.8, 0.125)
	var b: Array = TerrainRuin.course_blocks(3, 17, 6.0, 7.0, 0.8, 0.125)
	var last: Array = a[-1]
	var first: Array = b[0]
	if is_equal_approx(float(last[1]), 6.0):
		assert_true(is_equal_approx(float(first[0]), 6.0), "칸 경계에서 이어짐")
		assert_true(is_equal_approx(float(last[2]), float(first[2])), "같은 돌")
	else:
		assert_true(float(first[0]) - float(last[1]) > 0.02 and float(first[0]) - float(last[1]) < 0.04, "진짜 경계 틈 1도트")
	for i in a.size() - 1:
		var gap := float(a[i + 1][0]) - float(a[i][1])
		assert_true(gap > 0.02 and gap < 0.04, "돌 사이 틈 1도트")
	assert_true(not a.is_empty() and float(a[0][0]) >= 5.0 and float(a[-1][1]) <= 6.0, "칸 안")


func test_ruin_wall_courses_on_grid() -> void:
	var cs: Array = TerrainRuin.wall_courses(0.0, 2.0)
	assert_eq(cs.size(), 4)
	assert_true(is_equal_approx(float(cs[1][0]), 0.5))
	var cs2: Array = TerrainRuin.wall_courses(0.1, 1.5)
	assert_true(float(cs2[0][1]) - float(cs2[0][0]) >= 0.2, "얇은 토막 없음")
	assert_true(is_equal_approx(float(cs2[-1][1]), 1.5))


## 다리(2026-12-20): 홍예 채움은 곡선을 따라 한 판(상자 계단 없음), 기둥 물가 테
func test_ruin_bridge_arch_smooth() -> void:
	var src := FileAccess.get_file_as_string("res://scenes/battle/ruin_props.gd")
	assert_true(src.contains("_span_fill(s0, s1, cx, r, spring, deck, zc, hw, end_span, wset)"), "홍예 채움 곡선(끝 칸은 물 위만)")
	assert_true(src.contains("_arch_ring(cx, spring, zc + hw, r, 1.0)"), "같은 타원 고리")
	assert_true(src.contains("_pier_foam(p, piers, zc, hw)"), "기둥 물가 테")
	assert_false(src.contains("var w := minf(0.25, s1 - x)"), "0.25 상자 계단 없음")



## 재질 경계 알파(2026-12-20): 사라지는 변 0 → 0.5 → 1(칸의 2/3), 모서리 이웃만 낮아도 그 모서리가 사라진다
func test_ruin_fade_alpha_ramp() -> void:
	var f := [true, false, false, false, false, false, false, false]
	assert_eq(TerrainRuin.fade_alpha(f, 0, 1), 0.0)
	assert_eq(TerrainRuin.fade_alpha(f, 1, 1), 0.5)
	assert_eq(TerrainRuin.fade_alpha(f, 2, 1), 1.0)
	var corner := [false, false, false, false, true, false, false, false]
	assert_eq(TerrainRuin.fade_alpha(corner, 0, 0), 0.0)
	assert_eq(TerrainRuin.fade_alpha(corner, 1, 1), 0.5)
	assert_eq(TerrainRuin.fade_alpha(corner, 3, 0), 1.0)


## 입체감(2026-12-20): 남쪽 면이 윗면보다 확실히 어둡다(채움 빛 끔), 소품은 땅 닿는 그늘, 계단은 단 구간마다 옆면
func test_ruin_form_shading() -> void:
	var sh := FileAccess.get_file_as_string("res://scenes/battle/ruin_terrain.gdshader")
	assert_true(sh.contains("uniform float sun_k = 0.78;") and sh.contains("uniform float fill_k = 0.0;"), "앞면 ≈ 윗면 0.75")
	var pr := FileAccess.get_file_as_string("res://scenes/battle/ruin_props.gd")
	assert_true(pr.contains("_contact(p)") and pr.contains("const CONTACT"), "소품 땅 그늘")
	var tr := FileAccess.get_file_as_string("res://scenes/battle/terrain_ruin.gd")
	assert_true(tr.contains("var tread_key :=") and tr.contains("_quad1(side_key, _yv(f + sn * w, lo), _yv(b + sn * w, lo)"), "계단 단 구간 옆면")


## 절벽 바위 덩이(2026-12-20 최적화 — 그물 격자 22만 삼각형 대신 셰이더): 면은 평평한 사각형 하나씩, UV.x = 면 번호,
## 덩이 둔덕·그늘은 ruin_terrain.gdshader의 rock_relief가 화소마다 셈. 바위 재질만 relief 켬
func test_ruin_rock_relief_in_shader() -> void:
	var sh := FileAccess.get_file_as_string("res://scenes/battle/ruin_terrain.gdshader")
	assert_true(sh.contains("uniform bool relief") and sh.contains("vec3 rock_relief("), "셰이더 둔덕")
	assert_true(sh.contains("relief_ao"), "골 그늘")
	var shader: Shader = load("res://scenes/battle/ruin_terrain.gdshader")
	assert_true(bool(TerrainRuin.make_mat("rock", shader).get_shader_parameter("relief")), "바위 relief 켬")
	assert_false(bool(TerrainRuin.make_mat("block_top", shader).get_shader_parameter("relief")), "다른 재질 끔")
	var tr := FileAccess.get_file_as_string("res://scenes/battle/terrain_ruin.gd")
	assert_true(tr.contains("_wall_quad(\"rock\""), "평평한 면 사각형(법선은 경계선을 따라 꼭짓점마다 — 2026-12-22)")
	assert_false(tr.contains("boulder_table"), "옛 격자 둔덕 없음")


## 절벽 삼각형 수: 높이 3 둘레 맵 바위 그물이 칸당 수십 개를 넘지 않는다(격자 시절 칸당 수백)
func test_ruin_rock_triangle_budget() -> void:
	var g := make_grid(_ruin_rows(), "grass")
	for x in 6:
		g.set_height(Vector2i(x, 0), 3)
		g.set_height(Vector2i(x, 1), 3)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false}})
	var d: Dictionary = view._chunks.get(Vector2i(0, 0), {})
	var mesh: Mesh = (d["rt_rock"] as MeshInstance3D).mesh
	var tris := 0
	for si in mesh.get_surface_count():
		var arr: Array = mesh.surface_get_arrays(si)
		var idx = arr[Mesh.ARRAY_INDEX]
		tris += (idx.size() if idx != null else (arr[Mesh.ARRAY_VERTEX] as PackedVector3Array).size()) / 3
	assert_true(tris > 0, "바위 그물 있음")
	assert_true(tris < 6 * 60, "바위 삼각형 %d" % tris)


## 다리 실선(2026-12-20): 홍예 고리는 벽과 거의 한 면(바깥 윗면 흰 호 없음), 물거품은 끊기고 옅게, 끝 칸 채움은 물 위만, 그늘 막 앞 끝 옅어짐
func test_ruin_bridge_no_lines() -> void:
	var src := FileAccess.get_file_as_string("res://scenes/battle/ruin_props.gd")
	assert_true(src.contains("var zf := z + side * 0.004"), "고리 거의 한 면")
	assert_false(src.contains("om, col.lightened(0.12)"), "바깥 윗면 밝은 테 없음")
	assert_true(src.contains("wset.has(floori((xa + xb) * 0.5))"), "끝 칸 채움 물 위만")
	assert_true(src.contains("z_front + 0.35"), "그늘 막 앞 끝")
	assert_false(src.contains("Color(0.78, 0.88, 0.86, 0.95)"), "진한 흰 거품 띠 없음")


## 동서 계단(옆모습): 디딤판 한 색·안쪽 그늘 띠 없음(세로 줄), 옆면 단 모서리 빛
func test_ruin_side_stair() -> void:
	var tr := FileAccess.get_file_as_string("res://scenes/battle/terrain_ruin.gd")
	assert_true(tr.contains("var side_view := o.x != 0"))
	assert_true(tr.contains("if k < steps - 1 and not side_view:"))
	assert_true(tr.contains("sc.lightened(0.25)"), "옆모습 단 모서리")
