extends "res://tests/test_case.gd"
## 조용한 땅(2027-01-01 시각 리워크 G1~G3): 풀·흙 재질에 외톨이 도트가 적고, 걸어 오르는 둔덕에는 외곽선을 긋지 않되 벼랑·돌단에는 그대로 긋는다.

const MapView := preload("res://scenes/battle/map_view.gd")


func test_ground_has_few_lone_dots() -> void:
	for k: String in ["grass", "grass_dry", "moss", "dirt", "gravel_road"]:
		var im := (load("res://assets/ink_tex/%s.png" % k) as Texture2D).get_image()
		var n := im.get_width()
		var lone := 0
		for y in n:
			for x in n:
				var v := im.get_pixel(x, y).get_luminance()
				var near := 1.0
				for o: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]:
					near = minf(near, absf(v - im.get_pixel(posmod(x + o.x, n), posmod(y + o.y, n)).get_luminance()))
				lone += 1 if near > 0.04 else 0
		assert_true(lone < n * n * 0.03, "%s 외톨이 도트 %.1f%%" % [k, lone * 100.0 / (n * n)])


## 가운데 3×3이 h단 높은 풀(또는 돌) 맵
func _view(h: int, material: String) -> Node3D:
	var rows := []
	for y in 9:
		rows.append(".........")
	var g := make_grid(rows, material)
	for y in range(3, 6):
		for x in range(3, 6):
			g.set_height(Vector2i(x, y), h)
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var was := MapView.art_dots
	MapView.art_dots = 32.0
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "scatter": false}})
	MapView.art_dots = was
	return view


func test_bank_crest_is_ground() -> void:
	var view := _view(1, "grass")
	var banks: Dictionary = view.lighting["banks"]
	assert_false(banks.is_empty(), "한 단 풀 둔덕은 자리 그림이 있다")
	if banks.is_empty():
		return
	var im: Image = (banks["tex"] as ImageTexture).get_image()
	var top: Color = im.get_pixel(4 * 4 + 1, 3 * 4)
	assert_true(top.r < 1.0 and top.g > 1.0, "마루 높이가 폭 안")
	assert_true(top.g < 1.3, "위에 선 사물은 폭 밖(선이 남는다)")
	var flat: Color = im.get_pixel(1, 1)
	assert_true(flat.r > flat.g, "평지는 비어 있다")


func test_cliffs_keep_their_line() -> void:
	assert_true((_view(3, "grass").lighting["banks"] as Dictionary).is_empty(), "벼랑은 선을 긋는다")
	assert_true((_view(1, "stone").lighting["banks"] as Dictionary).is_empty(), "쌓은 돌단은 선을 긋는다")
