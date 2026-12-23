extends RefCounted
## 대상 미리보기 → 확정(BG3 대상 막대·확률 칩·미리보기 계산).
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const S := preload("res://scenes/ui/ui_style.gd")

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


func _on_preview(pos: Vector2) -> void:
	if (s.busy and s.mode != "rt_move") or s.selected == null or s.dlg != null:
		return
	_show_preview(s._pick(pos))


func _show_preview(cell: Vector2i) -> void:
	s.preview_cell = cell
	s.preview_data = _compute_preview(cell)
	s.preview_data["spread"] = s.world["surfaces"].preview_spread()
	s.highlights.queue_redraw()
	var text: String = s.preview_data.get("text", "")
	s.tooltip_label.text = text
	s.tooltip_label.visible = text != ""
	var screen := s.camera.unproject_position(V.top(s.world["grid"], cell)) if s.world["grid"].in_bounds(cell) else Vector2.ZERO
	_show_target_info(cell, screen)
	s.tooltip.visible = text != "" or s.tp_chips.get_child_count() > 0
	s.tooltip.reset_size()
	var vp := s.tooltip.get_viewport_rect().size  # UI 창 크기(도트 화면 SubViewport가 아니라)
	s.tooltip.position = screen + Vector2(30, -100)  # 확률(큰 %) 바로 오른쪽
	if s.tooltip.position.x + s.tooltip.size.x > vp.x - 8:
		s.tooltip.position.x = screen.x - 34 - s.tooltip.size.x  # 오른쪽 끝이면 왼쪽으로
	s.tooltip.position.y = clampf(s.tooltip.position.y, 8.0, maxf(8.0, vp.y - s.tooltip.size.y - 8.0))


## BG3 대상 막대: 커서 아래 생물의 이름·레벨·HP·상태, 노리는 중이면 유리·불리·보정 칩과 커서 옆 확률.
func _show_target_info(cell: Vector2i, screen: Vector2) -> void:
	if s.target_panel == null:
		return
	var g: Node = s.world["grid"]
	var t: Node = g.creature_at(cell) if g.in_bounds(cell) else null
	for ch in s.tp_chips.get_children():
		s.tp_chips.remove_child(ch)  # 바로 빼야 칸 옆 상자 크기·보임이 이번 프레임에 맞는다
		ch.queue_free()
	if t == null or (t != s.selected and not s.views.has(t)) or (s.views.has(t) and not s.views[t].visible):
		s.target_panel.visible = false
		s.hit_label.visible = false
		s.hit_sub.visible = false
		return
	var info := Actions.target_info(t)
	s._tp_creature = t
	s.tp_name.text = "%s  %s" % [info["name"], UiText.t("level_short") % int(info["level"])]
	s.tp_bar.creature = t
	s.tp_bar.hp_override = int(info["hp"])
	s.tp_bar.max_override = maxi(1, int(info["hp_max"]))
	var col: Color = S.HP_ALLY if t.team == "party" else (S.HP_ENEMY if s.selected != null and s.selected.is_hostile_to(t) else S.MOVE)
	s.tp_bar.color = col
	# 피해 미리보기(검토 P2-2): 노리는 공격의 피해 범위만큼 깎일 몫이 깜박이고, 최대 피해로 쓰러뜨릴 수 있으면 '처치 가능'
	var dmg: Dictionary = s.preview_data.get("damage", {}) if t != s.selected else {}
	s.tp_bar.preview_min = int(dmg.get("min", 0))
	s.tp_bar.preview_max = int(dmg.get("max", 0))
	s.tp_bar.queue_redraw()
	var kill := not dmg.is_empty() and int(dmg.get("max", 0)) >= int(info["hp"]) + int(info["temp_hp"])
	s.tp_hp.text = "%d/%d%s" % [int(info["hp"]), int(info["hp_max"]), "  (+%d)" % int(info["temp_hp"]) if int(info["temp_hp"]) > 0 else ""]
	if kill:
		s.tp_hp.text += "   " + UiText.t("can_kill")
	for ch in s.tp_conds.get_children():
		ch.queue_free()
	for cd: Dictionary in info["conditions"]:
		var chip := _chip(UiText.name_of(cd["name"]), S.TEXT_DIM, "")
		var ic: TextureRect = preload("res://scenes/ui/status_icons.gd").icon_rect(str(cd.get("id", "")), 18, S.icon_material())
		if ic != null:  # 상태 아이콘 + 이름(BG3 대상 막대)
			var row := HBoxContainer.new()
			row.add_theme_constant_override("separation", 4)
			row.mouse_filter = Control.MOUSE_FILTER_IGNORE
			var lab: Label = chip.get_child(0)
			chip.remove_child(lab)
			row.add_child(ic)
			row.add_child(lab)
			chip.add_child(row)
		s.tp_conds.add_child(chip)
	var aiming := t != s.selected and not s.preview_data.is_empty()
	for r: Variant in (s.preview_data.get("advantage", []) if aiming else []):
		s.tp_chips.add_child(_chip(str(r), Color(0.35, 0.62, 0.36), "▲"))
	for r: Variant in (s.preview_data.get("disadvantage", []) if aiming else []):
		s.tp_chips.add_child(_chip(str(r), Color(0.72, 0.25, 0.22), "▼"))
	for m: Dictionary in (s.preview_data.get("mods", []) if aiming else []):
		s.tp_chips.add_child(_chip("%s %+d" % [m["text"], int(m["value"])], Color(0.35, 0.62, 0.36) if int(m["value"]) > 0 else Color(0.72, 0.25, 0.22), ""))
	s.target_panel.visible = true  # 경고(⚠)는 칸 옆 글 첫 줄에 있다
	var blocked: bool = s.preview_data.get("blocked", false)
	if aiming and s.preview_data.has("chance") and (s.preview_data.get("valid", false) or blocked):
		s.hit_label.text = "%d%%" % roundi(float(s.preview_data["chance"]) * 100)
		s.hit_label.position = screen + Vector2(-26, -96)
		s.hit_label.modulate = Color(1, 1, 1, 0.55) if blocked else Color.WHITE  # 가로막히면 흐리게
		s.hit_label.visible = true
		s.hit_sub.visible = blocked
		if blocked:
			s.hit_sub.reset_size()
			s.hit_sub.position = s.hit_label.position + Vector2(s.hit_label.size.x * 0.5 - s.hit_sub.size.x * 0.5, s.hit_label.size.y - 4)
	else:
		s.hit_label.visible = false
		s.hit_sub.visible = false


## 칩(BG3 유리·불리 표시): 색 테두리 둥근 판에 기호 + 글.
func _chip(text: String, color: Color, mark: String) -> Control:
	var p := PanelContainer.new()
	var sb := S.panel(10, color, Color(color, 0.28), 1)
	sb.set_content_margin_all(3)
	sb.content_margin_left = 8
	sb.content_margin_right = 8
	p.add_theme_stylebox_override("panel", sb)
	var l := Label.new()
	l.text = ("%s %s" % [mark, text]) if mark != "" else text
	l.add_theme_font_size_override("font_size", 13)
	l.add_theme_color_override("font_color", S.TEXT)
	p.add_child(l)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return p


func _clear_preview() -> void:
	s.preview_cell = Vector2i(-1, -1)
	s.preview_data = {}
	s.tooltip.visible = false
	if s.target_panel != null:
		s.target_panel.visible = false
		s.hit_label.visible = false
		s.hit_sub.visible = false
	s.router.previewed_cell = Vector2i(-1, -1)
	s.highlights.queue_redraw()


func _compute_preview(cell: Vector2i) -> Dictionary:
	var g: Node = s.world["grid"]
	var c := s.selected
	if not g.in_bounds(cell):
		return {}
	if s.mode == "rt_move":
		var rp: Dictionary = g.find_path(c, cell, -1, s.party)
		if rp.is_empty():
			return {"valid": false}
		return {"valid": true, "path": rp["path"].slice(0, int(s.explore.rt_budget.get(c, c.speed()))), "text": UiText.t("rt_move") % int(s.explore.rt_budget.get(c, c.speed()))}
	if s.mode.begins_with("act:"):
		var ap: Dictionary = Actions.preview(s.world, c, s.mode.trim_prefix("act:"), cell, s.exploring)
		var ao := {"valid": ap.get("valid", false), "text": "\n".join(PackedStringArray(ap.get("lines", [])))}
		for k: String in ["chance", "advantage", "disadvantage", "mods", "blocked", "damage"]:
			if ap.has(k):
				ao[k] = ap[k]
		if ap.has("warning"):
			ao["warning"] = ap["warning"]  # 아군·중립 공격 경고(BG3 — 붉은 표시)
			ao["text"] = "⚠ %s\n%s" % [ap["warning"], ao["text"]]
		for k: String in ["path", "path_from", "jump"]:
			if ap.has(k):
				ao[k] = ap[k]
		if ap.has("area"):
			ao["area"] = ap["area"]
			ao["partial"] = ap.get("partial", [])
			ao["shape"] = ap.get("shape", {})
		return ao
	if s.exploring:
		return s.explore_ui._explore_preview(cell)
	var target: Node = g.creature_at(cell)
	var lines: PackedStringArray = []
	var out := {"valid": true}
	var dev: Dictionary = g.object_at(cell)
	if s.mode == "move" and target == null and g.distance(g.cell_of(c), cell) <= 1 \
			and ((dev.has("lever") and not s.explore_ui.Levers.is_spent(dev)) or (dev.has("door") and not bool(dev.get("lock", {}).get("locked", false)))):
		# 턴제에서도 옆 문·레버는 행동 없이 쓴다(BG3 — doors.gd·levers.gd). 멀리 있는 닫힌 문은 그냥 걸어가면 들어서며 열린다.
		var dtext := s.explore_ui.lever_text(dev) if dev.has("lever") else (UiText.t("door_close") if dev["door"].get("open", false) else UiText.t("door_open"))
		return {"valid": true, "device": true, "text": dtext}
	if s.mode == "move" and (target == null or target == c) and g.distance(g.cell_of(c), cell) <= 1 and dev.has("stair"):
		return {"valid": true, "device": true, "text": s.explore_ui.stair_text(dev, true)}  # 층 연결(floor_links.gd — 이동력 소모)
	if s.mode == "move" and target == null:
		# 턴제(전투·수동 턴제)에서도 상자·시체를 연다(BG3 — 옆이면 행동 없이 전리품 창, 멀면 옆 칸까지 걷고 다시 누른다)
		var lk := s.explore_ui._loot_kind(cell)
		if lk != "":
			if g.distance(g.cell_of(c), cell) <= 1:
				return {"valid": true, "loot": lk, "text": UiText.t("loot_corpse") if lk == "corpse" else UiText.t("loot")}
			lines.append(UiText.t("loot_corpse") if lk == "corpse" else UiText.t("loot"))
	if s.mode == "move" and (target == null or (target != c and not c.is_hostile_to(target))) and (target != null or g.blocks_movement(cell)):
		# 벽·막힌 칸·아군이 선 칸: 가장 가까운 닿는 칸으로(BG3)
		var near := s.explore_ui._nearest_open(cell)
		if near.x < 0:
			return {"valid": false, "text": UiText.t("blocked") % "-"}
		out["dest"] = near
		cell = near
		target = null
	if s.mode == "move" and target == null:
		var p := Combat.preview_move(s.world, c, cell)
		if not p.get("valid", false) or p["cost"] > int(c.turn.get("movement", 0)):
			return {"valid": false, "text": UiText.t("blocked") % "-"}
		out["path"] = p["path"]
		out["oa"] = p["opportunity_attacks"].map(func(o: Dictionary) -> Vector2i: return o["cell"])
		lines.append(UiText.t("move_cost") % [p["cost"], int(c.turn["movement"]) - p["cost"]])
		if not out["oa"].is_empty():
			lines.append(UiText.t("opportunity") % out["oa"].size())
	elif target != null and target != c and not target.dead and ((s.mode == "move" and c.is_hostile_to(target)) or s.mode == "attack"):
		var p := Combat.preview_attack(s.world, c, target)
		if not p.get("valid", false):
			if p.get("blocked", false):
				return {"valid": false, "text": UiText.t("blocked") % p.get("reason", ""), "chance": p.get("hit_chance", 0.0), "blocked": true}
			return {"valid": false, "text": UiText.t("blocked") % p.get("reason", "")}
		out["chance"] = p["hit_chance"]
		out["damage"] = p["damage"]
		out.merge(Actions.roll_chips(p), true)
		var ffw := Actions.friendly_fire_warning(c, target)
		if ffw != "":
			out["warning"] = ffw
			lines.append("⚠ " + ffw)
		lines.append(UiText.t("hit_chance") % roundi(p["hit_chance"] * 100))
		lines.append(UiText.t("damage_range") % [p["damage"]["min"], p["damage"]["max"], p["damage"]["avg"]])
		if p.has("high_ground"):
			lines.append(UiText.t("high_ground") % p["high_ground"])
		if "근접 위협" in p.get("disadvantage", []):
			lines.append(UiText.t("threatened"))
	elif s.mode == "shove" and target != null:
		var p := Physics.preview_shove(g, c, target, c.team == target.team)
		if not p["valid"] or g.distance_between(c, target) > 1:
			return {"valid": false, "text": UiText.t("blocked") % p.get("reason", "")}
		out["path"] = p["path"]
		out["path_from"] = g.cell_of(target)
		lines.append(UiText.t("shove_chance") % [roundi(p["chance"] * 100), p["distance"]])
		if p["fall_levels"] > 0:
			lines.append(UiText.t("fall") % p["fall_levels"])
		var reacts: Array = s.world["surfaces"].preview_tile_damage([p["landing"]], "fire")
		if g.surface_id(p["landing"]) != "":
			lines.append(g.surface_id(p["landing"]))
	elif s.mode == "jump":
		var why := Combat.jump_problem(g, c, cell)
		out["valid"] = why == "" and int(c.turn.get("movement", 0)) >= Combat.JUMP_MOVE_COST and int(c.turn.get("bonus", 0)) > 0
		out["path"] = [cell]
		out["jump"] = 1
		var drop: int = g.height(g.cell_of(c)) - g.height(cell)
		lines.append(UiText.t("jump"))
		if why != "":
			lines.append(why)
		if drop >= 2:
			lines.append(UiText.t("fall") % drop)
	elif s.mode.begins_with("spell:"):
		var sid := s.mode.trim_prefix("spell:")
		var p := Spellcasting.preview(s.world, c, sid, cell)
		out["valid"] = p["valid"]
		out["area"] = p["cells"]
		out["partial"] = p.get("partial", [])
		out["shape"] = p.get("shape", {})
		lines.append(UiText.name_of(RulesDB.get_entry("spell", sid)["name"]))
		if not p["valid"]:
			lines.append(UiText.t("blocked") % p["reason"])
		for row: Dictionary in p["targets"]:
			var t: Node = row["creature"]
			var check: Dictionary = RulesDB.get_entry("spell", sid)["effects"].get("check", {})
			if row.has("chance") and t == target:
				out["chance"] = row["chance"]  # 커서 옆 확률(내성 주문은 실패 확률)
			if check.get("type") == "save":
				lines.append(UiText.t("fail_chance") % [t.label(), roundi(row["chance"] * 100)])
			elif row.has("chance"):
				lines.append("%s: %s" % [t.label(), UiText.t("hit_chance") % roundi(row["chance"] * 100)])
		if not p["reactions"].is_empty():
			out["reaction_cells"] = p["reactions"].map(func(r: Dictionary) -> Vector2i: return r["cell"])
			var names := {}
			for r: Dictionary in p["reactions"]:
				names[s.act_ui._reaction_label(r)] = true
			lines.append(UiText.t("reaction_preview") % ", ".join(names.keys()))
	else:
		return {}
	var spread: Array = s.world["surfaces"].spread_warnings(s.party)
	if not spread.is_empty():
		lines.append(UiText.t("spread_warning") % ", ".join(spread.map(func(x: Node) -> String: return x.label())))
	out["text"] = "\n".join(lines)
	return out


func _on_confirm(pos: Vector2) -> void:
	if (s.busy and s.mode != "rt_move") or s.selected == null or s.dlg != null:
		return
	var cell := s._pick(pos)
	if cell != s.preview_cell:
		if s.router.sticky and s.preview_cell.x >= 0:
			cell = s.preview_cell  # 터치 두 번째 탭이 첫 탭 자리 가까이면(비탈·카메라가 움직여 칸이 한 칸 어긋나도) 미리본 칸 그대로
		else:
			_show_preview(cell)  # 미리보기가 늦었으면(바쁜 동안 마우스가 움직임) 지금 칸으로 다시 — 클릭이 조용히 버려지지 않게
	if not s.preview_data.get("valid", false):
		return
	if s.mode == "rt_move":
		s.explore.realtime_move(s.selected, cell)
		_clear_preview()
		s._refresh()
	elif s.mode.begins_with("act:"):
		s.act_ui._act_execute(s.mode.trim_prefix("act:"), cell)
	elif s.exploring:
		s.explore_ui._explore_execute(cell)
	else:
		s.act_ui._execute(cell)


# ======================================================================
# 탐험(6단계): 이동·은신·상호작용·대화·휴식·저장
# ======================================================================
