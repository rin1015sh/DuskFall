extends "res://tests/test_case.gd"
## 늦게 따라오는 그림자(scenes/battle/late_shadow.gd)와 일곱째 종의 침묵(scenes/audio/sfx.gd) — 2026-12-27

const LateShadow := preload("res://scenes/battle/late_shadow.gd")


class View extends Node3D:
	var _cast: Sprite3D


func _view() -> Node3D:
	var v: Node3D = own(View.new())
	v._cast = Sprite3D.new()
	v.add_child(v._cast)
	return v


## 달리는 동안(초당 4칸) 그림자가 몸 뒤에 얼마나 처지나
func _gap(n: int) -> float:
	var v := _view()
	var l: Node = own(LateShadow.new(null))
	for i in 60:
		v.position.x += 4.0 / 60.0
		l.step(v, n, false, 1.0 / 60.0)
	var g: float = -v._cast.position.x
	for i in 40:  # 서면 따라와 붙는다
		l.step(v, n, false, 1.0 / 60.0)
	assert_true(absf(v._cast.position.x) < 0.01, "멈추면 발에 붙는다")
	return g


func test_each_hand_held_makes_it_later() -> void:
	assert_true(absf(_gap(1) - 0.4) < 0.08)
	assert_true(absf(_gap(2) - 0.8) < 0.08)
	assert_true(_gap(3) > 1.2)


func test_a_jump_through_space_does_not_drag_it() -> void:
	var v := _view()
	var l: Node = own(LateShadow.new(null))
	l.step(v, 3, false, 0.016)
	v.position = Vector3(20, 0, 5)
	l.step(v, 3, false, 0.016)
	assert_true(v._cast.position.length() < 0.01)


func test_at_camp_it_looks_away() -> void:
	for row: Array in [[3, true, true], [2, true, false], [3, false, false]]:
		var v := _view()
		var l: Node = own(LateShadow.new(null))
		for i in 600:
			l.step(v, row[0], row[1], 1.0 / 60.0)
		assert_eq(v._cast.basis.get_euler().y < -0.8, row[2], str(row))
		for i in 30:
			v.position.x += 0.02
			l.step(v, row[0], row[1], 1.0 / 60.0)
		assert_true(absf(v._cast.basis.get_euler().y) < 0.01, "움직이면 돌아온다")


func test_stage_counts_the_hands() -> void:
	assert_eq(LateShadow.stage({"flags": {}}), 0)
	assert_eq(LateShadow.stage({"flags": {"mark_spread_1": true, "mark_spread_3": true}}), 2)


func test_the_last_silence() -> void:
	var bus := func(k: String) -> bool: return AudioServer.is_bus_mute(AudioServer.get_bus_index(k))
	Sfx.fall_silent()
	assert_true(bus.call("SFX") and bus.call("UI") and bus.call("Music"))
	Sfx.hush(false)
	assert_true(bus.call("SFX"), "컷신이 끝나도 돌아오지 않는다")
	Sfx.played.clear()
	Sfx.end_silence(true)
	assert_false(bus.call("SFX") or bus.call("Ambience"))
	assert_eq(Sfx.played, ["first_cricket"])
	Sfx.end_silence()


## 해가 지는 결말은 모두 풀벌레가 울고, 멈춘 하늘만 울지 않는다
func test_only_the_held_sun_stays_silent() -> void:
	var skies: Dictionary = load("res://scenes/ui/epilogue_screen.gd").SKIES
	for k: String in skies:
		assert_eq(skies[k].has("wake"), float(skies[k]["night"]) > 0.0, k)
