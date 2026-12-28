extends RefCounted
## 단축 막대 행동 고르기·실행, 칸 확정 실행, 칸 정보(우클릭), 반응·표면 이름 글.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const UiText := preload("res://scenes/ui/ui_text.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const NameTheft := preload("res://scripts/rules/name_theft.gd")
const SpellVariants := preload("res://scripts/rules/spell_variants.gd")

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


func _execute(cell: Vector2i) -> void:
	var g: Node = s.world["grid"]
	var c := s.selected
	var target: Node = g.creature_at(cell)
	if s.mode == "move" and s.preview_data.has("device") and s.preview_cell == cell:
		s.aim_ui._clear_preview()
		s.explore_ui.use_device(cell)
		return
	if s.mode == "move" and s.preview_data.has("loot") and s.preview_cell == cell:
		s.dialog_ui._open_loot(cell, g.corpse_at(cell) if s.preview_data["loot"] == "corpse" else null)
		s.aim_ui._clear_preview()
		return
	if s.mode == "move" and s.preview_data.has("dest") and s.preview_cell == cell:
		cell = s.preview_data["dest"]  # 막힌 칸·아군 칸을 눌렀으면 가장 가까운 닿는 칸으로
		target = null
	if s.mode == "move" and target == null:
		Combat.move(s.world, c, cell)
	elif target != null and target != c and not target.dead and ((s.mode == "move" and c.is_hostile_to(target)) or s.mode == "attack"):
		s.views[c].face_toward(cell)
		Combat.attack(s.world, c, target)
	elif s.mode == "shove" and target != null:
		if s.views.has(c):
			s.views[c].play_motion("shove")
		Combat.shove(s.world, c, target)
	elif s.mode == "jump":
		if s.views.has(c):
			s.views[c].hop_next = true
		Combat.jump(s.world, c, cell)
		if s.views.has(c):
			s.views[c].hop_next = false
	elif s.mode.begins_with("spell:"):
		var sid := s.mode.trim_prefix("spell:")
		var plan := Spellcasting.target_plan(c, sid)
		if int(plan["count"]) != 1:
			if s._picked_mode != s.mode:
				s._picked = []
				s._picked_mode = s.mode
			if plan["kind"] == "creature" and target == null:
				return
			if not plan["repeat"] and cell in s._picked:
				s._picked.erase(cell)  # 다시 누르면 빼기
			else:
				s._picked.append(cell)
			if int(plan["count"]) > 0 and s._picked.size() >= int(plan["count"]):
				s.turn_ctl._cast_picked()
			else:
				s._refresh()
			return
		Spellcasting.cast(s.world, c, sid, cell)
	s.map_view.refresh()
	s.aim_ui._clear_preview()
	s._refresh()
	if s.world["turns"].check_end():
		s.turn_ctl._advance()


func _on_info(pos: Vector2) -> void:
	var cell := s._pick(pos)
	var c: Node = s.world["grid"].creature_at(cell, true)
	if c == null:
		s.info_panel.visible = false
		return
	if c != s.selected:
		s.dialog_ui._open_examine(c)  # 길게 누르기 = 조사(BG3)
		return
	var conds: Array = c.conditions.map(func(i: Dictionary) -> String: return i["id"])
	s.info_label.text = "%s\n%s\n%s" % [c.label(), UiText.t("hp") % [c.hp, c.hp_max],
		UiText.t("info") % [c.ac(), c.speed(), ", ".join(conds) if not conds.is_empty() else UiText.t("none")]]
	s.info_panel.visible = true


# ======================================================================
# UI
# ======================================================================


## 단축 막대에서 행동을 골랐다: 자신 대상이면 바로 실행, 아니면 대상 고르기(미리보기 → 확정).
func _on_action(key: String) -> void:
	if s.selected == null or (s.busy and not s.exploring):
		return
	if not s.exploring and not s.world["turns"].is_current(s.selected):
		return
	if s.mode == "act:" + key:
		s._cancel_mode()  # 고른 칸을 다시 누르면 취소(터치에 Esc가 없다)
		return
	if s.exploring and key == "hide":  # 탐험 중 공용 행동 '숨기' = 은신 켜고 끄기(2026-12-12 — 눈 버튼 대신)
		s._toggle_sneak()
		s.hud.peek(key)
		return
	var why := Actions.unavailable(s.world, s.selected, key, s.exploring)
	if why != "":
		# 못 쓰는 행동: 들어가지 않고 거부음 + 이유(검토 2026-12-06 — 전엔 모드에 들어가 아무 일도 없었다)
		Sfx.play("ui_denied")
		s.notify.error(why)
		s.hotbar.shake(key)
		s.hud.peek(key)  # 못 쓰는 스킬도 설명은 보인다(이유와 함께)
		return
	if key == "speak_name":
		_speak_name()
		return
	var d := Actions.def_of(key)
	if d.get("target", "self") == "self" and not d.get("whirlwind", false):  # 소용돌이 공격은 닿는 칸을 보고 확정한다
		if (s.touch_ui or not SpellVariants.of(key.trim_prefix("spell:")).is_empty()) and s.armed_self != key:
			# 터치·갈래를 고르는 주문(화염 방패): 첫 누르기 = 고르고 설명 카드, 같은 칸 다시 누르기 = 실행
			s._cancel_mode()
			s.armed_self = key
			s.hotbar.selected_key = key
			s._refresh()
			return
		s.armed_self = ""
		_act_execute(key, s.world["grid"].cell_of(s.selected))
		s.hud.peek(key)
		return
	s.armed_self = ""
	s.mode = "act:" + key
	s.hotbar.selected_key = key
	s.aim_ui._clear_preview()
	s._refresh()


## 이름 불러 주기(name_theft.gd): 창에서 고른 말로 부른다. 고르기 전에는 아무것도 쓰지 않는다.
var name_win: Control


func _speak_name() -> void:
	if name_win != null and is_instance_valid(name_win) and name_win.visible:
		return
	var c := s.selected
	name_win = preload("res://scenes/ui/name_window.gd").open(s.ui.get_child(0), NameTheft.ask(s.world, c))
	var i: int = await name_win.chosen
	name_win = null
	if i < 0 or not is_instance_valid(c) or not s.world["turns"].is_current(c):
		return
	var t := NameTheft.victim(s.world)
	var r := NameTheft.call_out(s.world, c, i)
	s._notify(r)
	if r.get("ok", false):
		if s.views.has(c) and t != null:
			s.views[c].face_toward(s.world["grid"].cell_of(t))
		Sfx.play("far_bell" if r["right"] else "ui_denied")
	s._refresh()


func _act_execute(key: String, cell: Vector2i) -> void:
	if key == "jump" and s.views.has(s.selected):
		s.views[s.selected].hop_next = true  # 화면: 호를 그리며 날기
	var r: Dictionary = Actions.execute(s.world, s.selected, key, cell, s.exploring)
	if s.views.has(s.selected):
		s.views[s.selected].hop_next = false
	s._notify(r)
	if r.get("ok", false) and s.world["grid"].creature_at(cell) != null and cell != s.world["grid"].cell_of(s.selected):
		s.views[s.selected].face_toward(cell)
	s.mode = "move"
	s.armed_self = ""
	s.hotbar.selected_key = ""
	s.map_view.refresh()
	s.aim_ui._clear_preview()
	s._refresh()
	if s.exploring:
		s._check_combat()
	elif s.world["turns"].check_end():
		s.turn_ctl._advance()


## 칸 반응 미리보기 글(데이터 id 대신): "<지금 칸> → <바뀐 뒤>" — 표면·구름 이름은 surfaces.json, 재질 반응은 '가연성 바닥'.
func _reaction_label(r: Dictionary) -> String:
	var res: Dictionary = r.get("result", {})
	var sid: String = s.world["grid"].surface_id(r["cell"])
	var before := _surface_name(sid) if sid != "" else UiText.t("flammable_ground")
	var after := ""
	if res.has("replace_surface"):
		after = _surface_name(str(res["replace_surface"]))
	elif res.has("create_surface"):
		after = _surface_name(str(res["create_surface"]))
	elif res.has("create_cloud"):
		after = _surface_name(str(res["create_cloud"]))
	elif res.get("remove_surface", false):
		after = UiText.t("surface_gone")
	else:
		after = UiText.t("surface_unchanged")
	return "%s → %s" % [before, after]


func _surface_name(id: String) -> String:
	var e := RulesDB.get_entry("surface", id)
	return UiText.name_of(e["name"]) if e.has("name") else id
