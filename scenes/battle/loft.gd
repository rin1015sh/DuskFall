extends RefCounted
## 큰 몸을 빚는 도형(2026-12-28): 길을 따라 두께가 바뀌는 살(loft)·고리(ring)·막(web)·굽은 뿔(horn). 용(dragon_body.gd)과 조각 몸(sculpt.gd)이 함께 쓴다.
## 재질은 인형과 같은 _mat(doll.gdshader)이라 묶어 그리기(doll_batch)도 그대로 된다. 좌표: 오른쪽 = -x, 앞 = +z, 단위 = 보통 크기 도트.


## 세모 하나: 바깥 n을 보도록 감는 차례를 고른다
static func _tri(st: SurfaceTool, p: Array, n: Array) -> void:
	var out: Vector3 = n[0] + n[1] + n[2]
	var order := [0, 1, 2] if (p[1] - p[0]).cross(p[2] - p[0]).dot(out) < 0.0 else [0, 2, 1]
	for i: int in order:
		st.set_normal((n[i] as Vector3).normalized())
		st.add_vertex(p[i])


## 길 pts를 따라 두께 rad(Vector2 = 옆·앞뒤 반지름, 또는 수)가 바뀌는 살. 양 끝은 둥글게 막는다.
static func loft(r: Node3D, p: Node3D, m: Material, pts: Array, rad: Array, sides := 12) -> MeshInstance3D:
	var rings: Array = []
	var norms: Array = []
	var n := pts.size()
	for i in n:
		var t: Vector3 = ((pts[mini(i + 1, n - 1)] as Vector3) - (pts[maxi(i - 1, 0)] as Vector3)).normalized()
		var side := (Vector3.RIGHT - t * t.x)
		side = side.normalized() if side.length() > 0.05 else Vector3.FORWARD
		var fwd := side.cross(t).normalized()
		var v: Vector2 = rad[i] if rad[i] is Vector2 else Vector2.ONE * float(rad[i])
		v = Vector2(maxf(v.x, 0.05), maxf(v.y, 0.05))
		var ring: Array = []
		var nr: Array = []
		for k in sides:
			var a := TAU * k / sides
			ring.append((pts[i] as Vector3) + side * cos(a) * v.x + fwd * sin(a) * v.y)
			nr.append((side * cos(a) / v.x + fwd * sin(a) / v.y).normalized())
		rings.append(ring)
		norms.append(nr)
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in n - 1:
		for k in sides:
			var q := (k + 1) % sides
			_tri(st, [rings[i][k], rings[i][q], rings[i + 1][q]], [norms[i][k], norms[i][q], norms[i + 1][q]])
			_tri(st, [rings[i][k], rings[i + 1][q], rings[i + 1][k]], [norms[i][k], norms[i + 1][q], norms[i + 1][k]])
	for e: Array in [[0, 1], [n - 1, n - 2]]:
		var d: Vector3 = ((pts[e[0]] as Vector3) - (pts[e[1]] as Vector3)).normalized()
		var v: Vector2 = rad[e[0]] if rad[e[0]] is Vector2 else Vector2.ONE * float(rad[e[0]])
		var tip: Vector3 = (pts[e[0]] as Vector3) + d * minf(v.x, v.y) * 0.45
		for k in sides:
			var q := (k + 1) % sides
			_tri(st, [rings[e[0]][k], rings[e[0]][q], tip], [(norms[e[0]][k] + d).normalized(), (norms[e[0]][q] + d).normalized(), d])
	return r._mesh(p, st.commit(), m, Vector3.ZERO)


## 막: 뿌리 org에서 가장자리 edge까지 부챗살 — 양면. bulge = 부푸는 정도(빛이 결마다 달라진다)
static func web(r: Node3D, p: Node3D, m: Material, org: Vector3, edge: Array, tilt := Vector3.ZERO) -> void:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for i in edge.size() - 1:
		var a: Vector3 = edge[i]
		var b: Vector3 = edge[i + 1]
		var nn := (a - org).cross(b - org)
		if nn.length() < 0.0001:
			continue
		nn = nn.normalized()
		for s: float in [1.0, -1.0]:
			var nv := (nn * s + tilt).normalized()
			_tri2(st, org, a, b, nn * s, nv)
	r._mesh(p, st.commit(), m, Vector3.ZERO)


static func _tri2(st: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, face: Vector3, nv: Vector3) -> void:
	for v: Vector3 in ([a, b, c] if (b - a).cross(c - a).dot(face) < 0.0 else [a, c, b]):
		st.set_normal(nv)
		st.add_vertex(v)


## 두 끝 사이가 org 쪽으로 파인 가장자리(박쥐 날개 막)
static func scallop(a: Vector3, b: Vector3, org: Vector3, dip: float, n := 6) -> Array:
	var out: Array = []
	var mid := (a + b) * 0.5
	for i in n + 1:
		var u := float(i) / n
		out.append(a.lerp(b, u) + (org - mid) * dip * sin(u * PI))
	return out


## 굽은 뿔: at에서 dir로 나가며 마디마다 bend만큼 휘고 끝이 가늘어진다
static func horn(r: Node3D, p: Node3D, m: Material, at: Vector3, dir: Vector3, bend: Vector3, rad: float, length: float, n := 7) -> void:
	var pts: Array = []
	var rs: Array = []
	var q := at
	var d := dir.normalized()
	for i in n + 1:
		pts.append(q)
		rs.append(rad * (1.0 - float(i) / n) + 0.08)
		q += d * length / n
		d = (d + bend / n).normalized()
	loft(r, p, m, pts, rs, 7)


static func ball(r: Node3D, p: Node3D, m: Material, at: Vector3, s: Vector3, rot := Vector3.ZERO) -> void:
	var mi: MeshInstance3D = r._ball(p, 1.0, m, at, s)
	mi.rotation_degrees = rot


static func spike(r: Node3D, p: Node3D, m: Material, at: Vector3, dir: Vector3, rad: float, h: float) -> void:
	r.Gear._spike3(r, p, at, dir, rad, h, m)
