extends PanelContainer
## 반응 묻기 팝업(2026-12-05, B15 — BG3식): 상황 글 + [쓴다] [안 쓴다] [항상] [안 함].
## ask(text)를 await하면 "yes"·"no"·"always"·"never" 중 하나를 돌려준다. 키: Enter·Y = 쓴다, Esc·N = 안 쓴다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")

signal answered(choice: String)

var _label: Label


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(14, S.GOLD))
	set_anchors_preset(Control.PRESET_CENTER)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 10)
	add_child(box)
	box.add_child(S.title(_t("반응", "Reaction"), 20))
	_label = Label.new()
	_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_label.custom_minimum_size = Vector2(360, 0)
	box.add_child(_label)
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 8)
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_child(row)
	for b: Array in [["yes", _t("쓴다", "Use")], ["no", _t("안 쓴다", "Skip")], ["always", _t("항상", "Always")], ["never", _t("안 함", "Never")]]:
		var btn := Button.new()
		btn.text = b[1]
		btn.custom_minimum_size = Vector2(84, 40)
		var choice: String = b[0]
		btn.pressed.connect(func() -> void: _answer(choice))
		row.add_child(btn)
	visible = false


func ask(text: String) -> String:
	_label.text = text
	visible = true
	reset_size()
	position = (get_viewport_rect().size - size) / 2.0
	var choice: String = await answered
	return choice


func _answer(choice: String) -> void:
	if not visible:
		return
	visible = false
	answered.emit(choice)


func _unhandled_key_input(event: InputEvent) -> void:
	if not visible or not (event is InputEventKey) or not event.pressed:
		return
	match (event as InputEventKey).physical_keycode:
		KEY_ENTER, KEY_KP_ENTER, KEY_Y:
			_answer("yes")
		KEY_ESCAPE, KEY_N:
			_answer("no")
		_:
			return
	get_viewport().set_input_as_handled()


func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en
