extends "res://tests/test_case.gd"
## 나무를 땅에 앉히기(plant_ground.gd) — 식물 자리 그림·밑동 풀·유적 지형 수관 그늘(2026-12-24)

const MapView := preload("res://scenes/battle/map_view.gd")
const PlantGround := preload("res://scenes/battle/plant_ground.gd")


func _view(props: Array) -> Node3D:
	var rows := []
	for y in 8:
		rows.append("..........")
	var g := make_grid(rows, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var was := MapView.art_dots
	MapView.art_dots = 32.0
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "scatter": false, "props": props}})
	MapView.art_dots = was
	return view


func test_plant_ids() -> void:
	for id: String in ["tree_broadleaf", "tree_pine", "bush", "street_tree"]:
		assert_true(PlantGround.is_plant(id), id)
	for id: String in ["barrel", "boulder_mossy", "statue"]:
		assert_false(PlantGround.is_plant(id), id)


## 식물 판이 선 줄만 칠한다(통·상자 둘레 선은 그대로)
func test_mask_marks_only_plants() -> void:
	var view := _view([{"id": "tree_broadleaf", "v": "a", "at": [4, 4]}, {"id": "barrel", "at": [1, 1]}])
	assert_false(view.plant_mask.is_empty())
	var im: Image = (view.plant_mask["tex"] as ImageTexture).get_image()
	var org: Vector2 = view.plant_mask["origin"]
	var rows := {}
	for y in im.get_height():
		for x in im.get_width():
			if im.get_pixel(x, y).r > 0.5:
				rows[y] = int(rows.get(y, 0)) + 1
	assert_eq(rows.size(), 1, "나무 한 그루 = 한 줄")
	var z := (float(rows.keys()[0]) + 0.5) / PlantGround.RES + org.y
	assert_true(absf(z - 4.5) < 1.2, "나무 발 근처 z %.2f" % z)
	assert_true(int(rows.values()[0]) > PlantGround.RES * 2, "판 폭만큼")


func test_no_plants_no_mask() -> void:
	assert_true(_view([{"id": "barrel", "at": [1, 1]}]).plant_mask.is_empty())


## 유적 지형 바닥 재질에도 수관 그늘이 들어간다
func test_canopy_reaches_ruin_ground() -> void:
	var view := _view([{"id": "tree_broadleaf", "v": "a", "at": [4, 4]}])
	assert_true(view._mats["rt_grass"].get_shader_parameter("canopy_on") == true)
	assert_true(view._mats["rt_grass"].get_shader_parameter("canopy") is Texture2D)


## 한 화면에 같은 나무가 되풀이되지 않는다(2027-01-02 M8): 물든 나무 여섯을 나란히 심어도 그림 × 좌우가 셋을 넘겨 겹치지 않고, 바로 옆은 다른 그림
func test_neighbours_differ() -> void:
	var was := MapView.DungeonKit.look_dir
	MapView.DungeonKit.look_dir = "res://assets/ink_kit"
	var kit: RefCounted = MapView.DungeonKit.open()
	kit.add_more()
	MapView.DungeonKit.look_dir = was
	for v: String in ["autumn", "bare", "a"]:
		var seen := []
		var last := ""
		for x in range(0, 18, 3):
			var q := PlantGround.unlike({"id": "tree_broadleaf", "v": v, "at": [x, 0]}, Vector2i(x, 0), seen, true, kit)
			assert_true(q["v"] != last, "%s 나무 옆에 같은 그림" % v)
			assert_true(String(q["v"]) in kit.variants("tree_broadleaf"), String(q["v"]))
			last = q["v"]
		var n := {}
		for s: Array in seen:
			n[[s[2], s[3]]] = int(n.get([s[2], s[3]], 0)) + 1
		assert_true(n.values().max() <= 2, "%s 가장 잦은 그림 %s" % [v, n])


## 덤 변형은 키트에 있는 종류에만 얹고, 그림 칸이 시트 안에 있다
func test_more_variants_fit_sheet() -> void:
	var more: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/ink_kit/flora_more.json"))
	var size := (load("res://assets/ink_kit/flora_more.webp") as Texture2D).get_size()
	var kit: RefCounted = MapView.DungeonKit.open()
	for id: String in more["variants"]:
		assert_true(kit.has(id), id)
		for v: String in more["variants"][id]:
			assert_false(v in kit.variants(id), "%s.%s 는 기존 변형을 덮지 않는다" % [id, v])
			var f: Array = more["variants"][id][v]["frames"][0]
			assert_true(f[0] + f[2] <= size.x and f[1] + f[3] <= size.y, "%s.%s 칸" % [id, v])
