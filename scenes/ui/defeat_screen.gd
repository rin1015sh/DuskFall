extends Control
## 패배 화면(검토 2026-12-06 P1-5): 파티가 전멸하면 화면을 어둡게 덮고 '패배' + [마지막 저장 불러오기]·[처음부터].
## 저장이 없거나(빠른 저장 'quick') 다른 맵에서 한 저장이면 불러오기는 끈다. 규칙은 모른다 — battle_scene이 신호를 받아 처리한다.

signal load_pressed
signal restart_pressed

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")

var load_btn: Button
var restart_btn: Button


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	var dim := ColorRect.new()
	dim.color = Color(0.04, 0.02, 0.03, 0.78)
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(dim)
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_CENTER)
	box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	box.grow_vertical = Control.GROW_DIRECTION_BOTH
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.add_theme_constant_override("separation", 14)
	add_child(box)
	var t := S.title(UiText.t("defeat_title"), 48)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	t.add_theme_color_override("font_color", Color(0.86, 0.36, 0.30))
	t.add_theme_color_override("font_outline_color", Color.BLACK)
	t.add_theme_constant_override("outline_size", 8)
	box.add_child(t)
	var sub := Label.new()
	sub.text = UiText.t("defeat_sub")
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.add_theme_color_override("font_color", S.TEXT_DIM)
	box.add_child(sub)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 16)
	box.add_child(row)
	load_btn = Button.new()
	load_btn.text = UiText.t("defeat_load")
	load_btn.custom_minimum_size = Vector2(200, 44)
	load_btn.pressed.connect(func() -> void: load_pressed.emit())
	row.add_child(load_btn)
	restart_btn = Button.new()
	restart_btn.text = UiText.t("defeat_restart")
	restart_btn.custom_minimum_size = Vector2(160, 44)
	restart_btn.pressed.connect(func() -> void: restart_pressed.emit())
	row.add_child(restart_btn)
	visible = false


func open(can_load: bool) -> void:
	load_btn.disabled = not can_load
	load_btn.tooltip_text = "" if can_load else UiText.t("defeat_no_save")
	modulate.a = 0.0
	visible = true
	var tw := create_tween()
	tw.tween_interval(1.0)  # 쓰러짐 동작·패배 소리 뒤에
	tw.tween_property(self, "modulate:a", 1.0, 0.6)
