extends Control
## 편지 창(2026-12-26): 편지·공문·쪽지를 양피지에 한 번에 펼친다. 대화창(dialog_pages.gd)과 나레이터 상자(narration_box.gd)가 함께 쓴다.
## 글은 데이터의 [letter] 표식(talk_text.gd) — " / "가 문단, 문단 끝의 " — 이름"은 오른쪽 서명. 그림은 tools/art/letter_paper.py.
## 닫기: 화면 오른쪽 위 × · 양피지 바깥 누르기 · Space·Enter·Esc. 길면 종이 안에서 굴린다.

signal closed

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Settings := preload("res://scenes/ui/game_settings.gd")
const PAPER := "res://assets/ui/letter/paper.webp"
const INK := Color("2e2115")
const INK_DIM := Color("6a4d2e")
const WIDTH := 590.0
const PAD := Vector4(84, 84, 84, 74)  # 왼·위·오른·아래

var paper: NinePatchRect
var roll: ScrollContainer
var body: VBoxContainer
var close_btn: Button
var hint: Label


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	visible = false
	var dim := ColorRect.new()
	dim.color = Color(0, 0, 0, 0.66)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(dim)
	paper = NinePatchRect.new()
	paper.texture = load(PAPER)
	paper.patch_margin_top = 76
	paper.patch_margin_bottom = 64
	paper.mouse_filter = Control.MOUSE_FILTER_STOP
	add_child(paper)
	roll = ScrollContainer.new()
	roll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	paper.add_child(roll)
	body = VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 14)
	roll.add_child(body)
	close_btn = Button.new()
	close_btn.text = "×"
	close_btn.focus_mode = Control.FOCUS_NONE
	close_btn.custom_minimum_size = Vector2(44, 44)
	close_btn.pressed.connect(close)
	close_btn.add_theme_font_size_override("font_size", 22)
	add_child(close_btn)  # 편지지 위가 아니라 화면 오른쪽 위
	hint = Label.new()
	hint.text = UiText.t("letter_close")
	hint.add_theme_font_size_override("font_size", 13)
	hint.add_theme_color_override("font_color", S.GOLD_SOFT)
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	add_child(hint)


## papers = talk_text.gd pages의 편지 쪽들. title = 누구의 편지인지("" = 적지 않는다)
func open(papers: Array, title := "") -> void:
	for ch in body.get_children():
		body.remove_child(ch)
		ch.queue_free()
	if title != "":
		_line(title, HORIZONTAL_ALIGNMENT_LEFT, INK_DIM, 14)
	for p: Dictionary in papers:
		if p["ink"] != "":
			_line(p["ink"], HORIZONTAL_ALIGNMENT_LEFT, INK, 16)
		if p["sign"] != "":
			_line(p["sign"], HORIZONTAL_ALIGNMENT_RIGHT, INK, 16)
	visible = true
	roll.scroll_vertical = 0
	paper.modulate.a = 0.0
	_fit()
	await get_tree().process_frame  # 글 높이가 정해진 뒤
	_fit()
	create_tween().tween_property(paper, "modulate:a", 1.0, 0.18)


func _line(bb: String, align: HorizontalAlignment, col: Color, px: int) -> void:
	var l := RichTextLabel.new()
	l.bbcode_enabled = true
	l.fit_content = true
	l.scroll_active = false
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.horizontal_alignment = align
	l.custom_minimum_size.x = WIDTH - PAD.x - PAD.z - 12
	var bold := FontVariation.new()
	bold.base_font = S.title_font()
	bold.variation_embolden = 0.8
	l.add_theme_font_override("normal_font", S.title_font())
	l.add_theme_font_override("bold_font", bold)
	l.add_theme_font_size_override("normal_font_size", Settings.reading_px(px))
	l.add_theme_font_size_override("bold_font_size", Settings.reading_px(px))
	l.add_theme_color_override("default_color", col)
	l.add_theme_constant_override("line_separation", 7)
	l.text = bb
	body.add_child(l)


func _fit() -> void:
	var room := get_viewport_rect().size
	var h := clampf(body.get_combined_minimum_size().y + PAD.y + PAD.w, 320.0, room.y - 52.0)
	paper.size = Vector2(WIDTH, h)
	paper.position = ((room - paper.size) / 2.0 - Vector2(0, 12)).round()
	roll.position = Vector2(PAD.x, PAD.y)
	roll.size = Vector2(WIDTH - PAD.x - PAD.z, h - PAD.y - PAD.w)
	close_btn.position = Vector2(room.x - 44 - 24, 24)
	hint.size.x = room.x
	hint.position = Vector2(0, paper.position.y + h + 2)


func close() -> void:
	if visible:
		visible = false
		closed.emit()


func _gui_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		accept_event()
		close()


func _input(e: InputEvent) -> void:
	if visible and e is InputEventKey and e.pressed and not e.echo:
		var key: Key = e.physical_keycode if e.physical_keycode != KEY_NONE else e.keycode
		if key in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_ESCAPE]:
			close()
		get_viewport().set_input_as_handled()
