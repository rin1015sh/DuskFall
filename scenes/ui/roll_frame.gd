extends Control
## 판정 창 가운데 틀: 위아래가 둥글게 솟은 종 모양 판에 금테 두 줄, 네 모서리 바깥에 꺾쇠와 덩굴, 난이도와 주사위 사이에 엮은 띠.
## glow(색) = 결과가 나오면 안쪽이 그 색으로 물든다.

const S := preload("res://scenes/ui/ui_style.gd")
const TOP := Color(0.055, 0.05, 0.10, 0.97)
const LOW := Color(0.19, 0.105, 0.24, 0.97)
const BAND := 124.0  # 띠 높이
const PAD := 26.0  # 판 둘레 — 꺾쇠가 서는 자리

var _glow := Color.TRANSPARENT
var _k := 0.0


func _init() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE


func glow(c: Color) -> void:
	_glow = c
	_k = 1.0 if c.a > 0.0 else 0.0
	queue_redraw()


## 판 둘레(시계 방향). in_by만큼 안으로 줄인 줄도 같은 모양.
static func outline(sz: Vector2, in_by: float = 0.0) -> PackedVector2Array:
	var c := sz / 2.0
	var hx := sz.x / 2.0 - PAD - in_by
	var hy := sz.y / 2.0 - in_by
	var quarter := PackedVector2Array()  # 위 가운데 → 오른쪽 가운데
	var dome := hx * 0.60
	for i in 15:  # 둥근 지붕
		var a := PI / 2.0 * i / 14.0 * 0.80
		quarter.append(Vector2(sin(a) * dome / sin(PI * 0.4), -hy + (1.0 - cos(a)) * 44.0))
	var y0 := quarter[-1].y + 6.0
	for i in 11:  # 어깨
		var a := PI / 2.0 * i / 10.0
		quarter.append(Vector2(dome + 5.0 + sin(a) * (hx - dome - 5.0), y0 + (1.0 - cos(a)) * 40.0))
	var out := PackedVector2Array()
	for p in quarter:
		out.append(c + p)
	for i in range(quarter.size() - 1, -1, -1):
		out.append(c + Vector2(quarter[i].x, -quarter[i].y))
	for i in range(1, quarter.size()):
		out.append(c - quarter[i])
	for i in range(quarter.size() - 1, 0, -1):
		out.append(c + Vector2(-quarter[i].x, quarter[i].y))
	return out


func _draw() -> void:
	var shape := outline(size)
	for i in 5:  # 번지는 그늘
		var closed := shape.duplicate()
		closed.append(shape[0])
		draw_polyline(closed, Color(0, 0, 0, 0.10), 26.0 - i * 4.5, true)
	var cols := PackedColorArray()
	for p in shape:
		cols.append(TOP.lerp(LOW, smoothstep(0.25, 1.0, p.y / size.y)))
	draw_polygon(shape, cols)
	_star(Vector2(size.x / 2.0, 200), 92.0)
	if _k > 0.0:
		for i in 24:
			draw_circle(Vector2(size.x / 2.0, 300), 160.0 - i * 6.0, Color(_glow, 0.011))
	var gold := S.GOLD.lerp(_glow, 0.35 * _k) if _k > 0.0 else S.GOLD
	_loop(shape, Color(0.03, 0.02, 0.03), 7.0)
	_loop(shape, gold, 2.6)
	_loop(outline(size, 7.0), Color(S.BRONZE, 0.85), 1.4)
	_band()
	for sx: float in [-1.0, 1.0]:
		for sy: float in [-1.0, 1.0]:
			_corner(sx, sy)


func _loop(pts: PackedVector2Array, col: Color, w: float) -> void:
	var p := pts.duplicate()
	p.append(p[0])
	draw_polyline(p, col, w, true)


## 주사위 뒤 옅은 별자리 원
func _star(c: Vector2, r: float) -> void:
	var col := Color(0.75, 0.62, 0.85, 0.10)
	for k: float in [1.0, 0.72]:
		draw_arc(c, r * k, 0, TAU, 72, col, 1.2, true)
	for i in 12:
		var d := Vector2.from_angle(TAU * i / 12.0)
		draw_line(c + d * r * 0.72, c + d * r * (1.0 if i % 3 else 1.14), col, 1.2, true)


## 난이도와 주사위를 가르는 띠: 두 가닥이 엮인 금줄, 가운데는 민 판
func _band() -> void:
	var x0 := PAD + 2.0
	var x1 := size.x - PAD - 2.0
	draw_rect(Rect2(x0, BAND - 7, x1 - x0, 14), Color(0.05, 0.03, 0.05))
	for y: float in [BAND - 7, BAND + 7]:
		draw_line(Vector2(x0, y), Vector2(x1, y), S.GOLD, 1.6, true)
	var mid := size.x / 2.0
	for side: Array in [[x0 + 14, mid - 36], [mid + 36, x1 - 14]]:
		for ph: float in [0.0, PI]:
			var pts := PackedVector2Array()
			var n := 60
			for i in n + 1:
				var x := lerpf(side[0], side[1], i / float(n))
				pts.append(Vector2(x, BAND + sin((x - side[0]) * 0.36 + ph) * 3.8))
			draw_polyline(pts, S.GOLD_SOFT if ph > 0.0 else S.GOLD, 1.7, true)
	draw_rect(Rect2(mid - 30, BAND - 4, 60, 8), Color(S.BRONZE, 0.75))
	_gem(Vector2(mid, BAND), 6.0)
	for x: float in [x0, x1]:
		_gem(Vector2(x, BAND), 9.0)


func _gem(c: Vector2, r: float) -> void:
	var p := PackedVector2Array([c + Vector2(0, -r), c + Vector2(r, 0), c + Vector2(0, r), c + Vector2(-r, 0)])
	draw_colored_polygon(p, S.GOLD)
	draw_colored_polygon(PackedVector2Array([p[0], c, p[3]]), Color(1.0, 0.9, 0.68))
	p.append(p[0])
	draw_polyline(p, Color(0.05, 0.03, 0.03), 1.5, true)


## 바깥 모서리: 꺾쇠 한 줄과 안으로 말린 덩굴
func _corner(sx: float, sy: float) -> void:
	var c := size / 2.0
	var at := func(x: float, y: float) -> Vector2: return c + Vector2((c.x - x) * sx, (c.y - y) * sy)
	var vine := PackedVector2Array()
	for i in 19:
		var t := i / 18.0
		var a: Vector2 = at.call(118.0, -2.0)
		var b: Vector2 = at.call(34.0, 8.0)
		var d: Vector2 = at.call(0.0, 112.0)
		vine.append(a.lerp(b, t).lerp(b.lerp(d, t), t))
	var hook := PackedVector2Array([at.call(86.0, 12.0), at.call(12.0, 12.0), at.call(12.0, 78.0)])
	for l: Array in [[hook, 2.0], [vine, 1.8]]:
		draw_polyline(l[0], Color(0.03, 0.02, 0.03, 0.9), float(l[1]) + 3.0, true)
		draw_polyline(l[0], S.GOLD_SOFT, l[1], true)
	_gem(at.call(12.0, 12.0), 5.0)


## 고른 말 밑의 가는 나눔 줄
class Flourish extends Control:
	func _init() -> void:
		custom_minimum_size = Vector2(0, 14)
		mouse_filter = Control.MOUSE_FILTER_IGNORE

	func _draw() -> void:
		var m := Vector2(size.x / 2.0, 5)
		for s: float in [-1.0, 1.0]:
			draw_polyline_colors(PackedVector2Array([m + Vector2(s * 210, 0), m + Vector2(s * 40, 0), m + Vector2(s * 14, 2), m + Vector2(0, 7)]),
				PackedColorArray([Color(S.GOLD, 0.0), S.GOLD, S.GOLD, S.GOLD]), 1.6, true)
