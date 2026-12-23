extends RefCounted
## 바닥에 덮인 거미줄(표면 web — 먹선 화풍, 2026-12-23): 칸마다 같은 별 모양을 찍지 않고, 이어지는 무늬(assets/ink_tex/web.png) 한 장을
## 거미줄 칸 전체에 덮는다. 가장자리는 칸 모양이 안 보이게 무늬 결을 따라 성기게 흩어진다. 규칙(표면)은 그대로 — 그림만.

const V := preload("res://scenes/battle/view3d.gd")
const TEX := "web.png"
const SUB := 4  # 칸을 나누는 수(가장자리 흐림 곡선)

const CODE := "shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_never, shadows_disabled, fog_disabled;
uniform sampler2D web : filter_nearest, repeat_enable;
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);
varying vec3 wp;
void vertex() { wp = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz; }
float h2(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
void fragment() {
	vec4 t = texture(web, vec2(wp.x / 8.0, wp.z * 25.0 / 256.0));  // 화면 1도트 = 그림 1도트(세로는 비스듬해 칸당 25도트)
	vec2 q = floor(vec2(wp.x * 32.0, wp.z * 25.0) / 3.0);
	if (t.a < 0.5 || COLOR.a < 0.05 + 0.32 * h2(q)) { discard; }
	ALBEDO = t.rgb * mix(0.35, 1.0, texture(dark_tex, wp.xz / dark_size).r);
}"

static var _mat: ShaderMaterial = null


static func on() -> bool:
	var dir: String = preload("res://scenes/battle/terrain_ruin.gd").tex_dir
	return dir != "" and ResourceLoader.exists(dir + TEX)


## 바뀐 칸에 거미줄이 생기거나 없어졌을 때만 그물 하나를 다시 짠다
static func sync(mv, changed: Dictionary) -> void:
	if not on():
		return
	var old: Dictionary = mv.get_meta("web_cells", {})
	var dirty := false
	for c: Vector2i in changed:
		if (mv.grid.surface_id(c) == "web") != old.has(c):
			dirty = true
			break
	if not dirty:
		return
	var cells := old.duplicate()
	for c: Vector2i in changed:
		if mv.grid.surface_id(c) == "web":
			cells[c] = true
		else:
			cells.erase(c)
	mv.set_meta("web_cells", cells)
	var mi: MeshInstance3D = mv.get_node_or_null("web_floor")
	if mi == null:
		mi = MeshInstance3D.new()
		mi.name = "web_floor"
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mv.add_child(mi)
	mi.mesh = _mesh(mv, cells)
	if _mat == null:
		_mat = ShaderMaterial.new()
		_mat.shader = Shader.new()
		_mat.shader.code = CODE
		_mat.render_priority = 2  # 바닥·물 판 위, 소품 아래
	_mat.set_shader_parameter("web", load(preload("res://scenes/battle/terrain_ruin.gd").tex_dir + TEX))
	_mat.set_shader_parameter("dark_tex", mv._dark_tex)
	_mat.set_shader_parameter("dark_size", Vector2(mv.grid.size))
	mi.material_override = _mat


## 칸 안의 점(0~1)에서 거미줄이 남는 정도: 이웃에 거미줄이 없으면 그쪽 가장자리로 갈수록 0
static func _keep(cells: Dictionary, c: Vector2i, f: Vector2) -> float:
	var k := 1.0
	for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1)]:
		if cells.has(c + d):
			continue
		var gap := Vector2(0.0 if d.x == 0 else (1.0 - f.x if d.x > 0 else f.x), 0.0 if d.y == 0 else (1.0 - f.y if d.y > 0 else f.y))
		k = minf(k, gap.length() * 2.0)
	return k


static func _mesh(mv, cells: Dictionary) -> Mesh:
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
					st.set_color(Color(1, 1, 1, _keep(cells, c, f)))
					st.add_vertex(Vector3(p.x, mv.ground_at(Vector2(c) + f * 0.98 + Vector2(0.01, 0.01)) + V.LIFT * 2.5, p.y))
	return st.commit()
