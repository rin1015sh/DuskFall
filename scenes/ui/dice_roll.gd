extends Control
## 판정 주사위 연출(2026-12-05 — BG3식 보이는 굴림): d20이 구르며 숫자가 바뀌다가 실제 굴림 값(natural)에 멈춘다.
## 굴림은 규칙 쪽에서 이미 끝났다(Interact.visible_check) — 이 창은 결과를 보여 주기만 한다.
## 숫자 바꾸기는 따로 둔 난수를 쓴다(규칙 Dice를 건드리지 않음). 자연 20 금빛·자연 1 붉게.
## roll(natural, success) 뒤 finished 신호. 구르는 중 누르면 skip()으로 바로 멈춘다. 테스트·캡처는 instant = true로 바로 멈춘다.

const S := preload("res://scenes/ui/ui_style.gd")

signal finished

const DURATION := 1.1
var natural := 20
var success := true
var instant := false
var _t := -1.0
var _shown := 20
var _rng := RandomNumberGenerator.new()
var _spin := 0.0
var skipped := false  # 눌러서 건너뛰었다(검토 P2-9) — 뒤 0.35초 쉼도 건너뛴다


func _ready() -> void:
	custom_minimum_size = Vector2(120, 120)
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func roll(nat: int, ok: bool) -> void:
	natural = nat
	success = ok
	_rng.randomize()
	_t = DURATION if instant else 0.0
	_shown = natural if instant else _rng.randi_range(1, 20)
	set_process(true)
	if instant:
		_land()
	queue_redraw()


## 남은 시간에 따라 숫자를 바꾸는 간격(처음엔 빠르게, 끝에 느리게)
static func flicker_gap(t: float) -> float:
	var k := clampf(t / DURATION, 0.0, 1.0)
	return lerpf(0.04, 0.22, k * k)


var _next := 0.0


func _process(d: float) -> void:
	if _t < 0.0 or _t >= DURATION:
		set_process(false)
		return
	_t += d
	_spin += d * lerpf(14.0, 1.0, clampf(_t / DURATION, 0.0, 1.0))
	if _t >= DURATION:
		_land()
	elif _t >= _next:
		_next = _t + flicker_gap(_t)
		var v := _rng.randi_range(1, 20)
		_shown = v if v != _shown else (v % 20) + 1
	queue_redraw()


## 구르는 중에 누르면(클릭·탭·Space·Enter) 바로 결과(검토 P2-9).
func skip() -> void:
	if _t >= 0.0 and _t < DURATION:
		skipped = true
		_land()


func _input(e: InputEvent) -> void:
	if _t < 0.0 or _t >= DURATION or not is_visible_in_tree():
		return
	var press: bool = (e is InputEventMouseButton and e.pressed) or (e is InputEventScreenTouch and e.pressed) \
			or (e is InputEventKey and e.pressed and not e.echo and e.keycode in [KEY_SPACE, KEY_ENTER, KEY_KP_ENTER, KEY_ESCAPE])
	if press:
		skip()
		get_viewport().set_input_as_handled()


func _land() -> void:
	_t = DURATION
	_shown = natural
	_spin = 0.0
	queue_redraw()
	finished.emit()


func is_done() -> bool:
	return _t >= DURATION


func _draw() -> void:
	var c := size / 2.0
	var r := minf(size.x, size.y) * 0.44
	var landed := is_done()
	var scale := 1.0
	if landed:
		scale = 1.08
	var rot := sin(_spin) * 0.35
	var hexp := PackedVector2Array()
	for i in 6:
		var a := TAU * i / 6.0 - PI / 2 + rot
		hexp.append(c + Vector2(cos(a), sin(a)) * r * scale)
	var face := S.BG
	var edge := S.BRONZE
	if landed:
		if natural == 20:
			edge = S.GOLD
			face = Color(0.32, 0.25, 0.12)
		elif natural == 1:
			edge = Color(0.75, 0.25, 0.2)
			face = Color(0.25, 0.09, 0.08)
		else:
			edge = S.HP_ALLY.lightened(0.2) if success else S.HP.lightened(0.2)
	draw_colored_polygon(hexp, face)
	hexp.append(hexp[0])
	draw_polyline(hexp, edge, 3.0, true)
	# 안쪽 세모(정이십면체 앞면)와 꼭짓점으로 가는 선
	var tri := PackedVector2Array()
	for i in 3:
		var a := TAU * i / 3.0 - PI / 2 + rot
		tri.append(c + Vector2(cos(a), sin(a)) * r * 0.62 * scale)
	for i in 3:
		draw_line(tri[i], tri[(i + 1) % 3], Color(edge, 0.7), 1.5, true)
		draw_line(tri[i], hexp[i * 2], Color(edge, 0.45), 1.0, true)
		draw_line(tri[i], hexp[(i * 2 + 1) % 6], Color(edge, 0.45), 1.0, true)
		draw_line(tri[i], hexp[(i * 2 + 5) % 6], Color(edge, 0.45), 1.0, true)
	var font := S.title_font()
	var fs := int(r * 0.62)
	var txt := str(_shown)
	var w := font.get_string_size(txt, HORIZONTAL_ALIGNMENT_CENTER, -1, fs).x
	draw_string_outline(font, c + Vector2(-w / 2.0, fs * 0.36), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, 4, Color(0, 0, 0, 0.8))
	draw_string(font, c + Vector2(-w / 2.0, fs * 0.36), txt, HORIZONTAL_ALIGNMENT_LEFT, -1, fs, edge.lightened(0.35) if landed else S.TEXT)
