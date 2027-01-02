extends Control
## 전투 시작 우선권 보이기(2026-12-06 사용자 '우선권도 전투 시작 때 아이콘이랑 함께').
## 배너(전투 시작!·기습!·기습당했다!)가 지나간 그 자리에(2027-01-02 — 한 번에 하나, 인물을 덮지 않게 턴 줄 아래) 턴 순서대로 초상 + 이니셔티브 숫자(d4 + 민첩)를 한 장씩 튀어나오게 늘어놓고
## 2.6초 뒤 사라진다. 파티는 청록·적은 붉은 아래 띠, 기습당한 생물은 '기습' 딱지(첫 턴 이동·행동·반응 없음).
## 규칙은 모른다 — battle_scene이 TurnManager.order를 넘긴다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")

const STAY := 2.6
const MAX_CARDS := 12
const TOP := 150.0  # 턴 줄·보스 막대 아래 — 배너·큰 알림과 같은 자리를 차례로 쓴다
const BANNER_T := 0.9  # 배너가 먼저 머무는 시간

var row: HBoxContainer
var _t := 0.0
var busy := Callable()  # 가운데 창(반응 묻기)이 떠 있는가 — 떠 있으면 비켜 준다


func _ready() -> void:
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	row = HBoxContainer.new()
	row.anchor_left = 0.5
	row.anchor_right = 0.5
	row.offset_left = -400
	row.offset_right = 400
	row.offset_top = TOP
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 8)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(row)
	visible = false


## order: 턴 순서대로 생물들(죽은 것은 뺀다).
func show_order(order: Array) -> void:
	for ch in row.get_children():
		row.remove_child(ch)
		ch.queue_free()
	var n := 0
	for c: Node in order:
		if c.dead or n >= MAX_CARDS:
			continue
		var card := _card(c)
		row.add_child(card)
		card.modulate = Color(1, 1, 1, 0)
		var tw := card.create_tween()
		tw.tween_interval(BANNER_T + 0.07 * n)
		tw.tween_property(card, "modulate", Color(1.3, 1.3, 1.3, 1.0), 0.12)
		tw.tween_property(card, "modulate", Color.WHITE, 0.15)
		n += 1
	modulate = Color.WHITE
	visible = n > 0
	_t = STAY


func _card(c: Node) -> Control:
	var party: bool = c.team == "party"
	var p := PanelContainer.new()
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := S.panel(8, S.HP_ALLY.lightened(0.2) if party else S.HP_ENEMY.lightened(0.2), S.BG_DEEP, 2)
	sb.set_content_margin_all(2)
	sb.shadow_size = 4
	p.add_theme_stylebox_override("panel", sb)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	v.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(v)
	var tr := TextureRect.new()
	tr.texture = S.face_tex(c)
	S.crisp(tr)
	tr.custom_minimum_size = Vector2(46, 50)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(tr)
	var num := S.title(str(c.initiative), 22)
	num.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	num.add_theme_color_override("font_color", S.GOLD if party else Color(0.92, 0.55, 0.45))
	num.add_theme_color_override("font_outline_color", Color.BLACK)
	num.add_theme_constant_override("outline_size", 5)
	num.mouse_filter = Control.MOUSE_FILTER_IGNORE
	v.add_child(num)
	if c.has_condition("surprised"):
		tr.modulate = Color(0.6, 0.6, 0.7)
		var tag := Label.new()
		tag.text = UiText.t("surprised_tag")
		tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		tag.add_theme_font_size_override("font_size", 11)
		tag.add_theme_color_override("font_color", S.WARN)
		tag.add_theme_color_override("font_outline_color", Color.BLACK)
		tag.add_theme_constant_override("outline_size", 3)
		tag.mouse_filter = Control.MOUSE_FILTER_IGNORE
		v.add_child(tag)
	return p


func _process(delta: float) -> void:
	if not visible:
		return
	row.visible = not (busy.is_valid() and busy.call())
	_t -= minf(delta, 0.1)
	if _t < 0.4:
		modulate.a = clampf(_t / 0.4, 0.0, 1.0)
	if _t <= 0.0:
		visible = false


## 지금 늘어놓은 숫자(시험용).
func numbers() -> Array:
	var out: Array = []
	for card: Node in row.get_children():
		if not card.is_queued_for_deletion():
			out.append(int(card.get_child(0).get_child(1).text))
	return out
