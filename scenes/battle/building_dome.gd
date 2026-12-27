extends RefCounted
## 둥근 지붕(지붕 데이터 "dome": [x, z, 반지름, 몸통 높이] — building_roofs.gd가 부른다, 2026-12-23 옛 천문관):
## 돌 몸통 + 푸른 녹이 슨 구리 돔 + 세로 골 + 남쪽의 닫힌 관측 덮개 + 꼭대기 장식. 남쪽 위에서 보이는 면만 만든다.

const SEG := 32     # 둘레 나눔
const RING := 8     # 높이 나눔
const COPPER := Color(0.82, 1.2, 1.0)
const SEAM := Color(0.4, 0.58, 0.52)
const SHUT := 0.52  # 관측 덮개 반 너비(칸) — 남쪽(+z) 한가운데


static func build(m, st: Dictionary, d: Array, y0: float) -> void:
	var x := float(d[0])
	var z := float(d[1])
	var r := float(d[2])
	var h := float(d[3])
	var at := func(a: float, rad: float, y: float) -> Vector3: return Vector3(x + sin(a) * rad, y, z + cos(a) * rad)
	var shade := func(a: float) -> float: return 0.86 - 0.26 * sin(a)  # 북서쪽 빛: 서쪽이 밝다
	# 몸통(지붕 속까지 내려 틈이 안 보이게)
	var dr := r + 0.12
	for i in SEG:
		var a := -PI + TAU * i / SEG
		var e := a + TAU / SEG
		if cos((a + e) * 0.5) < -0.3:
			continue
		var c: Color = Color.WHITE * shade.call((a + e) * 0.5)
		var u0 := a * dr * 32.0
		var u1 := e * dr * 32.0
		var hint := Vector3(sin(a), 0, cos(a))
		m.quad_uv(st["wall"], [at.call(a, dr, y0 - 0.6), at.call(e, dr, y0 - 0.6), at.call(e, dr, y0 + h), at.call(a, dr, y0 + h)],
			[Vector2(u0, (h + 0.6) * 25.0), Vector2(u1, (h + 0.6) * 25.0), Vector2(u1, 0), Vector2(u0, 0)], hint, [c * 0.8, c * 0.8, c, c])
		for q: Array in [[y0 + h - 0.16, y0 + h + 0.04, 0.12], [y0 + 0.2, y0 + 0.3, 0.05]]:  # 돌림띠
			var o: float = dr + float(q[2])
			m._quad1("block_top", at.call(a, o, q[0]), at.call(e, o, q[0]), at.call(e, o, q[1]), at.call(a, o, q[1]), hint, c)
			m._quad1("block_top", at.call(a, r - 0.1, q[1]), at.call(e, r - 0.1, q[1]), at.call(e, o, q[1]), at.call(a, o, q[1]), Vector3.UP, c * 1.1)
	# 돔
	var by := y0 + h
	for j in RING:
		var t0 := PI * 0.5 * j / RING
		var t1 := PI * 0.5 * (j + 1) / RING
		for i in SEG:
			var a := -PI + TAU * i / SEG
			var e := a + TAU / SEG
			var mid := (a + e) * 0.5
			var c: Color = COPPER * float(shade.call(mid)) * lerpf(0.78, 1.16, float(j) / (RING - 1))
			if (i / 2 + j) % 5 == 0:
				c = c * 0.93  # 판마다 녹이 다르다
			c.a = 1.0
			var p: Array = [at.call(a, r * cos(t0), by + r * sin(t0) * 0.92), at.call(e, r * cos(t0), by + r * sin(t0) * 0.92),
				at.call(e, r * cos(t1), by + r * sin(t1) * 0.92), at.call(a, r * cos(t1), by + r * sin(t1) * 0.92)]
			var v0 := -t0 * r * 32.0
			var v1 := -t1 * r * 32.0
			m.quad_uv("slate", p, [Vector2(a * r * 32.0, v0), Vector2(e * r * 32.0, v0), Vector2(e * r * 32.0, v1), Vector2(a * r * 32.0, v1)],
				Vector3(sin(mid), 0.6, cos(mid)), [c * 0.95, c * 0.95, c, c])
	# 세로 골
	for i in range(0, SEG, 4):
		var a := -PI + TAU * i / SEG + 0.001
		if absf(a) < 0.26 or cos(a) < -0.5:
			continue
		_rib(m, at, a, 0.028, r + 0.02, by, 0.0, 1.45, SEAM * float(shade.call(a)))
	# 관측 덮개: 폭이 고른 구리 덧문 두 짝 + 양옆 테 + 가로 살. 열린 검은 틈은 멀리서 균열로 보였다(2026-12-27)
	var plate := COPPER * 0.92
	_strip(m, at, -SHUT * 0.5, SHUT * 0.46, r + 0.07, by, plate * 1.06)
	_strip(m, at, SHUT * 0.5, SHUT * 0.46, r + 0.07, by, plate * 0.94)
	_strip(m, at, 0.0, 0.05, r + 0.05, by, SEAM * 0.8)
	for sd: float in [-1.0, 1.0]:
		_strip(m, at, sd * (SHUT + 0.04), 0.075, r + 0.12, by, SEAM * (1.5 if sd < 0.0 else 1.25))
	for k in 5:
		var tb := lerpf(0.2, 1.15, k / 4.0)
		_strip(m, at, 0.0, SHUT, r + 0.1, by, SEAM * 1.35, tb, tb + 0.12 / r)
	# 꼭대기
	var top := by + r * 0.92
	m._box("iron", Vector3(x, top + 0.1, z), Vector3(0.22, 0.1, 0.22), Basis(), Color.WHITE, "iron")
	m._box("iron", Vector3(x, top + 0.5, z), Vector3(0.04, 0.4, 0.04), Basis(), Color.WHITE, "iron")


## 돔 면을 따라 오르는 띠(a = 방위각, hw = 반 각도)
static func _rib(m, at: Callable, a: float, hw: float, r: float, by: float, t0: float, t1: float, col: Color, key := "block_top") -> void:
	col.a = 1.0
	var n := 10
	for j in n:
		var ta := lerpf(t0, t1, float(j) / n)
		var tb := lerpf(t0, t1, float(j + 1) / n)
		var wa := hw / maxf(0.3, cos(ta))  # 위로 갈수록 좁아지지 않게
		var wb := hw / maxf(0.3, cos(tb))
		m._quad1(key, at.call(a - wa, r * cos(ta), by + r * sin(ta) * 0.92), at.call(a + wa, r * cos(ta), by + r * sin(ta) * 0.92),
			at.call(a + wb, r * cos(tb), by + r * sin(tb) * 0.92), at.call(a - wb, r * cos(tb), by + r * sin(tb) * 0.92), Vector3(sin(a), 0.6, cos(a)), col)


## 돔 면을 따라 오르는, 폭이 고른 띠(u = 한가운데에서 옆으로 떨어진 거리, hw = 반 너비 — 칸). 꼭대기에서 모이지 않는다.
static func _strip(m, at: Callable, u: float, hw: float, r: float, by: float, col: Color, t0 := 0.03, t1 := -1.0) -> void:
	col.a = 1.0
	if t1 < 0.0:
		t1 = acos(clampf((absf(u) + hw) / r, 0.0, 0.99))
	var p := func(x: float, t: float) -> Vector3:
		var rad: float = r * cos(t)
		return at.call(asin(clampf(x / rad, -1.0, 1.0)), rad, by + r * sin(t) * 0.92)
	var n := 12 if t1 - t0 > 0.3 else 1
	for j in n:
		var a := lerpf(t0, t1, float(j) / n)
		var b := lerpf(t0, t1, float(j + 1) / n)
		m._quad1("block_top", p.call(u - hw, a), p.call(u + hw, a), p.call(u + hw, b), p.call(u - hw, b), Vector3(0, 0.6, 1), col * lerpf(0.84, 1.1, (a + b) / PI))
