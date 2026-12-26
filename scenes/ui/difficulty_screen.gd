extends Control
## 난이도 고르기(2026-12-26): 새 게임을 누르면 화면을 다 덮고 세 폭으로 나눠 보여 준다. 폭을 누르면 고르고, 아래 '시작'으로 넘어간다.
## 그림: assets/title/diff_<난이도>.png(세로 그림 — 넣기만 하면 뜬다). 아직 없으면 메뉴 그림을 잘라 색만 달리한다.
## 난이도 수치는 data/rules/difficulty.json, 글은 ui_text.gd diff_*.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Panels := preload("res://scenes/ui/menu_panels.gd")
const DIFFS := ["story", "normal", "hard"]
## 그림이 없을 때: 메뉴 그림에서 자를 자리(도트)와 물들일 색
const STAND_IN := {"story": [Rect2(210, 60, 214, 300), Color(1.0, 0.94, 0.82)],
	"normal": [Rect2(0, 560, 214, 300), Color(0.95, 0.86, 0.86)], "hard": [Rect2(400, 560, 214, 300), Color(1.0, 0.62, 0.52)]}
const TOP := 78.0
const FOOT := 76.0

var menu: Control
var cols: Dictionary = {}  # 난이도 → {"button", "art", "rim", "name"}
var go: Button


func setup(m: Control) -> Control:
	menu = m
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var bg := ColorRect.new()
	bg.color = S.SCREEN_BG
	bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(bg)
	var head := S.title(UiText.t("diff_pick"), 26)
	head.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	head.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	head.anchor_right = 1.0
	head.offset_bottom = TOP
	add_child(head)
	var row := HBoxContainer.new()
	row.anchor_right = 1.0
	row.anchor_bottom = 1.0
	row.offset_top = TOP
	row.offset_bottom = -FOOT
	row.add_theme_constant_override("separation", 2)
	add_child(row)
	for d: String in DIFFS:
		row.add_child(_column(d))
	var back := _foot_button("menu_back", 15)
	back.set_meta("sfx", "ui_back")
	back.anchor_top = 1.0
	back.anchor_bottom = 1.0
	back.offset_left = 28
	back.offset_right = 168
	back.offset_top = -FOOT + 16
	back.offset_bottom = -16
	back.pressed.connect(func() -> void: menu._close_panel())
	add_child(back)
	go = _foot_button("menu_begin", 19)
	go.set_meta("sfx", "ui_confirm")
	go.add_theme_stylebox_override("normal", S.pill(true))
	go.anchor_left = 1.0
	go.anchor_right = 1.0
	go.anchor_top = 1.0
	go.anchor_bottom = 1.0
	go.offset_left = -248
	go.offset_right = -28
	go.offset_top = -FOOT + 16
	go.offset_bottom = -16
	go.pressed.connect(func() -> void: menu.start_new())
	add_child(go)
	pick(str(menu.difficulty) if menu.difficulty in DIFFS else "normal")
	return self


func pick(d: String) -> void:
	menu.difficulty = d
	for id: String in cols:
		var on := id == d
		cols[id]["art"].modulate = Color.WHITE if on else Color(0.42, 0.40, 0.44)
		cols[id]["rim"].visible = on
		cols[id]["text"].modulate = Color.WHITE if on else Color(1, 1, 1, 0.62)


func _column(d: String) -> Control:
	var b := Button.new()
	b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.size_flags_vertical = Control.SIZE_EXPAND_FILL
	b.clip_contents = true
	for st: String in ["normal", "hover", "pressed", "focus"]:
		b.add_theme_stylebox_override(st, StyleBoxEmpty.new())
	b.tooltip_text = ""
	b.pressed.connect(func() -> void: pick(d))
	var art := TextureRect.new()
	art.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	art.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var own := "res://assets/title/diff_%s.png" % d
	if ResourceLoader.exists(own):
		art.texture = load(own)
	else:
		var cut := AtlasTexture.new()
		cut.atlas = load("res://assets/title/key_art.png")
		cut.region = STAND_IN[d][0]
		art.texture = cut
		art.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
		art.self_modulate = STAND_IN[d][1]
	b.add_child(art)
	var fade := TextureRect.new()  # 글이 읽히게 아래로 갈수록 어둡게
	var g := Gradient.new()
	g.set_color(0, Color(S.SCREEN_BG, 0.0))
	g.set_color(1, Color(S.SCREEN_BG, 0.97))
	g.add_point(0.55, Color(S.SCREEN_BG, 0.86))
	var gt := GradientTexture2D.new()
	gt.gradient = g
	gt.width = 4
	gt.height = 128
	gt.fill_to = Vector2(0, 1)
	fade.texture = gt
	fade.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	fade.stretch_mode = TextureRect.STRETCH_SCALE
	fade.mouse_filter = Control.MOUSE_FILTER_IGNORE
	fade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	fade.anchor_top = 0.38
	b.add_child(fade)
	var box := VBoxContainer.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.anchor_right = 1.0
	box.anchor_top = 0.56
	box.anchor_bottom = 1.0
	box.offset_left = 34
	box.offset_right = -34
	box.add_theme_constant_override("separation", 8)
	b.add_child(box)
	var nm := S.title(UiText.t("diff_" + d), 32)
	nm.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(nm)
	var line := Panels._label(UiText.t("diff_%s_line" % d), 16, S.GOLD_SOFT)
	line.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	box.add_child(line)
	box.add_child(HSeparator.new())
	for t: String in UiText.t("diff_%s_desc" % d).split("\n"):
		var l := Panels._label(t, 15)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		box.add_child(l)
	for c: Node in box.get_children():
		(c as Control).mouse_filter = Control.MOUSE_FILTER_IGNORE
	var rim := Panel.new()  # 고른 폭: 가는 금 테
	var sb := StyleBoxFlat.new()
	sb.draw_center = false
	sb.border_color = S.GOLD
	sb.set_border_width_all(2)
	rim.add_theme_stylebox_override("panel", sb)
	rim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	b.add_child(rim)
	cols[d] = {"button": b, "art": art, "rim": rim, "text": box}
	return b


func _foot_button(key: String, size: int) -> Button:
	var b := Button.new()
	b.text = UiText.t(key)
	b.add_theme_font_override("font", S.title_font())
	b.add_theme_font_size_override("font_size", size)
	Panels.style_button(b)
	return b
