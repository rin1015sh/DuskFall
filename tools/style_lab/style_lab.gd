extends Node
## 스타일 실험실 — 같은 디오라마(실제 3D 지형·소품)를 그리는 법 네 가지로 찍어 비교한다(게임 코드와 따로).
##   xvfb-run -a godot --path . --rendering-driver opengl3 --resolution 1280x720 res://tools/style_lab/style_lab.tscn -- \
##     --tech=hd2d|cel|paint|hybrid --time=dusk|night --out=<png> [--zoom=1] [--cam=x,z] [--frames=12]
## tech:
##   hd2d   — 옥토패스식 HD-2D: 원해상도 3D, 매끄러운 빛·실제 그림자, 원근 카메라(낮은 각), 번짐·틸트시프트·비네트·빛줄기
##   cel    — 도트 완전 3D(픽셀 퍼펙트): 640×360으로 그려 2배 키움, 빛 3단계(셀), 깊이 테두리(자기 색)·볼록 모서리 1도트 빛, 게임 카메라 그대로
##   paint  — 손그림 도트: 640×360, 빛 4단계 + Bayer 디더 경계, 테두리·골 그늘 두껍게, 색 보정 강하게(그림 456 결)
##   hybrid — 도트 세상 + HD 렌즈: cel 바탕에 원해상도 번짐·틸트시프트·빛줄기·먼지·비네트

const M = preload("res://tools/style_lab/lab_map.gd")
const LabMesh = preload("res://tools/style_lab/lab_mesh.gd")
const LabTerrain = preload("res://tools/style_lab/lab_terrain.gd")
const LabProps = preload("res://tools/style_lab/lab_props.gd")
const TEX := "res://tools/style_lab/tex/"
const SH := "res://tools/style_lab/shaders/"

const TECH := {
	# 반실사(2026-12-19 2차): 고해상도 재질 + 법선 맵 + 실제 빛·안개·필름 톤, 3D 풀 덤불
	"real_hd2d": {"real": true, "lo": false, "persp": true, "bands": 0, "dither": 0.0, "edges": false, "bloom": 0.45, "bloom_thr": 0.78, "bloom_r": 10.0,
		"tilt": 6.0, "vig": 0.45, "sat": 1.08, "con": 1.12, "warm": 0.22, "grain": 0.02, "shafts": true, "fog": 0.0025, "exposure": 1.15},
	"real_ortho": {"real": true, "lo": false, "persp": false, "bands": 0, "dither": 0.0, "edges": false, "bloom": 0.3, "bloom_thr": 0.8, "bloom_r": 8.0,
		"tilt": 0.0, "vig": 0.3, "sat": 1.08, "con": 1.12, "warm": 0.2, "grain": 0.015, "shafts": false, "fog": 0.0015, "exposure": 1.15},
	"real_paint": {"real": true, "lo": false, "persp": false, "bands": 0, "dither": 0.0, "edges": false, "bloom": 0.35, "bloom_thr": 0.78, "bloom_r": 8.0,
		"tilt": 0.0, "vig": 0.4, "sat": 1.12, "con": 1.12, "warm": 0.3, "grain": 0.0, "shafts": true, "fog": 0.002, "exposure": 1.2, "kuwa": 4},
	"real_night": {"real": true, "night": true, "lo": false, "persp": true, "bands": 0, "dither": 0.0, "edges": false, "bloom": 0.7, "bloom_thr": 0.6, "bloom_r": 12.0,
		"tilt": 6.0, "vig": 0.55, "sat": 1.0, "con": 1.08, "warm": 0.15, "grain": 0.025, "shafts": true, "fog": 0.006, "exposure": 1.25},
	# 반실사 도트(2026-12-19 3차): F를 게임 도트 해상도(640×360·1칸 32도트)로 — 재질·빛은 F, 테두리 1도트·밝기 계단
	"real_pixel": {"real": true, "lo": true, "persp": false, "bands": 0, "dither": 0.0, "edges": true, "edge_mode": 0, "bloom": 0.25, "bloom_thr": 0.8, "bloom_r": 4.0,
		"tilt": 0.0, "vig": 0.3, "sat": 1.12, "con": 1.12, "warm": 0.2, "grain": 0.0, "shafts": false, "fog": 0.0015, "exposure": 1.15, "levels": 12,
		"lod_bias": 1.2, "grass_cards": false, "crease_k": 0.0, "ridge_k": 0.1},
	"hd2d": {"lo": false, "persp": true, "bands": 0, "dither": 0.0, "edges": false, "bloom": 0.55, "bloom_thr": 0.72, "bloom_r": 10.0,
		"tilt": 7.0, "vig": 0.5, "sat": 1.05, "con": 1.08, "warm": 0.35, "grain": 0.025, "shafts": true},
	"cel": {"lo": true, "persp": false, "bands": 3, "dither": 0.0, "edges": true, "edge_mode": 0, "bloom": 0.0, "tilt": 0.0, "vig": 0.22,
		"sat": 1.0, "con": 1.04, "warm": 0.18, "grain": 0.0, "shafts": false},
	"paint": {"lo": true, "chunky": true, "persp": false, "bands": 4, "dither": 0.9, "edges": true, "edge_mode": 1, "bloom": 0.0, "tilt": 0.0, "vig": 0.3,
		"sat": 0.95, "con": 1.08, "warm": 0.3, "grain": 0.0, "shafts": false, "palette": true},
	"hybrid": {"lo": true, "persp": false, "bands": 3, "dither": 0.0, "edges": true, "edge_mode": 0, "bloom": 0.5, "bloom_thr": 0.7, "bloom_r": 5.0,
		"tilt": 4.0, "vig": 0.45, "sat": 1.02, "con": 1.06, "warm": 0.3, "grain": 0.015, "shafts": true},
}

var tech := "cel"
var time_of := "dusk"
var cfg := {}
var vp: SubViewport
var world: Node3D
var cam: Camera3D
var mats := {}


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _ready() -> void:
	tech = _arg("tech", "cel")
	time_of = _arg("time", "dusk")
	cfg = TECH[tech]
	if cfg.get("night", false):
		time_of = "night"
	RenderingServer.directional_shadow_atlas_set_size(4096, true)
	_make_viewport()
	_make_materials()
	var lm := LabMesh.new()
	var terr := LabTerrain.new(lm)
	terr.cam_pitch = deg_to_rad(40.0 if cfg.persp else 51.3)
	terr.grass_cards = cfg.get("grass_cards", cfg.get("real", false))
	terr.build()
	var props := LabProps.new(lm)
	props.cam_pitch = deg_to_rad(40.0 if cfg.persp else 51.3)
	props.build()
	lm.commit(world, mats)
	_water()
	_falls()
	_lights(props)
	_actors(props)
	if cfg.shafts:
		_shafts()
	_camera()
	if cfg.edges:
		_edges()
	await _capture()


# ── 화면 틀 ────────────────────────────────────────
func _make_viewport() -> void:
	var size := Vector2i(1280, 720)
	if cfg.lo:
		size = Vector2i(640, 360)
	if cfg.get("chunky", false):
		size = Vector2i(427, 240)
	vp = SubViewport.new()
	vp.size = size
	vp.own_world_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	vp.msaa_3d = Viewport.MSAA_DISABLED if cfg.lo else Viewport.MSAA_4X
	vp.positional_shadow_atlas_size = 4096
	add_child(vp)
	world = Node3D.new()
	vp.add_child(world)
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = Color("#14121c") if time_of == "night" else Color("#1f1d2b")
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = Color(0.36, 0.36, 0.56) if time_of == "dusk" else Color(0.2, 0.22, 0.4)
	env.ambient_light_energy = (0.55 if time_of == "dusk" else 0.42) * (0.75 if cfg.get("real", false) else 1.0)
	env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
	if cfg.get("fog", 0.0) > 0.0:
		env.fog_enabled = true
		env.fog_light_color = Color(0.55, 0.45, 0.42) if time_of == "dusk" else Color(0.16, 0.18, 0.3)
		env.fog_density = cfg.fog
		env.fog_sky_affect = 0.0
		env.fog_height = 0.5
		env.fog_height_density = 0.6
		env.fog_aerial_perspective = 0.0
	var we := WorldEnvironment.new()
	we.environment = env
	world.add_child(we)
	var tr := TextureRect.new()
	tr.texture = vp.get_texture()
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.stretch_mode = TextureRect.STRETCH_SCALE
	tr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST if cfg.lo else CanvasItem.TEXTURE_FILTER_LINEAR
	var pm := ShaderMaterial.new()
	pm.shader = load(SH + "lab_post.gdshader")
	pm.set_shader_parameter("src", vp.get_texture())
	pm.set_shader_parameter("src_lin", vp.get_texture())
	pm.set_shader_parameter("src_size", Vector2(size))
	pm.set_shader_parameter("bloom_k", cfg.bloom)
	pm.set_shader_parameter("bloom_thr", cfg.get("bloom_thr", 0.75))
	pm.set_shader_parameter("bloom_r", cfg.get("bloom_r", 6.0))
	pm.set_shader_parameter("tilt_k", cfg.tilt)
	pm.set_shader_parameter("tilt_c", 0.5)
	pm.set_shader_parameter("vignette", cfg.vig)
	pm.set_shader_parameter("sat", cfg.sat)
	pm.set_shader_parameter("contrast", cfg.con)
	pm.set_shader_parameter("warm", cfg.warm)
	pm.set_shader_parameter("grain", cfg.grain)
	pm.set_shader_parameter("pixel_sharp", cfg.lo)
	pm.set_shader_parameter("filmic", cfg.get("real", false))
	pm.set_shader_parameter("exposure", cfg.get("exposure", 1.0))
	pm.set_shader_parameter("kuwa", cfg.get("kuwa", 0))
	pm.set_shader_parameter("levels", cfg.get("levels", 0))
	if cfg.get("palette", false):
		var pal := _dusk_palette()
		pm.set_shader_parameter("pal_n", pal.size())
		pm.set_shader_parameter("pal", pal)
	tr.material = pm
	add_child(tr)


func _dusk_palette() -> PackedVector3Array:
	## 해질녘 팔레트 계단 + 계단 사이 중간색(색 수 약 70) — 손그림 도트처럼 정해진 색만 쓰게
	var j = JSON.parse_string(FileAccess.get_file_as_string("res://assets/pixel/dusk_palette.json"))
	var out := PackedVector3Array()
	for k in j.ramps:
		var cols: Array = j.ramps[k].colors
		for i in cols.size():
			var c := Color(cols[i])
			out.append(Vector3(c.r, c.g, c.b))
			if i + 1 < cols.size():
				var c2 := c.lerp(Color(cols[i + 1]), 0.5)
				out.append(Vector3(c2.r, c2.g, c2.b))
	for c in [Color("#d8d4c8"), Color("#b8b0a0"), Color("#e8e2d0"), Color("#8a6a8c"), Color("#c8a0a0"), Color("#a0b8c8")]:
		out.append(Vector3(c.r, c.g, c.b))
	return out


# ── 재질 ───────────────────────────────────────────
const REAL_UNITS := {"grass": 4.0, "dirt": 4.0, "bed": 4.0, "cobble": 3.0, "slab": 4.0, "rock": 2.5, "rock_warm": 2.5, "rockb": 2.0,
	"masonry": 4.0, "bark": 1.0, "plaster": 2.0, "cloth": 1.0, "cloth_red": 1.0, "iron": 1.0, "fruit": 1.0, "window": 1.0}
const REAL_NAME := {"grass_b": "grass", "leaves": "tuft", "leaves_autumn": "tuft_autumn"}


func _surf(tex_name: String, units := 2.0, uv_mode := 0, tint := Color.WHITE) -> ShaderMaterial:
	if cfg.get("real", false):
		return _surf_real(tex_name, units, uv_mode, tint)
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_surface.gdshader")
	m.set_shader_parameter("tex", load(TEX + tex_name + ".png"))
	m.set_shader_parameter("tex_units", units)
	m.set_shader_parameter("uv_mode", uv_mode)
	m.set_shader_parameter("bands", cfg.bands)
	m.set_shader_parameter("dither_k", cfg.dither)
	m.set_shader_parameter("tint", Vector3(tint.r, tint.g, tint.b))
	return m


func _surf_real(tex_name: String, units: float, uv_mode: int, tint: Color) -> ShaderMaterial:
	var nm: String = REAL_NAME.get(tex_name, tex_name)
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_real.gdshader")
	var path := "res://tools/style_lab/tex_hi/" + nm + ".png"
	if not ResourceLoader.exists(path):
		path = TEX + nm + ".png"
	m.set_shader_parameter("tex", load(path))
	var npath := "res://tools/style_lab/tex_hi/" + nm + "_n.png"
	if ResourceLoader.exists(npath):
		m.set_shader_parameter("ntex", load(npath))
		m.set_shader_parameter("has_n", true)
	m.set_shader_parameter("tex_units", REAL_UNITS.get(nm, units))
	m.set_shader_parameter("uv_mode", uv_mode)
	m.set_shader_parameter("lod_bias", cfg.get("lod_bias", 0.0))
	m.set_shader_parameter("tint", Vector3(tint.r, tint.g, tint.b))
	if nm in ["tuft", "tuft_autumn", "grass_card"]:
		m.set_shader_parameter("rough", 0.7)
		m.set_shader_parameter("n_depth", 0.6)
	if nm in ["rock", "rock_warm", "rockb"]:
		m.set_shader_parameter("n_depth", 1.8)
		m.set_shader_parameter("tint", Vector3(tint.r * 1.05, tint.g * 0.98, tint.b * 0.88))
	if nm == "window":
		m.set_shader_parameter("spec", 0.0)
	return m


func _make_materials() -> void:
	mats = {
		"grass": _surf("grass"), "grass_b": _surf("grass_b", 2.0, 0, Color(0.9, 0.95, 0.9)), "dirt": _surf("dirt"),
		"cobble": _surf("cobble"), "slab": _surf("slab"), "bed": _surf("bed", 2.0, 0, Color(0.55, 0.6, 0.65)),
		"rock": _surf("rock"), "rock_warm": _surf("rock_warm"), "rockb": _surf("rockb", 1.0),
		"brick": _surf("brick", 1.0, 1, Color(1.08, 1.0, 0.9)), "brick_top": _surf("brick_top", 1.0, 1), "moss_top": _surf("moss_top", 1.0, 1),
		"slab_top": _surf("brick_top", 1.0, 1), "masonry": _surf("masonry", 2.0),
		"planks": _surf("planks", 1.0, 1), "bark": _surf("bark", 1.0), "barrel": _surf("barrel", 1.0, 1), "iron": _surf("iron", 1.0),
		"leaves": _surf("leaves", 1.6), "leaves_autumn": _surf("leaves_autumn", 1.6),
		"cloth": _surf("cloth", 1.0), "cloth_dark": _surf("cloth", 1.0, 0, Color(0.6, 0.58, 0.62)), "cloth_red": _surf("cloth_red", 1.0),
		"awning": _surf("awning", 1.0, 1), "plaster": _surf("plaster", 2.0), "roof": _surf("roof", 1.0, 1), "fruit": _surf("fruit", 1.0),
		"water_dark": _surf("iron", 1.0, 0, Color(0.4, 0.5, 0.6)),
	}
	for k in ["dirt", "cobble", "slab"]:
		var bm := _surf(k)
		bm.set_shader_parameter("edge_blend", true)
		mats[k + "_blend"] = bm
	for k in ["tuft", "tuft_autumn", "grass_card"]:
		var tm := _surf(k, 1.0, 1)
		tm.set_shader_parameter("alpha_cut", 0.5)
		mats[k] = tm
	var win := _surf("window", 1.0)
	win.set_shader_parameter("tint", Vector3(1.6, 1.4, 1.1) if time_of == "night" else Vector3(1.0, 1.0, 1.0))
	mats["window"] = win


# ── 물·폭포 ────────────────────────────────────────
func _water() -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for z in M.H:
		for x in M.W:
			if M.mat(x, z) != "w":
				continue
			var lvl: float = M.WATER_LEVEL.get(M.h(x, z), 0.45)
			var r := Rect2(x, z, 1, 1)
			for o in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				if M.mat(x + o.x, z + o.y) != "w" or M.h(x + o.x, z + o.y) != M.h(x, z):
					if M.h(x + o.x, z + o.y) > M.h(x, z) or x + o.x < 0 or x + o.x >= M.W or z + o.y >= M.H or z + o.y < 0:
						r = r.grow_individual(0.35 if o.x < 0 else 0.0, 0.35 if o.y < 0 else 0.0, 0.35 if o.x > 0 else 0.0, 0.35 if o.y > 0 else 0.0)
			for v in [Vector3(r.position.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.end.y),
					Vector3(r.position.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.end.y), Vector3(r.position.x, lvl, r.end.y)]:
				st.set_normal(Vector3.UP)
				st.add_vertex(v)
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_water.gdshader")
	m.set_shader_parameter("ripple", load(TEX + "ripple.png"))
	m.set_shader_parameter("bands", 3 if cfg.lo else 0)
	var night := time_of == "night"
	m.set_shader_parameter("shallow", Color(0.36, 0.55, 0.52) if not night else Color(0.2, 0.3, 0.42))
	m.set_shader_parameter("deep", Color(0.1, 0.19, 0.24) if not night else Color(0.05, 0.08, 0.15))
	m.set_shader_parameter("glint", Color(0.98, 0.78, 0.48) if not night else Color(0.6, 0.7, 0.95))
	m.set_shader_parameter("bright", 1.0 if not night else 0.8)
	if cfg.get("real", false):
		m.set_shader_parameter("real", true)
		m.set_shader_parameter("shallow", Color(0.24, 0.36, 0.34) if time_of == "dusk" else Color(0.12, 0.18, 0.26))
		m.set_shader_parameter("deep", Color(0.05, 0.1, 0.12) if time_of == "dusk" else Color(0.03, 0.05, 0.1))
		m.set_shader_parameter("glint_k", 0.25)
		m.set_shader_parameter("wn", load("res://tools/style_lab/tex_hi/water_n.png"))
		m.set_shader_parameter("sun_dir", Vector3(0.55, -0.5, 0.65).normalized() if time_of == "dusk" else Vector3(0.35, -0.75, 0.55).normalized())
	m.set_shader_parameter("time_off", 0.35)
	m.render_priority = -1
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(mi)


func _falls() -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rows := 8
	var top := 5.45
	var bot := 0.45
	for i in rows:
		var t0 := float(i) / rows
		var t1 := float(i + 1) / rows
		var y0 := lerpf(top, bot, t0)
		var y1 := lerpf(top, bot, t1)
		var z0 := M.FALL_Z + 0.55 * pow(t0, 0.6) - 0.15
		var z1 := M.FALL_Z + 0.55 * pow(t1, 0.6) - 0.15
		var q := [Vector3(13.0, y0, z0), Vector3(15.0, y0, z0), Vector3(15.1, y1, z1), Vector3(12.9, y1, z1)]
		var u := [Vector2(0, t0), Vector2(1, t0), Vector2(1, t1), Vector2(0, t1)]
		for k in [0, 1, 2, 0, 2, 3]:
			st.set_normal(Vector3(0, 0.3, 1).normalized())
			st.set_uv(u[k])
			st.add_vertex(q[k])
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_falls.gdshader")
	m.set_shader_parameter("tex", load(TEX + "falls.png"))
	m.set_shader_parameter("time_off", 0.2)
	m.set_shader_parameter("bright", 1.0 if time_of == "dusk" else 0.7)
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(mi)
	# 물보라 덩이
	var lm := LabMesh.new()
	for i in 7:
		var p := Vector3(13.1 + i * 0.3, 0.5, M.FALL_Z + 0.7 + sin(i * 1.7) * 0.15)
		lm.blob("foam", p, Vector3(0.32, 0.2, 0.25), 300 + i, 0.3, 3, 7)
	var fm := StandardMaterial3D.new()
	fm.albedo_color = Color(0.82, 0.88, 0.86) if time_of == "dusk" else Color(0.5, 0.58, 0.7)
	fm.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	lm.commit(world, {"foam": fm}, false)


# ── 빛 ────────────────────────────────────────────
func _lights(props) -> void:
	var sun := DirectionalLight3D.new()
	world.add_child(sun)
	var d := Vector3(0.55, -0.5, 0.65).normalized()
	if time_of == "night":
		d = Vector3(0.35, -0.75, 0.55).normalized()
	sun.look_at_from_position(Vector3.ZERO, d, Vector3.UP)
	sun.light_color = Color(1.0, 0.78, 0.52) if time_of == "dusk" else Color(0.55, 0.64, 0.95)
	sun.light_energy = (1.7 if time_of == "dusk" else 0.55) * (1.3 if cfg.get("real", false) else 1.0)
	sun.shadow_enabled = _arg("shadow", "1") == "1"
	sun.shadow_bias = 0.04
	sun.shadow_normal_bias = 1.0
	sun.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
	sun.directional_shadow_max_distance = 120.0
	sun.shadow_blur = 0.6 if not cfg.lo else 0.0
	var night := time_of == "night"
	# 채움 빛: 카메라 쪽(남서) 낮은 푸른 보라 — 남쪽 절벽 면이 검은 구멍이 되지 않게(그늘은 검정이 아니라 푸른 보라)
	var fill := DirectionalLight3D.new()
	world.add_child(fill)
	fill.look_at_from_position(Vector3.ZERO, Vector3(0.35, -0.35, -0.85).normalized(), Vector3.UP)
	fill.light_color = Color(0.55, 0.55, 0.85) if not night else Color(0.35, 0.4, 0.7)
	fill.light_energy = 0.55 if not night else 0.3
	if cfg.get("real", false):
		fill.light_color = Color(0.62, 0.62, 0.78) if not night else Color(0.35, 0.4, 0.7)
		fill.light_energy *= 0.7
	fill.shadow_enabled = false
	for L in props.lights:
		var o := OmniLight3D.new()
		o.position = L[0]
		o.light_color = L[1]
		o.light_energy = L[2] * (2.6 if night else 1.4)
		o.omni_range = L[3] * (1.35 if night else 1.0)
		o.omni_attenuation = 1.2
		o.shadow_enabled = L[3] >= 5.5
		world.add_child(o)
	var fl := load(TEX + "flame.png")
	for f in props.flames:
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(0.45, 0.68) * f[1] * 1.4
		qm.center_offset = Vector3(0, qm.size.y * 0.35, 0)
		q.mesh = qm
		var m := ShaderMaterial.new()
		m.shader = load(SH + "lab_glow.gdshader")
		m.set_shader_parameter("tex", fl)
		m.set_shader_parameter("use_tex", true)
		m.set_shader_parameter("billboard", true)
		m.set_shader_parameter("strength", 1.3)
		q.material_override = m
		q.position = f[0]
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(q)
		var g := MeshInstance3D.new()
		var gm := QuadMesh.new()
		gm.size = Vector2.ONE * f[1] * (3.2 if night else 2.4)
		g.mesh = gm
		var m2 := ShaderMaterial.new()
		m2.shader = load(SH + "lab_glow.gdshader")
		m2.set_shader_parameter("billboard", true)
		m2.set_shader_parameter("color", Color(1.0, 0.6, 0.3))
		m2.set_shader_parameter("strength", 0.55 if night else 0.35)
		m2.set_shader_parameter("snap", 4.0 if cfg.lo else 0.0)
		g.material_override = m2
		g.position = f[0] + Vector3(0, 0.15, 0)
		g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(g)


func _actors(props) -> void:
	var sheets := {"party": load(TEX + "party_sheet.png"), "mon": load(TEX + "mon_sheet.png")}
	var blob_sh := Shader.new()
	blob_sh.code = "shader_type spatial;\nrender_mode blend_mul, unshaded, depth_draw_never, cull_disabled, shadows_disabled, fog_disabled;\nvoid fragment(){ float d = length((UV - 0.5) * vec2(2.0, 2.0)); float a = 1.0 - smoothstep(0.6, 1.0, d); ALBEDO = mix(vec3(1.0), vec3(0.42, 0.4, 0.55), a); }"
	for a in props.actors:
		var tex: Texture2D = sheets[a[0]]
		var tw := float(tex.get_width())
		var th := float(tex.get_height())
		var col: int = a[2]
		var row: int = a[1]
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(64.0 / 32.0, 56.0 / 32.0)
		qm.center_offset = Vector3(0, qm.size.y * 0.5 - 2.0 / 32.0, 0)
		q.mesh = qm
		var m := ShaderMaterial.new()
		m.shader = load(SH + "lab_sprite.gdshader")
		m.set_shader_parameter("tex", tex)
		m.set_shader_parameter("region", Vector4((col * 128 + 32) / tw, (row * 130 + 40) / th, 64.0 / tw, 56.0 / th))
		m.set_shader_parameter("bands", 2 if cfg.lo else 0)
		m.set_shader_parameter("self_k", 0.3 if time_of == "dusk" else 0.18)
		q.material_override = m
		q.position = a[3]
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(q)
		var b := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(0.8, 0.5)
		b.mesh = pm
		var bm := ShaderMaterial.new()
		bm.shader = blob_sh
		b.material_override = bm
		b.position = a[3] + Vector3(0, 0.02, 0)
		world.add_child(b)


func _shafts() -> void:
	var night := time_of == "night"
	var sdir := Vector3(0.55, -0.5, 0.65).normalized()
	var rnd := RandomNumberGenerator.new()
	rnd.seed = 7
	for i in 6:
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(rnd.randf_range(0.8, 1.6), 9.0)
		q.mesh = qm
		var m := ShaderMaterial.new()
		m.shader = load(SH + "lab_glow.gdshader")
		m.set_shader_parameter("shape", 1)
		m.set_shader_parameter("color", Color(1.0, 0.78, 0.45) if not night else Color(0.5, 0.6, 0.95))
		m.set_shader_parameter("strength", rnd.randf_range(0.08, 0.16))
		q.material_override = m
		var start := Vector3(rnd.randf_range(6.0, 22.0), 9.0, rnd.randf_range(3.0, 9.0))
		q.position = start + sdir * 4.5
		q.look_at_from_position(q.position, q.position + Vector3(0, 0, 1), -sdir)
		q.rotate_object_local(Vector3.UP, rnd.randf_range(-0.4, 0.4))
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(q)
	# 떠다니는 먼지·반딧불
	for i in 70:
		var g := MeshInstance3D.new()
		var gm := QuadMesh.new()
		gm.size = Vector2.ONE * (0.06 if cfg.lo else 0.05)
		g.mesh = gm
		var m2 := ShaderMaterial.new()
		m2.shader = load(SH + "lab_glow.gdshader")
		m2.set_shader_parameter("billboard", true)
		m2.set_shader_parameter("shape", 2 if cfg.lo else 0)
		m2.set_shader_parameter("color", Color(1.0, 0.85, 0.55) if not night else Color(0.75, 1.0, 0.6))
		m2.set_shader_parameter("strength", rnd.randf_range(0.3, 0.9))
		g.material_override = m2
		g.position = Vector3(rnd.randf_range(2, 26), rnd.randf_range(1.5, 7.5), rnd.randf_range(2, 20))
		g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(g)


# ── 카메라·테두리 ──────────────────────────────────
func _camera() -> void:
	cam = Camera3D.new()
	world.add_child(cam)
	var c := _arg("cam", "11,9").split(",")
	var zoom := float(_arg("zoom", "1"))
	var target := Vector3(float(c[0]), 2.5, float(c[1]))
	if cfg.persp:
		var pitch := deg_to_rad(40.0)
		cam.projection = Camera3D.PROJECTION_PERSPECTIVE
		cam.fov = 24.0
		var dist := 34.0 / zoom
		cam.position = target + Vector3(0, sin(pitch), cos(pitch)) * dist
		cam.rotation = Vector3(-pitch, 0, 0)
		cam.far = 200.0
	else:
		var pitch := deg_to_rad(51.3)
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = (7.5 if cfg.get("chunky", false) else 11.25) / zoom
		cam.position = target + Vector3(0, sin(pitch), cos(pitch)) * 40.0
		cam.rotation = Vector3(-pitch, 0, 0)
		cam.near = 1.0
		cam.far = 120.0
	cam.current = true


func _edges() -> void:
	var mode: int = cfg.get("edge_mode", 0)
	for kind in [0, 1]:
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(2, 2)
		q.mesh = qm
		q.extra_cull_margin = 16384.0
		var m := ShaderMaterial.new()
		m.shader = load(SH + "lab_edges.gdshader")
		if kind == 1:
			m.shader = load(SH + "lab_edges_add.gdshader")
		m.set_shader_parameter("pass_kind", kind)
		m.set_shader_parameter("mode", mode)
		if mode == 1:
			m.set_shader_parameter("edge_k", 0.62)
			m.set_shader_parameter("crease_k", 0.45)
			m.set_shader_parameter("ridge_k", 0.22)
		if cfg.has("crease_k"):
			m.set_shader_parameter("crease_k", cfg.crease_k)
			m.set_shader_parameter("ridge_k", cfg.ridge_k)
		m.render_priority = 10 + kind
		q.material_override = m
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		cam.add_child(q)
		q.position = Vector3(0, 0, -2)


func _capture() -> void:
	var frames := int(_arg("frames", "12"))
	for i in frames:
		await get_tree().process_frame
	await RenderingServer.frame_post_draw
	var out := _arg("out", "")
	if out != "":
		var img := get_viewport().get_texture().get_image()
		img.save_png(out)
		print("saved ", out)
	get_tree().quit()
