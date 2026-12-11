extends "res://tests/test_case.gd"
## 쓰는 아이템 효과 글(감사 P1: 소모품 카드에 효과가 없고 한국어는 개발 메모가 보였다).

const Fx := preload("res://scenes/ui/item_effect_text.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func test_every_usable_item_has_effect_text() -> void:
	var old := UiText.lang
	for lang: String in ["ko", "en"]:
		UiText.lang = lang
		for it: Dictionary in RulesDB.entries("item"):
			var usable: bool = it.has("effects") or it.has("use") or it.has("spell") or int(it.get("camp_supplies", 0)) > 0
			if not usable:
				continue
			var ls: Array = Fx.lines(str(it["id"]))
			assert_true(not ls.is_empty(), "%s(%s): 효과 글" % [it["id"], lang])
			for l: String in ls:
				assert_false(l.contains("bg3.wiki") or l.ends_with(": ") or l.contains("%"), "%s(%s): 글이 깨지지 않는다 — %s" % [it["id"], lang, l])
	UiText.lang = old


func test_healing_potion_text() -> void:
	var old := UiText.lang
	UiText.lang = "ko"
	var ls: Array = Fx.lines("potion_of_healing")
	assert_true(ls.any(func(l: String) -> bool: return l.contains("2d4+2") and l.contains("보너스 행동")), str(ls))
	UiText.lang = old
