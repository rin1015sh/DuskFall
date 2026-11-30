extends PanelContainer
## 아이템 세부 카드(BG3 아이템 툴팁 구성, 2026-11-30): 소지품 칸을 한 번 누르면 뜬다(두 번 누르면 보내기·장착 메뉴).
## 왼쪽 큰 아이콘(정사각형 클로즈업) · 오른쪽 이름(희귀도 색)·마법 부여·피해 주사위(또는 방어도)·효과·무기 액션 ·
## 아래 줄 종류·한손/양손·속성(기교·경량·투척…)·사거리·무게·값 · 설명. 테두리 = 희귀도 색.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")

const RARITY_COLOR := {"common": Color(0.62, 0.58, 0.5), "uncommon": Color(0.38, 0.78, 0.42), "rare": Color(0.36, 0.6, 0.95),
	"very_rare": Color(0.7, 0.45, 0.95), "legendary": Color(0.95, 0.65, 0.25), "artifact": Color(0.95, 0.35, 0.3)}
const PROP_NAMES := {"finesse": {"ko": "기교", "en": "Finesse"}, "light": {"ko": "경량", "en": "Light"}, "thrown": {"ko": "투척", "en": "Thrown"},
	"heavy": {"ko": "무거움", "en": "Heavy"}, "reach": {"ko": "리치", "en": "Reach"}, "versatile": {"ko": "다용도", "en": "Versatile"},
	"two_handed": {"ko": "양손", "en": "Two-Handed"}, "loading": {"ko": "장전", "en": "Loading"}, "ammunition": {"ko": "탄약", "en": "Ammunition"}}
const ARMOR_CAT := {"light": {"ko": "경갑", "en": "Light Armour"}, "medium": {"ko": "평갑", "en": "Medium Armour"},
	"heavy": {"ko": "중갑", "en": "Heavy Armour"}, "shield": {"ko": "방패", "en": "Shield"}}

var item := ""


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_STOP


## 카드 내용을 채운다(count = 개수, effect_lines = 착용 효과 글 — 소지품 창 툴팁과 같은 줄)
func show_item(id: String, count: int = 1, effect_lines: Array = []) -> void:
	item = id
	for ch in get_children():
		ch.queue_free()
	var e := Equipment.entry(id)
	var base := Equipment.base_of(id)
	var kind := Equipment.kind_of(id)
	var rar := str(e.get("rarity", "common"))
	var rc: Color = RARITY_COLOR.get(rar, RARITY_COLOR["common"])
	add_theme_stylebox_override("panel", S.panel(8, rc, S.BG_DEEP, 2))
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	add_child(v)
	var top := HBoxContainer.new()
	top.add_theme_constant_override("separation", 10)
	v.add_child(top)
	var ic := TextureRect.new()
	ic.texture = S.item_icon(id)
	ic.custom_minimum_size = Vector2(96, 96)
	ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	ic.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	top.add_child(ic)
	var right := VBoxContainer.new()
	right.add_theme_constant_override("separation", 2)
	right.custom_minimum_size = Vector2(250, 0)
	top.add_child(right)
	var nm := S.title(UiText.name_of(e.get("name", {"ko": id, "en": id})) + ("" if count <= 1 else "  ×%d" % count), 19)
	nm.add_theme_color_override("font_color", rc)
	nm.autowrap_mode = TextServer.AUTOWRAP_WORD
	right.add_child(nm)
	if rar != "common":
		right.add_child(_small(UiText.t("rarity_" + rar), rc.darkened(0.15)))
	var bonus := int(e.get("bonus", 0))
	if kind == "weapon":
		var w := RulesDB.get_entry("weapon", base)
		if bonus != 0:
			right.add_child(_line(UiText.t("ic_weapon_ench") % bonus, S.TEXT))
		var dmg := "%s%s %s" % [w.get("damage", ""), "%+d" % bonus if bonus != 0 else "", UiText.damage_name(str(w.get("damage_type", "")))]
		right.add_child(S.title(dmg, 22))
		if w.has("versatile_damage"):
			right.add_child(_small(UiText.t("ic_versatile") % ("%s%s" % [w["versatile_damage"], "%+d" % bonus if bonus != 0 else ""]), S.TEXT_DIM))
	elif kind in ["armor", "shield"]:
		var a := RulesDB.get_entry("armor", base)
		if bonus != 0:
			right.add_child(_line(UiText.t("ic_armor_ench") % bonus, S.TEXT))
		var ac := int(a.get("ac_base", 0)) + bonus
		var dex := ""
		if str(a.get("category", "")) == "light":
			dex = UiText.t("ic_plus_dex")
		elif str(a.get("category", "")) == "medium":
			dex = UiText.t("ic_plus_dex_cap") % int(a.get("dex_cap", 2) if a.get("dex_cap") != null else 2)
		right.add_child(S.title((UiText.t("ic_ac_shield") % ac) if kind == "shield" else (UiText.t("ic_ac") % ac) + dex, 20))
	for ln: Variant in effect_lines:
		var l := _line(str(ln), Color(0.85, 0.75, 0.55))
		l.autowrap_mode = TextServer.AUTOWRAP_WORD
		right.add_child(l)
	if e.has("notes_ko") and UiText.lang == "ko":
		var nl := _line(str(e["notes_ko"]), S.TEXT)
		nl.autowrap_mode = TextServer.AUTOWRAP_WORD
		right.add_child(nl)
	# 무기 액션(이 무기 종류로 쓸 수 있는 특수 공격)
	if kind == "weapon":
		var was: Array = []
		for wa: Dictionary in RulesDB.entries("weapon_action"):
			if base in wa.get("weapons", []) and not wa.has("group"):
				was.append(UiText.name_of(wa.get("name", {"ko": wa["id"], "en": wa["id"]})))
		if not was.is_empty():
			var wl := _line("⚔ " + " · ".join(was), Color(0.88, 0.45, 0.35))
			wl.autowrap_mode = TextServer.AUTOWRAP_WORD
			right.add_child(wl)
	v.add_child(HSeparator.new())
	# 아래 줄: 종류·속성·무게·값
	var tags: Array = []
	if kind == "weapon":
		var w2 := RulesDB.get_entry("weapon", base)
		tags.append(UiText.name_of(w2.get("name", {"ko": base, "en": base})))
		var props: Array = w2.get("properties", [])
		tags.append(UiText.t("ic_two_hand") if "two_handed" in props else UiText.t("ic_one_hand"))
		for p: String in props:
			if p != "two_handed" and PROP_NAMES.has(p):
				tags.append(UiText.name_of(PROP_NAMES[p]))
		if w2.has("range_tiles") and (str(w2.get("category", "")).ends_with("ranged") or "thrown" in props):
			tags.append(UiText.t("ic_range") % int((w2["range_tiles"] as Array)[0]))
	elif kind in ["armor", "shield"]:
		var a2 := RulesDB.get_entry("armor", base)
		tags.append(UiText.name_of(ARMOR_CAT.get(str(a2.get("category", "")), {"ko": "", "en": ""})))
		if a2.get("stealth_disadvantage", false):
			tags.append(UiText.t("ic_stealth_dis"))
		if int(a2.get("str_required", 0)) > 0:
			tags.append(UiText.t("ic_str_req") % int(a2["str_required"]))
	tags.append("%.2f kg" % float(e.get("weight_kg", 0.0)))
	var price := float(e.get("price_gp", 0))
	tags.append(("%d gp" % int(price)) if price == floorf(price) else ("%.1f gp" % price))
	var foot := _small(" · ".join(tags.filter(func(t: String) -> bool: return t != "")), S.TEXT)
	foot.autowrap_mode = TextServer.AUTOWRAP_WORD
	foot.custom_minimum_size = Vector2(356, 0)
	v.add_child(foot)
	v.add_child(_small(UiText.t("ic_hint"), S.TEXT_DIM))


func _line(t: String, col: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", 14)
	l.add_theme_color_override("font_color", col)
	l.custom_minimum_size = Vector2(250, 0)
	return l


func _small(t: String, col: Color) -> Label:
	var l := Label.new()
	l.text = t
	l.add_theme_font_size_override("font_size", 12)
	l.add_theme_color_override("font_color", col)
	return l
