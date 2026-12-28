extends "res://tests/test_case.gd"
## 판정 주사위 연출(2026-12-28 다시 짬): 결과는 규칙이 정하고 연출은 그 눈이 앞면에 오게 굴러와 멎는다. 규칙 Dice를 건드리지 않는다.

const DiceRoll := preload("res://scenes/ui/dice_roll.gd")


func _new() -> Control:
	var d := DiceRoll.new()
	own(d)
	d.size = Vector2(1280, 720)
	d.place(Vector2(640, 340), 66.0)
	return d


## 마주 보는 두 면의 합은 21, 모든 눈이 제 자세에서 앞면으로 온다
func test_solid_is_a_real_d20() -> void:
	for n in range(1, 21):
		var a: Vector3 = DiceRoll.face_axes(n)[0]
		var b: Vector3 = DiceRoll.face_axes(21 - n)[0]
		assert_true(a.dot(b) < -0.999, "%d의 맞은편은 %d" % [n, 21 - n])
		assert_eq(DiceRoll.facing(DiceRoll.settle(n)), n, "앞면")


func test_lands_on_natural_without_touching_rules_dice() -> void:
	var d := _new()
	var state: int = Dice.get_state()
	var got := [false]
	d.finished.connect(func() -> void: got[0] = true)
	d.instant = true
	d.roll(17, true)
	assert_true(got[0], "바로 멈춤 신호")
	assert_true(d.is_done())
	assert_eq(d.shown(), 17, "실제 굴림 값")
	assert_eq(Dice.get_state(), state, "규칙 난수는 그대로")


## 화면 밖에서 들어와 제자리에 멎는다. 유리·불리면 둘이 서로 겹치지 않는 자리에.
func test_rolls_in_from_outside_and_settles() -> void:
	var d := _new()
	d.roll_many([18, 4], 0, true)
	for i in 2:
		var x: float = d._pose(d.dice[i], i)["pos"].x
		assert_true(x < -66.0 or x > 1346.0, "화면 밖에서 시작")
	assert_false(d.is_done(), "구르는 중")
	for i in 90:
		d._process(1.0 / 30.0)
	assert_true(d.is_done())
	assert_eq([d.shown(0), d.shown(1)], [18, 4])
	assert_true(absf(d.dice[0]["at"].x - d.dice[1]["at"].x) > 66.0 * 2.0, "나란히")
	assert_true(absf((d.dice[0]["at"].x + d.dice[1]["at"].x) / 2.0 - 640.0) < 0.1, "가운데")


## 멎는 순간 자세가 튀지 않는다(구르는 끝 = 멎은 자세)
func test_no_jump_at_rest() -> void:
	for n: int in [1, 9, 20]:
		var from := Vector2(-200, 600)
		var end := DiceRoll.pose(n, from, Vector2(300, 400), Vector2(640, 340), 66.0, 1.0)
		assert_true((end["pos"] as Vector2).distance_to(Vector2(640, 340)) < 0.01)
		assert_true((end["basis"] as Basis).is_equal_approx(DiceRoll.settle(n)))
