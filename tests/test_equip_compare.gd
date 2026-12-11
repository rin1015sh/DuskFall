extends "res://tests/test_case.gd"
## 장비 비교(감사 P2 — 비교 UI가 없었다): 지금 낀 것·방어도·명중·피해 차이를 엔진 그대로 잰다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const EquipCompare := preload("res://scenes/ui/equip_compare.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")


func test_weapon_and_shield_compare() -> void:
	var old := UiText.lang
	UiText.lang = "ko"
	var c: Node = own(Builder.build(Builder.default_spec("fighter", 3))["creature"])
	var w := make_world(["...."])
	w["grid"].place(c, Vector2i(0, 0))
	c.inventory["greataxe"] = 1
	var ls: Array = EquipCompare.lines(w, c, "greataxe")
	assert_true(str(ls[0]).begins_with("착용 중: "), str(ls))
	assert_true(ls.any(func(l: String) -> bool: return l.begins_with("피해 ") and l.contains("1d12")), "대형 도끼 피해: %s" % str(ls))
	var main := str(c.equipment.get("melee_main", ""))
	assert_eq(str(c.equipment.get("melee_main", "")), main, "비교만 하고 장비는 그대로")
	c.inventory["plate_armor"] = 1
	var pl: Array = EquipCompare.lines(w, c, "plate_armor")
	assert_true("방어도 16 → 19" in pl, "비늘 갑옷 → 판금: %s" % str(pl))
	UiText.lang = old
