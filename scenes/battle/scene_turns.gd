extends RefCounted
## 턴 진행(_advance)·수동 턴제·턴 종료·전투 WASD 한 걸음·모은 대상으로 시전.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const UiText := preload("res://scenes/ui/ui_text.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const STEP_DIR := {KEY_W: Vector2i(0, -1), KEY_S: Vector2i(0, 1), KEY_A: Vector2i(-1, 0), KEY_D: Vector2i(1, 0)}

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


func _advance() -> void:
	var tm: Node = s.world["turns"]
	var steps_left := int(s.args.get("steps", "-1"))
	while tm.in_combat:
		var group: Array = tm.current_group()
		if group.is_empty():
			break
		# 쓰러진 파티원(사망 내성은 턴 시작에 이미 굴림)은 할 수 있는 것이 없다 — 플레이어가 턴 끝을 누르지 않아도 넘긴다(2026-12-05)
		var downed: Array = group.filter(func(m: Node) -> bool: return m.team == "party" and not m.has_meta("summoner") and not m.has_meta("ally") and m.is_down())
		if not downed.is_empty():
			for m: Node in downed:
				tm.end_turn(m)
			continue
		while s.cut.check():  # 싸움터가 바뀌는 장면(combat 컷신)
			await s.get_tree().process_frame
		var c: Node = group[0]
		var ai: bool = c.team != "party" or c.has_meta("summoner") or c.has_meta("ally") or s.args.has("autoplay") or steps_left > 0
		if not ai:
			if not group.has(s.selected):
				s.selected = group[0]
			s.busy = false
			s._refresh()
			if s.args.has("select"):
				# 캡처용: --shot이면 차례가 아니어도 그 캐릭터를 고른다
				for m: Node in (s.party if s.args.has("shot") else group):
					if m.name == s.args["select"]:
						s.selected = m
			if s.args.has("precast"):
				# 시험용: --precast=주문@x,y[;주문@x,y]
				var pc: Node = s.selected
				for o: Node in s.party:
					if o.name == s.args.get("select", ""):
						pc = o
				for part: String in s.args["precast"].split(";"):
					var sp: PackedStringArray = part.split("@")
					var xy: PackedStringArray = sp[1].split(",")
					pc.spells.append(sp[0])
					pc.reset_turn()
					var pr: Dictionary = Spellcasting.cast(s.world, pc, sp[0], Vector2i(int(xy[0]), int(xy[1])))
					if not pr.get("ok", false):
						print("precast ", sp[0], ": ", pr.get("reason", ""))
				s.args.erase("precast")
				s.map_view.refresh()
			if s.args.has("mode"):
				s.mode = s.args["mode"]
				if s.mode.begins_with("act:"):
					s.hotbar.selected_key = s.mode.trim_prefix("act:")
					s.hotbar.tab = "spells" if s.mode.begins_with("act:spell:") else s.hotbar.tab
			s._refresh()
			if s.args.has("preview"):
				var p: PackedStringArray = s.args["preview"].split(",")
				if p.size() == 2:
					s.aim_ui._show_preview(Vector2i(int(p[0]), int(p[1])))
				else:
					for o: Node in s.party + s.foes:
						if o.name == s.args["preview"]:
							s.aim_ui._show_preview(s.world["grid"].cell_of(o))
			return
		s.busy = true
		s.selected = c
		s._refresh()
		if not s.args.has("fast") and steps_left < 0 and s._party_sees(c):
			await s.get_tree().create_timer(0.6).timeout  # 파티가 못 보는 적(안개·어둠·숨음)은 쉼 0(검토 P2-9)
		await s.flow._ai_turn(c)
		s._refresh()
		if tm.in_combat:
			tm.end_turn(c)
		if steps_left > 0:
			steps_left -= 1
			s.args["steps"] = str(steps_left)
	s.busy = false
	s._refresh()
	if not tm.in_combat and tm.result == "fled":
		# 빠져나왔다(zone_escape.gd): 승리도 패배도 아니다 — 바로 탐험으로
		s._flash_banner(UiText.t("fled"), 2.2)
		s.flow._autosave()
		if not s.args.has("autoplay"):
			_back_to_explore()
	elif not tm.in_combat:
		s.banner.add_theme_color_override("font_color", S.GOLD)
		s.banner.text = UiText.t("victory") if tm.result == "victory" else UiText.t("defeat")
		s.banner.visible = tm.result == "victory" or s.args.has("autoplay")
		if tm.result == "victory":
			s.flow._autosave()
		if tm.result != "victory" and not s.args.has("autoplay"):
			s.defeat_win.open(SaveGame.latest() != "")
			s.defeat_win.move_to_front()
		if tm.result == "victory":
			# 승리 배너는 마지막 적 연출(느린 화면) 뒤에 페이드로 떠서 2.2초 머문다(검토 P2-5)
			var wait: float = s.vfx.finale_t if s.vfx != null else 0.0
			s.vfx.finale_t = 0.0
			s.banner.modulate.a = 0.0
			var btw := s.banner.create_tween()
			btw.tween_interval(wait)
			btw.tween_property(s.banner, "modulate:a", 1.0, 0.35)
			btw.tween_interval(2.2)
			btw.tween_property(s.banner, "modulate:a", 0.0, 0.4)
			btw.tween_callback(func() -> void:
				if s.banner.text == UiText.t("victory"):
					s.banner.visible = false
				s.banner.modulate.a = 1.0)
		Sfx.play("victory" if tm.result == "victory" else "defeat", {"delay": 0.5})  # 마지막 쓰러짐 소리 뒤에
		if tm.result == "victory" and not s.args.has("autoplay"):
			# 이기면 탐험으로 돌아간다(경험치·구역 보상)
			_back_to_explore()


func _back_to_explore() -> void:
	s.exploring = true
	s.explore.check_zone_rewards()
	s.selected = s.party.filter(func(p: Node) -> bool: return not p.dead)[0]
	s.explore.leader = s.selected
	s.mode = "move"
	s._refresh()


## 모든 생물 HP 보기(H·화면 버튼 — 켜고 끄기).
## 수동 턴제 켜고 끄기(2026-12-05, B16 — 룰북 5단계 '탐험 중 버튼으로 턴제 전환'). 진짜 전투 중에는 아무것도 안 한다.
func _toggle_turn_mode() -> void:
	var tm: Node = s.world["turns"]
	if s.manual_on and tm.mode == "manual":
		if s.busy:
			return
		s.aim_ui._clear_preview()
		tm.end_manual()
		s.manual_on = false
		s.exploring = true
		if s.selected == null or s.selected.dead:
			s.selected = s.party.filter(func(p: Node) -> bool: return not p.dead)[0]
		s.explore.leader = s.selected
		s.mode = "move"
		s._flash_banner(UiText.t("turn_mode_off"))
	elif s.exploring and not tm.in_combat and s.dlg == null:
		if s.explore != null:
			s.explore.stop_all()
			s.explore.pos.clear()  # 턴제는 칸 가운데에서
		var members: Array = s.party.filter(func(p: Node) -> bool: return not p.dead and s.world["grid"].has_creature(p))
		if members.is_empty():
			return
		s.exploring = false
		s.manual_on = true
		tm.start_manual(members)
		s.selected = null
		s._flash_banner(UiText.t("turn_mode_on"))
		_advance()
	if s.turn_btn != null:
		s.turn_btn.button_pressed = s.manual_on
	s._refresh()


## 수동 턴제 중 적이 알아채거나 적대 행동을 하면 진짜 전투가 된다 — 화면도 전투로(_process가 본다).
func _check_manual_turn() -> void:
	if not s.manual_on or s.world["turns"].mode == "manual":
		return
	s.manual_on = false
	if s.turn_btn != null:
		s.turn_btn.button_pressed = false
	if s.world["turns"].in_combat:
		s.flow._combat_intro()
		if not s.busy:
			s.selected = null
			_advance()


func _end_turn() -> void:
	if s.busy or s.selected == null:
		return
	s.aim_ui._clear_preview()
	s.world["turns"].end_turn(s.selected)
	s.selected = null
	_advance()


func _combat_step(key: Key) -> void:
	if s.busy or s.dlg != null or s.selected == null or s.selected.team != "party" or not s.selected in s.world["turns"].current_group():
		return
	if (s.sheet != null and s.sheet.visible) or (s.spellbook != null and s.spellbook.visible):
		return
	var fo := s.get_viewport().gui_get_focus_owner()
	if fo is LineEdit or fo is TextEdit:
		return
	var d: Vector2i = STEP_DIR[key]
	for k: Key in STEP_DIR:
		var dk: Vector2i = STEP_DIR[k]
		if k != key and Input.is_physical_key_pressed(k) and dk.x * d.x + dk.y * d.y == 0:  # 수직인 키만(대각선)
			d += STEP_DIR[k]
	var c := s.selected
	var cell: Vector2i = s.world["grid"].cell_of(c) + d
	var p := Combat.preview_move(s.world, c, cell)
	if not p.get("valid", false) or int(p["cost"]) > int(c.turn.get("movement", 0)):
		s._notify({"ok": false, "reason": UiText.t("blocked") % "-"})
		return
	s.views[c].face_toward(cell)
	Combat.move(s.world, c, cell)
	s.follow = true
	s.map_view.refresh()
	s.aim_ui._clear_preview()
	s._refresh()
	if s.world["turns"].check_end():
		_advance()


## 모은 대상으로 시전(다 찼거나 Enter·[시전] — BG3식).
func _cast_picked() -> void:
	if s._picked.is_empty() or s.selected == null or not s._picked_mode.begins_with("spell:"):
		return
	var sid := s._picked_mode.trim_prefix("spell:")
	var plan := Spellcasting.target_plan(s.selected, sid)
	var opts := {}
	if plan["kind"] == "cell":
		if s._picked.size() > 1:
			opts["second_cell"] = s._picked[1]
	else:
		opts["targets"] = s._picked.map(func(cc: Vector2i) -> Node: return s.world["grid"].creature_at(cc)).filter(func(n: Variant) -> bool: return n != null)
	var aim: Vector2i = s._picked[0]
	s._picked = []
	s._picked_mode = ""
	if s.views.has(s.selected):
		s.views[s.selected].face_toward(aim)
	Spellcasting.cast(s.world, s.selected, sid, aim, opts)
	s.map_view.refresh()
	s.aim_ui._clear_preview()
	s._refresh()
	if s.world["turns"].check_end():
		_advance()
