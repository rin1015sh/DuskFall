extends PanelContainer
## 이름 불러 주기 창(규칙 scripts/rules/name_theft.gd): 흐려진 초상과 지워진 이름, 물음, 부를 말 넷. 고르면 보너스 행동을 쓴다. [그만둔다]·Esc는 아무것도 쓰지 않는다.
## 이미 틀렸거나 호감도로 가려낸 말은 줄을 긋고 못 누르게 한다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const NameTheft := preload("res://scripts/rules/name_theft.gd")
const T := {"leave": {"ko": "그만둔다", "en": "Not now"}, "cost": {"ko": "보너스 행동 1", "en": "1 bonus action"}}

signal chosen(i: int)


static func open(parent: Node, q: Dictionary) -> Control:
	var w: PanelContainer = load("res://scenes/ui/name_window.gd").new()
	parent.add_child(w)
	w._build(q)
	return w


func _build(q: Dictionary) -> void:
	add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
	mouse_filter = Control.MOUSE_FILTER_STOP
	for side: String in ["anchor_left", "anchor_right", "anchor_top", "anchor_bottom"]:
		set(side, 0.5)
	grow_horizontal = Control.GROW_DIRECTION_BOTH
	grow_vertical = Control.GROW_DIRECTION_BOTH
	custom_minimum_size = Vector2(620, 0)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	add_child(box)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 16)
	box.add_child(top)
	var face := TextureRect.new()
	face.texture = S.face_tex(q["who"])
	S.crisp(face)
	face.custom_minimum_size = Vector2(84, 92)
	face.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	face.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	face.modulate = Color(0.55, 0.58, 0.66, 0.6)
	top.add_child(face)
	var col := VBoxContainer.new()
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	col.alignment = BoxContainer.ALIGNMENT_CENTER
	top.add_child(col)
	col.add_child(S.title(NameTheft.BLANK, 26))
	col.add_child(_text(UiText.name_of(q["text"]), 17, S.TEXT))
	for o: Dictionary in q["options"]:
		var b := Button.new()
		b.text = UiText.name_of(o["text"])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		b.custom_minimum_size = Vector2(0, 46)
		b.disabled = o["out"]
		if o["out"]:
			b.modulate.a = 0.45
			var line := ColorRect.new()
			line.color = S.TEXT
			line.anchor_top = 0.5
			line.anchor_bottom = 0.5
			line.anchor_right = 1.0
			line.offset_left = 12
			line.offset_right = -12
			line.offset_bottom = 1
			line.mouse_filter = Control.MOUSE_FILTER_IGNORE
			b.add_child(line)
		b.pressed.connect(_pick.bind(int(o["i"])))
		box.add_child(b)
	var foot := HBoxContainer.new()
	box.add_child(foot)
	var cost := _text(UiText.name_of(T["cost"]), 14, S.TEXT_DIM)
	cost.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	foot.add_child(cost)
	var no := Button.new()
	no.text = UiText.name_of(T["leave"])
	no.custom_minimum_size = Vector2(110, 40)
	no.pressed.connect(close)
	foot.add_child(no)


func _text(t: String, px: int, c: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", px)
	l.add_theme_color_override("font_color", c)
	return l


func _pick(i: int) -> void:
	visible = false
	chosen.emit(i)
	queue_free()


func close() -> void:
	_pick(-1)
