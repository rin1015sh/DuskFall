extends PanelContainer
## 디버그 패널(테스트 공간 — 2026-12-14 사용자 요청): 효과·동작·아이템·기본 메카닉을 바로 시험한다.
##   F1 또는 화면 왼쪽 위 DBG 단추(iPad)로 켜고 끈다. 시험장 맵(data/maps/sandbox.json)에서는 단추가 늘 보이고,
##   다른 맵에서는 실행 인자 --debug=1일 때만 단추가 보인다(F1은 어디서나).
## 탭: 캐릭터(레벨 업·회복·금화·무적) · 아이템(꺼내기) · 주문(배우기) · 소환(몬스터·허수아비) · 상태/표면/피해 · 효과/동작 · 기록(받은 피해).
## 규칙 판단은 하지 않는다 — 규칙 엔진 함수(Progression·Rest·Interact·Resolver·SurfaceSystem·MonsterFactory)를 부르기만 한다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Levels := preload("res://scripts/rules/levels.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const PixelFx := preload("res://scenes/battle/pixel_fx.gd")
const ActorView := preload("res://scenes/battle/actor_view.gd")
const Roster := preload("res://scenes/battle/test_roster.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const DebugTraps := preload("res://scenes/ui/debug_traps.gd")

const DUMMY := "training_dummy"
const DAMAGE_TYPES := ["slashing", "piercing", "bludgeoning", "fire", "cold", "lightning", "thunder", "acid", "poison",
	"necrotic", "radiant", "force", "psychic"]
const AREA_FAMS := ["fire", "cold", "lightning", "acid", "poison", "necrotic", "radiant", "arcane", "thunder"]

const TXT := {
	"title": {"ko": "디버그 패널 (F1)", "en": "Debug Panel (F1)"},
	"target": {"ko": "대상", "en": "Target"},
	"sel": {"ko": "고른 캐릭터: %s  Lv %d  HP %d/%d  XP %d", "en": "Selected: %s  Lv %d  HP %d/%d  XP %d"},
	"none": {"ko": "고른 캐릭터 없음", "en": "No character selected"},
	"fight": {"ko": "전투 시작", "en": "Start Combat"},
	"end_fight": {"ko": "전투 끝", "en": "End Combat"},
	"t_char": {"ko": "캐릭터", "en": "Character"},
	"t_item": {"ko": "아이템", "en": "Items"},
	"t_spell": {"ko": "주문", "en": "Spells"},
	"t_spawn": {"ko": "소환", "en": "Spawn"},
	"t_state": {"ko": "상태·표면", "en": "Status"},
	"t_fx": {"ko": "효과·동작", "en": "FX"},
	"t_log": {"ko": "기록", "en": "Log"},
	"lvl_up": {"ko": "레벨 업 (경험치 채우고 창 열기)", "en": "Level Up (fill XP, open window)"},
	"lvl_max": {"ko": "최대 레벨 경험치", "en": "XP to Level Cap"},
	"heal": {"ko": "완전 회복 (긴 휴식 — 슬롯·자원)", "en": "Full Restore (long rest)"},
	"short": {"ko": "짧은 휴식", "en": "Short Rest"},
	"turn": {"ko": "이번 턴 행동 다시 채우기", "en": "Refill Turn Actions"},
	"gold": {"ko": "금화 +1000", "en": "Gold +1000"},
	"hp1": {"ko": "HP 1로", "en": "Set HP to 1"},
	"god": {"ko": "파티 무적 (0 HP가 되면 가득 참)", "en": "Party God Mode"},
	"dummy_live": {"ko": "허수아비 불사 (0 HP가 되면 가득 참)", "en": "Immortal Dummies"},
	"search": {"ko": "찾기…", "en": "Search…"},
	"give": {"ko": "받기 ×%d", "en": "Give ×%d"},
	"item_hint": {"ko": "고른 캐릭터 소지품으로. 쓰기·장착은 소지품(I)·단축 막대에서.", "en": "Goes to the selected character. Use/equip from Inventory (I) or the hotbar."},
	"learn": {"ko": "배우기 (고른 캐릭터)", "en": "Learn (selected)"},
	"spell_hint": {"ko": "주문 칸에 생긴다. 슬롯이 없으면 캐릭터 탭의 완전 회복.", "en": "Appears in the spell tab. No slots? Use Full Restore."},
	"as_foe": {"ko": "적으로 소환", "en": "Spawn as Enemy"},
	"as_neutral": {"ko": "중립으로 소환", "en": "Spawn as Neutral"},
	"dummy": {"ko": "허수아비 소환", "en": "Spawn Dummy"},
	"clear_foes": {"ko": "적·중립 모두 지우기", "en": "Remove All Non-party"},
	"remove_target": {"ko": "대상 지우기", "en": "Remove Target"},
	"cond_on": {"ko": "상태 걸기 (10턴)", "en": "Apply (10 turns)"},
	"cond_off": {"ko": "풀기", "en": "Remove"},
	"surf_on": {"ko": "대상 둘레에 표면 (반지름 1)", "en": "Surface around target (r1)"},
	"surf_off": {"ko": "대상 둘레 표면 지우기 (반지름 2)", "en": "Clear surfaces (r2)"},
	"dmg": {"ko": "피해 %d", "en": "Damage %d"},
	"heal10": {"ko": "회복 10", "en": "Heal 10"},
	"play": {"ko": "효과 재생 (대상 오른쪽)", "en": "Play effect (right of target)"},
	"motion": {"ko": "동작 재생 (대상)", "en": "Play motion (target)"},
	"all_motions": {"ko": "모든 동작 차례로", "en": "Play all motions"},
	"log_clear": {"ko": "기록 지우기", "en": "Clear Log"},
	"log_total": {"ko": "받은 피해 합계 %d (%d번)", "en": "Total damage taken %d (%d hits)"},
	"need_explore": {"ko": "전투 중에는 레벨 업을 할 수 없다 — 전투 끝을 먼저", "en": "Can't level up in combat — end combat first"},
	"at_cap": {"ko": "이미 최대 레벨", "en": "Already at level cap"},
	"crit": {"ko": "치명타", "en": "Critical"},
	"no_cell": {"ko": "빈 칸이 없다", "en": "No free cell"},
}

var s: Node  # BattleScene
var toggle_btn: Button
var target_opt: OptionButton
var sel_label: Label
var _targets: Array = []
var _lists := {}  # 탭 id → {"list": ItemList, "ids": Array, "all": Array[[id, 이름]], "search": LineEdit}
var _amount := {"dmg_type": "fire", "dmg": 10}
var _log: Array = []  # [대상 이름, 피해, 유형 글]
var _log_box: RichTextLabel
var god_mode := false
var dummy_immortal := true
var _spawn_n := 0
var traps: RefCounted  # 함정·장치 탭(debug_traps.gd)


## 화면에 붙인다(scene_hud._build_ui 끝에서). root: UI 맨 위 Control.
static func attach(scene: Node, root: Control) -> Control:
	var p: PanelContainer = load("res://scenes/ui/debug_panel.gd").new()
	p.s = scene
	p.visible = false
	root.add_child(p)
	var b := Button.new()
	b.text = "DBG"
	b.focus_mode = Control.FOCUS_NONE
	b.tooltip_text = _tx("title")
	b.position = Vector2(12, 50)
	b.custom_minimum_size = Vector2(52, 32)
	b.visible = str(scene.world.get("map_id", "")) == "sandbox" or str(scene.args.get("debug", "")) == "1"
	b.pressed.connect(p.toggle)
	root.add_child(b)
	p.toggle_btn = b
	p.dummy_immortal = not scene.args.has("autoplay")  # 파티도 AI면 끝나지 않는 전투가 된다
	if scene.args.has("debug_win"):  # 캡처: --debug_win=<탭 번호> 패널을 연 채로
		p.call_deferred("open_tab", int(scene.args["debug_win"]))
	return p


func open_tab(i: int) -> void:
	if not visible:
		toggle()
	var tabs: TabContainer = find_children("*", "TabContainer", true, false)[0]
	tabs.current_tab = clampi(i, 0, tabs.get_tab_count() - 1)


static func _tx(key: String) -> String:
	var e: Dictionary = TXT.get(key, {})
	return str(e.get(UiText.lang, e.get("ko", key)))


func _ready() -> void:
	add_theme_stylebox_override("panel", S.panel(10, S.BRONZE, Color(S.BG_DEEP, 0.96), 2))
	anchor_top = 0.0
	anchor_bottom = 1.0
	offset_left = 70
	offset_top = 50
	offset_bottom = -150
	custom_minimum_size = Vector2(440, 0)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 6)
	add_child(box)
	var head := HBoxContainer.new()
	box.add_child(head)
	var tl := S.title(_tx("title"), 16)
	tl.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	head.add_child(tl)
	head.add_child(_btn("X", toggle))
	sel_label = Label.new()
	sel_label.add_theme_font_size_override("font_size", 12)
	box.add_child(sel_label)
	var trow := HBoxContainer.new()
	box.add_child(trow)
	var tlab := Label.new()
	tlab.text = _tx("target")
	trow.add_child(tlab)
	target_opt = OptionButton.new()
	target_opt.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	target_opt.focus_mode = Control.FOCUS_NONE
	trow.add_child(target_opt)
	var crow := HBoxContainer.new()
	box.add_child(crow)
	crow.add_child(_btn(_tx("fight"), _start_combat, true))
	crow.add_child(_btn(_tx("end_fight"), _end_combat, true))
	var tabs := TabContainer.new()
	tabs.size_flags_vertical = Control.SIZE_EXPAND_FILL
	box.add_child(tabs)
	_tab_char(tabs)
	_tab_items(tabs)
	_tab_spells(tabs)
	_tab_spawn(tabs)
	_tab_state(tabs)
	_tab_fx(tabs)
	traps = DebugTraps.new()
	traps.p = self
	traps.build(tabs)
	_tab_log(tabs)
	EventBus.on_damage_taken.connect(_on_damage)
	EventBus.on_hp_zero.connect(_on_hp_zero)


## 함정·장치 놓을 칸 찍기 중이면 맵 입력을 가로챈다(battle_scene._unhandled_input).
func picking(event: InputEvent) -> bool:
	return traps != null and traps.handle(event)


func toggle() -> void:
	visible = not visible
	if visible:
		refresh()
		move_to_front()


func _process(_dt: float) -> void:
	if visible and Engine.get_process_frames() % 15 == 0:
		_update_label()


# ---------- 공용 ----------

func _btn(text: String, f: Callable, expand := false) -> Button:
	var b := Button.new()
	b.text = text
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(0, 34)
	if expand:
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	b.pressed.connect(f)
	return b


func _page(tabs: TabContainer, key: String) -> VBoxContainer:
	var sc := ScrollContainer.new()
	sc.name = _tx(key)
	sc.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	tabs.add_child(sc)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.size_flags_vertical = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 5)
	sc.add_child(v)
	return v


func _hint(parent: Control, key: String) -> void:
	var l := Label.new()
	l.text = _tx(key)
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", 11)
	l.add_theme_color_override("font_color", S.BRONZE)
	parent.add_child(l)


## 찾기 칸 + 목록. all: [[id, 보이는 이름]]
func _search_list(parent: Control, id: String, all: Array, height := 260) -> ItemList:
	var le := LineEdit.new()
	le.placeholder_text = _tx("search")
	parent.add_child(le)
	var il := ItemList.new()
	il.custom_minimum_size = Vector2(0, height)
	il.size_flags_vertical = Control.SIZE_EXPAND_FILL
	parent.add_child(il)
	_lists[id] = {"list": il, "ids": [], "all": all, "search": le}
	le.text_changed.connect(func(_t: String) -> void: _fill(id))
	_fill(id)
	return il


func _fill(id: String) -> void:
	var d: Dictionary = _lists[id]
	var q := str(d["search"].text).strip_edges().to_lower()
	d["list"].clear()
	d["ids"] = []
	for e: Array in d["all"]:
		if q == "" or q in str(e[0]).to_lower() or q in str(e[1]).to_lower():
			d["list"].add_item(str(e[1]))
			d["ids"].append(e[0])


func _picked(id: String) -> String:
	var d: Dictionary = _lists[id]
	var sel: PackedInt32Array = d["list"].get_selected_items()
	return str(d["ids"][sel[0]]) if not sel.is_empty() else ""


func _named(kind: String) -> Array:
	var out: Array = []
	for id: String in RulesDB.ids(kind):
		var e: Dictionary = RulesDB.get_entry(kind, id)
		var nm: Variant = e.get("name", {})
		out.append([id, "%s  (%s)" % [UiText.name_of(nm) if nm is Dictionary else id, id]])
	return out


func _sel() -> Node:
	return s.selected if s.selected != null and is_instance_valid(s.selected) else (s.party[0] if not s.party.is_empty() else null)


func _target() -> Node:
	var i := target_opt.selected
	if i >= 0 and i < _targets.size() and is_instance_valid(_targets[i]) and s.world["grid"].has_creature(_targets[i]):
		return _targets[i]
	return _sel()


func _say(text: String, ok := true) -> void:
	if s.notify != null:
		s.notify.big("dbg:%s" % text, text, 0, S.GOLD if ok else Color("e06050"))
	else:
		print("[debug] ", text)


func refresh() -> void:
	var keep: Node = _target() if not _targets.is_empty() else null
	_targets.clear()
	target_opt.clear()
	for c: Node in s.party + s.foes:
		if is_instance_valid(c) and s.world["grid"].has_creature(c):
			_targets.append(c)
			target_opt.add_item("%s%s  HP %d/%d" % ["" if c.team == "party" else "[%s] " % c.team, c.label(), c.hp, c.hp_max])
	var want: Node = keep
	if want == null or not want in _targets:
		for c: Node in _targets:
			if c.team != "party":
				want = c
				break
	if want != null and want in _targets:
		target_opt.select(_targets.find(want))
	if traps != null:
		traps.refresh_list()
	_update_label()


func _update_label() -> void:
	var c := _sel()
	if c == null:
		sel_label.text = _tx("none")
		return
	sel_label.text = _tx("sel") % [c.label(), c.level, c.hp, c.hp_max, int(s.world.get("xp", 0))]


func _redraw() -> void:
	s.map_view.refresh()
	if s.vfx != null:
		s.vfx.sync_surfaces()
	s._refresh()
	refresh()


# ---------- 전투 ----------

func _start_combat() -> void:
	if s.world["turns"].in_combat or s.busy:
		return
	s.flow._begin_battle()
	refresh()


func _end_combat() -> void:
	var tm: Node = s.world["turns"]
	if not tm.in_combat or s.busy:
		return
	if tm.mode == "manual":
		s.turn_ctl._toggle_turn_mode()
		return
	tm.end_combat("victory")
	s.turn_ctl._advance()
	refresh()


# ---------- 캐릭터 ----------

func _tab_char(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_char")
	v.add_child(_btn(_tx("lvl_up"), _level_up))
	v.add_child(_btn(_tx("lvl_max"), func() -> void:
		Progression.award(s.world, maxi(0, Levels.xp_for(Levels.level_cap()) - int(s.world.get("xp", 0))), "debug")
		s._refresh()))
	v.add_child(_btn(_tx("heal"), _full_restore))
	v.add_child(_btn(_tx("short"), func() -> void:
		Rest.short_rest(s.world, s.party)
		_redraw()))
	v.add_child(_btn(_tx("turn"), func() -> void:
		var c := _sel()
		if c != null:
			c.reset_turn()
			s._refresh()))
	v.add_child(_btn(_tx("gold"), func() -> void:
		if _sel() != null:
			Interact.gain(s.world, "gold", 1000, _sel())))
	v.add_child(_btn(_tx("hp1"), func() -> void:
		var t := _target()
		if t != null:
			t.hp = 1
			s._refresh()
			refresh()))
	var god := CheckBox.new()
	god.text = _tx("god")
	god.focus_mode = Control.FOCUS_NONE
	god.toggled.connect(func(on: bool) -> void: god_mode = on)
	v.add_child(god)
	var dum := CheckBox.new()
	dum.text = _tx("dummy_live")
	dum.button_pressed = dummy_immortal
	dum.focus_mode = Control.FOCUS_NONE
	dum.toggled.connect(func(on: bool) -> void: dummy_immortal = on)
	v.add_child(dum)


func _level_up() -> void:
	var c := _sel()
	if c == null:
		return
	if s.world["turns"].in_combat:
		_say(_tx("need_explore"), false)
		return
	if c.level >= Levels.level_cap():
		_say(_tx("at_cap"), false)
		return
	var need := Levels.xp_for(c.level + 1) - int(s.world.get("xp", 0))
	if need > 0:
		Progression.award(s.world, need, "debug")
	s.selected = c
	visible = false
	s.hud._open_level_up()


## 완전 회복: 탐험 중이면 긴 휴식(보급품을 채워 둔다 — 휴식 규칙은 그대로), 전투 중이면 HP·턴 자원만.
func _full_restore() -> void:
	if not s.world["turns"].in_combat:
		var need := Rest.Difficulty.supplies(s.world) - Rest.supplies(s.world)
		if need > 0:
			if not s.world.has("party_resources"):
				s.world["party_resources"] = {}
			s.world["party_resources"]["camp_supplies"] = int(s.world["party_resources"].get("camp_supplies", 0)) + need
		var r: Dictionary = Rest.long_rest(s.world, s.party, {"tiny_hut": true})
		if not r.get("ok", true):
			_say(str(r.get("reason", "")), false)
	for c: Node in s.party:
		if not c.dead:
			c.hp = c.hp_max
			c.reset_turn()
	_redraw()


# ---------- 아이템·주문 ----------

func _tab_items(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_item")
	_hint(v, "item_hint")
	var all: Array = _named("weapon") + _named("armor") + _named("item").filter(func(e: Array) -> bool: return not str(e[0]).begins_with("corpse_"))
	_search_list(v, "item", all, 300)
	var row := HBoxContainer.new()
	v.add_child(row)
	for n: int in [1, 5, 20]:
		row.add_child(_btn(_tx("give") % n, func() -> void:
			var id := _picked("item")
			if id != "" and _sel() != null:
				Interact.gain(s.world, id, n, _sel())
				s._refresh(), true))


func _tab_spells(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_spell")
	_hint(v, "spell_hint")
	var all: Array = []
	for e: Array in _named("spell"):
		var lv := int(RulesDB.get_entry("spell", e[0]).get("level", 0))
		all.append([e[0], "[%d] %s" % [lv, e[1]]])
	_search_list(v, "spell", all, 300)
	v.add_child(_btn(_tx("learn"), func() -> void:
		var id := _picked("spell")
		var c := _sel()
		if id == "" or c == null:
			return
		if not id in c.spells:
			c.spells.append(id)
		if not c.prepared.is_empty() and not id in c.prepared:
			c.prepared.append(id)
		if c.spellcasting_ability == "":
			c.spellcasting_ability = "int"
		_say("%s: %s" % [c.label(), UiText.name_of(RulesDB.get_entry("spell", id).get("name", {}))])
		s._refresh()))


# ---------- 소환 ----------

func _tab_spawn(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_spawn")
	v.add_child(_btn(_tx("dummy"), func() -> void: spawn(DUMMY, "enemy")))
	_search_list(v, "monster", _named("monster"), 260)
	var row := HBoxContainer.new()
	v.add_child(row)
	row.add_child(_btn(_tx("as_foe"), func() -> void:
		if _picked("monster") != "":
			spawn(_picked("monster"), "enemy"), true))
	row.add_child(_btn(_tx("as_neutral"), func() -> void:
		if _picked("monster") != "":
			spawn(_picked("monster"), "neutral"), true))
	v.add_child(_btn(_tx("remove_target"), func() -> void:
		var t := _target()
		if t != null and t.team != "party":
			remove(t)))
	v.add_child(_btn(_tx("clear_foes"), func() -> void:
		for f: Node in s.foes.duplicate():
			remove(f)))


## 고른 캐릭터 가까운 빈 칸(오른쪽 먼저)에 몬스터를 놓는다. 전투 중이면 다음 라운드부터 참가.
func spawn(id: String, team: String) -> Node:
	var grid: Node = s.world["grid"]
	var from: Vector2i = grid.cell_of(_sel()) if _sel() != null else grid.size / 2
	var cell := _free_cell(from)
	if cell.x < 0:
		_say(_tx("no_cell"), false)
		return null
	var c: Node = MonsterFactory.spawn(id, team)
	if c == null:
		return null
	_spawn_n += 1
	c.name = "%s_dbg%d" % [id, _spawn_n]
	if c.sight_tiles <= 0 and team == "enemy" and id != DUMMY:
		c.sight_tiles = 8
	s.add_child(c)
	Roster.add_art(c)
	grid.place(c, cell, int(c.get_meta("cells", 1)))
	s.foes.append(c)
	var av: Node3D = ActorView.new()
	av.ground = s.map_view.ground_at
	av.free_pos = s._free_pos
	av.setup(c, grid)
	s.sorted.add_child(av)
	s.views[c] = av
	s.world["turns"].add_participant(c)
	s._refresh()
	refresh()
	target_opt.select(_targets.find(c))
	return c


func remove(c: Node) -> void:
	var grid: Node = s.world["grid"]
	if grid.has_creature(c):
		grid.remove(c)
	if s.views.has(c):
		s.views[c].queue_free()
		s.views.erase(c)
	s.foes.erase(c)
	if s.world["turns"].in_combat:
		s.world["turns"].leave(c)
	c.queue_free()
	s._refresh()
	refresh()


func _free_cell(from: Vector2i) -> Vector2i:
	var grid: Node = s.world["grid"]
	for r in range(2, 12):
		for dy in range(-r, r + 1):
			for dx: int in [r, -r] + range(-r + 1, r):
				var c := from + Vector2i(dx, dy)
				if maxi(absi(dx), absi(dy)) != r or not grid.in_bounds(c):
					continue
				if not grid.blocks_movement(c) and grid.creature_at(c) == null and grid.object_at(c).is_empty():
					return c
	return Vector2i(-1, -1)


# ---------- 상태·표면·피해 ----------

func _tab_state(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_state")
	_search_list(v, "cond", _named("condition"), 170)
	var crow := HBoxContainer.new()
	v.add_child(crow)
	crow.add_child(_btn(_tx("cond_on"), func() -> void:
		var t := _target()
		if t != null and _picked("cond") != "":
			t.apply_condition(_picked("cond"), 10, "debug")
			_after_rule(), true))
	crow.add_child(_btn(_tx("cond_off"), func() -> void:
		var t := _target()
		if t != null and _picked("cond") != "":
			t.remove_condition(_picked("cond"))
			_after_rule(), true))
	_search_list(v, "surf", _surface_names(), 140)
	v.add_child(_btn(_tx("surf_on"), _place_surface))
	v.add_child(_btn(_tx("surf_off"), _clear_surface))
	var drow := HBoxContainer.new()
	v.add_child(drow)
	var dt := OptionButton.new()
	dt.focus_mode = Control.FOCUS_NONE
	for t: String in DAMAGE_TYPES:
		dt.add_item(t)
	dt.select(DAMAGE_TYPES.find("fire"))
	dt.item_selected.connect(func(i: int) -> void: _amount["dmg_type"] = DAMAGE_TYPES[i])
	drow.add_child(dt)
	for n: int in [5, 20, 100]:
		drow.add_child(_btn(_tx("dmg") % n, func() -> void:
			var t := _target()
			if t != null:
				Resolver.apply_damage(t, [{"amount": n, "damage_type": _amount["dmg_type"]}], {"in_combat": s.world["turns"].in_combat})
				_after_rule(), true))
	v.add_child(_btn(_tx("heal10"), func() -> void:
		var t := _target()
		if t != null:
			Resolver.heal(t, 10, "debug")
			_after_rule()))


func _after_rule() -> void:
	s._refresh()
	refresh()


func _surface_names() -> Array:
	var out: Array = []
	var f := FileAccess.open("res://data/rules/surfaces.json", FileAccess.READ)
	if f == null:
		return out
	var d: Variant = JSON.parse_string(f.get_as_text())
	if d is Dictionary:
		for e: Dictionary in d.get("surfaces", []):
			var nm: Variant = e.get("name", {})
			out.append([str(e["id"]), "%s  (%s · %s)" % [UiText.name_of(nm) if nm is Dictionary else e["id"], e["id"], e.get("layer", "ground")]])
	return out


func _cells_around(r: int) -> Array:
	var t := _target()
	if t == null:
		return []
	var grid: Node = s.world["grid"]
	var at: Vector2i = grid.cell_of(t)
	var out: Array = []
	for dy in range(-r, r + 1):
		for dx in range(-r, r + 1):
			var c := at + Vector2i(dx, dy)
			if grid.in_bounds(c) and not grid.has_flag(c, "wall"):
				out.append(c)
	return out


func _place_surface() -> void:
	var id := _picked("surf")
	if id == "":
		return
	var cloud := false
	for e: Array in _lists["surf"]["all"]:
		if e[0] == id:
			cloud = "· cloud" in str(e[1])
	var cells := _cells_around(1)
	if cloud:
		s.world["surfaces"].place_cloud(cells, id, {"turns": 10})
	else:
		s.world["surfaces"].place_surface(cells, id, {"turns": 10})
	_redraw()


func _clear_surface() -> void:
	var grid: Node = s.world["grid"]
	for c: Vector2i in _cells_around(2):
		if grid.surface_id(c) != "":
			grid.set_surface(c, null)
		if grid.cloud_id(c) != "":
			grid.set_cloud(c, null)
	_redraw()


# ---------- 효과·동작 ----------

func _tab_fx(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_fx")
	var fx: Array = []
	for n: String in PixelFx.index().keys():
		fx.append([n, n])
	for fam: String in AREA_FAMS:
		fx.append(["area:%s:2" % fam, "area:%s:2" % fam])
		fx.append(["cone:%s:4" % fam, "cone:%s:4" % fam])
		fx.append(["line:%s:6" % fam, "line:%s:6" % fam])
	fx.append(["arrow", "arrow"])
	fx.append(["arrow_miss", "arrow_miss"])
	_search_list(v, "fx", fx, 200)
	v.add_child(_btn(_tx("play"), func() -> void:
		var t := _target()
		if t != null and _picked("fx") != "" and s.vfx != null:
			s.vfx.demo([_picked("fx")], t)))
	var motions: Array = []
	for k: String in Cutout.template("medium").get("doll_anims", {}).keys():
		motions.append([k, k])
	motions.sort()
	_search_list(v, "motion", motions, 160)
	v.add_child(_btn(_tx("motion"), func() -> void:
		var t := _target()
		if t != null and s.views.has(t) and _picked("motion") != "":
			s.views[t].play_motion(_picked("motion"))))
	v.add_child(_btn(_tx("all_motions"), _play_all_motions))


func _play_all_motions() -> void:
	var t := _target()
	if t == null or not s.views.has(t):
		return
	for e: Array in _lists["motion"]["all"]:
		var k := str(e[0])
		if k == "down" or k == "idle" or k == "walk":
			continue
		if not is_instance_valid(t) or not s.views.has(t):
			return
		_say(k)
		s.views[t].play_motion(k)
		var a: Dictionary = Cutout.template("medium").get("doll_anims", {}).get(k, {})
		await get_tree().create_timer(maxf(0.6, float(a.get("length", 1.0)) + 0.3)).timeout
	if is_instance_valid(t) and s.views.has(t):
		s.views[t].play_motion("idle")


# ---------- 기록 ----------

func _tab_log(tabs: TabContainer) -> void:
	var v := _page(tabs, "t_log")
	_log_box = RichTextLabel.new()
	_log_box.custom_minimum_size = Vector2(0, 380)
	_log_box.size_flags_vertical = Control.SIZE_EXPAND_FILL
	_log_box.scroll_following = true
	_log_box.add_theme_font_size_override("normal_font_size", 12)
	v.add_child(_log_box)
	v.add_child(_btn(_tx("log_clear"), func() -> void:
		_log.clear()
		_show_log()))


func _on_damage(info: Dictionary) -> void:
	var t: Variant = info.get("target")
	if not t is Node:
		return
	var by: Dictionary = info.get("result", {}).get("by_type", {})
	var parts: PackedStringArray = []
	for k: String in by.keys():
		parts.append("%s %d" % [k, by[k]])
	_log.append([t.label(), int(info.get("amount", 0)), ", ".join(parts), bool(info.get("opts", {}).get("crit", false))])
	if _log.size() > 200:
		_log.pop_front()
	if _log_box != null:
		_show_log()


func _show_log() -> void:
	var sum := 0
	var lines: PackedStringArray = []
	for e: Array in _log:
		sum += int(e[1])
		lines.append("%s ← [b]%d[/b] (%s)%s" % [e[0], e[1], e[2], "  [color=#e0b040]%s[/color]" % _tx("crit") if e[3] else ""])
	_log_box.text = (_tx("log_total") % [sum, _log.size()]) + "\n" + "\n".join(lines)


## 무적·허수아비 불사: 0 HP가 되는 순간 막고 가득 채운다(시험용 — 규칙 엔진의 on_hp_zero 막기 장치를 그대로 씀).
func _on_hp_zero(info: Dictionary) -> void:
	var c: Variant = info.get("creature")
	if not c is Node:
		return
	var dummy: bool = str(c.get_meta("monster", {}).get("id", "")) == DUMMY
	if (god_mode and c.team == "party") or (dummy_immortal and dummy):
		info["prevented"] = true
		c.hp = c.hp_max
