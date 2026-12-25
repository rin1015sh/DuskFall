extends Control
## 나레이터 상자(2026-12-25): 살펴본 결과·지름길·찾아낸 것처럼 **읽어야 하는 글**을 화면 아래 가운데에 띄운다.
##   전에는 판정 기록에만 남아 플레이어가 볼 수 없었다. 글 길이만큼 머물다 사라지고, 누르면 바로 다음으로 간다.
##   게임을 멈추지 않는다. 겹치면 차례로 보여 준다. 규칙은 모른다 — EventBus.on_narrate·scene_explore가 부른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const TalkText := preload("res://scenes/ui/talk_text.gd")

const WIDTH := 620.0
const STAY_BASE := 3.0
const STAY_PER_CHAR := 0.085  # 한국어 한 글자를 읽는 시간(넉넉히)
const FADE := 0.25

var box: PanelContainer
var head: Label
var body: RichTextLabel
var queue: Array = []  # [{"title", "text", "ok"}]
var left := 0.0
var hold: Control  # 이 창이 떠 있는 동안 기다린다(대화창)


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
	body = RichTextLabel.new()
	body.bbcode_enabled = true
	body.fit_content = true
	body.custom_minimum_size = Vector2(WIDTH - 32, 0)
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(body)
	box.visible = false


## EventBus.on_narrate
func hear(text: Dictionary, title: Dictionary) -> void:
	tell(UiText.name_of(text), UiText.name_of(title) if not title.is_empty() else "")


func tell(text: String, title := "") -> void:
	if text.strip_edges() == "":
		return
	var row := {"title": title, "text": text}
	if row in queue:
		return
	queue.append(row)
	if queue.size() == 1:
		_show()


## 지금 보이는 글("" = 없음) — 시험·캡처용
func current() -> String:
	return "" if queue.is_empty() else str(queue[0]["text"])


func stay_of(text: String) -> float:
	return STAY_BASE + STAY_PER_CHAR * text.length()


func next() -> void:
	queue.pop_front()
	if queue.is_empty():
		box.visible = false
	else:
		_show()


func _show() -> void:
	var row: Dictionary = queue[0]
	head.text = row["title"]
	head.visible = row["title"] != ""
	body.clear()
	body.append_text(TalkText.bb(row["text"]))
	left = stay_of(row["text"])
	box.visible = true
	box.modulate.a = 0.0
	box.reset_size()


func _process(delta: float) -> void:
	if queue.is_empty():
		return
	box.visible = hold == null or not hold.visible  # 대화창이 떠 있으면 접어 두었다가 닫힌 뒤에 보인다
	if not box.visible:
		return
	left -= delta
	box.modulate.a = clampf(left / FADE, 0.0, 1.0) if left < FADE else minf(1.0, box.modulate.a + delta / FADE)
	if left <= 0.0:
		next()


func _on_input(e: InputEvent) -> void:
	if (e is InputEventMouseButton and e.pressed) or (e is InputEventScreenTouch and e.pressed):
		box.accept_event()
		next()
