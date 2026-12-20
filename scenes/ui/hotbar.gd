extends HBoxContainer
## 하단 단축 막대(BG3 배치 참고, 표현 계층):
##   원형 초상(HP 고리) | 무기 세트(근접·원거리) | [턴 자원 표시] [아이콘 칸 — 구역 사이 붉은 구분선] [아래 탭] | 모래시계(턴 종료) · 보조 원 버튼
## 규칙은 모른다 — 행동 목록·사용 가능 여부는 scripts/rules/actions.gd가 준다.

signal action_chosen(key: String)
signal end_turn_pressed
signal explore_pressed(id: String)
signal passive_toggled(id: String)

const Actions := preload("res://scripts/rules/actions.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const SLOT := Vector2(46, 46)
## 탭: all = 모든 구역을 구분선으로 나눠 한 줄에
const TABS := ["all", "common", "class", "spells", "items", "passives", "explore"]

var tab := "all"
var page := 0  # 단축 막대 페이지(칸이 화면 폭을 넘을 때)
var selected_key := ""
var _creature: Node
var _world: Dictionary
var _explore := false
var _explore_buttons: Array = []

var portrait: Control
var weapons_box: VBoxContainer
var res_marks: Control
var move_bar: ProgressBar
var slots_label: Control  # 주문 슬롯(BG3 — 파란 네모 + 로마 숫자, SpellSlotPips)
## 숫자키(1~0)에 붙는 칸 순서(BG3 단축키) — 보이는 순서대로 앞 10개
var slot_keys: Array = []
var _slot_btns := {}  # 행동 키 → 칸 버튼(못 쓰는 행동 흔들기)
var sections: HBoxContainer
var tabs_row: HBoxContainer
var end_button: Button
var _wframe: Control
var _top_row: Control
var _slot_frame: Control
var _mid_box: VBoxContainer
var _lane_pads: Array = []


func _ready() -> void:
	add_theme_constant_override("separation", 6)
	alignment = BoxContainer.ALIGNMENT_CENTER
	# 높이 맞추기(2026-12-12 2차): 초상·무기 세트·턴 종료/휴식 버튼은 칸 틀과 윗선·아랫선이 같다(_sync_band).
	# 맨 아랫줄은 탭(전체·공용·클래스…)만.
	portrait = S.CirclePortrait.new()
	portrait.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	_lane().add_child(portrait)
	# 무기 세트
	var wframe := PanelContainer.new()
	wframe.add_theme_stylebox_override("panel", S.panel(12, S.BRONZE_DARK, S.BG, 1))
	wframe.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	_lane().add_child(wframe)
	_wframe = wframe
	weapons_box = VBoxContainer.new()
	weapons_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	weapons_box.add_theme_constant_override("separation", 4)
	wframe.add_child(weapons_box)
	# 가운데: 자원 표시 / 칸 / 탭
	var mid := VBoxContainer.new()
	mid.add_theme_constant_override("separation", 3)
	mid.size_flags_vertical = Control.SIZE_SHRINK_END
	add_child(mid)
	var top := HBoxContainer.new()
	top.alignment = BoxContainer.ALIGNMENT_CENTER
	top.add_theme_constant_override("separation", 10)
	mid.add_child(top)
	_top_row = top
	res_marks = ResourceMarks.new()
	res_marks.custom_minimum_size = Vector2(110, 26)
	top.add_child(res_marks)
	move_bar = S.bar(S.MOVE, Vector2(150, 8))
	move_bar.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	move_bar.mouse_filter = Control.MOUSE_FILTER_PASS
	top.add_child(move_bar)
	slots_label = SpellSlotPips.new()
	slots_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	slots_label.mouse_filter = Control.MOUSE_FILTER_PASS
	slots_label.level_pressed.connect(_pick_slot)
	top.add_child(slots_label)
	var frame := PanelContainer.new()
	var fsb := S.panel(14, S.BRONZE, S.BG, 2)
	fsb.set_content_margin_all(7)
	frame.add_theme_stylebox_override("panel", fsb)
	mid.add_child(frame)
	_slot_frame = frame
	sections = HBoxContainer.new()
	sections.add_theme_constant_override("separation", 6)
	sections.custom_minimum_size = Vector2(0, SLOT.y * 2 + 3)
	frame.add_child(sections)
	tabs_row = HBoxContainer.new()
	tabs_row.alignment = BoxContainer.ALIGNMENT_CENTER
	tabs_row.add_theme_constant_override("separation", 4)
	mid.add_child(tabs_row)
	# 오른쪽: 칸 틀에 붙은 버튼 하나 — 전투 = 모래시계(턴 종료), 탐험 = 캠프(긴 휴식). 은신은 공용 행동 '숨기'.
	end_button = _round_button(104, "hourglass")
	end_button.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	end_button.pressed.connect(func() -> void:
		if _explore:
			explore_pressed.emit("long_rest")
		else:
			end_turn_pressed.emit())
	_lane().add_child(end_button)
	_mid_box = mid
	mid.resized.connect(_sync_band)
	tabs_row.resized.connect(_sync_band)


## 무기 세트·오른쪽 버튼 칸: 위 빈칸(자원 줄 높이) + 내용 — 모든 판의 윗선·아랫선을 칸 틀·탭 줄과 맞춘다.
func _lane() -> VBoxContainer:
	var lane := VBoxContainer.new()
	lane.add_theme_constant_override("separation", 3)
	lane.size_flags_vertical = Control.SIZE_FILL
	var pad := Control.new()
	pad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lane.add_child(pad)
	_lane_pads.append(pad)
	add_child(lane)
	return lane


func _sync_band() -> void:
	if _top_row == null or _slot_frame == null:
		return
	var sep := float(_mid_box.get_theme_constant("separation"))
	var pad_h := _top_row.size.y + sep - 3.0  # 레인 separation 3을 뺀다
	for p: Control in _lane_pads:
		p.custom_minimum_size.y = maxf(pad_h, 0.0)
	var fh := _slot_frame.size.y
	end_button.custom_minimum_size = Vector2(fh, fh)
	portrait.custom_minimum_size = Vector2(fh + 6, fh)
	_wframe.custom_minimum_size = Vector2(0, fh)


func _round_button(d: int, glyph: String, radius: int = -1) -> Button:
	var b := Button.new()
	b.custom_minimum_size = Vector2(d, d)
	b.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	b.focus_mode = Control.FOCUS_NONE
	var st := S.panel(d / 2 if radius < 0 else radius, S.BRONZE, S.BG_DEEP, 3)
	b.add_theme_stylebox_override("normal", st)
	var hv = st.duplicate()  # 장식 틀(ornate_box) 복사
	hv.border_color = S.GOLD
	b.add_theme_stylebox_override("hover", hv)
	b.add_theme_stylebox_override("pressed", hv)
	b.add_theme_stylebox_override("disabled", st)
	var g := RoundGlyph.new()
	g.kind = glyph
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	g.name = "Glyph"
	b.add_child(g)
	return b


## 선택한 캐릭터로 다시 그린다. explore_buttons: 탐험 탭의 [{id, text, pressed?}]
func show_for(world: Dictionary, c: Node, explore: bool, explore_buttons: Array = []) -> void:
	_world = world
	_creature = c
	_explore = explore
	_explore_buttons = explore_buttons
	if c == null:
		visible = false
		return
	visible = true
	if not explore and tab == "explore":
		tab = "all"
	portrait.texture = S.portrait_tex(c)
	portrait.hp_text = "%d/%d" % [c.hp, c.hp_max]
	portrait.hp_ratio = clampf(float(c.hp) / maxf(c.hp_max, 1), 0.0, 1.0)
	portrait.tooltip_text = "%s · %d%s" % [c.label(), c.level, UiText.t("lv")]
	portrait.queue_redraw()
	_draw_resources(c, explore)
	# 버튼(무기·탭·행동 칸)은 보이는 내용이 바뀔 때만 다시 만든다(걸음마다 다시 만들면 렉 — 2026-11-29).
	# 설명 글(툴팁)은 마우스를 올릴 때 그때 상태로 만든다(TipButton).
	# 빠른 열쇠(2026-12-20 최적화): 행동 목록·가능 여부(Actions.list_for·unavailable — 큰 맵 3ms)는 고른 생물·칸·전투 상태가 그대로면 다시 안 잰다.
	# 놓친 값이 있어도 4번에 한 번은 끝까지 잰다
	var qk := _quick_key(world, c, explore)
	if _built and qk == _qk and _qk_skip < 4:
		_qk_skip += 1
	else:
		_qk = qk
		_qk_skip = 0
		_full_refresh(world, c, explore)
	var eg: Control = end_button.get_node("Glyph")
	eg.kind = "camp" if explore else "hourglass"
	eg.queue_redraw()
	end_button.tooltip_text = UiText.t("camp") if explore else UiText.t("end_turn")


var _qk := 0
var _qk_skip := 0


func _quick_key(world: Dictionary, c: Node, explore: bool) -> int:
	var g: Object = world.get("grid")
	var tm: Object = world.get("turns")
	return hash([c.get_instance_id(), explore, tab, page, page_size(), selected_key, UiText.lang, _explore_buttons,
		c.hp, c.temp_hp, c.resources, c.conditions, c.concentration, c.turn, c.inventory, c.equipment, c.active_set, c.weapon_sets,
		c.prepared, c.spells, c.cooldowns, c.options, c.features, c.sneaking, c.altitude, c.level,
		g.cell_of(c) if g != null else Vector2i.ZERO, g.get("_place_rev") if g != null else 0, g.get("_terrain_rev") if g != null else 0,
		tm.get("in_combat") if tm != null else false, tm.get("round_number") if tm != null else 0])


func _full_refresh(world: Dictionary, c: Node, explore: bool) -> void:
	var lists: Dictionary = Actions.list_for(world, c, explore)
	var sig := _signature(world, c, explore, lists)
	if sig != _sig or not _built:
		_sig = sig
		_built = true
		_draw_weapons(c)
		_draw_tabs(world, c, explore, lists)
		_draw_sections(world, c, explore, lists)


var _sig := ""
var _built := false


## 버튼 모양을 정하는 것만 모은 글(같으면 버튼을 그대로 둔다)
func _signature(world: Dictionary, c: Node, explore: bool, lists: Dictionary) -> String:
	var parts: Array = [c.get_instance_id(), c.class_id, explore, tab, page, page_size(), selected_key, c.active_set, c.sneaking, c.weapon_sets.get("melee", {}).get("main", ""),
		c.weapon_sets.get("ranged", {}).get("main", ""), UiText.lang]
	for e: Dictionary in _explore_buttons:
		parts.append([e.get("id", ""), e.get("text", ""), e.get("pressed", false), e.get("disabled", false), e.get("tip", "")])
	for pv: Dictionary in Actions.passives(c):
		parts.append([pv["id"], pv["state"]])
	for sec: String in lists.keys():
		parts.append(sec)
		for key: String in lists[sec]:
			var d := Actions.def_of(key)
			var count := -1
			if d.has("item"):
				count = int(c.inventory.get(d["item"], 0))
			elif d.get("resource", "") != "":
				count = c.resource(d["resource"])
			parts.append([key, Actions.unavailable(world, c, key, explore) != "", count])
	return var_to_str(parts)


## 설명 글을 마우스를 올릴 때 만드는 버튼
class TipButton extends Button:
	var tip_fn: Callable

	func _get_tooltip(_at: Vector2) -> String:
		return tip_fn.call() if tip_fn.is_valid() else tooltip_text


func _draw_weapons(c: Node) -> void:
	for ch in weapons_box.get_children():
		ch.queue_free()
	for set_name: String in ["melee", "ranged"]:
		var wid: String = c.weapon_sets.get(set_name, {}).get("main", "")
		var b := Button.new()
		b.custom_minimum_size = Vector2(56, 44)
		b.size_flags_vertical = Control.SIZE_EXPAND_FILL  # 띠 높이를 두 칸이 나눠 채운다(빈 공간 없이 — 2026-12-12)
		b.focus_mode = Control.FOCUS_NONE
		var active: bool = c.active_set == set_name
		b.add_theme_stylebox_override("normal", S.slot(S.BRONZE_DARK, active))
		b.add_theme_stylebox_override("hover", S.slot(S.GOLD_SOFT, active))
		b.add_theme_stylebox_override("pressed", S.slot(S.GOLD_SOFT, true))
		var tr := TextureRect.new()
		tr.texture = load(_weapon_icon(wid, set_name))
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.set_anchors_preset(Control.PRESET_FULL_RECT)
		tr.offset_left = 4
		tr.offset_top = 4
		tr.offset_right = -4
		tr.offset_bottom = -4
		tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tr.material = S.icon_material(not active)
		b.add_child(tr)
		var w: Dictionary = preload("res://scripts/rules/combat.gd").weapon_data(wid)
		b.tooltip_text = "%s: %s" % [UiText.t("set_" + set_name), UiText.name_of(w.get("name", {"ko": "-", "en": "-"}))]
		b.pressed.connect(func() -> void:
			if c.active_set != set_name:
				action_chosen.emit("switch_weapons"))
		weapons_box.add_child(b)


static func _weapon_icon(wid: String, set_name: String) -> String:
	var map := {"longsword": "items/fortress_knight_sword.webp", "shortsword": "items/mithril_sword.webp",
		"dagger": "items/beast_bone_dagger.webp", "mace": "items/beast_bone_mace.webp", "quarterstaff": "items/artene_staff.webp",
		"greatsword": "items/mithril_greatsword.webp", "shortbow": "items/hunting_bow.webp", "longbow": "items/ironwood_bow.webp",
		"light_crossbow": "items/ironwood_crossbow.webp", "javelin": "items/airilje_spear.webp"}
	wid = preload("res://scripts/rules/equipment.gd").base_of(wid)  # 마법 무기는 바탕 무기 그림
	var p: String = "res://assets/" + map.get(wid, "items/hunting_bow.webp" if set_name == "ranged" else "items/fortress_knight_sword.webp")
	return p if ResourceLoader.exists(p) else "res://assets/items/fortress_knight_sword.webp"


func _draw_resources(c: Node, explore: bool) -> void:
	var t: Dictionary = c.turn
	res_marks.have = [explore or int(t.get("action", 0)) > 0, explore or int(t.get("bonus", 0)) > 0, explore or int(t.get("reaction", 0)) > 0]
	res_marks.tooltip_text = "%s · %s · %s" % [UiText.t("res_action"), UiText.t("res_bonus"), UiText.t("res_reaction")]
	res_marks.queue_redraw()
	move_bar.max_value = maxi(c.speed(), 1)
	move_bar.value = c.speed() if explore else int(t.get("movement", 0))
	move_bar.tooltip_text = UiText.t("res_move") % [move_bar.value * 1.5, c.speed() * 1.5]
	var groups: Array = []
	for lv in range(1, 10):
		var r: Dictionary = c.resources.get("spell_slot_%d" % lv, {})
		if r.is_empty() or int(r.get("max", 0)) <= 0:
			continue
		groups.append([lv, int(r["current"]), int(r["max"])])
	slots_label.set_slots(groups)
	_set_blink(c, groups, explore)
	slots_label.tooltip_text = UiText.t("spell_slots_tip") if not groups.is_empty() else ""


func _draw_tabs(world: Dictionary, c: Node, explore: bool, lists: Dictionary) -> void:
	for ch in tabs_row.get_children():
		ch.queue_free()
	slot_keys = []
	_slot_btns = {}
	for id: String in TABS:
		if id == "explore" and not explore:
			continue
		if id == "passives" and Actions.passives(c).is_empty():
			continue
		if not id in ["explore", "all", "passives"] and lists.get(id, []).is_empty():
			continue
		var b := Button.new()
		b.text = UiText.t("tab_" + id) if id != "class" else UiText.name_of(RulesDB.get_entry("class", c.class_id).get("name", {"ko": UiText.t("tab_class"), "en": UiText.t("tab_class")}))
		b.add_theme_font_size_override("font_size", 13)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_stylebox_override("normal", S.pill(id == tab))
		b.add_theme_stylebox_override("hover", S.pill(true))
		b.add_theme_stylebox_override("pressed", S.pill(true))
		b.pressed.connect(func() -> void:
			tab = id
			page = 0
			show_for(_world, _creature, _explore, _explore_buttons))
		tabs_row.add_child(b)


func _draw_sections(world: Dictionary, c: Node, explore: bool, lists: Dictionary) -> void:
	for ch in sections.get_children():
		ch.queue_free()
	if tab == "passives":
		var pg := GridContainer.new()
		pg.columns = 3
		pg.add_theme_constant_override("h_separation", 4)
		pg.add_theme_constant_override("v_separation", 4)
		for pv: Dictionary in Actions.passives(c):
			var b := Button.new()
			b.text = "%s: %s" % [UiText.name_of(pv["name"]), UiText.name_of(pv["state"])]
			b.custom_minimum_size = Vector2(150, SLOT.y - 4)
			b.focus_mode = Control.FOCUS_NONE
			b.add_theme_font_size_override("font_size", 12)
			var on: bool = not (pv["state"]["en"] in ["Off", "Manual"])
			b.add_theme_stylebox_override("normal", S.pill(on))
			b.tooltip_text = UiText.name_of(pv["desc"])
			b.pressed.connect(passive_toggled.emit.bind(pv["id"]))
			pg.add_child(b)
		sections.add_child(pg)
		return
	if tab == "explore":
		var g := GridContainer.new()
		g.columns = 4
		g.add_theme_constant_override("h_separation", 4)
		g.add_theme_constant_override("v_separation", 4)
		for e: Dictionary in _explore_buttons:
			var b := Button.new()
			b.text = e["text"]
			b.custom_minimum_size = Vector2(120, SLOT.y - 4)
			b.focus_mode = Control.FOCUS_NONE
			b.add_theme_font_size_override("font_size", 12)
			b.add_theme_stylebox_override("normal", S.pill(e.get("pressed", false)))
			b.disabled = e.get("disabled", false)
			b.tooltip_text = e.get("tip", "")
			b.pressed.connect(explore_pressed.emit.bind(e["id"]))
			g.add_child(b)
		sections.add_child(g)
		return
	var order: Array = ["common", "class", "spells", "items"] if tab == "all" else [tab]
	var groups: Array = []
	for sec: String in order:
		var keys: Array = lists.get(sec, [])
		if tab == "all" and sec == "items":
			keys = keys.filter(func(k: String) -> bool: return k.begins_with("drink:") or k.begins_with("throw_weapon:"))  # 전체 보기에는 마시기·무기 던지기만
		if not keys.is_empty():
			groups.append([sec, keys])
	# 페이지(2026-12-05, B21): 칸이 화면 폭을 넘으면 나눠 보이고 ◀ ▶로 넘긴다. 숫자키는 보이는 페이지의 칸.
	var per_page := page_size()
	var pages := page_count(groups, per_page)
	page = clampi(page, 0, pages - 1)
	if pages > 1:
		groups = paginate(groups, per_page, page)
	var first := true
	for gr: Array in groups:
		var keys: Array = gr[1]
		if not first:
			var div := ColorRect.new()
			div.color = S.DIVIDER
			div.custom_minimum_size = Vector2(4, SLOT.y * 2 + 3)
			sections.add_child(div)
		first = false
		var g := GridContainer.new()
		g.columns = maxi(1, ceili(keys.size() / 2.0))
		g.add_theme_constant_override("h_separation", 3)
		g.add_theme_constant_override("v_separation", 3)
		for key: String in keys:
			g.add_child(_slot(world, c, key, explore))
		sections.add_child(g)
	if pages > 1:
		var nav := VBoxContainer.new()
		nav.alignment = BoxContainer.ALIGNMENT_CENTER
		for dir: int in [-1, 1]:
			var pb := Button.new()
			pb.text = "▲" if dir < 0 else "▼"
			pb.custom_minimum_size = Vector2(28, SLOT.y - 6)
			pb.focus_mode = Control.FOCUS_NONE
			pb.disabled = (page == 0 and dir < 0) or (page == pages - 1 and dir > 0)
			pb.pressed.connect(func() -> void:
				page += dir
				_built = false
				show_for(_world, _creature, _explore, _explore_buttons))
			nav.add_child(pb)
			if dir < 0:
				var pl := Label.new()
				pl.text = "%d/%d" % [page + 1, pages]
				pl.add_theme_font_size_override("font_size", 11)
				pl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				nav.add_child(pl)
		sections.add_child(nav)


## 한 페이지에 들어갈 칸 수(두 줄) — 화면 폭에서 초상·무기·턴 끝 단추 몫을 뺀다.
func page_size() -> int:
	return page_size_for(get_viewport_rect().size.x if is_inside_tree() else 1280.0)


## 화면 폭 w(늘인 뒤 UI 좌표)에 들어가는 칸 수 — 화면 크기가 바뀌면(아이패드 돌리기·창 크기) 다시 잰다
static func page_size_for(w: float) -> int:
	return maxi(4, int((w - RESERVED_W) / (SLOT.x + 3.0)) * 2)


const RESERVED_W := 560.0


## 페이지 수: 칸 수와 구획 사이 칸막이(구획 하나 = 한 칸 몫)를 센다.
static func page_count(groups: Array, per_page: int) -> int:
	var n := 0
	for gr: Array in groups:
		n += (gr[1] as Array).size()
	return maxi(1, ceili(float(n) / maxf(per_page, 1)))


## 구획 순서를 지킨 채 칸 목록을 페이지로 자른다([[구획, 칸들]...] → 그 페이지 몫).
static func paginate(groups: Array, per_page: int, pg: int) -> Array:
	var start := pg * per_page
	var stop := start + per_page
	var out: Array = []
	var i := 0
	for gr: Array in groups:
		var part: Array = []
		for k: String in gr[1]:
			if i >= start and i < stop:
				part.append(k)
			i += 1
		if not part.is_empty():
			out.append([gr[0], part])
	return out


func _slot(world: Dictionary, c: Node, key: String, explore: bool) -> Control:
	var d := Actions.def_of(key)
	var why := Actions.unavailable(world, c, key, explore)
	var b := TipButton.new()
	if why != "":
		b.set_meta("sfx", "")  # 못 쓰는 칸은 딸깍 대신 battle_scene이 거부음
	b.custom_minimum_size = SLOT
	b.focus_mode = Control.FOCUS_NONE
	slot_keys.append(key)
	if slot_keys.size() <= 10:
		var nl := Label.new()  # BG3: 칸 왼쪽 위 숫자키
		nl.text = str(slot_keys.size() % 10)
		nl.add_theme_font_size_override("font_size", 11)
		nl.add_theme_color_override("font_color", S.TEXT)
		nl.add_theme_color_override("font_outline_color", Color.BLACK)
		nl.add_theme_constant_override("outline_size", 4)
		nl.position = Vector2(3, SLOT.y - 18)  # BG3: 칸 왼쪽 아래 숫자키(오른쪽 아래는 남은 횟수)
		nl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(nl)
	var sel: bool = key == selected_key or (key == "hide" and _explore and _creature != null and _creature.sneaking)  # 탐험 은신 켜짐
	_slot_btns[key] = b
	b.add_theme_stylebox_override("normal", S.slot_off() if why != "" else S.slot(S.BRONZE_DARK, sel))
	b.add_theme_stylebox_override("hover", S.slot_off() if why != "" else S.slot(S.GOLD_SOFT, sel))
	b.add_theme_stylebox_override("pressed", S.slot_off() if why != "" else S.slot_pressed())
	b.add_theme_stylebox_override("disabled", S.slot_off())
	var icon := _icon_for(key, d, why != "")
	icon.set_anchors_preset(Control.PRESET_FULL_RECT)
	icon.offset_left = 3
	icon.offset_top = 3
	icon.offset_right = -3
	icon.offset_bottom = -3
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(icon)
	# 비용 표시(왼쪽 위 작은 점 — 행동 초록·보너스 주황·반응 보라)
	var dot := CostDot.new()
	dot.color = S.cost_color(str(d.get("cost", "action")))
	dot.position = Vector2(3, 3)
	dot.size = Vector2(8, 8)
	dot.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(dot)
	var count := -1
	if d.has("item"):
		count = int(c.inventory.get(d["item"], 0))
	elif d.get("resource", "") != "":
		count = c.resource(d["resource"])
	if count >= 0:
		var cl := Label.new()
		cl.text = str(count)
		cl.add_theme_font_size_override("font_size", 12)
		cl.add_theme_color_override("font_color", S.TEXT)
		cl.add_theme_color_override("font_outline_color", Color.BLACK)
		cl.add_theme_constant_override("outline_size", 4)
		cl.position = Vector2(SLOT.x - 13, SLOT.y - 19)
		cl.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.add_child(cl)
	b.tip_fn = func() -> String: return ActionInfo.tooltip(world, c, key, explore) if is_instance_valid(c) else ""
	b.tooltip_text = " "  # 자리만(실제 글은 _get_tooltip)
	b.pressed.connect(func() -> void: action_chosen.emit(key))
	return b


## 못 쓰는 행동을 눌렀다: 그 칸을 좌우로 짧게 흔든다(검토 2026-12-06 P1-3). 칸 안 내용(아이콘·숫자)만 움직여 막대 배치는 그대로.
func shake(key: String) -> void:
	var b: Control = _slot_btns.get(key)
	if b == null or not is_instance_valid(b):
		return
	var base := {}
	for ch in b.get_children():
		if ch is Control:
			base[ch] = (ch as Control).position.x
	var move := func(v: float) -> void:
		for ch: Control in base:
			if is_instance_valid(ch):
				ch.position.x = float(base[ch]) + v
	var tw := b.create_tween()
	var prev := 0.0
	for dx: float in [5.0, -5.0, 4.0, -3.0, 2.0, 0.0]:
		tw.tween_method(move, prev, dx, 0.035)
		prev = dx


## 행동 아이콘: 그림이 있으면 차분하게 바꾼 그림, 주문은 학파 색 원 + 첫 글자.
func _icon_for(key: String, d: Dictionary, dim: bool) -> Control:
	if ActionIcons.has_icon(key):
		var ic: Control = ActionIcons.new()
		ic.kind = key
		ic.dim = dim
		return ic
	var path: String = d.get("icon", "")
	if path != "" and ResourceLoader.exists(path):
		var tr := TextureRect.new()
		tr.texture = load(path)
		tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		tr.material = S.icon_material(dim)
		return tr
	var g := Glyph.new()
	var sp: Dictionary = d.get("spell", {})
	g.color = S.school_deep(str(sp.get("school", "")))
	if dim:
		g.color = g.color.darkened(0.5)
	g.text = UiText.name_of(d.get("name", {})).left(1)
	g.level = int(sp.get("level", -1))
	return g


## 행동을 고르면 그 행동이 쓸 자원(행동·보너스·반응 표시와 쓸 주문 슬롯)이 깜박인다(검토 P2-8).
## 올려 쓰기(BG3): 레벨 주문을 고른 채 슬롯 레벨을 누르면 그 레벨로 시전(Spellcasting.with_pick). 주문 레벨을 누르면 되돌림.
func _pick_slot(lv: int) -> void:
	if _creature == null or not selected_key.begins_with("spell:"):
		return
	var sid := selected_key.trim_prefix("spell:")
	var base := int(RulesDB.get_entry("spell", sid).get("level", 0))
	if base <= 0 or lv < base or (_creature.resource("spell_slot_%d" % lv) <= 0 and _creature.resource("pact_slot_%d" % lv) <= 0):
		Sfx.play("ui_denied")
		return
	if lv == base:
		_creature.remove_meta("slot_pick")
	else:
		_creature.set_meta("slot_pick", {"spell": sid, "level": lv})
	Sfx.play("ui_click")
	_draw_resources(_creature, _explore)


func _set_blink(_c: Node, groups: Array, explore: bool) -> void:
	var bi := -1
	var bl := -1
	if selected_key != "" and not explore:
		var d := Actions.def_of(selected_key)
		bi = ["action", "bonus", "reaction"].find(str(d.get("cost", "")))
		var lv := int(d.get("spell", {}).get("level", 0))
		var pick: Dictionary = _c.get_meta("slot_pick", {})
		if lv > 0 and selected_key == "spell:" + str(pick.get("spell", "")):
			lv = maxi(lv, int(pick.get("level", 0)))  # 올려 쓰기로 고른 레벨
		if lv > 0:
			for gr: Array in groups:  # 쓸 슬롯 = 남은 것 중 그 레벨 이상 가장 낮은 것
				if int(gr[0]) >= lv and int(gr[1]) > 0:
					bl = int(gr[0])
					break
	res_marks.set_blink(bi)
	slots_label.set_blink(bl)


## 주문 아이콘(그림이 없어서): 어두운 원 + 학파 색 + 금빛 테 + 첫 글자.
class Glyph extends Control:
	var color := Color.GRAY
	var text := ""
	var level := -1

	func _draw() -> void:
		var c := size / 2.0
		var r := minf(size.x, size.y) / 2.0 - 1
		draw_circle(c, r, Color(0.06, 0.05, 0.045))
		draw_circle(c, r - 3, color)
		draw_arc(c, r - 3, 0, TAU, 40, Color(S.GOLD_SOFT, 0.7), 1.2, true)
		draw_string(S.title_font(), Vector2(0, c.y + 7), text, HORIZONTAL_ALIGNMENT_CENTER, size.x, 19, Color(0.95, 0.9, 0.8))
		if level > 0:
			draw_string(ThemeDB.fallback_font, Vector2(size.x - 11, 11), str(level), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, S.GOLD)


## 비용 점: 미리 그린 점 그림 한 장(렉 줄이기 5차 — 원 다각형 둘이 그리기 호출 둘이었다). 흰 점에 색을 곱하고 검은 테는 그림에 있음.
class CostDot extends Control:
	var color := Color.GRAY
	static var _tex: Texture2D

	static func dot_tex() -> Texture2D:
		if _tex == null:
			var n := 32  # 8px 칸의 4배로 그려 매끈하게
			var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
			var c := Vector2(n, n) * 0.5
			for y in n:
				for x in n:
					var d := Vector2(x + 0.5, y + 0.5).distance_to(c) / 4.0  # 8px 칸 단위 거리
					var a_out := clampf(3.5 - d + 0.5, 0.0, 1.0) * 0.7
					var a_in := clampf(2.6 - d + 0.5, 0.0, 1.0)
					var col := Color(0, 0, 0, a_out).blend(Color(1, 1, 1, a_in))
					img.set_pixel(x, y, col)
			_tex = ImageTexture.create_from_image(img)
		return _tex

	func _draw() -> void:
		draw_texture_rect(dot_tex(), Rect2((size - Vector2(8, 8)) * 0.5, Vector2(8, 8)), false, color)


## 주문 슬롯(BG3, 2026-12-13 사용자): 레벨마다 로마 숫자 + 회색 네모 칸 하나, 그 안에 슬롯 수만큼 작은 파란 네모(두 줄).
## 남은 슬롯은 밝은 파랑, 쓴 슬롯은 어두운 빈 네모. 고른 주문이 쓸 슬롯은 깜빡.
class SpellSlotPips extends Control:
	const ROMAN := ["", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"]
	const PIP := 7.0
	const GAP := 2.0
	const PAD := 4.0
	const NUM_W := 28.0
	const GROUP_GAP := 8.0
	const BOX_H := PAD * 2.0 + PIP * 2.0 + GAP
	const FULL := Color(0.33, 0.55, 0.92)
	const EDGE := Color(0.62, 0.8, 1.0)
	const USED := Color(0.1, 0.11, 0.14)
	const BOX_BG := Color(0.2, 0.2, 0.22)
	const BOX_EDGE := Color(0.46, 0.46, 0.5)
	signal level_pressed(lv: int)
	var groups: Array = []  # [레벨, 남음, 최대]
	var blink_level := -1

	## 슬롯 n개를 두 줄로(1개면 한 줄) — 열 수
	static func cols(n: int) -> int:
		return n if n <= 1 else ceili(n / 2.0)

	static func box_w(n: int) -> float:
		return PAD * 2.0 + cols(n) * PIP + maxf(cols(n) - 1, 0) * GAP

	func _gui_input(e: InputEvent) -> void:
		if not (e is InputEventMouseButton and e.pressed and e.button_index == MOUSE_BUTTON_LEFT):
			return
		var x := 0.0
		for gr: Array in groups:
			var w := NUM_W + box_w(int(gr[2]))
			if e.position.x >= x and e.position.x < x + w + GROUP_GAP * 0.5:
				level_pressed.emit(int(gr[0]))
				accept_event()
				return
			x += w + GROUP_GAP

	func set_blink(lv: int) -> void:
		if lv != blink_level:
			blink_level = lv
			set_process(lv > 0)
			queue_redraw()

	func _ready() -> void:
		set_process(false)

	func _process(_d: float) -> void:
		queue_redraw()

	func set_slots(g: Array) -> void:
		groups = g
		var w := 0.0
		for gr: Array in groups:
			w += NUM_W + box_w(int(gr[2])) + GROUP_GAP
		custom_minimum_size = Vector2(maxf(w - GROUP_GAP, 0.0), BOX_H + 2.0)
		visible = not groups.is_empty()
		queue_redraw()

	func _draw() -> void:
		var x := 0.0
		var cy := size.y / 2.0
		for gr: Array in groups:
			var n := int(gr[2])
			draw_string(S.title_font(), Vector2(x, cy + 6), ROMAN[int(gr[0])], HORIZONTAL_ALIGNMENT_RIGHT, NUM_W - 4, 15, S.GOLD)
			x += NUM_W
			var box := Rect2(x, cy - BOX_H / 2.0, box_w(n), BOX_H)
			var sb := StyleBoxFlat.new()
			sb.bg_color = BOX_BG
			sb.border_color = BOX_EDGE
			sb.set_border_width_all(1)
			sb.set_corner_radius_all(3)
			draw_style_box(sb, box)
			var nc := cols(n)
			var rows := 1 if n <= 1 else 2
			var top := cy - (rows * PIP + (rows - 1) * GAP) / 2.0
			for i in n:
				var r := Rect2(x + PAD + (i % nc) * (PIP + GAP), top + (i / nc) * (PIP + GAP), PIP, PIP)
				if i < int(gr[1]):
					var full := FULL
					if int(gr[0]) == blink_level and i == int(gr[1]) - 1:  # 쓸 슬롯(맨 끝 남은 것)
						full = FULL.lerp(Color(0.85, 0.93, 1.0), (0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * TAU / 0.9)))
					draw_rect(r, full)
					draw_rect(Rect2(r.position, Vector2(PIP, 2)), EDGE)  # 윗면 밝게
				else:
					draw_rect(r, USED)
					draw_rect(r, Color(FULL, 0.45), false, 1.0)
			x += box_w(n) + GROUP_GAP


## 턴 자원 표시: 행동 ●(초록) · 보너스 ▲(주황) · 반응 ◆(보라). 쓴 것은 어둡게.
class ResourceMarks extends Control:
	var have := [true, true, true]
	var blink := -1  # 고른 행동이 쓸 자원(0 행동·1 보너스·2 반응)

	func set_blink(i: int) -> void:
		if i != blink:
			blink = i
			set_process(i >= 0)
			queue_redraw()

	func _ready() -> void:
		set_process(false)

	func _process(_d: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var cols := [S.ACTION, S.BONUS, S.REACTION]
		for i in 3:
			var c := Vector2(18 + i * 36, size.y / 2)
			var col: Color = cols[i] if have[i] else Color(0.22, 0.2, 0.18)
			var ring := S.GOLD_SOFT if have[i] else S.BRONZE_DARK
			if i == blink and have[i]:
				var k := (0.5 + 0.5 * sin(Time.get_ticks_msec() / 1000.0 * TAU / 0.9))
				col = col.lerp(Color(1, 1, 0.9), k * 0.55)
				draw_circle(c, 15, Color(cols[i], 0.25 * k))
				ring = S.GOLD.lerp(Color.WHITE, k * 0.5)
			draw_circle(c, 12, Color(0.05, 0.04, 0.035))
			draw_arc(c, 12, 0, TAU, 32, ring, 1.2, true)
			match i:
				0:
					draw_circle(c, 6.5, col)
				1:
					draw_colored_polygon(PackedVector2Array([c + Vector2(0, -7), c + Vector2(7, 5.5), c + Vector2(-7, 5.5)]), col)
				2:
					draw_colored_polygon(PackedVector2Array([c + Vector2(0, -7.5), c + Vector2(6, 0), c + Vector2(0, 7.5), c + Vector2(-6, 0)]), col)


## 원 버튼 안 그림: 모래시계(턴 종료)·눈(은신)·모닥불(캠프).
class RoundGlyph extends Control:
	var kind := "hourglass"

	func _draw() -> void:
		var c := size / 2.0
		var k := minf(size.x, size.y) / 100.0
		var col := S.GOLD
		match kind:
			"hourglass":
				draw_arc(c, 40 * k, 0, TAU, 48, Color(S.BRONZE, 0.8), 2.0, true)
				var top := PackedVector2Array([c + Vector2(-14, -22) * k, c + Vector2(14, -22) * k, c + Vector2(0, 0)])
				var bot := PackedVector2Array([c + Vector2(0, 0), c + Vector2(14, 22) * k, c + Vector2(-14, 22) * k])
				draw_colored_polygon(top, Color(col, 0.25))
				draw_colored_polygon(bot, Color(col, 0.6))
				draw_polyline(top + PackedVector2Array([top[0]]), col, 2.0, true)
				draw_polyline(bot + PackedVector2Array([bot[0]]), col, 2.0, true)
				draw_line(c + Vector2(-18, -24) * k, c + Vector2(18, -24) * k, col, 3.0, true)
				draw_line(c + Vector2(-18, 24) * k, c + Vector2(18, 24) * k, col, 3.0, true)
			"eye", "eye_open":
				var w := 26 * k
				var pts := PackedVector2Array()
				for i in 17:
					var tt := i / 16.0
					pts.append(c + Vector2(lerpf(-w, w, tt), -sin(tt * PI) * 13 * k))
				for i in 17:
					var tt := 1.0 - i / 16.0
					pts.append(c + Vector2(lerpf(-w, w, tt), sin(tt * PI) * 13 * k))
				draw_polyline(pts, col, 2.0, true)
				draw_circle(c, 7 * k, col if kind == "eye_open" else Color(col, 0.35))
				if kind == "eye":
					draw_line(c + Vector2(-w, 14 * k), c + Vector2(w, -14 * k), Color(col, 0.8), 2.0, true)
			"camp":  # 큰 버튼(칸 틀 높이)에서는 모래시계와 비슷한 크기로(k가 크면 1.3배까지만)
				var kc := k * (2.0 if k < 0.7 else 1.3)
				draw_colored_polygon(PackedVector2Array([c + Vector2(0, -16) * kc, c + Vector2(9, 8) * kc, c + Vector2(-9, 8) * kc]), Color(S.BONUS, 0.9))
				draw_line(c + Vector2(-12, 10) * kc, c + Vector2(12, 14) * kc, S.BRONZE, 3.0, true)
				draw_line(c + Vector2(12, 10) * kc, c + Vector2(-12, 14) * kc, S.BRONZE, 3.0, true)
