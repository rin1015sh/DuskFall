extends "res://tests/test_case.gd"
## 행동 경제 BG3 감사(2026-11-30, bg3.wiki Actions·각 행동 문서): 턴마다 주행동 1·보조행동 1·반응 1.
## 주행동 = 공격·질주·이탈·숨기·돕기·던지기, 보조행동 = 밀치기·점프(+이동 2칸)·담그기·물약 마시기·보조 무기 공격.
## 로그 교활한 행동(2레벨) = 질주·이탈·숨기를 보조행동으로. 같은 비용 행동은 한 턴에 한 번(추가 자원이 없으면).

const Actions := preload("res://scripts/rules/actions.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")

const BG3_COST := {"attack": "action", "ranged_attack": "action", "dash": "action", "disengage": "action", "hide": "action",
	"help": "action", "throw": "action", "shove": "bonus", "jump": "bonus", "dip": "bonus", "drink": "bonus",
	"offhand_attack": "bonus", "cunning_dash": "bonus", "cunning_disengage": "bonus", "cunning_hide": "bonus"}


func _pc(cls: String, lv: int = 1) -> Node:
	return own(Builder.build(Builder.default_spec(cls, lv))["creature"])


func test_costs_match_bg3() -> void:
	for k: String in BG3_COST:
		assert_eq(str(Actions.def_of(k).get("cost", "")), BG3_COST[k], "%s 비용" % k)


func test_one_bonus_action_per_turn() -> void:
	var w := make_world(["........", "........"])
	var f := _pc("fighter")
	var e := make_creature({"team": "enemy", "hp_max": 40, "ac_base": 5})
	w["grid"].place(f, Vector2i(1, 0))
	w["grid"].place(e, Vector2i(2, 0))
	f.reset_turn()
	assert_eq(int(f.turn["bonus"]), 1, "보조행동 1")
	assert_eq(int(f.turn["action"]), 1, "주행동 1")
	var r1 := Actions.execute(w, f, "jump", Vector2i(1, 1))
	assert_true(r1.get("ok", false), "점프 %s" % r1)
	assert_eq(int(f.turn["bonus"]), 0, "점프가 보조행동을 썼다")
	assert_true(Actions.unavailable(w, f, "shove") != "", "같은 턴 두 번째 보조행동(밀치기)은 안 된다")
	f.inventory["potion_of_healing"] = 1
	assert_true(Actions.unavailable(w, f, "drink:potion_of_healing") != "", "물약 마시기도 보조행동")


func test_one_action_per_turn() -> void:
	var w := make_world(["........"])
	var f := _pc("fighter")
	w["grid"].place(f, Vector2i(0, 0))
	f.reset_turn()
	assert_true(Actions.execute(w, f, "dash", Vector2i(0, 0)).get("ok", false))
	assert_eq(int(f.turn["action"]), 0)
	assert_true(Actions.unavailable(w, f, "disengage") != "", "주행동은 한 번")
	assert_true(Actions.unavailable(w, f, "hide") != "")


func test_cunning_action_is_bonus() -> void:
	var w := make_world(["........"])
	var r := _pc("rogue", 2)
	w["grid"].place(r, Vector2i(0, 0))
	r.reset_turn()
	assert_true(Actions.execute(w, r, "cunning_dash", Vector2i(0, 0)).get("ok", false))
	assert_eq(int(r.turn["bonus"]), 0, "교활한 질주 = 보조행동")
	assert_eq(int(r.turn["action"]), 1, "주행동은 남는다")
	assert_true(Actions.unavailable(w, r, "cunning_disengage") != "", "교활한 행동도 보조행동 한 번")


## 던지기는 공격 하나(bg3.wiki Throw): 추가 공격이 있으면 공격 뒤 남은 공격으로 던질 수 있다(주행동을 또 쓰지 않는다).
func test_throw_uses_extra_attack() -> void:
	var w := make_world(["........", "........"])
	var f := _pc("fighter", 5)
	var e := make_creature({"team": "enemy", "hp_max": 80, "ac_base": 1})
	w["grid"].place(f, Vector2i(1, 0))
	w["grid"].place(e, Vector2i(2, 0))
	w["grid"].place_object(Vector2i(0, 0), {"id": "rock", "weight_kg": 2.0, "blocks_movement": false, "throwable": true})
	f.reset_turn()
	Actions.execute(w, f, "attack", Vector2i(2, 0))
	assert_eq(int(f.turn["action"]), 0, "공격 행동")
	assert_true(int(f.turn["attacks_left"]) > 0, "추가 공격이 남았다")
	assert_true(not Actions.Throwing.things(w, f).is_empty(), "옆에 던질 돌")
	assert_eq(Actions.unavailable(w, f, "throw"), "", "남은 공격으로 던지기")


func test_failed_attack_refunds_cost() -> void:
	# 감사 P2: 도달 밖 공격이 행동을 먼저 쓰고 실패했다
	var w := make_world(["........"])
	var a := make_creature({"team": "party"})
	var e := make_creature({"team": "enemy"})
	w["grid"].place(a, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(5, 0))
	a.reset_turn()
	var r: Dictionary = load("res://scripts/rules/combat.gd").attack(w, a, e)
	assert_false(r.get("ok", true), "도달 밖")
	assert_eq(int(a.turn["action"]), 1, "행동을 돌려준다")
	assert_eq(int(a.turn.get("attacks_left", 0)), 0, "공격 행동이 시작되지 않았다")
