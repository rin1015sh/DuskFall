extends Control
## 메인 메뉴 그림(2026-12-20 사용자 일러스트): assets/title/key_art.png(640×960 도트 — tools/art/make_title_pixel.py가 굽는다)를
## 640×360 도트 화면(SubViewport)으로 보고, 화면을 덮도록 늘린다(가장 가까운 점 — 도트 그대로).
## pan 0 = 위(칼레단·해시계탑·반 해), 1 = 아래(닻의 방) — 들의 개울이 폭포가 되어 동굴로 떨어지는 한 장 풍경을 따라 내려간다.
## 움직임: 그림 위 셰이더(anim_mask.png — R 폭포 물줄기·G 잎/풀/깃발 흔들림·B 바다·웅덩이 반짝임) +
## 해 빛살·해/등불/횃불/닻 빛 맥박, 새 떼, 떨어지는 잎, 물보라, 닻의 불티, 먼지, 안개.

const DIR := "res://assets/title/"
const VW := 640
const VH := 360

var pan := 0.0
var t := 0.0
var drop := 600.0  # 아래 화면까지 내려가는 도트(layout.json drop)
var vp: SubViewport
var view: TextureRect
var world: Node2D
var layout: Dictionary = {}
var _birds: Array = []
var _pulse: Array = []  # [Sprite2D, 기본 알파, 빠르기, 깜박임(횃불)]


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
	world = Node2D.new()
	vp.add_child(world)
	var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(DIR + "layout.json"))
	if parsed is Dictionary:
		layout = parsed
	drop = float(layout.get("drop", drop))
	_build()
	_place()


func _pt(key: String) -> Vector2:
	var a: Array = layout.get(key, [0, 0])
	return Vector2(float(a[0]), float(a[1]))


func _build() -> void:
	var base := Sprite2D.new()
	base.texture = load(DIR + "key_art.png")
	base.centered = false
	var mat := _shader_mat(BASE_SHADER)
	mat.set_shader_parameter("mask", load(DIR + "anim_mask.png"))
	mat.set_shader_parameter("size", base.texture.get_size())
	base.material = mat
	world.add_child(base)
	var sun := _pt("sun")
	var rays := ColorRect.new()
	rays.size = Vector2(VW, sun.y + 4.0)
	rays.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rays.material = _shader_mat(RAYS_SHADER)
	rays.material.set_shader_parameter("sun", sun)
	world.add_child(rays)
	_glow(sun, 46.0, Color(1.0, 0.86, 0.55, 0.32), 0.5, false)
	_glow(_pt("lantern"), 12.0, Color(1.0, 0.8, 0.4, 0.6), 2.3, true)
	for tp: Array in layout.get("torches", []):
		_glow(Vector2(float(tp[0]), float(tp[1]) - 4.0), 24.0, Color(1.0, 0.6, 0.25, 0.5), 3.1, true)
	_glow(_pt("anchor"), float(layout.get("anchor_r", 74)) * 0.9, Color(1.0, 0.7, 0.3, 0.36), 1.2, false)
	for i in 7:
		var b := Sprite2D.new()
		b.texture = load(DIR + "bird.png")
		b.hframes = 4
		world.add_child(b)
		_birds.append([b, i, randf() * 4.0])
	_falling_leaves()
	_spray()
	_embers()
	_fog()


## 더해 그리는 빛(맥박·깜박임)
func _glow(pos: Vector2, radius: float, col: Color, speed: float, flicker: bool) -> void:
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
	s.position = pos
	var m := CanvasItemMaterial.new()
	m.blend_mode = CanvasItemMaterial.BLEND_MODE_ADD
	s.material = m
	world.add_child(s)
	_pulse.append([s, speed, flicker, randf() * TAU])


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


func _particles(pos: Vector2, extents: Vector2, amount: int, life: float) -> CPUParticles2D:
	var p := CPUParticles2D.new()
	p.texture = _dot_tex(1)
	p.position = pos
	p.amount = amount
	p.lifetime = life
	p.preprocess = life
	p.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	p.emission_rect_extents = extents
	world.add_child(p)
	return p


func _ramp(a: Color, mid: Color, b: Color) -> Gradient:
	var g := Gradient.new()
	g.set_color(0, a)
	g.add_point(0.25, mid)
	g.set_color(g.get_point_count() - 1, b)
	return g


## 나무에서 떨어지는 잎(금빛·초록)
func _falling_leaves() -> void:
	var box: Array = layout.get("leaves", [[25, 12], [230, 160]])
	var a := Vector2(float(box[0][0]), float(box[0][1]))
	var b := Vector2(float(box[1][0]), float(box[1][1]))
	var p := _particles((a + b) / 2.0, (b - a) / 2.0, 9, 10.0)
	p.texture = _dot_tex(2)
	p.gravity = Vector2(7, 8)
	p.initial_velocity_min = 2.0
	p.initial_velocity_max = 6.0
	var cr := Gradient.new()
	cr.set_color(0, Color(0.92, 0.74, 0.32))
	cr.set_color(1, Color(0.6, 0.62, 0.28))
	p.color_initial_ramp = cr


## 폭포가 동굴로 떨어지는 곳의 물보라 + 빛줄기 속 먼지
func _spray() -> void:
	var foot := _pt("fall_foot")
	var p := _particles(foot, Vector2(40, 6), 40, 3.5)
	p.direction = Vector2(0, -1)
	p.spread = 70.0
	p.gravity = Vector2(4, 6)
	p.initial_velocity_min = 6.0
	p.initial_velocity_max = 16.0
	p.color_ramp = _ramp(Color(1, 0.96, 0.88, 0.0), Color(1, 0.94, 0.82, 0.55), Color(1, 0.9, 0.75, 0.0))
	var d := _particles(foot + Vector2(-10, -70), Vector2(60, 70), 22, 8.0)
	d.gravity = Vector2(1.5, 0.6)
	d.initial_velocity_min = 0.5
	d.initial_velocity_max = 2.0
	d.color = Color(1.0, 0.86, 0.6, 0.4)


## 닻과 횃불에서 오르는 불티
func _embers() -> void:
	var anc := _pt("anchor")
	var e := _particles(anc + Vector2(0, 40), Vector2(120, 50), 44, 6.0)
	e.direction = Vector2(0, -1)
	e.spread = 25.0
	e.gravity = Vector2(3, -6)
	e.initial_velocity_min = 4.0
	e.initial_velocity_max = 12.0
	e.color_ramp = _ramp(Color(1.0, 0.85, 0.45, 0.0), Color(1.0, 0.7, 0.3, 1.0), Color(0.8, 0.3, 0.1, 0.0))
	for tp: Array in layout.get("torches", []):
		var f := _particles(Vector2(float(tp[0]), float(tp[1]) - 6.0), Vector2(3, 2), 6, 2.2)
		f.direction = Vector2(0, -1)
		f.spread = 18.0
		f.gravity = Vector2(0, -10)
		f.initial_velocity_min = 6.0
		f.initial_velocity_max = 14.0
		f.color_ramp = _ramp(Color(1.0, 0.9, 0.5, 0.0), Color(1.0, 0.75, 0.3, 1.0), Color(0.9, 0.35, 0.1, 0.0))


func _fog() -> void:
	var band: Array = layout.get("fog", [794, 900])
	var f := ColorRect.new()
	f.position = Vector2(0, float(band[0]))
	f.size = Vector2(VW, float(band[1]) - float(band[0]))
	f.material = _shader_mat(FOG_SHADER)
	f.mouse_filter = Control.MOUSE_FILTER_IGNORE
	world.add_child(f)


func _process(delta: float) -> void:
	t += delta
	for p: Array in _pulse:
		var s: Sprite2D = p[0]
		var k := float(p[1])
		if p[2]:
			s.modulate.a = 0.78 + 0.22 * sin(t * k * 2.3 + p[3]) * sin(t * k + p[3] * 0.7)
		else:
			s.modulate.a = 0.85 + 0.15 * sin(t * k + p[3])
	_place()


## 내려가기(도트 단위로 반올림) + 새 떼
func _place() -> void:
	world.position = Vector2(0, -roundf(pan * drop))
	# 새 떼: 왼쪽 → 오른쪽 50초 한 바퀴, 물결치듯
	var cyc := fposmod(t / 50.0, 1.0)
	var y0 := float(layout.get("birds_y", 94))
	for b: Array in _birds:
		var i: int = b[1]
		var s: Sprite2D = b[0]
		s.frame = int(t * 6.5 + float(b[2])) % 4
		var bx := -40.0 + cyc * (VW + 80.0) - float(i % 3) * 9.0 - float(i) * 4.0
		var by := y0 + sin(t * 0.5 + float(i)) * 4.0 + float(i % 4) * 5.0 + sin(cyc * 6.0) * 12.0
		s.position = Vector2(roundf(bx), roundf(by))


## 그림 셰이더: 마스크 G = 가로 1~2도트 흔들림(잎·풀·깃발), R = 폭포 물줄기 밝은 띠가 아래로 흐름, B = 밝은 물 반짝임.
## 밝기 변화는 몇 단계로 끊어 도트 느낌을 지킨다.
const BASE_SHADER := """
shader_type canvas_item;
uniform sampler2D mask : filter_nearest;
uniform vec2 size = vec2(640.0, 960.0);
float h(vec2 p) { return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453); }
float n(vec2 p) { vec2 i = floor(p); vec2 f = fract(p); f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1, 0)), f.x), mix(h(i + vec2(0, 1)), h(i + vec2(1, 1)), f.x), f.y); }
void fragment() {
	vec2 uv = UV;
	vec3 m = texture(mask, UV).rgb;
	vec2 p = floor(UV * size);
	if (m.g > 0.01) {
		float s = sin(TIME * 1.4 + p.y * 0.09 + p.x * 0.03) * 0.7 + sin(TIME * 0.55 + p.x * 0.02 + p.y * 0.01) * 0.6;
		uv.x += floor(s * m.g * 1.3 + 0.5) / size.x;
	}
	vec4 c = texture(TEXTURE, uv);
	if (m.r > 0.01) {
		float f = n(vec2(p.x * 0.42, p.y * 0.11 - TIME * 4.5)) * 0.6 + n(vec2(p.x * 0.9 + 13.0, p.y * 0.3 - TIME * 8.0)) * 0.4;
		c.rgb += (step(0.62, f) * 0.13 - step(f, 0.33) * 0.07) * m.r;
	}
	if (m.b > 0.01) {
		float lum = dot(c.rgb, vec3(0.3, 0.55, 0.15));
		float f = n(vec2(p.x * 0.3 + TIME * 0.7, p.y * 1.5 + TIME * 0.2));
		c.rgb *= 1.0 + (step(0.66, f) * 0.22 - step(f, 0.3) * 0.1) * m.b * smoothstep(0.45, 0.8, lum);
	}
	COLOR = c;
}
"""

const RAYS_SHADER := """
shader_type canvas_item;
render_mode blend_add;
uniform vec2 sun = vec2(320.0, 199.0);
void fragment() {
	vec2 p = floor(UV * vec2(640.0, sun.y + 4.0));
	vec2 d = p - sun;
	float ang = atan(d.y, d.x);
	float r = length(d);
	float band = pow(max(0.0, cos(ang * 11.0 + TIME * 0.05) * 0.5 + 0.5), 6.0) + pow(max(0.0, cos(ang * 6.0 - TIME * 0.03 + 1.3) * 0.5 + 0.5), 8.0) * 0.6;
	float fall = clamp(1.0 - r / 300.0, 0.0, 1.0);
	float a = band * fall * fall * 0.12 * step(d.y, 0.0);
	float dither = fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453);
	a = floor(a * 24.0 + dither) / 24.0;
	COLOR = vec4(1.0, 0.9, 0.65, a);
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
	float side = clamp(1.25 - UV.x * 1.6, 0.0, 1.0);
	float a = clamp(v * sin(UV.y * 3.14159) * 1.6 - 0.3, 0.0, 1.0) * 0.5 * side;
	a = floor(a * 6.0 + h(p)) / 6.0;
	COLOR = vec4(0.42, 0.34, 0.44, a);
}
"""
