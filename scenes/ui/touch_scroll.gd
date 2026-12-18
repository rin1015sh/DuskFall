extends Node
## 터치 끌기 스크롤(오토로드 TouchScroll, 2026-12-18).
## Godot ScrollContainer는 끌기가 단추(마우스 필터 STOP) 위에서 시작하면 스크롤하지 않는다 —
## 주문 목록·레벨 업 카드·소지품처럼 단추가 꽉 찬 창에서 터치 스크롤이 '가끔' 안 먹던 원인.
## 여기서 손가락 끌기를 먼저 받아 손가락 밑의 가장 안쪽 ScrollContainer를 직접 움직이고,
## 끌기가 시작되면 손가락 밑 단추가 떼는 순간 눌리지 않게 마우스 흉내를 바깥으로 빼서 취소한다.

const DRAG_START_PX := 10.0
const FAKE := "touch_scroll_fake"

var _index := -1           # 따라가는 손가락
var _start := Vector2.ZERO
var _sc: ScrollContainer = null
var _sc_start := Vector2.ZERO  # 시작할 때 스크롤 값(x 가로, y 세로)
var _axis := Vector2.ZERO      # 이번 끌기에서 움직이는 축
var _dragging := false
var _swallow := false          # 끌기 뒤 흉내 낸 마우스 놓기까지 삼킨다


func _input(event: InputEvent) -> void:
	if event.has_meta(FAKE):
		return
	if event is InputEventScreenTouch:
		_touch(event)
	elif event is InputEventScreenDrag:
		_drag(event)
	elif event is InputEventMouse and event.device == InputEvent.DEVICE_ID_EMULATION and (_dragging or _swallow):
		# 끌기 중 흉내 낸 마우스(움직임·놓기)는 창에 보내지 않는다 — 단추가 눌리거나 엔진 스크롤과 겹치지 않게
		get_viewport().set_input_as_handled()
		if event is InputEventMouseButton and not event.pressed:
			_swallow = false


func _touch(e: InputEventScreenTouch) -> void:
	if e.pressed:
		if _index != -1 and e.index != _index:
			return  # 두 번째 손가락(핀치 등)은 건드리지 않는다
		_index = e.index
		_start = e.position
		_dragging = false
		_swallow = false
		_sc = null
		return
	if e.index != _index:
		return
	if _dragging:
		get_viewport().set_input_as_handled()
		_swallow = true  # 뒤따라오는 흉내 낸 마우스 놓기도 삼킨다
	_dragging = false
	_index = -1
	_sc = null


func _drag(e: InputEventScreenDrag) -> void:
	if e.index != _index:
		return
	var d := e.position - _start
	if not _dragging:
		if d.length() < DRAG_START_PX:
			return
		var axis := Vector2(0, 1) if absf(d.y) >= absf(d.x) else Vector2(1, 0)
		_sc = find_scroll(get_tree().root, _start, axis)
		if _sc == null:
			_index = -1  # 스크롤할 곳이 아니다(맵 끌기 등) — 이번 손가락은 놓아 준다
			return
		_axis = axis
		_sc_start = Vector2(_sc.scroll_horizontal, _sc.scroll_vertical)
		_dragging = true
		_cancel_press(e.position)
	if not is_instance_valid(_sc) or not _sc.is_visible_in_tree():
		_dragging = false
		_index = -1
		return
	if _axis.y > 0.0:
		_sc.scroll_vertical = int(_sc_start.y - d.y)
	else:
		_sc.scroll_horizontal = int(_sc_start.x - d.x)
	get_viewport().set_input_as_handled()


## 손가락 밑 단추의 누름을 취소: 흉내 낸 마우스를 화면 밖으로 옮긴 뒤 거기서 놓는다(단추는 안에서 놓여야 눌린다).
func _cancel_press(at: Vector2) -> void:
	var far := Vector2(-100000, -100000)
	var mv := InputEventMouseMotion.new()
	mv.position = far
	mv.global_position = far
	mv.relative = far - at
	mv.button_mask = MOUSE_BUTTON_MASK_LEFT
	mv.device = InputEvent.DEVICE_ID_EMULATION
	mv.set_meta(FAKE, true)
	var up := InputEventMouseButton.new()
	up.position = far
	up.global_position = far
	up.button_index = MOUSE_BUTTON_LEFT
	up.pressed = false
	up.device = InputEvent.DEVICE_ID_EMULATION
	up.set_meta(FAKE, true)
	var vp := get_viewport()
	vp.push_input.call_deferred(mv)
	vp.push_input.call_deferred(up)
	_swallow = true


## 점 아래의 가장 안쪽(가장 위에 그려진) ScrollContainer 중 그 축으로 스크롤할 수 있는 것.
static func find_scroll(from: Node, at: Vector2, axis: Vector2) -> ScrollContainer:
	var best: ScrollContainer = null
	var best_depth := -1
	var stack: Array = [[from, 0]]
	while not stack.is_empty():
		var item: Array = stack.pop_back()
		var n: Node = item[0]
		var depth: int = item[1]
		if n is CanvasItem and not (n as CanvasItem).visible:
			continue
		if n is Node3D or (n is Viewport and n != from):
			continue  # 3D 맵·SubViewport 안쪽은 화면 좌표가 다르다
		if n is ScrollContainer and (n as Control).get_global_rect().has_point(at) and _can_scroll(n, axis):
			var dd: int = depth + _layer_of(n) * 10000
			if dd >= best_depth:
				best = n
				best_depth = dd
		for ch: Node in n.get_children():
			stack.append([ch, depth + 1])
	return best


static func _can_scroll(sc: ScrollContainer, axis: Vector2) -> bool:
	if axis.y > 0.0:
		var bar := sc.get_v_scroll_bar()
		return sc.vertical_scroll_mode != ScrollContainer.SCROLL_MODE_DISABLED and bar.max_value - bar.page > 1.0
	var hb := sc.get_h_scroll_bar()
	return sc.horizontal_scroll_mode != ScrollContainer.SCROLL_MODE_DISABLED and hb.max_value - hb.page > 1.0


## 위에 뜬 창(CanvasLayer 층)이 아래 창보다 먼저 잡히게.
static func _layer_of(n: Node) -> int:
	var p := n.get_parent()
	while p != null:
		if p is CanvasLayer:
			return (p as CanvasLayer).layer
		p = p.get_parent()
	return 0
