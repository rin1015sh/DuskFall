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
