extends CanvasLayer
## 살펴보기(오토로드 TermInspect, 2026-12-08 — BG3 툴팁 속 용어 풀이): T 키 또는 [T 살펴보기] 단추로 켜고 끈다.
## 켜져 있으면 설명 창의 밑줄 친 말(TermText 링크)을 눌러 뜻 풀이 카드를 띄우고, 카드 속 말도 다시 눌러 한 겹 더 연다.
## 카드 밖을 누르면 카드만 닫히고, T·Esc·단추로 모드를 끈다. 표현 계층(규칙 엔진은 모른다).
## 2026-12-18 사용자: 단추는 화면 위 가운데가 아니라 보이는 설명 카드(가장 최근에 그려진 링크 글의 틀) 위에 작게 붙는다.
## 2026-12-28 사용자: 화면 위에 붙박이로 남지 않는다 — "inspect_card" 표를 단 작은 설명 카드가 보일 때만 그 위에 뜨고, 카드가 닫히면 꺼진다.
## 모든 화면·창에서: 마우스를 올린 칸의 툴팁에서 T를 누르면(또는 살펴보기 중 툴팁 있는 칸을 누르면 — 아이패드) 그 설명을 링크 카드로 고정한다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Glossary := preload("res://scenes/ui/glossary.gd")
const TermText := preload("res://scenes/ui/term_text.gd")
const MAX_DEPTH := 4

var active := false
var _texts: Array = []  # 등록된 링크 글(약한 참조)
var _cards: Array[PanelContainer] = []
var _button: Button
var _on_ms := 0


func _ready() -> void:
	preload("res://scenes/ui/word_wrap.gd").hook(get_tree())
	layer = 120
	process_mode = Node.PROCESS_MODE_ALWAYS
	_button = Button.new()
	_button.theme = S.theme()
	_button.toggle_mode = true
	_button.focus_mode = Control.FOCUS_NONE
	_button.custom_minimum_size = Vector2(0, 22)
	_button.add_theme_font_size_override("font_size", 11)
	_button.tooltip_text = UiText.t("inspect_tip")
	for st: String in ["normal", "hover", "pressed"]:
		var sb := S.pill(st != "normal")
		sb.content_margin_top = 1
		sb.content_margin_bottom = 1
		sb.content_margin_left = 8
		sb.content_margin_right = 8
		_button.add_theme_stylebox_override(st, sb)
	_button.toggled.connect(func(on: bool) -> void: set_active(on))
	_button.visible = false
	add_child(_button)
	_refresh_button()


func register(t: Node) -> void:
	_texts.append(weakref(t))


func _process(_d: float) -> void:
	var keep: Array = []
	var anchor: Control = null  # 가장 최근에 등록된 보이는 링크 글
	for w: WeakRef in _texts:
		var n: Node = w.get_ref()
		if n != null:
			keep.append(w)
			if n.is_inside_tree() and (n as CanvasItem).is_visible_in_tree() and not _in_card(n) and _on_card(n):
				anchor = n as Control
	_texts = keep
	_button.visible = anchor != null
	if anchor == null:
		if active and _cards.is_empty() and Time.get_ticks_msec() - _on_ms > 400:
			set_active(false)  # 설명 카드가 모두 닫히면 살펴보기도 끝(화면 위에 단추만 남지 않게 — 2026-12-28)
		return
	var bs := _button.get_combined_minimum_size()
	_button.size = bs
	var vs := get_viewport().get_visible_rect().size
	var r := card_rect(anchor)
	# 설명 카드 오른쪽 위 테두리에 얹는다(위가 화면 밖이면 카드 안쪽 위)
	var at := Vector2(r.end.x - bs.x - 14, r.position.y - bs.y + 3)
	if at.y < 2:
		at.y = r.position.y + 4
	_button.position = Vector2(clampf(at.x, 4, vs.x - bs.x - 4), at.y)


## 작은 설명 카드 안의 글인가(긴 창 본문 — 일지·레벨 업 쪽 글에는 단추를 띄우지 않는다. 거기서는 T 키)
static func _on_card(n: Node) -> bool:
	while n != null:
		if n.has_meta("inspect_card"):
			return true
		n = n.get_parent()
	return false


## 링크 글을 담은 카드(가장 가까운 PanelContainer — 없으면 글 자체)의 화면 사각형
static func card_rect(t: Control) -> Rect2:
	var n: Node = t.get_parent()
	while n != null:
		if n is PanelContainer or n.has_meta("inspect_card"):
			return (n as Control).get_global_rect()
		n = n.get_parent()
	return t.get_global_rect()


func _in_card(n: Node) -> bool:
	for c: PanelContainer in _cards:
		if is_instance_valid(c) and c.is_ancestor_of(n):
			return true
	return false

func set_active(on: bool) -> void:
	if active == on:
		return
	active = on
	_on_ms = Time.get_ticks_msec()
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
			var tip := _hover_tip()
			if tip != "":
				set_active(true)  # 마우스를 올린 툴팁을 고정(BG3 — 모든 화면의 툴팁에서)
				open_text(tip)
			else:
				set_active(not active)
			get_viewport().set_input_as_handled()
		elif key == KEY_ESCAPE and active:
			set_active(false)
			get_viewport().set_input_as_handled()
	elif event is InputEventMouseButton and event.pressed:
		var p: Vector2 = event.position
		for c: PanelContainer in _cards:
			if c.get_global_rect().has_point(p):
				return
		if _button.visible and _button.get_global_rect().has_point(p):
			return
		close_all()  # 카드 밖을 누르면 카드만 닫는다(모드는 그대로 — 다른 말을 바로 누를 수 있게)
		# 살펴보기 중 툴팁 있는 칸(아이콘·상태·아이템)을 누르면 그 설명을 카드로(아이패드 — 올리기가 없다). 링크 글은 링크가 한다.
		if active and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
			var hc := get_viewport().gui_get_hovered_control()
			if hc != null and not hc is RichTextLabel:
				var tip := _tip_of(hc, p)
				if tip != "":
					open_text(tip)
					get_viewport().set_input_as_handled()


## 마우스 아래 칸의 툴팁 글(없으면 위 칸으로 — 아이콘 안의 글자 등)
func _hover_tip() -> String:
	var hc := get_viewport().gui_get_hovered_control()
	return _tip_of(hc, get_viewport().get_mouse_position()) if hc != null else ""


func _tip_of(ctl: Control, at: Vector2) -> String:
	var n: Node = ctl
	var hops := 0
	while n is Control and hops < 4:
		var cc := n as Control
		if cc.has_meta("pick_only"):
			return ""  # 이름뿐인 고르기 단추(외형 카드·색 단추): 살펴보기 중에도 그대로 눌린다
		var t := cc.get_tooltip(cc.get_global_transform_with_canvas().affine_inverse() * at)
		if t.strip_edges() != "":
			return t.strip_edges()
		n = n.get_parent()
		hops += 1
	return ""


## 툴팁 글을 카드로 고정한다: 첫 줄 = 제목, 나머지 = 설명(용어 링크)
func open_text(text: String) -> void:
	var lines := text.split("\n", false)
	if lines.is_empty():
		return
	close_all()
	var title := Glossary.plain(lines[0])
	var body := "\n".join(lines.slice(1)) if lines.size() > 1 else ""
	_open_card(title, "", body if body != "" else title, null)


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
	_open_card(str(e["title"]), str(e["kind"]), str(e["desc"]) if str(e["desc"]) != "" else UiText.t("inspect_no_desc"), from)


func _open_card(title: String, kind: String, desc: String, from: Node) -> void:
	var card := PanelContainer.new()
	card.theme = S.theme()
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	card.add_theme_stylebox_override("panel", S.panel(8, Color(LINK_BORDER), S.BG_DEEP, 2))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 2)
	card.add_child(v)
	var t := S.title(title, 17)
	t.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	t.custom_minimum_size = Vector2(280, 0)
	v.add_child(t)
	if kind != "":
		var k := Label.new()
		k.text = kind
		k.add_theme_font_size_override("font_size", 12)
		k.add_theme_color_override("font_color", S.TEXT_DIM)
		v.add_child(k)
	v.add_child(HSeparator.new())
	v.add_child(TermText.make(desc, 14, S.TEXT, 280))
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
