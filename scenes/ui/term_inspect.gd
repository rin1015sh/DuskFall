extends CanvasLayer
## 살펴보기(오토로드 TermInspect, 2026-12-08 — BG3 툴팁 속 용어 풀이): T 키 또는 화면 위 [살펴보기] 단추로 켜고 끈다.
## 켜져 있으면 설명 창의 밑줄 친 말(TermText 링크)을 눌러 뜻 풀이 카드를 띄우고, 카드 속 말도 다시 눌러 한 겹 더 연다.
## 카드 밖을 누르면 카드만 닫히고, T·Esc·단추로 모드를 끈다. 표현 계층(규칙 엔진은 모른다).

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Glossary := preload("res://scenes/ui/glossary.gd")
const TermText := preload("res://scenes/ui/term_text.gd")
const MAX_DEPTH := 4

var active := false
var _texts: Array = []  # 등록된 링크 글(약한 참조)
var _cards: Array[PanelContainer] = []
var _button: Button


func _ready() -> void:
	layer = 120
	process_mode = Node.PROCESS_MODE_ALWAYS
	_button = Button.new()
	_button.theme = S.theme()
	_button.toggle_mode = true
	_button.focus_mode = Control.FOCUS_NONE
	_button.custom_minimum_size = Vector2(0, 34)
	_button.toggled.connect(func(on: bool) -> void: set_active(on))
	_button.visible = false
	add_child(_button)
	_refresh_button()


func register(t: Node) -> void:
	_texts.append(weakref(t))


func _process(_d: float) -> void:
	var any := active
	if not any:
		var keep: Array = []
		for w: WeakRef in _texts:
			var n: Node = w.get_ref()
			if n != null:
				keep.append(w)
				if not any and n.is_inside_tree() and (n as CanvasItem).is_visible_in_tree():
					any = true
		_texts = keep
	_button.visible = any
	if any:
		var w := _button.get_combined_minimum_size().x
		_button.size.x = w
		_button.position = Vector2((get_viewport().get_visible_rect().size.x - w) / 2.0, 6)  # 화면 위 가운데

func set_active(on: bool) -> void:
	if active == on:
		return
	active = on
	if not on:
		close_all()
	_button.set_pressed_no_signal(on)
	_refresh_button()


func _refresh_button() -> void:
	_button.text = (UiText.t("inspect_on") if active else UiText.t("inspect_off"))
	_button.size = Vector2.ZERO


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		var key: Key = event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode
		var focus := get_viewport().gui_get_focus_owner()
		if focus is LineEdit or focus is TextEdit:
			return  # 글 입력 중의 T는 글자
		if key == KEY_T:
			set_active(not active)
			get_viewport().set_input_as_handled()
		elif key == KEY_ESCAPE and active:
			set_active(false)
			get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.pressed and not _cards.is_empty():
		var p: Vector2 = event.position
		for c: PanelContainer in _cards:
			if c.get_global_rect().has_point(p):
				return
		close_all()  # 카드 밖을 누르면 카드만 닫는다(모드는 그대로 — 다른 말을 바로 누를 수 있게)


func close_all() -> void:
	for c: PanelContainer in _cards:
		c.queue_free()
	_cards.clear()


## 링크 키의 풀이 카드를 연다. from이 풀이 카드 안의 글이면 그 카드 위에 한 겹 더.
func open(key: String, from: Node = null) -> void:
	var e := Glossary.entry(key)
	if e.is_empty():
		return
	var depth := -1
	for i in _cards.size():
		if from != null and _cards[i].is_ancestor_of(from):
			depth = i
	while _cards.size() > depth + 1:
		_cards.pop_back().queue_free()
	if _cards.size() >= MAX_DEPTH:
		_cards.pop_front().queue_free()
	var card := PanelContainer.new()
	card.theme = S.theme()
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	card.add_theme_stylebox_override("panel", S.panel(8, Color(LINK_BORDER), S.BG_DEEP, 2))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 2)
	card.add_child(v)
	var t := S.title(str(e["title"]), 17)
	v.add_child(t)
	var k := Label.new()
	k.text = str(e["kind"])
	k.add_theme_font_size_override("font_size", 12)
	k.add_theme_color_override("font_color", S.TEXT_DIM)
	v.add_child(k)
	v.add_child(HSeparator.new())
	v.add_child(TermText.make(str(e["desc"]) if str(e["desc"]) != "" else UiText.t("inspect_no_desc"), 14, S.TEXT, 280))
	add_child(card)
	_cards.append(card)
	card.reset_size()
	_place(card, from)
	var fr: WeakRef = weakref(from) if from != null else null
	(func() -> void:  # 줄바꿈 높이가 정해진 뒤 한 번 더(그 사이 닫혔으면 그만)
		if is_instance_valid(card):
			_place(card, fr.get_ref() if fr != null else null)).call_deferred()


const LINK_BORDER := "#c9a25a"


func _place(card: PanelContainer, from: Variant) -> void:
	card.size = Vector2.ZERO
	card.reset_size()
	var vs := card.get_viewport_rect().size
	var at := card.get_viewport().get_mouse_position() + Vector2(14, 10)
	if from is Control and _cards.size() > 1:
		var r := (from as Control).get_global_rect()
		at = Vector2(r.end.x + 8, at.y - 10)  # 카드 속 말 → 그 카드 오른쪽에
	if at.x + card.size.x > vs.x - 8:
		at.x = maxf(8, at.x - card.size.x - 28)
	at.y = clampf(at.y, 8, maxf(8, vs.y - card.size.y - 8))
	card.position = at
