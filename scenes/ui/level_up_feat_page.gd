extends RefCounted
## 레벨 업 창 '재주' 단계(BG3식 — 2026-12-11 사용자 요청): 왼쪽 목록에서 재주 하나(능력치 향상도 재주 하나)를 고르고,
## 옆 설명 창에서 그 재주의 하위 선택을 한다 — 능력치 배정(− 값 +, 배정 k/n)·숙련/무기/주문/기법 고르기(k/n).
## 고른 재주 = picks.feat_sel, 엔진 값 = picks.asi_pick({능력: +n} 또는 {feat, 능력: +1}), 하위 선택 = picks.choices[재주 id].

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const FeatPicks := preload("res://scripts/rules/feat_picks.gd")
const ASI := "ability_score_improvement"
const ABILS := ["str", "dex", "con", "int", "wis", "cha"]
const ABIL_NAMES := {"str": ["근력", "Strength"], "dex": ["민첩", "Dexterity"], "con": ["건강", "Constitution"],
	"int": ["지능", "Intelligence"], "wis": ["지혜", "Wisdom"], "cha": ["매력", "Charisma"]}
const KIND_NAMES := {"skills": ["숙련 기술", "Skills"], "weapons": ["무기 숙련", "Weapon proficiencies"], "spells": ["주문", "Spells"],
	"special_attacks": ["전투 기법", "Manoeuvres"]}


static func T(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


static func _tn(pair: Array) -> String:
	return str(pair[0]) if UiText.lang == "ko" else str(pair[1])


## 고른 재주(창을 열 때 asi_pick에서 읽는다)
static func selected(picks: Dictionary) -> String:
	if picks.has("feat_sel"):
		return str(picks["feat_sel"])
	var pk: Dictionary = picks.get("asi_pick", {})
	return str(pk["feat"]) if pk.has("feat") else (ASI if not pk.is_empty() else "")


## 능력치 몫: 능력치 향상 2(한 능력 2까지), 고르는 +1 재주 1. 고를 능력이 없으면 0.
static func points(fid: String) -> int:
	var inc: Dictionary = RulesDB.get_entry("feat", fid).get("ability_increase", {})
	return int(inc.get("total", 0)) if fid == ASI or inc.has("choose") else 0


static func allowed(fid: String) -> Array:
	return ABILS if fid == ASI else RulesDB.get_entry("feat", fid).get("ability_increase", {}).get("choose", [])


static func assigned(picks: Dictionary) -> int:
	var n := 0
	for a: String in ABILS:
		n += int(picks["asi_pick"].get(a, 0))
	return n


## 다 골랐나(진행·확정 막기): 재주를 골랐고, 능력치 몫을 다 배정했고, 하위 선택 수가 찼다.
static func done(picks: Dictionary, c: Node = null) -> bool:
	var fid := selected(picks)
	if fid == "":
		return false
	if assigned(picks) < points(fid):
		return false
	for need: Array in _needs(fid, c):
		var v: Variant = picks["choices"].get(fid)
		var got: Array = (v.get(need[0], []) if v is Dictionary else v) if need[0] != "" else (v if v is Array else [])
		if got == null or (got as Array).size() < int(need[1]):
			return false
	return true


## 하위 선택 [[칸("" = 목록 하나), 개수]]
## 고를 것이 고를 수 있는 수보다 많으면(전사의 무기의 달인 — 이미 다 숙련) 고를 수 있는 만큼만.
static func _needs(fid: String, c: Node = null) -> Array:
	var ft := RulesDB.get_entry("feat", fid)
	var free := func(opts: Array) -> int: return opts.filter(func(o: Dictionary) -> bool: return not o["known"]).size()
	if ft.has("spell_list"):
		var nc := int(ft.get("cantrips", 2))
		var ns := int(ft.get("level1_spells", 1))
		if c != null:
			nc = mini(nc, free.call(FeatPicks.spell_options(c, fid, 0)))
			ns = mini(ns, free.call(FeatPicks.spell_options(c, fid, 1)))
		return [["cantrips", nc], ["spells", ns]]
	var n := int(ft.get("choose", {}).get("count", 0))
	if c != null and n > 0:
		n = mini(n, free.call(FeatPicks.options(c, fid)))
	return [["", n]] if int(ft.get("choose", {}).get("count", 0)) > 0 else []


## 재주를 고른다: 능력치 몫은 비우고(능력치 향상) 또는 가장 높은 허용 능력에(+1 재주), 하위 선택은 기본값으로.
static func choose(w: Object, fid: String) -> void:
	var picks: Dictionary = w.picks
	var old := selected(picks)
	if old != "" and old != fid:
		picks["choices"].erase(old)
	picks["feat_sel"] = fid
	if fid == ASI:
		picks["asi_pick"] = {}
	else:
		var pk := {"feat": fid}
		var al := allowed(fid)
		if not al.is_empty():
			var best := ""
			for a: String in al:
				if int(w.c.abilities.get(a, 10)) < 20 and (best == "" or int(w.c.abilities[a]) > int(w.c.abilities[best])):
					best = a
			if best != "":
				pk[best] = 1
		picks["asi_pick"] = pk
		var dv: Variant = FeatPicks.default_for(w.c, fid)
		if dv != null:
			picks["choices"][fid] = dv
	w._refresh()


static func bump(w: Object, a: String, d: int) -> void:
	var fid := selected(w.picks)
	var pk: Dictionary = w.picks["asi_pick"]
	var cur := int(pk.get(a, 0))
	var per := 2 if fid == ASI else 1
	if d > 0 and (assigned(w.picks) >= points(fid) or cur >= per or int(w.c.abilities.get(a, 10)) + cur >= 20):
		return
	if d < 0 and cur <= 0:
		return
	if cur + d == 0:
		pk.erase(a)
	else:
		pk[a] = cur + d
	w._refresh()


static func toggle(w: Object, fid: String, slot: String, id: String, n: int) -> void:
	var v: Variant = w.picks["choices"].get(fid, {} if slot != "" else [])
	if slot != "":
		var d: Dictionary = (v as Dictionary).duplicate(true)
		d[slot] = _toggle(d.get(slot, []), id, n)
		w.picks["choices"][fid] = d
	else:
		w.picks["choices"][fid] = _toggle(v, id, n)
	w._refresh()


## 고르기: 이미 있으면 빼고, 없으면 넣되 다 찼으면 넣지 않는다(BG3 — 하나를 빼야 다른 것).
static func _toggle(list: Array, id: String, n: int) -> Array:
	var out := list.duplicate()
	if id in out:
		out.erase(id)
	elif out.size() < n:
		out.append(id)
	return out


# ---------- 그리기 ----------

## 왼쪽: 재주 목록(라디오). 고를 수 없는 재주는 자물쇠·흐리게.
static func list(w: Object, body: VBoxContainer, valid: Array) -> void:
	var fid := selected(w.picks)
	var head := Label.new()
	head.text = T("아래 목록에서 재주 하나를 고른다. 능력치 향상도 재주 하나다.", "Choose one feat below. Ability Improvement is a feat too.")
	head.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	head.add_theme_font_size_override("font_size", 12)
	head.add_theme_color_override("font_color", S.TEXT_DIM)
	body.add_child(head)
	var ids: Array = [ASI]
	var rest: Array = RulesDB.entries("feat").filter(func(f: Dictionary) -> bool: return str(f.get("category", "")) == "general" and str(f["id"]) != ASI)
	rest.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return UiText.name_of(a["name"]) < UiText.name_of(b["name"]))
	ids.append_array(rest.map(func(f: Dictionary) -> String: return str(f["id"])))
	for id: String in ids:
		var ok: bool = id in valid
		var b := Button.new()
		b.flat = true
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(0, 26)
		var nm := UiText.name_of(RulesDB.get_entry("feat", id).get("name", {"ko": id, "en": id}))
		b.text = nm
		_mark(b, "lock" if not ok else ("radio_on" if id == fid else "radio"))
		b.add_theme_font_size_override("font_size", 14)
		b.add_theme_color_override("font_color", S.GOLD if id == fid else (S.TEXT if ok else S.TEXT_DIM))
		b.add_theme_color_override("font_hover_color", S.GOLD_SOFT)
		b.disabled = not ok
		b.tooltip_text = UiText.name_of(RulesDB.get_entry("feat", id).get("desc", {"ko": nm, "en": nm})) if ok else T("조건이 맞지 않는다(이미 가졌거나 요구 조건)", "Not available (already taken or prerequisite)")
		b.pressed.connect(choose.bind(w, id))
		body.add_child(b)
		if id == fid and body.get_parent() is ScrollContainer:
			var sc: ScrollContainer = body.get_parent()
			(func() -> void:
				if is_instance_valid(b) and is_instance_valid(sc):
					sc.ensure_control_visible(b)).call_deferred()


## 옆 설명 창: 이름·설명·능력치 배정·하위 선택.
static func detail(w: Object, body: VBoxContainer) -> void:
	var fid := selected(w.picks)
	if fid == "":
		body.add_child(_label(T("왼쪽에서 재주를 고른다.", "Pick a feat on the left."), 13, S.TEXT_DIM))
		return
	var ft := RulesDB.get_entry("feat", fid)
	var title: Label = S.title(UiText.name_of(ft.get("name", {"ko": fid, "en": fid})), 20)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	body.add_child(title)
	if ft.has("desc"):
		body.add_child(load("res://scenes/ui/term_text.gd").make(UiText.name_of(ft["desc"]), 13, S.TEXT, 300))
	var pts := points(fid)
	if pts > 0:
		var got := assigned(w.picks)
		body.add_child(_head(T("배정한 능력치: %d/%d", "Points assigned: %d/%d") % [got, pts], got >= pts))
		for a: String in allowed(fid):
			body.add_child(_ability_row(w, a))
	for need: Array in _needs(fid, w.c):
		var slot: String = need[0]
		var n := int(need[1])
		var opts: Array
		var label: String
		if slot == "cantrips":
			opts = FeatPicks.spell_options(w.c, fid, 0)
			label = T("소마법", "Cantrips")
		elif slot == "spells":
			opts = FeatPicks.spell_options(w.c, fid, 1)
			label = T("1레벨 주문", "1st-level spell")
		else:
			opts = FeatPicks.options(w.c, fid)
			label = _tn(KIND_NAMES.get(str(ft.get("choose", {}).get("kind", "")), ["고르기", "Choose"]))
		var v: Variant = w.picks["choices"].get(fid)
		var got: Array = ((v as Dictionary).get(slot, []) if v is Dictionary else []) if slot != "" else (v if v is Array else [])
		body.add_child(_head(T("%s 선택 (%d/%d)", "Choose %s (%d/%d)") % [label, got.size(), n], got.size() >= n))
		for o: Dictionary in opts:
			body.add_child(_check_row(w, fid, slot, o, got, n))


static func _label(t: String, size: int, col: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_color_override("font_color", col)
	return l


## 소제목: 다 채우면 금빛, 아직이면 붉게(BG3).
static func _head(t: String, full: bool) -> Label:
	var l := _label(t, 15, S.GOLD if full else Color(0.92, 0.42, 0.45))
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	l.custom_minimum_size = Vector2(0, 30)
	return l


static func _ability_row(w: Object, a: String) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 8)
	var add := int(w.picks["asi_pick"].get(a, 0))
	var nm := _label(_tn(ABIL_NAMES[a]), 15, S.GOLD if add > 0 else S.TEXT)
	nm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	h.add_child(nm)
	for d: int in [-1, 1]:
		var b := Button.new()
		b.text = "−" if d < 0 else "+"
		b.custom_minimum_size = Vector2(34, 34)
		b.focus_mode = Control.FOCUS_NONE
		b.add_theme_stylebox_override("normal", S.slot(S.BRONZE_DARK, false))
		b.add_theme_stylebox_override("hover", S.slot(S.BRONZE, false))
		b.pressed.connect(bump.bind(w, a, d))
		if d > 0:
			var val := _label(str(int(w.c.abilities[a]) + add), 16, S.GOLD if add > 0 else S.TEXT)
			val.custom_minimum_size = Vector2(30, 0)
			val.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
			h.add_child(val)
		h.add_child(b)
	return h


static func _check_row(w: Object, fid: String, slot: String, o: Dictionary, got: Array, n: int) -> Button:
	var b := Button.new()
	b.flat = true
	b.alignment = HORIZONTAL_ALIGNMENT_LEFT
	b.focus_mode = Control.FOCUS_NONE
	b.custom_minimum_size = Vector2(0, 26)
	var on: bool = o["id"] in got
	var known: bool = o["known"]
	var nm := _opt_name(fid, o)
	b.text = nm
	_mark(b, "known" if known else ("box_on" if on else "box"))
	b.add_theme_font_size_override("font_size", 14)
	b.add_theme_color_override("font_color", S.TEXT_DIM if known else (S.GOLD if on else S.TEXT))
	b.disabled = known
	b.tooltip_text = T("이미 가졌다", "Already known") if known else _opt_tip(fid, slot, o, nm)
	b.pressed.connect(toggle.bind(w, fid, slot, str(o["id"]), n))
	return b


## 마우스를 올리면 이름 + 설명(T를 누르면 살펴보기 카드로 고정 — TermInspect)
static func _opt_tip(fid: String, slot: String, o: Dictionary, nm: String) -> String:
	var id := str(o["id"])
	var d := ""
	if RulesDB.has_entry("weapon_action", id):
		d = UiText.name_of(RulesDB.get_entry("weapon_action", id).get("desc", {"ko": "", "en": ""}))
	elif slot in ["cantrips", "spells"] or RulesDB.has_entry("spell", id):
		var i: Dictionary = load("res://scenes/ui/action_info.gd").describe({}, null, "spell:" + id, false)
		d = "\n".join([str(i["meta"]), str(i["dice"]), str(i["desc"])].filter(func(x: String) -> bool: return x != ""))
	return nm + ("\n" + d if d != "" else "")


static func _opt_name(fid: String, o: Dictionary) -> String:
	if str(RulesDB.get_entry("feat", fid).get("choose", {}).get("kind", "")) == "skills":
		var sn: Dictionary = load("res://scenes/ui/character_creation.gd").SKILL_NAMES
		return _tn(sn[o["id"]]) if sn.has(o["id"]) else str(o["id"])
	var nm: Dictionary = o.get("name", {})
	return UiText.name_of(nm) if not nm.is_empty() else str(o["id"])


## 줄 앞 표시(글꼴 기호 대신 그림 — 라디오·체크·이미 가짐·자물쇠)
static func _mark(b: Button, kind: String) -> void:
	var m := Mark.new()
	m.kind = kind
	m.position = Vector2(4, 5)
	m.size = Vector2(16, 16)
	m.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(m)
	b.add_theme_constant_override("h_separation", 0)
	var sb := StyleBoxEmpty.new()
	sb.content_margin_left = 26
	for st: String in ["normal", "hover", "pressed", "disabled", "focus"]:
		b.add_theme_stylebox_override(st, sb)


class Mark extends Control:
	var kind := "radio"

	func _draw() -> void:
		var c := size / 2.0
		var col := S.GOLD
		match kind:
			"radio", "radio_on":
				draw_arc(c, 6.5, 0, TAU, 24, S.BRONZE, 1.5, true)
				if kind == "radio_on":
					draw_circle(c, 3.8, col)
			"box", "box_on", "known":
				var r := Rect2(c - Vector2(6, 6), Vector2(12, 12))
				draw_rect(r, S.TEXT_DIM if kind == "known" else S.BRONZE, false, 1.5)
				if kind == "box_on":
					draw_polyline(PackedVector2Array([c + Vector2(-4, 0), c + Vector2(-1, 3.5), c + Vector2(4.5, -4)]), col, 2.0, true)
				elif kind == "known":
					draw_rect(r.grow(-3), S.TEXT_DIM)
			"lock":
				draw_arc(c + Vector2(0, -2), 3.5, PI, TAU, 12, S.TEXT_DIM, 1.5, true)
				draw_rect(Rect2(c + Vector2(-5, -1), Vector2(10, 8)), S.TEXT_DIM)
