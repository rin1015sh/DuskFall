extends "res://tests/test_case.gd"
## 판정에 붙는 점수를 하나씩 이름 붙여 보이기(check_parts.gd) · 자연 1·20 · 굴리기 전 도움 · 판정 창(roll_window.gd)

const CheckParts := preload("res://scripts/rules/check_parts.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const RollWindow := preload("res://scenes/ui/roll_window.gd")


## 보이는 판정: 1은 아무리 보너스가 커도 실패, 20은 아무리 어려워도 성공
func test_natural_1_and_20_are_final() -> void:
	var p := make_creature({"abilities": {"dex": 30}, "skill_bonuses": {"sleight_of_hand": 12}})
	Dice.force([1])
	assert_false(Interact.visible_check({}, p, "dex", "sleight_of_hand", 5)["success"], "1 + 22 ≥ 5라도 실패")
	Dice.force([20])
	assert_true(Interact.visible_check({}, make_creature({"abilities": {"dex": 1}}), "dex", "sleight_of_hand", 99)["success"], "20 − 5 < 99라도 성공")
	Dice.force([1, 20])
	assert_true(Interact.visible_check({}, p, "dex", "sleight_of_hand", 99, {"advantage": ["x"]})["success"], "유리: 높은 눈 20")
	Dice.force([1, 20])
	assert_false(Interact.visible_check({}, p, "dex", "sleight_of_hand", 5, {"disadvantage": ["x"]})["success"], "불리: 낮은 눈 1")
	assert_eq(CheckParts.chance(1, 20, []), 0.95, "가장 쉬워도 95%")
	assert_eq(CheckParts.chance(99, 0, []), 0.05, "가장 어려워도 5%")


## 카드의 합 = 규칙이 실제로 더하는 값(모든 클래스 × 모든 기능)
func test_rows_add_up_to_real_bonus() -> void:
	for cls: Dictionary in RulesDB.entries("class"):
		var c: Node = own(Builder.build(Builder.default_spec(cls["id"], 9))["creature"])
		for sk: Array in [["dex", "stealth"], ["dex", "sleight_of_hand"], ["str", "athletics"], ["cha", "persuasion"], ["wis", "insight"], ["int", ""]]:
			var p := CheckParts.of(c, sk[0], sk[1], 15)
			assert_eq(p["flat"], int(Resolver.ability_check(c, sk[0], 15, {"skill": sk[1]})["bonus"]), "%s %s" % [cls["id"], sk[1]])


func test_expertise_split_and_conditions() -> void:
	var c := make_creature({"abilities": {"dex": 16}, "proficiency_bonus": 3, "skill_bonuses": {"stealth": 6}})
	var kinds: Array = CheckParts.of(c, "dex", "stealth", 15)["rows"].map(func(r: Dictionary) -> String: return r["kind"])
	assert_eq(kinds, ["ability", "proficiency", "expertise"])
	c.apply_condition("poisoned")
	var p := CheckParts.of(c, "dex", "stealth", 15, {"why": [{"good": true, "text": {"ko": "가", "en": "a"}}]})
	assert_eq(p["mode"], 0, "유리와 불리가 지운다")
	assert_eq(CheckParts.of(c, "dex", "stealth", 15)["mode"], -1)
	assert_eq(int(Resolver.ability_check(c, "dex", 15, {"skill": "stealth"})["mode"]), -1, "규칙도 같다")


## 1d4 도움: 나올 수 있는 합을 모두 센다
func test_dice_chance_is_exact() -> void:
	# DC 13, 보너스 0, 1d4: d=1→12↑(9/20) 2→11↑(10) 3→10↑(11) 4→9↑(12)
	assert_true(absf(CheckParts.chance(13, 0, ["1d4"]) - (9 + 10 + 11 + 12) / 80.0) < 0.0001)


func _party() -> Dictionary:
	var g := make_grid(["........", "........"])
	var a := make_creature({"abilities": {"dex": 10}})
	var b := make_creature({"abilities": {"wis": 16}})
	b.spells = ["guidance"]
	g.place(a, Vector2i(0, 0))
	g.place(b, Vector2i(4, 0))
	return {"grid": g, "party": [a, b], "turns": null, "inspiration": 0}


func test_helper_casts_before_the_roll() -> void:
	var w := _party()
	var a: Node = w["party"][0]
	var offers := CheckParts.helpers(w, a, "dex", "sleight_of_hand")
	assert_eq(offers.map(func(r: Dictionary) -> String: return r["spell"]), ["guidance"], "네 칸 떨어진 동료의 인도")
	assert_true(CheckParts.aid(w, a, "dex", offers[0]))
	var p := CheckParts.of(a, "dex", "sleight_of_hand", 15)
	assert_eq([p["min"], p["max"]], [1, 4])
	assert_eq(CheckParts.helpers(w, a, "dex", "sleight_of_hand"), [], "이미 받은 것은 다시 권하지 않는다")
	Dice.force([10, 3])
	var r := Interact.visible_check(w, a, "dex", "sleight_of_hand", 13)
	assert_eq([r["total"], r["dice_added"], r["success"]], [13, [3], true])


## 판정 창: 도움을 고르고 굴리면 셈이 규칙의 합계와 같고, 받아들이면 결과가 넘어간다
func test_window_flow() -> void:
	var w := _party()
	var win: Control = own(RollWindow.new())
	win.size = Vector2(1280, 720)
	tree.root.add_child(win)
	var got: Array = []
	win.open(w, {"c": w["party"][0], "ability": "dex", "skill": "sleight_of_hand", "dc": 13, "title": "말", "result": {}, "help": {"advantage": ["x"], "why": [{"good": true, "text": {"ko": "가", "en": "a"}}]},
		"cb": func(res: Dictionary) -> void: got.append(res)}, true)
	assert_eq(win.dice.dice.size(), 2, "유리면 주사위 둘")
	win._toggle(win.offers[0])
	assert_eq([win.parts["min"], win.parts["max"]], [1, 4], "고른 도움이 합에 든다")
	Dice.force([10, 4, 3])
	win.roll()
	assert_eq(win.phase, "done")
	assert_eq(win._sum, 13)
	assert_eq([win.dice.shown(0), win.dice.shown(1)], [10, 4], "높은 눈을 남긴다")
	win._accept()
	assert_true(got.size() == 1 and got[0]["success"] and not win.visible)
	tree.root.remove_child(win)
