extends Node
## 유적 실험실 — 참고 그림(도트 폐허·청록 물 유적·깊은 협곡·가라앉은 성소) 느낌을 도트로. 같은 맵(ruin_map)을 기법 여섯 가지로 찍는다.
##   xvfb-run -a godot --path . --rendering-driver opengl3 --resolution 2000x1120 res://tools/style_lab/ruin/ruin_lab.tscn -- \
##     --tech=<아래 TECH 키> --out=<png> [--frames=12]
## 화면: 1000×560으로 그려 2배(1유닛 = 32도트 — 게임 도트 크기). 색은 참고 그림에서 뽑은 팔레트(pal/*.json)로 맞춤.

const M = preload("res://tools/style_lab/ruin/ruin_map.gd")
const LabMesh = preload("res://tools/style_lab/lab_mesh.gd")
const RuinTerrain = preload("res://tools/style_lab/ruin/ruin_terrain.gd")
const RuinProps = preload("res://tools/style_lab/ruin/ruin_props.gd")
const RT := "res://tools/style_lab/ruin/tex/"
const OT := "res://tools/style_lab/tex/"
const SH := "res://tools/style_lab/shaders/"
const RSH := "res://tools/style_lab/ruin/"

const TECH := {
	# 1. 도트 폐허(그림 1): 게임 카메라, 흐린 날 부드러운 빛(위·왼쪽), 진한 1도트 윤곽, 빛 4단계, 폐허 팔레트
	"ruin_pixel": {"pal": ["ruin"], "cam": "ortho", "pitch": 51.3, "yaw": 0.0, "size": 17.5, "target": Vector3(16, 4, 7.8),
		"sun": [Vector3(0.6, -0.7, -0.3), Color(1.0, 0.96, 0.88), 1.25], "fill": [Vector3(0.1, -0.45, -0.9), Color(0.7, 0.78, 0.82), 0.45],
		"amb": [Color(0.55, 0.6, 0.62), 0.55], "bg": Color("#14181a"), "bands": 4, "wrap": 0.35,
		"depth": [0.35, -0.5, 12.0, Color(0.1, 0.13, 0.14), 1.0], "edge": [Color(0.12, 0.13, 0.16), 0.8, 0.35, 0.08],
		"water": [Color(0.34, 0.55, 0.52), Color(0.08, 0.2, 0.22), Color(0.85, 0.9, 0.82)], "post": {"vig": 0.3, "sat": 1.0, "con": 1.04}},
	# 2. 청록 물 유적(그림 2): 맑은 낮, 진한 청록 물(바닥 비침), 붓 결(유화 필터) 뒤 팔레트, 조금 더 내려다봄
	"lagoon": {"pal": ["lagoon"], "cam": "ortho", "pitch": 60.0, "yaw": 0.0, "size": 17.5, "target": Vector3(16, 3, 9.0),
		"sun": [Vector3(0.6, -0.72, -0.25), Color(1.0, 0.95, 0.82), 1.45], "fill": [Vector3(-0.2, -0.5, -0.85), Color(0.5, 0.75, 0.8), 0.45],
		"amb": [Color(0.4, 0.58, 0.62), 0.42], "bg": Color("#0f2a2c"), "bands": 0, "wrap": 0.3,
		"depth": [0.5, -0.5, 10.0, Color(0.03, 0.16, 0.2), 0.9], "edge": [Color(0.2, 0.3, 0.34), 0.45, 0.25, 0.1],
		"water": [Color(0.3, 0.88, 0.82), Color(0.02, 0.42, 0.5), Color(0.9, 1.0, 0.95)], "water_scale": 2.6,
		"post": {"vig": 0.3, "sat": 1.1, "con": 1.12, "kuwa": 1, "levels": 10, "pal_mix": 0.7}},
	# 3. 깊은 협곡(그림 3): 원근으로 가파르게 내려다봄, 아래로 갈수록 검게 가라앉음, 위에서 떨어지는 빛, 폭포만 밝게
	"canyon": {"pal": ["canyon"], "cam": "persp", "pitch": 66.0, "yaw": 0.0, "fov": 34.0, "dist": 25.0, "target": Vector3(16, 3, 10.0),
		"sun": [Vector3(0.25, -0.92, 0.3), Color(0.92, 0.95, 0.9), 1.4], "fill": [Vector3(0.0, -0.4, -0.9), Color(0.45, 0.55, 0.55), 0.25],
		"amb": [Color(0.32, 0.38, 0.38), 0.5], "bg": Color("#07090a"), "bands": 3, "wrap": 0.2,
		"depth": [0.8, -0.5, 13.0, Color(0.02, 0.03, 0.035), 0.75], "edge": [Color(0.08, 0.09, 0.1), 0.65, 0.4, 0.06],
		"water": [Color(0.25, 0.45, 0.42), Color(0.03, 0.12, 0.12), Color(0.8, 0.95, 0.9)], "post": {"vig": 0.65, "sat": 1.0, "con": 1.1, "bloom": 0.35}},
	# 4. 가라앉은 성소(그림 4): 거의 수직으로 내려다봄, 사방은 어둡고 가운데 제단 섬에만 빛 기둥, 초록 물
	"sanctum": {"pal": ["sanctum"], "cam": "persp", "pitch": 76.0, "yaw": 0.0, "fov": 38.0, "dist": 21.0, "target": Vector3(16.5, 1, 13.0),
		"sun": [Vector3(0.3, -0.85, 0.4), Color(0.75, 0.8, 0.72), 0.55], "fill": [Vector3(0.0, -0.4, -0.9), Color(0.4, 0.45, 0.4), 0.15],
		"amb": [Color(0.3, 0.32, 0.28), 0.42], "bg": Color("#050605"), "bands": 3, "wrap": 0.2,
		"depth": [0.6, -0.5, 13.0, Color(0.02, 0.025, 0.02), 0.8], "edge": [Color(0.06, 0.07, 0.06), 0.6, 0.35, 0.05],
		"water": [Color(0.3, 0.5, 0.32), Color(0.04, 0.12, 0.08), Color(0.85, 0.95, 0.8)],
		"spot": [Vector3(17.0, 20.0, 15.6), Color(1.0, 0.95, 0.8), 9.0, 15.0], "post": {"vig": 0.75, "sat": 1.05, "con": 1.12, "bloom": 0.3}},
	# 5. 아이소메트릭 도트(그림 1 구도): 남동쪽 45°에서 30°로 — 남쪽·동쪽 면이 다 보임(게임 카메라와 다름)
	"iso": {"pal": ["ruin"], "cam": "ortho", "pitch": 35.26, "yaw": 45.0, "size": 12.5, "target": Vector3(16.5, 3, 11.0),
		"sun": [Vector3(0.6, -0.7, 0.2), Color(1.0, 0.96, 0.88), 1.25], "fill": [Vector3(-0.6, -0.45, -0.6), Color(0.7, 0.78, 0.82), 0.45],
		"amb": [Color(0.55, 0.6, 0.62), 0.55], "bg": Color("#14181a"), "bands": 4, "wrap": 0.35,
		"depth": [0.35, -0.5, 12.0, Color(0.1, 0.13, 0.14), 1.0], "edge": [Color(0.12, 0.13, 0.16), 0.8, 0.35, 0.08],
		"water": [Color(0.34, 0.55, 0.52), Color(0.08, 0.2, 0.22), Color(0.85, 0.9, 0.82)], "post": {"vig": 0.3, "sat": 1.0, "con": 1.04}},
	# 6. 게임 적용안: 게임 카메라 그대로 + 깊이 어둠(협곡) + 폐허·청록 팔레트 섞음 + 윤곽 — 1~4의 좋은 점을 모음
	"game": {"pal": ["ruin", "lagoon"], "cam": "ortho", "pitch": 51.3, "yaw": 0.0, "size": 17.5, "target": Vector3(16, 4, 7.8),
		"sun": [Vector3(0.6, -0.72, -0.3), Color(1.0, 0.95, 0.85), 1.35], "fill": [Vector3(0.1, -0.45, -0.9), Color(0.6, 0.72, 0.78), 0.35],
		"amb": [Color(0.45, 0.52, 0.55), 0.5], "bg": Color("#0b0e0f"), "bands": 3, "wrap": 0.3,
		"depth": [0.5, -0.5, 12.5, Color(0.04, 0.07, 0.08), 0.85], "edge": [Color(0.1, 0.11, 0.13), 0.7, 0.35, 0.08],
		"water": [Color(0.28, 0.66, 0.62), Color(0.03, 0.22, 0.26), Color(0.85, 0.95, 0.9)], "water_scale": 2.2,
		"post": {"vig": 0.45, "sat": 1.05, "con": 1.08, "bloom": 0.2}},
}

var cfg := {}
var vp: SubViewport
var world: Node3D
var cam: Camera3D
var cam_basis := Basis()
var mats := {}
var res := Vector2i(1000, 560)


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _ready() -> void:
	cfg = TECH[_arg("tech", "game")]
	RenderingServer.directional_shadow_atlas_set_size(4096, true)
	cam_basis = Basis.from_euler(Vector3(deg_to_rad(-cfg.pitch), deg_to_rad(cfg.yaw), 0))
	_make_viewport()
	_make_materials()
	var lm := LabMesh.new()
	var terr := RuinTerrain.new(lm)
	terr.build()
	var props := RuinProps.new(lm)
	props.cam_right = cam_basis.x
	props.cam_up = cam_basis.y
	props.cam_face = cam_basis.z
	props.build()
	lm.commit(world, mats)
	_water()
	_falls()
	_lights(props)
	_actors(props)
	_camera()
	_edges()
	await _capture()


# ── 화면 틀 ────────────────────────────────────────
func _make_viewport() -> void:
	vp = SubViewport.new()
	vp.size = res
	vp.own_world_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	vp.msaa_3d = Viewport.MSAA_DISABLED
	add_child(vp)
	world = Node3D.new()
	vp.add_child(world)
	var env := Environment.new()
	env.background_mode = Environment.BG_COLOR
	env.background_color = cfg.bg
	env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	env.ambient_light_color = cfg.amb[0]
	env.ambient_light_energy = cfg.amb[1]
	env.tonemap_mode = Environment.TONE_MAPPER_LINEAR
	var we := WorldEnvironment.new()
	we.environment = env
	world.add_child(we)
	var tr := TextureRect.new()
	tr.texture = vp.get_texture()
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.stretch_mode = TextureRect.STRETCH_SCALE
	tr.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	var pm := ShaderMaterial.new()
	pm.shader = load(SH + "lab_post.gdshader")
	var post: Dictionary = cfg.post
	pm.set_shader_parameter("src", vp.get_texture())
	pm.set_shader_parameter("src_lin", vp.get_texture())
	pm.set_shader_parameter("src_size", Vector2(res))
	pm.set_shader_parameter("bloom_k", post.get("bloom", 0.0))
	pm.set_shader_parameter("bloom_thr", 0.75)
	pm.set_shader_parameter("bloom_r", 4.0)
	pm.set_shader_parameter("tilt_k", 0.0)
	pm.set_shader_parameter("vignette", post.get("vig", 0.3))
	pm.set_shader_parameter("sat", post.get("sat", 1.0))
	pm.set_shader_parameter("contrast", post.get("con", 1.0))
	pm.set_shader_parameter("warm", 0.0)
	pm.set_shader_parameter("grain", 0.0)
	pm.set_shader_parameter("pixel_sharp", true)
	pm.set_shader_parameter("kuwa", post.get("kuwa", 0))
	pm.set_shader_parameter("levels", post.get("levels", 0))
	var pal := _palette(cfg.pal)
	pm.set_shader_parameter("pal_n", pal.size())
	pm.set_shader_parameter("pal", pal)
	pm.set_shader_parameter("pal_mix", post.get("pal_mix", 1.0))
	tr.material = pm
	add_child(tr)


func _palette(names: Array) -> PackedVector3Array:
	var out := PackedVector3Array()
	for nm in names:
		var j = JSON.parse_string(FileAccess.get_file_as_string(RSH + "pal/" + nm + ".json"))
		for h in j.colors:
			var c := Color(h)
			out.append(Vector3(c.r, c.g, c.b))
	while out.size() > 96:
		out.remove_at(out.size() - 1)
	return out


# ── 재질 ───────────────────────────────────────────
func _surf(tex_name: String, units := 2.0, uv_mode := 0, cut := 0.0, blend := false, tint := Color.WHITE) -> ShaderMaterial:
	var m := ShaderMaterial.new()
	m.shader = load(RSH + "ruin_surface.gdshader")
	m.set_shader_parameter("tex", load(RT + tex_name + ".png"))
	m.set_shader_parameter("tex_units", units)
	m.set_shader_parameter("uv_mode", uv_mode)
	m.set_shader_parameter("alpha_cut", cut)
	m.set_shader_parameter("edge_blend", blend)
	m.set_shader_parameter("bands", cfg.bands)
	m.set_shader_parameter("wrap", cfg.wrap)
	m.set_shader_parameter("tint", Vector3(tint.r, tint.g, tint.b))
	var d: Array = cfg.depth
	m.set_shader_parameter("depth_k", d[0])
	m.set_shader_parameter("depth_lo", d[1])
	m.set_shader_parameter("depth_hi", d[2])
	m.set_shader_parameter("depth_col", d[3])
	m.set_shader_parameter("depth_pow", d[4])
	return m


func _make_materials() -> void:
	mats = {}
	for k in ["grass", "grass_dry", "dirt", "cobble", "flag", "moss", "rock_top", "sand"]:
		mats[k] = _surf(k)
		mats[k + "_blend"] = _surf(k, 2.0, 0, 0.0, true)
	mats["rock"] = _surf("rock", 2.0)
	mats["masonry"] = _surf("masonry", 2.0)
	mats["block_top"] = _surf("block_top", 1.0)
	mats["carved"] = _surf("carved", 2.0)
	mats["bark"] = _surf("bark", 1.0)
	mats["iron"] = _surf("iron", 1.0)
	mats["void"] = _surf("void", 1.0)
	for k in ["leaves_red", "leaves_green", "leaves_dark", "ivy", "fern"]:
		mats[k] = _surf(k, 1.0, 1, 0.5)


# ── 물·폭포 ────────────────────────────────────────
func _water() -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for z in M.H:
		for x in M.W:
			if M.mat(x, z) != "w":
				continue
			var lvl: float = M.WATER_LEVEL.get(M.h(x, z), 0.55)
			var r := Rect2(x, z, 1, 1)
			for o in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
				if M.h(x + o.x, z + o.y) > M.h(x, z) or x + o.x < 0 or x + o.x >= M.W or z + o.y >= M.H or z + o.y < 0:
					r = r.grow_individual(0.3 if o.x < 0 else 0.0, 0.3 if o.y < 0 else 0.0, 0.3 if o.x > 0 else 0.0, 0.3 if o.y > 0 else 0.0)
			for v in [Vector3(r.position.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.end.y),
					Vector3(r.position.x, lvl, r.position.y), Vector3(r.end.x, lvl, r.end.y), Vector3(r.position.x, lvl, r.end.y)]:
				st.set_normal(Vector3.UP)
				st.add_vertex(v)
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_water.gdshader")
	m.set_shader_parameter("ripple", load(OT + "ripple.png"))
	m.set_shader_parameter("bands", 3)
	var w: Array = cfg.water
	m.set_shader_parameter("shallow", w[0])
	m.set_shader_parameter("deep", w[1])
	m.set_shader_parameter("glint", w[2])
	m.set_shader_parameter("foam", w[2])
	m.set_shader_parameter("glint_k", 0.35)
	m.set_shader_parameter("depth_scale", cfg.get("water_scale", 1.6))
	m.set_shader_parameter("bright", 1.0)
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(mi)


func _falls() -> void:
	# 큰 아치 굴 → 위 못, 위 못 턱 → 아래 호수
	_fall_sheet(14.6, 15.7, 9.4, 7.6, 3.25, 0.35)
	_fall_sheet(16.0, 17.4, 9.4, 7.6, 3.25, 0.4)
	# 아래 폭포: 갈래 셋(사이로 젖은 바위가 보이게)
	_fall_sheet(14.2, 15.2, 7.6, 0.55, 7.0, 0.55)
	_fall_sheet(15.45, 16.55, 7.6, 0.55, 7.0, 0.7)
	_fall_sheet(16.85, 17.8, 7.6, 0.55, 7.0, 0.5)


func _fall_sheet(x0: float, x1: float, top: float, bot: float, z: float, out: float) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var rows := 10
	for i in rows:
		var t0 := float(i) / rows
		var t1 := float(i + 1) / rows
		var q := [Vector3(x0, lerpf(top, bot, t0), z + out * pow(t0, 0.6)), Vector3(x1, lerpf(top, bot, t0), z + out * pow(t0, 0.6)),
			Vector3(x1 + 0.1 * t1, lerpf(top, bot, t1), z + out * pow(t1, 0.6)), Vector3(x0 - 0.1 * t1, lerpf(top, bot, t1), z + out * pow(t1, 0.6))]
		var u := [Vector2(0, t0), Vector2(1, t0), Vector2(1, t1), Vector2(0, t1)]
		for k in [0, 1, 2, 0, 2, 3]:
			st.set_normal(Vector3(0, 0.3, 1).normalized())
			st.set_uv(u[k])
			st.add_vertex(q[k])
	var mi := MeshInstance3D.new()
	mi.mesh = st.commit()
	var m := ShaderMaterial.new()
	m.shader = load(SH + "lab_falls.gdshader")
	m.set_shader_parameter("tex", load(OT + "falls.png"))
	m.set_shader_parameter("time_off", 0.2)
	m.set_shader_parameter("bright", 1.05)
	mi.material_override = m
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	world.add_child(mi)


# ── 빛 ─────────────────────────────────────────────
func _dir_light(d: Vector3, col: Color, e: float, shadow: bool) -> void:
	var l := DirectionalLight3D.new()
	world.add_child(l)
	l.look_at_from_position(Vector3.ZERO, d.normalized(), Vector3.UP if absf(d.normalized().y) < 0.99 else Vector3.FORWARD)
	l.light_color = col
	l.light_energy = e
	l.shadow_enabled = shadow
	if shadow:
		l.shadow_bias = 0.04
		l.shadow_normal_bias = 1.0
		l.directional_shadow_mode = DirectionalLight3D.SHADOW_ORTHOGONAL
		l.directional_shadow_max_distance = 90.0
		l.shadow_blur = 0.0


func _lights(props) -> void:
	_dir_light(cfg.sun[0], cfg.sun[1], cfg.sun[2], true)
	_dir_light(cfg.fill[0], cfg.fill[1], cfg.fill[2], false)
	if cfg.has("spot"):
		var s := SpotLight3D.new()
		world.add_child(s)
		s.position = cfg.spot[0]
		s.look_at(cfg.spot[0] + Vector3(0, -1, 0.05), Vector3.FORWARD)
		s.light_color = cfg.spot[1]
		s.light_energy = cfg.spot[2]
		s.spot_angle = cfg.spot[3]
		s.spot_range = 30.0
		s.spot_attenuation = 0.5
		s.shadow_enabled = true
	for L in props.lights:
		var o := OmniLight3D.new()
		o.position = L[0]
		o.light_color = L[1]
		o.light_energy = L[2] * 0.9
		o.omni_range = L[3]
		o.omni_attenuation = 1.2
		world.add_child(o)
	var fl := load(OT + "flame.png")
	for f in props.flames:
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(0.45, 0.68) * f[1] * 1.3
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
		gm.size = Vector2.ONE * f[1] * 2.6
		g.mesh = gm
		var m2 := ShaderMaterial.new()
		m2.shader = load(SH + "lab_glow.gdshader")
		m2.set_shader_parameter("billboard", true)
		m2.set_shader_parameter("color", Color(1.0, 0.6, 0.3))
		m2.set_shader_parameter("strength", 0.45)
		m2.set_shader_parameter("snap", 4.0)
		g.material_override = m2
		g.position = f[0] + Vector3(0, 0.2, 0)
		g.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(g)


# ── 캐릭터(게임 도트 인형 그림) ─────────────────────
func _actors(props) -> void:
	var sheets := {"party": load(OT + "party_sheet.png"), "mon": load(OT + "mon_sheet.png")}
	var blob_sh := Shader.new()
	blob_sh.code = "shader_type spatial;\nrender_mode blend_mul, unshaded, depth_draw_never, cull_disabled, shadows_disabled, fog_disabled;\nvoid fragment(){ float d = length((UV - 0.5) * 2.0); ALBEDO = mix(vec3(1.0), vec3(0.3, 0.32, 0.35), step(d, 0.8)); }"
	for a in props.actors:
		var tex: Texture2D = sheets[a[0]]
		var tw := float(tex.get_width())
		var th := float(tex.get_height())
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(2.0, 1.75)
		qm.center_offset = Vector3(0, qm.size.y * 0.5 - 2.0 / 32.0, 0)
		q.mesh = qm
		var m := ShaderMaterial.new()
		m.shader = load(SH + "lab_sprite.gdshader")
		m.set_shader_parameter("tex", tex)
		m.set_shader_parameter("region", Vector4((a[2] * 128 + 32) / tw, (a[1] * 130 + 40) / th, 64.0 / tw, 56.0 / th))
		m.set_shader_parameter("bands", 2)
		# 캐릭터도 장면 빛에 묻히게: 자체 밝기 거의 없이, 빛은 지형보다 약하게(판은 모든 빛을 정면으로 받으므로), 깊이 어둠 같이
		m.set_shader_parameter("self_k", 0.12)
		m.set_shader_parameter("light_k", 0.48)
		var d: Array = cfg.depth
		m.set_shader_parameter("depth_k", d[0])
		m.set_shader_parameter("depth_lo", d[1])
		m.set_shader_parameter("depth_hi", d[2])
		m.set_shader_parameter("depth_col", d[3])
		m.set_shader_parameter("depth_pow", d[4])
		q.material_override = m
		q.position = a[3]
		q.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		world.add_child(q)
		var b := MeshInstance3D.new()
		var pm := PlaneMesh.new()
		pm.size = Vector2(0.7, 0.4)
		b.mesh = pm
		var bm := ShaderMaterial.new()
		bm.shader = blob_sh
		b.material_override = bm
		b.position = a[3] + Vector3(0, 0.02, 0)
		world.add_child(b)


# ── 카메라·윤곽·찍기 ───────────────────────────────
func _camera() -> void:
	cam = Camera3D.new()
	world.add_child(cam)
	var target: Vector3 = cfg.target
	var back := cam_basis.z
	if cfg.cam == "persp":
		cam.projection = Camera3D.PROJECTION_PERSPECTIVE
		cam.fov = cfg.fov
		cam.position = target + back * float(cfg.dist)
		cam.far = 200.0
	else:
		cam.projection = Camera3D.PROJECTION_ORTHOGONAL
		cam.size = cfg.size
		cam.position = target + back * 50.0
		cam.near = 1.0
		cam.far = 140.0
	cam.basis = cam_basis
	cam.current = true


func _edges() -> void:
	var e: Array = cfg.edge
	for kind in [0, 1]:
		var q := MeshInstance3D.new()
		var qm := QuadMesh.new()
		qm.size = Vector2(2, 2)
		q.mesh = qm
		q.extra_cull_margin = 16384.0
		var m := ShaderMaterial.new()
		m.shader = load(SH + ("lab_edges.gdshader" if kind == 0 else "lab_edges_add.gdshader"))
		m.set_shader_parameter("pass_kind", kind)
		m.set_shader_parameter("mode", 0)
		m.set_shader_parameter("shade_tint", e[0])
		m.set_shader_parameter("edge_k", e[1])
		m.set_shader_parameter("crease_k", e[2])
		m.set_shader_parameter("ridge_k", e[3])
		m.set_shader_parameter("light_tint", Color(1.0, 0.97, 0.9))
		m.set_shader_parameter("edge_thr", 0.3 if cfg.cam == "ortho" else 0.5)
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
		print("찍음 ", out)
	get_tree().quit()
