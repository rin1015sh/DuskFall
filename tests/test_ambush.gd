extends "res://tests/test_case.gd"
## 매복·기습(2026-12-06, 3단계 기습 — 룰북 예시 전투 1): 숨어 있던 적이 먼저 파티를 발견하면
## 숨은 적을 알아채지 못한 파티원이 기습당한다. 숨지 않은 적이 있으면 매복이 아니다. 어둠 속 매복은 보이지 않는다.
## 화면: 굵은 글(경험치 합치기)·우선권 줄(턴 순서 숫자·기습 딱지).

const Stealth := preload("res://scripts/rules/stealth.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const NotifyFeed := preload("res://scenes/ui/notify_feed.gd")
const InitiativeIntro := preload("res://scenes/ui/initiative_intro.gd")


func _room(light: int) -> Dictionary:
	var w := make_world(["..........", "..........", ".........."])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.add_zone(c, "room")
		g.set_base_light(c, light)
	return w


func test_hidden_foe_in_dark_surprises_party() -> void:
	var w := _room(GridWorldScript.Light.DARK)
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var e := make_creature({"team": "enemy"})
	g.place(p, Vector2i(0, 1))
	g.place(e, Vector2i(5, 1))
	e.sneaking = true
	assert_eq(Stealth.ambush_surprised(g, [p], [e]), [p], "어둠 속 매복은 알아채지 못한다")
	e.sneaking = false
	assert_eq(Stealth.ambush_surprised(g, [p], [e]), [], "숨지 않은 적은 매복이 아니다")


func test_one_unhidden_foe_breaks_ambush() -> void:
	var w := _room(GridWorldScript.Light.DARK)
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var a := make_creature({"team": "enemy"})
	var b := make_creature({"team": "enemy"})
	g.place(p, Vector2i(0, 1))
	g.place(a, Vector2i(5, 1))
	g.place(b, Vector2i(6, 1))
	a.sneaking = true
	assert_eq(Stealth.ambush_surprised(g, [p], [a, b]), [], "숨지 않은 적이 하나라도 있으면 기습 아님")


func test_stealth_vs_passive_perception() -> void:
	var w := _room(GridWorldScript.Light.BRIGHT)
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var e := make_creature({"team": "enemy"})
	g.place(p, Vector2i(0, 1))
	g.place(e, Vector2i(5, 1))
	e.sneaking = true
	var pp := Stealth.passive_perception(p)
	Dice.force([20])
	assert_eq(Stealth.ambush_surprised(g, [p], [e]), [p], "은신 자연 20 — 못 알아챔")
	Dice.force([1])
	assert_eq(Stealth.ambush_surprised(g, [p], [e]), [], "은신 자연 1 — 알아챔")
	e.skill_bonuses["stealth"] = pp  # 은신 합계 = d20 + 민첩 + pp > pp(굴림 2 이상)
	Dice.force([5])
	assert_eq(Stealth.ambush_surprised(g, [p], [e]), [p], "은신 합계 > 수동 지각")


func test_ambusher_detection_starts_combat_with_party_surprised() -> void:
	var w := _room(GridWorldScript.Light.DARK)
	var g: Node = w["grid"]
	var p := make_creature({"team": "party"})
	var e := make_creature({"team": "enemy", "hp_max": 50})
	g.place(p, Vector2i(0, 1))
	g.place(e, Vector2i(5, 1))
	e.sneaking = true
	var ex: Node = own(ExplorationScript.new().setup(w, [p]))
	ex._request_combat(e, [], "발견", [p])
	assert_true(w["turns"].in_combat, "전투 시작")
	assert_true(p.has_condition("surprised"), "매복에 걸린 파티원은 기습")
	assert_false(e.has_condition("surprised"), "매복한 적은 기습 아님")
	assert_false(e.sneaking, "전투가 시작되면 매복은 드러난다")


func test_big_text_merges_xp() -> void:
	var feed: Control = own(NotifyFeed.new())
	tree.root.add_child(feed)
	feed.big("xp", "경험치", 40)
	feed.big("xp", "경험치", 60)
	feed.big("lvl", "레벨 업 가능 — 전사")
	assert_eq(feed.big_texts(), ["+100 경험치", "레벨 업 가능 — 전사"])
	tree.root.remove_child(feed)


func test_initiative_intro_lists_order() -> void:
	var a := make_creature({"team": "party"})
	var b := make_creature({"team": "enemy"})
	a.initiative = 7
	b.initiative = 3
	b.apply_condition("surprised", -1, "combat_start")
	var intro: Control = own(InitiativeIntro.new())
	tree.root.add_child(intro)
	intro.show_order([a, b])
	assert_true(intro.visible)
	assert_eq(intro.numbers(), [7, 3], "턴 순서대로 이니셔티브 숫자")
	assert_eq(intro.row.get_child(1).get_child(0).get_child_count(), 3, "기습당한 생물에 딱지")
	tree.root.remove_child(intro)
