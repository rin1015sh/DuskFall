extends "res://tests/test_case.gd"
## 판정 주사위 연출(2026-12-05): 결과는 규칙이 정하고 연출은 그 값에 멈춘다. 규칙 Dice를 건드리지 않는다.

const DiceRoll := preload("res://scenes/ui/dice_roll.gd")


func test_lands_on_natural_without_touching_rules_dice() -> void:
	var d := DiceRoll.new()
	own(d)
	var state: int = Dice.get_state()
	var got := [false]
	d.finished.connect(func() -> void: got[0] = true)
	d.instant = true
	d.roll(17, true)
	assert_true(got[0], "바로 멈춤 신호")
	assert_true(d.is_done())
	assert_eq(d._shown, 17, "실제 굴림 값")
	assert_eq(Dice.get_state(), state, "규칙 난수는 그대로")


func test_animated_roll_ends_on_value() -> void:
	var d := DiceRoll.new()
	own(d)
	d.roll(1, false)
	assert_false(d.is_done(), "구르는 중")
	for i in 80:
		d._process(1.0 / 30.0)
	assert_true(d.is_done())
	assert_eq(d._shown, 1)
	assert_true(DiceRoll.flicker_gap(0.0) < DiceRoll.flicker_gap(DiceRoll.DURATION), "끝으로 갈수록 느리게")
