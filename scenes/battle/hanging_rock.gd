extends RefCounted
## 뜬 땅 밑의 바위 덩이(2026-12-29 — 사용자: 떨어져 나간 밑 암석이 평면적이다). terrain_ruin._faces가 허공을 보는 남쪽 변마다 부른다.
## 변 한 칸 = 거꾸로 선 모난 바위 두어 개. 섬 가운데일수록 굵고 길어 전체가 아래로 오므라든다. 뒤쪽 것은 어둡다(안쪽 그늘).

const SIDES := 9


static func hang(t: RefCounted, c: Vector2i, y: float) -> void:
	var w := 0  # 섬 가장자리(동서)까지 칸
	while w < 7 and not t.is_void(c + Vector2i(-w - 1, 0)) and not t.is_void(c + Vector2i(w + 1, 0)):
		w += 1
	var n := 0  # 북쪽으로 땅이 이어진 칸
	while n < 7 and not t.is_void(c + Vector2i(0, -n - 1)):
		n += 1
	var k := minf(w, n)
	for i in 3:
		var r1: float = t._h01(c.x * 3 + i, c.y, 31)
		var r2: float = t._h01(c.x * 3 + i, c.y, 47)
		var back := i == 1
		if i == 2 and (r1 < 0.45 or k < 2.0):
			continue
		var rad := 0.42 + 0.1 * k + 0.3 * r1 + (0.35 if back else 0.0)
		rad = minf(rad, 0.55 + 0.5 * n)
		var ln := (0.7 + 0.42 * k + 1.5 * r2 * r2 + (0.8 if back else 0.0)) * (0.55 if i == 2 else 1.0)
		var ctr := Vector3(c.x + 0.2 + 0.6 * r2, y, c.y + 0.98 - rad * (1.35 if back else 0.92))
		_chunk(t, ctr, rad, ln, 0.6 if back else 1.0, c.x * 7 + c.y * 13 + i)


static func _chunk(t: RefCounted, c: Vector3, rad: float, ln: float, tone: float, sd: int) -> void:
	var rows := [[0.35, 1.0], [-0.12, 1.02], [-0.42, 0.74], [-0.74, 0.42], [-1.0, 0.0]]
	var pts: Array = []
	for q in rows.size():
		var ring: Array = []
		var tw: float = 0.35 * q * (float(t._h01(sd, q, 5)) - 0.5)
		for i in SIDES:
			var a: float = TAU * i / SIDES + tw
			var j: float = 0.8 + 0.42 * float(t._h01(sd + i * 5, q, 9))
			var yy: float = float(rows[q][0]) * (ln if q > 0 else 1.0) + (0.16 * ln * (float(t._h01(sd + i, q, 11)) - 0.5) if q in [2, 3] else 0.0)
			ring.append(c + Vector3(cos(a) * rad * float(rows[q][1]) * j + 0.12 * ln * (float(t._h01(sd, 3, 3)) - 0.5) * q / 4.0, yy, sin(a) * rad * float(rows[q][1]) * j * 0.8))
		pts.append(ring)
	for q in rows.size() - 1:
		for i in SIDES:
			var a := TAU * (i + 0.5) / SIDES
			if sin(a) < -0.35:
				continue  # 북쪽 면은 보이지 않는다
			var j := (i + 1) % SIDES
			var hint := Vector3(cos(a), -0.35, sin(a))
			var lit: float = tone * (0.86 - 0.34 * cos(a)) * (0.84 + 0.3 * float(t._h01(sd + i, q, 21)))  # 해는 서쪽 위
			var c0 := Color.WHITE * lit * (1.05 - 0.17 * q)
			var c1 := Color.WHITE * lit * (0.88 - 0.17 * q)
			c0.a = 1.0
			c1.a = 1.0
			var pid := Vector2(float(posmod(sd * 11 + q * 5 + i * 3, 997)), 0.0)
			t._tri("rock", pts[q][i], pts[q][j], pts[q + 1][j], hint, c0, c0, c1, pid, pid, pid)
			if q < rows.size() - 2:
				t._tri("rock", pts[q][i], pts[q + 1][j], pts[q + 1][i], hint, c0, c1, c1, pid, pid, pid)
