extends "res://tests/test_case.gd"
## 파티 초상 상태 아이콘(감사 P1 — 툴팁이 영어 id였고 집중 표시가 없었다).

const StatusIcons := preload("res://scenes/ui/status_icons.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func test_condition_tooltip_is_localized_with_turns() -> void:
	var old := UiText.lang
	UiText.lang = "ko"
	var c := make_creature()
	c.apply_condition("poisoned", 3)
	var es: Array = StatusIcons.entries(c)
	assert_eq(es.size(), 1)
	assert_eq(es[0]["tip"], "중독\n3턴 남음")
	assert_eq(es[0]["icon"], "poison")
	UiText.lang = "en"
	assert_eq(StatusIcons.entries(c)[0]["tip"], "Poisoned\n3 turns left")
	UiText.lang = old


func test_concentration_shown_first() -> void:
	var old := UiText.lang
	UiText.lang = "en"
	var c := make_creature()
	c.apply_condition("prone", -1)
	c.start_concentration("bless", {"turns_left": 10})
	var es: Array = StatusIcons.entries(c)
	assert_eq(es[0]["id"], "concentration")
	assert_eq(es[0]["tip"], "Concentrating: Bless\n10 turns left")
	assert_eq(es[1]["tip"], "Prone\nUntil removed")
	UiText.lang = old


## 상태마다 아이콘(2026-12-14, BG3식): 모든 상태 데이터에 icon이 있고 그림 파일이 있다 — 새 상태도 아이콘을 달아야 통과.
func test_every_condition_has_icon() -> void:
	var missing: Array = []
	for id: String in RulesDB.ids("condition"):
		var ic := str(RulesDB.get_entry("condition", id).get("icon", ""))
		if ic == "" or not ResourceLoader.exists("res://assets/statuses/%s.webp" % ic):
			missing.append(id)
	assert_true(missing.is_empty(), "아이콘 없는 상태: %s" % str(missing))
	assert_true(StatusIcons.texture("bleeding") != null)
	assert_eq(str(RulesDB.get_entry("condition", "toxin_d6")["icon"]), "poison", "독소 계열 = 독 아이콘")
