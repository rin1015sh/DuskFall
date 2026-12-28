extends RefCounted
## 캐릭터 창 왼쪽 열(2026-12-08 — BG3 캐릭터 창 분석): 종족 → 클래스 인장 → 하위 직업 → 'N레벨 클래스',
## 능력치(내성 숙련 = 육각 판, 주문 능력 = 별), 덩굴 제목 아래 상태·저항·주목할 만한 특성(아이콘 + 이름, 누르면 살펴보기).

const FavorFeed := preload("res://scenes/ui/favor_feed.gd")
const Bonds := preload("res://scripts/rules/bonds.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Parts := preload("res://scenes/ui/ornate_parts.gd")
const CrestIcon := preload("res://scenes/ui/crest_icon.gd")
const InfoCard := preload("res://scenes/ui/info_card.gd")
const ActionIcons := preload("res://scenes/ui/action_icons.gd")
const TermText := preload("res://scenes/ui/term_text.gd")
const Glossary := preload("res://scenes/ui/glossary.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Brand := preload("res://scripts/rules/brand.gd")
const ABIL := ["str", "dex", "con", "int", "wis", "cha"]


static func build(c: Node, world: Dictionary = {}) -> Control:
	var panel := PanelContainer.new()
	var sb := S.panel(4, S.BRONZE_DARK, Color(0.085, 0.07, 0.058, 0.96), 1)
	sb.set_content_margin_all(10)
	panel.add_theme_stylebox_override("panel", sb)
	panel.custom_minimum_size = Vector2(262, 0)
	var scroll := ScrollContainer.new()
	scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	panel.add_child(scroll)
	var v := VBoxContainer.new()
	v.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	v.add_theme_constant_override("separation", 4)
	scroll.add_child(v)
	var cls := RulesDB.get_entry("class", c.class_id)
	var sp := RulesDB.get_entry("species", c.species_id)
	v.add_child(_center(_label(UiText.name_of(sp.get("name", {"ko": "", "en": ""})), 14, S.GOLD_SOFT, true)))
	var crest: Control = CrestIcon.new()
	crest.kind = "glyph:%s:%s" % [str(cls.get("glyph", "star")), str(cls.get("color", "#ffbd52"))]
	crest.style = "class"
	crest.custom_minimum_size = Vector2(92, 92)
	crest.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	v.add_child(crest)
	var subname := _subclass_name(c)
	if subname != "":
		v.add_child(_center(_label(subname, 14, S.GOLD_SOFT, true)))
	var parts: Array = []
	for k: String in c.class_levels:
		parts.append(UiText.t("class_level") % [int(c.class_levels[k]), UiText.name_of(RulesDB.get_entry("class", k).get("name", {"ko": k, "en": k}))])
	if parts.is_empty():
		parts.append(UiText.t("class_level") % [c.level, UiText.name_of(cls.get("name", {"ko": "", "en": ""}))])
	var lv := _center(_label(" / ".join(parts), 17, S.TEXT, true))
	v.add_child(lv)
	if not world.is_empty() and RulesDB.has_entry("regard", str(c.name)):
		var fb := FavorFeed.bar(FavorFeed.Favor.value(world, str(c.name)), 150.0, Bonds.in_love(world, str(c.name)))
		fb.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
		v.add_child(fb)
	var note := _story_line(c, world)
	if not note.is_empty():
		var l := _center(_label(UiText.name_of(note[0]), 13, note[1], false))
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		v.add_child(l)
	var ab := HBoxContainer.new()
	ab.alignment = BoxContainer.ALIGNMENT_CENTER
	ab.add_theme_constant_override("separation", 2)
	for a: String in ABIL:
		var b := Parts.AbilityBadge.new()
		b.label = UiText.ability_name(a)
		b.value = int(c.abilities[a])
		b.proficient = c.save_proficiencies.has(a)
		b.star = str(c.spellcasting_ability) == a
		b.tooltip_text = "%+d" % c.ability_mod(a)
		ab.add_child(b)
	v.add_child(ab)
	preload("res://scenes/ui/goal_rows.gd").sheet_rows(v, c, world)
	# 상태
	v.add_child(Parts.SectionTitle.new(UiText.t("conditions"), 16))
	var seen := {}
	for ci: Dictionary in c.conditions:
		if seen.has(ci["id"]):
			continue
		seen[ci["id"]] = true
		var cd := RulesDB.get_entry("condition", str(ci["id"]))
		v.add_child(_row(preload("res://scenes/ui/status_icons.gd").icon_rect(str(ci["id"]), 24, S.icon_material()), UiText.name_of(cd.get("name", {"ko": ci["id"], "en": ci["id"]})), "condition:" + str(ci["id"]),
			str(Glossary.entry("condition:" + str(ci["id"])).get("desc", ""))))
	if seen.is_empty():
		v.add_child(_center(_label(UiText.t("none"), 13, S.TEXT_DIM, false)))
	# 저항(피해 종류 색)
	v.add_child(Parts.SectionTitle.new(UiText.t("resistances"), 16))
	var res := HFlowContainer.new()
	res.alignment = FlowContainer.ALIGNMENT_CENTER
	res.add_theme_constant_override("h_separation", 10)
	var any := false
	var shown := {}
	for dt: String in c._damage_list("damage_resistance", c.damage_resistances):
		if shown.has(dt):
			continue
		shown[dt] = true
		res.add_child(_label(UiText.damage_name(dt), 13, S.DAMAGE_COL.get(dt, S.TEXT), false))
		any = true
	for dt: String in c._damage_list("damage_immunity", c.damage_immunities):
		res.add_child(_label("%s(%s)" % [UiText.damage_name(dt), UiText.t("immune")], 13, S.DAMAGE_COL.get(dt, S.TEXT), false))
		any = true
	if not any:
		res.add_child(_label(UiText.t("none"), 13, S.TEXT_DIM, false))
	v.add_child(res)
	# 주목할 만한 특성
	v.add_child(Parts.SectionTitle.new(UiText.t("features"), 16))
	for fid: String in c.feature_data:
		var fd: Dictionary = c.feature_data[fid]
		var ic: Control = ActionIcons.new()
		ic.kind = "feature:" + fid
		var row := _row(ic, UiText.name_of(fd.get("name", {"ko": fid, "en": fid})), "", Glossary.plain(UiText.name_of(fd.get("desc", {"ko": "", "en": ""}))))
		InfoCard.clickable(row, row, world, c, "feature:" + fid)  # 누르면 설명 카드
		v.add_child(row)
	return panel


## 이야기 한 줄(2026-12-25): 동료 = 당신을 어떻게 보는지, 낙인을 받은 이 = 손등 빛 세 단계(숫자는 보이지 않는다)
static func _story_line(c: Node, world: Dictionary) -> Array:
	if world.is_empty():
		return []
	if RulesDB.has_entry("regard", str(c.name)):
		if Deeds.strongest(world, str(c.name)) == "":
			return []  # 아직 본 일이 없다 — 막대만
		return [Deeds.regard_line(world, str(c.name)), S.TEXT_DIM]
	if Brand.holder(world) != c or c.get_meta("spec").get("brand", []).is_empty() or "clear_eyes" in c.get_meta("spec")["brand"]:
		return []
	var f: Dictionary = world.get("flags", {})
	if f.has("brand_tinted"):
		return [UiText.TEXT["brand_glow_3"], Color(0.98, 0.72, 0.3)]
	return [UiText.TEXT["brand_glow_2"], Color(0.86, 0.66, 0.38)] if f.has("brand_used") else [UiText.TEXT["brand_glow_1"], Color(0.68, 0.58, 0.44)]


static func _subclass_name(c: Node) -> String:
	var names: Array = []
	for k: String in c.subclass_ids:
		for sc: Dictionary in RulesDB.get_entry("class", k).get("subclasses", []):
			if str(sc["id"]) == str(c.subclass_ids[k]):
				names.append(UiText.name_of(sc["name"]))
	if names.is_empty() and str(c.subclass_id) != "":
		for sc: Dictionary in RulesDB.get_entry("class", c.class_id).get("subclasses", []):
			if str(sc["id"]) == str(c.subclass_id):
				names.append(UiText.name_of(sc["name"]))
	return " / ".join(names)


static func _label(t: String, fs: int, col: Color, title: bool) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", fs)
	l.add_theme_color_override("font_color", col)
	if title:
		l.add_theme_font_override("font", S.title_font())
	if title:
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	return l


static func _center(l: Label) -> Label:
	l.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	return l


## 목록 한 줄: 아이콘(없으면 작은 마름모) + 이름(BG3 목록 글색). key가 있으면 살펴보기 링크.
static func _row(icon: Control, text: String, key: String, tip: String) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 8)
	h.mouse_filter = Control.MOUSE_FILTER_PASS
	h.tooltip_text = tip
	if icon != null:
		icon.custom_minimum_size = Vector2(24, 24)
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		h.add_child(icon)
	else:
		var d := Label.new()
		d.text = "◆"
		d.add_theme_font_size_override("font_size", 9)
		d.add_theme_color_override("font_color", S.BRONZE)
		h.add_child(d)
	var l := _label(text, 14, Color(0.80, 0.66, 0.50), false)
	l.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	h.add_child(l)
	if key != "":
		TermText.attach(h, key)
	return h
