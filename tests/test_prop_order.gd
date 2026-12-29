extends "res://tests/test_case.gd"
## 사물의 위아래·앞뒤(scenes/battle/prop_order.gd — 2026-12-23 사용자: "뭐가 위이고 아래인지 확실히")

const MapView := preload("res://scenes/battle/map_view.gd")
const PropOrder := preload("res://scenes/battle/prop_order.gd")
const Kit := preload("res://scenes/kit/dungeon_kit.gd")

const HOUSE := ["..........", ".#######..", ".#.....#..", ".#.....#..", ".###.###..", ".#.....#..", ".#.....#..", ".#.....#..", ".#.....#..", ".#.....#..", ".###.###..", "..........", ".........."]


func _view(props: Array) -> Array:
	var g := make_grid(HOUSE, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"art": {"terrain": "ruin", "surround": false, "props": props, "buildings": [
		{"rect": [1, 1, 7, 10], "style": "cottage", "roof": {"type": "ew", "key": "slate", "rise": 0.6}}]}})
	return [g, view]


func _shown(n: Node3D) -> bool:
	return n.get_children().any(func(c: Node) -> bool: return c is Node3D and (c as Node3D).visible)


## 벽 뒤로 거의 가린 가구는 통째로 감추고, 벽이 사라지면 돌아온다
func test_behind_wall_hidden() -> void:
	var view: Node3D = _view([{"id": "crate", "v": "intact", "at": [3, 3]}, {"id": "crate", "v": "intact", "at": [3, 6]}])[1]
	var b: RefCounted = view.bld_b
	var near: Node3D = view._props_at[Vector2i(3, 3)][0]
	var far: Node3D = view._props_at[Vector2i(3, 6)][0]
	b.update(1.0, [Vector2i(3, 8)], Vector2i(-1, -1))
	assert_false(_shown(near), "선 칸막이 바로 뒤 상자는 윗동만 내밀지 않는다")
	assert_true(_shown(far), "사람 있는 방의 상자는 보인다")
	b.update(1.0, [Vector2i(3, 2)], Vector2i(-1, -1))
	assert_true(_shown(near), "칸막이가 사라지면 상자가 보인다")


## 같은 자리에 겹친 소품은 비켜 서고, 음식은 상 위로 오른다. 칸과 막힘은 그대로
func test_plan() -> void:
	var view: Node3D = _view([])[1]
	var props := [{"id": "firewood", "v": "pile", "at": [4, 7]}, {"id": "crate", "v": "intact", "at": [4, 7]},
		{"id": "long_table", "v": "clean", "at": [3, 6]}, {"id": "served_food", "v": "pie", "at": [4, 6]}, {"id": "tree_pine", "v": "a", "at": [8, 11]}, {"id": "tree_pine", "v": "a", "at": [8, 11]}]
	var m := PropOrder.plan(view, props)
	assert_true(m.has(0) or m.has(1), "겹친 둘 중 하나가 비킨다")
	assert_true(m.has(3) and (m[3] as Vector3).z > 0.3, "음식은 상판 높이에")
	assert_false(m.has(4) or m.has(5), "나무는 옮기지 않는다")
	for k: int in m:
		assert_true(absf(m[k].x) <= 64.0 and absf(m[k].y) <= 64.0, "한 칸 안에서만 비킨다")


## 소품 몸통 상자가 키트와 맞는다(키트를 바꾸고 make_solid_rects.py를 안 돌리면 걸린다)
func test_rects_match_kit() -> void:
	var kit := Kit.open()
	var miss := []
	for m: String in ["amber_fields", "vartan_march", "house_of_evening"]:
		var d: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/maps/%s.json" % m))
		for p: Dictionary in d["art"].get("props", []):
			var id := String(p["id"])
			if String(kit.info(id).get("layer", "stand")) == "stand" and PropOrder.body(kit, id, String(p.get("v", ""))).size == Vector2.ZERO and not id in miss:
				miss.append(id)
	assert_eq(miss, [], "몸통 상자 없는 소품")


## 어느 맵에서도 소품 몸통이 서로 파고들지 않는다(잇댄 책장·술청, 바위를 괸 버팀목 물체끼리는 뺀다) — 도구 tools/prop_overlap.gd
func test_props_do_not_pile_up() -> void:
	for f: String in DirAccess.get_files_at("res://data/maps"):
		var id := f.get_basename()
		if not f.ends_with(".json") or id in ["sandbox", "test_arena"]:
			continue
		var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(id, {})
		for n: Node in b.get("nodes", []):
			own(n)
		var h := Host.new()
		h.grid = b["world"]["grid"]
		own(h.grid)
		h.kit = load("res://scenes/kit/dungeon_kit.gd").open()
		h.map = RulesDB.get_entry("map", id)
		var props: Array = (h.map.get("art", {}) as Dictionary).get("props", [])
		for q: Dictionary in PropOrder.heaps(h, props, PropOrder.plan(h, props)):
			if q["ia"] < 0 and q["ib"] < 0 or PropOrder.JOIN.any(func(j: String) -> bool: return String(q["a"]).begins_with(j)):
				continue
			assert_true(float(q["k"]) < 0.6, "%s %s: %s × %s 겹침 %.2f" % [id, q["cell"], q["a"], q["b"], q["k"]])


class Host:
	var grid: Node
	var kit: RefCounted
	var map: Dictionary
