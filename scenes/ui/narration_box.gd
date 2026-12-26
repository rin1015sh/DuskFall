extends Control
## 나레이터 상자(2026-12-25): 살펴본 결과·지름길·찾아낸 것처럼 **읽어야 하는 글**을 화면 아래 가운데에 띄운다.
##   한 문장씩 타자 치듯 나오고, 상자를 누르거나 Space·Enter로 넘긴다(나오는 중이면 마저 보인다). 저절로 사라지지 않는다.
##   게임을 멈추지 않는다 — 상자 밖을 누르면 그대로 걷는다. 겹치면 차례로 보여 준다. 규칙은 모른다 — EventBus.on_narrate·scene_explore가 부른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const TalkText := preload("res://scenes/ui/talk_text.gd")
const TypeLabel := preload("res://scenes/ui/type_label.gd")

const WIDTH := 620.0

var box: PanelContainer
var head: Label
var body: RichTextLabel
var more: Label
var queue: Array = []  # [{"title", "text", "pages"}]
var at := 0
var hold: Control  # 이 창이 떠 있는 동안 기다린다(대화창)
var letter: Control  # 양피지 창(letter_view.gd — 대화창과 함께 쓴다)
var _wait := false
var _since := 0.0


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	box = PanelContainer.new()
	var sb := S.panel(14, S.BRONZE, S.BG_DEEP, 2)
	sb.set_content_margin_all(16)
	box.add_theme_stylebox_override("panel", sb)
	box.anchor_left = 0.5
	box.anchor_right = 0.5
	box.anchor_top = 1.0
	box.anchor_bottom = 1.0
	box.offset_left = -WIDTH / 2.0
	box.offset_right = WIDTH / 2.0
	box.offset_bottom = -226  # 단축 막대·실패 글 위
	box.grow_vertical = Control.GROW_DIRECTION_BEGIN
	box.gui_input.connect(_on_input)
	add_child(box)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.add_child(v)
	head = S.title("", 15)
	head.add_theme_color_override("font_color", S.GOLD_SOFT)
	v.add_child(head)
	body = TypeLabel.new()
	body.custom_minimum_size = Vector2(WIDTH - 32, 52)
	v.add_child(body)
	more = Label.new()
	more.text = UiText.t("talk_next")
	more.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	more.add_theme_color_override("font_color", S.GOLD_SOFT)
	more.add_theme_font_size_override("font_size", 12)
	v.add_child(more)
	box.visible = false


## EventBus.on_narrate
func hear(text: Dictionary, title: Dictionary) -> void:
	tell(UiText.name_of(text), UiText.name_of(title) if not title.is_empty() else "")


func tell(text: String, title := "") -> void:
	if text.strip_edges() == "" or queue.any(func(r: Dictionary) -> bool: return r["text"] == text and r["title"] == title):
		return
	queue.append({"title": title, "text": text, "pages": TalkText.pages(text, true)})
	if queue.size() == 1:
		_show(0)


## 지금 보이는 글("" = 없음) — 시험·캡처용
func current() -> String:
	return "" if queue.is_empty() else str(queue[0]["text"])


## 넘기기: 나오는 중이면 마저, 아니면 다음 문장, 다 읽었으면 다음 글(없으면 닫힘)
func next() -> void:
	if queue.is_empty() or letter != null and letter.visible:  # 편지를 펼친 동안은 넘기지 않는다
		return
	if body.typing:
		body.finish()
	elif at < queue[0]["pages"].size() - 1:
		_show(at + 1)
	else:
		queue.pop_front()
		if queue.is_empty():
			box.visible = false
		else:
			_show(0)


func _show(i: int) -> void:
	at = i
	var row: Dictionary = queue[0]
	var p: Dictionary = row["pages"][i]
	if p.get("letter", false) and letter != null:  # 쪽지·장부는 이어진 문단을 한 장에 펼치고, 닫으면 다음 글로
		if hold != null and hold.visible:
			_wait = true  # 대화가 끝난 뒤에 펼친다
			return
		var last := i
		while last + 1 < row["pages"].size() and row["pages"][last + 1].get("letter", false):
			last += 1
		letter.closed.connect(func() -> void: at = last; next(), CONNECT_ONE_SHOT)
		letter.open(row["pages"].slice(i, last + 1), p["who"])
		return
	head.text = p["who"] if p["who"] != "" else row["title"]
	head.visible = head.text != ""
	box.visible = not _held()
	body.play(p, p["who"])
	more.modulate.a = 0.0
	box.reset_size()


func _held() -> bool:
	return hold != null and hold.visible or letter != null and letter.visible


func _process(delta: float) -> void:
	if queue.is_empty():
		return
	box.visible = not _held() and not _wait  # 대화창이 떠 있으면 접어 두었다가 닫힌 뒤에 보인다
	body.set_process(box.visible)
	if _wait and not _held():
		_wait = false
		_show(at)
		return
	_since += delta
	more.modulate.a = 0.0 if body.typing else 0.55 + 0.45 * sin(_since * 5.0)


func _input(e: InputEvent) -> void:
	if queue.is_empty() or not is_visible_in_tree() or not box.visible:
		return
	if e is InputEventKey and e.pressed and not e.echo and (e.physical_keycode if e.physical_keycode != KEY_NONE else e.keycode) in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER]:
		get_viewport().set_input_as_handled()
		next()


func _on_input(e: InputEvent) -> void:
	if e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT:
		box.accept_event()
		next()
