extends "res://tests/test_case.gd"
## 동굴 구역(scenes/battle/map_cave.gd — 맵 art.caves): 굴 바닥 재질, 풀 없음, 막힘은 그대로

const MapView := preload("res://scenes/battle/map_view.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const Cave := preload("res://scenes/battle/map_cave.gd")
const LightField := preload("res://scenes/battle/light_field.gd")
const PropOrder := preload("res://scenes/battle/prop_order.gd")


func test_cave_zone() -> void:
	var was: String = TerrainRuin.tex_dir
	TerrainRuin.tex_dir = "res://assets/ink_tex/"
	var g := make_grid(["##########", "#........#", "#...#....#", "#........#", "##########", ".........."], "earth")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "caves": [[0, 0, 10, 5]]}})
	assert_eq(view.ruin_t.top_key(Vector2i(3, 2)), "cave", "굴 바닥")
	assert_true(view.ruin_t.top_key(Vector2i(3, 5)) != "cave", "굴 밖은 그대로")
	Cave.build(view, {})
	assert_eq(String((view._props_at[Vector2i(4, 2)][0] as Node3D).get_meta("kit_id")), "stalagmite", "외톨이 벽에 큰 석순")
	for n: Node3D in view._prop_cells:
		var c: Vector2i = view._prop_cells[n]
		assert_false(String(n.get_meta("kit_id")).begins_with("grass"), "굴 안에 풀 없음")
		if not g.has_flag(c, "wall"):
			assert_true(String(n.get_meta("kit_variant")) != "tall", "걷는 칸에는 낮은 것만 %s" % c)
	TerrainRuin.tex_dir = was


## 어둠 덜기는 그림만: 규칙 빛 단계는 같고, 어두운 칸이 여전히 밝은 칸보다 어둡다
func test_dark_ease() -> void:
	var was: float = LightField.dark_ease
	var g := make_grid(["...."], "stone")
	g.set_base_light(Vector2i(1, 0), 0)
	LightField.dark_ease = 0.0
	var hard: float = LightField.dark_of(g, Vector2i(1, 0), 0)
	LightField.dark_ease = 0.62
	var soft: float = LightField.dark_of(g, Vector2i(1, 0), 0)
	assert_true(soft < hard, "덜 검다")
	assert_true(soft > LightField.dark_of(g, Vector2i(2, 0), 2) + 0.2, "그래도 어둠은 어둠")
	LightField.dark_ease = was


func test_wedge() -> void:
	assert_true(PropOrder.wedge({"on_break": [{"roll": "x"}]}), "버팀목")
	assert_false(PropOrder.wedge({"on_break": [{"surface": "oil"}]}), "기름통은 아님")
