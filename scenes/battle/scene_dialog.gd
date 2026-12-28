extends RefCounted
## 대화창·판정 창(보이는 굴림)·조사·전리품·상점 창 열기.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const GameSettings := preload("res://scenes/ui/game_settings.gd")
const PlateView := preload("res://scenes/ui/plate_view.gd")
const V := preload("res://scenes/battle/view3d.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const ItemReveal := preload("res://scenes/ui/item_reveal.gd")
const PickWindow := preload("res://scenes/ui/pickpocket_window.gd")
const LootWindow := preload("res://scenes/ui/loot_window.gd")
const ExamineWindow := preload("res://scenes/ui/examine_window.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const AfterTalk := preload("res://scripts/rules/after_talk.gd")
const TalkPose := preload("res://scenes/battle/talk_pose.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const ShopWindow := preload("res://scenes/ui/shop_window.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const DiceRoll := preload("res://scenes/ui/dice_roll.gd")
const RollMath := preload("res://scenes/ui/roll_math.gd")
const CheckHelp := preload("res://scripts/rules/check_help.gd")

var s: BattleScene
var pick_win: Control  # 소매치기 창
var reveal_win: Control  # 귀한 물건 창
var pages: Node  # 글 넘기기(dialog_pages.gd)


func _init(scene: BattleScene) -> void:
	s = scene


func _open_dialogue(id: String, npc: Node) -> void:
	s.dlg = Dialogue.start(s.world, id, s.selected, npc)
	if s.dlg == null:
		return
	# 대화 카메라(BG3 참고): 두 사람 사이로 다가가 확대, 닫으면 되돌린다
	var fig := _speaker_figure()
	if s.views.has(s.selected) and (npc != null and s.views.has(npc) or not fig.is_empty()):
		s._cam_before = {"pos": s.cam_target, "zoom": s.cam_zoom, "follow": s.follow}
		s.follow = false
		# 두 사람 가운데에서 화면 70px 아래를 본다(대화창 자리만큼 인물이 위로)
		var other: Vector3 = s.views[npc].position if fig.is_empty() else _figure_at(fig)
		var mid: Vector3 = (other + s.views[s.selected].position) / 2.0 - Vector3(0, 70.0 / V.STEP_PX, 0)
		var tw := s.create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE)
		tw.tween_property(s, "cam_target", mid, 0.45)
		tw.tween_property(s, "cam_zoom", 1.35, 0.45)
	if npc != null and npc.team == "enemy":
		npc.set_meta("dialogue_done", true)
	if npc != null:
		Stealth.face_toward(s.world["grid"], npc, s.world["grid"].cell_of(s.selected))
		s.views[npc].face_toward(s.world["grid"].cell_of(s.selected))
	_show_dialogue()


## 말하는 이가 맵의 굳은·누운 모습(figures)이면 그 항목(대화 speaker_figure — 올루네)
func _speaker_figure() -> Dictionary:
	var id := str(s.dlg.data.get("speaker_figure", "")) if s.dlg != null else ""
	if id != "":
		for f: Dictionary in Figures.list(s.world):
			if str(f["id"]) == id:
				return f
	return {}


func _figure_at(f: Dictionary) -> Vector3:
	var p := Vector2(int(f["cell"][0]) + 0.5, int(f["cell"][1]) + 0.5)
	return Vector3(p.x, s.map_view.ground_at(p), p.y)


func _show_dialogue() -> void:
	s.dlg_panel.visible = true
	s.hotbar.visible = false
	var who: Node = s.dlg.npc
	var me: Node = s.dlg.speaker
	s.dlg_me.texture = S.face_tex(me) if me != null and is_instance_valid(me) else null
	s.dlg_me_name.text = UiText.t("dlg_speaking") % me.label() if me != null and is_instance_valid(me) else ""
	_draw_speakers()
	plate("%s:%s" % [s.dlg.data["id"], s.dlg.node().get("id", "")])
	_gesture()
	for ch in s.dlg_options.get_children():
		ch.queue_free()
	s.dlg_me.get_parent().visible = false
	pages.start(s.dlg, who.label() if s.world.has("law_case") and s.dlg.data["id"] in ["law_confront", "law_body"] and who != null else UiText.name_of(s.dlg.data["speaker"]))
	_fit_options.call_deferred()


## 글을 다 읽었다(dialog_pages.opened): 말하는 사람과 선택지를 연다
func _draw_options() -> void:
	if s.dlg == null:
		return
	s.dlg_me.get_parent().visible = not s.dlg.finished
	for ch in s.dlg_options.get_children():
		ch.queue_free()
	if s.dlg.finished:
		var b := Button.new()
		b.text = UiText.t(_leave_word())
		b.pressed.connect(_close_dialogue)
		s.dlg_options.add_child(b)
	else:
		var n := 1
		for o: Dictionary in s.dlg.options():
			var b := Button.new()
			var tag := ""
			var head := "[%s] " % UiText.name_of(o["tag"]) if o.has("tag") else ""  # 내가 누구라서 할 수 있는 말(talk_tokens.gd)
			if o.has("noticed"):
				head = "[%s] " % UiText.name_of(o["noticed"])  # 숨은 판정으로 알아챈 덕에 열린 말
			if o["kind"] == "check":
				tag = "  [DC %d · %d%%]" % [o["dc"], roundi(o["chance"] * 100)]
				var sk := "[%s] " % _skill_name(o["skill"]) if o["skill"] != "" else ""
				head += sk if sk != head else ""  # 기술 이름은 데이터에 적지 않는다
			elif o["kind"] == "save":
				tag = "  [%s DC %d]" % [UiText.t("dlg_save") % UiText.ability_name(str(o["ability"])), o["dc"]]
			if o.get("weighs", false):
				tag += "  — " + UiText.t("dlg_weighs")
			b.text = "%d. %s%s%s" % [n, head, UiText.name_of(o["text"]), tag]
			if o.has("tag"):
				for k: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color"]:
					b.add_theme_color_override(k, S.GOLD)
			b.alignment = HORIZONTAL_ALIGNMENT_LEFT
			b.pressed.connect(_choose_option.bind(o["index"]))
			s.dlg_options.add_child(b)
			n += 1
	if GameSettings.text_size > 0.0:
		for b: Node in s.dlg_options.get_children():
			if b is Button:
				b.add_theme_font_size_override("font_size", GameSettings.reading_px(b.get_theme_font_size("font_size")))
	s.dlg_use_insp.text = UiText.t("use_inspiration") % int(s.world.get("inspiration", 0))
	_fit_options.call_deferred()


## 장면 일러스트(plate_view.gd): 화면을 덮고 대화창은 그 위에 남는다. 판은 scene_hud가 대화창 뒤에 만든다. force = 캡처(--plate)
var plate_win: PlateView

func plate(at: String, force: Dictionary = {}) -> void:
	plate_win.world = s.world
	if force.is_empty():
		plate_win.check(s.world, at)
	else:
		plate_win.open(force)


## 노드가 바뀌면 말하는 이가 몸짓을 한다. 내가 고른 말에는 내 쪽이 먼저 짧게 말한다(talk_pose.gd)
var _posed := ""

func _gesture() -> void:
	var n: Dictionary = s.dlg.node()
	var key := "%s/%s" % [s.dlg.data["id"], n.get("id", "")]
	if key == _posed or n.is_empty():
		return  # 말하는 사람만 바꿨을 때는 다시 하지 않는다
	_posed = key
	if s.dlg.npc != null and is_instance_valid(s.dlg.npc):
		TalkPose.play(s.views.get(s.dlg.npc), TalkPose.of_node(n, key.hash()))


## 선택지 줄 높이를 화면에 맞춘다: 다 들어가면 그대로, 넘치면 그 안에서 굴린다.
const OPTIONS_MAX := 330.0

func _fit_options() -> void:
	await s.get_tree().process_frame  # 지운 단추가 빠지고 글 높이가 정해진 뒤
	var sc: ScrollContainer = s.dlg_options.get_parent()
	var room := clampf(s.get_viewport().get_visible_rect().size.y - 90.0 - pages.roll.custom_minimum_size.y - 60.0 - pages.RISE, 120.0, OPTIONS_MAX)
	sc.custom_minimum_size.y = minf(s.dlg_options.get_combined_minimum_size().y, room)
	sc.scroll_vertical = 0
	s.dlg_panel.reset_size()
	var full: Vector2 = (s.dlg_panel.get_parent() as Control).size
	s.dlg_panel.position = Vector2((full.x - s.dlg_panel.size.x) / 2.0, full.y - s.dlg_panel.size.y - 14.0)


## 말하는 사람 바꾸기: 곁의 파티원 초상 줄(누르면 그 사람이 말한다 — 선택지가 달라진다)
func _draw_speakers() -> void:
	var row: Node = s.dlg_me.get_parent()
	for ch in row.get_children():
		if ch is TextureButton:
			ch.queue_free()
	if s.dlg.finished:
		return
	for c: Node in s.dlg.speakers():
		if c == s.dlg.speaker:
			continue
		var b := TextureButton.new()
		b.texture_normal = S.face_tex(c)
		b.custom_minimum_size = Vector2(44, 44)
		b.ignore_texture_size = true
		b.stretch_mode = TextureButton.STRETCH_KEEP_ASPECT_CENTERED
		b.modulate = Color(1, 1, 1, 0.72)
		b.tooltip_text = UiText.t("dlg_switch") % c.label()
		S.crisp(b)
		b.pressed.connect(func() -> void:
			if s.dlg.switch_speaker(c):
				s.selected = c
				_show_dialogue())
		row.add_child(b)


func _choose_option(index: int) -> void:
	var ck: Dictionary = s.dlg.option_check(index)
	if not ck.is_empty():
		# 보이는 굴림: 판정 창에서 굴리고(실패하면 영감·전술적 판단) 그 결과로 고른다
		_visible_roll(s.dlg.speaker, ck["ability"], ck["skill"], int(ck["dc"]), _skill_name(ck["skill"]), func(res: Dictionary) -> void:
			_finish_choice(index, {"result": res}), ck["help"])
		return
	_finish_choice(index, {})


func _finish_choice(index: int, opts: Dictionary) -> void:
	TalkPose.play(s.views.get(s.dlg.speaker), "say_b" if index % 2 else "say_a")
	var r: Dictionary = s.dlg.choose(index, opts)
	if r.get("party_changed", false):  # 캠프에서 들어오거나 남았다(camp_party.gd)
		s.party = s.world["party"]
		s.explore.party = s.party.duplicate()
		if not s.explore.leader in s.party:
			s.explore.leader = s.party[0]
		if not s.selected in s.party:
			s.selected = s.explore.leader
		if not r.get("entered", false):
			_close_dialogue()
			return
	if r.get("swapped", false):
		# 파티 교대(캠프 대기 동료와의 대화): 말한 사람은 캠프로, 들어온 동료를 고른다
		var other: Node = s.dlg.npc
		s.party = s.world["party"]
		s.explore.party = s.party.duplicate()
		s.explore.leader = other
		s.selected = other
		_close_dialogue()
		return
	if not s.selected in s.world.get("party", []) and not s.world.get("party", []).is_empty():
		# 말하던 사람이 파티를 떠났다(leave_party): 남은 첫 파티원을 고른다
		s.party = s.world["party"]
		s.selected = s.party[0]
	# 싸움·상점으로 넘어가는 노드도 글을 먼저 보여 준다(2026-12-25) — 단추를 누르면 넘어간다
	var said: bool = r.get("entered", false) and UiText.name_of(s.dlg.text()).strip_edges() != ""
	if s.world.has("pending_ui") and not said:
		_close_dialogue()
		s._check_combat()
		return
	if s.dlg.outcome == "hostile" and not said:
		_close_dialogue()
		s._refresh()
		s._check_combat()
		return
	_show_dialogue()
	s._refresh()


func _open_examine(c: Node) -> void:
	if s.examine_win == null:
		s.examine_win = ExamineWindow.new()
		s.ui.get_child(0).add_child(s.examine_win)
	s.examine_win.show_for(c)


func _open_loot(cell: Vector2i, corpse: Node) -> void:
	if s.loot_win == null:
		s.loot_win = LootWindow.new()
		s.ui.get_child(0).add_child(s.loot_win)
		s.loot_win.taken.connect(_on_taken.bind(s.loot_win))
	if corpse != null:
		s.loot_win.open_corpse(s, corpse)
	else:
		Sfx.play("chest_open")
		s.loot_win.open_object(s, cell)


## 귀한 물건을 얻은 순간(item_reveal.gd) — 탐험 중에만
func reveal(c: Object, item: String) -> void:
	if not s.exploring or not ItemReveal.worthy(item):
		return
	if reveal_win == null:
		reveal_win = ItemReveal.new()
		s.ui.get_child(0).add_child(reveal_win)
	reveal_win.add(item, c)


## 소매치기 창(pickpocket_window.gd)
func open_pick(c: Node, t: Node) -> void:
	if pick_win == null:
		pick_win = PickWindow.new()
		s.ui.get_child(0).add_child(pick_win)
		pick_win.taken.connect(_on_taken.bind(pick_win))
	pick_win.open_target(s, c, t)


## 캡처용(--steal=<인물>[,law]): 그 인물의 품을 연다 / 그 인물이 추궁한다
func open_steal(what: String) -> void:
	for o: Node in s.world["grid"].creatures():
		if o.name == what.get_slice(",", 0):
			if what.ends_with(",law"):
				load("res://scripts/rules/law.gd").caught(s.world, s.selected, o, "theft", 40, {"potion_of_healing": 1})
			else:
				open_pick(s.selected, o)


## 물건을 꺼낸 뒤: 알림, 들켰으면 창을 닫고 추궁(주인 대화)을 연다
func _on_taken(r: Dictionary, win: Control) -> void:
	if not r.get("ok", true) or r.has("item"):
		s._notify(r)
	if r.has("text"):
		s.notify.push("pick_note", UiText.name_of(r["text"]), 0, S.GOLD_SOFT)
	var pd: Dictionary = s.world.get("pending_dialogue", {})
	if not pd.is_empty():
		s.world.erase("pending_dialogue")
		win.close()
		if pd["id"] != "":
			_open_dialogue(pd["id"], pd["npc"])
	s.map_view.refresh()
	s._refresh()
	s._check_combat()


## 캡처용(--loot=): 고른 캐릭터에게 가장 가까운 상자를 연다. 아이템 id를 적으면 그 물건을 담아서
func open_first_loot(what: String) -> void:
	var objs: Dictionary = s.world["grid"].objects
	var me: Vector2i = s.world["grid"].cell_of(s.selected)
	var at := Vector2i(-1, -1)
	for cell: Vector2i in objs:
		if ((objs[cell] as Dictionary).has("loot") or not what in ["", "true", "1"]) and (at.x < 0 or (cell - me).length() < (at - me).length()):
			at = cell
	if at.x < 0:
		return
	if not what in ["", "true", "1"]:
		objs[at]["loot"] = {}
		for id in what.split(",", false):
			objs[at]["loot"][id] = 1
	_open_loot(at, null)


# ---------- 내기 놀이(scenes/ui/table_window.gd) ----------

var table_win: Control
func _open_table(id: String) -> void:
	table_win = load("res://scenes/ui/table_window.gd").open(s, s.world, id, s.selected, func() -> void:
		table_win = null
		s._refresh())


# ---------- 상점 창(scenes/ui/shop_window.gd) ----------


func _open_shop(shop_id: String, pick := "") -> void:  # pick: 캡처용(--shop=<상점> --pick=<물건>)
	if s.shop_panel == null:
		s.shop_panel = ShopWindow.new()
		s.shop_panel.notify_result.connect(s._notify)
		s.shop_panel.closed.connect(s._refresh)
		s.ui.get_child(0).add_child(s.shop_panel)
	s.shop_panel.open(s.world, shop_id, s.selected, pick)


# ---------- 판정 창(보이는 굴림 — 2단계, BG3 주사위 창 참고) ----------


func _skill_name(skill: String) -> String:
	return TalkTokens.SKILLS.get(skill, skill) if UiText.lang == "ko" else skill.capitalize()


## 판정 창을 띄운다: DC·보너스·성공 확률을 먼저 보여 주고(굴리기), 실패하면 영감 재굴림·전술적 판단을 고른다.
## 끝나면 cb(결과)를 부른다.
## help = 거드는 것·막는 것(check_help.gd of): 주사위 둘을 함께 굴려 보인다
func _visible_roll(c: Node, ability: String, skill: String, dc: int, title: String, cb: Callable, help: Dictionary = {}) -> void:
	s._roll_ctx = {"c": c, "ability": ability, "skill": skill, "dc": dc, "title": title, "cb": cb, "result": {}, "help": help}
	_draw_roll()


func _draw_roll() -> void:
	if s.roll_panel == null:
		s.roll_panel = PanelContainer.new()
		s.roll_panel.add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
		s.roll_panel.anchor_left = 0.5
		s.roll_panel.anchor_right = 0.5
		s.roll_panel.anchor_top = 0.5
		s.roll_panel.anchor_bottom = 0.5
		s.roll_panel.offset_left = -190
		s.roll_panel.offset_right = 190
		s.roll_panel.offset_top = -150
		s.roll_panel.grow_vertical = Control.GROW_DIRECTION_BOTH
		s.ui.get_child(0).add_child(s.roll_panel)
	for ch in s.roll_panel.get_children():
		ch.queue_free()
	s.roll_panel.visible = true
	var c: Node = s._roll_ctx["c"]
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 8)
	s.roll_panel.add_child(v)
	var sk := _skill_name(s._roll_ctx["skill"])
	var t := S.title(UiText.t("roll_title") % sk if s._roll_ctx["title"] in [sk, ""] else "%s — %s" % [sk, s._roll_ctx["title"]], 20)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(t)
	var help: Dictionary = s._roll_ctx.get("help", {})
	var pv := Interact.preview_check(c, s._roll_ctx["ability"], s._roll_ctx["skill"], s._roll_ctx["dc"], 0.0, CheckHelp.mode(help))
	var info := Label.new()
	info.text = "%s · %s  —  DC %d · %+d · %d%%" % [c.label(), _skill_name(s._roll_ctx["skill"]), s._roll_ctx["dc"], int(pv["bonus"]), roundi(pv["chance"] * 100)]
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info.add_theme_color_override("font_color", S.TEXT_DIM)
	v.add_child(info)
	var res: Dictionary = s._roll_ctx["result"]
	var mode := int(res.get("mode", 0)) if not res.is_empty() else CheckHelp.mode(help)
	if mode != 0:
		var hl := Label.new()
		hl.text = UiText.t("roll_adv" if mode > 0 else "roll_dis")
		for w: Dictionary in help.get("why", []):
			hl.text += "\n" + ("▲ " if w["good"] else "▼ ") + UiText.name_of(w["text"])
		hl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		hl.add_theme_color_override("font_color", S.GOLD_SOFT if mode > 0 else S.WARN)
		v.add_child(hl)
	# 주사위 연출(2026-12-05): 굴리면 d20이 구르다 실제 값에 멈추고, 그다음 합계·결과·다시 굴리기 단추
	var dice := DiceRoll.new()
	var tray := HBoxContainer.new()
	tray.alignment = BoxContainer.ALIGNMENT_CENTER
	tray.add_theme_constant_override("separation", 14)
	v.add_child(tray)
	tray.add_child(dice)
	var rolling: bool = s._roll_ctx.get("rolling", false) and not res.is_empty()
	if not res.is_empty():
		dice.instant = not rolling or (s.args.has("shot") and s.args.get("roll", "") != "anim")
		dice.roll(int(res["natural"]), res["success"])
		if mode != 0 and res.get("rolls", []).size() == 2:  # 함께 굴린 나머지 하나 — 버려지는 눈이라 흐리게
			var other := DiceRoll.new()
			other.instant = dice.instant
			tray.add_child(other)
			var pair: Array = res["rolls"]
			other.roll(int(pair[1] if int(pair[0]) == int(res["natural"]) else pair[0]), false)
			other.modulate.a = 1.0 if rolling and not dice.instant else 0.4
	if rolling and not dice.instant:
		dice.finished.connect(func() -> void:
			s._roll_ctx["rolling"] = false
			s.get_tree().create_timer(0.0 if dice.skipped else 0.35).timeout.connect(func() -> void:
				if not s._roll_ctx.is_empty():
					_draw_roll()))
		return
	if res.is_empty():
		tray.visible = false  # 굴리기 전에는 셈 조각의 'd20'만
	else:
		var big := S.title(UiText.t("success") if res["success"] else UiText.t("failure"), 30)
		big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		big.add_theme_color_override("font_color", S.HP_ALLY.lightened(0.3) if res["success"] else S.HP.lightened(0.3))
		v.add_child(big)
	v.add_child(RollMath.make(c, s._roll_ctx["ability"], s._roll_ctx["skill"], int(s._roll_ctx["dc"]), int(pv["bonus"]), res))
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 6)
	v.add_child(row)
	if res.is_empty():
		var go := Button.new()
		go.text = UiText.t("roll_go")
		go.pressed.connect(func() -> void:
			s._roll_ctx["result"] = Interact.visible_check(s.world, c, s._roll_ctx["ability"], s._roll_ctx["skill"], s._roll_ctx["dc"], help)
			s._roll_ctx["rolling"] = true
			_draw_roll())
		row.add_child(go)
		return
	for opt: String in Interact.reroll_options(s.world, c, res):
		var b := Button.new()
		b.text = UiText.t("roll_inspiration") % int(s.world.get("inspiration", 0)) if opt == "inspiration" else UiText.t("roll_tactical") % c.resource(c.cap_resource("check_boost_d10"))
		b.pressed.connect(func() -> void:
			s._roll_ctx["result"] = Interact.reroll(s.world, c, res, opt)
			s._roll_ctx["rolling"] = true
			_draw_roll())
		row.add_child(b)
	var ok := Button.new()
	ok.text = UiText.t("roll_accept")
	ok.pressed.connect(func() -> void:
		s.roll_panel.visible = false
		var cb: Callable = s._roll_ctx["cb"]
		var final: Dictionary = s._roll_ctx["result"]
		s._roll_ctx = {}
		cb.call(final))
	row.add_child(ok)


## 싸움이 정해졌지만 마지막 말이 아직 화면에 있다(battle_scene._check_combat가 기다린다)
func last_words() -> bool:
	return s.dlg != null and s.dlg.outcome == "hostile" and s.dlg_panel.visible


func _leave_word() -> String:
	if s.dlg.outcome == "hostile":
		return "dlg_fight"
	var ui: Dictionary = s.world.get("pending_ui", {})
	return "dlg_trade" if ui.has("shop") else "dlg_sit" if ui.has("table") else "close"


func _close_dialogue() -> void:
	var go_on: bool = s.dlg != null and (s.dlg.outcome == "hostile" or s.world.has("pending_ui"))
	if s.dlg != null:
		_after_barks(s.dlg.data)
	s.dlg = null
	if go_on:
		s._check_combat.call_deferred()
	if not s._cam_before.is_empty() and s.camera != null:
		var tw := s.create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE)
		tw.tween_property(s, "cam_zoom", s._cam_before["zoom"], 0.35)
		s.follow = s._cam_before["follow"]
		s._cam_before = {}
	plate_win.close()
	if s.dlg_panel != null:
		s.dlg_panel.visible = false
		s._refresh()


## 대화가 끝난 뒤 곁의 동료가 한마디씩(대화 데이터 after — after_talk.gd). 겹치지 않게 사이를 띄운다.
func _after_barks(data: Dictionary) -> void:
	var i := 0
	for b: Dictionary in AfterTalk.lines(s.world, data):
		var who: Node = b["who"]
		s.get_tree().create_timer(0.8 + 3.2 * i).timeout.connect(func() -> void:
			if is_instance_valid(who):
				EventBus.on_bark.emit(who, b["text"]))
		i += 1
