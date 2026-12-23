extends RefCounted
## 둥근 지붕(지붕 데이터 "dome": [x, z, 반지름, 몸통 높이] — building_roofs.gd가 부른다, 2026-12-23 옛 천문관):
## 돌 몸통 + 푸른 녹이 슨 구리 돔 + 세로 골 + 남쪽으로 열린 관측 틈(그 안에 망원경 끝) + 꼭대기 장식. 남쪽 위에서 보이는 면만 만든다.

const SEG := 32     # 둘레 나눔
const RING := 8     # 높이 나눔
const COPPER := Color(0.82, 1.2, 1.0)
const SEAM := Color(0.4, 0.58, 0.52)
const SLIT := 0.13  # 틈 반 각도(라디안) — 남쪽(+z) 한가운데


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
		if absf(a) < SLIT * 2.0 or cos(a) < -0.5:
			continue
		_rib(m, at, a, 0.028, r + 0.02, by, 0.0, 1.45, SEAM * float(shade.call(a)))
	# 관측 틈: 어두운 띠 + 양옆 쇠 테
	_rib(m, at, 0.0, SLIT, r + 0.09, by, 0.12, 1.42, Color(0.2, 0.19, 0.22), "void")
	for sd: float in [-1.0, 1.0]:
		_rib(m, at, sd * (SLIT + 0.02), 0.03, r + 0.13, by, 0.08, 1.46, SEAM * 1.15)
	# 틈으로 내민 망원경 통
	var dir := Vector3(0, 0.3, 1).normalized()
	var o := Vector3(x, by + r * 0.5, z + r * 0.72)
	var brass := Color(0.92, 0.72, 0.4)
	m._box("block_top", o + dir * 0.7, Vector3(0.4, 0.4, 1.1), Basis.looking_at(-dir), brass, "block_top")
	m._box("block_top", o + dir * 1.85, Vector3(0.54, 0.54, 0.16), Basis.looking_at(-dir), brass * 1.15, "block_top")
	m._box("void", o + dir * 2.0, Vector3(0.4, 0.4, 0.03), Basis.looking_at(-dir), Color(0.35, 0.5, 0.6), "void")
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
