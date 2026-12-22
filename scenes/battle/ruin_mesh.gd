extends RefCounted
## 유적 그물 모으기(terrain_ruin·ruin_props가 같이 씀 — 2026-12-19, tools/style_lab/lab_mesh.gd에서 옮김):
## 재질 키마다 SurfaceTool 하나. 법선은 바깥 방향 힌트로 맞춘다(감김 순서에 기대지 않음 — 재질은 cull_disabled, 셰이더가 뒷면이면 법선을 뒤집는다).

var _tools := {}


func _st(key: String) -> SurfaceTool:
	var t: SurfaceTool = _tools.get(key)
	if t == null:
		t = SurfaceTool.new()
		t.begin(Mesh.PRIMITIVE_TRIANGLES)
		_tools[key] = t
	return t


func _tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ca: Color, cb: Color, cc: Color, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO) -> void:
	var n := (b - a).cross(c - a)
	if n.length_squared() < 1e-12:
		return
	n = n.normalized()
	if n.dot(hint) < 0.0:
		n = -n
		var t := b; b = c; c = t
		var tc := cb; cb = cc; cc = tc
		var tu := ub; ub = uc; uc = tu
	var s := _st(key)
	s.set_normal(n)  # 법선은 세 점 같음 — 한 번만(큰 맵 짓기 시간, 2026-12-19)
	s.set_color(ca)
	s.set_uv(ua)
	s.add_vertex(a)
	s.set_color(cc)
	s.set_uv(uc)
	s.add_vertex(c)
	s.set_color(cb)
	s.set_uv(ub)
	s.add_vertex(b)


func _quad(key: String, a: Vector3, b: Vector3, c: Vector3, d: Vector3, hint: Vector3, col: Array) -> void:
	_tri(key, a, b, c, hint, col[0], col[1], col[2])
	_tri(key, a, c, d, hint, col[0], col[2], col[3])


func _quad1(key: String, a: Vector3, b: Vector3, c: Vector3, d: Vector3, hint: Vector3, col: Color) -> void:
	_quad(key, a, b, c, d, hint, [col, col, col, col])


## 상자(가운데·반 크기·회전). 윗면만 top_key 재질.
func _box(key: String, c: Vector3, e: Vector3, b: Basis, col: Color, top_k: String) -> void:
	var ax := [b.x * e.x, b.y * e.y, b.z * e.z]
	for i in 3:
		for sgn: float in [-1.0, 1.0]:
			var n: Vector3 = ax[i] * sgn
			var u: Vector3
			var v: Vector3
			if i == 1:
				u = ax[0]; v = ax[2]
			elif i == 0:
				u = ax[2]; v = ax[1]
			else:
				u = ax[0]; v = ax[1]
			var o: Vector3 = c + n
			var k := top_k if i == 1 and sgn > 0.0 else key
			var shade := col.darkened(0.4) if i == 1 and sgn < 0.0 else col
			_quad1(k, o - u + v, o + u + v, o + u - v, o - u - v, n.normalized(), shade)


## 카메라를 보는 판(담쟁이) — 그림 UV 0~1
func _card(key: String, c: Vector3, right: Vector3, up: Vector3, face: Vector3, w := Color.WHITE) -> void:
	var a := c - right + up
	var b := c + right + up
	var d := c + right - up
	var e := c - right - up
	_tri(key, a, b, d, face, w, w, w, Vector2(0, 0), Vector2(1, 0), Vector2(1, 1))
	_tri(key, a, d, e, face, w, w, w, Vector2(0, 0), Vector2(1, 1), Vector2(0, 1))


## 윗면 갓돌 테(2026-12-22 — 납작해 보이던 벽 윗면): 열린 변마다 솟은 테(빛) + 안쪽 그늘 줄. open = [서, 동, 북, 남]
func _coping(key: String, r: Rect2, y: float, open: Array, w := 0.11) -> void:
	var a := r.position
	var e := r.end
	var yy := y + 0.004
	var lit := [1.16, 0.9, 1.12, 1.2]
	for i in 4:
		if not open[i]:
			continue
		var o: Rect2
		var n: Rect2
		match i:
			0:
				o = Rect2(a.x, a.y, w, r.size.y)
				n = Rect2(a.x + w, a.y, 0.063, r.size.y)
			1:
				o = Rect2(e.x - w, a.y, w, r.size.y)
				n = Rect2(e.x - w - 0.032, a.y, 0.032, r.size.y)
			2:
				o = Rect2(a.x, a.y, r.size.x, w)
				n = Rect2(a.x, a.y + w, r.size.x, 0.08)
			_:
				o = Rect2(a.x, e.y - w, r.size.x, w)
				n = Rect2(a.x, e.y - w - 0.04, r.size.x, 0.04)
		_flat(key, n, yy, 0.6 if i in [0, 2] else 0.74)
		_flat(key, o, yy + 0.002 + 0.0005 * i, lit[i])


func _flat(key: String, r: Rect2, y: float, k: float) -> void:
	_quad1(key, Vector3(r.position.x, y, r.position.y), Vector3(r.end.x, y, r.position.y), Vector3(r.end.x, y, r.end.y), Vector3(r.position.x, y, r.end.y), Vector3.UP, Color(k, k, k))


## 늘어진 담쟁이 한 장(1칸 폭, 길이 ln): 그림 1도트 = 화면 1도트(가로 32·세로 20도트/유닛), 줄기 끝이 늘 보이게 아래를 맞춘다
func _ivy(hp: Vector3, along: Vector3, n: Vector3, y1: float, ln: float, rnd: RandomNumberGenerator) -> void:
	var u := 0.0 if rnd.randf() < 0.5 else 0.5
	var v := 1.0 - minf(1.0, ln * 20.0 / 64.0)
	var a := Vector3(hp.x, y1 + 0.02, hp.z) - along * 0.5
	var b := a + along
	var dn := Vector3(0, -(1.0 - v) * 3.2, 0)
	_tri("ivy", a, b, b + dn, n, Color.WHITE, Color.WHITE, Color.WHITE, Vector2(u, v), Vector2(u + 0.5, v), Vector2(u + 0.5, 1))
	_tri("ivy", a, b + dn, a + dn, n, Color.WHITE, Color.WHITE, Color.WHITE, Vector2(u, v), Vector2(u + 0.5, 1), Vector2(u, 1))


## 모은 그물을 재질 키별 ArrayMesh로 내고 비운다
func commit_all() -> Dictionary:
	var out := {}
	for k: String in _tools:
		out[k] = (_tools[k] as SurfaceTool).commit()
	_tools = {}
	return out


## 기둥(통): 아래 가운데·반지름·높이·면 수·위 좁힘
func _cyl(key: String, base: Vector3, r: float, hgt: float, sides := 8, taper := 1.0, col := Color.WHITE, cap := true) -> void:
	for i in sides:
		var a0 := TAU * i / sides
		var a1 := TAU * (i + 1) / sides
		var p0 := Vector3(cos(a0), 0, sin(a0))
		var p1 := Vector3(cos(a1), 0, sin(a1))
		var n := (p0 + p1).normalized()
		var bot := col.darkened(0.25)
		_quad(key, base + p0 * r, base + p1 * r, base + p1 * r * taper + Vector3.UP * hgt, base + p0 * r * taper + Vector3.UP * hgt, n, [bot, bot, col, col])
		if cap:
			var top := base + Vector3.UP * hgt
			_tri(key, top, top + p0 * r * taper, top + p1 * r * taper, Vector3.UP, col, col, col)


## 울퉁불퉁한 덩어리(석상 머리·어깨): 구를 잡음으로 부풀림, 평평한 면 법선
func _blob(key: String, c: Vector3, r: Vector3, seed_v: int, rough := 0.22, rings := 5, segs := 8, col := Color.WHITE) -> void:
	var nz := FastNoiseLite.new()
	nz.seed = seed_v
	nz.frequency = 1.6
	var pts := []
	for i in rings + 1:
		var th := PI * i / rings
		var row := []
		for j in segs:
			var ph := TAU * j / segs + (0.5 if i % 2 == 1 else 0.0) * TAU / segs
			var d := Vector3(sin(th) * cos(ph), cos(th), sin(th) * sin(ph))
			var k := 1.0 + rough * nz.get_noise_3dv(d * 1.3)
			row.append(c + Vector3(d.x * r.x, d.y * r.y, d.z * r.z) * k)
		pts.append(row)
	for i in rings:
		for j in segs:
			var a: Vector3 = pts[i][j]
			var b: Vector3 = pts[i][(j + 1) % segs]
			var c2: Vector3 = pts[i + 1][(j + 1) % segs]
			var d2: Vector3 = pts[i + 1][j]
			var lo := col.darkened(0.3 * float(i + 1) / rings)
			var hi := col.darkened(0.3 * float(i) / rings)
			_quad(key, a, b, c2, d2, (a + b + c2 + d2) * 0.25 - c, [hi, hi, lo, lo])
