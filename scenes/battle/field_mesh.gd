extends "res://scenes/battle/mover_meshes.gd"
## 호박 평원의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "field_mesh", "fn"}:
##   wave {pts: [[x, z]…](마루 앞 끝선), h, seed} 부서지다 굳은 밀 파도(남쪽으로 말린다) · hull {len, w, h, seed, lit} 뒤집어 지붕으로 쓰는 배(남쪽이 열렸다)
##   sunfall {r, seed} 땅에 박힌 해 · flock {n, w, h, seed} 날다가 멈춘 새 떼

const STRAW := Color(0.6, 0.42, 0.16)
const STRAW_D := Color(0.22, 0.13, 0.055)
const EAR := Color(0.86, 0.64, 0.28)
## 파도 옆모습 [z, y, 밝기 0~1, 이삭 0·1]: 밑동 → 안쪽 → 말린 끝 → 등 → 뒤
const PROFILE := [[0.8, -2.05, 0.35, 0], [0.42, -1.5, 0.2, 0], [0.26, -0.85, 0.08, 0], [0.42, -0.25, 0.05, 0], [0.9, 0.08, 0.2, 0], [1.6, -0.12, 1.0, 1],
	[1.42, 0.5, 1.0, 1], [0.9, 0.95, 0.9, 0], [0.3, 0.7, 0.7, 0], [-0.15, 0.24, 0.6, 0], [-0.75, 0.02, 0.5, 0]]


func _line(pts: Array, x: float) -> float:
	for i in pts.size() - 1:
		if x <= float(pts[i + 1][0]):
			var t := clampf((x - float(pts[i][0])) / maxf(float(pts[i + 1][0]) - float(pts[i][0]), 0.01), 0.0, 1.0)
			return lerpf(float(pts[i][1]), float(pts[i + 1][1]), t * t * (3.0 - 2.0 * t))
	return float(pts[-1][1])


func wave(d: Dictionary) -> void:
	var pts: Array = d["pts"]
	var x0 := float(pts[0][0])
	var x1 := float(pts[-1][0])
	var h := float(d.get("h", 1.0))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 3))
	var n := int((x1 - x0) * 7.0)
	var prev: Array = []
	for i in n + 1:
		var x := lerpf(x0, x1, float(i) / n)
		var end := smoothstep(0.0, 2.4, minf(x - x0, x1 - x))
		var swell := (0.86 + 0.2 * sin(x * 0.55) + 0.1 * sin(x * 1.7 + 1.0)) * h * end
		var z := _line(pts, x)
		var reach := rnd.randf_range(0.78, 1.16)
		var tone := rnd.randf_range(0.78, 1.16)
		var row: Array = []
		for p: Array in PROFILE:
			var pz := float(p[0]) * (reach if int(p[3]) == 1 else 1.0) * lerpf(0.35, 1.0, end)
			var py := float(p[1])
			py = py * swell if py > 0.0 else py - (rnd.randf_range(0.0, 0.16) if int(p[3]) == 1 else 0.0)
			var col := STRAW_D.lerp(EAR if int(p[3]) == 1 else STRAW, float(p[2])) * tone
			row.append([Vector3(x + rnd.randf_range(-0.03, 0.03) + pz * 0.12, py, z + pz), Color(col.r, col.g, col.b)])
		if not prev.is_empty():
			for k in row.size() - 1:
				var hint := Vector3(0, 0.6, 1) if k < 4 else Vector3(0, 1, 0.4)
				_tri("m", prev[k][0], row[k][0], row[k + 1][0], hint, prev[k][1], prev[k][1], prev[k + 1][1])
				_tri("m", prev[k][0], row[k + 1][0], prev[k + 1][0], hint, prev[k][1], prev[k + 1][1], prev[k + 1][1])
		if i % 2 == 0 and end > 0.3:  # 튀어 오른 이삭
			var a: Vector3 = row[6][0] + Vector3(0, 0, rnd.randf_range(-0.7, 0.0))
			var b := a + Vector3(rnd.randf_range(0.05, 0.25), rnd.randf_range(0.18, 0.5) * h, rnd.randf_range(0.1, 0.4))
			bar(a, b, 0.018, STRAW)
			bar(b, b + (b - a) * 0.4 + Vector3(0, -0.06, 0.05), 0.035, EAR)
		prev = row


func hull(d: Dictionary) -> void:
	var ln := float(d.get("len", 5.0)) * 0.5
	var w := float(d.get("w", 2.2)) * 0.5
	var h := float(d.get("h", 1.7))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 1))
	var nx := 14
	var na := 9
	var cut := 0.78  # 남쪽 자락은 여기까지만 — 그 아래로 드나든다
	var at := func(i: int, k: float) -> Vector3:
		var t := lerpf(-1.0, 1.0, float(i) / nx)
		var s := pow(maxf(1.0 - pow(absf(t), 2.6), 0.0), 0.6)
		var a := PI * cut * k / na
		return Vector3(t * ln, sin(minf(a, PI)) * h * lerpf(0.55, 1.0, s) + 0.28 * t * t, -cos(a) * w * s)
	var back := Color(0.045, 0.035, 0.035)
	for k in na:
		var tone := rnd.randf_range(0.82, 1.1)
		for i in nx:
			if rnd.randf() < 0.05:
				continue
			var c := (WOOD if k % 3 != 0 else WOOD_D) * tone * rnd.randf_range(0.9, 1.08)
			c = Color(c.r * 0.92, c.g * 0.95, c.b)
			var p: Array = [at.call(i, k + 0.04), at.call(i + 1, k + 0.04), at.call(i + 1, k + 0.96), at.call(i, k + 0.96)]
			var hint := Vector3(0, 1, 0.3 if k > na / 2 else -0.3)
			_tri("m", p[0], p[1], p[2], hint, c, c, c * 0.8)
			_tri("m", p[0], p[2], p[3], hint, c, c * 0.8, c * 0.8)
	for i in nx:  # 안쪽 어둠
		var q: Array = [at.call(i, na), at.call(i + 1, na)]
		var b0 := Vector3(q[0].x, 0.02, q[0].z - 0.25)
		var b1 := Vector3(q[1].x, 0.02, q[1].z - 0.25)
		_tri("m", q[0] - Vector3(0, 0, 0.1), q[1] - Vector3(0, 0, 0.1), b1, Vector3(0, 0, 1), back, back, back * 1.6)
		_tri("m", q[0] - Vector3(0, 0, 0.1), b1, b0, Vector3(0, 0, 1), back, back * 1.6, back * 1.6)
		bar(q[0], q[1], 0.05, WOOD_D * 0.8)
	for i in nx:  # 용골
		bar(at.call(i, na * 0.5 / cut) + Vector3(0, 0.05, 0), at.call(i + 1, na * 0.5 / cut) + Vector3(0, 0.05, 0), 0.07, WOOD_D)
	for i: int in [3, 7, 11]:  # 받침 기둥
		var e: Vector3 = at.call(i, na)
		bar(Vector3(e.x, 0, e.z + 0.05), e, 0.05, WOOD)
	if bool(d.get("lit", false)):
		var e2: Vector3 = at.call(5, na)
		box(e2 + Vector3(0, -0.24, 0.05), Vector3(0.07, 0.1, 0.07), Color(1.2, 0.8, 0.35))
		halo(e2 + Vector3(0, -0.24, 0.1), 0.7, Color(1.0, 0.65, 0.3, 0.3))


func sunfall(d: Dictionary) -> void:
	var r := float(d.get("r", 2.4))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 9))
	var c := Vector3(0, r * 0.34, 0)
	var tilt := Basis(Vector3(0.6, 0, 0.8).normalized(), 0.5)
	var nu := 20
	var nv := 10
	var p := func(u: int, v: int, k: float) -> Vector3:
		var a := TAU * u / nu
		var b := PI * v / nv
		return c + tilt * (Vector3(cos(a) * sin(b), cos(b), sin(a) * sin(b)) * r * k)
	# 껍질 꼭짓점을 흩어 고른 판이 아니라 갈라진 덩이로 보이게
	var off := {}
	var co := func(u: int, v: int) -> Vector3:
		var key := Vector2i(posmod(u, nu), v)
		if not off.has(key):
			off[key] = [rnd.randf_range(-0.42, 0.42), rnd.randf_range(-0.42, 0.42) if v > 0 and v < nv else 0.0, rnd.randf_range(0.95, 1.08)]
		var a := TAU * (key.x + float(off[key][0])) / nu
		var b := PI * (v + float(off[key][1])) / nv
		return c + tilt * (Vector3(cos(a) * sin(b), cos(b), sin(a) * sin(b)) * r * float(off[key][2]))
	for v in nv:
		for u in nu:
			var core := Color(1.5, 1.05, 0.42) if (u * 7 + v * 3) % 5 != 0 else Color(1.7, 1.35, 0.7)
			var q: Array = [p.call(u, v, 0.92), p.call(u + 1, v, 0.92), p.call(u + 1, v + 1, 0.92), p.call(u, v + 1, 0.92)]
			_tri("m", q[0], q[1], q[2], q[0] - c, core, core, core)
			_tri("m", q[0], q[2], q[3], q[0] - c, core, core, core)
	for v in nv:
		for u in nu:
			for half in 2:
				var o: Array = [co.call(u, v), co.call(u + 1, v), co.call(u + 1, v + 1)] if half == 0 else [co.call(u, v), co.call(u + 1, v + 1), co.call(u, v + 1)]
				if rnd.randf() < 0.3:
					continue
				var g := Color(0.3, 0.17, 0.085) * rnd.randf_range(0.6, 1.2)
				var m: Vector3 = (o[0] + o[1] + o[2]) / 3.0
				for j in 3:
					o[j] = m + (o[j] - m) * 0.93
				_tri("m", o[0], o[1], o[2], m - c, g, g * 1.25, g * 0.85)
	for i in 9:  # 튀어나간 껍질
		var a2 := TAU * i / 9.0 + rnd.randf_range(-0.2, 0.2)
		var o2 := Vector3(cos(a2), 0, sin(a2)) * r * rnd.randf_range(1.0, 1.25)
		box(o2 + Vector3(0, 0.12, 0), Vector3(rnd.randf_range(0.16, 0.36), 0.09, rnd.randf_range(0.14, 0.3)), Color(0.3, 0.18, 0.09), Basis(Vector3.UP, a2) * Basis(Vector3.RIGHT, rnd.randf_range(-0.6, 0.6)))
	halo(c + Vector3(0, r * 0.4, 0), r * 2.1, Color(1.0, 0.66, 0.28, 0.32))


func flock(d: Dictionary) -> void:
	var w := float(d.get("w", 9.0))
	var h := float(d.get("h", 4.0))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 4))
	for i in int(d.get("n", 34)):
		var t := float(i) / float(d.get("n", 34))
		var c := Vector3((t - 0.5) * w + rnd.randf_range(-0.7, 0.7), h + sin(t * PI) * 2.2 + rnd.randf_range(-0.5, 0.5), sin(t * 5.0) * 1.6 + rnd.randf_range(-0.7, 0.7))
		var s := rnd.randf_range(0.16, 0.26)
		var up := rnd.randf_range(-0.6, 1.0)
		var col := Color(0.11, 0.09, 0.11)
		bar(c + Vector3(-s * 0.6, 0, 0.1), c + Vector3(s * 0.8, 0.03, -0.05), s * 0.18, col)
		for e: float in [-1.0, 1.0]:
			var mid := c + Vector3(-0.05, up * s, e * s * 1.1)
			var tip := c + Vector3(-s * 0.5, up * s * 0.6, e * s * 2.2)
			_tri("m", c + Vector3(s * 0.4, 0, 0), c - Vector3(s * 0.4, 0, 0), mid, Vector3.UP, col, col, col * 1.3)
			_tri("m", mid, c - Vector3(s * 0.4, 0, 0), tip, Vector3.UP, col, col, col * 1.6)
