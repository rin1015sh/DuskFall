extends RefCounted
## 배경의 시작 장비와 목표(룰북 6단계 배경·5단계 영감 — 2026-12-28): 캐릭터 만들기의 출신 쪽, 캐릭터 창 왼쪽 열.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Parts := preload("res://scenes/ui/ornate_parts.gd")


## 캐릭터 만들기: add(글, 크기)로 두 덩이를 적는다
static func creation_text(bg: Dictionary, add: Callable) -> void:
	var gear: Array = []
	var seen := {}
	for it: String in bg.get("equipment", []):
		seen[it] = int(seen.get(it, 0)) + 1
	for it: String in seen:
		gear.append(_item_name(it) + (" ×%d" % seen[it] if seen[it] > 1 else ""))
	gear.append("%s %d" % [UiText.t("gold"), int(bg.get("gold", 0))])
	add.call(UiText.name_of({"ko": "가진 것: ", "en": "Belongings: "}) + ", ".join(gear), 13)
	add.call(UiText.name_of({"ko": "이루면 영감을 얻는 일", "en": "Goals that earn Inspiration"}) + "\n" + "\n".join(bg.get("inspiration_goals", []).map(func(g: String) -> String:
		return "· " + UiText.name_of(bg["goal_info"][g]["name"]))), 13)


static func _item_name(id: String) -> String:
	for kind: String in ["item", "weapon", "armor"]:
		if RulesDB.has_entry(kind, id):
			return UiText.name_of(RulesDB.get_entry(kind, id)["name"])
	return id


## 캐릭터 창: 목표마다 한 줄(이룬 것은 흐리게, 표시가 채워진다)
static func sheet_rows(box: Container, c: Node, world: Dictionary) -> void:
	var info: Dictionary = RulesDB.get_entry("background", str(c.background_id)).get("goal_info", {})
	if world.is_empty() or info.is_empty():
		return
	box.add_child(Parts.SectionTitle.new(UiText.t("goals"), 16))
	for g: String in info:
		var done: bool = world.get("goals_done", {}).has(g)
		var l := Label.new()
		l.text = ("◆ " if done else "◇ ") + UiText.name_of(info[g]["name"])
		l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		l.custom_minimum_size = Vector2(220, 0)
		l.add_theme_font_size_override("font_size", 13)
		l.add_theme_color_override("font_color", S.TEXT_DIM if done else S.TEXT)
		box.add_child(l)
