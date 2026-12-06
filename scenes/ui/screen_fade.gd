extends CanvasLayer
## 화면 전환 페이드(검토 2026-12-06 P1-6): 맵 이동·캐릭터 생성 → 게임 사이를 검은 화면으로 덮고,
## 걷어 낼 때 가운데에 지역 이름(명조체 금빛) + '불러오는 중'을 잠깐 띄운다. 규칙은 모른다.

const S := preload("res://scenes/ui/ui_style.gd")

const COVER := 0.28
const REVEAL := 0.6
const NAME_STAY := 1.1

var _black: ColorRect
var _name: Label
var _sub: Label


func _ready() -> void:
	layer = 95
	_black = ColorRect.new()
	_black.color = Color(0.03, 0.025, 0.03)
	_black.set_anchors_preset(Control.PRESET_FULL_RECT)
	_black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_black.modulate.a = 0.0
	add_child(_black)
	var box := VBoxContainer.new()
	box.set_anchors_preset(Control.PRESET_CENTER)
	box.grow_horizontal = Control.GROW_DIRECTION_BOTH
	box.grow_vertical = Control.GROW_DIRECTION_BOTH
	box.alignment = BoxContainer.ALIGNMENT_CENTER
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_black.add_child(box)
	_name = S.title("", 34)
	_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_name.add_theme_color_override("font_outline_color", Color.BLACK)
	_name.add_theme_constant_override("outline_size", 6)
	box.add_child(_name)
	_sub = Label.new()
	_sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_sub.add_theme_font_size_override("font_size", 13)
	_sub.add_theme_color_override("font_color", S.TEXT_DIM)
	box.add_child(_sub)
	visible = false


## 검게 덮는다(끝날 때까지 기다릴 수 있다). 덮는 동안 입력을 막는다.
func cover(sub := "") -> void:
	visible = true
	_name.text = ""
	_sub.text = sub
	_black.mouse_filter = Control.MOUSE_FILTER_STOP
	var tw := create_tween()
	tw.tween_property(_black, "modulate:a", 1.0, COVER)
	await tw.finished


## 바로 검게(게임 시작 — 첫 화면이 그려지기 전)
func cover_now() -> void:
	visible = true
	_black.modulate.a = 1.0
	_black.mouse_filter = Control.MOUSE_FILTER_STOP


## 지역 이름을 띄우고 걷어 낸다.
func reveal(area_name: String, sub := "") -> void:
	visible = true
	for i in 3:
		await get_tree().process_frame  # 맵을 처음 그리는 무거운 프레임(셰이더 준비)이 지나간 뒤에 시간을 센다
	_name.text = area_name
	_sub.text = sub
	_name.modulate.a = 0.0
	var tw := create_tween()
	tw.tween_property(_name, "modulate:a", 1.0, 0.25)
	tw.tween_interval(NAME_STAY * 0.5)
	tw.tween_callback(func() -> void: _black.mouse_filter = Control.MOUSE_FILTER_IGNORE)
	tw.tween_property(_black, "modulate:a", 0.0, REVEAL)
	tw.tween_callback(func() -> void: visible = false)


func is_busy() -> bool:
	return visible and _black.mouse_filter == Control.MOUSE_FILTER_STOP
