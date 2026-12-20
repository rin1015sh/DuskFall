extends RefCounted
## 유적 그물 모으기(terrain_ruin·ruin_props가 같이 씀 — 2026-12-19, tools/style_lab/lab_mesh.gd에서 옮김):
## 재질 키마다 SurfaceTool 하나. 법선은 바깥 방향 힌트로 맞춘다(감김 순서에 기대지 않음 — 재질은 cull_disabled, 셰이더가 뒷면이면 법선을 뒤집는다).

var _tools := {}
var _vcount := {}  # 꼭짓점 번호 쓰는 키(_grid_sm) — 키마다 넣은 꼭짓점 수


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


## 매끈한 법선 세모(2026-12-20 절벽 입체): 꼭짓점마다 법선 — 볼록한 바위 면을 셰이더 해 음영이 둥글게 읽는다(평평한 판 + 선 대신)
func _tri_sm(key: String, a: Vector3, b: Vector3, c: Vector3, na: Vector3, nb: Vector3, nc: Vector3, ca: Color, cb: Color, cc: Color) -> void:
	var fn := (b - a).cross(c - a)
	if fn.length_squared() < 1e-12:
		return
	if fn.dot(na + nb + nc) < 0.0:
		var t := b; b = c; c = t
		var tn := nb; nb = nc; nc = tn
		var tc := cb; cb = cc; cc = tc
	var s := _st(key)
	s.set_normal(na); s.set_color(ca); s.set_uv(Vector2.ZERO); s.add_vertex(a)
	s.set_normal(nc); s.set_color(cc); s.set_uv(Vector2.ZERO); s.add_vertex(c)
	s.set_normal(nb); s.set_color(cb); s.set_uv(Vector2.ZERO); s.add_vertex(b)


## 점 격자(줄마다 같은 수) → 매끈한 법선 면(꼭짓점 번호 — 꼭짓점 한 번씩, 큰 맵 짓기 시간). 법선은 이웃 점 차이로(가장자리는 한쪽), hint 쪽으로.
## key는 번호 쓰는 그물 전용이어야 한다(번호 없는 _tri와 한 SurfaceTool에 섞지 않음 — 바위 면은 "rock_g", 재질은 rock과 같음)
func _grid_sm(key: String, pts: Array, cols: Array, hint: Vector3) -> void:
	var nr := pts.size()
	var nc := (pts[0] as Array).size()
	if nr < 2 or nc < 2:
		return
	var s := _st(key)
	var base: int = _vcount.get(key, 0)
	for i in nr:
		var r0: Array = pts[maxi(i - 1, 0)]
		var r1: Array = pts[mini(i + 1, nr - 1)]
		var ri: Array = pts[i]
		var ci: Array = cols[i]
		for j in nc:
			var pu: Vector3 = (ri[mini(j + 1, nc - 1)] as Vector3) - (ri[maxi(j - 1, 0)] as Vector3)
			var pv: Vector3 = (r1[j] as Vector3) - (r0[j] as Vector3)
			var nn := pu.cross(pv)
			if nn.length_squared() < 1e-12:
				nn = hint
			nn = nn.normalized()
			if nn.dot(hint) < 0.0:
				nn = -nn
			s.set_normal(nn)
			s.set_color(ci[j])
			s.set_uv(Vector2.ZERO)
			s.add_vertex(ri[j])
	_vcount[key] = base + nr * nc
	# 감김: (b − a) × (c − a)가 hint 쪽이면 a, c, b 순(_tri와 같은 규칙)
	var a0: Vector3 = pts[0][0]
	var fnv: Vector3 = ((pts[0][1] as Vector3) - a0).cross((pts[1][1] as Vector3) - a0)
	var flip := fnv.dot(hint) < 0.0
	for i in nr - 1:
		for j in nc - 1:
			var ia := base + i * nc + j
			var ib := ia + 1
			var ic := ia + nc + 1
			var id := ia + nc
			if not flip:
				s.add_index(ia); s.add_index(ic); s.add_index(ib)
				s.add_index(ia); s.add_index(id); s.add_index(ic)
			else:
				s.add_index(ia); s.add_index(ib); s.add_index(ic)
				s.add_index(ia); s.add_index(ic); s.add_index(id)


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


## 모은 그물을 재질 키별 ArrayMesh로 내고 비운다
func commit_all() -> Dictionary:
	var out := {}
	for k: String in _tools:
		out[k] = (_tools[k] as SurfaceTool).commit()
	_tools = {}
	_vcount = {}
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
