extends "res://tests/test_case.gd"
## 장비 칸 점검(2026-11-30): 원거리 칸에는 원거리 무기(활·석궁 등)만, 근접 칸에는 근접 무기만(BG3 — 던지는 근접 무기 투창·손도끼는
## 근접 무기라 원거리 칸이 아니라 소지품). 모든 클래스 시작 장비·추천 빌드가 칸 규칙(Equipment.slots_for)을 지킨다.

const Equipment := preload("res://scripts/rules/equipment.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")


func _check(src: String, ws: Dictionary) -> void:
	for set_name: String in ["melee", "ranged"]:
		for hand: String in ["main", "off"]:
			var id := str(ws.get(set_name, {}).get(hand, ""))
			if id == "" or id == "shield":
				continue
			assert_true(("%s_%s" % [set_name, hand]) in Equipment.slots_for(id), "%s %s.%s = %s 칸이 맞지 않는다" % [src, set_name, hand, id])


func test_class_kits_fit_slots() -> void:
	for cid: String in RulesDB.ids("class"):
		var c := RulesDB.get_entry("class", cid)
		var se: Dictionary = c.get("starting_equipment", {})
		_check(cid + " 시작", {"melee": se.get("melee", {}), "ranged": se.get("ranged", {})})
		var ws: Dictionary = c.get("default_build", {}).get("weapons", {})
		if not ws.is_empty():
			_check(cid + " 추천", ws)


func test_built_characters_fit_slots() -> void:
	for cid: String in RulesDB.ids("class"):
		var cr: Node = own(Builder.build(Builder.default_spec(cid, 1))["creature"])
		_check(cid + " 생성", cr.weapon_sets)


func test_ranged_slot_rejects_thrown_melee() -> void:
	assert_false("ranged_main" in Equipment.slots_for("javelin"), "투창은 근접 무기")
	assert_false("ranged_main" in Equipment.slots_for("handaxe"))
	assert_true("ranged_main" in Equipment.slots_for("longbow"))
	assert_false("melee_main" in Equipment.slots_for("longbow"))


## 장착: 무기는 주 손에(보조 손은 직접 고를 때만), 보조 손에는 경량 무기만(쌍수 전문가 예외).
func test_equip_goes_to_main_and_offhand_light_only() -> void:
	var w := make_world(["..."])
	var f: Node = own(Builder.build(Builder.default_spec("fighter", 1))["creature"])
	w["grid"].place(f, Vector2i(0, 0))
	var old_main := str(f.equipment.get("melee_main", ""))
	f.inventory["dagger"] = 1
	var r := Equipment.equip(w, f, "dagger")
	assert_true(r.get("ok", false), str(r))
	assert_eq(str(r["slot"]), "melee_main", "주 손에")
	assert_eq(int(f.inventory.get(old_main, 0)), 1, "원래 주 무기는 소지품으로")
	f.inventory["longsword"] = 1
	assert_true(Equipment.equip_blocked(w, f, "longsword", "melee_off") != "", "경량이 아닌 무기는 보조 손에 못 넣는다")
	f.inventory["shortsword"] = 1
	assert_eq(Equipment.equip_blocked(w, f, "shortsword", "melee_off"), "", "경량 무기는 보조 손에")
