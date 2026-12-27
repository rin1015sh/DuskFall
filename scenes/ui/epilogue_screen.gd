extends CanvasLayer
## 에필로그 화면(2026-12-24): 결말 뒤 장면들을 한 장씩 — 세계 → 지역 → 동료 → 주인공의 손등. 고르는 일은 scripts/rules/epilogue.gd.
## 하늘은 처음 장면(세계)의 해 움직임(sky)대로 흐르고 그 뒤로는 그 하늘 그대로(밤·별 / 멈춘 저녁), 앞 풍경만 바뀐다.
## 넘기기: 화면 아무 곳·[계속]·Space·Enter. 글이 다 나오기 전에 누르면 글을 마저 보인다. 끝나면 finished.

signal finished
signal covered  # 화면을 다 덮었다 — 뒤의 게임 화면은 그만 그려도 된다

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Land := preload("res://scenes/ui/epilogue_land.gd")
const Epilogue := preload("res://scripts/rules/epilogue.gd")
const SKY := preload("res://scenes/ui/epilogue_sky.gdshader")
## 해의 움직임: 처음 높이 → 끝 높이, 걸리는 시간, 밤, 재. wake = 몇 초 뒤 풀벌레가 우나(없으면 끝까지 아무 소리도 없다)
const SKIES := {
	"sink": {"from": 0.16, "to": -0.24, "sec": 9.0, "night": 1.0, "ash": 0.0, "wake": 11.0},
	"fall": {"from": 0.2, "to": -0.3, "sec": 1.3, "night": 0.72, "ash": 1.0, "wake": 8.0},
	"linger": {"from": 0.14, "to": -0.2, "sec": 22.0, "night": 0.94, "ash": 0.0, "wake": 20.0},
	"still": {"from": 0.13, "to": 0.13, "sec": 0.1, "night": 0.0, "ash": 0.0},
}
const MARKS := {"none": 0, "half": 1, "full": 2, "line": 3}
const TalkText := preload("res://scenes/ui/talk_text.gd")
const TypeLabel := preload("res://scenes/ui/type_label.gd")

var world: Dictionary
var list: Array = []
var index := -1
var mat: ShaderMaterial
var text: RichTextLabel
var pages: Array = []
var page_at := 0
var _person := ""
var who_name: Label
var face: TextureRect
var face_box: PanelContainer
var next_btn: Button
var _dots := Vector2i(480, 270)
var _tw: Tween
var _land_tw: Tween
var _own: Array[Node] = []
var caption: Label  # 첫 풀벌레가 울 때의 작은 글


## 장면을 열고, 끝나면 처음 화면(메인 메뉴)으로. start = 캡처용 첫 장 번호(하늘은 다 흐른 뒤로)
static func open(host: Node, w: Dictionary, start := 0) -> CanvasLayer:
	var e: CanvasLayer = load("res://scenes/ui/epilogue_screen.gd").new()
	e.world = w
	e.list = Epilogue.slides(w)
	e.index = clampi(start, 0, maxi(0, e.list.size() - 1)) - 1
	e.finished.connect(func() -> void: host.get_tree().reload_current_scene())
	e.covered.connect(func() -> void:
		if host.get("pixel") != null:
			host.pixel.pause())
	host.add_child(e)
	return e


func _ready() -> void:
	layer = 110
	var vs := get_viewport().get_visible_rect().size
	var dot := maxf(1.0, roundf(vs.y / 270.0))
	_dots = Vector2i(ceili(vs.x / dot), ceili(vs.y / dot))
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	root.theme = S.theme()
	root.gui_input.connect(func(e: InputEvent) -> void:
		if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
			advance())
	add_child(root)
	# 하늘은 도트 크기 화면에 한 번 그려 키운다(큰 화면에서도 가볍게)
	var vp := SubViewport.new()
	vp.size = _dots
	vp.disable_3d = true
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(vp)
	var sky := ColorRect.new()
	sky.size = Vector2(_dots)
	mat = ShaderMaterial.new()
	mat.shader = SKY
	mat.set_shader_parameter("dots", Vector2(_dots))
	mat.set_shader_parameter("horizon", Land.HORIZON)
	sky.material = mat
	vp.add_child(sky)
	var view := TextureRect.new()
	view.texture = vp.get_texture()
	view.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	view.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	view.size = Vector2(_dots) * dot
	view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(view)
	_build_panel(root)
	caption = Label.new()
	caption.set_anchors_preset(Control.PRESET_TOP_WIDE)
	caption.offset_top = 40
	caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	caption.add_theme_font_size_override("font_size", 18)
	caption.add_theme_color_override("font_color", S.TEXT)
	caption.modulate.a = 0.0
	caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(caption)
	root.modulate.a = 0.0
	var fade := create_tween()
	fade.tween_property(root, "modulate:a", 1.0, 1.2)
	fade.tween_callback(covered.emit)
	advance()


func _build_panel(root: Control) -> void:
	var box := PanelContainer.new()
	box.add_theme_stylebox_override("panel", S.panel(12, S.BRONZE, Color(S.BG, 0.93)))
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
	box.anchor_left = 0.14
	box.anchor_right = 0.86
	box.offset_top = -202
	box.offset_bottom = -20
	root.add_child(box)
	var m := MarginContainer.new()
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for k: String in ["left", "right", "top", "bottom"]:
		m.add_theme_constant_override("margin_" + k, 14)
	box.add_child(m)
	var row := HBoxContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 22)
	m.add_child(row)
	face_box = PanelContainer.new()
	face_box.add_theme_stylebox_override("panel", S.slot(S.BRONZE))
	face_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	face_box.custom_minimum_size = Vector2(126, 147)
	face_box.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	row.add_child(face_box)
	face = TextureRect.new()
	face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	face.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	face.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	face.mouse_filter = Control.MOUSE_FILTER_IGNORE
	face_box.add_child(face)
	var col := VBoxContainer.new()
	col.mouse_filter = Control.MOUSE_FILTER_IGNORE
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.add_theme_constant_override("separation", 8)
	row.add_child(col)
	who_name = S.title("", 24)
	col.add_child(who_name)
	text = TypeLabel.new(20)
	text.size_flags_vertical = Control.SIZE_EXPAND_FILL
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	col.add_child(text)
	next_btn = Button.new()
	next_btn.custom_minimum_size = Vector2(150, 44)
	next_btn.size_flags_horizontal = Control.SIZE_SHRINK_END
	next_btn.size_flags_vertical = Control.SIZE_SHRINK_END
	next_btn.focus_mode = Control.FOCUS_NONE
	next_btn.pressed.connect(advance)
	row.add_child(next_btn)


func _input(e: InputEvent) -> void:
	if e is InputEventKey:
		if e.pressed and not e.echo and e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
			advance()
		get_viewport().set_input_as_handled()  # 뒤의 게임으로 새지 않게


## 글이 나오는 중이면 마저 보이고, 다 나왔으면 다음 장
func advance() -> void:
	if text.typing:
		text.finish()
		return
	if page_at < pages.size() - 1:
		page_at += 1
		_page()
		return
	if index >= list.size() - 1:
		finished.emit()
		return
	show_slide(index + 1)


func show_slide(i: int) -> void:
	index = i
	var s: Dictionary = list[i]
	var first := mat.get_shader_parameter("land") == null
	if first:
		_run_sky(str(list[0].get("sky", "still")), i > 0)
	var tex := Land.paint(str(s["land"]), _dots)
	mat.set_shader_parameter("land_prev", tex if first else mat.get_shader_parameter("land"))
	mat.set_shader_parameter("land", tex)
	if _land_tw != null:
		_land_tw.kill()
	_land_tw = create_tween()
	_land_tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("swap", v), 0.0, 1.0, 0.9)
	mat.set_shader_parameter("mark", MARKS.get(str(s.get("mark", "none")), 0))
	_show_person(str(s.get("who", "")))
	pages = TalkText.pages(UiText.name_of(s["text"]))
	_person = who_name.text if who_name.visible else ""
	page_at = 0
	_page()
	if i == list.size() - 1:
		Sfx.play("far_bell")


func _page() -> void:
	var p: Dictionary = pages[page_at]
	who_name.text = p["who"] if p["who"] != "" else _person  # 말하는 사람이 있으면 그 이름
	who_name.visible = who_name.text != ""
	text.play(p, p["who"])
	_label_next()


func _label_next() -> void:
	next_btn.text = UiText.t("epilogue_end" if index == list.size() - 1 and page_at >= pages.size() - 1 else "epilogue_next")


func _run_sky(kind: String, done := false) -> void:
	var k: Dictionary = SKIES[kind]
	mat.set_shader_parameter("sun_y", k["from"])
	if done:
		mat.set_shader_parameter("sun_y", k["to"])
		mat.set_shader_parameter("night", k["night"])
		mat.set_shader_parameter("ash", k["ash"])
		_wake(k, 0.1)
		return
	_wake(k, float(k.get("wake", 0.0)))
	_tw = create_tween().set_parallel()
	_tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("sun_y", v), float(k["from"]), float(k["to"]), float(k["sec"])) \
		.set_delay(1.2).set_trans(Tween.TRANS_QUAD if kind == "fall" else Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN)
	_tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("night", v), 0.0, float(k["night"]), float(k["sec"])).set_delay(1.2 + float(k["sec"]) * 0.45)
	if kind == "fall":
		_tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("flash", v), 0.9, 0.0, 1.6).set_delay(2.4)
		_tw.tween_method(func(v: float) -> void: mat.set_shader_parameter("ash", v), 0.0, 1.0, 2.0).set_delay(2.6)


## 일곱째 종의 침묵(sfx.gd): 해가 다 지고 밤이 오면 15년 만의 첫 풀벌레가 운다. 소리를 끈 사람도 알게 작은 글이 뜬다
func _wake(k: Dictionary, sec: float) -> void:
	Sfx.fall_silent()
	if not k.has("wake"):
		return
	var tw := create_tween()
	tw.tween_interval(sec)
	tw.tween_callback(func() -> void:
		Sfx.end_silence(true)
		caption.text = UiText.t("epilogue_insects"))
	tw.tween_property(caption, "modulate:a", 1.0, 1.5)
	tw.tween_interval(3.5)
	tw.tween_property(caption, "modulate:a", 0.0, 1.5)


func _show_person(who: String) -> void:
	var p: Dictionary = Epilogue.person(world, who) if who != "" else {}
	face_box.visible = not p.is_empty()
	who_name.visible = not p.is_empty()
	if p.is_empty():
		return
	var c: Node = p["node"]
	if p["own"]:
		_own.append(c)
	face.texture = S.framed_tex(c, Vector2(72, 84))
	who_name.text = c.label()


func _exit_tree() -> void:
	Sfx.end_silence()
	Sfx.set_ambience("")
	for c in _own:
		if is_instance_valid(c):
			c.free()
