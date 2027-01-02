extends "res://scenes/battle/mover_meshes.gd"
## 웅장한 붙박이 구조물(2026-12-28 — 사용자: 해시계탑·왕도가 평범하다, 떠 있는 톱니·얇은 추). map_movers "grand" {"fn": 함수, …}가 부른다.
## 재질 키: "m" = 꼭짓점 색(붓 얼룩), 그 밖 = 지형 재질(whitestone·marble·planks…). 먹선은 map_movers가 두른다.
## 좌표: 뿌리 = 칸 가운데 바닥, x 동 · y 위 · z 남(카메라 쪽).

const GOLD := Color(0.86, 0.62, 0.24)
const GOLD_L := Color(1.2, 0.95, 0.5)
const GOLD_D := Color(0.42, 0.28, 0.12)
const IVORY := Color(0.86, 0.82, 0.7)
const DARK := Color(0.07, 0.06, 0.07)
const LINE := Color(0.1, 0.07, 0.06)


func _w(k: float) -> Color:
	return Color(k, k, k)


## 돌림 통: prof [[반지름, 높이], …] 아래에서 위로
func lathe(key: String, base: Vector3, prof: Array, n: int, col := Color.WHITE, squash := 1.0) -> void:
	for j in prof.size() - 1:
		var r0 := float(prof[j][0])
		var r1 := float(prof[j + 1][0])
		var y0 := float(prof[j][1])
		var y1 := float(prof[j + 1][1])
		for i in n:
			var a := TAU * i / n
			var b := TAU * (i + 1) / n
			var d0 := Vector3(cos(a), 0, sin(a) * squash)
			var d1 := Vector3(cos(b), 0, sin(b) * squash)
			var mid := (d0 + d1).normalized()
			var hint := mid * absf(y1 - y0) + Vector3.UP * (r0 - r1 if y1 >= y0 else r1 - r0)
			if hint.length() < 0.001:
				hint = Vector3.UP
			_quad1(key, base + d0 * r0 + Vector3.UP * y0, base + d1 * r0 + Vector3.UP * y0, base + d1 * r1 + Vector3.UP * y1, base + d0 * r1 + Vector3.UP * y1, hint, col)


## 바닥에 박은 납작한 띠
func inlay(q0: float, q1: float, y: float, col: Color, n := 72, a0 := 0.0, a1 := TAU, key := "m") -> void:
	for i in n:
		var a := lerpf(a0, a1, float(i) / n)
		var b := lerpf(a0, a1, float(i + 1) / n)
		var u := Vector3(sin(a), 0, -cos(a))
		var v := Vector3(sin(b), 0, -cos(b))
		var up := Vector3(0, y, 0)
		_quad1(key, u * q0 + up, v * q0 + up, v * q1 + up, u * q1 + up, Vector3.UP, col)


func ray(a: float, q0: float, q1: float, w0: float, w1: float, y: float, col: Color) -> void:
	var u := Vector3(sin(a), 0, -cos(a))
	var s := Vector3(cos(a), 0, sin(a))
	var up := Vector3(0, y, 0)
	_quad1("m", u * q0 - s * w0 + up, u * q0 + s * w0 + up, u * q1 + s * w1 + up, u * q1 - s * w1 + up, Vector3.UP, col)


# ── 태엽 장치 ───────────────────────────────────────
## 톱니바퀴(2026-12-28 다시): 두꺼운 테·속 빈 살·못 박은 굴대. open = 가운데가 뚫린 고리(바닥에 깔 때)
func wheelwork(r: float, teeth: int, th: float, col: Color, face: bool, open := false) -> void:
	var p := func(a: float, q: float, d: float) -> Vector3:
		return Vector3(cos(a) * q, sin(a) * q, d) if face else Vector3(cos(a) * q, d, sin(a) * q)
	var ax := Vector3(0, 0, 1) if face else Vector3.UP
	var root_r := r - minf(0.34, r * 0.16)
	var rim := root_r - minf(0.7, r * 0.24)
	var hub := maxf(r * 0.17, 0.2)
	for t in teeth:
		var a0 := TAU * t / teeth
		var st := TAU / teeth
		var pts := [[a0, root_r], [a0 + st * 0.12, r], [a0 + st * 0.44, r], [a0 + st * 0.56, root_r], [a0 + st, root_r]]
		for i in 4:
			var u: Array = pts[i]
			var v: Array = pts[i + 1]
			_quad1("m", p.call(u[0], rim, th), p.call(v[0], rim, th), p.call(v[0], v[1], th), p.call(u[0], u[1], th), ax, col)
			_quad1("m", p.call(u[0], u[1], -th), p.call(v[0], v[1], -th), p.call(v[0], v[1], th), p.call(u[0], u[1], th), (p.call((float(u[0]) + float(v[0])) * 0.5 + (-0.6 if i == 0 else (0.6 if i == 2 else 0.0)), 1.0, 0.0) as Vector3), col * (0.5 if i != 1 else 0.68))
		var e0 := a0 + st
		_quad1("m", p.call(a0, rim, -th), p.call(e0, rim, -th), p.call(e0, rim, th), p.call(a0, rim, th), -(p.call(a0 + st * 0.5, 1.0, 0.0) as Vector3), col * 0.42)
		for q: Array in [[rim, rim + 0.035, 0.35], [rim + 0.05, rim + 0.09, 1.4], [root_r - 0.09, root_r - 0.055, 0.45]]:  # 테 안팎의 선과 빛
			_quad1("m", p.call(a0, q[0], th + 0.004), p.call(e0, q[0], th + 0.004), p.call(e0, q[1], th + 0.004), p.call(a0, q[1], th + 0.004), ax, col * float(q[2]))
	if open:
		return
	var spokes := 6 if r > 1.2 else 4
	for k in spokes:
		var a := TAU * k / spokes + 0.2
		var s0 := maxf(0.07, r * 0.085)
		var s1 := maxf(0.05, r * 0.055)
		var u: Vector3 = p.call(a + PI * 0.5, 1.0, 0.0)
		var i0: Vector3 = p.call(a, hub * 0.8, 0.0)
		var i1: Vector3 = p.call(a, rim + 0.03, 0.0)
		var up := ax * th * 0.7
		_quad1("m", i0 - u * s0 + up, i0 + u * s0 + up, i1 + u * s1 + up, i1 - u * s1 + up, ax, col * 0.86)
		_quad1("m", i0 - u * s0 * 0.25 + up * 1.03, i0 + u * s0 * 0.25 + up * 1.03, i1 + u * s1 * 0.25 + up * 1.03, i1 - u * s1 * 0.25 + up * 1.03, ax, col * 1.2)
		for sg: float in [-1.0, 1.0]:
			_quad1("m", i0 + u * s0 * sg - up, i1 + u * s1 * sg - up, i1 + u * s1 * sg + up, i0 + u * s0 * sg + up, u * sg, col * 0.5)
	for q: Array in [[hub, th * 1.25, 0.95], [hub * 0.62, th * 1.6, 1.15], [hub * 0.28, th * 2.0, 0.5]]:
		var n := 14
		for i in n:
			var a := TAU * i / n
			var b := TAU * (i + 1) / n
			_tri("m", p.call(0.0, 0.0, q[1]), p.call(a, q[0], q[1]), p.call(b, q[0], q[1]), ax, col * float(q[2]), col * float(q[2]), col * float(q[2]))
			_quad1("m", p.call(a, q[0], 0.0), p.call(b, q[0], 0.0), p.call(b, q[0], q[1]), p.call(a, q[0], q[1]), p.call((a + b) * 0.5, 1.0, 0.0), col * 0.55)


## 톱니를 받치는 것: wall = 뒤 벽에서 뻗은 굴대와 쇠 받침, floor = 바닥에서 선 쇠 기둥, hang = 천장에서 내린 틀
func mount(d: Dictionary, _col: Color) -> void:
	var r := float(d.get("r", 1.5))
	match str(d["mount"]):
		"wall":
			var arm := float(d.get("arm", 0.7))
			bar(Vector3(0, 0, -arm), Vector3.ZERO, 0.12, IRON)
			box(Vector3(0, 0, -arm + 0.05), Vector3(r * 0.42, r * 0.42, 0.06), IRON * 0.9)
			for s: float in [-1.0, 1.0]:
				bar(Vector3(s * r * 0.36, -r * 0.95, -arm + 0.1), Vector3(0, 0, -arm + 0.12), 0.09, IRON * 0.8)
			box(Vector3(0, -r * 0.95, -arm + 0.1), Vector3(r * 0.5, 0.1, 0.12), IRON)
		"floor":
			var h := float(d.get("y", 1.0))
			bar(Vector3(0, -h, 0), Vector3.ZERO, 0.13, IRON)
			lathe("m", Vector3(0, -h, 0), [[0.7, 0.0], [0.7, 0.14], [0.36, 0.3], [0.2, 0.7]], 10, IRON * 1.1)
		"hang":
			var up := float(d.get("up", 4.0))
			for s: float in [-1.0, 1.0]:
				bar(Vector3(0.24 * s, up, 0), Vector3(0.24 * s, -0.2, 0), 0.07, IRON)
			box(Vector3(0, -0.2, 0), Vector3(0.42, 0.1, 0.16), IRON)


## 큰 추: 놋쇠 격자 막대 + 해를 새긴 무거운 렌즈 + 끝 바늘
func pendulum(ln: float, r: float) -> void:
	var w := 0.3
	for s: float in [-1.0, 1.0]:
		bar(Vector3(s * w * 0.45, 0, 0), Vector3(s * w, -ln + r * 0.6, 0), 0.075, BRASS)
	var n := ceili(ln / 1.1)
	for i in n:
		var y0 := -float(i) * 1.1
		var y1 := minf(-float(i + 1) * 1.1, 0.0)
		if y1 < -ln + r:
			break
		bar(Vector3(-w * 0.8, y0, 0), Vector3(w * 0.8, y1, 0), 0.035, BRASS_D)
		bar(Vector3(w * 0.8, y0, 0), Vector3(-w * 0.8, y1, 0), 0.035, BRASS_D)
		box(Vector3(0, y1, 0), Vector3(w * 1.15, 0.06, 0.1), BRASS * 1.15)
	var c := Vector3(0, -ln, 0)
	var m := 40
	var ring_at := func(a: float, q: float, z: float) -> Vector3: return c + Vector3(cos(a) * q, sin(a) * q, z)
	for i in m:
		var a := TAU * i / m
		var b := TAU * (i + 1) / m
		var lit := 1.0 + 0.3 * sin(a + 0.6)
		for q: Array in [[0.0, 0.62, 0.34, 0.3, 1.12], [0.62, 0.68, 0.3, 0.3, 0.32], [0.68, 0.9, 0.3, 0.17, 0.92], [0.9, 1.0, 0.17, 0.1, 1.25]]:
			_quad1("m", ring_at.call(a, r * q[0], q[2]), ring_at.call(b, r * q[0], q[2]), ring_at.call(b, r * q[1], q[3]), ring_at.call(a, r * q[1], q[3]), Vector3(0, 0, 1), GOLD * float(q[4]) * lit)
		_quad1("m", ring_at.call(a, r, -0.16), ring_at.call(b, r, -0.16), ring_at.call(b, r, 0.1), ring_at.call(a, r, 0.1), ring_at.call(a, 1.0, 0.0) - c, GOLD_D)
	sun_face(c + Vector3(0, 0, 0.36), r * 0.52)
	for i in 12:
		var a := TAU * i / 12.0
		box(ring_at.call(a, r * 0.79, 0.26), Vector3(0.05, 0.05, 0.05), GOLD_L)
	_tri("m", c + Vector3(-0.16, -r, 0), c + Vector3(0.16, -r, 0), c + Vector3(0, -r - 0.55, 0), Vector3(0, 0, 1), GOLD, GOLD, GOLD_D)


## 해 무늬(카메라를 본다): 둥근 얼굴과 크고 작은 빛살
func sun_face(c: Vector3, r: float) -> void:
	for i in 16:
		var a := TAU * i / 16.0
		var q := r if i % 2 == 0 else r * 0.76
		var u := Vector3(cos(a), sin(a), 0)
		var s := Vector3(-sin(a), cos(a), 0) * r * 0.1
		_tri("m", c + u * r * 0.45 - s, c + u * r * 0.45 + s, c + u * q, Vector3(0, 0, 1), GOLD_D * 0.9, GOLD_D * 0.9, GOLD_D * 0.9)
	disc(c + Vector3(0, 0, 0.02), r * 0.45, 0.05, GOLD_L, 24)
	for s: float in [-1.0, 1.0]:  # 감은 눈
		box(c + Vector3(s * r * 0.17, r * 0.05, 0.09), Vector3(r * 0.09, r * 0.018, 0.01), LINE)
	box(c + Vector3(0, -r * 0.17, 0.09), Vector3(r * 0.1, r * 0.018, 0.01), LINE)


# ── 혼천의 ─────────────────────────────────────────
func orrery_base(r: float, y: float, base: float) -> void:
	ball(Vector3.ZERO, r * 0.2, Color(1.35, 0.98, 0.45))
	halo(Vector3.ZERO, r * 0.85, Color(1.0, 0.75, 0.35, 0.34))
	for i in 12:  # 해의 빛살
		var a := TAU * i / 12.0
		var u := Vector3(cos(a), 0.0, sin(a))
		var s := Vector3(-sin(a), 0, cos(a)) * r * 0.05
		_tri("m", u * r * 0.18 - s, u * r * 0.18 + s, u * r * (0.36 if i % 2 == 0 else 0.29), Vector3.UP, GOLD, GOLD, GOLD_L)
	if base <= 0.0:
		bar(Vector3(0, -r * 0.9, 0), Vector3(0, -r * 0.18, 0), 0.09, BRASS_D)
		return
	# 지평 고리(눈금) + 자오 고리
	ring(Vector3.ZERO, r * 1.16, r * 0.1, 0.1, GOLD, Basis(), 60)
	for i in 36:
		var a := TAU * i / 36.0
		var u := Vector3(cos(a), 0, sin(a))
		bar(u * r * 1.07 + Vector3(0, 0.11, 0), u * r * (1.14 if i % 3 == 0 else 1.11) + Vector3(0, 0.11, 0), 0.022, LINE)
	ring(Vector3.ZERO, r * 1.1, r * 0.055, 0.09, BRASS, Basis(Vector3(0, 1, 0), 0.62) * Basis(Vector3(0, 0, 1), PI * 0.5), 60)
	# 휜 다리 넷 + 돌 받침 세 단
	for k in 4:
		var a := TAU * (k + 0.5) / 4.0
		var u := Vector3(cos(a), 0, sin(a))
		var prev := u * r * 1.1
		for i in 8:
			var t := float(i + 1) / 8.0
			var q := u * r * lerpf(1.1, base * 0.8 / r, sin(t * PI * 0.5)) + Vector3(0, -lerpf(0.0, y - 0.7, t), 0)
			bar(prev, q, 0.11, BRASS if i % 2 == 0 else BRASS * 0.9)
			prev = q
		ball(u * r * 1.1 + Vector3(0, 0.16, 0), 0.17, GOLD_L)
	bar(Vector3(0, -y + 0.6, 0), Vector3(0, -r * 0.2, 0), 0.12, BRASS_D)
	for q: Array in [[base, 0.0, 0.24], [base * 0.8, 0.24, 0.48], [base * 0.6, 0.48, 0.74]]:
		lathe("block_top", Vector3(0, -y, 0), [[q[0], q[1]], [q[0], q[2]], [0.0, q[2]]], 8, _w(1.15))
		lathe("m", Vector3(0, -y, 0), [[float(q[0]) + 0.02, float(q[2]) - 0.1], [float(q[0]) + 0.02, float(q[2]) - 0.02]], 8, GOLD)


func orrery_ring(i: int, r: float) -> void:
	var q: float = r * [0.98, 0.74, 0.5][i]
	var tilt := Basis(Vector3(0, 0, 1), [0.3, -0.42, 0.55][i])
	var col: Color = [BRASS * 1.1, COPPER_G * 0.9, GOLD][i]
	ring(Vector3.ZERO, q, r * [0.075, 0.065, 0.05][i], [0.09, 0.08, 0.06][i], col, tilt, 60)
	ring(Vector3.ZERO, q - r * 0.02, r * 0.02, [0.1, 0.09, 0.07][i], col * 0.45, tilt, 60)
	var at := tilt * Vector3(q, 0, 0)
	bar(at * 0.3, at, 0.045, col * 0.7)
	ball(at, r * [0.13, 0.1, 0.075][i], [Color(0.42, 0.55, 0.78), Color(0.8, 0.42, 0.28), Color(0.88, 0.84, 0.7)][i])
	if i == 0:  # 고리를 두른 별
		ring(at, r * 0.22, r * 0.04, 0.02, GOLD_L, Basis(Vector3(1, 0, 0), 0.4), 24)
	ball(tilt * Vector3(-q, 0, 0), r * 0.05, GOLD)


# ── 돌 구조물 ───────────────────────────────────────
## 높은 돌기둥 여럿: {"at": [[dx, dz]…], "h", "r", "key", "band"}
func columns(d: Dictionary) -> void:
	var h := float(d.get("h", 4.4))
	var r := float(d.get("r", 0.5))
	var key := str(d.get("key", "whitestone"))
	for q: Array in d["at"]:
		var b := Vector3(float(q[0]), 0, float(q[1]))
		_box(key, b + Vector3(0, 0.16, 0), Vector3(r * 1.5, 0.16, r * 1.5), Basis(), _w(0.9), "block_top")
		lathe("block_top", b, [[r * 1.35, 0.32], [r * 1.35, 0.44], [r * 1.08, 0.6]], 12, _w(1.15))
		lathe(key, b, [[r, 0.6], [r * 0.94, h * 0.5], [r * 0.9, h - 0.7]], 12, _w(1.05))
		for i in 6:  # 홈줄
			var a := TAU * (i + 0.5) / 12.0
			var u := Vector3(cos(a), 0, sin(a))
			bar(b + u * r * 1.0 + Vector3(0, 0.7, 0), b + u * r * 0.905 + Vector3(0, h - 0.75, 0), 0.02, Color(0.3, 0.29, 0.28))
		lathe("m", b, [[r * 1.02, h - 0.78], [r * 1.12, h - 0.7], [r * 1.12, h - 0.62], [r * 0.98, h - 0.56]], 12, GOLD)
		lathe("block_top", b, [[r * 0.95, h - 0.56], [r * 1.18, h - 0.34], [r * 1.12, h - 0.26]], 12, _w(1.2))
		_box(key, b + Vector3(0, h - 0.13, 0), Vector3(r * 1.22, 0.13, r * 1.22), Basis(), _w(1.15), "block_top")
		box(b + Vector3(0, h - 0.24, r * 1.23), Vector3(r * 1.2, 0.03, 0.01), GOLD)
		for sg: float in [-1.0, 1.0]:  # 소용돌이 머리
			disc(b + Vector3(sg * r * 1.02, h - 0.38, r * 0.95), r * 0.3, 0.05, IVORY * 0.95, 12)
			disc(b + Vector3(sg * r * 1.02, h - 0.38, r * 0.99), r * 0.12, 0.05, GOLD, 8)
		if bool(d.get("band", true)):
			lathe("m", b, [[r * 0.99, h * 0.44], [r * 1.07, h * 0.46], [r * 1.07, h * 0.5], [r * 0.97, h * 0.52]], 12, GOLD)


## 바닥에 새긴 해시계: {"r0": 안 반지름, "r1": 바깥, "hours", "suns"}
func dial_floor(d: Dictionary) -> void:
	var r0 := float(d.get("r0", 2.6))
	var r1 := float(d.get("r1", 7.5))
	var hours := int(d.get("hours", 24))
	var k := float(d.get("dim", 1.0))
	if d.has("fill"):
		inlay(r0, r1, 0.008, Color(float(d["fill"][0]), float(d["fill"][1]), float(d["fill"][2])), 72)
	for q: Array in [[r0, 0.16], [r0 + 0.42, 0.05], [lerpf(r0, r1, 0.62), 0.07], [r1 - 0.62, 0.05], [r1, 0.18]]:
		inlay(float(q[0]) - float(q[1]) - 0.042, float(q[0]) + 0.042, 0.012, LINE * 1.5)
		inlay(float(q[0]) - float(q[1]), float(q[0]), 0.016, GOLD * k)
	for h in hours:
		var a := TAU * h / hours
		var big := h % 2 == 0
		var mid := lerpf(r0, r1, 0.62)
		if big:
			ray(a, r0 + 0.5, mid - 0.12, 0.17, 0.03, 0.013, LINE * 1.5)
			ray(a, r0 + 0.55, mid - 0.2, 0.12, 0.012, 0.017, GOLD * k)
			# 시각 자리: 마름모와 작은 획
			var u := Vector3(sin(a), 0.018, -cos(a))
			var s := Vector3(cos(a), 0, sin(a))
			var c := Vector3(u.x, 0, u.z) * (mid + r1 - 0.62) * 0.5 + Vector3(0, 0.018, 0)
			var uu := Vector3(u.x, 0, u.z)
			_quad1("m", c - uu * 0.34, c + s * 0.17, c + uu * 0.34, c - s * 0.17, Vector3.UP, GOLD * k)
			for m: int in (h / 2) % 4:
				ray(a + (m - 1.0) * 0.045, r1 - 0.52, r1 - 0.24, 0.03, 0.03, 0.018, GOLD_D)
		else:
			ray(a, mid + 0.1, r1 - 0.7, 0.03, 0.03, 0.016, GOLD_D * 1.3)


## 둥근 단(돌 계단): {"steps": [[반지름, 높이]…], "key"} — 아래부터
func dais(d: Dictionary) -> void:
	var y := 0.0
	var key := str(d.get("key", "whitestone"))
	var n := int(d.get("sides", 24))
	for q: Array in d["steps"]:
		var r := float(q[0])
		var h := float(q[1])
		lathe(key, Vector3.ZERO, [[r, y], [r, y + h]], n, _w(0.92))
		lathe("block_top", Vector3.ZERO, [[r, y + h], [0.0, y + h]], n, _w(1.12))
		lathe("m", Vector3.ZERO, [[r + 0.015, y + h - 0.09], [r + 0.015, y + h - 0.02]], n, GOLD)
		y += h


## 벽에 선 거대한 시계판(남쪽을 본다): {"r", "at_hour": 바늘이 멈춘 시각}
func clock_wall(d: Dictionary) -> void:
	var r := float(d.get("r", 2.6))
	var c := Vector3(0, float(d.get("cy", r + 0.4)), 0)
	var n := 56
	var p := func(a: float, q: float, z: float) -> Vector3: return c + Vector3(sin(a) * q, cos(a) * q, z)
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		for q: Array in [[0.0, 0.3, 0.16, 0.16, Color(0.16, 0.2, 0.3)], [0.3, 0.33, 0.2, 0.2, GOLD], [0.33, 0.72, 0.14, 0.14, IVORY], [0.72, 0.745, 0.17, 0.17, GOLD_D], [0.745, 0.95, 0.14, 0.14, IVORY * 0.9], [0.95, 1.0, 0.2, 0.26, GOLD]]:
			_quad1("m", p.call(a, r * q[0], q[2]), p.call(b, r * q[0], q[2]), p.call(b, r * q[1], q[3]), p.call(a, r * q[1], q[3]), Vector3(0, 0, 1), q[4])
		_quad1("whitestone", p.call(a, r, 0.22), p.call(b, r, 0.22), p.call(b, r * 1.17, 0.3), p.call(a, r * 1.17, 0.3), Vector3(0, 0, 1), _w(1.1))
		_quad1("whitestone", p.call(a, r * 1.17, -0.3), p.call(b, r * 1.17, -0.3), p.call(b, r * 1.17, 0.3), p.call(a, r * 1.17, 0.3), p.call(a, 1.0, 0.0) - c, _w(0.75))
	for h in 12:
		var a := TAU * h / 12.0
		var u := Vector3(sin(a), cos(a), 0)
		var s := Vector3(cos(a), -sin(a), 0)
		var w := 0.05 * r if h % 3 == 0 else 0.028 * r
		_quad1("m", c + u * r * 0.77 - s * w + Vector3(0, 0, 0.16), c + u * r * 0.77 + s * w + Vector3(0, 0, 0.16), c + u * r * 0.92 + s * w + Vector3(0, 0, 0.16), c + u * r * 0.92 - s * w + Vector3(0, 0, 0.16), Vector3(0, 0, 1), LINE * 1.4)
		box(c + u * r * 1.085 + Vector3(0, 0, 0.3), Vector3(0.09, 0.09, 0.05), GOLD)
	sun_face(c + Vector3(0, 0, 0.2), r * 0.28)
	var hr := float(d.get("at_hour", 7.0))
	for q: Array in [[TAU * hr / 12.0, 0.5, 0.075], [TAU * fposmod(hr, 1.0) - 0.02, 0.78, 0.05]]:
		var u := Vector3(sin(q[0]), cos(q[0]), 0)
		var s := Vector3(cos(q[0]), -sin(q[0]), 0)
		var o := c + Vector3(0, 0, 0.3)
		_quad1("m", o - u * r * 0.14 - s * r * q[2] * 0.6, o - u * r * 0.14 + s * r * q[2] * 0.6, o + u * r * q[1] * 0.75 + s * r * q[2], o + u * r * q[1] * 0.75 - s * r * q[2], Vector3(0, 0, 1), LINE * 1.8)
		_tri("m", o + u * r * q[1] * 0.75 - s * r * q[2] * 1.8, o + u * r * q[1] * 0.75 + s * r * q[2] * 1.8, o + u * r * q[1], Vector3(0, 0, 1), LINE * 1.8, LINE * 1.8, LINE * 1.8)
	disc(c + Vector3(0, 0, 0.32), r * 0.06, 0.04, GOLD_L, 14)


## 장미창(남쪽을 본다): 빛나는 색유리 + 돌 살
func rose(d: Dictionary) -> void:
	var r := float(d.get("r", 2.2))
	var c := Vector3(0, float(d.get("cy", r + 0.6)), 0)
	var cols: Array = [Color(1.5, 0.95, 0.4), Color(1.2, 0.42, 0.3), Color(0.45, 0.62, 1.25), Color(1.35, 0.7, 0.3)]
	var p := func(a: float, q: float, z: float) -> Vector3: return c + Vector3(sin(a) * q, cos(a) * q, z)
	for i in 48:
		var a := TAU * i / 48.0
		var b := TAU * (i + 1) / 48.0
		for q: Array in [[0.0, 0.2, 0], [0.24, 0.6, 1 + (i / 4) % 2], [0.64, 0.96, 3 - (i / 2) % 4]]:
			var col: Color = cols[posmod(int(q[2]), 4)]
			_quad("m", p.call(a, r * q[0], 0.05), p.call(b, r * q[0], 0.05), p.call(b, r * q[1], 0.05), p.call(a, r * q[1], 0.05), Vector3(0, 0, 1), [col * 1.1, col * 1.1, col * 0.8, col * 0.8])
		for q: Array in [[0.2, 0.24], [0.6, 0.64], [0.96, 1.16]]:
			_quad1("whitestone" if q[1] > 1.0 else "block_top", p.call(a, r * q[0], 0.14), p.call(b, r * q[0], 0.14), p.call(b, r * q[1], 0.18), p.call(a, r * q[1], 0.18), Vector3(0, 0, 1), _w(1.1))
	for i in 24:
		var a := TAU * i / 24.0
		if i % 2 == 0:
			bar(p.call(a, r * 0.22, 0.12), p.call(a, r * 0.62, 0.12), 0.05, STONE)
		bar(p.call(a, r * 0.62, 0.12), p.call(a, r * 0.98, 0.12), 0.04, STONE)
	halo(c + Vector3(0, 0, 0.3), r * 1.7, Color(1.0, 0.72, 0.36, 0.22))


# ── 왕의 것 ─────────────────────────────────────────
## 선 왕의 거상(남쪽을 본다): {"h": 키} — 칼을 짚고 선 옷자락
func colossus(d: Dictionary) -> void:
	var h := float(d.get("h", 5.0))
	var k := h / 5.0
	var st: Color = Color(0.5, 0.48, 0.42) if not d.has("col") else Color(float(d["col"][0]), float(d["col"][1]), float(d["col"][2]))
	var y0 := 0.0
	for q: Array in [[1.35, 0.35], [1.1, 0.8]]:
		_box("whitestone", Vector3(0, y0 + (float(q[1]) - y0) * 0.5, 0), Vector3(q[0] * k, (float(q[1]) - y0) * 0.5, q[0] * k * 0.85), Basis(), _w(1.0), "block_top")
		y0 = float(q[1])
	box(Vector3(0, 0.58, 1.1 * k * 0.85 + 0.03), Vector3(0.5 * k, 0.13, 0.03), GOLD)
	var b := Vector3(0, y0, 0)
	lathe("m", b, [[0.86 * k, 0.0], [0.72 * k, 0.5 * k], [0.55 * k, 1.5 * k], [0.5 * k, 1.9 * k], [0.62 * k, 2.35 * k], [0.66 * k, 2.6 * k], [0.4 * k, 2.86 * k], [0.18 * k, 2.95 * k]], 16, st, 0.72)
	for i in 7:  # 옷 주름
		var a := PI * (0.12 + 0.76 * i / 6.0)
		var u := Vector3(cos(a), 0, sin(a) * 0.72)
		bar(b + u * 0.87 * k + Vector3(0, 0.03, 0), b + u * 0.56 * k + Vector3(0, 1.5 * k, 0), 0.03, st * 0.5)
	for s: float in [-1.0, 1.0]:  # 망토와 팔
		_quad("m", b + Vector3(s * 0.62 * k, 2.5 * k, -0.2 * k), b + Vector3(s * 0.8 * k, 2.3 * k, -0.25 * k), b + Vector3(s * 1.1 * k, 0.05, -0.45 * k), b + Vector3(s * 0.7 * k, 0.05, -0.3 * k), Vector3(0, 0, 1), [st * 0.8, st * 0.72, st * 0.5, st * 0.55])
		bar(b + Vector3(s * 0.66 * k, 2.45 * k, 0), b + Vector3(s * 0.6 * k, 1.75 * k, 0.36 * k), 0.15 * k, st * 0.95)
		bar(b + Vector3(s * 0.6 * k, 1.75 * k, 0.36 * k), b + Vector3(s * 0.1 * k, 1.72 * k, 0.72 * k), 0.12 * k, st)
		ball(b + Vector3(s * 0.66 * k, 2.5 * k, 0), 0.24 * k, st * 1.05)
	bar(b + Vector3(0, 1.72 * k, 0.74 * k), b + Vector3(0, 0.05, 0.86 * k), 0.07 * k, st * 1.15)  # 짚은 칼
	box(b + Vector3(0, 1.62 * k, 0.76 * k), Vector3(0.32 * k, 0.05 * k, 0.05 * k), GOLD)
	ball(b + Vector3(0, 1.86 * k, 0.74 * k), 0.09 * k, GOLD_L)
	var hd := b + Vector3(0, 3.2 * k, 0.06 * k)
	ball(hd, 0.3 * k, st * 1.1)
	lathe("m", hd + Vector3(0, -0.62 * k, 0.16 * k), [[0.03 * k, 0.0], [0.17 * k, 0.25 * k], [0.24 * k, 0.5 * k]], 10, st * 0.82, 0.6)  # 수염
	for s: float in [-1.0, 1.0]:
		box(hd + Vector3(s * 0.12 * k, 0.03 * k, 0.29 * k), Vector3(0.055 * k, 0.02 * k, 0.02), LINE * 2.0)
	lathe("m", hd, [[0.31 * k, 0.1 * k], [0.34 * k, 0.26 * k]], 12, GOLD)
	for i in 8:
		var a := TAU * i / 8.0
		var u := Vector3(cos(a), 0, sin(a))
		_tri("m", hd + u * 0.34 * k + Vector3(-u.z, 0, u.x) * 0.09 * k + Vector3(0, 0.25 * k, 0), hd + u * 0.34 * k - Vector3(-u.z, 0, u.x) * 0.09 * k + Vector3(0, 0.25 * k, 0), hd + u * 0.4 * k + Vector3(0, 0.52 * k, 0), u + Vector3(0, 0, 0.3), GOLD, GOLD, GOLD_L)


## 왕좌(남쪽을 본다): 높은 등받이 + 해 무늬 + 단 둘
func throne(d: Dictionary) -> void:
	var k := float(d.get("k", 1.0))
	var cl: Color = Color(0.5, 0.12, 0.14)
	_box("whitestone", Vector3(0, 0.12, 0.1), Vector3(1.5 * k, 0.12, 1.1 * k), Basis(), _w(1.0), "block_top")
	_box("whitestone", Vector3(0, 0.34, 0.0), Vector3(1.15 * k, 0.1, 0.8 * k), Basis(), _w(1.05), "block_top")
	var y := 0.44
	box(Vector3(0, y + 0.28 * k, 0.05), Vector3(0.52 * k, 0.28 * k, 0.45 * k), GOLD_D * 1.3)
	box(Vector3(0, y + 0.6 * k, 0.08), Vector3(0.44 * k, 0.08 * k, 0.42 * k), cl)
	box(Vector3(0, y + 1.7 * k, -0.42 * k), Vector3(0.58 * k, 1.6 * k, 0.12 * k), GOLD * 0.8)
	box(Vector3(0, y + 1.55 * k, -0.28 * k), Vector3(0.42 * k, 1.15 * k, 0.05 * k), cl * 1.1)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * 0.6 * k, y + 0.62 * k, 0.08), Vector3(0.1 * k, 0.62 * k, 0.45 * k), GOLD)
		ball(Vector3(s * 0.6 * k, y + 1.32 * k, 0.45 * k), 0.13 * k, GOLD_L)
		lathe("m", Vector3(s * 0.66 * k, y, -0.42 * k), [[0.11 * k, 0.0], [0.09 * k, 3.4 * k], [0.16 * k, 3.45 * k], [0.0, 3.95 * k]], 8, GOLD)
	sun_face(Vector3(0, y + 3.35 * k, -0.25 * k), 0.72 * k)
	disc(Vector3(0, y + 3.35 * k, -0.32 * k), 0.5 * k, 0.06, GOLD, 20)


## 천개 달린 왕의 침대(머리 북쪽): {"w": 칸, "l": 칸, "quilt", "cloth"}
func royal_bed(d: Dictionary) -> void:
	var w := float(d.get("w", 3.0)) * 0.5
	var l := float(d.get("l", 3.4))
	var qc := _c(d.get("quilt"), Color(0.42, 0.1, 0.16))
	var cc := _c(d.get("cloth"), Color(0.2, 0.24, 0.42))
	var fr := _c(d.get("frame"), Color(0.38, 0.24, 0.15))
	box(Vector3(0, 0.22, l * 0.5), Vector3(w, 0.2, l * 0.5), fr)
	box(Vector3(0, 0.5, l * 0.5), Vector3(w - 0.08, 0.12, l * 0.5 - 0.08), IVORY)
	box(Vector3(0, 0.62, l * 0.62), Vector3(w - 0.02, 0.09, l * 0.38 - 0.04), qc)
	for i in 4:  # 누빈 줄
		box(Vector3(0, 0.715, l * (0.34 + 0.17 * i)), Vector3(w - 0.04, 0.008, 0.02), qc * 0.55)
	for i in 5:
		box(Vector3(lerpf(-w, w, (i + 0.5) / 5.0), 0.716, l * 0.62), Vector3(0.02, 0.008, l * 0.36), qc * 0.55)
	box(Vector3(0, 0.725, l * 0.27), Vector3(w - 0.02, 0.02, 0.14), GOLD)
	for s: float in [-1.0, 1.0]:
		ball_sq(Vector3(s * w * 0.46, 0.7, l * 0.12), Vector3(w * 0.4, 0.16, 0.24), IVORY * 1.12)
	box(Vector3(0, 1.1, 0.02), Vector3(w, 0.9, 0.08), fr * 1.1)
	sun_face(Vector3(0, 1.45, 0.12), 0.42)
	var h := float(d.get("h", 2.9))
	for sx: float in [-1.0, 1.0]:
		for z: float in [0.05, l - 0.05]:
			lathe("m", Vector3(sx * w, 0, z), [[0.13, 0.0], [0.13, 0.5], [0.08, 0.6], [0.08, h], [0.15, h + 0.04], [0.0, h + 0.32]], 8, GOLD if z > 1.0 else fr)
		# 묶은 휘장
		for q: Array in [[0.06, l * 0.34], [l * 0.78, l - 0.06]]:
			_quad("m", Vector3(sx * (w + 0.03), 0.1, q[0]), Vector3(sx * (w + 0.03), 0.1, q[1]), Vector3(sx * (w + 0.03), h - 0.05, float(q[1])), Vector3(sx * (w + 0.03), h - 0.05, q[0]), Vector3(sx, 0, 0.3), [cc * 0.7, cc * 0.8, cc * 1.1, cc])
	box(Vector3(0, h, 0.05), Vector3(w + 0.1, 0.08, 0.08), GOLD)
	box(Vector3(0, h, l - 0.05), Vector3(w + 0.1, 0.07, 0.07), GOLD)
	for sx: float in [-1.0, 1.0]:
		box(Vector3(sx * w, h, l * 0.5), Vector3(0.07, 0.07, l * 0.5), GOLD)
	# 천개는 머리 쪽 절반만 — 침대가 보이게
	_quad("m", Vector3(-w, h + 0.05, 0.0), Vector3(w, h + 0.05, 0.0), Vector3(w, h - 0.02, l * 0.3), Vector3(-w, h - 0.02, l * 0.3), Vector3.UP, [cc, cc, cc * 1.25, cc * 1.25])
	for i in 6:
		var x := lerpf(-w, w, (i + 0.5) / 6.0)
		_tri("m", Vector3(x - w / 6.0, h - 0.02, l * 0.3), Vector3(x + w / 6.0, h - 0.02, l * 0.3), Vector3(x, h - 0.36, l * 0.3 + 0.02), Vector3(0, 0, 1), cc * 1.2, cc * 1.2, GOLD)


func _c(v: Variant, base: Color) -> Color:
	if v is String:
		return Color(v as String)
	return Color(float(v[0]), float(v[1]), float(v[2])) if v is Array else base


func ball_sq(c: Vector3, e: Vector3, col: Color) -> void:
	_blob("m", c, e, 1, 0.0, 6, 12, col)


## 벽난로(남쪽을 본다)
func hearth(d: Dictionary) -> void:
	var w := float(d.get("w", 2.4)) * 0.5
	_box("whitestone", Vector3(0, 0.95, 0), Vector3(w, 0.95, 0.35), Basis(), _w(1.0), "block_top")
	_quad1("m", Vector3(-w * 0.6, 0.05, 0.36), Vector3(w * 0.6, 0.05, 0.36), Vector3(w * 0.6, 1.2, 0.36), Vector3(-w * 0.6, 1.2, 0.36), Vector3(0, 0, 1), DARK)
	for s: float in [-1.0, 1.0]:
		lathe("block_top", Vector3(s * w * 0.8, 0, 0.42), [[0.2, 0.0], [0.15, 0.2], [0.15, 1.4], [0.24, 1.6]], 8, _w(1.2))
	_box("block_top", Vector3(0, 1.78, 0.12), Vector3(w + 0.22, 0.12, 0.42), Basis(), _w(1.2), "block_top")
	_box("whitestone", Vector3(0, 2.9, -0.12), Vector3(w * 0.7, 1.0, 0.2), Basis(), _w(0.95), "block_top")
	sun_face(Vector3(0, 2.9, 0.12), 0.6)
	for i in 3:
		bar(Vector3(-0.4 + 0.3 * i, 0.14, 0.4), Vector3(0.1 + 0.2 * i, 0.22, 0.44), 0.07, WOOD_D)
	for i in 5:
		var x := -0.4 + 0.2 * i
		_tri("m", Vector3(x - 0.12, 0.2, 0.46), Vector3(x + 0.12, 0.2, 0.46), Vector3(x + 0.03, 0.62 + 0.2 * (i % 2), 0.46), Vector3(0, 0, 1), Color(1.5, 0.75, 0.2), Color(1.5, 0.75, 0.2), Color(1.3, 0.35, 0.1))
	halo(Vector3(0, 0.5, 0.7), 1.8, Color(1.0, 0.55, 0.2, 0.28))


## 큰 벽걸이 천(남쪽을 본다): {"w", "h", "col", "mark": "sun"}
func tapestry(d: Dictionary) -> void:
	var w := float(d.get("w", 1.4)) * 0.5
	var h := float(d.get("h", 2.6))
	var y := float(d.get("top", 3.4))
	var col := _c(d.get("col"), Color(0.36, 0.08, 0.12))
	bar(Vector3(-w - 0.18, y, 0.08), Vector3(w + 0.18, y, 0.08), 0.05, GOLD)
	for i in 6:
		var x0 := lerpf(-w, w, i / 6.0)
		var x1 := lerpf(-w, w, (i + 1) / 6.0)
		_quad1("m", Vector3(x0, y - h, 0.05), Vector3(x1, y - h, 0.05), Vector3(x1, y, 0.05), Vector3(x0, y, 0.05), Vector3(0, 0, 1), col * (1.12 if i % 2 == 0 else 0.86))
	for s: float in [-1.0, 1.0]:
		_quad1("m", Vector3(s * w - 0.05, y - h, 0.06), Vector3(s * w + 0.05, y - h, 0.06), Vector3(s * w + 0.05, y, 0.06), Vector3(s * w - 0.05, y, 0.06), Vector3(0, 0, 1), GOLD * 0.9)
	_quad1("m", Vector3(-w, y - h, 0.07), Vector3(w, y - h, 0.07), Vector3(w, y - h + 0.14, 0.07), Vector3(-w, y - h + 0.14, 0.07), Vector3(0, 0, 1), GOLD)
	sun_face(Vector3(0, y - h * 0.42, 0.09), w * 0.75)


## 우물 둘레 둥근 융단: {"r0", "r1", "col"}
func round_rug(d: Dictionary) -> void:
	var a := float(d.get("r0", 2.7))
	var b := float(d.get("r1", 4.6))
	var col := _c(d.get("col"), Color(0.3, 0.05, 0.07))
	inlay(a, b, 0.012, LINE)
	inlay(a + 0.04, b - 0.04, 0.015, col)
	for q: Array in [[a + 0.14, 0.07], [a + 0.3, 0.03], [b - 0.36, 0.03], [b - 0.22, 0.08]]:
		inlay(q[0], float(q[0]) + float(q[1]), 0.018, GOLD * 0.85)
	var mid := (a + b) * 0.5
	for i in 24:
		var t := TAU * i / 24.0
		var u := Vector3(sin(t), 0, -cos(t))
		var s := Vector3(cos(t), 0, sin(t))
		var c := u * mid + Vector3(0, 0.02, 0)
		var k := 0.3 if i % 2 == 0 else 0.15
		_quad1("m", c - u * k, c + s * k * 0.6, c + u * k, c - s * k * 0.6, Vector3.UP, GOLD * (0.9 if i % 2 == 0 else 0.6))
		if i % 2 == 0:
			_quad1("m", c - u * k * 0.5, c + s * k * 0.3, c + u * k * 0.5, c - s * k * 0.3, Vector3.UP, col * 1.5)


## 빈 종틀: {"w", "h"} — 굵은 두 기둥과 들보, 끊어진 밧줄, 바닥에 남은 종 자국
func empty_belfry(d: Dictionary) -> void:
	var w := float(d.get("w", 3.0)) * 0.5
	var h := float(d.get("h", 3.4))
	for s: float in [-1.0, 1.0]:
		_box("block_top", Vector3(s * w, 0.15, 0), Vector3(0.42, 0.15, 0.42), Basis(), _w(1.1), "block_top")
		box(Vector3(s * w, h * 0.5, 0), Vector3(0.18, h * 0.5, 0.18), WOOD)
		bar(Vector3(s * w, h * 0.62, 0), Vector3(s * w * 0.45, h - 0.1, 0), 0.09, WOOD_D)
		box(Vector3(s * w, h * 0.3, 0), Vector3(0.22, 0.06, 0.22), IRON)
	box(Vector3(0, h, 0), Vector3(w + 0.55, 0.2, 0.24), WOOD * 1.1)
	box(Vector3(0, h + 0.24, 0), Vector3(w * 0.5, 0.08, 0.18), WOOD_D)
	box(Vector3(0, h - 0.26, 0), Vector3(0.16, 0.12, 0.1), IRON)
	bar(Vector3(0.05, h - 0.3, 0.05), Vector3(0.12, h - 1.35, 0.05), 0.035, Color(0.6, 0.48, 0.3))
	inlay(0.72, 0.86, 0.012, Color(0.12, 0.1, 0.09), 32)
	inlay(0.0, 0.72, 0.01, Color(0.32, 0.29, 0.25), 32)


## 지붕 위 큰 해시계: 바닥 새김 + 비스듬한 바늘 + 둘레 구슬 기둥 {"r": 반지름}
func roof_dial(d: Dictionary) -> void:
	var r := float(d.get("r", 9.6))
	dial_floor({"r0": r * 0.24, "r1": r, "hours": 24})
	sun_flat(r * 0.2)
	var foot := Vector3(0, 0, r * 0.12)
	var tip := Vector3(0, r * 0.72, -r * 0.34)
	var back := Vector3(0, 0, -r * 0.36)
	for s: float in [-1.0, 1.0]:
		var w := Vector3(0.24 * s, 0, 0)
		_tri("m", foot + w, tip, back + w, Vector3(s, 0, 0.2), GOLD * (1.0 if s < 0.0 else 0.6), GOLD_L, GOLD_D)
	_tri("m", foot - Vector3(0.24, 0, 0), foot + Vector3(0.24, 0, 0), tip, Vector3(0, 0.2, 1), GOLD * 1.1, GOLD * 0.9, GOLD_L)
	box(Vector3(0, 0.2, -r * 0.1), Vector3(0.7, 0.2, r * 0.3), STONE)
	ball(tip, 0.34, GOLD_L)
	for i in 12:
		var a := TAU * i / 12.0
		var p := Vector3(sin(a), 0, -cos(a)) * r * 1.04
		_box("whitestone", p + Vector3(0, 0.55, 0), Vector3(0.26, 0.55, 0.26), Basis(Vector3.UP, -a), _w(1.0), "block_top")
		ball(p + Vector3(0, 1.34, 0), 0.28, GOLD)


func sun_flat(r: float) -> void:
	for i in 16:
		var a := TAU * i / 16.0
		ray(a, r * 0.42, r * (1.0 if i % 2 == 0 else 0.75), r * 0.09, 0.0, 0.02, GOLD_D)
	inlay(0.0, r * 0.42, 0.024, GOLD_L, 24)
