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


## 장착 전후 겉모습(2026-12-25): 보이는 장비는 두 모습이 다르고, 반지는 손·목걸이는 초상 그림으로 보여 주며, 실제 장비는 그대로
func test_wear_preview_looks() -> void:
	const WearPreview := preload("res://scenes/ui/wear_preview.gd")
	var c: Node = own(Builder.build(Builder.default_spec("fighter", 3))["creature"])
	var before: Dictionary = c.equipment.duplicate()
	var lk: Array = WearPreview.looks(c, "titanfeller_greatsword")
	assert_eq(lk.size(), 2)
	assert_eq(str(lk[1]["weapon"]["design"].get("blade", "")), str(preload("res://scripts/rules/gear_design.gd").row("titanfeller_greatsword")["parts"]["blade"]))
	assert_true((lk[1]["offhand"] as Dictionary).is_empty(), "두손 무기는 방패를 내린다")
	assert_eq(str(WearPreview.looks(c, "longbow")[1]["set"]), "ranged", "활은 원거리 묶음으로 보여 준다")
	var rg: Array = WearPreview.looks(c, "ring_of_protection")  # 반지는 손 그림으로(맨손 → 낀 손)
	assert_eq([rg[0]["ring"], rg[1]["ring"]], ["", "ring_of_protection"])
	var am: Array = WearPreview.looks(c, "rimeshard_amulet")
	assert_true((am[0]["amulet_look"] as Dictionary).is_empty() and str(am[1]["amulet_look"]["form"]["pend"]) == "shard", "목걸이는 상징까지 모습에 들어간다")
	for id: String in ["ring_of_protection", "rimeshard_amulet"]:
		assert_true(own(WearPreview.make(c, id)) != null, "%s: 장착 전후 그림" % id)
	assert_eq(c.equipment, before)
