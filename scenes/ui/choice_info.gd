extends RefCounted
## 고르는 기능 선택지의 보이는 정보(2026-12-18 — 레벨 업·생성 화면에 id가 그대로 보이던 것): 이름·아이콘·설명·전투 설명 카드 키.
## 출처(데이터 > 스크립트): 재주·주문·무기 액션·기술은 그 데이터, option은 data/rules/choice_options.json(group = 기능 id에서 뒤 _숫자 뺀 것),
## 없으면 choice_grants의 caps → 그 cap을 요구하는 기능(requires_cap — 몽크 원소 수련 등) → capabilities.json 이름 순으로 찾는다.
## 설명 끝에는 choice_grants에서 만든 한 줄(항상 준비 주문·자유 시전·저항·숙련·암시야)을 붙인다. 표현 계층(규칙은 모른다).

const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const NoteText := preload("res://scripts/rules/note_text.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Glossary := preload("res://scenes/ui/glossary.gd")

static var _opts := {}  # "group|option" → choice_options 항목


static func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


## 데이터를 다시 읽은 뒤(시험) 비운다.
static func reset() -> void:
	_opts.clear()


static func group_of(fid: String) -> String:
	var re := RegEx.create_from_string("_[0-9]+$")
	return re.sub(fid, "")


static func _opt_entry(fid: String, oid: String) -> Dictionary:
	if _opts.is_empty():
		for e: Dictionary in RulesDB.entries("choice_option"):
			_opts["%s|%s" % [e["group"], e["option"]]] = e
	return _opts.get("%s|%s" % [group_of(fid), oid], {})


## 기능 데이터(모든 클래스·하위 클래스) id → [기능, 클래스]
static func _feature(fid: String) -> Array:
	for cls: Dictionary in RulesDB.entries("class"):
		var feats: Array = cls.get("features", []).duplicate()
		for sc: Dictionary in cls.get("subclasses", []):
			feats.append_array(sc.get("features", []))
		for f: Dictionary in feats:
			if str(f["id"]) == fid:
				return [f, cls]
	return [{}, {}]


## 그 cap을 요구하는 기능(행동 — 전투 설명 카드가 있는 것)
static func _gated_feature(cap: String) -> Dictionary:
	for cls: Dictionary in RulesDB.entries("class"):
		var feats: Array = cls.get("features", []).duplicate()
		for sc: Dictionary in cls.get("subclasses", []):
			feats.append_array(sc.get("features", []))
		for f: Dictionary in feats:
			if str(f.get("requires_cap", "")) == cap:
				return f
	return {}


static func _spell_name(sid: String) -> String:
	var n := UiText.name_of(RulesDB.get_entry("spell", sid).get("name", {"ko": sid, "en": sid}))
	return Glossary.mark("spell", sid, n)


static func skill_name(sk: String) -> String:
	var CC: GDScript = load("res://scenes/ui/character_creation.gd")
	var names: Dictionary = CC.SKILL_NAMES
	return str(names[sk][0 if UiText.lang != "en" else 1]) if names.has(sk) else sk


## choice_grants 한 선택지 → 설명 줄들
static func grant_lines(g: Dictionary) -> PackedStringArray:
	var out: PackedStringArray = []
	var ap: Dictionary = g.get("always_prepared", {})
	if not ap.is_empty():
		var parts: Array = []
		var lvs: Array = ap.keys()
		lvs.sort_custom(func(a: Variant, b: Variant) -> bool: return int(a) < int(b))
		for lv: Variant in lvs:
			var ns: Array = (ap[lv] as Array).map(func(s: String) -> String: return _spell_name(s))
			parts.append(_t("%s레벨: %s", "Lv %s: %s") % [str(lv), ", ".join(ns)])
		out.append(_t("항상 준비 — ", "Always prepared — ") + " · ".join(parts))
	for k: Array in [["at_will", _t("자유 시전: ", "At will: ")], ["innate_spells", _t("긴 휴식마다 1회: ", "Once per long rest: ")]]:
		var l: Array = g.get(k[0], [])
		if not l.is_empty():
			out.append(str(k[1]) + ", ".join(l.map(func(s: String) -> String: return _spell_name(s))))
	var res: Array = g.get("resistances", [])
	if not res.is_empty():
		out.append(_t("저항: ", "Resistance: ") + ", ".join(res.map(func(d: String) -> String: return UiText.name_of(UiText.DAMAGE_NAMES.get(d, {"ko": d, "en": d})))))
	var sks: Array = g.get("skills", [])
	if not sks.is_empty():
		out.append(_t("숙련: ", "Proficiency: ") + ", ".join(sks.map(func(s: String) -> String: return skill_name(s))))
	if g.has("darkvision_tiles"):
		out.append(_t("암시야 %d칸", "Darkvision %d tiles") % int(g["darkvision_tiles"]))
	return out


## {name, kind(보조 줄), desc(용어 링크 글), icon(ActionIcons 키), action(전투 설명 카드 키 — 없으면 "")}
static func info(kind: String, fid: String, oid: String) -> Dictionary:
	var fc := _feature(fid)
	var feat_def: Dictionary = fc[0]
	var cls: Dictionary = fc[1]
	var col := str(cls.get("color", "#ffbd52"))
	var fname := UiText.name_of(feat_def.get("name", {"ko": fid, "en": fid})) if not feat_def.is_empty() else ""
	match kind:
		"feat":
			var f := RulesDB.get_entry("feat", oid)
			return {"name": UiText.name_of(f.get("name", {"ko": oid, "en": oid})), "kind": fname if fname != "" else _t("재주", "Feat"),
				"desc": UiText.name_of(f.get("desc", {"ko": "", "en": ""})), "icon": "feat:" + oid if ActionIcons.cell_of("feat:" + oid) >= 0 else "glyph:%s:%s" % [str(f.get("glyph", "shield")), col], "action": ""}
		"spell_pick":
			var sp := RulesDB.get_entry("spell", oid)
			var lv := int(sp.get("level", 0))
			return {"name": UiText.name_of(sp.get("name", {"ko": oid, "en": oid})),
				"kind": _t("소마법", "Cantrip") if lv == 0 else _t("%d레벨 주문", "Level %d spell") % lv, "desc": "", "icon": "spell:" + oid, "action": "spell:" + oid}
		"special_attack":
			var wa := RulesDB.get_entry("weapon_action", oid)
			return {"name": UiText.name_of(wa.get("name", {"ko": oid, "en": oid})), "kind": fname,
				"desc": UiText.name_of(wa.get("desc", {"ko": "", "en": ""})), "icon": oid, "action": oid}
		"expertise", "skill":
			var Builder: GDScript = load("res://scripts/rules/character_builder.gd")
			var ab := str(Builder.SKILL_ABILITY.get(oid, ""))
			var abn := UiText.name_of(UiText.ABILITY_NAMES[ab]) if UiText.ABILITY_NAMES.has(ab) else ab
			var d := _t("%s 기반 기술. 숙련하면 이 기술 판정에 숙련 보너스를 더한다.", "A %s skill. Proficiency adds your proficiency bonus to checks with it.") % abn
			if kind == "expertise":
				d = _t("%s 기반 기술. 전문화하면 이 기술 판정에 숙련 보너스를 두 배로 더한다.", "A %s skill. Expertise doubles your proficiency bonus on checks with it.") % abn
			return {"name": skill_name(oid), "kind": fname, "desc": d, "icon": "glyph:%s:%s" % ["eye" if ab == "wis" else ("book" if ab == "int" else ("voice" if ab == "cha" else ("hand" if ab == "dex" else "paw"))), col], "action": ""}
	# option
	var g: Dictionary = feat_def.get("choice_grants", {}).get(oid, {})
	var e := _opt_entry(fid, oid)
	var name := ""
	var desc := ""
	var glyph := "sparkle"
	var action := ""
	if not e.is_empty():
		name = UiText.name_of(e["name"])
		desc = UiText.name_of(e["desc"])
		glyph = str(e.get("glyph", glyph))
	for cap: String in g.get("caps", []):
		var gf := _gated_feature(cap)
		if not gf.is_empty():
			action = "feature:" + str(gf["id"])
			if name == "":
				name = UiText.name_of(gf.get("name", {"ko": oid, "en": oid}))
				glyph = str(gf.get("glyph", glyph))
			if desc == "":
				desc = UiText.name_of(gf.get("desc", gf.get("summary", {"ko": NoteText.clean(str(gf.get("notes_ko", ""))), "en": ""})))
				if gf.has("spell"):
					desc = _t("주문처럼 시전 — ", "Cast like the spell ") + _spell_name(str(gf["spell"])) + ". " + desc
			break
		if name == "":
			var ce := RulesDB.get_entry("capability", cap)
			var cn := UiText.name_of(ce.get("name", {}))
			if cn != "" and cn != cap:
				name = cn
	if name == "" and UiText.DAMAGE_NAMES.has(oid):
		name = _t("%s 저항", "%s Resistance") % UiText.name_of(UiText.DAMAGE_NAMES[oid]).capitalize()
		glyph = "shield"
	if name == "" and UiText.CHOICE_NAMES.has(oid):
		name = UiText.choice_name(oid)
	var found := name != ""
	if not found:
		name = oid.replace("_", " ").capitalize()  # 마지막 수단(데이터 빠짐 — tests/test_choice_info.gd가 잡는다)
	var lines := grant_lines(g)
	if not lines.is_empty():
		desc = (desc + "\n" if desc != "" else "") + "\n".join(lines)
	var ik := "glyph:%s:%s" % [glyph, col]
	if not e.is_empty() and ActionIcons.cell_of("option:%s:%s" % [e["group"], e["option"]]) >= 0:
		ik = "option:%s:%s" % [e["group"], e["option"]]
	elif action != "" and ActionIcons.cell_of(action) >= 0:
		ik = action
	return {"name": name, "kind": fname, "desc": desc, "icon": ik, "action": action, "found": found}


## 데이터에서 이름을 찾았나(테스트 — 마지막 수단 이름이 아닌가)
static func has_name(kind: String, fid: String, oid: String) -> bool:
	var i := info(kind, fid, oid)
	return bool(i.get("found", true)) and str(i["name"]) != "" and str(i["name"]) != oid
