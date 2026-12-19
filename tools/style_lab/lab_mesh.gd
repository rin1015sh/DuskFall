extends RefCounted
## 스타일 실험실 그물 모으기 — 재질 키마다 SurfaceTool 하나. 법선은 바깥 방향 힌트로 맞춘다(감김 순서에 기대지 않음, 재질은 cull_disabled).

var tools := {}


func st(key: String) -> SurfaceTool:
	if not tools.has(key):
		var t := SurfaceTool.new()
		t.begin(Mesh.PRIMITIVE_TRIANGLES)
		tools[key] = t
	return tools[key]


func tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO,
		ca := Color.WHITE, cb := Color.WHITE, cc := Color.WHITE) -> void:
	var n := (b - a).cross(c - a)
	if n.length_squared() < 1e-12:
		return
	n = n.normalized()
	if n.dot(hint) < 0.0:
		n = -n
		var t := b; b = c; c = t
		var tu := ub; ub = uc; uc = tu
		var tc := cb; cb = cc; cc = tc
	var s := st(key)
	# Godot 앞면 = 시계 방향 → 법선 기준 반대로 감는다
	for p in [[a, ua, ca], [c, uc, cc], [b, ub, cb]]:
		s.set_normal(n)
		s.set_uv(p[1])
		s.set_color(p[2])
		s.add_vertex(p[0])


func quad(key: String, a: Vector3, b: Vector3, c: Vector3, d: Vector3, hint: Vector3, uv := [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)],
		col := [Color.WHITE, Color.WHITE, Color.WHITE, Color.WHITE]) -> void:
	tri(key, a, b, c, hint, uv[0], uv[1], uv[2], col[0], col[1], col[2])
	tri(key, a, c, d, hint, uv[0], uv[2], uv[3], col[0], col[2], col[3])


## 상자: 가운데·반 크기·회전(Basis). 면마다 UV 0~1(벽돌 한 장이 한 면). top_key가 있으면 윗면만 다른 재질.
func box(key: String, c: Vector3, e: Vector3, b := Basis(), col := Color.WHITE, top_key := "") -> void:
	var ax := [b.x * e.x, b.y * e.y, b.z * e.z]
	for i in 3:
		for sgn in [-1.0, 1.0]:
			var n: Vector3 = ax[i] * sgn
			var u: Vector3 = ax[(i + 1) % 3]
			var v: Vector3 = ax[(i + 2) % 3]
			if i == 1:  # 윗면·아랫면: u = x, v = z
				u = ax[0]; v = ax[2]
			elif i == 0:
				u = ax[2]; v = ax[1]
			else:
				u = ax[0]; v = ax[1]
			var o: Vector3 = c + n
			var k := key
			if i == 1 and sgn > 0.0 and top_key != "":
				k = top_key
			var shade := col
			if i == 1 and sgn < 0.0:
				shade = col.darkened(0.4)
			# 앞에서 볼 때 위가 v+ 쪽 → uv y는 아래로
			quad(k, o - u + v, o + u + v, o + u - v, o - u - v, n.normalized(),
				[Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)], [shade, shade, shade, shade])


## 기둥(통): 아래 가운데·반지름·높이·면 수·위 좁힘
func cyl(key: String, base: Vector3, r: float, hgt: float, sides := 8, taper := 1.0, col := Color.WHITE, cap := true) -> void:
	for i in sides:
		var a0 := TAU * i / sides
		var a1 := TAU * (i + 1) / sides
		var p0 := Vector3(cos(a0), 0, sin(a0))
		var p1 := Vector3(cos(a1), 0, sin(a1))
		var n := (p0 + p1).normalized()
		var bot := col.darkened(0.25)
		quad(key, base + p0 * r, base + p1 * r, base + p1 * r * taper + Vector3.UP * hgt, base + p0 * r * taper + Vector3.UP * hgt, n,
			[Vector2(float(i) / sides, 1), Vector2(float(i + 1) / sides, 1), Vector2(float(i + 1) / sides, 0), Vector2(float(i) / sides, 0)],
			[bot, bot, col, col])
		if cap:
			var top := base + Vector3.UP * hgt
			tri(key, top, top + p0 * r * taper, top + p1 * r * taper, Vector3.UP, Vector2(0.5, 0.5), Vector2(p0.x, p0.z) * 0.5 + Vector2(0.5, 0.5), Vector2(p1.x, p1.z) * 0.5 + Vector2(0.5, 0.5), col, col, col)


## 울퉁불퉁한 덩어리(잎 무리·바위): 구를 잡음으로 부풀림. 면은 평평한 법선(각진 도트 덩어리).
func blob(key: String, c: Vector3, r: Vector3, seed_v: int, rough := 0.22, rings := 5, segs := 8, col := Color.WHITE, flat_bottom := false) -> void:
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
			var p := c + Vector3(d.x * r.x, d.y * r.y, d.z * r.z) * k
			if flat_bottom and p.y < c.y - r.y * 0.35:
				p.y = c.y - r.y * 0.35
			row.append(p)
		pts.append(row)
	for i in rings:
		for j in segs:
			var a: Vector3 = pts[i][j]
			var b: Vector3 = pts[i][(j + 1) % segs]
			var c2: Vector3 = pts[i + 1][(j + 1) % segs]
			var d2: Vector3 = pts[i + 1][j]
			var ctr := (a + b + c2 + d2) * 0.25
			var lo := col.darkened(0.3 * float(i + 1) / rings)
			var hi := col.darkened(0.3 * float(i) / rings)
			quad(key, a, b, c2, d2, ctr - c, [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [hi, hi, lo, lo])


## 카메라를 보는 판(잎 무리): 면은 face 쪽, 빛 계산 법선은 nrm(둥근 덩어리 법선)
func card(key: String, c: Vector3, right: Vector3, up: Vector3, face: Vector3, nrm: Vector3, col := Color.WHITE) -> void:
	var s := st(key)
	var a := c - right + up
	var b := c + right + up
	var d := c + right - up
	var e := c - right - up
	var pts := [[a, Vector2(0, 0)], [b, Vector2(1, 0)], [d, Vector2(1, 1)], [a, Vector2(0, 0)], [d, Vector2(1, 1)], [e, Vector2(0, 1)]]
	if (b - a).cross(d - a).dot(face) > 0.0:
		pts = [pts[0], pts[2], pts[1], pts[3], pts[5], pts[4]]
	for p in pts:
		s.set_normal(nrm)
		s.set_uv(p[1])
		s.set_color(col)
		s.add_vertex(p[0])


func commit(parent: Node3D, mats: Dictionary, shadows := true) -> void:
	for k in tools:
		var t: SurfaceTool = tools[k]
		var mi := MeshInstance3D.new()
		mi.mesh = t.commit()
		mi.name = "mesh_" + k
		if mats.has(k):
			mi.material_override = mats[k]
		else:
			push_warning("재질 없음: " + k)
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON if shadows else GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		parent.add_child(mi)
	tools.clear()
