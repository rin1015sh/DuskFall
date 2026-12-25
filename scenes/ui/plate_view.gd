extends Control
## 장면 일러스트(2026-12-25, 기획서 8-5 — 장치만. 원화는 사용자가 만든다). 데이터 data/content/plates.json, 그림 assets/illust/<id>.png(640×480도트).
## 대화 노드가 열릴 때(at "<대화>:<노드>") 그림이 있으면 화면이 0.4초 어두워지고 0.6초에 떠오른다. 누르면 0.4초에 걷히고 대화가 이어진다. 한 판에 한 번.
## 그림 도트 하나 = 화면 두 점(게임 화면과 같은 크기). 16:9에서는 가운데 640×360이 보이고 4:3에서는 다 보인다.
## 그림 파일이 없으면 아무 일도 없다. 캡처·자리 확인: --plate=<id>(파일이 없으면 구도 안내 틀을 그린다).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const DIR := "res://assets/illust/"
const SIZE := Vector2(640, 480)
const SAFE := Rect2(0, 60, 640, 360)

signal closed

var showing := ""
var _tw: Tween


static func file_of(id: String) -> String:
	return DIR + id + ".png"


## 이 노드에 걸린 그림(파일이 있고 아직 안 본 것). 없으면 {}
static func due(world: Dictionary, at: String) -> Dictionary:
	for p: Dictionary in RulesDB.entries_ro("plate"):
		if at in p["at"] and not world.get("heard", {}).has("plate_" + str(p["id"])) and ResourceLoader.exists(file_of(p["id"])):
			return p
	return {}


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_STOP
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	visible = false


## 대화 노드가 바뀔 때 부른다(scene_dialog.gd)
func check(world: Dictionary, at: String) -> bool:
	var p := due(world, at)
	if p.is_empty():
		return false
	world.get_or_add("heard", {})["plate_" + str(p["id"])] = true
	open(p)
	return true


func open(p: Dictionary) -> void:
	for ch in get_children():
		ch.queue_free()
	showing = str(p["id"])
	visible = true
	modulate.a = 1.0
	var dim := ColorRect.new()
	dim.color = Color(0.02, 0.01, 0.03, 1.0)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	dim.modulate.a = 0.0
	add_child(dim)
	var pic: Control
	if ResourceLoader.exists(file_of(showing)):
		var t := TextureRect.new()
		t.texture = load(file_of(showing))
		t.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		pic = t
	else:
		pic = _guide(p)
	pic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var k := maxi(1, floori(get_viewport_rect().size.x / SIZE.x))  # 정수 배로만
	pic.custom_minimum_size = SIZE * k
	pic.size = SIZE * k
	pic.position = ((get_viewport_rect().size - SIZE * k) / 2.0).round()
	pic.modulate.a = 0.0
	add_child(pic)
	if p.has("text"):
		var l := Label.new()
		l.text = UiText.name_of(p["text"])
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", 20)
		l.add_theme_color_override("font_color", S.TEXT)
		l.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.9))
		l.add_theme_constant_override("outline_size", 6)
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		add_child(l)
		l.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_WIDE)
		l.offset_top = -92
		l.offset_left = 160
		l.offset_right = -160
	_tw = create_tween()
	_tw.tween_property(dim, "modulate:a", 1.0, 0.4)
	_tw.tween_property(pic, "modulate:a", 1.0, 0.6)


func close() -> void:
	if showing == "":
		return
	showing = ""
	closed.emit()
	if _tw != null:
		_tw.kill()
	_tw = create_tween()
	_tw.tween_property(self, "modulate:a", 0.0, 0.4)
	_tw.tween_callback(func() -> void: visible = false)


func _gui_input(ev: InputEvent) -> void:
	if ev is InputEventMouseButton and ev.pressed or ev is InputEventScreenTouch and ev.pressed:
		accept_event()
		close()


func _unhandled_key_input(ev: InputEvent) -> void:
	if visible and showing != "" and ev.pressed:
		get_viewport().set_input_as_handled()
		close()


## 원화가 없을 때(캡처 --plate): 가운데 640×360 틀과 구도 글만
func _guide(p: Dictionary) -> Control:
	var c := Control.new()
	c.draw.connect(func() -> void:
		var k := c.size.x / SIZE.x
		c.draw_rect(Rect2(Vector2.ZERO, c.size), Color(0.10, 0.09, 0.11))
		c.draw_rect(Rect2(SAFE.position * k, SAFE.size * k), Color(0.16, 0.14, 0.15))
		c.draw_rect(Rect2(SAFE.position * k, SAFE.size * k), S.BRONZE, false, 2.0)
		c.draw_multiline_string(c.get_theme_default_font(), Vector2(40, 90) * k, "%s\n\n%s" % [p["id"], p["brief_ko"]], HORIZONTAL_ALIGNMENT_LEFT, 560 * k, 11 * int(k), -1, S.TEXT))
	return c
