extends Control
## 메인 메뉴 그림(2026-12-20): assets/title 층(tools/art/make_title_art.py가 구움)을 640×360 도트 화면(SubViewport)에 쌓고
## 화면을 덮도록 늘려 보인다(가장 가까운 점 — 도트 그대로). pan 0 = 위(칼레단·해시계탑), 1 = 아래(닻의 방).
## 층마다 시차(먼 것은 덜 움직임) — 위 그림이 내려가며 땅 단면 아래 동굴이 올라오는 BG3식 전환.
## 움직임: 구름 흐름·배·새 떼·깃발·해 빛살·바다 반짝임·잎/풀 흔들림·떨어지는 잎·등불 깜박임 / 횃불·닻 빛 맥박·불티·안개.

const DIR := "res://assets/title/"
const VW := 640
const VH := 360
const DROP := 440.0  # 아래 화면까지 내려가는 도트

var pan := 0.0
var t := 0.0
var vp: SubViewport
var view: TextureRect
var root: Node2D
var layout: Dictionary = {}
var _layers: Array = []  # [노드, 기준 y, 시차, 기준 x]
var _clouds: Array = []  # [노드 둘, 시차, 속도, 기준 y]
var _birds: Array = []
var _ships: Array = []
var _anim: Array = []  # [Sprite2D, 프레임 수, fps, 위상]
var _glow: Sprite2D
var _lantern: Sprite2D
var _rays: ColorRect


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	vp = SubViewport.new()
	vp.size = Vector2i(VW, VH)
	vp.disable_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	vp.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	add_child(vp)
	view = TextureRect.new()
	view.texture = vp.get_texture()
	view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	view.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(view)
	root = Node2D.new()
	vp.add_child(root)
	var txt := FileAccess.get_file_as_string(DIR + "layout.json")
	var parsed: Variant = JSON.parse_string(txt)
	if parsed is Dictionary:
		layout = parsed
	_build()
	_place()


func _tex(name: String) -> Texture2D:
	return load(DIR + name + ".png")


func _sprite(name: String, y: float, factor: float, x: float = 0.0) -> Sprite2D:
	var s := Sprite2D.new()
	s.texture = _tex(name)
	s.centered = false
	root.add_child(s)
	_layers.append([s, y, factor, x])
	return s


func _build() -> void:
	_sprite("sky", 0, 0.25)
	_rays = ColorRect.new()
	_rays.size = Vector2(VW, 260)
	_rays.material = _shader_mat(RAYS_SHADER)
	_rays.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_rays)
	_layers.append([_rays, 0, 0.25, 0])
	_cloud_band("clouds_far", 0, 0.3, 2.5)
	_sprite("mountains", 0, 0.35)
	_sprite("sea", 0, 0.45)
	var glint := _sprite("sea_glint", 0, 0.45)
	glint.material = _shader_mat(GLINT_SHADER)
	for sh: Array in layout.get("ships", []):
		var s := Sprite2D.new()
		s.texture = _tex("ships")
		s.hframes = 2
		s.frame = 0 if float(sh[2]) > 0 else 1
		root.add_child(s)
		_ships.append([s, float(sh[0]), float(sh[1]), float(sh[2])])
	_sprite("city", 0, 0.45)
	for f: Array in layout.get("flags", []):
		var sc := float(f[2])
		var fs := Sprite2D.new()
		fs.texture = _tex("flag")
		fs.hframes = 4
		fs.centered = false
		fs.offset = Vector2(0, -12)
		fs.scale = Vector2.ONE * (1.0 if sc >= 1.0 else 0.5)
		root.add_child(fs)
		_layers.append([fs, float(f[1]) + 1, 0.45 if sc < 0.8 else 0.7, float(f[0])])
		_anim.append([fs, 4, 7.0, randf() * 4.0])
	_cloud_band("clouds_near", -20, 0.38, 5.0)
	for i in 7:
		var b := Sprite2D.new()
		b.texture = _tex("bird")
		b.hframes = 4
		root.add_child(b)
		_birds.append([b, i])
		_anim.append([b, 4, 6.0 + randf() * 2.0, randf() * 4.0])
	_sprite("mid", 0, 0.7)
	_sprite("cave", DROP, 1.0)
	_glow = _sprite("glow", DROP, 1.0)
	_glow.material = _add_mat()
	for tp: Array in layout.get("torches", []):
		var fl := Sprite2D.new()
		fl.texture = _tex("flame")
		fl.hframes = 8
		fl.centered = false
		fl.offset = Vector2(-6, -19)
		root.add_child(fl)
		_layers.append([fl, float(tp[1]), 1.0, float(tp[0])])
		_anim.append([fl, 8, 11.0, randf() * 8.0])
		var halo := _halo(26.0, Color(1.0, 0.62, 0.25, 0.5))
		_layers.append([halo, float(tp[1]) - 8, 1.0, float(tp[0])])
	_embers()
	_fog()
	_sprite("fore", 0, 1.0)
	if layout.has("lantern"):
		_lantern = _halo(16.0, Color(1.0, 0.8, 0.4, 0.55))
		_layers.append([_lantern, float(layout["lantern"][1]), 1.0, float(layout["lantern"][0])])
	var sway := _sprite("sway", 0, 1.0)
	sway.material = _shader_mat(SWAY_SHADER)
	_falling_leaves()
	_sprite("cave_fore", DROP, 1.15)


func _cloud_band(name: String, y: float, factor: float, speed: float) -> void:
	var a := Sprite2D.new()
	var b := Sprite2D.new()
	for s: Sprite2D in [a, b]:
		s.texture = _tex(name)
		s.centered = false
		root.add_child(s)
	_clouds.append([a, b, factor, speed, y, randf() * 1280.0])


func _halo(radius: float, col: Color) -> Sprite2D:
	var g := Gradient.new()
	g.set_color(0, col)
	g.set_color(1, Color(col.r, col.g, col.b, 0.0))
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.fill = GradientTexture2D.FILL_RADIAL
	gt.fill_from = Vector2(0.5, 0.5)
	gt.fill_to = Vector2(1.0, 0.5)
	gt.width = int(radius * 2)
	gt.height = int(radius * 2)
	var s := Sprite2D.new()
	s.texture = gt
	s.material = _add_mat()
	root.add_child(s)
	return s


func _add_mat() -> CanvasItemMaterial:
	var m := CanvasItemMaterial.new()
	m.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	return m


func _shader_mat(code: String) -> ShaderMaterial:
	var sh := Shader.new()
	sh.code = code
	var m := ShaderMaterial.new()
	m.shader = sh
	return m


func _dot_tex(px: int) -> Texture2D:
	var img := Image.create(px, px, false, Image.FORMAT_RGBA8)
	img.fill(Color.WHITE)
	return ImageTexture.create_from_image(img)


func _particles(pos: Vector2, factor: float) -> CPUParticles2D:
	var p := CPUParticles2D.new()
	p.texture = _dot_tex(1)
	root.add_child(p)
	_layers.append([p, pos.y, factor, pos.x])
	return p


## 닻에서 오르는 불티 + 왼쪽 먼지
func _embers() -> void:
	var e := _particles(Vector2(430, DROP + 210), 1.0)
	e.amount = 46
	e.lifetime = 6.0
	e.preprocess = 6.0
	e.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	e.emission_rect_extents = Vector2(170, 60)
	e.direction = Vector2(0, -1)
	e.spread = 25.0
	e.gravity = Vector2(3, -6)
	e.initial_velocity_min = 4.0
	e.initial_velocity_max = 12.0
	var g := Gradient.new()
	g.set_color(0, Color(1.0, 0.85, 0.45, 0.0))
	g.add_point(0.2, Color(1.0, 0.7, 0.3, 1.0))
	g.set_color(g.get_point_count() - 1, Color(0.8, 0.3, 0.1, 0.0))
	e.color_ramp = g
	var d := _particles(Vector2(150, DROP + 180), 1.0)
	d.amount = 18
	d.lifetime = 9.0
	d.preprocess = 9.0
	d.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	d.emission_rect_extents = Vector2(150, 120)
	d.gravity = Vector2(2, 0.5)
	d.initial_velocity_min = 0.5
	d.initial_velocity_max = 2.0
	d.color = Color(0.75, 0.6, 0.5, 0.35)


## 나무에서 떨어지는 잎(금빛·초록)
func _falling_leaves() -> void:
	var p := _particles(Vector2(110, 60), 1.0)
	p.amount = 10
	p.lifetime = 9.0
	p.preprocess = 9.0
	p.texture = _dot_tex(2)
	p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	p.emission_rect_extents = Vector2(110, 40)
	p.gravity = Vector2(6, 9)
	p.initial_velocity_min = 2.0
	p.initial_velocity_max = 6.0
	p.angular_velocity_min = -90.0
	p.angular_velocity_max = 90.0
	var cr := Gradient.new()
	cr.set_color(0, Color(0.85, 0.7, 0.3))
	cr.set_color(1, Color(0.55, 0.62, 0.26))
	p.color_initial_ramp = cr


func _fog() -> void:
	var f := ColorRect.new()
	f.size = Vector2(VW, 110)
	f.material = _shader_mat(FOG_SHADER)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(f)
	_layers.append([f, DROP + 250, 1.0, 0])


func _process(delta: float) -> void:
	t += delta
	for a: Array in _anim:
		var s: Sprite2D = a[0]
		s.frame = int(t * float(a[2]) + float(a[3])) % int(a[1])
	if _glow:
		_glow.modulate.a = 0.8 + 0.2 * sin(t * 1.3) + 0.05 * sin(t * 4.1)
	if _lantern:
		_lantern.modulate.a = 0.75 + 0.2 * sin(t * 7.0) * sin(t * 2.3)
	_place()


## 층 자리(시차) — 도트 단위로 반올림
func _place() -> void:
	var py := pan * DROP
	for l: Array in _layers:
		var n: Node2D = l[0] if l[0] is Node2D else null
		var y := float(l[1]) - py * float(l[2])
		if l[0] is Control:
			(l[0] as Control).position = Vector2(float(l[3]), roundf(y))
		elif n:
			n.position = Vector2(float(l[3]), roundf(y))
	for c: Array in _clouds:
		var x := fposmod(-t * float(c[3]) - float(c[5]), 1280.0)
		var y := float(c[4]) - py * float(c[2])
		(c[0] as Sprite2D).position = Vector2(roundf(x - 1280.0), roundf(y))
		(c[1] as Sprite2D).position = Vector2(roundf(x), roundf(y))
	for s: Array in _ships:
		var x := float(s[1]) + sin(t * 0.05 + float(s[1])) * 14.0 * signf(float(s[3]))
		var bob := 1.0 if fmod(t + float(s[1]), 3.0) < 1.5 else 0.0
		(s[0] as Sprite2D).position = Vector2(roundf(x), roundf(float(s[2]) - py * 0.45 + bob - 5.0))
	# 새 떼: 왼쪽 → 오른쪽 45초 한 바퀴, 물결치듯
	var cyc := fposmod(t / 45.0, 1.0)
	for b: Array in _birds:
		var i: int = b[1]
		var bx := -40.0 + cyc * (VW + 80.0) - float(i % 3) * 9.0 - float(i) * 4.0
		var by := 95.0 + sin(t * 0.5 + float(i)) * 4.0 + float(i % 4) * 5.0 + sin(cyc * 6.0) * 12.0
		(b[0] as Sprite2D).position = Vector2(roundf(bx), roundf(by - py * 0.3))


const RAYS_SHADER := """
shader_type canvas_item;
render_mode blend_add;
void fragment() {
	vec2 p = floor(UV * vec2(640.0, 260.0));
	vec2 sun = vec2(522.0, 203.0);
	vec2 d = p - sun;
	float ang = atan(d.y, d.x);
	float r = length(d);
	float band = pow(max(0.0, cos(ang * 9.0 + TIME * 0.05) * 0.5 + 0.5), 6.0) + pow(max(0.0, cos(ang * 5.0 - TIME * 0.03 + 1.3) * 0.5 + 0.5), 8.0) * 0.6;
	float fall = clamp(1.0 - r / 330.0, 0.0, 1.0);
	float a = band * fall * fall * 0.16 * step(d.y, 0.0);
	float dither = fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
	a = floor(a * 24.0 + dither) / 24.0;
	COLOR = vec4(1.0, 0.9, 0.65, a);
}
"""

const GLINT_SHADER := """
shader_type canvas_item;
float h(vec2 p) { return fract(sin(dot(p, vec2(41.3, 289.1))) * 43758.5453); }
void fragment() {
	vec4 c = texture(TEXTURE, UV);
	vec2 p = floor(UV * vec2(640.0, 400.0));
	float k = h(p + floor(TIME * 2.5 + h(p) * 5.0));
	COLOR = vec4(c.rgb, c.a * step(0.45, k));
}
"""

const SWAY_SHADER := """
shader_type canvas_item;
void fragment() {
	vec2 size = vec2(640.0, 800.0);
	vec2 p = UV * size;
	float s = sin(TIME * 1.5 + p.y * 0.08 + p.x * 0.02) * 0.6 + sin(TIME * 0.6 + p.x * 0.015) * 0.7;
	vec2 uv = UV + vec2(floor(s + 0.5) / size.x, 0.0);
	COLOR = texture(TEXTURE, uv);
}
"""

const FOG_SHADER := """
shader_type canvas_item;
float h(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float n(vec2 p) { vec2 i = floor(p); vec2 f = fract(p); f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1, 0)), f.x), mix(h(i + vec2(0, 1)), h(i + vec2(1, 1)), f.x), f.y); }
void fragment() {
	vec2 p = floor(UV * vec2(640.0, 110.0));
	float v = n(p / vec2(38.0, 9.0) + vec2(TIME * 0.06, 0.0)) * 0.6 + n(p / vec2(15.0, 5.0) - vec2(TIME * 0.11, 0.0)) * 0.4;
	float a = clamp(v * UV.y * 1.5 - 0.25, 0.0, 1.0) * 0.55;
	float dither = h(p);
	a = floor(a * 6.0 + dither) / 6.0;
	COLOR = vec4(0.32, 0.22, 0.24, a);
}
"""
