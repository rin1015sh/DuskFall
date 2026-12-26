extends "res://tests/test_case.gd"
## 빛 판·지형 셰이더가 계산을 건너뛰는 칸 표(map_light.gd — 렉 줄이기 6차).
## 건너뛰면 안 되는 칸이 희게 남으면 그 칸의 빛·어둠이 화면에서 조용히 사라진다 — 횃불을 옮기고 끄고 칸을 어둡게 하며 매번 전부 견준다.

const MapView := preload("res://scenes/battle/map_view.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")

var _dots := 0.0
var _cast := 0.0


func before_each() -> void:
	super.before_each()
	_dots = MapView.art_dots
	_cast = Kit3D.cast_strength


## 맵 짓기가 바꾼 정적 값을 되돌린다(다른 테스트에 새지 않게)
func _restore() -> void:
	MapView.art_dots = _dots
	Kit3D.cast_strength = _cast


func _view(g: Node) -> Node3D:
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	view.build(g, sorted, {"light": "dark"})
	return view


## 표가 흰 칸마다: dim = 둘레 1칸에 광원 빛 없음, flat = 둘레 1칸의 빛 단계·기본 빛이 바탕 그대로. 어긋난 칸 수를 센다
func _wrong(view: Node3D, g: Node) -> Array:
	var b: RefCounted = view.light_b
	var res: int = MapView.LIGHT_RES
	var glow: Image = view._l_glow
	var info: Image = view._l_info
	var ground := info.get_pixel(0, 0)
	var size := b._flat.get_size() as Vector2i
	var lit := PackedByteArray()
	var odd := PackedByteArray()
	lit.resize(size.x * size.y)
	odd.resize(size.x * size.y)
	for y in size.y:
		for x in size.x:
			for i in res * res:
				var px := glow.get_pixel(x * res + i % res, y * res + i / res)
				if px.r + px.g + px.b > 0.0:
					lit[y * size.x + x] = 1
			odd[y * size.x + x] = 0 if info.get_pixel(x * res, y * res).is_equal_approx(ground) else 1
	var bad := [0, 0]
	for y in range(1, size.y - 1):
		for x in range(1, size.x - 1):
			var near_lit := false
			var near_odd := false
			for d in 9:
				var i := (y - 1 + d / 3) * size.x + x - 1 + d % 3
				near_lit = near_lit or lit[i] == 1
				near_odd = near_odd or odd[i] == 1
			if near_lit and b._dim.get_pixel(x, y).r > 0.5:
				bad[0] += 1
			if near_odd and b._flat.get_pixel(x, y).r > 0.5:
				bad[1] += 1
	return bad


func test_skip_maps_never_cover_lit_or_odd_cells() -> void:
	MapView.art_dots = 1.0
	var rows: Array = []
	for y in 16:
		rows.append(".".repeat(30))
	var g := make_grid(rows)
	for c: Vector2i in g.all_cells():
		g.set_base_light(c, 0)
	var cr := make_creature({"team": "party"})
	g.place(cr, Vector2i(4, 4))
	g.light_sources.append({"id": "carried_a", "cell": Vector2i(4, 4), "creature": cr, "bright": 2, "dim": 2})
	var view := _view(g)
	var b: RefCounted = view.light_b
	assert_eq(_wrong(view, g), [0, 0], "처음")
	assert_true(b._dim.get_data().count(255) > 100 and b._flat.get_data().count(255) > 100, "횃불에서 먼 칸은 건너뛴다")
	assert_true(b._dim.get_data().count(0) > 9 and b._flat.get_data().count(0) > 9, "횃불 둘레는 건너뛰지 않는다")
	for at: Vector2i in [Vector2i(5, 4), Vector2i(20, 10), Vector2i(29, 15), Vector2i(0, 0)]:
		g.move_creature(cr, at)
		view.refresh()
		assert_eq(_wrong(view, g), [0, 0], "횃불을 %s로 옮긴 뒤" % str(at))
	g.set_base_light(Vector2i(15, 8), 2)
	view.refresh()
	assert_eq(_wrong(view, g), [0, 0], "칸 하나를 밝힌 뒤")
	g.light_sources[0]["off"] = true
	view.refresh()
	assert_eq(_wrong(view, g), [0, 0], "횃불을 끈 뒤")
	assert_eq(b._dim.get_data().count(0), 0, "광원이 없으면 모두 건너뛴다")
	_restore()


## 지형 셰이더의 고른 어둠 표: 흰 칸은 둘레 2칸의 어둠이 모두 바탕값
func test_dark_flat_follows_dark_changes() -> void:
	var rows: Array = []
	for y in 12:
		rows.append(".".repeat(20))
	var g := make_grid(rows)
	var view := _view(g)
	var b: RefCounted = view.light_b
	g.set_base_light(Vector2i(10, 6), 0)
	view.refresh()
	var bad := 0
	for c: Vector2i in g.all_cells():
		for dy in range(-2, 3):
			for dx in range(-2, 3):
				var n := c + Vector2i(dx, dy)
				if g.in_bounds(n) and view._dark_img.get_pixelv(n).r8 != b._dark_base and b._dark_flat.get_pixelv(c).r > 0.5:
					bad += 1
	assert_eq(bad, 0, "어두워진 칸 둘레는 건너뛰지 않는다")
	assert_true(b._dark_flat.get_pixel(10, 6).r < 0.5, "어두워진 칸")
	assert_true(b._dark_flat.get_pixel(2, 2).r > 0.5, "먼 칸은 건너뛴다")
	_restore()
