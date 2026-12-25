extends Control
## 퀘스트 일지 창(2026-12-05, B17 — J 키·왼쪽 위 버튼). 일지 내용은 규칙 쪽 Quests.journal이 세계 상태에서 만든다.
## 진행 중 퀘스트가 위, 끝난 것은 흐리게. 단계는 일어난 순서(데이터 순서)대로.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Quests := preload("res://scripts/rules/quests.gd")

var body: VBoxContainer


func _ready() -> void:
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -330
	offset_right = 330
	offset_top = -260
	offset_bottom = 220
	var frame := S.OrnateFrame.new()
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	frame.radius = 18
	frame.fill = S.BG_DEEP
	add_child(frame)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 22)
	add_child(margin)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	margin.add_child(scroll)
	body = VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 6)
	scroll.add_child(body)
	var close := Button.new()
	close.text = "×"
	close.anchor_left = 1.0
	close.anchor_right = 1.0
	close.offset_left = -46
	close.offset_top = 12
	close.custom_minimum_size = Vector2(30, 30)
	close.pressed.connect(func() -> void: visible = false)
	add_child(close)
	visible = false


func show_for(world: Dictionary) -> void:
	for ch in body.get_children():
		ch.queue_free()
	body.add_child(S.title(UiText.t("journal"), 22))
	var list := Quests.journal(world)
	if list.is_empty():
		var l := Label.new()
		l.text = UiText.t("journal_empty")
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		body.add_child(l)
	for q: Dictionary in list:
		var head := S.title(("✓ " if q["done"] else "") + UiText.name_of(q["name"]), 17)
		if q["done"]:
			head.modulate = Color(1, 1, 1, 0.55)
		body.add_child(head)
		body.add_child(load("res://scenes/ui/term_text.gd").make(UiText.name_of(q["desc"]), 13, S.TEXT_DIM))  # 용어 링크(살펴보기 T)
		for st: Dictionary in q["steps"]:
			var l2 := Label.new()
			l2.text = "· " + UiText.name_of(st["text"])
			l2.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l2.add_theme_font_size_override("font_size", 14)
			body.add_child(l2)
		var sp := Control.new()
		sp.custom_minimum_size = Vector2(0, 8)
		body.add_child(sp)
	_news(world)
	_names(world)
	visible = true


## 종이 울릴 때마다 들려온 소식(bells.gd) — 새것이 위
func _news(world: Dictionary) -> void:
	var list: Array = world.get("news", [])
	if list.is_empty():
		return
	body.add_child(S.title(UiText.t("news_title"), 17))
	for i in range(list.size() - 1, -1, -1):
		if i < list.size() - 1 and int(list[i]["bell"]) != int(list[i + 1]["bell"]):
			body.add_child(HSeparator.new())
		var l := Label.new()
		l.text = UiText.name_of(list[i]["text"])
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", 14)
		l.add_theme_color_override("font_color", S.TEXT if int(list[i]["bell"]) == int(list[-1]["bell"]) else S.TEXT_DIM)
		body.add_child(l)


## 이름의 책(names_book.gd) — 읽어 준 이름은 흐리게
func _names(world: Dictionary) -> void:
	var all: Array = load("res://scripts/rules/names_book.gd").written(world)
	if all.is_empty():
		return
	body.add_child(HSeparator.new())
	body.add_child(S.title(UiText.t("names_title"), 17))
	for n: Dictionary in all:
		var l := Label.new()
		l.text = "%s%s — %s" % ["— " if n["read"] else "", UiText.name_of(n["name"]), UiText.name_of(n["text"])]
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.add_theme_font_size_override("font_size", 14)
		l.add_theme_color_override("font_color", S.TEXT_DIM if n["read"] else S.TEXT)
		body.add_child(l)
	if all.any(func(n: Dictionary) -> bool: return not n["read"]):
		var h := Label.new()
		h.text = UiText.t("names_hint")
		h.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		h.add_theme_font_size_override("font_size", 13)
		h.add_theme_color_override("font_color", S.TEXT_DIM)
		body.add_child(h)
