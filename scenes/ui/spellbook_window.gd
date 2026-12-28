extends Control
## 주문 준비 창(표현 계층, BG3 주문서 탭 참고): 준비 수·교체 창 상태, 레벨별 주문 칸(누르면 준비/빼기),
## 항상 준비·소마법(보기만), 주문서형이면 두루마리에서 배우기(두루마리 소모 + 레벨 × 50gp).
## 규칙은 spell_prep.gd가 정하고 이 창은 결과만 그린다. K 키 또는 캐릭터 창의 버튼으로 연다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const InfoCard := preload("res://scenes/ui/info_card.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")

signal changed

var world: Dictionary = {}
var creature: Node
var body: VBoxContainer
var status: Label
var search: LineEdit
var query := ""
var filter_mode := "all"
const FILTERS := ["all", "favorite", "prepared", "ritual", "concentration", "heal", "damage"]
const Actions := preload("res://scripts/rules/actions.gd")


func _ready() -> void:
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -400
	offset_right = 400
	offset_top = -280
	offset_bottom = 240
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
	var outer := VBoxContainer.new()
	outer.add_theme_constant_override("separation", 8)
	margin.add_child(outer)
	# 검색·거르기(2026-12-05, B21): 이름(한·영) 검색 + 모두·준비됨·의식·집중·회복·피해
	var bar := HBoxContainer.new()
	bar.add_theme_constant_override("separation", 6)
	outer.add_child(bar)
	search = LineEdit.new()
	search.placeholder_text = UiText.t("spell_search")
	search.custom_minimum_size = Vector2(200, 30)
	search.clear_button_enabled = true
	search.text_changed.connect(func(t: String) -> void:
		query = t
		_rebuild())
	bar.add_child(search)
	for f: String in FILTERS:
		var fb := Button.new()
		fb.text = UiText.t("spell_filter_" + f)
		fb.toggle_mode = true
		fb.focus_mode = Control.FOCUS_NONE
		fb.button_pressed = f == filter_mode
		fb.add_theme_font_size_override("font_size", 12)
		fb.pressed.connect(func() -> void:
			filter_mode = f
			for o: Node in bar.get_children():
				if o is Button:
					o.button_pressed = o == fb
			_rebuild())
		bar.add_child(fb)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
	outer.add_child(scroll)
	body = VBoxContainer.new()
	body.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	body.add_theme_constant_override("separation", 8)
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


func show_for(w: Dictionary, c: Node) -> void:
	world = w
	creature = c
	_rebuild()
	visible = c != null
	InfoCard.side_card(self, {})


func _rebuild(note: String = "") -> void:
	for ch in body.get_children():
		ch.queue_free()
	var c := creature
	if c == null:
		return
	var cls := RulesDB.get_entry("class", c.class_id)
	var head := HBoxContainer.new()
	head.add_theme_constant_override("separation", 16)
	head.add_child(S.title(UiText.t("spells_window"), 22))
	var who := Label.new()
	who.text = "%s · %s" % [c.label(), UiText.name_of(cls.get("name", {"ko": "", "en": ""}))]
	who.add_theme_color_override("font_color", S.TEXT_DIM)
	who.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	head.add_child(who)
	body.add_child(head)
	status = Label.new()
	status.add_theme_font_size_override("font_size", 13)
	body.add_child(status)
	var ks: Array = SpellPrep.prep_classes(c)
	if ks.is_empty():
		status.text = UiText.t("swap_none")
	else:
		var why := SpellPrep.change_blocked(world, c, ks[0])
		var line := ""
		if why == "":
			var left := SpellPrep.swaps_left(c, ks[0])
			if SpellPrep.swaps_anytime(c, ks[0]):
				line = UiText.t("swap_anytime")
			else:
				line = UiText.t("swap_all") if left < 0 else UiText.t("swap_left") % left
		else:
			line = UiText.reason(why)
		status.text = line + ("\n" + note if note != "" else "")
	status.add_theme_color_override("font_color", S.GOLD_SOFT if note == "" else Color(0.9, 0.5, 0.4))
	# 소마법·항상 준비(보기만)
	var cantrips: Array = c.spells.filter(func(s: String) -> bool: return int(RulesDB.get_entry("spell", s).get("level", 0)) == 0)
	if not cantrips.is_empty():
		_row(UiText.t("cantrips"), cantrips, false)
	var fixed := SpellPrep.fixed_spells(c)
	if not fixed.is_empty():
		_row(UiText.t("always_prepared"), fixed, false)
	# 클래스마다 준비할 수 있는 주문(레벨별) — 멀티클래스면 클래스 제목을 붙인다
	for k: String in ks:
		_class_section(c, k, ks.size() > 1)
	if SpellPrep._book_class(c) != "":
		_scrolls()


func _class_section(c: Node, k: String, titled: bool) -> void:
	var prepared: Array = SpellPrep.prepared_of(c, k)
	var head := UiText.t("prepared_n") % [prepared.size(), SpellPrep.max_prepared(c, k)]
	if titled:
		head = "%s — %s" % [UiText.name_of(RulesDB.get_entry("class", k).get("name", {"ko": k, "en": k})), head]
	body.add_child(S.section(head, 16))
	var pool := SpellPrep.pool(c, k)
	for sid: String in prepared:
		if not sid in pool:
			pool.append(sid)
	var by_level := {}
	for sid: String in pool:
		var lv := int(RulesDB.get_entry("spell", sid).get("level", 1))
		if not by_level.has(lv):
			by_level[lv] = []
		by_level[lv].append(sid)
	var levels: Array = by_level.keys()
	levels.sort()
	for lv: int in levels:
		var ids: Array = by_level[lv]
		ids.sort_custom(func(a: String, b: String) -> bool: return UiText.name_of(RulesDB.get_entry("spell", a)["name"]) < UiText.name_of(RulesDB.get_entry("spell", b)["name"]))
		_row(UiText.t("spell_level_n") % lv, ids, true, k, prepared)


func _row(title: String, ids: Array, toggles: bool, cid: String = "", prepared: Array = []) -> void:
	var on_list: Array = prepared if toggles and cid != "" else creature.spells
	var fav := Actions.favorites(creature)
	ids = ids.filter(func(sid: String) -> bool: return spell_matches(sid, query, filter_mode, on_list, fav))
	if ids.is_empty():
		return
	var l := S.section(title, 15)
	body.add_child(l)
	var flow := HFlowContainer.new()
	flow.add_theme_constant_override("h_separation", 6)
	flow.add_theme_constant_override("v_separation", 6)
	body.add_child(flow)
	for sid: String in ids:
		flow.add_child(_slot(sid, toggles, cid, prepared))


func _slot(sid: String, toggles: bool, cid: String = "", prepared: Array = []) -> Control:
	var c := creature
	var sp := RulesDB.get_entry("spell", sid)
	var on: bool = (sid in prepared) if toggles and cid != "" else c.spells.has(sid)
	var p := Button.new()
	p.custom_minimum_size = Vector2(52, 52)
	p.focus_mode = Control.FOCUS_NONE
	var sb := S.slot(S.GOLD if on else S.BRONZE_DARK, on)
	for k: String in ["normal", "hover", "pressed", "disabled"]:
		p.add_theme_stylebox_override(k, sb)
	var ic: Control = ActionIcons.new()
	ic.kind = "spell:" + sid
	ic.dim = not on
	ic.set_anchors_preset(Control.PRESET_FULL_RECT)
	ic.offset_left = 4
	ic.offset_top = 4
	ic.offset_right = -4
	ic.offset_bottom = -4
	ic.mouse_filter = Control.MOUSE_FILTER_IGNORE
	p.add_child(ic)
	var tip := "%s\n%s" % [UiText.name_of(sp.get("name", {"ko": sid, "en": sid})), UiText.t("spell_level_n") % int(sp.get("level", 0)) if int(sp.get("level", 0)) > 0 else UiText.t("cantrips")]
	if bool(sp.get("cast", {}).get("ritual", false)):
		tip += " · " + UiText.t("ritual")
	p.tooltip_text = tip
	p.pressed.connect(func() -> void: InfoCard.side_card(self, InfoCard.from_action(world, c, "spell:" + sid)))  # 창 옆 설명 카드
	# 즐겨찾기 별(오른쪽 위 작은 단추 — 터치도 된다): 단축 막대에서 맨 앞, 주문서 '즐겨찾기' 거르기
	var star := Button.new()
	var fav_on: bool = sid in Actions.favorites(c)
	star.text = "★" if fav_on else "☆"
	star.flat = true
	star.focus_mode = Control.FOCUS_NONE
	star.add_theme_font_size_override("font_size", 13)
	star.add_theme_color_override("font_color", S.GOLD if fav_on else S.TEXT_DIM)
	star.anchor_left = 1.0
	star.anchor_right = 1.0
	star.offset_left = -19
	star.offset_right = -1
	star.offset_top = -3
	star.offset_bottom = 15
	star.tooltip_text = UiText.t("spell_favorite_tip")
	star.pressed.connect(func() -> void:
		Actions.toggle_favorite(c, sid)
		_rebuild()
		changed.emit())
	p.add_child(star)
	if toggles:
		p.pressed.connect(func() -> void:
			var r: Dictionary = SpellPrep.toggle(world, c, sid, cid)
			_rebuild("" if r.get("ok", false) else UiText.reason(str(r.get("reason", ""))))
			changed.emit())
	return p


func _scrolls() -> void:
	body.add_child(S.section(UiText.t("learn_scrolls"), 15))
	var any := false
	for item: String in creature.inventory:
		var e := RulesDB.get_entry("item", item)
		if e.get("category", "") != "scroll" or int(creature.inventory[item]) <= 0:
			continue
		var sid := str(e.get("spell", ""))
		var sp := RulesDB.get_entry("spell", sid)
		if sp.is_empty() or int(sp.get("level", 0)) < 1:
			continue
		any = true
		var b := Button.new()
		b.focus_mode = Control.FOCUS_NONE
		b.text = UiText.t("learn_btn") % [UiText.name_of(sp["name"]), SpellPrep.learn_cost(sid)]
		var why := SpellPrep.learn_blocked(world, creature, item)
		b.disabled = why != ""
		b.tooltip_text = UiText.reason(why)
		b.pressed.connect(func() -> void:
			var r: Dictionary = SpellPrep.learn_from_scroll(world, creature, item)
			_rebuild("" if r.get("ok", false) else UiText.reason(str(r.get("reason", ""))))
			changed.emit())
		body.add_child(b)
	if not any:
		var l := Label.new()
		l.text = UiText.t("no_scrolls")
		l.add_theme_color_override("font_color", S.TEXT_DIM)
		body.add_child(l)


## 검색·거르기: 이름(한·영)에 검색어가 들고, 거르기에 맞나. prepared = 준비된(켜진) 주문 목록.
static func spell_matches(sid: String, q: String, mode: String, prepared: Array = [], fav: Array = []) -> bool:
	var sp := RulesDB.get_entry("spell", sid)
	if sp.is_empty():
		return false
	q = q.strip_edges().to_lower()
	if q != "":
		var nm: Dictionary = sp.get("name", {})
		var hay := ("%s %s %s" % [str(nm.get("ko", "")), str(nm.get("en", "")), sid]).to_lower()
		if not hay.contains(q):
			return false
	match mode:
		"prepared":
			return sid in prepared
		"favorite":
			return sid in fav
		"ritual":
			return bool(sp.get("cast", {}).get("ritual", false))
		"concentration":
			return bool(sp.get("concentration", false))
		"heal", "damage":
			return _has_effect(sp.get("effects", {}), mode)
	return true


static func _has_effect(v: Variant, kind: String) -> bool:
	if v is Dictionary:
		if str(v.get("type", "")) == kind:
			return true
		for x: Variant in (v as Dictionary).values():
			if _has_effect(x, kind):
				return true
	elif v is Array:
		for x: Variant in v:
			if _has_effect(x, kind):
				return true
	return false
