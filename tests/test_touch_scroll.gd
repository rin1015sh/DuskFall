extends "res://tests/test_case.gd"
## 터치 스크롤·맵 터치(2026-12-18): 단추 위에서 시작한 끌기도 목록을 스크롤하고 단추는 눌리지 않는다,
## 맵 터치 기록이 떼는 신호를 놓쳐도 다음 터치가 핀치로 잡히지 않는다, 핀치 뒤 남은 손가락으로 이어서 이동.

const Router := preload("res://scenes/battle/input_router.gd")


func _list(pressed_log: Array) -> ScrollContainer:
	var sc := ScrollContainer.new()
	sc.position = Vector2(20, 20)
	sc.size = Vector2(200, 200)
	var v := VBoxContainer.new()
	sc.add_child(v)
	for i: int in 30:
		var b := Button.new()
		b.text = "b%d" % i
		b.custom_minimum_size = Vector2(180, 40)
		b.pressed.connect(func() -> void: pressed_log.append(i))
		v.add_child(b)
	tree.root.add_child(sc)
	own(sc)
	return sc


func _send(e: InputEvent) -> void:
	Input.parse_input_event(e)
	Input.flush_buffered_events()


func _touch(i: int, p: Vector2, down: bool) -> void:
	var t := InputEventScreenTouch.new()
	t.index = i
	t.position = _win(p)
	t.pressed = down
	_send(t)


func _drag_to(i: int, p: Vector2, rel: Vector2) -> void:
	var d := InputEventScreenDrag.new()
	d.index = i
	d.position = _win(p)
	d.relative = tree.root.get_final_transform().basis_xform(rel)
	_send(d)


## 화면(뷰포트) 좌표 → 창 좌표(헤드리스 창은 작아서 늘여 그린다 — 입력은 창 좌표로 넣는다)
func _win(p: Vector2) -> Vector2:
	return tree.root.get_final_transform() * p


func test_drag_over_buttons_scrolls_and_does_not_press() -> void:
	var acc := Input.use_accumulated_input
	Input.use_accumulated_input = false
	var log: Array = []
	var sc := _list(log)
	sc.get_v_scroll_bar().max_value = 30 * 44  # 레이아웃을 기다리지 않고 스크롤 범위를 잡는다
	sc.get_v_scroll_bar().page = 200
	_touch(0, Vector2(80, 180), true)
	for k: int in range(1, 16):
		_drag_to(0, Vector2(80, 180 - k * 8), Vector2(0, -8))
	_touch(0, Vector2(80, 60), false)
	Input.use_accumulated_input = acc
	assert_true(sc.scroll_vertical >= 100, "단추 위에서 시작한 끌기로 스크롤(%d)" % sc.scroll_vertical)
	assert_true(log.is_empty(), "스크롤한 뒤 손가락 밑 단추가 눌리지 않는다: %s" % [log])


func test_find_scroll_picks_inner_scrollable() -> void:
	var outer := ScrollContainer.new()
	outer.size = Vector2(300, 300)
	tree.root.add_child(outer)
	own(outer)
	var inner := ScrollContainer.new()
	inner.size = Vector2(300, 300)
	outer.add_child(inner)
	inner.get_v_scroll_bar().max_value = 1000
	inner.get_v_scroll_bar().page = 300
	outer.get_v_scroll_bar().max_value = 1000
	outer.get_v_scroll_bar().page = 300
	var TS: Script = load("res://scenes/ui/touch_scroll.gd")
	assert_eq(TS.find_scroll(tree.root, Vector2(10, 10), Vector2(0, 1)), inner, "안쪽 목록")
	inner.get_v_scroll_bar().max_value = 100  # 안쪽이 스크롤할 게 없으면 바깥
	assert_eq(TS.find_scroll(tree.root, Vector2(10, 10), Vector2(0, 1)), outer, "스크롤할 수 있는 바깥 목록")


func _ev_touch(i: int, p: Vector2, down: bool) -> InputEventScreenTouch:
	var t := InputEventScreenTouch.new()
	t.index = i
	t.position = p
	t.pressed = down
	return t


func test_router_recovers_from_lost_release() -> void:
	var r := Router.new()
	var pans: Array = []
	r.pan.connect(func(d: Vector2) -> void: pans.append(d))
	r.handle(_ev_touch(0, Vector2(100, 100), true), 0)
	# 떼는 신호를 놓쳤다(창 위에서 뗌). 다음 첫 손가락 터치는 핀치가 아니라 새 터치
	r.handle(_ev_touch(0, Vector2(300, 300), true), 1000)
	assert_eq(r.state, Router.State.TOUCH_DOWN, "남은 기록을 지우고 새 터치")
	var d := InputEventScreenDrag.new()
	d.index = 0
	d.position = Vector2(340, 300)
	d.relative = Vector2(40, 0)
	r.handle(d, 1010)
	assert_eq(r.state, Router.State.TOUCH_PAN, "끌기 = 화면 이동")
	assert_false(pans.is_empty())


func test_router_pinch_then_one_finger_pans() -> void:
	var r := Router.new()
	var pans: Array = []
	var taps: Array = []
	r.pan.connect(func(d: Vector2) -> void: pans.append(d))
	r.preview.connect(func(p: Vector2) -> void: taps.append(p))
	r.handle(_ev_touch(0, Vector2(100, 100), true), 0)
	r.handle(_ev_touch(1, Vector2(200, 100), true), 10)
	assert_eq(r.state, Router.State.PINCH)
	r.handle(_ev_touch(1, Vector2(200, 100), false), 20)
	assert_eq(r.state, Router.State.TOUCH_PAN, "핀치 뒤 남은 손가락 = 이동")
	var d := InputEventScreenDrag.new()
	d.index = 0
	d.position = Vector2(120, 100)
	d.relative = Vector2(20, 0)
	r.handle(d, 30)
	assert_false(pans.is_empty(), "남은 손가락으로 이어서 이동")
	r.handle(_ev_touch(0, Vector2(120, 100), false), 40)
	assert_true(taps.is_empty(), "핀치 끝에 손가락을 떼도 탭이 아니다")
	assert_eq(r.state, Router.State.IDLE)
