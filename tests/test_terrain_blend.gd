extends "res://tests/test_case.gd"
## 바닥 재질 경계(terrain_blend.gd)·벽 입체(building_relief.gd·wall_relief.gd) — 2026-12-24

const MapView := preload("res://scenes/battle/map_view.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const Blend := preload("res://scenes/battle/terrain_blend.gd")


func _view(rows: Array, art: Dictionary, prep := Callable()) -> Node3D:
	var g := make_grid(rows, "grass")
	if prep.is_valid():
		prep.call(g)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var a := {"terrain": "ruin", "surround": false, "ground_vary": false}
	a.merge(art, true)
	view.build(g, sorted, {"art": a})
	return view


func test_rank_and_family() -> void:
	assert_true(Blend.rank("flag") > Blend.rank("dirt") and Blend.rank("dirt") > Blend.rank("grass"), "돌 > 흙 > 풀")
	for k: String in Blend.FAMILY:
		assert_eq(Blend.rank(k), Blend.rank("grass"), "풀 무리는 서로 겹치지 않는다")
		assert_eq(Blend.mat_key(k), "grass", "한 재질로 그린다")
	assert_eq(Blend.mat_key("cobble"), "cobble")


## 경계에서 안쪽으로 0 → 1칸, 이웃 쪽으로 −1/3칸: 알파는 그 거리
func test_distance_alpha() -> void:
	var west := [true, false, false, false, false, false, false, false]
	assert_eq(Blend.steps(west, 0, 1, 3), 0)
	assert_eq(Blend.steps(west, 2, 1, 3), 2)
	var corner := [false, false, false, false, true, false, false, false]
	assert_eq(Blend.steps(corner, 0, 0, 3), 0, "모서리 이웃만 낮아도")
	assert_eq(Blend.steps(corner, 1, 3, 3), 3)
	assert_eq(Blend.enc(-Blend.OUT), 0.0)
	assert_eq(Blend.enc(1.0), 1.0)
	assert_true(Blend.enc(0.0) > 0.2 and Blend.enc(0.0) < 0.3, "경계선 위")


## 돌바닥 가장자리 그림: 돌마다 난수 하나, 가운데까지 거리는 돌 반지름 안
func test_stone_id_textures() -> void:
	for k: String in Blend.STONES:
		var tex: Texture2D = load("res://assets/ink_tex/%s_id.png" % k)
		assert_true(tex != null, k)
		var im := tex.get_image()
		assert_false(im.is_compressed(), "무손실(번호가 뭉개지지 않게) %s" % k)
		assert_eq(im.get_width(), (load("res://assets/ink_tex/%s.png" % k) as Texture2D).get_width(), "돌 그림과 같은 크기")
		var c := im.get_pixel(40, 40)
		var off := Vector2i(roundi(c.g * 255.0) - 128, roundi(c.b * 255.0) - 128)
		assert_true(maxi(absi(off.x), absi(off.y)) < 40, "가운데가 가깝다 %s" % off)
		var m := im.get_pixel(posmod(40 + off.x, im.get_width()), posmod(40 + off.y, im.get_height()))
		assert_true(absf(m.r - c.r) < 0.02, "가운데로 가면 같은 돌")


## 돌바닥 칸은 이웃 풀 칸으로 넘치고(통째 돌), 돌바닥 거리 그림에 찍힌다
func test_stone_overhang() -> void:
	var was: String = TerrainRuin.tex_dir
	TerrainRuin.tex_dir = "res://assets/ink_tex/"
	var view := _view(["......", "......", "......", "......"], {"ruin_floor": {"floor_flag": "cobble"}}, func(g: Node) -> void:
		for y in 4:
			for x in 3:
				g.set_material(Vector2i(x, y), "stone"))
	assert_eq(view.ruin_t.top_key(Vector2i(1, 1)), "cobble")
	var e: Dictionary = view.ruin_t.blend.edges(Vector2i(3, 1), "grass", 0.0)
	assert_true(e["over"].has("cobble"), "풀 칸이 넘쳐 온 돌을 그린다")
	assert_true((e["own"] as Array).is_empty(), "풀은 사라지지 않는다")
	assert_false((view.ruin_t.blend.edges(Vector2i(2, 1), "cobble", 0.0)["own"] as Array).is_empty())
	var im: Image = view.ruin_t.blend._img
	assert_true(im.get_pixel(4, 6).r > 0.95, "돌바닥 안쪽")
	assert_true(im.get_pixel(12, 6).r > 0.0 and im.get_pixel(12, 6).r < 0.4, "넘친 띠")
	assert_eq(im.get_pixel(22, 6).r, 0.0, "먼 풀")
	TerrainRuin.tex_dir = was


## 바깥벽: 기둥·돌림띠가 벽면보다 앞으로 나온다(앞 칸 절반은 넘지 않음), 지붕·앞벽 묶음 밖으로 새지 않는다
func test_wall_relief_depth() -> void:
	for style: String in ["cottage", "mill", "manor", "keep", "chapel", "abbey", "shed"]:
		var view := _view(["..........", ".########.", ".#......#.", ".#......#.", ".########.", "..........", ".........."],
			{"buildings": [{"rect": [1, 1, 8, 4], "style": style, "roof": {"type": "ew", "key": "thatch"}}]})
		var front: Node3D = view.bld_b.list[0]["nodes"]["front"]
		var z: float = 4.5 + view.bld_b.HT
		var far := 0.0
		for mi: MeshInstance3D in front.get_children():
			far = maxf(far, mi.mesh.get_aabb().end.z)
			assert_true(String(mi.name) != "shade", "그림자는 벽 재질로(같이 걷힌다)")
		assert_true(far > z + 0.1, "%s: 앞으로 %.2f" % [style, far - z])
		assert_true(far < z + 0.55, "%s: 앞 칸을 덮지 않는다" % style)


## 돌담 버팀 기둥: 긴 담에만, 소품이 기댄 칸은 비운다
func test_wall_piers() -> void:
	var rows := ["..............", "##############", "..............", ".............."]
	var a := _view(rows, {"wall": "stone"})
	var b := _view(rows, {"wall": "stone", "props": [{"id": "barrel", "at": [2, 2]}]})
	assert_false(a.ruin_t.relief._busy.has(Vector2i(2, 1)))
	assert_true(b.ruin_t.relief._busy.has(Vector2i(2, 1)), "소품이 기댄 칸")
	assert_true(a.ruin_t.relief._same(Vector2i(2, 1), Vector2i.LEFT) and not a.ruin_t.relief._same(Vector2i(0, 1), Vector2i.LEFT))
