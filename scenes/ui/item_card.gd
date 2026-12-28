extends PanelContainer
## 아이템 세부 카드(BG3 아이템 툴팁 구성, 2026-11-30): 소지품 칸을 한 번 누르면 뜬다(두 번 누르면 보내기·장착 메뉴).
## 왼쪽 큰 아이콘(정사각형 클로즈업) · 오른쪽 이름(희귀도 색)·마법 부여·피해 주사위(또는 방어도)·효과·무기 액션 ·
## 아래 줄 종류·한손/양손·속성(기교·경량·투척…)·사거리·무게·값 · 설명. 테두리 = 희귀도 색.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const GearForm := preload("res://scripts/rules/gear_form.gd")
const GearDesign := preload("res://scripts/rules/gear_design.gd")
const TermText := preload("res://scenes/ui/term_text.gd")  # 설명 글 = 용어 링크(살펴보기 T)

const RARITY_COLOR := S.RARITY_COL  # 단일 출처 ui_style(검토 P2-12)
const PROP_NAMES := {"finesse": {"ko": "기교", "en": "Finesse"}, "light": {"ko": "경량", "en": "Light"}, "thrown": {"ko": "투척", "en": "Thrown"},
	"heavy": {"ko": "무거움", "en": "Heavy"}, "reach": {"ko": "리치", "en": "Reach"}, "versatile": {"ko": "다용도", "en": "Versatile"},
	"two_handed": {"ko": "양손", "en": "Two-Handed"}, "loading": {"ko": "장전", "en": "Loading"}, "ammunition": {"ko": "탄약", "en": "Ammunition"}}
const ARMOR_CAT := {"light": {"ko": "경갑", "en": "Light Armour"}, "medium": {"ko": "평갑", "en": "Medium Armour"},
	"heavy": {"ko": "중갑", "en": "Heavy Armour"}, "shield": {"ko": "방패", "en": "Shield"}}

var item := ""
var show_hint := true  # 소지품 창의 "한 번 더 누르면" 안내(상점 창은 끔)
var _preview: Control  # 장착 전후 모습(글이 길어 화면을 넘으면 카드 오른쪽으로 — fit)
var _row: HBoxContainer


func _ready() -> void:
	set_meta("inspect_card", true)  # 살펴보기 단추 자리
	mouse_filter = Control.MOUSE_FILTER_STOP


## 카드 내용을 채운다(count = 개수, effect_lines = 착용 효과 글 — 소지품 창 툴팁과 같은 줄)
## preview: 장착 전후 겉모습(wear_preview.gd) — 있으면 카드 아래에 붙인다
## who: 보는 캐릭터(숙련이 없으면 무기 액션을 흐리게 "숙련 필요" — 감사 P3). 없으면 그대로.
func show_item(id: String, count: int = 1, effect_lines: Array = [], who: Node = null, preview: Control = null) -> void:
	item = id
	_preview = null
	for ch in get_children():
		ch.queue_free()
	var e := Equipment.entry(id)
	var base := Equipment.base_of(id)
	var kind := Equipment.kind_of(id)
	var rar := str(e.get("rarity", "common"))
	var rc: Color = RARITY_COLOR.get(rar, RARITY_COLOR["common"])
	add_theme_stylebox_override("panel", S.panel(8, rc, S.BG_DEEP, 2))
	_row = HBoxContainer.new()
	_row.add_theme_constant_override("separation", 10)
	add_child(_row)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	_row.add_child(v)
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
		var pips := "◆".repeat(GearForm.rank_of(rar)) + " " + UiText.t("rarity_" + rar)
		right.add_child(_small(pips, rc.darkened(0.15)))
	var bonus := int(e.get("bonus", 0))
	if kind == "weapon":
		var w := RulesDB.get_entry("weapon", base)
		if bonus > 0:
			right.add_child(_line(UiText.t("ic_weapon_ench") % bonus, S.TEXT))
		var dmg := "%s%s %s" % [w.get("damage", ""), "%+d" % bonus if bonus != 0 else "", UiText.damage_name(str(w.get("damage_type", "")))]
		right.add_child(S.title(dmg, 22))
		if w.has("versatile_damage"):
			right.add_child(_small(UiText.t("ic_versatile") % ("%s%s" % [w["versatile_damage"], "%+d" % bonus if bonus != 0 else ""]), S.TEXT_DIM))
	elif kind in ["armor", "shield"]:
		var a := RulesDB.get_entry("armor", base)
		if bonus > 0:
			right.add_child(_line(UiText.t("ic_armor_ench") % bonus, S.TEXT))  # 음수(천옷 — 누빈 갑옷 바탕 −1)는 방어도에만
		var ac := int(a.get("ac_base", 0)) + bonus
		var dex := ""
		if str(a.get("category", "")) == "light":
			dex = UiText.t("ic_plus_dex")
		elif str(a.get("category", "")) == "medium":
			dex = UiText.t("ic_plus_dex_cap") % int(a.get("dex_cap", 2) if a.get("dex_cap") != null else 2)
		right.add_child(S.title((UiText.t("ic_ac_shield") % ac) if kind == "shield" else (UiText.t("ic_ac") % ac) + dex, 20))
	for ln: Variant in effect_lines:
		right.add_child(TermText.make(str(ln), 14, Color(0.85, 0.75, 0.55), 250))
	# 무기 액션(이 무기 종류로 쓸 수 있는 특수 공격)
	if kind == "weapon":
		var was: Array = []
		for wa: Dictionary in RulesDB.entries("weapon_action"):
			if base in wa.get("weapons", []) and not wa.has("group"):
				was.append(UiText.name_of(wa.get("name", {"ko": wa["id"], "en": wa["id"]})))
		if not was.is_empty():
			var wcat := str(RulesDB.get_entry("weapon", base).get("category", "")).get_slice("_", 0)
			var prof: bool = who == null or who.weapon_proficiencies.has(base) or who.weapon_proficiencies.has(wcat)
			right.add_child(TermText.make("◆ " + " · ".join(was) + ("" if prof else "  " + UiText.t("ic_needs_prof")), 14,
				Color(0.88, 0.45, 0.35) if prof else S.TEXT_DIM, 250))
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
	v.add_child(TermText.make(" · ".join(tags.filter(func(t: String) -> bool: return t != "")), 12, S.TEXT, 356))
	# 내력이 있는 장비(전설 등 — gear_designs.json story): 누가·어디서 만들었나
	var story: Dictionary = GearDesign.row(id).get("story", {})
	if not story.is_empty():
		var sl := _small(UiText.name_of(story), rc.lerp(S.TEXT, 0.6))
		sl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		sl.custom_minimum_size = Vector2(356, 0)
		v.add_child(sl)
	if e.has("flavor"):  # 어디서 온 물건인가(items.json flavor)
		var fl := _small(UiText.name_of(e["flavor"]), Color(0.78, 0.70, 0.55))
		fl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		fl.custom_minimum_size = Vector2(356, 0)
		v.add_child(fl)
	if preview != null:
		var pv := VBoxContainer.new()
		pv.add_child(HSeparator.new())
		pv.add_child(preview)
		v.add_child(pv)
		_preview = pv
	if show_hint:
		v.add_child(_small(UiText.t("ic_hint"), S.TEXT_DIM))


## 카드가 max_h보다 길면 겉모습 칸을 아래에서 카드 오른쪽으로 옮겨 세로로 쌓는다(글 높이가 정해진 다음 프레임에 부른다)
func fit(max_h: float) -> void:
	if _preview == null or _preview.get_parent() == _row or get_combined_minimum_size().y <= max_h:
		return
	_preview.get_parent().remove_child(_preview)
	_preview.get_child(0).visible = false  # 가로 나눔선
	_preview.get_child(1).stack()
	_row.add_child(_preview)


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
