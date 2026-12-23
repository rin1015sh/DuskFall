extends "res://tests/test_case.gd"
## 바닥 거미줄(scenes/battle/web_floor.gd — 먹선): 이어진 판 하나, 표면이 생기고 없어지면 따라 바뀐다. 모든 맵이 먹선 화풍을 쓴다.

const MapView := preload("res://scenes/battle/map_view.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const WebFloor := preload("res://scenes/battle/web_floor.gd")


func test_web_sheet_follows_surface() -> void:
	var was: String = TerrainRuin.tex_dir
	TerrainRuin.tex_dir = "res://assets/ink_tex/"
	var g := make_grid(["......", "......", "......", "......"], "earth")
	for c: Vector2i in [Vector2i(1, 1), Vector2i(2, 1)]:
		g.set_surface(c, {"id": "web"})
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false}})
	var mi: MeshInstance3D = view.get_node_or_null("web_floor")
	assert_true(mi != null and mi.mesh != null, "거미줄 판이 있다")
	assert_eq(view.get_meta("web_cells", {}).size(), 2, "칸마다 별 모양이 아니라 판 하나에 두 칸")
	g.set_surface(Vector2i(1, 1), null)
	WebFloor.sync(view, {Vector2i(1, 1): true})
	assert_eq(view.get_meta("web_cells").size(), 1, "없어진 칸은 빠진다")
	g.set_surface(Vector2i(2, 1), null)
	WebFloor.sync(view, {Vector2i(2, 1): true})
	assert_true(mi.mesh == null, "다 없어지면 판도 없다")
	TerrainRuin.tex_dir = was


func test_edge_fades_only_toward_open_side() -> void:
	var cells := {Vector2i(0, 0): true, Vector2i(1, 0): true}
	assert_eq(WebFloor._keep(cells, Vector2i(0, 0), Vector2(0.0, 0.5)), 0.0, "바깥 변은 사라진다")
	assert_true(WebFloor._keep(cells, Vector2i(0, 0), Vector2(1.0, 0.5)) >= 1.0, "이어진 변은 그대로")


func test_every_map_uses_ink_look() -> void:
	for f: String in DirAccess.get_files_at("res://data/maps"):
		if f.ends_with(".json"):
			var m: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/" + f))
			assert_eq(str(m.get("art", {}).get("look", "")), "ink", f)
