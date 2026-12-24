extends "res://scenes/battle/ruin_mesh.gd"
## 살아 있는 배경의 그물(map_movers.gd가 부른다 — 2026-12-24). 색은 꼭짓점 색(윗면 밝게, 동쪽 어둡게), 재질 키는 "m"(물체)·"glow"(더하는 빛)뿐.
## 색은 먹선 색표(docs/art/INK_STYLE.md)를 따른다: 놋쇠·쇠·돌·나무·헝겊.

const BRASS := Color(0.72, 0.55, 0.28)
const BRASS_D := Color(0.46, 0.33, 0.17)
const IRON := Color(0.3, 0.3, 0.33)
const STONE := Color(0.6, 0.58, 0.53)
const WOOD := Color(0.45, 0.33, 0.22)
const WOOD_D := Color(0.3, 0.21, 0.14)
const PAPER := Color(0.95, 0.72, 0.4)
const COPPER_G := Color(0.42, 0.6, 0.5)


func _tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ca: Color, cb: Color, cc: Color, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO) -> void:
	if key == "m":
		var n := (b - a).cross(c - a)
		if n.length_squared() < 1e-12:
			return
		n = n.normalized()
		if n.dot(hint) < 0.0:
			n = -n
		var k := 0.82 + 0.3 * n.y - 0.16 * n.x + 0.06 * n.z
		ca = Color(ca.r * k, ca.g * k, ca.b * k)
		cb = Color(cb.r * k, cb.g * k, cb.b * k)
		cc = Color(cc.r * k, cc.g * k, cc.b * k)
	super._tri(key, a, b, c, hint, ca, cb, cc, ua, ub, uc)


func box(c: Vector3, e: Vector3, col: Color, b := Basis()) -> void:
	_box("m", c, e, b, col, "m")


## 두 점을 잇는 각재
func bar(a: Vector3, c: Vector3, w: float, col: Color) -> void:
	var d := c - a
	if d.length() < 0.001:
		return
	var up := Vector3.UP if absf(d.normalized().y) < 0.95 else Vector3.RIGHT
	var x := d.normalized()
	var z := x.cross(up).normalized()
	box((a + c) * 0.5, Vector3(d.length() * 0.5, w, w), col, Basis(x, z.cross(x), z))


## 톱니바퀴: face = 카메라를 보고 선다(xy 평면), 아니면 바닥에 눕는다
func gear(r: float, teeth: int, th: float, col: Color, face: bool) -> void:
	var p := func(a: float, q: float, d: float) -> Vector3:
		return Vector3(cos(a) * q, sin(a) * q, d) if face else Vector3(cos(a) * q, d, sin(a) * q)
	var ax := Vector3(0, 0, 1) if face else Vector3.UP
	var n := teeth * 4
	var hub := r * 0.24
	var rim := r * 0.68
	for i in n:
		var a0 := TAU * i / n
		var a1 := TAU * (i + 1) / n
		var q := r if i % 4 < 2 else r * 0.86
		_quad1("m", p.call(a0, rim, th), p.call(a1, rim, th), p.call(a1, q, th), p.call(a0, q, th), ax, col)
		_quad1("m", p.call(a0, rim, th + 0.002), p.call(a1, rim, th + 0.002), p.call(a1, rim + r * 0.05, th + 0.002), p.call(a0, rim + r * 0.05, th + 0.002), ax, col * 1.3)
		_quad1("m", p.call(a0, q, -th), p.call(a1, q, -th), p.call(a1, q, th), p.call(a0, q, th), p.call((a0 + a1) * 0.5, 1.0, 0.0), col * 0.75)
		_quad1("m", p.call(a0, rim, -th), p.call(a1, rim, -th), p.call(a1, rim, th), p.call(a0, rim, th), -p.call((a0 + a1) * 0.5, 1.0, 0.0), col * 0.6)
		_quad1("m", p.call(a0, 0.0, th), p.call(a1, 0.0, th), p.call(a1, hub, th), p.call(a0, hub, th), ax, col * 1.12)
		if i % 4 == 1:
			var prev := r * 0.86
			_quad1("m", p.call(a1, prev, -th), p.call(a1, r, -th), p.call(a1, r, th), p.call(a1, prev, th), p.call(a1 + 0.5, 1.0, 0.0), col * 0.7)
	for k in 6:
		var a := TAU * k / 6.0
		var side := 0.07 * r
		var u: Vector3 = p.call(a + PI * 0.5, side, 0.0)
		var i0: Vector3 = p.call(a, hub * 0.9, th * 0.9)
		var i1: Vector3 = p.call(a, rim, th * 0.9)
		_quad1("m", i0 - u, i0 + u, i1 + u, i1 - u, ax, col * 0.92)


## 원반(카메라를 보는 납작한 통)
func disc(c: Vector3, r: float, th: float, col: Color, n := 28) -> void:
	for i in n:
		var a := TAU * i / n
		var e := TAU * (i + 1) / n
		var p0 := Vector3(cos(a) * r, sin(a) * r, 0)
		var p1 := Vector3(cos(e) * r, sin(e) * r, 0)
		var f := Vector3(0, 0, th)
		var k := 1.0 + 0.22 * sin((a + e) * 0.5) - 0.12 * cos((a + e) * 0.5)
		_tri("m", c + f, c + p0 * 0.72 + f, c + p1 * 0.72 + f, Vector3(0, 0, 1), col * 1.12, col, col)
		_quad1("m", c + p0 * 0.72 + f, c + p1 * 0.72 + f, c + p1 + f * 0.7, c + p0 + f * 0.7, Vector3(0, 0, 1), col * k * 0.9)
		_quad1("m", c + p0 - f, c + p1 - f, c + p1 + f * 0.7, c + p0 + f * 0.7, p0, col * 0.7)


## 구
func ball(c: Vector3, r: float, col: Color) -> void:
	_blob("m", c, Vector3.ONE * r, 1, 0.0, 8, 14, col)


## 누운 고리(바깥 r, 폭 w)
func ring(c: Vector3, r: float, w: float, th: float, col: Color, tilt := Basis(), n := 48) -> void:
	for i in n:
		var a := TAU * i / n
		var e := TAU * (i + 1) / n
		var d0 := Vector3(cos(a), 0, sin(a))
		var d1 := Vector3(cos(e), 0, sin(e))
		var up := Vector3(0, th, 0)
		var q := func(d: Vector3, rr: float, u: Vector3) -> Vector3: return c + tilt * (d * rr + u)
		var k := 1.2 if i % 6 == 0 else 1.0
		_quad1("m", q.call(d0, r - w, up), q.call(d1, r - w, up), q.call(d1, r, up), q.call(d0, r, up), tilt * Vector3.UP, col * k)
		_quad1("m", q.call(d0, r, -up), q.call(d1, r, -up), q.call(d1, r, up), q.call(d0, r, up), tilt * d0, col * 0.7)
		_quad1("m", q.call(d0, r - w, -up), q.call(d1, r - w, -up), q.call(d1, r - w, up), q.call(d0, r - w, up), tilt * -d0, col * 0.62)


## 종: 아래가 벌어진 통
func bell(r: float, h: float, col: Color) -> void:
	var prof := [[1.0, 0.0], [0.98, 0.08], [0.8, 0.22], [0.66, 0.5], [0.58, 0.78], [0.4, 0.94], [0.0, 1.0]]
	var n := 20
	for j in prof.size() - 1:
		for i in n:
			var a := TAU * i / n
			var e := TAU * (i + 1) / n
			var p := func(t: float, q: Array) -> Vector3: return Vector3(cos(t) * r * float(q[0]), h * float(q[1]) - h, sin(t) * r * float(q[0]))
			var k := 1.25 if j == 1 else 1.0
			_quad1("m", p.call(a, prof[j]), p.call(e, prof[j]), p.call(e, prof[j + 1]), p.call(a, prof[j + 1]), Vector3(cos(a), 0.3, sin(a)), col * k)
	box(Vector3(0, -h - 0.1, 0), Vector3(0.09, 0.16, 0.09), col * 0.6)


## 종이 등(여섯모 + 후광)
func lantern(sz: float, col: Color) -> void:
	var n := 6
	for i in n:
		var a := TAU * (i + 0.5) / n
		var e := TAU * (i + 1.5) / n
		var p := func(t: float, q: float, y: float) -> Vector3: return Vector3(cos(t) * q * sz, y * sz, sin(t) * q * sz)
		var hot := Color(minf(1.6, col.r * 1.5), minf(1.5, col.g * 1.45), col.b * 1.1)
		_quad("m", p.call(a, 0.26, -0.3), p.call(e, 0.26, -0.3), p.call(e, 0.34, 0.12), p.call(a, 0.34, 0.12), p.call((a + e) * 0.5, 1.0, 0.0), [hot, hot, col, col])
		_quad1("m", p.call(a, 0.34, 0.12), p.call(e, 0.34, 0.12), p.call(e, 0.2, 0.34), p.call(a, 0.2, 0.34), p.call((a + e) * 0.5, 1.0, 1.0), col * 0.8)
	box(Vector3(0, 0.36 * sz, 0), Vector3(0.2, 0.04, 0.2) * sz, WOOD_D)
	box(Vector3(0, -0.32 * sz, 0), Vector3(0.24, 0.03, 0.24) * sz, WOOD_D)
	halo(Vector3(0, -0.05 * sz, 0), 0.95 * sz, Color(col.r, col.g * 0.85, col.b * 0.6, 0.22))


## 둥근 후광(카메라를 보는 부채)
func halo(c: Vector3, r: float, col: Color) -> void:
	var rt := Vector3.RIGHT
	var up := Vector3(0, 0.625, -0.78)
	var edge := Color(col.r, col.g, col.b, 0.0)
	for i in 20:
		var a := TAU * i / 20.0
		var e := TAU * (i + 1) / 20.0
		_tri("glow", c, c + (rt * cos(a) + up * sin(a)) * r, c + (rt * cos(e) + up * sin(e)) * r, Vector3(0, 1, 1), col, edge, edge, Vector2(0.5, 0), Vector2(0.5, 1), Vector2(0.5, 1))


## 빛줄기: 위(top)에서 아래(bot)로 넓어지는 띠
func shaft(top: Vector3, bot: Vector3, w0: float, w1: float, col: Color) -> void:
	var n := 10
	for i in n:
		var t := float(i) / n
		var e := float(i + 1) / n
		var a := top.lerp(bot, t)
		var b := top.lerp(bot, e)
		var ca := Color(col.r, col.g, col.b, col.a * sin(PI * clampf(0.12 + t * 0.88, 0.0, 1.0) * 0.86 + 0.2))
		var cb := Color(col.r, col.g, col.b, col.a * sin(PI * clampf(0.12 + e * 0.88, 0.0, 1.0) * 0.86 + 0.2))
		var wa := lerpf(w0, w1, t) * 0.5
		var wb := lerpf(w0, w1, e) * 0.5
		for q: Array in [[-1.0, -0.6, 0.0, 1.0], [-0.6, 0.6, 1.0, 1.0], [0.6, 1.0, 1.0, 0.0]]:
			var v := [a + Vector3.RIGHT * wa * q[0], a + Vector3.RIGHT * wa * q[1], b + Vector3.RIGHT * wb * q[1], b + Vector3.RIGHT * wb * q[0]]
			var cs := [Color(ca, ca.a * q[2]), Color(ca, ca.a * q[3]), Color(cb, cb.a * q[3]), Color(cb, cb.a * q[2])]
			var u0 := 0.5 + 0.5 * float(q[0])
			var u1 := 0.5 + 0.5 * float(q[1])
			_tri("glow", v[0], v[1], v[2], Vector3(0, 0, 1), cs[0], cs[1], cs[2], Vector2(u0, t), Vector2(u1, t), Vector2(u1, e))
			_tri("glow", v[0], v[2], v[3], Vector3(0, 0, 1), cs[0], cs[2], cs[3], Vector2(u0, t), Vector2(u1, e), Vector2(u0, e))


## 떠 있는 땅 조각: 윗면(풀·판석) + 아래로 좁아지는 바위
func isle(r: float, top: Color, seed_v: int) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = seed_v
	var n := 18
	var rs: Array = []
	for i in n:
		rs.append(r * rnd.randf_range(0.78, 1.08))
	var tip := Vector3(rnd.randf_range(-0.2, 0.2) * r, -r * 1.25, 0)
	for i in n:
		var a := TAU * i / n
		var e := TAU * (i + 1) / n
		var j := (i + 1) % n
		var p := func(t: float, q: float, y: float) -> Vector3: return Vector3(cos(t) * q, y, sin(t) * q)
		_tri("m", Vector3.ZERO, p.call(a, rs[i], 0.0), p.call(e, rs[j], 0.0), Vector3.UP, top * 1.08, top, top)
		var y1 := -r * 0.16
		_quad1("m", p.call(a, rs[i], y1), p.call(e, rs[j], y1), p.call(e, rs[j], 0.0), p.call(a, rs[i], 0.0), p.call(a, 1.0, 0.0), top * 0.72)
		var k := 0.85 + 0.3 * rnd.randf()
		var y2 := -r * rnd.randf_range(0.5, 0.8)
		_quad("m", p.call(a, float(rs[i]) * 0.6, y2), p.call(e, float(rs[j]) * 0.6, y2), p.call(e, rs[j], y1), p.call(a, rs[i], y1), p.call(a, 1.0, -0.3), [STONE * 0.55 * k, STONE * 0.55 * k, STONE * 0.85 * k, STONE * 0.85 * k])
		_tri("m", tip, p.call(a, float(rs[i]) * 0.6, y2), p.call(e, float(rs[j]) * 0.6, y2), p.call(a, 1.0, -0.5), STONE * 0.3, STONE * 0.52 * k, STONE * 0.52 * k)


## 비계: 너비 w칸, 층 높이마다 발판, 앞뒤 기둥과 가새
func scaffold(w: float, d: float, tiers: Array) -> void:
	var top := float(tiers[-1])
	var n := maxi(1, roundi(w / 2.0))
	for i in n + 1:
		var x := w * i / n
		for z: float in [0.0, d]:
			bar(Vector3(x, 0, z), Vector3(x, top + 1.0, z), 0.07, WOOD)
	var y0 := 0.0
	for t: float in tiers:
		var k := ceili(d / 0.3)
		for j in k:
			box(Vector3(w * 0.5, t, d * (j + 0.5) / k), Vector3(w * 0.5 + 0.12, 0.05, d * 0.46 / k), WOOD * (0.95 + 0.14 * ((j * 7) % 3)))
		bar(Vector3(0, t + 0.85, d), Vector3(w, t + 0.85, d), 0.045, WOOD)
		for i in n:
			var xa := w * i / n
			var xb := w * (i + 1) / n
			var flip := (i + int(t)) % 2 == 0
			bar(Vector3(xa if flip else xb, y0 + 0.1, d + 0.03), Vector3(xb if flip else xa, t - 0.1, d + 0.03), 0.045, WOOD_D)
		y0 = t


## 매단 천(깃발): 세로 조각마다 물결 — 흔들림은 map_movers가 토막을 옮겨 낸다
func cloth(w: float, h: float, col: Color) -> void:
	_quad1("m", Vector3(-w * 0.5, -h, 0), Vector3(w * 0.5, -h, 0), Vector3(w * 0.5, 0, 0), Vector3(-w * 0.5, 0, 0), Vector3(0, 0, 1), col)
	for x: float in [-w * 0.5, w * 0.5 - 0.06]:
		_quad1("m", Vector3(x, -h, 0.004), Vector3(x + 0.06, -h, 0.004), Vector3(x + 0.06, 0, 0.004), Vector3(x, 0, 0.004), Vector3(0, 0, 1), BRASS)


## 쇠사슬 한 고리
func link(y: float, flat: bool, sz: float) -> void:
	var e := Vector3(0.12, 0.03, 0.03) * sz
	if flat:
		for s: float in [-1.0, 1.0]:
			box(Vector3(0.1 * s * sz, y, 0), Vector3(0.03, 0.17, 0.03) * sz, IRON)
			box(Vector3(0, y + 0.15 * s * sz, 0), e, IRON * 1.15)
	else:
		box(Vector3(0, y, 0), Vector3(0.035, 0.18, 0.1) * sz, IRON * 0.8)
