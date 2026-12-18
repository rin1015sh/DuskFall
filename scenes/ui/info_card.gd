extends RefCounted
## 설명 카드(2026-12-18 — 사용자 '레벨 업에서 스킬 아이콘을 누르면 전투 화면의 설명 창'): 전투 화면 '고른 행동 설명 카드'(scene_hud.info_card)와
## 같은 꼴 — 아이콘 · 제목 · 비용/사거리 한 줄 · 주사위 · 설명(용어 링크 TermText, 살펴보기 T). 창 안 설명 칸(fill)과 누르면 뜨는 작은 창(popup)에 쓴다.

const S := preload("res://scenes/ui/ui_style.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const TermText := preload("res://scenes/ui/term_text.gd")

const POPUP_META := "info_card_popup"


## 행동 키(spell:..., feature:..., wa_...) → 카드 내용
static func from_action(world: Dictionary, c: Node, key: String) -> Dictionary:
	var i := ActionInfo.describe(world, c, key, true)
	i["icon"] = key
	i["why"] = ""  # 레벨 업·설명에서는 '지금 못 쓰는 이유'를 보이지 않는다
	return i


## 카드 내용을 상자에 채운다. d = {title, kind?, meta?, dice?, desc?, why?, icon?}
static func fill(box: VBoxContainer, d: Dictionary, width := 300.0) -> void:
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 10)
	box.add_child(head)
	if str(d.get("icon", "")) != "":
		var ic: Control = ActionIcons.new()
		ic.kind = str(d["icon"])
		ic.custom_minimum_size = Vector2(52, 52)
		ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
		head.add_child(ic)
	var tv := VBoxContainer.new()
	tv.add_theme_constant_override("separation", 0)
	tv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tv.alignment = BoxContainer.ALIGNMENT_CENTER
	head.add_child(tv)
	var t: Label = S.title(str(d.get("title", "")), 19)
	t.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	tv.add_child(t)
	for k: String in ["kind", "meta"]:
		if str(d.get(k, "")) != "":
			var l := Label.new()
			l.text = str(d[k])
			l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
			l.add_theme_font_size_override("font_size", 12)
			l.add_theme_color_override("font_color", S.TEXT_DIM)
			tv.add_child(l)
	box.add_child(HSeparator.new())
	var lines: PackedStringArray = []
	for k: String in ["dice", "desc"]:
		if str(d.get(k, "")) != "":
			lines.append(str(d[k]))
	if str(d.get("why", "")) != "":
		lines.append("— " + str(d["why"]))
	box.add_child(TermText.make("\n".join(lines), 14, S.TEXT, width))


## 누르면 뜨는 작은 설명 창(마우스 곁). 밖을 누르면 닫힌다. 같은 host에는 하나만.
static func popup(host: Control, d: Dictionary) -> PanelContainer:
	close_popup(host)
	var layer := CanvasLayer.new()
	layer.layer = 110  # 창 위, 살펴보기(TermInspect 120) 아래
	host.add_child(layer)
	host.set_meta(POPUP_META, layer)
	var catcher := Control.new()  # 밖 누름 = 닫기
	catcher.set_anchors_preset(Control.PRESET_FULL_RECT)
	catcher.mouse_filter = Control.MOUSE_FILTER_STOP
	catcher.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.pressed:
			close_popup(host))
	layer.add_child(catcher)
	var card := PanelContainer.new()
	card.theme = S.theme()
	card.add_theme_stylebox_override("panel", S.panel(12, S.BRONZE, S.BG, 2))
	card.mouse_filter = Control.MOUSE_FILTER_STOP
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 4)
	card.add_child(v)
	fill(v, d, 320.0)
	layer.add_child(card)
	var at := host.get_viewport().get_mouse_position() + Vector2(16, 12)
	var wr: WeakRef = weakref(card)
	var place := func() -> void:
		var card2: PanelContainer = wr.get_ref()
		if card2 == null:
			return
		_place(card2, at)
	place.call()
	place.call_deferred()  # 줄바꿈 높이가 정해진 뒤
	return card


static func _place(card: PanelContainer, at: Vector2) -> void:
	card.reset_size()
	var vs := card.get_viewport_rect().size
	var p := at
	if p.x + card.size.x > vs.x - 8:
		p.x = maxf(8, at.x - card.size.x - 32)
	p.y = clampf(p.y, 8, maxf(8, vs.y - card.size.y - 8))
	card.position = p


static func close_popup(host: Control) -> void:
	if host.has_meta(POPUP_META):
		var l: Variant = host.get_meta(POPUP_META)
		if is_instance_valid(l):
			(l as Node).queue_free()
		host.remove_meta(POPUP_META)


## 아이콘·칸을 누르면 그 행동의 설명 창(전투 화면과 같은 꼴)
static func clickable(ctl: Control, host: Control, world: Dictionary, c: Node, key: String) -> void:
	ctl.mouse_filter = Control.MOUSE_FILTER_STOP
	ctl.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	ctl.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			popup(host, from_action(world, c, key))
			ctl.accept_event())
