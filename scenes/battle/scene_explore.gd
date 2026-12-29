extends RefCounted
## 탐험 중 칸 행동(살펴보기·열기·함정·도약·다가가기)과 WASD 걷기.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const Pickpocket := preload("res://scripts/rules/pickpocket.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const TalkSpots := preload("res://scripts/rules/talk_spots.gd")
const Doors := preload("res://scripts/rules/doors.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const CheckHelp := preload("res://scripts/rules/check_help.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const DeviceText := preload("res://scenes/ui/device_text.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const TalkReach := preload("res://scripts/rules/talk_reach.gd")
const CompanionTalk := preload("res://scripts/rules/companion_talk.gd")

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


## 탐험 중 WASD = 고른 캐릭터 직접 걷기(컨트롤러식, 화면 기준 — 카메라 회전 없음: W 북·S 남·A 서·D 동, 둘 누르면 대각선).
## 누르고 있는 동안 걸음이 끝나 갈 때마다 한 칸씩. 묶인 파티원은 따라온다(Exploration.step_dir).
func _wasd_walk() -> void:
	if not s.exploring or s.cut.playing or s.dlg != null or s.selected == null or s.selected.team != "party" or not s.views.has(s.selected):
		return
	if (s.sheet != null and s.sheet.visible) or (s.spellbook != null and s.spellbook.visible) or (s.level_win != null and s.level_win.visible):
		return
	var fo := s.get_viewport().gui_get_focus_owner()
	if fo is LineEdit or fo is TextEdit:
		return
	var d := Vector2i.ZERO
	if Input.is_physical_key_pressed(KEY_W):
		d.y -= 1
	if Input.is_physical_key_pressed(KEY_S):
		d.y += 1
	if Input.is_physical_key_pressed(KEY_A):
		d.x -= 1
	if Input.is_physical_key_pressed(KEY_D):
		d.x += 1
	if d == Vector2i.ZERO:
		return
	if s.explore.live:
		s.explore.take_lead(s.selected)
		if s.explore.push_dir(s.selected, d):
			s.follow = true
			s.aim_ui._clear_preview()
		return
	if s.views[s.selected].steps_left() > 1:
		return
	if s.explore.step_dir(s.selected, d):
		s.follow = true
		s.aim_ui._clear_preview()
		s._refresh()
		s._check_combat()


# ======================================================================
# 턴 흐름
# ======================================================================


func _trap_at(cell: Vector2i) -> Dictionary:
	for t: Dictionary in s.world.get("traps", []):
		if t.get("found", false) and t["state"] == "armed" and Vector2i(int(t["cell"][0]), int(t["cell"][1])) == cell:
			return t
	return {}


func _examine_at(cell: Vector2i) -> Dictionary:
	for e: Dictionary in s.world.get("examines", []):
		if Interact.examine_open(s.world, e) and Vector2i(int(e["cell"][0]), int(e["cell"][1])) == cell:
			return e
	return {}


## 칸에 열 수 있는 것: "corpse"(뒤질 시체) / "loot"(잠기지 않은 상자) / ""
func _loot_kind(cell: Vector2i) -> String:
	var g: Node = s.world["grid"]
	var corpse: Node = g.corpse_at(cell)
	if corpse != null and g.creature_at(cell) == null and not corpse in s.party and (not Interact.corpse_contents(corpse).is_empty() or Interact.corpse_item(corpse) != ""):
		return "corpse"
	var obj: Dictionary = g.object_at(cell)
	if not obj.get("lock", {}).get("locked", false) and not obj.get("loot", {}).is_empty():
		return "loot"
	return ""


## 칸에서 할 수 있는 탐험 행동: {"kind", ...}
func _explore_action(cell: Vector2i) -> Dictionary:
	var g: Node = s.world["grid"]
	var target: Node = g.creature_at(cell)
	TalkSpots.refresh(s.world)
	if target != null and target != s.selected:
		var cid := CompanionTalk.talk_id(s.world, s.selected, target)
		if cid != "":
			return {"kind": "talk", "creature": target, "dialogue": cid}  # 캠프의 동료 — 대기 동료는 대화 안에서 교대
		if Pickpocket.problem(s.world, s.selected, target) == "":
			return {"kind": "pick", "creature": target}  # 숨어서 다가간다 — 말을 걸려면 은신을 끈다
		if s.world.get("at_camp", false) and target in s.world.get("roster", []):
			return {"kind": "swap", "creature": target}
		if target.has_meta("dialogue") and not target.dead and target.team != "party" and not target.get_meta("dialogue_done", false):
			var aware: bool = target.awareness.values().any(func(a: Dictionary) -> bool: return a.get("state", "") == "alerted")
			if not aware:
				return {"kind": "talk", "creature": target}
		if s.selected.is_hostile_to(target) and not target.dead:
			return {"kind": "attack", "creature": target}
		if target in s.party:
			return {"kind": "move"}  # 파티원이 선 칸: 걸어가면 자리를 바꾼다(자유 탐험)
		return {}
	var corpse: Node = g.corpse_at(cell)
	if corpse != null and target == null and not corpse in s.party and (not Interact.corpse_contents(corpse).is_empty() or Interact.corpse_item(corpse) != ""):
		return {"kind": "corpse", "creature": corpse}
	var obj: Dictionary = g.object_at(cell)
	if Doors.is_door(obj) and not Doors.is_locked(obj):
		return {"kind": "door", "obj": obj}  # 문 여닫기(옆 칸까지 걸어가서 — 행동 없음, BG3)
	if Levers.is_lever(obj) and not Levers.is_spent(obj):
		return {"kind": "lever", "obj": obj}  # 레버 당기기(옆 칸에서만 — 원거리로는 못 당김)
	if FloorLinks.is_stair(obj):
		return {"kind": "stair", "obj": obj}  # 층 사이 계단·사다리·동굴 입구(옆 칸이나 그 칸에서 — floor_links.gd)
	if obj.get("lock", {}).get("locked", false):
		return {"kind": "lock", "obj": obj}
	if not obj.get("loot", {}).is_empty():
		return {"kind": "loot", "obj": obj}
	var t := _trap_at(cell)
	if not t.is_empty():
		return {"kind": "disarm", "trap": t}
	var spot := TalkSpots.at_cell(s.world, cell, s.selected)
	if spot != "":
		return {"kind": "speak", "dialogue": spot}  # 죽은 자에게 묻는다(talk_spots.gd)
	var e := _examine_at(cell)
	if not e.is_empty():
		return {"kind": "examine", "examine": e}
	var fig := Figures.at_cell(s.world, cell)  # 그림으로 선 사람: 살아 있으면 말을 걸고, 굳었으면 들여다본다
	if fig.has("dialogue"):
		return {"kind": "speak", "dialogue": str(fig["dialogue"])}
	if not fig.is_empty() and not Figures.look_of(str(s.world["map_id"]), fig).is_empty():
		return {"kind": "gaze", "figure": fig}
	return {"kind": "move"}


## 도약 착지 칸 land에서 cell까지 걸어갈 길(미리보기 선 — Exploration._jump_spot과 같은 방법으로 잠깐 자리를 옮겨 찾는다)
func _walk_after(land: Vector2i, cell: Vector2i) -> Array:
	var g: Node = s.world["grid"]
	if land == cell:
		return []
	var saved: Vector2i = g.cell_of(s.selected)
	g._placement[s.selected]["cell"] = land
	var p: Dictionary = g.find_path(s.selected, cell, -1, s.party)
	g._placement[s.selected]["cell"] = saved
	return p.get("path", [cell])


func _explore_preview(cell: Vector2i) -> Dictionary:
	var g: Node = s.world["grid"]
	var a := _explore_action(cell)
	var lines: PackedStringArray = []
	var out := {"valid": true}
	match a.get("kind", ""):
		"move":
			if g.blocks_movement(cell):
				# 벽·막힌 칸을 누르면 BG3처럼 가장 가까운 닿는 칸까지 간다
				var near := _nearest_open(cell)
				if near.x < 0:
					return {"valid": false}
				out["dest"] = near
				cell = near
			var p: Dictionary = g.find_path(s.selected, cell, -1, s.party)
			if p.is_empty():
				var land: Vector2i = s.explore._jump_spot(s.selected, cell, s.party)
				if land.x < 0:
					return {"valid": false, "text": UiText.t("blocked") % "-"}
				out["path"] = [land] + _walk_after(land, cell)
				out["jump"] = 1
				var drop: int = g.height(g.cell_of(s.selected)) - g.height(land)
				lines.append(UiText.t("jump"))
				if drop >= 2:
					lines.append(UiText.t("fall") % drop)
			else:
				out["path"] = p["path"]
			if s.selected.sneaking:
				lines.append(UiText.t("sneaking"))
		"attack":
			lines.append(UiText.t("strike_here"))
			var eyes: int = load("res://scripts/rules/witness.gd").onlookers(s.world, s.selected, a["creature"])
			lines.append(UiText.t("strike_eyes") % eyes if eyes > 0 else UiText.t("strike_alone"))
			if s.selected.sneaking:
				lines.append(UiText.t("surprise_hint"))
		"talk":
			lines.append(UiText.t("talk") % a["creature"].label())
		"pick":
			lines.append(UiText.t("pick_title") % a["creature"].label())
			lines.append(UiText.t("pick_hint"))
		"speak":
			lines.append(UiText.t("talk") % UiText.name_of(RulesDB.get_entry("dialogue", a["dialogue"])["speaker"]))
		"gaze":
			lines.append(UiText.t("gaze"))
		"swap":
			lines.append(UiText.t("swap") % [s.selected.label(), a["creature"].label()])
		"lock":
			var lk: Dictionary = a["obj"]["lock"]
			var pv := Interact.preview_check(s.selected, "dex", "sleight_of_hand", int(lk["dc"]))
			lines.append(UiText.t("pick_lock") % [int(lk["dc"]), roundi(pv["chance"] * 100), Interact.count(s.world, "thieves_tools", s.selected)])
		"corpse":
			lines.append(UiText.t("loot_corpse"))
		"door":
			lines.append(UiText.t("door_close") if Doors.is_open(a["obj"]) else UiText.t("door_open"))
		"lever":
			lines.append(lever_text(a["obj"]))
		"stair":
			lines.append(stair_text(a["obj"], false))
		"loot":
			lines.append(UiText.t("loot"))
			if a["obj"].get("owner", "") != "":
				lines.append(UiText.t("owned"))
				var eyes := Pickpocket.owner_watchers(s.world, s.selected, str(a["obj"]["owner"]))
				if not eyes.is_empty():
					lines.append(UiText.t("pick_watched") % ", ".join(eyes.map(func(o: Node) -> String: return o.label())))
		"disarm":
			var t: Dictionary = a["trap"]
			var pv := Interact.preview_check(s.selected, "dex", "sleight_of_hand", int(t["dc_disarm"]))
			lines.append(UiText.t("disarm") % [int(t["dc_disarm"]), roundi(pv["chance"] * 100), Interact.count(s.world, "trap_disarm_kit", s.selected)])
		"examine":
			var e: Dictionary = a["examine"]
			var pv := Interact.preview_check(s.selected, e.get("ability", "int"), e.get("skill", "investigation"), int(e["dc"]))
			lines.append(UiText.t("examine") % [UiText.name_of(e.get("name", {"ko": e["id"], "en": e["id"]})), int(e["dc"]), roundi(pv["chance"] * 100)])
		_:
			return {"valid": false}
	out["text"] = "\n".join(lines)
	return out


## 대상 옆까지 걸어간다(이미 옆이면 그대로). 결과: 옆에 섰는가.
## 막힌 칸(벽·막는 물체·다른 산 생물) 대신 갈 칸: 그 칸에서 가장 가까운(3칸 안) 걸어서 닿는 빈 칸, 같으면 길이 짧은 칸. 없으면 (-1, -1).
func _nearest_open(cell: Vector2i) -> Vector2i:
	var g: Node = s.world["grid"]
	if s.selected == null or not g.in_bounds(cell):
		return Vector2i(-1, -1)
	var me: Vector2i = g.cell_of(s.selected)
	for r in range(1, 4):
		var best := Vector2i(-1, -1)
		var best_key := Vector2(INF, INF)
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				var n := cell + Vector2i(dx, dy)
				if not g.in_bounds(n) or g.blocks_movement(n):
					continue
				var o: Node = g.creature_at(n)
				if o != null and o != s.selected:
					continue
				var cost := 0
				if n != me:
					var p: Dictionary = g.find_path(s.selected, n, -1, s.party)
					if p.is_empty():
						continue
					cost = int(p["cost"])
				var key := Vector2(Vector2(n - cell).length(), cost)
				if key < best_key:
					best_key = key
					best = n
		if best.x >= 0:
			return best
	return Vector2i(-1, -1)


## 옆에 닿았으면 손을 뻗는 몸짓(열기·당기기 interact, 바닥에서 줍기·함정 pickup) — 규칙 시간은 쓰지 않는다
func _reach(cell: Vector2i, motion := "interact") -> bool:
	if not _approach(cell):
		return false
	var v: Node = s.views.get(s.selected)
	if v != null and v.has_method("play_motion") and not v.is_moving():
		v.face_toward(cell)
		v.play_motion(motion)
	return true


func _approach(cell: Vector2i) -> bool:
	var g: Node = s.world["grid"]
	if g.distance(g.cell_of(s.selected), cell) <= 1:
		return true
	var best := Vector2i(-1, -1)
	var best_cost := 1 << 20
	for dy in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			var n: Vector2i = cell + Vector2i(dx, dy)
			if n == cell or not g.in_bounds(n) or g.blocks_movement(n) or (g.creature_at(n) != null and g.creature_at(n) != s.selected):
				continue
			var p: Dictionary = g.find_path(s.selected, n, -1, s.party)
			if not p.is_empty() and int(p["cost"]) < best_cost:
				best_cost = int(p["cost"])
				best = n
	if best.x < 0:
		s._notify({"ok": false, "reason": UiText.t("cant_reach")})
		return false
	if s.explore.live:
		# 자유 탐험: 옆 칸까지 걸어가서 도착하면 같은 행동을 다시(그때는 옆이라 바로 한다)
		var who: Node = s.selected
		s.explore.take_lead(s.selected)
		if not s.explore.walk_to(s.selected, best, Vector2(-1, -1), func() -> void:
			if s.selected == who and not s.world["turns"].in_combat and g.distance(g.cell_of(who), cell) <= 1:
				_explore_execute(cell)):
			s._notify({"ok": false, "reason": UiText.t("cant_reach")})
		return false
	s.explore.move_to(s.selected, best)
	return g.distance(g.cell_of(s.selected), cell) <= 1 and not s.world["turns"].in_combat


## 말 걸기: 창살 너머로 통하면 그 자리에서(멀면 창살 앞까지 걸어가서), 아니면 옆 칸까지
func _approach_talk(cell: Vector2i) -> bool:
	var at := TalkReach.spot(s.world, s.selected, cell, s.party)
	if at.x < 0:
		return _approach(cell)
	if at == s.world["grid"].cell_of(s.selected):
		return true
	if not s.explore.live:
		s.explore.move_to(s.selected, at)
		return s.world["grid"].cell_of(s.selected) == at and not s.world["turns"].in_combat
	var who: Node = s.selected
	s.explore.take_lead(who)
	s.explore.walk_to(who, at, Vector2(-1, -1), func() -> void:
		if s.selected == who and not s.world["turns"].in_combat and s.world["grid"].cell_of(who) == at:
			_explore_execute(cell))
	return false


func _explore_execute(cell: Vector2i) -> void:
	s.follow = true
	var a := _explore_action(cell)
	var dest: Vector2i = s.preview_data.get("dest", cell) if s.preview_cell == cell else cell
	s.aim_ui._clear_preview()
	if a.get("kind", "") == "move" and dest != cell:
		cell = dest  # 막힌 칸을 눌렀으면 가장 가까운 닿는 칸으로
	match a.get("kind", ""):
		"move":
			if s.explore.live:
				s.explore.take_lead(s.selected)
				s.explore.walk_to(s.selected, cell, s._last_point if Vector2i(floori(s._last_point.x), floori(s._last_point.y)) == cell else Vector2(-1, -1))
			else:
				s.explore.move_to(s.selected, cell)
		"attack":
			if _approach(cell):  # 옆까지 가서 때린다 — 싸움이 열리는지는 누가 보았는지로(witness.gd)
				s.act_ui._act_execute("attack", cell)
		"talk":
			if _approach_talk(cell):
				s.dialog_ui._open_dialogue(a.get("dialogue", a["creature"].get_meta("dialogue", "")), a["creature"])
		"pick":
			if _approach(cell):
				s.dialog_ui.open_pick(s.selected, a["creature"])
		"speak":
			if _approach(cell):
				s.dialog_ui._open_dialogue(a["dialogue"], null)
		"gaze":
			if _approach(cell):
				s.hud.narration.tell(UiText.name_of(Figures.look_of(str(s.world["map_id"]), a["figure"])), "")
		"swap":
			var other: Node = a["creature"]
			if Progression.swap(s.world, s.selected, other):
				s.party = s.world["party"]
				s.explore.party = s.party.duplicate()
				s.explore.leader = other
				s.selected = other
		"lock":
			if _reach(cell, "pick_lock" if str(a["obj"]["lock"].get("key", "")) == "" or Interact.count(s.world, a["obj"]["lock"]["key"]) <= 0 else "interact"):
				var lk: Dictionary = a["obj"]["lock"]
				var c0: Node = s.selected
				var open_with := func(res: Dictionary) -> void:
					var r := Interact.open_lock(s.world, c0, cell, {} if res.is_empty() else {"result": res})
					if r.get("success", false):
						Sfx.play("unlock")
					if r.get("success", false) and a["obj"].has("art_open") and not Doors.is_door(a["obj"]):
						a["obj"]["art"] = a["obj"]["art_open"]
					s._notify(r)
					if r.has("check"):
						s.hud.narration.tell(DeviceText.lock(r["success"]))
					if r.get("success", false) and not a["obj"].get("loot", {}).is_empty():
						s.dialog_ui._open_loot(cell, null)  # 열었으면 바로 전리품 창
					s.map_view.refresh()
					s._refresh()
				if lk.get("key", "") != "" and Interact.count(s.world, lk["key"]) > 0:
					open_with.call({})
				elif Interact.count(s.world, "thieves_tools", s.selected) <= 0:
					s._notify({"ok": false, "reason": "도둑 도구가 없다"})
				else:
					s.dialog_ui._visible_roll(c0, "dex", "sleight_of_hand", int(lk["dc"]), UiText.t("pick_lock").get_slice(" DC", 0), open_with)
		"door", "lever", "stair":
			if _reach(cell, "pull" if Levers.is_lever(s.world["grid"].object_at(cell)) else "interact"):
				use_device(cell)
		"loot":
			if _reach(cell, "open_lid" if s.world["grid"].object_at(cell).has("art_open") else "pickup"):
				s.dialog_ui._open_loot(cell, null)  # BG3식 전리품 창(칸을 누르면 가져감)
		"corpse":
			if _reach(cell, "search"):
				s.dialog_ui._open_loot(cell, a["creature"])
		"disarm":
			if _reach(cell, "pick_lock"):
				var trap: Dictionary = a["trap"]
				var c1: Node = s.selected
				if Interact.count(s.world, "trap_disarm_kit", s.selected) <= 0:
					s._notify({"ok": false, "reason": "함정 해체 도구가 없다"})
				elif trap.get("retry_blocked", false):
					s._notify({"ok": false, "reason": "이 함정은 다시 시도할 수 없다"})
				else:
					s.dialog_ui._visible_roll(c1, "dex", "sleight_of_hand", int(trap["dc_disarm"]), UiText.t("disarm").get_slice(" DC", 0), func(res: Dictionary) -> void:
						var dis := Interact.disarm(s.world, c1, trap, {"result": res})
						s._notify(dis)
						if dis.has("check"):
							s.hud.narration.tell(DeviceText.trap(dis["success"]))
						s.map_view.refresh()
						s._refresh())
		"examine":
			if _reach(cell, "read"):
				var ex: Dictionary = a["examine"]
				var c2: Node = s.selected
				var look := func(res: Dictionary) -> void:
						var r := Interact.examine(s.world, c2, ex, {"result": res})
						if r.get("ok", false):
							var txt: Dictionary = r["result"].get("text", {})
							if not txt.is_empty():
								Dice.log_text(UiText.name_of(txt))
								s.hud.narration.tell(UiText.name_of(txt), UiText.name_of(ex.get("name", {})))
						s._notify(r)
						s._refresh()
				if int(ex["dc"]) <= 0:
					look.call({})  # 굴릴 것 없이 읽힌다
				else:
					s.dialog_ui._visible_roll(c2, ex.get("ability", "int"), ex.get("skill", "investigation"), int(ex["dc"]), UiText.name_of(ex.get("name", {"ko": ex["id"], "en": ex["id"]})), look)
	s.map_view.refresh()
	s._refresh()
	s._check_combat()


## 장치 쓰기(문 여닫기·레버 당기기 — 탐험·턴제 공용, 옆 칸에서, 행동 없음). 실패하면 이유 알림.
func use_device(cell: Vector2i) -> void:
	if FloorLinks.is_stair(s.world["grid"].object_at(cell)):
		_use_stair(cell)
		return
	var obj: Dictionary = s.world["grid"].object_at(cell)
	var lever := Levers.is_lever(obj)
	if lever and Levers.needs_check(obj):
		var who: Node = s.selected
		var why := Levers.why_not(s.world, cell, who)
		if why != "":
			s._notify({"ok": false, "reason": why})
			return
		var ck: Dictionary = obj["lever"]["check"]
		s.dialog_ui._visible_roll(who, str(ck["ability"]), str(ck["skill"]), int(ck["dc"]), lever_name(obj), func(res: Dictionary) -> void:
			var done := Levers.attempt(s.world, cell, who, {"result": res})
			if not done.get("success", true):
				done["tell"] = DeviceText.lever_fail(obj["lever"])
			_device_done(true, done), CheckHelp.of(s.world, ck, who))
		return
	_device_done(lever, Levers.pull(s.world, cell, s.selected) if lever else Doors.toggle(s.world["grid"], cell, s.selected))


func lever_name(obj: Dictionary) -> String:
	return UiText.name_of(obj["lever"]["verb"]) if obj["lever"].has("verb") else UiText.t("lever_pull")


## 장치 미리보기 글 — 판정 장치면 DC·성공률(전투 중이면 행동 1회)까지
func lever_text(obj: Dictionary) -> String:
	if not Levers.needs_check(obj):
		return lever_name(obj)
	var ck: Dictionary = obj["lever"]["check"]
	var pv := Interact.preview_check(s.selected, str(ck["ability"]), str(ck["skill"]), int(ck["dc"]), 0.0, CheckHelp.mode(CheckHelp.of(s.world, ck, s.selected)))
	return UiText.t("lever_check_fight" if s.world["turns"].in_combat else "lever_check") % [lever_name(obj), int(ck["dc"]), roundi(pv["chance"] * 100)]


func _device_done(lever: bool, r: Dictionary) -> void:
	if r.get("ok", false) and not r.get("success", true):
		if s.notify != null:
			s.notify.push("lever_fail", str(r.get("tell", UiText.t("failure"))))
	elif r.get("ok", false):
		Sfx.play("unlock" if lever else "door_open")
		if lever and s.notify != null:
			for n: String in r.get("notes", []):
				s.notify.push("lever_" + n, n)  # 연결 결과(문이 열렸다 등)
	else:
		s._notify(r)
	s.map_view.refresh()
	s._refresh()
	s._check_combat()


## 계단·사다리 미리보기 글(전투면 이동력 비용을 붙인다)
func stair_text(obj: Dictionary, fight: bool) -> String:
	var st: Dictionary = obj.get("stair", {})
	var nm: Dictionary = st.get("name", {})
	var label := UiText.name_of(nm) if not nm.is_empty() else UiText.t("stair_" + str(st.get("kind", "stairs")))
	return UiText.t("stair_use") % [label, int(st.get("cost", 1))] if fight else label


## 층 연결 쓰기: 자유 탐험이면 묶인 파티원이 함께 건너가고, 전투면 고른 캐릭터만 이동력을 써서(floor_links.gd).
## 건물 위층 구역이 그 집 자리에서 떨어진 칸 수(본 지역·동굴·지하 = 0)
func _over_shift(cell: Vector2i) -> Vector2i:
	var over: Dictionary = FloorLinks.floor_of(s.world, cell).get("over", {})
	return Vector2i(int(over.get("dx", 0)), int(over.get("dy", 0)))


func _use_stair(cell: Vector2i) -> void:
	var fight: bool = s.world["turns"].in_combat
	var followers: Array = []
	if not fight and s.explore != null:
		for p: Node in s.party:
			if p != s.selected and s.explore.linked.get(p, false) and s.explore.linked.get(s.selected, false):
				followers.append(p)
		for p: Node in [s.selected] + followers:
			s.explore.stop_walk(p)
	var g: Node = s.world["grid"]
	var was := _over_shift(g.cell_of(s.selected))
	var r: Dictionary = FloorLinks.use(s.world, cell, s.selected, followers)
	if not r.get("ok", false):
		s._notify(r)
		return
	Sfx.play("door_open")
	for p: Node in r.get("moved", []):
		if s.views.has(p):
			s.views[p].snap()
	if s.selected != null and s.views.has(s.selected):
		var now := _over_shift(g.cell_of(s.selected))
		if now != was:  # 건물 위층: 화면은 제자리 — 카메라만 층 구역만큼 옮기고 천천히 따라간다
			s.cam_target += Vector3(now.x - was.x, 0, now.y - was.y)
		else:
			s.cam_target = s.views[s.selected].position + s.FOLLOW_UP  # 다른 층(동굴·지하)은 카메라가 바로 건너간다
	s.map_view.refresh()
	s._refresh()
	s._check_combat()
