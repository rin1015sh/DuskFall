extends RefCounted
## 느린 시간 자리(표면 slow_time — 호박 정원, 2026-12-24): 꽃잎이 공중에 멈춰 있고 땅에는 그 그림자와 옅은 호박빛이 깔린다.
## 움직이지 않는 것이 요점이라 노드 하나·그물 하나로 굽는다. 자리·빛깔은 칸으로 정한 난수(늘 같은 그림). 규칙은 표면 데이터(어려운 지형).

const V := preload("res://scenes/battle/view3d.gd")
const WebFloor := preload("res://scenes/battle/web_floor.gd")
const ID := "slow_time"
const DOT := 1.0 / 32.0
const PER_CELL := 10
const COLS := [Color("#e8c8b4"), Color("#f0dcc4"), Color("#d8a08c"), Color("#e4b478")]
const GLOW := Color("#e0a860")
const SUB := 4

const CODE := "shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled, blend_mix;
varying vec3 wp;
void vertex() { wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz; }
float h2(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
void fragment() {
	vec2 q = floor(vec2(wp.x * 32.0, wp.z * 25.0) / 2.0);  // 2도트 알갱이 — 칸 모양이 안 보이게 가장자리로 갈수록 성기다
	if (COLOR.a < 0.15 + 0.85 * h2(q)) { discard; }
	ALBEDO = COLOR.rgb;
	ALPHA = 0.30;
}"

static var _glow: ShaderMaterial = null
static var _petal: StandardMaterial3D = null


static func sync(mv, changed: Dictionary) -> void:
	var old: Dictionary = mv.get_meta("slow_cells", {})
	var dirty := false
	for c: Vector2i in changed:
		if (mv.grid.surface_id(c) == ID) != old.has(c):
			dirty = true
			break
	if not dirty:
		return
	var cells := old.duplicate()
	for c: Vector2i in changed:
		if mv.grid.surface_id(c) == ID:
			cells[c] = true
		else:
			cells.erase(c)
	mv.set_meta("slow_cells", cells)
	_materials()
	_node(mv, "slow_glow", _glow).mesh = _glow_mesh(mv, cells)
	_node(mv, "slow_petals", _petal).mesh = _petal_mesh(mv, cells)


## 그림만: 이 칸 둘레에 꽃잎 몇 장이 멈춰 있다(이야기 흔적 "still_petals" — 호박 평원에서 정원으로 드는 자리). 바닥 빛은 없다.
static func decor(mv, at: Vector2i) -> Array:
	var cells := {}
	for d: Vector2i in [Vector2i.ZERO, Vector2i(1, 0), Vector2i(2, 0), Vector2i(2, -1), Vector2i(2, 1), Vector2i(3, 0), Vector2i(3, 1), Vector2i(3, -1)]:
		if mv.grid.in_bounds(at + d):
			cells[at + d] = true
	_materials()
	var n := _node(mv, "still_petals_%d_%d" % [at.x, at.y], _petal)
	n.mesh = _petal_mesh(mv, cells)
	return [n]


static func _materials() -> void:
	if _glow != null:
		return
	_glow = ShaderMaterial.new()
	_glow.shader = Shader.new()
	_glow.shader.code = CODE
	_glow.render_priority = 2
	_petal = StandardMaterial3D.new()
	_petal.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_petal.vertex_color_use_as_albedo = true
	_petal.cull_mode = BaseMaterial3D.CULL_DISABLED


static func _node(mv, id: String, mat: Material) -> MeshInstance3D:
	var mi: MeshInstance3D = mv.get_node_or_null(id)
	if mi == null:
		mi = MeshInstance3D.new()
		mi.name = id
		mi.material_override = mat
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mv.add_child(mi)
	return mi


static func _glow_mesh(mv, cells: Dictionary) -> Mesh:
	if cells.is_empty():
		return null
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for c: Vector2i in cells:
		for y in SUB:
			for x in SUB:
				for q: Vector2i in [Vector2i(0, 0), Vector2i(1, 0), Vector2i(1, 1), Vector2i(0, 0), Vector2i(1, 1), Vector2i(0, 1)]:
					var f := Vector2(x + q.x, y + q.y) / float(SUB)
					var p := Vector2(c) + f
					st.set_color(Color(GLOW, clampf(WebFloor._keep(cells, c, f), 0.0, 1.0)))
					st.add_vertex(Vector3(p.x, mv.ground_at(Vector2(c) + f * 0.98 + Vector2(0.01, 0.01)) + V.LIFT * 2.5, p.y))
	return st.commit()


static func _petal_mesh(mv, cells: Dictionary) -> Mesh:
	if cells.is_empty():
		return null
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rnd := RandomNumberGenerator.new()
	for c: Vector2i in cells:
		rnd.seed = hash(c) + 15
		for i in PER_CELL:
			var p := Vector2(c) + Vector2(rnd.randf(), rnd.randf())
			var g: float = mv.ground_at(p)
			var h := rnd.randf_range(0.12, 1.5)
			var col: Color = COLS[rnd.randi() % COLS.size()]
			var turn := rnd.randi() % 3  # 납작·기울·세로 — 떨어지다 멎은 모습
			var x := roundf(p.x / DOT) * DOT
			var w := [4, 3, 2][turn] as int
			var t := [2, 2, 3][turn] as int
			_quad(st, Vector3(x, g + h, p.y), w, t, col)
			_quad(st, Vector3(x + DOT, g + h - DOT * V.UPRIGHT, p.y - 0.002), w, t, col.darkened(0.42))  # 아래쪽 그늘 한 도트
			# 땅에 진 그림자
			var y := g + V.LIFT * 3.0
			for v: Vector2 in [Vector2(-1, -1), Vector2(1, -1), Vector2(1, 1), Vector2(-1, -1), Vector2(1, 1), Vector2(-1, 1)]:
				st.set_color(Color("#4a4626"))
				st.add_vertex(Vector3(x + v.x * DOT, y, p.y + v.y * DOT * 0.7))
	return st.commit()


static func _quad(st: SurfaceTool, at: Vector3, w: int, h: int, col: Color) -> void:
	var a := Vector3(float(w) * DOT * 0.5, 0, 0)
	var b := Vector3(0, float(h) * DOT * V.UPRIGHT * 0.5, 0)
	for v: Vector3 in [at - a - b, at + a - b, at + a + b, at - a - b, at + a + b, at - a + b]:
		st.set_color(col)
		st.add_vertex(v)
