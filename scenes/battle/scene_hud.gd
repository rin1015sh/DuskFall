extends RefCounted
## 화면 UI 짓기·파티 초상 카드·레벨 업 표·창 열고 닫기·탐험 탭 버튼.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const ActorView := preload("res://scenes/battle/actor_view.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const NotifyFeed := preload("res://scenes/ui/notify_feed.gd")
const DialogPages := preload("res://scenes/battle/dialog_pages.gd")
const NarrationBox := preload("res://scenes/ui/narration_box.gd")
const InitiativeIntro := preload("res://scenes/ui/initiative_intro.gd")
const LevelUpWindow := preload("res://scenes/ui/level_up_window.gd")
const MenuDock := preload("res://scenes/ui/menu_dock.gd")
const ScreenFade := preload("res://scenes/ui/screen_fade.gd")
const HpBar := preload("res://scenes/ui/hp_bar.gd")
const TurnOrderBar := preload("res://scenes/ui/turn_order_bar.gd")
const DefeatScreen := preload("res://scenes/ui/defeat_screen.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const SaveWindow := preload("res://scenes/ui/save_window.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Hotbar := preload("res://scenes/ui/hotbar.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const CharacterSheet := preload("res://scenes/ui/character_sheet.gd")
const SpellbookWindow := preload("res://scenes/ui/spellbook_window.gd")
const Minimap := preload("res://scenes/ui/minimap.gd")
const JournalWindow := preload("res://scenes/ui/journal_window.gd")
const MapWindow := preload("res://scenes/ui/map_window.gd")
const BossBar := preload("res://scenes/ui/boss_bar.gd")
const StatusIcons := preload("res://scenes/ui/status_icons.gd")
const LevelArrow := preload("res://scenes/battle/level_arrow.gd")

var s: BattleScene
var narration: NarrationBox
var info_ghost: Control  # 설명 카드 오른쪽 위 흐린 큰 그림
var _peek := ""
var _peek_who: Node
var _peek_n := 0


func _init(scene: BattleScene) -> void:
	s = scene


func _build_info_card(parent: Control) -> void:
	s.info_card = PanelContainer.new()
	s.info_card.add_theme_stylebox_override("panel", S.panel(12, S.BRONZE, S.BG, 2))
	# 왼쪽 아래(단축 막대 위) — 가운데 두면 근접 범위·둘레 칸을 가린다(2026-12-28)
	s.info_card.anchor_top = 1.0
	s.info_card.anchor_bottom = 1.0
	s.info_card.grow_vertical = Control.GROW_DIRECTION_BEGIN
	s.info_card.offset_left = 8
	s.info_card.offset_bottom = -160
	s.info_card.custom_minimum_size = Vector2(380, 0)
	s.info_card.clip_contents = true
	s.info_card.set_meta("inspect_card", true)  # 살펴보기 단추 자리
	s.info_card.visible = false
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	s.info_card.add_child(row)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 2)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(col)
	var head := HBoxContainer.new()
	col.add_child(head)
	s.info_title = S.title("", 18)
	s.info_title.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(s.info_title)
	info_ghost = preload("res://scenes/ui/skill_ghost.gd").make("", 128.0)
	head.add_child(info_ghost)
	s.info_body = load("res://scenes/ui/term_text.gd").make("", 13, S.TEXT, 360)
	col.add_child(s.info_body)
	s.info_hint = Label.new()
	s.info_hint.add_theme_font_size_override("font_size", 12)
	s.info_hint.add_theme_color_override("font_color", S.GOLD_SOFT)
	col.add_child(s.info_hint)
	var x := Button.new()
	x.text = "×"
	x.focus_mode = Control.FOCUS_NONE
	x.custom_minimum_size = Vector2(40, 40)
	x.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	x.pressed.connect(func() -> void:
		peek("")
		s._cancel_mode())
	row.add_child(x)
	parent.add_child(s.info_card)


## 대상을 고르지 않는 스킬(바로 쓰임·켜고 끄기·지금 못 씀)을 눌렀을 때: 설명 카드를 잠깐 보인다(""이면 닫기).
func peek(key: String) -> void:
	_peek = key
	_peek_who = s.selected
	_peek_n += 1
	_update_info_card()
	if key == "":
		return
	var n := _peek_n
	await s.get_tree().create_timer(5.0).timeout
	while n == _peek_n and s.info_card.visible and (s.info_card.get_global_rect().has_point(s.info_card.get_global_mouse_position()) or TermInspect.active):
		await s.get_tree().create_timer(1.0).timeout  # 읽는 중이면 기다린다
	if n == _peek_n:
		peek("")


## 고른 행동이 있으면 설명 카드를 채워 보인다(대상 고르는 동안 계속).
func _update_info_card() -> void:
	if s.info_card == null:
		return
	var key: String = s.hotbar.selected_key if s.hotbar != null else ""
	var peeking := key == "" and _peek != "" and _peek_who == s.selected
	if peeking:
		key = _peek
	if key == "" or s.selected == null:
		s.info_card.visible = false
		return
	var i := ActionInfo.describe(s.world, s.selected, key, s.exploring)
	s.info_title.text = i["title"]
	info_ghost.key = key
	var lines: PackedStringArray = [i["meta"]]
	for k: String in ["dice", "desc"]:
		if i[k] != "":
			lines.append(i[k])
	if i["why"] != "":
		lines.append("— " + i["why"])
	s.info_body.show_text("\n".join(lines))
	s.info_hint.visible = not peeking
	s.info_hint.text = UiText.t("info_tap_again") if s.armed_self == key else UiText.t("info_pick_target")
	s.info_card.visible = true
	s.info_card.reset_size()  # 짧은 글로 바뀌면 높이도 줄인다(아래 변은 그대로)
	s.info_card.offset_bottom = -160
	s.info_card.offset_top = -160 - s.info_card.size.y


func _build_ui() -> void:
	s.ui = CanvasLayer.new()
	s.add_child(s.ui)
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = S.theme()
	s.ui.add_child(root)
	preload("res://scenes/ui/ui_motion.gd").watch(root)
	# 위: 라운드와 턴 순서 막대
	var top := HBoxContainer.new()
	top.set_anchors_preset(Control.PRESET_CENTER_TOP)
	top.position = Vector2(-300, 8)
	top.add_theme_constant_override("separation", 6)
	root.add_child(top)
	s.round_label = S.title("", 18)
	s.round_label.add_theme_color_override("font_outline_color", Color.BLACK)
	s.round_label.add_theme_constant_override("outline_size", 5)
	top.add_child(s.round_label)
	s.order_box = HBoxContainer.new()
	s.order_box.add_theme_constant_override("separation", 4)
	top.add_child(s.order_box)
	# 왼쪽: 파티 초상
	s.party_box = VBoxContainer.new()
	s.party_box.position = Vector2(12, 90)
	s.party_box.add_theme_constant_override("separation", 8)
	root.add_child(s.party_box)
	# 오른쪽 아래: 메뉴 아이콘 칸(BG3 배치 — 캐릭터·주문·일지·기록, 세로 한 줄이라 좁은 화면에서도 단축 막대와 겹치지 않는다)
	var dock := VBoxContainer.new()
	dock.anchor_left = 1.0
	dock.anchor_right = 1.0
	dock.anchor_top = 1.0
	dock.anchor_bottom = 1.0
	dock.offset_left = -54
	dock.offset_right = -14
	dock.offset_bottom = -6  # 단축 막대(bottom.offset_bottom)와 같은 아랫선
	dock.grow_vertical = Control.GROW_DIRECTION_BEGIN
	dock.add_theme_constant_override("separation", 6)
	root.add_child(dock)
	s.map_win = MapWindow.attach(s)
	for spec: Array in [["bag", UiText.t("character") + " (I)", _toggle_sheet], ["book", UiText.t("spells_window") + " (K)", _toggle_spellbook],
			["scroll", UiText.t("journal") + " (J)", _toggle_journal], ["map", MapWindow.t("title") + " (M)", s.map_win.toggle]]:
		var mb := MenuDock.button(spec[0], spec[1])
		mb.pressed.connect(spec[2])
		dock.add_child(mb)
	# 오른쪽 위: 미니맵
	s.minimap = Minimap.new()
	s.minimap.anchor_left = 1.0
	s.minimap.anchor_right = 1.0
	s.minimap.offset_left = -200
	s.minimap.offset_top = 8
	s.minimap.offset_right = -10
	s.minimap.offset_bottom = 198
	s.minimap.grid = s.world["grid"]
	root.add_child(s.minimap)
	# 미니맵 아래: 켜고 끄는 보기 버튼(터치·iPad — H 모든 HP, G 물체 강조)
	var vbox := HBoxContainer.new()
	vbox.anchor_left = 1.0
	vbox.anchor_right = 1.0
	vbox.offset_left = -200  # 둥근 아이콘 셋(HP·턴제·강조) — 미니맵 아래 가운데
	vbox.offset_right = -10
	vbox.offset_top = 200
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	vbox.add_theme_constant_override("separation", 6)
	root.add_child(vbox)
	s.hp_btn = MenuDock.button("heart", UiText.t("toggle_hp"), 34, false, true)
	s.hp_btn.pressed.connect(func() -> void:
		ActorView.reveal_hp = s.hp_btn.button_pressed
		s._refresh())
	vbox.add_child(s.hp_btn)
	s.turn_btn = MenuDock.button("turn", UiText.t("toggle_turn"), 34, false, true)
	s.turn_btn.pressed.connect(func() -> void:
		s.turn_btn.button_pressed = s.manual_on  # 실제 상태는 _toggle_turn_mode가 정한다
		s.turn_ctl._toggle_turn_mode())
	vbox.add_child(s.turn_btn)
	s.hl_btn = MenuDock.button("eye", UiText.t("toggle_highlight"), 34, false, true)
	s.hl_btn.pressed.connect(func() -> void:
		s.alt_highlight = s.hl_btn.button_pressed
		s.highlights.queue_redraw())
	vbox.add_child(s.hl_btn)
	var bottom := VBoxContainer.new()  # 아래: 단축 막대(BG3 구조 — scenes/ui/hotbar.gd)
	bottom.anchor_left = 0.5
	bottom.anchor_right = 0.5
	bottom.anchor_top = 1.0
	bottom.anchor_bottom = 1.0
	bottom.grow_horizontal = Control.GROW_DIRECTION_BOTH
	bottom.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bottom.offset_bottom = -6
	root.add_child(bottom)
	_build_info_card(root)
	s.status_label = Label.new()
	s.status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	s.status_label.add_theme_font_size_override("font_size", 13)
	s.status_label.add_theme_color_override("font_outline_color", Color.BLACK)
	s.status_label.add_theme_constant_override("outline_size", 4)
	bottom.add_child(s.status_label)
	s.cast_now_btn = Button.new()
	s.cast_now_btn.text = UiText.t("cast_now")
	s.cast_now_btn.visible = false
	s.cast_now_btn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	s.cast_now_btn.pressed.connect(s.turn_ctl._cast_picked)
	bottom.add_child(s.cast_now_btn)
	s.action_box = HBoxContainer.new()
	s.hotbar = Hotbar.new()
	bottom.add_child(s.hotbar)
	s.hotbar.action_chosen.connect(s.act_ui._on_action)
	s.hotbar.end_turn_pressed.connect(s.turn_ctl._end_turn)
	s.hotbar.explore_pressed.connect(_on_explore_button)
	s.hotbar.passive_toggled.connect(func(id: String) -> void:
		if s.selected != null:
			Actions.toggle_passive(s.selected, id)
			s._refresh())
	# 위 가운데: 대상 정보 막대(BG3 — 이름·레벨·HP·상태·유리/불리 칩)
	s.target_panel = PanelContainer.new()
	s.target_panel.set_anchors_preset(Control.PRESET_CENTER_TOP)
	s.target_panel.position = Vector2(-210, 86)
	s.target_panel.custom_minimum_size = Vector2(420, 0)
	s.target_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tps := S.panel(10, S.BRONZE_DARK, Color(S.BG_DEEP, 0.72), 1)
	tps.set_content_margin_all(6)
	s.target_panel.add_theme_stylebox_override("panel", tps)
	var tpv := VBoxContainer.new()
	tpv.add_theme_constant_override("separation", 4)
	tpv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.target_panel.add_child(tpv)
	s.tp_name = S.title("", 20)
	s.tp_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	s.tp_name.add_theme_color_override("font_outline_color", Color.BLACK)
	s.tp_name.add_theme_constant_override("outline_size", 5)
	s.tp_name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var name_row := HBoxContainer.new()
	name_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	name_row.add_child(s.tp_name)
	# 조사(BG3 Examine — 판정 없이 능력치·저항·면역·상태 전부): 대상 막대가 떠 있는 동안 누른다(터치: 첫 탭 = 대상 막대)
	s.tp_examine = Button.new()
	s.tp_examine.text = UiText.t("examine_btn")
	s.tp_examine.focus_mode = Control.FOCUS_NONE
	s.tp_examine.pressed.connect(func() -> void:
		if s._tp_creature != null and is_instance_valid(s._tp_creature):
			s.dialog_ui._open_examine(s._tp_creature))
	name_row.add_child(s.tp_examine)
	tpv.add_child(name_row)
	var bar_box := Control.new()
	bar_box.custom_minimum_size = Vector2(400, 18)
	bar_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tpv.add_child(bar_box)
	s.tp_bar = HpBar.new()
	s.tp_bar.custom_minimum_size = Vector2(400, 18)
	s.tp_bar.size = Vector2(400, 18)
	bar_box.add_child(s.tp_bar)
	s.tp_hp = Label.new()
	s.tp_hp.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	s.tp_hp.size = Vector2(400, 18)
	s.tp_hp.add_theme_font_size_override("font_size", 13)
	s.tp_hp.add_theme_color_override("font_outline_color", Color.BLACK)
	s.tp_hp.add_theme_constant_override("outline_size", 4)
	bar_box.add_child(s.tp_hp)
	s.tp_conds = HBoxContainer.new()
	s.tp_conds.alignment = BoxContainer.ALIGNMENT_CENTER
	s.tp_conds.add_theme_constant_override("separation", 4)
	tpv.add_child(s.tp_conds)
	s.target_panel.visible = false
	root.add_child(s.target_panel)
	# 커서 옆 확률(BG3 — 노리는 대상 위 큰 %)
	s.hit_label = S.title("", 26)
	s.hit_label.add_theme_color_override("font_color", S.TEXT)
	s.hit_label.add_theme_color_override("font_outline_color", Color.BLACK)
	s.hit_label.add_theme_constant_override("outline_size", 6)
	s.hit_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.hit_label.visible = false
	root.add_child(s.hit_label)
	s.hit_sub = Label.new()
	s.hit_sub.text = UiText.t("line_blocked")
	s.hit_sub.add_theme_font_size_override("font_size", 13)
	s.hit_sub.add_theme_color_override("font_color", S.WARN)
	s.hit_sub.add_theme_color_override("font_outline_color", Color.BLACK)
	s.hit_sub.add_theme_constant_override("outline_size", 4)
	s.hit_sub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.hit_sub.visible = false
	root.add_child(s.hit_sub)
	# 칸 옆 정보 하나(검토 P2-13): 유리·불리·보정·경고 칩 + 확률·피해 글. 대상 판(위)은 이름·HP·상태만.
	s.tooltip = PanelContainer.new()
	var tipv := VBoxContainer.new()
	tipv.add_theme_constant_override("separation", 4)
	tipv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.tooltip.add_child(tipv)
	s.tp_chips = HBoxContainer.new()
	s.tp_chips.add_theme_constant_override("separation", 4)
	s.tp_chips.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tipv.add_child(s.tp_chips)
	s.tooltip_label = Label.new()
	tipv.add_child(s.tooltip_label)
	s.tooltip.visible = false
	s.tooltip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(s.tooltip)
	s.info_panel = PanelContainer.new()
	s.info_panel.anchor_left = 1.0
	s.info_panel.anchor_right = 1.0
	s.info_panel.offset_left = -330
	s.info_panel.offset_top = 430
	s.info_label = Label.new()
	s.info_panel.add_child(s.info_label)
	s.info_panel.visible = false
	root.add_child(s.info_panel)
	s.dialog_ui.plate_win = preload("res://scenes/ui/plate_view.gd").new()  # 일러스트: 다른 화면은 덮고 대화창보다는 뒤
	root.add_child(s.dialog_ui.plate_win)
	s.dlg_panel = PanelContainer.new()
	s.dlg_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	s.dlg_panel.position = Vector2(-380, -330)  # 글이 정해지면 scene_dialog._fit_options가 아래에 붙인다
	s.dlg_panel.custom_minimum_size = Vector2(760, 110)
	var dsb := S.panel(18, S.BRONZE, S.BG_DEEP, 2)
	dsb.set_content_margin_all(16)
	s.dlg_panel.add_theme_stylebox_override("panel", dsb)
	var dv := VBoxContainer.new()
	s.dlg_panel.add_child(dv)
	s.dialog_ui.pages = DialogPages.new(s)
	s.dialog_ui.pages.setup(dv, root)  # 글 자리·튀어나온 초상·이름판·위쪽 서술·편지(dialog_pages.gd)
	s.dlg_panel.add_child(s.dialog_ui.pages)
	s.dialog_ui.plate_win.cover = [s.dlg_panel, s.dialog_ui.pages.caption]
	s.dialog_ui.pages.opened.connect(s.dialog_ui._draw_options)
	var sp_row := HBoxContainer.new()
	sp_row.add_theme_constant_override("separation", 6)
	dv.add_child(sp_row)
	s.dlg_me = TextureRect.new()
	s.dlg_me.custom_minimum_size = Vector2(32, 32)
	s.dlg_me.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	s.dlg_me.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	S.crisp(s.dlg_me)
	sp_row.add_child(s.dlg_me)
	s.dlg_me_name = Label.new()
	s.dlg_me_name.add_theme_color_override("font_color", S.TEXT_DIM)
	s.dlg_me_name.add_theme_font_size_override("font_size", 13)
	s.dlg_me_name.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	sp_row.add_child(s.dlg_me_name)
	s.dlg_options = VBoxContainer.new()
	s.dlg_options.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var osc := ScrollContainer.new()  # 선택지가 길면 여기만 굴러간다(scene_dialog._fit_options)
	osc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	osc.add_child(s.dlg_options)
	dv.add_child(osc)
	s.dlg_use_insp = CheckBox.new()
	s.dlg_use_insp.visible = false  # 영감 재굴림은 판정 창에서 고른다
	dv.add_child(s.dlg_use_insp)
	s.dlg_panel.visible = false
	root.add_child(s.dlg_panel)
	s.sheet = CharacterSheet.new()
	s.sheet.changed.connect(s._refresh)
	s.sheet.select_requested.connect(func(c: Node) -> void:
		if s.exploring and not c.dead:
			s._select(c))  # 탐험 중이면 고른 캐릭터도 바꾼다(BG3), 전투 중에는 보기만
	s.sheet.spellbook_requested.connect(func(c: Node) -> void:
		s.sheet.visible = false
		s.spellbook.show_for(s.world, c if c != null else s.selected))  # 위 탭 '주문서'
	root.add_child(s.sheet)
	s.spellbook = SpellbookWindow.new()
	s.spellbook.changed.connect(s._refresh)
	root.add_child(s.spellbook)
	narration = NarrationBox.new()
	narration.hold = s.dlg_panel
	narration.letter = s.dialog_ui.pages.letter
	root.add_child(narration)
	root.add_child(s.dialog_ui.pages.letter)  # 양피지는 대화창·나레이터 상자 위에
	EventBus.on_narrate.connect(narration.hear)
	var tutor: Control = preload("res://scenes/ui/tutor_card.gd").new()  # 배움 카드
	tutor.name = "tutor_card"
	tutor.set("scene", s)
	root.add_child(tutor)
	s.notify = NotifyFeed.new()
	root.add_child(s.notify)
	s.notify.blocked = func() -> bool:
		for w: Variant in [s.sheet, s.spellbook, s.level_win, s.map_win, s.save_win]:
			if w != null and (w as CanvasItem).visible:
				return true
		return false
	s.defeat_win = DefeatScreen.new()
	s.defeat_win.load_pressed.connect(s.flow._defeat_load)
	s.defeat_win.restart_pressed.connect(func() -> void: s.get_tree().reload_current_scene())
	root.add_child(s.defeat_win)
	s.save_win = SaveWindow.new()
	s.save_win.save_to.connect(s.flow._save)
	s.save_win.load_from.connect(s.flow._load)
	s.save_win.load_snap.connect(s.flow._load_snap)
	root.add_child(s.save_win)
	s.fade = ScreenFade.new()
	s.add_child(s.fade)
	if s.flow._use_fade():
		s.fade.cover_now()  # 첫 화면이 그려지기 전에 덮고 _ready 끝에서 지역 이름과 함께 걷어 낸다
	s.banner = S.title("", 44)
	s.banner.set_anchors_preset(Control.PRESET_TOP_WIDE)  # 화면 폭 전체에서 가운데 정렬(글자 폭만큼 오른쪽으로 밀려 있었다, 2027-01-02)
	s.banner.offset_top = InitiativeIntro.TOP - 6
	s.banner.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	s.banner.mouse_filter = Control.MOUSE_FILTER_IGNORE
	s.banner.add_theme_color_override("font_outline_color", Color.BLACK)
	s.banner.add_theme_constant_override("outline_size", 8)
	s.banner.visible = false
	root.add_child(s.banner)
	s.init_intro = InitiativeIntro.new()
	root.add_child(s.init_intro)
	s.init_intro.busy = func() -> bool: return s.reaction_prompt != null and s.reaction_prompt.visible
	s.boss_bar = BossBar.new()
	s.boss_bar.set_anchors_preset(Control.PRESET_CENTER_TOP)
	s.boss_bar.position = Vector2(-BossBar.W / 2.0, 80)
	root.add_child(s.boss_bar)
	s.debug_panel = load("res://scenes/ui/debug_panel.gd").attach(s, root)  # 디버그 패널(F1·DBG — 테스트 공간)


## 이니셔티브 막대 모양을 정하는 것(같으면 그대로 둔다)
## 파티 카드 모양을 정하는 것(같으면 그대로 둔다)
func _party_sig() -> String:
	var parts: Array = [s.exploring, UiText.lang, s.selected.get_instance_id() if s.selected != null and is_instance_valid(s.selected) else 0]
	for c: Node in s.party:
		parts.append([c.get_instance_id(), c.dead, c.is_down(), c.hp, c.hp_max, c.level, c.label(), StatusIcons.sig(c),
			s.exploring and s.explore != null and s.explore.linked.get(c, false), not c.dead and Progression.can_level_up(s.world, c),
			s._tex_sig(S.portrait_tex(c, Rect2(144 + 10, 2, 52, 60)))])
	return var_to_str(parts)


## 이니셔티브 막대의 초상 하나(BG3: 둥근 틀, 파티 청록·적 붉은 아래띠, 현재 턴은 금빛 테두리).
## 왼쪽 파티 초상(BG3: 세로 사각 초상, 아래 HP 글자, 옆에 상태 아이콘). 누르면 선택.
func _portrait_can_drop(c: Node, data: Variant) -> bool:
	if not data is Dictionary or c.dead:
		return false
	return data.get("kind", "") == "loot" or (data.get("kind", "") == "inv" and data.get("owner") != c)


func _portrait_drop(c: Node, data: Dictionary) -> void:
	var r: Dictionary
	if data["kind"] == "loot":
		r = data["window"].take_to(data["item"], c)
	else:
		r = {"ok": Interact.transfer(s.world, data["owner"], c, data["item"]), "reason": "넘길 수 없다"}
	s._notify(r)
	if s.sheet != null and s.sheet.visible:
		s.sheet.show_for(s.world, s.sheet.creature)
	s._refresh()


func _party_card(c: Node) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	var b := Button.new()
	b.custom_minimum_size = Vector2(70, 86)
	b.focus_mode = Control.FOCUS_NONE
	# 파티 초상에 아이템 놓기(BG3): 전리품 창 칸 → 그 사람이 가져감, 소지품 칸 → 그 사람에게 넘김
	b.set_drag_forwarding(Callable(), func(_at: Vector2, data: Variant) -> bool: return _portrait_can_drop(c, data),
		func(_at: Vector2, data: Variant) -> void: _portrait_drop(c, data))
	var sel := c == s.selected
	var st := S.panel(10, S.GOLD if sel else S.BRONZE, S.BG_SLOT, 2 if sel else 1)
	st.set_content_margin_all(0)
	if sel:
		st.shadow_color = Color(S.GOLD, 0.4)
	b.add_theme_stylebox_override("normal", st)
	var hv = st.duplicate()  # 장식 틀(ornate_box) 복사
	hv.border_color = S.GOLD_SOFT
	b.add_theme_stylebox_override("hover", hv)
	b.add_theme_stylebox_override("pressed", hv)
	var tr := TextureRect.new()
	tr.texture = S.framed_tex(c, Vector2(66, 80), 7.0)
	S.crisp(tr)
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.offset_left = 3
	tr.offset_top = 3
	tr.offset_right = -3
	tr.offset_bottom = -3
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if c.dead:
		tr.modulate = Color(0.35, 0.35, 0.35)
	elif c.is_down():
		tr.modulate = Color(0.75, 0.5, 0.5)
	elif c.has_condition("name_taken"):  # 이름을 빼앗겼다: 초상이 바랜다
		tr.modulate = Color(0.5, 0.54, 0.64, 0.55)
	b.add_child(tr)
	var bar := TurnOrderBar.hp_bar(c, S.HP, Vector2(64, 5))
	bar.position = Vector2(3, 66)
	b.add_child(bar)
	var hpl := Label.new()
	hpl.text = "%d/%d" % [c.hp, c.hp_max]
	hpl.add_theme_font_size_override("font_size", 12)
	hpl.add_theme_color_override("font_outline_color", Color.BLACK)
	hpl.add_theme_constant_override("outline_size", 4)
	hpl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hpl.position = Vector2(0, 68)
	hpl.size = Vector2(70, 16)
	hpl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(hpl)
	b.tooltip_text = "%s%s" % [c.label(), "  (%s)" % UiText.t("linked") if s.exploring and s.explore.linked.get(c, false) else ""]
	b.pressed.connect(s._select.bind(c))
	if not c.dead and Progression.can_level_up(s.world, c):
		b.add_child(_level_badge(c))  # 노란 위 화살표 — 누르면 그 캐릭터 레벨 업(BG3)
	h.add_child(b)
	h.add_child(StatusIcons.column(c, S.icon_material()))  # 상태·집중 아이콘(이름·남은 턴 풀이)
	return h


## 파티 초상 오른쪽 위 레벨 업 표(노란 위 화살표, 숨쉬듯 밝아졌다 어두워짐). 누르면 그 캐릭터를 골라 레벨 업 메뉴.
func _level_badge(c: Node) -> Button:
	var lb := Button.new()
	lb.flat = true
	lb.focus_mode = Control.FOCUS_NONE
	lb.position = Vector2(44, -6)
	lb.size = Vector2(30, 30)
	lb.custom_minimum_size = Vector2(30, 30)
	lb.tooltip_text = UiText.t("level_up") % (c.level + 1)
	lb.set_meta("sfx", "")  # 메뉴가 열리며 소리
	var g := LevelArrow.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lb.add_child(g)
	lb.name = "level_badge"
	lb.pressed.connect(func() -> void:
		if s.world["turns"].in_combat and not s.exploring:
			s._notify({"ok": false, "reason": UiText.t("level_up_combat")})
			return
		s._select(c)
		_open_level_up(lb.get_global_rect().end))
	return lb


func _toggle_sheet() -> void:
	if s.sheet.visible:
		s.sheet.visible = false
	elif s.selected != null:
		s.spellbook.visible = false
		s.sheet.show_for(s.world, s.selected)


func _toggle_journal() -> void:
	if s.journal == null:
		s.journal = JournalWindow.new()
		s.ui.get_child(0).add_child(s.journal)
	if s.journal.visible:
		s.journal.visible = false
	else:
		s.sheet.visible = false
		s.spellbook.visible = false
		s.journal.show_for(s.world)


func _toggle_spellbook() -> void:
	if s.spellbook.visible:
		s.spellbook.visible = false
	elif s.selected != null:
		s.sheet.visible = false
		s.spellbook.show_for(s.world, s.selected)


## 탐험 탭 버튼(BG3의 은신·묶기·휴식·저장 자리)
func _explore_buttons() -> Array:
	var out: Array = []
	var linked: bool = s.explore.linked.get(s.selected, false)
	out.append({"id": "link", "text": UiText.t("linked") if linked else UiText.t("unlinked"), "pressed": linked})
	out.append({"id": "regroup", "text": UiText.t("regroup")})
	out.append({"id": "short_rest", "text": UiText.t("short_rest") % int(s.world.get("short_rests_left", Rest.SHORT_RESTS))})
	out.append({"id": "long_rest", "text": UiText.t("long_rest") % Rest.supplies(s.world)})
	out.append({"id": "save", "text": UiText.t("save")})
	out.append({"id": "load", "text": UiText.t("load")})
	return out


func _on_explore_button(id: String) -> void:
	match id:
		"link":
			s.explore.link(s.selected, not s.explore.linked.get(s.selected, false))
			s._refresh()
		"regroup":
			s.explore.regroup()
			s._refresh()
			s._check_combat()
		"short_rest":
			s.flow._rest("short")
		"long_rest":
			s.flow._go_camp()
		"level_up":
			_open_level_up()
		"save":
			s.flow._save()
		"load":
			s.save_win.open(SaveGame.can_save(s.world), true)


## 레벨 업 창(BG3식 — scenes/ui/level_up_window.gd: 직업·하위 직업·기능·재주·주문을 단계로 고르고 확정).
func _open_level_up(_at := Vector2(-1, -1)) -> void:
	if s.selected == null or not Progression.can_level_up(s.world, s.selected):
		return
	if s.level_win == null:
		s.level_win = LevelUpWindow.new()
		s.ui.get_child(0).add_child(s.level_win)
		s.level_win.closed.connect(func(applied: bool) -> void:
			if applied and s.level_win.c != null:
				_level_done(s.level_win.c)
			s._refresh())
	s.sheet.visible = false
	s.spellbook.visible = false
	s.level_win.open(s.world, s.selected)
	s.notify.hush()  # 굵은 알림("경험치·레벨 업 가능")이 창 뒤로 비쳐 글이 깨져 보였다(2026-12-28)


## 레벨을 올렸다: 소리 + 굵은 글 "레벨 업! 이름 Lv N".
func _level_done(c: Node) -> void:
	Sfx.play("level_up")
	if s.vfx != null and s.views.has(c):
		s.vfx.area_burst("radiant", s.vfx._foot(c), 1.5)  # 올리면 금빛 고리(검토 P2-6 — 범위 효과 광휘 재사용)
	if s.notify != null:
		s.notify.big("lvl_done:%s" % c.label(), UiText.t("level_up_done") % [c.label(), c.level], 0, S.GOLD)
