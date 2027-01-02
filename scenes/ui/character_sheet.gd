extends Control
## 캐릭터·소지품 창(BG3 인벤토리 화면 배치, 표현 계층): 위 파티 탭 | 왼쪽 능력치·상태·특성 | 가운데 장비 칸(머리·망토·갑옷·장갑·신발 /
## 목걸이·반지 2 / 근접·원거리 주·보조)과 전신 | 오른쪽 캐릭터 소지품 칸·금화·무게(캠프에서는 캠프 보관함).
## 소지품 칸을 누르면 메뉴(장착·사용·넘기기·캠프로 보내기), 장비 칸을 누르면 벗기. 끌어다 놓기: 소지품 → 장비 칸(장착),
## 장비 칸 → 소지품(벗기), 소지품 → 파티 탭(넘기기). 규칙은 equipment.gd·interact.gd가 정하고 이 창은 결과를 그린다.

signal changed
signal select_requested(c: Node)
signal spellbook_requested(c: Node)

const CraftWindow := preload("res://scenes/ui/craft_window.gd")
const EquipCompare := preload("res://scenes/ui/equip_compare.gd")
const RarityMark := preload("res://scenes/ui/rarity_mark.gd")
const WearPreview := preload("res://scenes/ui/wear_preview.gd")
const ItemCard := preload("res://scenes/ui/item_card.gd")
const ItemEffectText := preload("res://scenes/ui/item_effect_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const SheetLeft := preload("res://scenes/ui/sheet_left.gd")
const DollStage := preload("res://scenes/ui/doll_stage.gd")
const Parts := preload("res://scenes/ui/ornate_parts.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const ABIL := ["str", "dex", "con", "int", "wis", "cha"]

const UiMotion := preload("res://scenes/ui/ui_motion.gd")
var _worn := {}  # 장비 칸마다 마지막으로 본 것(바뀐 칸만 반짝)
var frame: Control
var root_box: VBoxContainer
var tabs: HBoxContainer
var body: HBoxContainer
var note: Label
var menu: PopupMenu
var world: Dictionary = {}
var creature: Node
var show_stash := false
var _menu_actions: Array = []
## 보기: "character"(한 명 — BG3 캐릭터 창) | "party"(파티원 나란히 — BG3 파티 소지품)
var view_mode := "character"
## 소지품 검색어·정렬(최신·가치·무게·유형 — BG3 정렬 메뉴)
var search := ""
var sort_key := "manual"  # manual = 칸을 끌어 옮긴 자리 그대로(BG3 기본), 새로 얻은 것은 첫 빈 칸
## 마지막으로 그린 칸 배치(주인 → [아이템 또는 ""]) — 끌어 옮길 때 지금 보이는 자리를 굳히는 데 쓴다
var _last_layout := {}
## 메뉴를 연 칸의 주인(파티 보기에서 다른 파티원 칸)
var _menu_owner: Node
var _medals: Array[Button] = []


func _ready() -> void:
	anchor_left = 0.5
	anchor_right = 0.5
	anchor_top = 0.5
	anchor_bottom = 0.5
	offset_left = -490
	offset_right = 490
	offset_top = -322
	offset_bottom = 306
	frame = S.OrnateFrame.new()
	frame.set_anchors_preset(Control.PRESET_FULL_RECT)
	frame.radius = 18
	frame.fill = S.BG_DEEP
	add_child(frame)
	var margin := MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	for side: String in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 20)
	add_child(margin)
	root_box = VBoxContainer.new()
	root_box.add_theme_constant_override("separation", 8)
	margin.add_child(root_box)
	tabs = HBoxContainer.new()
	tabs.add_theme_constant_override("separation", 6)
	root_box.add_child(tabs)
	body = HBoxContainer.new()
	body.add_theme_constant_override("separation", 16)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root_box.add_child(body)
	note = Label.new()
	note.add_theme_font_size_override("font_size", 12)
	note.add_theme_color_override("font_color", Color(0.9, 0.5, 0.4))
	root_box.add_child(note)
	menu = PopupMenu.new()
	menu.id_pressed.connect(_on_menu)
	add_child(menu)
	card = ItemCard.new()
	card.visible = false
	card.z_index = 10
	add_child(card)
	var close := Button.new()
	close.text = "×"
	close.anchor_left = 1.0
	close.anchor_right = 1.0
	close.offset_left = -46
	close.offset_top = 12
	close.custom_minimum_size = Vector2(30, 30)
	close.pressed.connect(func() -> void: visible = false)
	add_child(close)
	_build_medals()
	visible = false


## 위 가운데 메달 탭 셋(BG3: 창 윗변에 걸친 둥근 메달 + 양옆 덩굴): 소지품(파티) · 캐릭터 · 주문서(K).
func _build_medals() -> void:
	var head := Control.new()
	head.anchor_left = 0.5
	head.anchor_right = 0.5
	head.offset_left = -240
	head.offset_right = 240
	head.offset_top = -27
	head.offset_bottom = 27
	head.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(head)
	var wings := Parts.HeaderWings.new()
	wings.set_anchors_preset(Control.PRESET_FULL_RECT)
	head.add_child(wings)
	var row := HBoxContainer.new()
	row.set_anchors_preset(Control.PRESET_CENTER)
	row.offset_left = -87
	row.offset_right = 87
	row.offset_top = -26
	row.offset_bottom = 26
	row.add_theme_constant_override("separation", 10)
	head.add_child(row)
	for m: Array in [["party", "tab_party_inventory", "bag"], ["character", "tab_character", "person"], ["spellbook", "tab_spellbook", "book"]]:
		var b := Parts.MedalTab.new(m[2], UiText.t(m[1]), 52)
		b.set_meta("mode", m[0])
		var mode_id: String = m[0]
		b.pressed.connect(func() -> void:
			if mode_id == "spellbook":
				b.set_pressed_no_signal(false)
				spellbook_requested.emit(creature)
				return
			view_mode = mode_id
			show_for(world, creature))
		row.add_child(b)
		_medals.append(b)


func show_for(w: Dictionary, c: Node, message: String = "") -> void:
	world = w
	creature = c
	if card != null:
		card.visible = false
		_card_src = null
	for ch in body.get_children():
		ch.queue_free()
	for ch in tabs.get_children():
		ch.queue_free()
	if c == null:
		return
	if not world.get("at_camp", false):
		show_stash = false
	_resize()
	_build_tabs()
	if view_mode == "party":
		for p: Node in Interact.party_members(world):
			body.add_child(_member_column(p))
	else:
		body.add_child(_left(c))
		body.add_child(_center(c))
		body.add_child(_right(c))
	note.text = message
	visible = true


## 파티 보기는 넓게(파티원 넷 나란히).
func _resize() -> void:
	var half := 620 if view_mode == "party" else 490
	offset_left = -half
	offset_right = half


func _refresh(message: String = "") -> void:
	show_for(world, creature, message)
	changed.emit()


## 위 파티 탭(BG3 초상 줄): 누르면 그 캐릭터로, 소지품을 끌어다 놓으면 넘기기.
func _build_tabs() -> void:
	for p: Node in Interact.party_members(world):
		var t := ItemSlot.new()
		t.sheet = self
		t.kind = "member"
		t.member = p
		t.custom_minimum_size = Vector2(44, 44)
		t.add_theme_stylebox_override("panel", S.slot(S.GOLD if p == creature else S.BRONZE_DARK, p == creature))
		var tr := TextureRect.new()
		tr.texture = S.face_tex(p)
		S.crisp(tr)
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		t.add_child(tr)
		t.tooltip_text = p.label()
		tabs.add_child(t)
	if creature != null and view_mode == "character":
		var nm := S.title("  " + creature.label(), 22)  # BG3: 창 왼쪽 위 이름
		nm.add_theme_color_override("font_color", S.TEXT)
		tabs.add_child(nm)
	var gap := Control.new()
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	tabs.add_child(gap)
	for m: Button in _medals:  # 위 가운데 메달 탭(BG3) — 지금 보기만 켠다
		m.set_pressed_no_signal(m.get_meta("mode") == view_mode)
		m.queue_redraw()
	var info := Label.new()
	var lv: int = creature.level if creature != null else 1
	var cap: int = int(RulesDB.get_entry("progression", "standard").get("level_cap", 12))
	info.text = "   %s   %s %d   %s" % [UiText.t("max_level") if lv >= cap else UiText.t("xp_line") % int(world.get("xp", 0)),
		UiText.t("gold"), Interact.count(world, "gold", creature), UiText.t("inspiration_n") % int(world.get("inspiration", 0))]
	info.add_theme_color_override("font_color", S.GOLD)
	tabs.add_child(info)
	var spacer := Control.new()
	spacer.custom_minimum_size = Vector2(40, 0)  # 닫기 버튼 자리
	tabs.add_child(spacer)


func _left(c: Node) -> Control:
	return SheetLeft.build(c, world)  # 종족·인장·능력치·덩굴 제목 목록(sheet_left.gd)


func _center(c: Node) -> Control:
	# BG3 배치: 왼쪽 열 머리·망토·갑옷·장갑·신발, 가운데 전신, 오른쪽 열 목걸이·반지 2, 아래 근접 주/보조 · 방어도 · 원거리 주/보조
	var v := VBoxContainer.new()
	v.custom_minimum_size = Vector2(300, 0)
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 8)
	var mid := HBoxContainer.new()
	mid.alignment = BoxContainer.ALIGNMENT_CENTER
	mid.add_theme_constant_override("separation", 6)
	v.add_child(mid)
	var lcol := VBoxContainer.new()
	lcol.add_theme_constant_override("separation", 4)
	for slot: String in ["head", "cloak", "armor", "hands", "feet"]:
		lcol.add_child(_equip_slot(c, slot))
	mid.add_child(lcol)
	mid.add_child(_doll_stage(c, Vector2(210, 420), true))  # 탐험 화면 도트 인형(장비 그대로)
	var rcol := VBoxContainer.new()
	rcol.add_theme_constant_override("separation", 4)
	for slot: String in ["amulet", "ring1", "ring2"]:
		rcol.add_child(_equip_slot(c, slot))
	mid.add_child(rcol)
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 6)
	v.add_child(row)
	row.add_child(_equip_slot(c, "melee_main"))
	row.add_child(_equip_slot(c, "melee_off"))
	var ac := ACBadge.new()
	ac.value = c.ac()
	ac.custom_minimum_size = Vector2(56, 64)
	ac.tooltip_text = UiText.t("armor_class")
	row.add_child(ac)
	row.add_child(_equip_slot(c, "ranged_main"))
	row.add_child(_equip_slot(c, "ranged_off"))
	v.add_child(_weapon_stats(c, 46))
	return v


## 탐험 화면 도트 인형 무대(doll_stage.gd) — 옛 걷기 그림 전신 대신.
func _doll_stage(c: Node, sz: Vector2, turnable := false) -> Control:
	var st: Control = DollStage.new()
	st.custom_minimum_size = sz
	st.max_scale = 6.0 if sz.y > 200 else 4.0
	st.show_creature(c)
	if turnable:  # 돌려 보기(둥근 화살표 단추 rotate_button.gd — 무대 아래 양쪽)
		for d: int in [-1, 1]:
			var b: Button = load("res://scenes/ui/rotate_button.gd").make(d)
			b.tooltip_text = UiText.t("rotate_view")
			b.anchor_top = 1.0
			b.anchor_bottom = 1.0
			b.anchor_left = 0.0 if d < 0 else 1.0
			b.anchor_right = b.anchor_left
			b.offset_left = 4.0 if d < 0 else -38.0
			b.offset_right = b.offset_left + 34.0
			b.offset_top = -34.0
			b.offset_bottom = -4.0
			b.pressed.connect(func() -> void: st.turn(d))
			st.add_child(b)
	return st


## BG3: 무기 칸 아래 무기마다 명중 보너스와 피해 범위(근거리 주·보조 | 공격 보너스·피해 | 원거리 주·보조).
func _weapon_stats(c: Node, w: int) -> Control:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 6)
	for cdef: Array in [["melee", "main"], ["melee", "off"], [], ["ranged", "main"], ["ranged", "off"]]:
		var l := Label.new()
		l.custom_minimum_size = Vector2(w if not cdef.is_empty() else 56, 0)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", 12)
		if cdef.is_empty():
			l.text = "%s\n%s" % [UiText.t("attack_bonus"), UiText.t("damage")]
			l.add_theme_color_override("font_color", S.TEXT_DIM)
			l.add_theme_font_size_override("font_size", 10)
		else:
			var wid: String = c.weapon_sets.get(cdef[0], {}).get(cdef[1], "")
			if wid != "" and Combat.weapon_data(wid).has("damage"):
				var a: Dictionary = Combat.build_weapon_attack(c, wid, {"hand": "off"} if cdef[1] == "off" else {})
				var st := DiceExpr.stats(str(a["damage"][0]["dice"]))
				l.text = "%+d\n%d~%d" % [int(a["bonus"]), int(st["min"]), int(st["max"])]
		row.add_child(l)
	return row


## 장비 칸: 비면 칸 이름, 차 있으면 그림. 누르면 벗기, 소지품에서 끌어다 놓으면 장착.
func _equip_slot(c: Node, slot: String, size_px: int = 46) -> Control:
	var id := str(c.equipment.get(slot, ""))
	var p := ItemSlot.new()
	if UiMotion.changed(_worn, c, slot, id):
		UiMotion.flash(p)  # 방금 낀 장비
	p.sheet = self
	p.kind = "slot"
	p.slot = slot
	p.item = id
	p.member = c
	p.custom_minimum_size = Vector2(size_px, size_px)
	p.add_theme_stylebox_override("panel", S.item_slot(RarityMark.rarity_of(id)))
	if id != "":
		p.add_child(_icon(id))
		RarityMark.attach(p, id)
		p.tooltip_text = "%s\n%s" % [UiText.t("slot_" + slot), _tooltip(id)]
	else:
		var l := Label.new()
		l.text = UiText.t("short_" + slot)
		l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		l.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		l.add_theme_font_size_override("font_size", 10)
		l.add_theme_color_override("font_color", Color(S.TEXT_DIM, 0.8))  # 빈 칸 글자 대비 3:1 넘게(0.6은 2.8:1)
		p.add_child(l)
		p.tooltip_text = "%s — %s" % [UiText.t("slot_" + slot), UiText.t("empty_slot")]
	return p


func _right(c: Node) -> Control:
	var v := VBoxContainer.new()
	v.custom_minimum_size = Vector2(330, 0)
	v.add_theme_constant_override("separation", 6)
	var head := HBoxContainer.new()
	head.add_child(S.title(UiText.t("camp_stash") if show_stash else UiText.t("inventory"), 18))
	var fill := Control.new()
	fill.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(fill)  # 골드는 위 탭 줄에(BG3)
	if CraftWindow.ready_for(world):
		head.add_child(CraftWindow.opener(self))
	if world.get("at_camp", false):
		var sb := Button.new()
		sb.text = UiText.t("inventory") if show_stash else UiText.t("camp_stash")
		sb.focus_mode = Control.FOCUS_NONE
		sb.pressed.connect(func() -> void:
			show_stash = not show_stash
			show_for(world, creature))
		head.add_child(sb)
	v.add_child(head)
	v.add_child(_search_row())
	var grid := ItemSlot.new()  # 칸 묶음 전체가 놓을 곳(장비 칸 → 소지품 = 벗기)
	grid.sheet = self
	grid.kind = "inventory"
	grid.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	var g := GridContainer.new()
	g.columns = 6
	g.add_theme_constant_override("h_separation", 4)
	g.add_theme_constant_override("v_separation", 4)
	grid.add_child(g)
	v.add_child(grid)
	var bag: Dictionary = world.get("stash", {}) if show_stash else c.inventory
	var cells := _layout(null if show_stash else c, bag, false, 36, 6)  # 금화도 칸 하나(BG3)
	for i in cells.size():
		var item: String = cells[i]
		if item != "":
			g.add_child(_item_slot(item, int(bag[item]), "stash" if show_stash else "inv", c))
		else:
			g.add_child(_empty_cell(null if show_stash else c, i, 48))
	v.add_child(_weight_row(c, 200))
	return v


## 검색창과 정렬 메뉴(BG3: 모두 표시 · 최신·가치·무게·유형). iPad: 누르기만으로 쓴다.
func _search_row() -> Control:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 6)
	var le := LineEdit.new()
	le.placeholder_text = UiText.t("search_all")
	le.text = search
	le.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	le.custom_minimum_size = Vector2(0, 34)
	le.text_submitted.connect(func(t: String) -> void:
		search = t
		show_for(world, creature))
	le.text_changed.connect(func(t: String) -> void:
		search = t)
	row.add_child(le)
	var ob := OptionButton.new()
	ob.focus_mode = Control.FOCUS_NONE
	ob.custom_minimum_size = Vector2(0, 34)
	var keys := ["manual", "recent", "value", "weight", "type"]
	for i in keys.size():
		ob.add_item(UiText.t("sort_" + keys[i]), i)
	ob.selected = keys.find(sort_key)
	ob.item_selected.connect(func(i: int) -> void:
		sort_key = keys[i]
		show_for(world, creature))
	row.add_child(ob)
	return row


## 보이는 아이템(검색어로 거르고 정렬). recent = 얻은 순서의 역순(사전 순서 — 새로 얻은 것이 앞).
func _sorted_items(bag: Dictionary, hide_gold: bool) -> Array:
	var items: Array = []
	for item: String in bag.keys():
		if int(bag[item]) <= 0 or (item == "gold" and hide_gold):
			continue
		if search != "":
			var nm := UiText.name_of(Equipment.entry(item).get("name", {"ko": item, "en": item})).to_lower()
			if not search.to_lower() in nm and not search.to_lower() in item:
				continue
		items.append(item)
	match sort_key:
		"manual":
			pass  # 얻은 순서(새 것이 뒤 — 첫 빈 칸으로). 자리는 _layout이 정한다
		"recent":
			items.reverse()
		"value":
			items.sort_custom(func(a: String, b: String) -> bool: return float(Equipment.entry(a).get("price_gp", 0)) > float(Equipment.entry(b).get("price_gp", 0)))
		"weight":
			items.sort_custom(func(a: String, b: String) -> bool: return float(Equipment.entry(a).get("weight_kg", 0)) > float(Equipment.entry(b).get("weight_kg", 0)))
		_:
			items.sort_custom(func(a: String, b: String) -> bool: return _order(a) < _order(b))
	return items


## 칸 배치: [아이템 또는 ""](cols의 배수, min_cells 이상). 직접 배치(manual)면 주인 meta inv_pos {아이템: 칸 번호} 자리에,
## 자리가 없거나 겹치면 첫 빈 칸에(BG3 — 끌어 옮긴 자리를 기억). 다른 정렬·검색 중이면 앞에서부터 빽빽하게.
func _layout(owner: Node, bag: Dictionary, hide_gold: bool, min_cells: int, cols: int) -> Array:
	var items := _sorted_items(bag, hide_gold)
	var cells: Array = []
	if owner == null or sort_key != "manual" or search != "":
		cells = items.duplicate()
	else:
		var pos: Dictionary = owner.get_meta("inv_pos", {})
		var loose: Array = []
		for it: String in items:
			var at := int(pos.get(it, -1))
			if at < 0 or at > 400:
				loose.append(it)
				continue
			while cells.size() <= at:
				cells.append("")
			if cells[at] != "":
				loose.append(it)
			else:
				cells[at] = it
		for it: String in loose:
			var free := cells.find("")
			if free < 0:
				cells.append(it)
			else:
				cells[free] = it
		var np := {}
		for i in cells.size():
			if cells[i] != "":
				np[cells[i]] = i
		owner.set_meta("inv_pos", np)
	var n := maxi(min_cells, cells.size())
	n = ceili(float(n) / cols) * cols
	while cells.size() < n:
		cells.append("")
	if owner != null:
		_last_layout[owner] = cells
	return cells


## 빈 칸(놓을 곳): 소지품 칸을 끌어다 놓으면 그 자리로 옮긴다(장비 칸 → 벗어서 그 자리, 다른 파티원 칸 → 넘겨서 그 자리).
func _empty_cell(owner: Node, index: int, size_px: int) -> Control:
	var e := ItemSlot.new()
	e.sheet = self
	e.kind = "cell" if owner != null else "stash_cell"
	e.member = owner
	e.index = index
	e.custom_minimum_size = Vector2(size_px, size_px)
	e.add_theme_stylebox_override("panel", S.slot())
	e.mouse_filter = Control.MOUSE_FILTER_PASS
	return e


## 아이템을 주인의 칸 index로(직접 배치로 바뀜). 그 칸에 다른 것이 있으면 자리를 바꾼다.
func _place(owner: Node, item: String, index: int) -> void:
	var cells: Array = _last_layout.get(owner, [])
	var pos := {}
	for i in cells.size():
		if cells[i] != "":
			pos[cells[i]] = i  # 지금 보이는 자리를 굳힌다(다른 정렬로 보고 있었어도)
	var old := int(pos.get(item, -1))
	for it: String in pos.keys():
		if int(pos[it]) == index and it != item:
			if old >= 0:
				pos[it] = old
			else:
				pos.erase(it)
	pos[item] = index
	owner.set_meta("inv_pos", pos)
	sort_key = "manual"
	search = ""


## 소지품 정렬(유형): 장비 → 물약·두루마리 → 나머지(이름순)
func _order(item: String) -> String:
	var k := Equipment.kind_of(item)
	var cat := str(RulesDB.get_entry("item", item).get("category", ""))
	var rank := "0" if k != "" else ("1" if cat in ["potion", "scroll"] else "2")
	return rank + UiText.name_of(Equipment.entry(item).get("name", {"ko": item, "en": item}))


func _item_slot(item: String, n: int, where: String, owner_c: Node = null, size_px: int = 48) -> Control:
	var p := ItemSlot.new()
	p.sheet = self
	p.kind = where
	p.item = item
	p.member = owner_c
	p.custom_minimum_size = Vector2(size_px, size_px)
	p.add_theme_stylebox_override("panel", S.item_slot(RarityMark.rarity_of(item)))
	p.add_child(_icon(item))
	RarityMark.attach(p, item)
	if n > 1:
		var l := Label.new()
		l.text = str(n)
		l.add_theme_font_size_override("font_size", 11)
		l.add_theme_color_override("font_outline_color", Color.BLACK)
		l.add_theme_constant_override("outline_size", 4)
		l.size_flags_horizontal = Control.SIZE_SHRINK_END
		l.size_flags_vertical = Control.SIZE_SHRINK_END
		l.mouse_filter = Control.MOUSE_FILTER_IGNORE
		p.add_child(l)
	p.tooltip_text = _tooltip(item) + ("" if n <= 1 else " ×%d" % n)
	return p


## 아이템 그림: 데이터 icon(assets/items/<icon>.webp)을 정사각형 클로즈업으로(ui_style.item_icon), 마법 변형은 바탕 그림, 없으면 식량.
func _icon(item: String) -> TextureRect:
	var tr := TextureRect.new()
	tr.texture = S.item_icon(item)  # BG3식 정사각형 클로즈업(칼은 손잡이, 갑옷은 목·어깨)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return tr


## 툴팁: 이름·희귀도, 무기 피해·갑옷 방어도, 마법 보너스·착용 효과, 무게·값.
func _tooltip(item: String) -> String:
	var e := Equipment.entry(item)
	var lines: Array = [UiText.name_of(e.get("name", {"ko": item, "en": item}))]
	if e.has("rarity") and str(e["rarity"]) != "common":
		lines[0] += "  (%s)" % UiText.t("rarity_" + str(e["rarity"]))
	var base := Equipment.base_of(item)
	var k := Equipment.kind_of(item)
	if k == "weapon":
		var w := RulesDB.get_entry("weapon", base)
		var bonus := int(e.get("bonus", 0))
		lines.append(UiText.t("tip_weapon") % ["%s%s" % [w["damage"], "%+d" % bonus if bonus != 0 else ""], UiText.damage_name(str(w["damage_type"]))])
	elif k in ["armor", "shield"]:
		lines.append(UiText.t("tip_armor") % (int(RulesDB.get_entry("armor", base)["ac_base"]) + int(e.get("bonus", 0))))
	lines.append_array(_effect_lines(item).map(func(l: String) -> String: return ItemEffectText.Glossary.plain(l)))
	var gp := float(e.get("price_gp", 0))
	lines.append(UiText.t("tip_weight") % [float(e.get("weight_kg", 0.0)), ("%d" % int(gp)) if gp == floorf(gp) else ("%.1f" % gp)])  # 0.5gp가 0으로 보이지 않게(감사 P3)
	if e.has("flavor"):
		lines.append(UiText.name_of(e["flavor"]))
	return "\n".join(lines)


# ---------- 메뉴·끌어다 놓기 ----------

## 칸을 한 번 누르면 아이템 세부 카드(BG3 툴팁 — item_card.gd), 같은 칸을 다시 누르거나 두 번 누르면 메뉴(장착·보내기 등).
var card: PanelContainer
var _card_src: ItemSlot
func click_slot(src: ItemSlot, double: bool) -> void:
	if src.item == "":
		card.visible = false
		return
	if double or (card.visible and _card_src == src and card.item == src.item):
		card.visible = false
		_card_src = null
		open_menu(src)
		return
	_card_src = src
	var who: Node = src.member if src.member != null else creature
	var extra: Array = EquipCompare.lines(world, who, src.item) if src.kind == "inv" else []  # 지금 낀 것과 비교(BG3)
	card.show_item(src.item, int(who.inventory.get(src.item, 1)) if src.kind == "inv" else 1, _effect_lines(src.item) + extra, who, WearPreview.make(who, src.item) if src.kind == "inv" else null)
	card.visible = true
	_place_card(src)
	var w: WeakRef = weakref(src)
	(func() -> void:  # 줄바꿈 높이는 다음 프레임에 정해진다 — 다시 줄여 아래 빈칸을 없앤다
		if w.get_ref() != null:
			_place_card(w.get_ref(), true)).call_deferred()


## 소지품에서 그 아이템 칸을 찾아 카드를 연다(캡처·시험)
func open_card(item: String) -> void:
	for sl: Node in find_children("*", "PanelContainer", true, false):
		if sl is ItemSlot and sl.kind == "inv" and sl.item == item:
			click_slot(sl, false)
			return


## 카드 크기를 내용에 맞추고 누른 칸 옆(화면 안)에 둔다.
func _place_card(src: ItemSlot, settled := false) -> void:
	if not card.visible:
		return
	card.size = Vector2.ZERO
	if settled:
		card.fit(get_viewport_rect().size.y - 16.0)
	card.reset_size()
	var r := src.get_global_rect()
	var at := r.position + Vector2(r.size.x + 8, 0)
	var vs := get_viewport_rect().size
	if at.x + card.size.x > vs.x - 8:
		at.x = r.position.x - card.size.x - 8
	at.y = clampf(at.y, 8, vs.y - card.size.y - 8)
	card.global_position = at


## 착용 효과 글(카드·툴팁 공용 — item_effect_text.gd)
func _effect_lines(item: String) -> Array:
	return ItemEffectText.lines(item)


## 칸을 눌렀을 때 메뉴를 연다.
## 한 번에 옮길 개수: 돈(category currency)은 묶음 통째로, 나머지는 하나씩.
func _stack_n(owner: Node, item: String) -> int:
	if str(RulesDB.get_entry("item", item).get("category", "")) == "currency" and owner != null:
		return maxi(1, int(owner.inventory.get(item, 1)))
	return 1


func open_menu(src: ItemSlot) -> void:
	menu.clear()
	_menu_actions.clear()
	var c: Node = src.member if src.member != null else creature  # 파티 보기: 그 칸 주인
	if src.kind == "slot":
		if src.item == "":
			return
		_add_menu(UiText.t("unequip"), func() -> Dictionary: return Equipment.unequip(world, c, src.slot))
	elif src.kind == "inv":
		if Equipment.kind_of(src.item) != "":
			_add_menu(UiText.t("equip"), func() -> Dictionary: return Equipment.equip(world, c, src.item))
		for key: String in Actions.list_for(world, c, true)["items"]:
			if key.ends_with(":" + src.item) and (key.begins_with("drink:") or key.begins_with("read_scroll:")):
				_add_menu(UiText.t("use_item"), func() -> Dictionary:
					return Actions.execute(world, c, key, world["grid"].cell_of(c)) if world.has("grid") else {"ok": false})
				break
		var all := int(c.inventory.get(src.item, 1))
		var many := all > 1 and _stack_n(c, src.item) == 1  # 묶음: 하나·전부 둘 다(BG3 — 물약 20개를 20번 넘기지 않게)
		for p: Node in Interact.party_members(world):
			if p != c:
				_add_menu(UiText.t("give_to") % p.label(), func() -> Dictionary:
					return {"ok": Interact.transfer(world, c, p, src.item, _stack_n(c, src.item))})
				if many:
					_add_menu(UiText.t("give_all_to") % [p.label(), all], func() -> Dictionary: return {"ok": Interact.transfer(world, c, p, src.item, all)})
		_add_menu(UiText.t("send_camp"), func() -> Dictionary: return {"ok": Interact.send_to_stash(world, c, src.item, _stack_n(c, src.item))})
		if many:
			_add_menu(UiText.t("send_camp_all") % all, func() -> Dictionary: return {"ok": Interact.send_to_stash(world, c, src.item, all)})
		if world.has("grid") and world["grid"].has_creature(c):
			_add_menu(UiText.t("drop_item"), func() -> Dictionary: return {"ok": Interact.drop_on_ground(world, c, src.item, _stack_n(c, src.item))})
			if many:
				_add_menu(UiText.t("drop_all") % all, func() -> Dictionary: return {"ok": Interact.drop_on_ground(world, c, src.item, all)})
	elif src.kind == "stash":
		_add_menu(UiText.t("take_out"), func() -> Dictionary: return {"ok": Interact.take_from_stash(world, c, src.item)})
	if _menu_actions.is_empty():
		return
	menu.position = Vector2i(get_global_mouse_position()) + Vector2i(get_window().position)
	menu.popup()


func _add_menu(label: String, f: Callable) -> void:
	menu.add_item(label, _menu_actions.size())
	_menu_actions.append(f)


func _on_menu(id: int) -> void:
	if id >= 0 and id < _menu_actions.size():
		_apply(_menu_actions[id].call())


func _apply(r: Dictionary) -> void:
	_refresh("" if r.get("ok", false) else UiText.reason(str(r.get("reason", ""))))


## 끌어다 놓기 결과.
func drop(src: Dictionary, dst: ItemSlot) -> void:
	var c: Node = dst.member if dst.member != null and dst.kind != "member" else creature  # 놓은 칸의 주인
	var from: Node = src.get("owner", creature)
	if src.get("kind", "") == "loot":
		# 전리품 창에서 끌어 옴: 놓은 칸의 주인이 가져가고, 빈 칸이면 그 자리·장비 칸이면 바로 장착
		var who: Node = dst.member if dst.member != null else creature
		var r: Dictionary = src["window"].take_to(src["item"], who)
		if not r.get("ok", true):
			_apply(r)
			return
		if dst.kind == "cell":
			_place(who, src["item"], dst.index)
		elif dst.kind == "slot":
			_apply(Equipment.equip(world, who, src["item"], dst.slot))
			return
		_refresh()
		return
	match dst.kind:
		"slot":
			if src["kind"] == "inv":
				if from != c:
					if not Interact.transfer(world, from, c, src["item"], _stack_n(from, src["item"])):
						return
				_apply(Equipment.equip(world, c, src["item"], dst.slot))
		"cell":
			var it: String = src["item"]
			if src["kind"] == "inv":
				if from != c and not Interact.transfer(world, from, c, it):
					return
			elif src["kind"] == "slot":
				var r := Equipment.unequip(world, from, src["slot"])
				if not r.get("ok", false):
					_apply(r)
					return
				if from != c and not Interact.transfer(world, from, c, it):
					return
			elif src["kind"] == "stash":
				if not Interact.take_from_stash(world, c, it):
					return
			_place(c, it, dst.index)
			_refresh()
		"inventory", "inv":
			if dst.kind == "inv" and src["kind"] == "inv" and from == c:
				if src["item"] != dst.item:
					var cells: Array = _last_layout.get(c, [])
					_place(c, src["item"], cells.find(dst.item))  # 같은 사람 칸끼리: 자리 바꾸기
					_refresh()
				return
			if src["kind"] == "slot" and from == c:
				_apply(Equipment.unequip(world, c, src["slot"]))
			elif src["kind"] == "stash":
				_apply({"ok": Interact.take_from_stash(world, c, src["item"])})
			elif src["kind"] == "inv" and from != c:
				_apply({"ok": Interact.transfer(world, from, c, src["item"], _stack_n(from, src["item"]))})  # 파티 보기: 다른 사람 칸으로 넘기기
		"member":
			if src["kind"] == "inv" and dst.member != from:
				_apply({"ok": Interact.transfer(world, from, dst.member, src["item"], _stack_n(from, src["item"]))})


## 파티 보기의 한 사람 열(BG3 파티 소지품): 이름·레벨, 장비 칸, 방어도·무기별 명중/피해, 작은 소지품 칸, 무게 막대.
## 다른 열의 소지품 칸으로 끌어다 놓으면 넘기기(누르면 메뉴 — 넘기기).
func _member_column(p: Node) -> Control:
	var col := PanelContainer.new()
	var sb := S.panel(12, S.GOLD if p == creature else S.BRONZE_DARK, S.BG, 1 if p != creature else 2)
	sb.set_content_margin_all(8)
	col.add_theme_stylebox_override("panel", sb)
	col.custom_minimum_size = Vector2(286, 0)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	col.add_child(v)
	var name_l := S.title("%s  %s" % [p.label(), UiText.t("level_short") % p.level], 17)
	name_l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(name_l)
	var mid := HBoxContainer.new()
	mid.alignment = BoxContainer.ALIGNMENT_CENTER
	mid.add_theme_constant_override("separation", 4)
	v.add_child(mid)
	var lc := VBoxContainer.new()
	lc.add_theme_constant_override("separation", 3)
	for slot: String in ["head", "cloak", "armor", "hands", "feet"]:
		lc.add_child(_equip_slot(p, slot, 34))
	mid.add_child(lc)
	mid.add_child(_doll_stage(p, Vector2(110, 180)))
	var rc := VBoxContainer.new()
	rc.add_theme_constant_override("separation", 3)
	for slot: String in ["amulet", "ring1", "ring2"]:
		rc.add_child(_equip_slot(p, slot, 34))
	mid.add_child(rc)
	var wrow := HBoxContainer.new()
	wrow.alignment = BoxContainer.ALIGNMENT_CENTER
	wrow.add_theme_constant_override("separation", 4)
	wrow.add_child(_equip_slot(p, "melee_main", 34))
	wrow.add_child(_equip_slot(p, "melee_off", 34))
	var ac := ACBadge.new()
	ac.value = p.ac()
	ac.custom_minimum_size = Vector2(48, 54)
	wrow.add_child(ac)
	wrow.add_child(_equip_slot(p, "ranged_main", 34))
	wrow.add_child(_equip_slot(p, "ranged_off", 34))
	v.add_child(wrow)
	v.add_child(_weapon_stats(p, 34))
	var grid := ItemSlot.new()
	grid.sheet = self
	grid.kind = "inventory"
	grid.member = p
	grid.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	var g := GridContainer.new()
	g.columns = 7
	g.add_theme_constant_override("h_separation", 3)
	g.add_theme_constant_override("v_separation", 3)
	grid.add_child(g)
	v.add_child(grid)
	var cells := _layout(p, p.inventory, false, 21, 7)
	for i in cells.size():
		var item: String = cells[i]
		if item != "":
			g.add_child(_item_slot(item, int(p.inventory[item]), "inv", p, 36))
		else:
			g.add_child(_empty_cell(p, i, 36))
	v.add_child(_weight_row(p, 170))
	return col


## 무게 막대(BG3: 막대 + 지금/한도 숫자) + 무거움·매우 무거움 눈금(ornate_parts.LoadBar), 아래에 지금 상태와 기준 무게.
func _weight_row(c: Node, bar_w: int) -> Control:
	var full := Interact.carry_capacity_kg(c)
	var kg := Interact.carried_kg(c)
	var enc := Interact.load_limit_kg(c, "encumbered")
	var heavy := Interact.load_limit_kg(c, "heavily_encumbered")
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 2)
	var wrow := HBoxContainer.new()
	wrow.add_theme_constant_override("separation", 6)
	v.add_child(wrow)
	var wb := Parts.LoadBar.new()
	wb.custom_minimum_size = Vector2(bar_w, 14)
	wb.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	wb.full = full
	wb.value = kg
	wb.marks = [enc, heavy]
	wb.tooltip_text = "%s %.0f kg · %s %.0f kg" % [UiText.t("load_encumbered"), enc, UiText.t("load_heavy"), heavy]
	wrow.add_child(wb)
	var wl := Label.new()
	wl.text = "%.1f / %.0f kg" % [kg, full]
	wl.add_theme_font_size_override("font_size", 12)
	var state := UiText.t("load_ok")
	var col := S.TEXT_DIM
	if kg > heavy:
		state = UiText.t("load_heavy")
		col = S.WARN
	elif kg > enc:
		state = UiText.t("load_encumbered")
		col = Color(0.9, 0.7, 0.35)
	wl.add_theme_color_override("font_color", col if kg > enc else S.TEXT)
	wrow.add_child(wl)
	var legend := Label.new()
	legend.text = "%s  ·  ▼ %s %.0f  ▼ %s %.0f kg" % [state, UiText.t("load_encumbered"), enc, UiText.t("load_heavy"), heavy]
	legend.add_theme_font_size_override("font_size", 11)
	legend.add_theme_color_override("font_color", col)
	v.add_child(legend)
	return v


## 칸 하나(소지품·장비·파티 탭·소지품 묶음): 누르면 메뉴, 끌기·놓기를 창에 넘긴다.
class ItemSlot extends PanelContainer:
	var sheet: Control
	var kind := ""  # inv · stash · slot · member · inventory
	var item := ""
	var slot := ""
	var member: Node
	var index := -1  # 빈 칸(cell)의 칸 번호

	func _gui_input(event: InputEvent) -> void:
		if event is InputEventMouseButton and event.pressed and event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
			if kind == "member" or (kind == "inventory" and member != null and member != sheet.creature):
				sheet.select_requested.emit(member)
				sheet.show_for(sheet.world, member)
			elif kind in ["inv", "stash", "slot"]:
				sheet.click_slot(self, event.double_click or event.button_index == MOUSE_BUTTON_RIGHT)  # 한 번 = 세부 카드, 두 번·오른쪽 = 메뉴
			accept_event()

	func _get_drag_data(_at: Vector2) -> Variant:
		if not kind in ["inv", "stash", "slot"] or item == "":
			return null
		var prev := TextureRect.new()
		prev.texture = get_child(0).texture if get_child_count() > 0 and get_child(0) is TextureRect else null
		prev.custom_minimum_size = Vector2(40, 40)
		prev.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		set_drag_preview(prev)
		return {"kind": kind, "item": item, "slot": slot, "owner": member if member != null else sheet.creature}

	func _can_drop_data(_at: Vector2, data: Variant) -> bool:
		if not data is Dictionary:
			return false
		match kind:
			"slot":
				return data["kind"] in ["inv", "loot"] and slot in sheet.Equipment.slots_for(data["item"])
			"cell":
				return data["kind"] in ["inv", "slot", "stash", "loot"]
			"inv":
				return data["kind"] in ["slot", "stash", "loot"] or (data["kind"] == "inv" and (data.get("owner") != member or data["item"] != item))
			"inventory":
				return data["kind"] in ["slot", "stash", "loot"] or (data["kind"] == "inv" and member != null and data.get("owner") != member)
			"member":
				return data["kind"] in ["inv", "loot"]
		return false

	func _drop_data(_at: Vector2, data: Variant) -> void:
		sheet.drop(data, self)


## 방어도 방패 배지
class ACBadge extends Control:
	var value := 10

	func _draw() -> void:
		var w := size.x
		var h := size.y
		var pts := PackedVector2Array([Vector2(w * 0.5, 2), Vector2(w - 4, h * 0.18), Vector2(w - 8, h * 0.62),
			Vector2(w * 0.5, h - 2), Vector2(8, h * 0.62), Vector2(4, h * 0.18)])
		draw_colored_polygon(pts, S.BG_SLOT)
		draw_polyline(pts + PackedVector2Array([pts[0]]), S.GOLD_SOFT, 2.0, true)
		draw_string(S.title_font(), Vector2(0, h * 0.58), str(value), HORIZONTAL_ALIGNMENT_CENTER, w, 26, S.TEXT)
