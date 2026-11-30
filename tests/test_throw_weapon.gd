extends "res://tests/test_case.gd"
## 소지품 투척 무기 던지기(2026-11-30, bg3.wiki Throw·Thrown): 그 무기 피해·숙련으로 원거리 공격, 공격 하나(추가 공격과 이어짐),
## 던진 무기는 대상 자리에 떨어져 전리품 창으로 줍는다(다 주우면 무더기가 없어진다). BG3 시작 장비: 팔라딘 투창 2·바바리안 손도끼 2.

const Actions := preload("res://scripts/rules/actions.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Interact := preload("res://scripts/rules/interact.gd")


func test_throw_javelin_from_inventory() -> void:
	var w := make_world(["........", "........"])
	var g: Node = w["grid"]
	var p: Node = own(Builder.build(Builder.default_spec("paladin", 5))["creature"])
	var e := make_creature({"team": "enemy", "hp_max": 200, "ac_base": 1})
	g.place(p, Vector2i(0, 0))
	g.place(e, Vector2i(4, 0))
	p.inventory["javelin"] = 2
	p.reset_turn()
	assert_true("throw_weapon:javelin" in Actions.list_for(w, p)["items"], "소지품 투창 → 무기 던지기")
	var pv: Dictionary = Actions.preview(w, p, "throw_weapon:javelin", Vector2i(4, 0))
	assert_true(pv["valid"], str(pv))
	var r := Actions.execute(w, p, "throw_weapon:javelin", Vector2i(4, 0))
	assert_true(r.get("ok", true), str(r))
	assert_eq(int(p.inventory.get("javelin", 0)), 1, "하나 던졌다")
	assert_eq(int(p.turn["action"]), 0, "공격 행동")
	var obj: Dictionary = g.object_at(Vector2i(4, 0))
	assert_true(obj.get("dropped", false) and int(obj["loot"].get("javelin", 0)) == 1, "대상 자리에 떨어졌다")
	assert_eq(Actions.unavailable(w, p, "throw_weapon:javelin"), "", "추가 공격으로 한 번 더")
	Actions.execute(w, p, "throw_weapon:javelin", Vector2i(4, 0))
	assert_eq(int(g.object_at(Vector2i(4, 0))["loot"].get("javelin", 0)), 2, "같은 무더기에 쌓인다")
	Interact.take_loot(w, p, Vector2i(4, 0))
	assert_eq(int(p.inventory.get("javelin", 0)), 2, "주웠다")
	assert_true(g.object_at(Vector2i(4, 0)).is_empty(), "다 주우면 무더기가 없어진다")


func test_bg3_starting_pack() -> void:
	assert_eq(RulesDB.get_entry("class", "paladin")["starting_equipment"]["pack"], ["javelin", "javelin"])
	assert_eq(RulesDB.get_entry("class", "barbarian")["starting_equipment"]["pack"], ["handaxe", "handaxe"])
	var f: Dictionary = RulesDB.get_entry("class", "fighter")["default_build"]
	assert_eq(str(f["armor"]), "scale_mail", "BG3 파이터 = 롱소드·비늘 갑옷")
	assert_eq(str(f["weapons"]["melee"]["main"]), "longsword")
