extends RefCounted
## 초상 몬스터 머리(2026-12-24): 필드 인형(monster_head)과 같은 art.doll.anatomy.skull을 따라 그린다 — 사람 얼굴에 색만 입히지 않는다.
## 머리 좌표: x 옆(+ = 화면 오른쪽 볼), y 아래로 +, z 앞. 머리 반지름 약 12.8(pface와 같은 크기).

const C := preload("res://scenes/ui/portrait/pcanvas.gd")
const Face := preload("res://scenes/ui/portrait/pface.gd")
const HEADS := ["hyena", "shaggy", "corpse", "gaunt", "troll", "brute", "insect", "helm", "block", "rock", "shade", "devil", "giant"]
const TOOTH := Color(0.93, 0.88, 0.76)


static func skull(lk: Dictionary) -> String:
	var s := str((lk.get("anatomy", {}) as Dictionary).get("skull", ""))
	return s if s in HEADS else ""


## 머리 자세(기준점·돌림)
static func pose(cv: C, s: String) -> void:
	var o: Dictionary = {"hyena": [Vector2(37, 28), 38.0], "insect": [Vector2(34, 29), 30.0], "troll": [Vector2(35, 30), 28.0], "brute": [Vector2(33, 28), 18.0],
		"shade": [Vector2(33, 27), 16.0], "helm": [Vector2(33, 27), 20.0], "block": [Vector2(33, 27), 20.0], "rock": [Vector2(33, 28), 16.0], "devil": [Vector2(34, 30), 20.0]}
	var v: Array = o.get(s, [Vector2(33, 28), 20.0])
	cv.pose(v[0], v[1], 0.0)


static func _b(x: float, y: float, z: float, rx: float, ry: float, rz: float) -> Array:
	return [Vector3(x, y, z), Vector3(rx, ry, rz)]


## 좌우 한 쌍
static func _two(x: float, y: float, z: float, rx: float, ry: float, rz: float) -> Array:
	return [_b(-x, y, z, rx, ry, rz), _b(x, y, z, rx, ry, rz)]


static func _spike(cv: C, r: Array, a: Vector3, dir: Vector2, w: float, bend := Vector2.ZERO, bias := 0.0) -> void:
	var p := cv.at(a)
	var s := Vector2(p.x, p.y)
	cv.lock(s, s + dir * 0.5 + bend, s + dir, w, 0.9, r, bias, -1.0, 0.1)


## 눈: 짙은 눈구멍 속 빛나는 눈동자. lid = 처진 눈두덩
static func _eyes(cv: C, lk: Dictionary, x: float, y: float, z: float, skin: Color, w := 3, h := 2, white := false) -> void:
	var iris := C._hex(lk.get("eye_color"), "#d8a030")
	var dark := C.mul(skin, 0.22).lerp(Color(0.06, 0.03, 0.05), 0.5)
	for s: float in [-1.0, 1.0]:
		var e := cv.at(Vector3(s * x, y, z))
		var ex := int(e.x)
		var ey := int(e.y)
		var ww := w - (1 if s < 0.0 else 0)
		for yy in range(-2, h + 1):
			for xx in range(-ww, ww + 1):
				if absi(xx) == ww and (yy == -2 or yy == h):
					continue
				cv.put(ex + xx, ey + yy, dark)
		for yy in h:
			for xx in range(-ww + 1, ww):
				var inner := int(s) * xx < 0
				if yy == 0 and inner and absi(xx) == ww - 1:
					continue  # 안쪽이 처진 사나운 눈
				var c := iris.lightened(0.12) if yy > 0 else C.mul(iris, 0.86)
				if white and absi(xx) == ww - 1:
					c = Color(0.88, 0.85, 0.76)
				cv.put(ex + xx, ey + yy, c)
		if white:
			cv.put(ex, ey, dark)
			cv.put(ex, ey + 1, dark)
		else:
			cv.put(ex, ey, iris.lightened(0.6))


## 입: 이빨 줄 달린 벌어진 입(가로 -w~w). gap = 벌어진 높이, up/down = 이빨 간격(0 없음)
static func _mouth(cv: C, y: float, z: float, w: float, gap: int, skin: Color, up := 3, down := 3, sag := 0.0) -> void:
	var a := cv.at(Vector3(-w, y, z - w * 0.35))
	var b := cv.at(Vector3(w, y, z - w * 0.35))
	var n := maxi(3, int(b.x - a.x))
	var dark := C.mul(skin, 0.18).lerp(Color(0.2, 0.04, 0.06), 0.55)
	for i in n + 1:
		var t := float(i) / n
		var g := maxi(1, roundi(gap * (0.45 + 0.55 * sin(t * PI))))
		var y0 := roundi(lerpf(a.y, b.y, t) + sin(t * PI) * sag)
		for k in g:
			cv.put(int(a.x) + i, y0 + k, dark if k < g - 1 or g < 3 else dark.lightened(0.12))
		if up > 0 and i % up == 1:
			cv.put(int(a.x) + i, y0, TOOTH)
			if g > 3:
				cv.put(int(a.x) + i, y0 + 1, C.mul(TOOTH, 0.85))
		if down > 0 and i % down == (2 % down) and g > 1:
			cv.put(int(a.x) + i, y0 + g - 1, C.mul(TOOTH, 0.9))
		cv.shade(int(a.x) + i, y0 + g, 0.72)


static func _tusk(cv: C, x: float, y: float, z: float, h: float, w := 4.0) -> void:
	var r := C.ramp(Color("#e4dac0"), C.LEATHER)
	for s: float in [-1.0, 1.0]:
		var p := cv.at(Vector3(s * x, y, z))
		cv.lock(Vector2(p.x, p.y), Vector2(p.x + s * 1.2, p.y - h * 0.5), Vector2(p.x + s * 0.4, p.y - h), w, 1.0, r, 0.0, -1.0, 0.1)


## 덩이를 칠하고 결을 얹는다
static func _paint(cv: C, balls: Array, r: Array, kind: int, soft := 1.4, tex := Callable(), sm := 2) -> Dictionary:
	var s := cv.surface(balls, true, soft)
	C.smooth(s, sm)
	cv.fill(s, r, kind, tex)
	return s


static func _hide(x: int, y: int, _n: Vector3, _z: float) -> float:  # 거친 살갗 — 드문 얼룩
	var h := C.h1(float(x / 2) * 3.7 + float(y / 2) * 11.3)
	return -0.16 if h < 0.08 else (0.1 if h > 0.95 else 0.0)


static func _fur(x: int, y: int, _n: Vector3, _z: float) -> float:
	var col := x / 2
	var j := C.h1(col * 3.1 + ((y + int(C.h1(col) * 5.0)) / 5) * 7.7)
	return -0.2 if j < 0.16 else (0.14 if j > 0.88 else 0.0)


static func _ear(cv: C, r: Array, x: float, y: float, tip: Vector2, w: float) -> void:
	for s: float in [-1.0, 1.0]:
		var a := cv.at(Vector3(s * x, y, -2.0))
		Face._leaf(cv, Vector2(a.x, a.y), Vector2(a.x + s * tip.x, a.y + tip.y), w * (1.0 if s > 0 else 0.8), r, C.ramp(C.mul(r[1], 1.1), C.SKIN))


static func head(cv: C, lk: Dictionary, s: String) -> void:
	var skin := C._hex(lk.get("skin"), "#8a7a5a")
	var hc := C._hex(lk.get("hair"), "#4a3222")
	var bald := hc.a < 0.01
	if bald:
		hc = skin.darkened(0.45)
	var r := C.ramp(skin, C.SKIN if s in ["corpse", "gaunt", "troll", "brute", "devil", "giant"] else C.LEATHER)
	var rh := C.ramp(hc, C.HAIR)
	var dk := C.mul(skin, 0.2).lerp(Color(0.08, 0.03, 0.05), 0.5)
	for y in range(int(cv.origin.y) + 9, int(cv.origin.y) + 24):  # 턱이 목에 드리운 그늘
		for x in range(int(cv.origin.x) - 14, int(cv.origin.x) + 15):
			cv.shade(x, y, 0.55 if y < int(cv.origin.y) + 19 else 0.75)
	match s:
		"hyena":
			var ra := C.ramp(skin, C.FUR)
			var rb := C.ramp(skin.darkened(0.55), C.FUR)
			for i in 9:  # 정수리에서 목덜미로 서는 갈기
				_spike(cv, rh, Vector3(1.0 + i * 0.9, -13.0 + i * 3.4, -5.0 - i * 0.6), Vector2(5.0 + i * 1.3, -10.0 + i * 1.6), 6.0, Vector2(-1, -2), -0.05 * (i % 3))
			for sx: float in [-1.0, 1.0]:  # 둥근 귀
				var e := cv.at(Vector3(sx * 8.4, -12.5, -3.0))
				cv.fill(cv.surface([[Vector3(e.x, e.y, 0), Vector3(5.2, 6.2, 4)]], false), ra, C.FUR, _fur)
				cv.fill(cv.surface([[Vector3(e.x - 0.8, e.y + 1.0, 0), Vector3(3.0, 4.0, 2)]], false), rb, C.FUR)
			_paint(cv, [_b(0, 8.6, 12.0, 4.6, 3.0, 9.0)], C.ramp(skin.darkened(0.25), C.FUR), C.FUR, 1.4, _fur)
			var su := _paint(cv, [_b(0, -3.0, -1.0, 11.4, 10.6, 12.0), _b(0, 2.6, 10.0, 6.4, 5.4, 9.0), _b(0, 3.4, 18.0, 5.2, 4.4, 5.4)] + _two(5.4, 2.0, 2.0, 6.4, 7.0, 7.0) + _two(4.8, -5.0, 7.0, 4.4, 2.6, 4.0), ra, C.FUR, 1.6, _fur)
			for i: int in su:  # 짙은 주둥이 끝·볼 얼룩
				var x := i % C.N
				var y := i / C.N
				var p := cv.unrot(x + 0.5 - cv.origin.x, y + 0.5 - cv.origin.y, float(su[i][1]))
				if p.z > 15.5 + C.h1(y) * 2.0 or C.h1(floorf(p.x / 3.0) * 5.1 + floorf(p.y / 3.0) * 2.3) > 0.86 and p.z < 6.0 and p.y > -4.0:
					cv.put(x, y, rb[C.step((su[i][0] as Vector3).dot(C.LIGHT) + 0.1, C.FUR)])
			var a := cv.at(Vector3(0, 7.2, 22.0))
			var b := cv.at(Vector3(6.4, 7.6, 5.0))
			for i in int(b.x - a.x) + 1:
				var yy := roundi(lerpf(a.y, b.y, i / maxf(1.0, b.x - a.x)) - (2.0 if i > int(b.x - a.x) - 3 else 0.0))
				cv.put(int(a.x) + i, yy, dk)
				if i % 3 == 1:
					cv.put(int(a.x) + i, yy + 1, TOOTH)
					if i < 5:
						cv.put(int(a.x) + i, yy + 2, C.mul(TOOTH, 0.88))
			var n := cv.at(Vector3(0, 1.0, 23.0))
			cv.fill(cv.surface([[Vector3(n.x + 1, n.y, 0), Vector3(3.6, 2.6, 3)]], false), C.ramp(Color("#241c1e"), C.LEATHER), C.LEATHER)
			_eyes(cv, lk, 5.0, -3.6, 9.4, skin)
		"shaggy":
			for i in 15:  # 얼굴을 두른 털
				var g := lerpf(-2.5, 2.5, i / 14.0)
				_spike(cv, rh, Vector3(sin(g) * 11.0, -cos(g) * 11.0, -4.0), Vector2(sin(g) * 9.0, -cos(g) * 6.0 + 4.0), 8.0, Vector2(0, -2), -0.05 * (i % 3))
			_ear(cv, r, 11.0, -5.0, Vector2(13.0, -4.0), 9.0)
			_paint(cv, [_b(0, -2.0, 0, 11.6, 12.0, 11.0), _b(0, 7.0, 6.0, 8.6, 6.4, 7.0), _b(0, 4.4, 12.0, 4.6, 4.0, 4.6)] + _two(5.0, -5.0, 8.6, 5.0, 2.8, 4.0), r, C.FUR, 1.6, _fur)
			var n := cv.at(Vector3(0, 2.6, 16.4))
			cv.fill(cv.surface([[Vector3(n.x + 0.5, n.y, 0), Vector3(3.8, 2.6, 3)]], false), C.ramp(Color("#2a1c1a"), C.LEATHER), C.LEATHER)
			_mouth(cv, 9.4, 13.0, 5.6, 3, skin, 3, 0)
			_tusk(cv, 4.0, 11.0, 11.0, 5.0, 3.0)
			_eyes(cv, lk, 5.0, -2.6, 11.6, skin)
			for i in 7:
				_spike(cv, rh, Vector3((i - 3) * 3.0, -12.0 + absf(i - 3.0), 5.0), Vector2((i - 3) * 1.0 - 2.0, 6.0 + (i % 2) * 2.0), 5.0, Vector2(-1, 0), 0.03 * (i % 3))
			for i in 6:
				_spike(cv, rh, Vector3((i - 2.5) * 3.8, 11.0, 5.0), Vector2((i - 2.5) * 0.8, 9.0 + (i % 2) * 3.0), 6.0, Vector2.ZERO, -0.06 * (i % 3))
		"corpse":
			_paint(cv, [_b(0, 14.0, 3.0, 6.4, 4.6, 6.4)], r, C.SKIN, 1.4, _hide)
			_paint(cv, [_b(0, -3.6, -1.0, 11.4, 12.0, 12.4), _b(0, 5.0, 5.0, 8.0, 5.6, 7.0)] + _two(6.0, 2.6, 5.6, 3.8, 2.6, 4.0) + _two(4.8, -3.8, 8.0, 4.8, 2.2, 3.6), r, C.SKIN, 1.0, _hide)
			_mouth(cv, 8.0, 11.0, 5.4, 6, skin, 2, 3)
			var w := cv.at(Vector3(7.0, -6.0, 6.0))  # 벗겨진 살 — 뼈가 비침
			cv.fill(cv.surface([[Vector3(w.x, w.y, 0), Vector3(4.6, 5.4, 3)]], false), C.ramp(Color("#7a2c28"), C.SKIN), C.SKIN, _hide)
			cv.fill(cv.surface([[Vector3(w.x + 0.6, w.y - 0.4, 0), Vector3(2.4, 3.2, 3)]], false), C.ramp(Color("#d8ccb0"), C.LEATHER), C.LEATHER)
			var n := cv.at(Vector3(0, 3.6, 12.4))
			for q: Array in [[-1, 0], [0, -1], [0, 0], [1, 0], [-1, 1], [1, 1]]:
				cv.put(int(n.x) + int(q[0]), int(n.y) + int(q[1]), dk)
			_eyes(cv, lk, 5.0, -1.0, 10.4, skin, 3, 2)
			for i in 8:
				_spike(cv, rh, Vector3((i - 3.5) * 2.9, -13.0 + absf(i - 3.5) * 1.1, 1.0), Vector2((i - 3.5) * 1.6, 7.0 + (i * 5) % 7), 3.4, Vector2((i - 3.5) * 0.6, -4), -0.04 * (i % 3))
		"gaunt":
			if not bald:
				for i in 9:
					_spike(cv, rh, Vector3((i - 4) * 2.8, -9.0, -6.0), Vector2((i - 4) * 1.6, 30.0 + (i % 3) * 3.0), 7.0, Vector2((i - 4) * 1.4, 0), -0.05 * (i % 3))
			_ear(cv, r, 10.0, -1.0, Vector2(9.0, -9.0), 6.0)
			_paint(cv, [_b(0, 11.6, 5.0, 5.8, 5.2, 6.4)], r, C.SKIN, 1.4, _hide)
			_paint(cv, [_b(0, -4.0, -1.0, 11.2, 12.0, 12.6), _b(0, 5.0, 7.0, 6.4, 5.4, 5.6)] + _two(6.6, 2.0, 5.4, 3.2, 2.0, 3.8) + _two(4.8, -4.4, 8.4, 4.6, 2.2, 3.4), r, C.SKIN, 0.7, _hide)
			for sx: float in [-1.0, 1.0]:  # 움푹 꺼진 볼
				var q := cv.at(Vector3(sx * 6.4, 7.0, 6.0))
				for yy in 6:
					for xx in 3:
						cv.shade(int(q.x) + xx - 1, int(q.y) + yy - 2, 0.7)
			var n := cv.at(Vector3(0, 3.4, 12.6))
			for q: Array in [[-1, 0], [-1, -1], [1, 0], [0, 0]]:
				cv.put(int(n.x) + int(q[0]), int(n.y) + int(q[1]), dk)
			_mouth(cv, 8.4, 11.4, 6.2, 4, skin, 2, 2, 1.0)
			_eyes(cv, lk, 5.0, -1.4, 10.6, skin, 3, 2)
		"troll":
			for i in 9:
				_spike(cv, rh, Vector3((i - 4) * 2.4, -11.0 + absf(i - 4.0) * 0.6, -4.0), Vector2((i - 4) * 2.4 + 5.0, -3.0 + absf(i - 3.0) * 3.4), 7.0, Vector2((i - 4) * 1.0, -5), -0.05 * (i % 3))
			_ear(cv, r, 9.4, -1.0, Vector2(15.0, 5.0), 7.0)
			_paint(cv, [_b(0, 12.4, 6.0, 8.0, 6.0, 8.0)], r, C.SKIN, 1.6, _hide)
			_paint(cv, [_b(0, -4.0, -1.0, 10.4, 12.6, 11.6), _b(0, 4.0, 5.0, 8.0, 6.4, 7.0)] + _two(5.0, -4.6, 8.0, 5.0, 3.0, 4.4), r, C.SKIN, 1.3, _hide)
			_mouth(cv, 9.6, 13.0, 6.6, 4, skin, 3, 0)
			_eyes(cv, lk, 4.8, -1.4, 10.6, skin)
			_paint(cv, [_b(0, -1.0, 12.0, 2.8, 4.0, 3.6), _b(0, 4.4, 15.6, 3.4, 5.4, 3.8), _b(0, 8.4, 16.6, 3.6, 3.4, 3.6)], C.ramp(skin.lightened(0.08), C.SKIN), C.SKIN, 1.6)  # 길게 처진 코
			_tusk(cv, 5.6, 14.4, 11.0, 9.0)
			for q: Array in [[7.5, -8.0], [-4.0, -10.0], [8.0, 5.0]]:  # 사마귀
				var p := cv.at(Vector3(q[0], q[1], 8.0))
				cv.fill(cv.surface([[Vector3(p.x, p.y, 0), Vector3(1.6, 1.6, 2)]], false), r, C.SKIN)
		"brute":
			_ear(cv, r, 11.0, 0.0, Vector2(6.0, -3.0), 7.0)
			_paint(cv, [_b(0, -3.0, -1.0, 11.0, 9.4, 11.0), _b(0, 4.0, 4.0, 9.4, 6.0, 7.6)] + _two(5.4, -3.8, 8.4, 5.4, 2.8, 4.0), r, C.SKIN, 1.3, _hide)
			_paint(cv, [_b(0, 12.0, 5.0, 11.6, 6.8, 9.4)] + _two(8.0, 10.0, 2.0, 5.0, 5.6, 6.0), r, C.SKIN, 1.6, _hide)  # 아래턱이 위턱보다 앞
			_mouth(cv, 8.0, 14.0, 8.4, 3, skin, 0, 3, -1.0)
			_paint(cv, [_b(0, 3.0, 12.6, 4.2, 3.2, 3.8)] + _two(3.0, 4.0, 11.4, 2.2, 2.0, 2.4), C.ramp(skin.lightened(0.06), C.SKIN), C.SKIN, 1.4)
			_tusk(cv, 6.4, 10.4, 12.0, 8.0, 5.0)
			_eyes(cv, lk, 5.0, -1.0, 11.4, skin, 3, 2, true)
			if not bald:
				for i in 7:
					_spike(cv, rh, Vector3((i - 3) * 2.8, -9.6 + absf(i - 3.0) * 0.6, 0.0), Vector2((3 - i) * 1.6 + 3.0, -9.0 + absf(i - 3.0)), 6.0, Vector2.ZERO, -0.05 * (i % 3))
		"giant":
			if not bald:
				for i in 9:
					_spike(cv, rh, Vector3((i - 4) * 3.0, -6.0, -6.0), Vector2((i - 4) * 1.6, 24.0), 7.0, Vector2((i - 4) * 1.6, -2), -0.05 * (i % 3))
			_ear(cv, r, 11.0, 1.0, Vector2(3.4, -3.0), 7.0)
			_paint(cv, [_b(0, -3.0, -1.0, 11.8, 12.4, 12.0), _b(0, 7.0, 4.0, 9.6, 7.4, 8.0)] + _two(5.4, -3.8, 9.0, 5.2, 2.8, 4.0) + _two(6.2, 3.0, 7.0, 4.0, 2.8, 4.0), r, C.SKIN, 1.2, _hide)
			_paint(cv, [_b(0, -0.6, 12.4, 2.6, 4.4, 3.2), _b(0, 3.0, 14.0, 3.8, 2.8, 3.4)], C.ramp(skin.lightened(0.06), C.SKIN), C.SKIN, 1.4)
			_eyes(cv, lk, 5.2, -0.8, 11.0, skin, 3, 2, true)
			_mouth(cv, 8.0, 12.0, 5.0, 2, skin, 0, 0)
			if not bald:
				for row in 2:
					for i in 9:  # 두툼한 수염
						_spike(cv, rh, Vector3((i - 4) * 2.5, 9.0 + row * 3.0 - absf(i - 4.0) * (1.7 - row * 0.5), 9.0 - absf(i - 4.0)), Vector2((i - 4) * 0.6 - 1.0, 13.0 + row * 5.0 - absf(i - 4.0)), 6.0, Vector2((i - 4) * 0.5, 0), -0.06 * ((i + row) % 3))
				for sx: float in [-1.0, 1.0]:
					_spike(cv, rh, Vector3(sx * 0.8, 6.0, 13.6), Vector2(sx * 8.0, 4.0), 5.0, Vector2(0, -1.0), 0.08)
				if not bool(lk.get("helmet", false)) and str((lk.get("head_look", {}) as Dictionary).get("shape", "")) == "":
					for i in 8:
						_spike(cv, rh, Vector3((i - 3.5) * 2.8, -14.0 + absf(i - 3.5), 0.0), Vector2((i - 3.5) * 1.4, 6.0), 6.0, Vector2((i - 3.5) * 1.0, -3), -0.05 * (i % 3))
		"devil":
			var rk := C.ramp(C._hex(lk.get("horn_color"), "#3a2e2a").lightened(0.08), C.LEATHER)
			var kind := str((lk.get("anatomy", {}) as Dictionary).get("horns", "up"))
			var draw_horn := func(sx: float) -> void:
				var h := cv.at(Vector3(sx * 7.6, -9.6, 0.0))
				var p := Vector2(h.x, h.y)
				match kind:
					"ram":
						cv.lock(p, p + Vector2(sx * 7, -13), p + Vector2(sx * 16, -2), 8.0, 6.0, rk, 0.0, -1.0, 0.1)
						cv.lock(p + Vector2(sx * 15.5, -3), p + Vector2(sx * 17, 9), p + Vector2(sx * 8, 11), 6.0, 1.2, rk, -0.08, -1.0, 0.1)
					"wide":
						cv.lock(p, p + Vector2(sx * 10, 0), p + Vector2(sx * 16, -6), 8.0, 6.0, rk, 0.0, -1.0, 0.1)
						cv.lock(p + Vector2(sx * 15, -5), p + Vector2(sx * 20, -10), p + Vector2(sx * 16, -20), 6.0, 1.0, rk, 0.04, -1.0, 0.1)
					_:
						cv.lock(p, p + Vector2(sx * 9, -5), p + Vector2(sx * 7, -18), 7.0, 1.0, rk, 0.0, -1.0, 0.1)
						var q := cv.at(Vector3(sx * 4.0, -11.5, 6.0))
						cv.lock(Vector2(q.x, q.y), Vector2(q.x + sx * 1.5, q.y - 4), Vector2(q.x + sx, q.y - 8), 4.0, 1.0, rk, 0.05, -1.0, 0.1)
			draw_horn.call(-1.0)
			_ear(cv, r, 10.0, -1.0, Vector2(9.0, -6.0), 6.0)
			_paint(cv, [_b(0, 12.6, 6.0, 6.0, 5.6, 6.6), _b(0, 16.6, 9.0, 2.6, 3.4, 3.0)], r, C.SKIN, 1.4, _hide)
			_paint(cv, [_b(0, -3.6, -1.0, 11.0, 11.8, 12.0), _b(0, 5.0, 5.0, 8.6, 5.8, 7.0)] + _two(6.2, 2.0, 6.6, 4.0, 2.6, 4.0) + _two(5.0, -4.4, 9.0, 5.2, 2.8, 4.0), r, C.SKIN, 0.9, _hide)
			_paint(cv, [_b(0, -0.6, 12.4, 2.0, 4.2, 2.8), _b(0, 3.0, 13.6, 3.0, 2.0, 2.6)], r, C.SKIN, 1.2)
			_mouth(cv, 8.0, 12.4, 6.4, 4, skin, 3, 3, 1.2)
			for sx: float in [-1.0, 1.0]:  # 송곳니
				var p := cv.at(Vector3(sx * 4.0, 8.4, 12.0))
				for k in 4:
					cv.put(int(p.x), int(p.y) + k, C.mul(TOOTH, 1.0 - k * 0.06))
			_eyes(cv, lk, 5.0, -1.4, 11.4, skin)
			draw_horn.call(1.0)
		"insect":
			for i in 6:  # 뒤로 뻗은 볏
				_spike(cv, r, Vector3(1.0 + i * 1.6, -12.0 + i * 3.0, -5.0), Vector2(12.0 - i * 0.6, -7.0 + i * 2.6), 5.0, Vector2(0, -2), -0.05 * (i % 3))
			_paint(cv, [_b(0, -5.0, -5.0, 9.6, 10.0, 15.0), _b(0, 1.0, 5.0, 8.4, 8.6, 9.0), _b(0, 7.6, 9.0, 5.4, 5.4, 6.0)], r, C.LEATHER, 1.2, func(_x: int, y: int, _n: Vector3, z: float) -> float: return -0.25 if (y + int(z * 0.4)) % 6 == 0 else 0.0)
			var ic := C._hex(lk.get("eye_color"), "#60c0ff")
			var ri := C.ramp(ic, C.METAL)
			for sx: float in [-1.0, 1.0]:  # 겹눈
				var e := cv.at(Vector3(sx * 6.4, -2.6, 8.4))
				var es := cv.surface([[Vector3(e.x, e.y, 0), Vector3(4.8 if sx > 0 else 3.4, 6.0, 4)]], false)
				cv.fill(es, ri, C.METAL, func(x: int, y: int, _n: Vector3, _z: float) -> float: return -0.35 if (x + (y / 2) % 2) % 3 == 0 or y % 3 == 0 else 0.05)
				var a := cv.at(Vector3(sx * 3.4, -11.0, 6.0))  # 더듬이
				cv.lock(Vector2(a.x, a.y), Vector2(a.x + sx * 4 - 3, a.y - 8), Vector2(a.x + sx * 9 - 6, a.y - 9), 2.4, 1.0, r, 0.1, -1.0, 0.0)
			var rb := C.ramp(Color("#d8ccb0"), C.LEATHER)
			for sx: float in [-1.0, 1.0]:  # 집게턱
				var m := cv.at(Vector3(sx * 5.4, 9.6, 10.0))
				cv.lock(Vector2(m.x, m.y), Vector2(m.x + sx * 7.0 - 3.0, m.y + 5.0), Vector2(m.x - sx * 2.0 - 3.0, m.y + 11.0), 5.0, 1.0, rb, 0.0, -1.0, 0.1)
			_mouth(cv, 9.6, 14.0, 3.0, 3, skin, 2, 0)
		"helm":
			var rm := C.ramp(skin.lightened(0.06), C.METAL)
			var br := C.ramp(Color("#8a6a3a"), C.METAL)
			_paint(cv, [_b(0, -4.0, 0, 12.6, 12.0, 12.6), _b(0, 5.0, 1.0, 12.0, 9.0, 12.0)], rm, C.METAL, 0.8, func(x: int, y: int, _n: Vector3, _z: float) -> float: return -0.3 if y == int(cv.origin.y) - 7 else 0.0, 0)
			_paint(cv, [_b(0, 7.0, 7.0, 9.4, 8.0, 9.0)], C.ramp(skin.darkened(0.12), C.METAL), C.METAL, 0.8, Callable(), 0)
			for i in range(-14, 15):  # 이마 챙·눈 틈
				var u := i / 14.0
				var p := cv.at(Vector3(u * 12.4, -4.0, sqrt(maxf(0.0, 1.0 - u * u)) * 13.4))
				for k in 3:
					cv.put(int(p.x), int(p.y) + k, rm[5 - k])
				if absf(u) < 0.85:
					for k in 5:
						cv.put(int(p.x), int(p.y) + 3 + k, Color(0.05, 0.04, 0.06))
			for i in 5:  # 입 창살
				var p := cv.at(Vector3((i - 2) * 3.0, 8.0, 15.0 - absf(i - 2.0)))
				for k in 8:
					cv.put(int(p.x), int(p.y) - 1 + k, Color(0.06, 0.05, 0.07))
					cv.put(int(p.x) + 1, int(p.y) - 1 + k, rm[5])
			for i in 14:  # 놋쇠 볏
				var g := lerpf(-1.3, 1.7, i / 13.0)
				var p := cv.at(Vector3(0, -4.0 - cos(g) * 12.4, sin(-g) * 10.0))
				cv.fill(cv.surface([[Vector3(p.x, p.y, 0), Vector3(2.4, 3.6, 2)]], false), br, C.METAL)
			for q: Array in [[-9.0, -7.0], [9.0, -7.0], [10.0, 3.0], [9.0, 11.0], [-7.0, 12.0]]:
				var p := cv.at(Vector3(q[0], q[1], 8.4))
				cv.fill(cv.surface([[Vector3(p.x, p.y, 0), Vector3(1.6, 1.6, 2)]], false), br, C.METAL)
			_glow(cv, lk, 5.0, 1.2, 12.0)
		"block":
			_slab(cv, C.ramp(skin.darkened(0.12), C.LEATHER), Vector3(0, 11.0, 2.0), Vector3(10.6, 5.0, 10.0))
			_slab(cv, C.ramp(skin, C.LEATHER), Vector3(0, -2.0, 0), Vector3(11.4, 11.0, 10.6))
			_slab(cv, C.ramp(skin.lightened(0.06), C.LEATHER), Vector3(0, -5.6, 4.0), Vector3(12.4, 3.0, 9.4))
			_slab(cv, C.ramp(skin.lightened(0.04), C.LEATHER), Vector3(0, 2.6, 12.0), Vector3(2.0, 4.6, 3.0))
			for sx: float in [-1.0, 1.0]:
				var e := cv.at(Vector3(sx * 5.6, 0.0, 11.0))
				for yy in range(-2, 4):
					for xx in range(-3, 4):
						cv.put(int(e.x) + xx, int(e.y) + yy, Color(0.07, 0.06, 0.08))
			_glow(cv, lk, 5.6, 0.6, 11.0)
			var a := cv.at(Vector3(-6.0, 9.4, 12.0))
			var b := cv.at(Vector3(6.0, 9.4, 12.0))
			for x in range(int(a.x), int(b.x) + 1):
				cv.put(x, int(a.y), dk)
				cv.put(x, int(a.y) + 1, dk if x % 4 != 0 else C.mul(skin, 0.8))
			var ec := C._hex(lk.get("eye_color"), "#60a8e0")
			var m := cv.at(Vector3(0, -8.0, 14.0))
			for q: Array in [[0, -1], [0, 0], [0, 1], [0, 2], [-2, 0], [2, 0], [-2, 1], [2, 1]]:  # 이마 문양
				cv.put(int(m.x) + int(q[0]), int(m.y) + int(q[1]), ec)
		"rock":
			var moss := C.ramp(Color("#5a6a34"), C.FUR)
			var parts := [[Vector3(0, 9.0, 3.0), Vector3(9.4, 6.4, 9.0), -0.1], [Vector3(-5.0, -11.0, -1.0), Vector3(7.0, 6.4, 7.0), 0.06], [Vector3(7.4, -8.0, -2.0), Vector3(7.6, 8.4, 7.6), 0.0], [Vector3(0, -3.0, 0.0), Vector3(11.4, 10.4, 10.6), 0.04], [Vector3(0, -5.6, 7.0), Vector3(10.6, 3.6, 6.0), 0.1]]
			for q: Array in parts:
				_facet(cv, C.ramp(skin.lightened(maxf(0.0, float(q[2]))).darkened(maxf(0.0, -float(q[2]))), C.LEATHER), q[0], q[1])
			for sx: float in [-1.0, 1.0]:
				var e := cv.at(Vector3(sx * 5.0, 0.4, 10.0))
				for yy in range(-2, 4):
					for xx in range(-3, 4):
						if absi(xx) + absi(yy) < 6:
							cv.put(int(e.x) + xx, int(e.y) + yy, Color(0.08, 0.06, 0.06))
			_glow(cv, lk, 5.0, 0.8, 10.0)
			_mouth(cv, 8.6, 11.0, 5.6, 3, skin, 0, 0)
			for q: Array in [[9.0, -14.0, 5.0, 2.4], [12.0, -9.0, 2.6, 3.0]]:
				var p := cv.at(Vector3(q[0], q[1], 0.0))
				cv.fill(cv.surface([[Vector3(p.x, p.y, 0), Vector3(q[2], q[3], 3)]], false), moss, C.FUR, _fur)
		"shade":
			var cl := C._hex(lk.get("tunic"), "#3a3040")
			var rc := C.ramp(cl.lightened(0.05), C.CLOTH)
			for i in 5:  # 뒤로 흘러내리는 두건 끝
				_spike(cv, rc, Vector3(4.0 + i * 1.4, -12.0 + i * 5.0, -8.0), Vector2(11.0 - i, 3.0 + i * 3.0), 9.0, Vector2(2, -4), -0.06 * i)
			_paint(cv, [_b(0, -2.0, -3.0, 15.0, 16.0, 14.0), _b(0, 10.0, -3.0, 14.0, 11.0, 12.0)], rc, C.CLOTH, 1.6, func(x: int, y: int, _n: Vector3, _z: float) -> float: return -0.18 if (x + y / 3) % 7 == 0 else 0.0)
			var f := cv.at(Vector3(0, 2.0, 11.0))
			for y in range(int(f.y) - 13, int(f.y) + 15):  # 얼굴 자리의 어둠
				for x in range(int(f.x) - 9, int(f.x) + 10):
					var q := Vector2((x + 0.5 - f.x) / 8.4, (y + 0.5 - f.y) / (12.4 if y < f.y else 13.4)).length()
					if q < 1.0:
						cv.put(x, y, Color(0.05, 0.035, 0.06).lerp(C.mul(skin, 0.45), clampf((y - f.y) / 14.0, 0.0, 1.0) * 0.8))
					elif q < 1.16:
						cv.put(x, y, rc[5] if x < f.x + 3 and y < f.y + 4 else rc[1])
			_paint(cv, [_b(0, 9.4, 10.0, 4.4, 4.0, 4.0)], C.ramp(skin.darkened(0.35), C.SKIN), C.SKIN, 1.2)  # 드러난 턱
			_mouth(cv, 7.6, 13.0, 3.6, 2, skin, 2, 0)
			_glow(cv, lk, 4.0, -1.0, 12.0)


## 빛나는 눈(눈구멍 없이 불빛만) + 번진 빛
static func _glow(cv: C, lk: Dictionary, x: float, y: float, z: float) -> void:
	var c := C._hex(lk.get("eye_color"), "#ffb030")
	for s: float in [-1.0, 1.0]:
		var e := cv.at(Vector3(s * x, y, z))
		var w := 2 if s > 0 else 1
		for yy in range(-2, 4):
			for xx in range(-w - 2, w + 3):
				cv.put(int(e.x) + xx, int(e.y) + yy, Color(c, 0.18))
		for yy in 2:
			for xx in range(-w, w + 1):
				cv.put(int(e.x) + xx, int(e.y) + yy, c.lightened(0.55) if absi(xx) < w and yy == 0 else c)


## 깎은 돌: 앞·옆·윗면 세 단(ce 가운데, hs 반 크기)
static func _slab(cv: C, r: Array, ce: Vector3, hs: Vector3) -> void:
	var a := cv.at(ce + Vector3(-hs.x, 0, hs.z))
	var b := cv.at(ce + Vector3(hs.x, 0, hs.z))
	var c := cv.at(ce + Vector3(hs.x, 0, -hs.z))
	var top := int(a.y - hs.y)
	var bot := int(a.y + hs.y)
	for x in range(int(a.x), int(c.x) + 1):
		var side := x > int(b.x)
		for y in range(top - 3, bot + 1):
			if y < top:  # 윗면
				if x >= int(a.x) + (top - y) and x <= int(c.x) - (top - y) / 2:
					cv.put(x, y, r[5])
				continue
			var k := 1 if side else 3
			if y == top:
				k += 1
			elif y >= bot - 1:
				k -= 1
			elif x == int(a.x):
				k = 5
			elif C.h1(float(x / 3) * 3.1 + float(y / 2) * 7.9) < 0.07:
				k -= 1
			cv.put(x, y, r[clampi(k, 0, 6)])


## 모난 바위: 법선을 몇 방향으로 끊어 면이 진다
static func _facet(cv: C, r: Array, ce: Vector3, rad: Vector3) -> void:
	var s := cv.surface([[ce, rad]])
	for i: int in s:
		var n: Vector3 = s[i][0]
		var q := Vector3(snappedf(n.x, 0.62), snappedf(n.y + 0.2, 0.62), maxf(0.25, snappedf(n.z, 0.5))).normalized()
		var x := i % C.N
		var y := i / C.N
		var d := q.dot(C.LIGHT) + (-0.18 if C.h1(float(x / 2) * 5.3 + float(y / 2) * 2.9) < 0.07 else 0.0)
		cv.px[i] = r[C.step(d, C.LEATHER)]
		cv.solid[i] = 1
