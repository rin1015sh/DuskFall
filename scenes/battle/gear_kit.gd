extends RefCounted
## 장비 모형 도구(2026-12-25 장비 외형 개편): 다각형 판·날 띠·막대·뿔을 그물로 만든다.
## 모든 무기 부품(gear_blades·gear_hafts·gear_bows·gear_shields)과 갑옷 부품(gear_suit·gear_wear)이 이것만 쓴다.
## 좌표는 인형 단위(1 = 맵 1도트), x-y 면이 보이는 면, z 두께. 아이콘(tools/icon_bake)은 이 모형을 그대로 찍는다 — 입은 모습과 늘 같다.
## r = doll_rig(재질 _mat·그물 _mesh), g = 붙일 마디.

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서


## [x, y, x, y …] → 점들
static func pts(a: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for i in range(0, a.size() - 1, 2):
		out.append(Vector2(float(a[i]), float(a[i + 1])))
	return out


static func moved(p: PackedVector2Array, at: Vector2, k := 1.0, flip := false) -> PackedVector2Array:
	var out := PackedVector2Array()
	for v: Vector2 in p:
		out.append(Vector2((-v.x if flip else v.x) * k, v.y * k) + at)
	return out


## 다각형 판. dome = 가장자리로 갈수록 면이 바깥을 보는 정도(0 평평 ~ 1 둥근 돋을새김 — 쇠 띠 음영이 볼록하게 읽힌다)
static func plate(r: Node3D, g: Node3D, p: PackedVector2Array, mt: Material, th := 1.0, z := 0.0, dome := 0.55) -> MeshInstance3D:
	var tri := Geometry2D.triangulate_polygon(p)
	if tri.is_empty():
		push_warning("gear_kit.plate: 겹친 다각형 %s" % str(p))
		return null
	if Geometry2D.is_polygon_clockwise(p):
		p = p.duplicate()
		p.reverse()
		tri = Geometry2D.triangulate_polygon(p)
	var c := Vector2.ZERO
	for v: Vector2 in p:
		c += v
	c /= p.size()
	var rad := 0.01
	for v: Vector2 in p:
		rad = maxf(rad, v.distance_to(c))
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	for side: float in [1.0, -1.0]:
		for t in range(0, tri.size(), 3):
			var ids := [tri[t], tri[t + 1], tri[t + 2]]
			var a := p[ids[0]]
			if ((p[ids[1]] - a).cross(p[ids[2]] - a) > 0.0) == (side > 0.0):
				ids.reverse()  # 앞면은 시계 방향(고도)
			for i: int in ids:
				var o := (p[i] - c) / rad * dome
				st.set_normal(Vector3(o.x, o.y, side).normalized())
				st.add_vertex(Vector3(p[i].x, p[i].y, side * th * 0.5))
	for i in p.size():
		var a := p[i]
		var b := p[(i + 1) % p.size()]
		var n := Vector2((b - a).y, -(b - a).x).normalized()
		_quad(st, Vector3(a.x, a.y, th * 0.5), Vector3(b.x, b.y, th * 0.5), Vector3(b.x, b.y, -th * 0.5), Vector3(a.x, a.y, -th * 0.5), Vector3(n.x, n.y, 0))
	return r._mesh(g, st.commit(), mt, Vector3(0, 0, z))


## 좌우 한 쌍
static func pair(r: Node3D, g: Node3D, p: PackedVector2Array, mt: Material, th := 1.0, z := 0.0, dome := 0.55) -> void:
	plate(r, g, p, mt, th, z, dome)
	plate(r, g, moved(p, Vector2.ZERO, 1.0, true), mt, th, z, dome)


static func _quad(st: SurfaceTool, a: Vector3, b: Vector3, c: Vector3, d: Vector3, n: Vector3) -> void:
	var q := [a, b, c, a, c, d]
	if (b - a).cross(c - a).dot(n) > 0.0:
		q.reverse()
	for v: Vector3 in q:
		st.set_normal(n)
		st.add_vertex(v)


## 날 띠: 두 윤곽선 a(칼등)·b(날) 사이를 잇는다. 가운데가 솟은 두 면 — 재질 kind 6(doll.gdshader)이 uv로 등줄·날 선·무늬를 그린다.
## uv.x = -1 칼등 ~ +1 날, uv.y = 밑동에서 잰 길이(인형 단위), uv2.x = 0 밑동 ~ 1 끝. one = 날이 한쪽뿐(도끼 — 등 쪽은 날 선 없음)
static func ribbon(r: Node3D, g: Node3D, a: PackedVector2Array, b: PackedVector2Array, mt: Material, th := 1.3, z := 0.0, one := false) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var len := 0.0
	var ls: Array = [0.0]
	for i in range(1, a.size()):
		len += ((a[i] + b[i]) * 0.5).distance_to((a[i - 1] + b[i - 1]) * 0.5)
		ls.append(len)
	for i in a.size() - 1:
		for side: float in [1.0, -1.0]:
			for half in 2:
				var m0 := (a[i] + b[i]) * 0.5
				var m1 := (a[i + 1] + b[i + 1]) * 0.5
				var e0 := a[i] if half == 0 else b[i]
				var e1 := a[i + 1] if half == 0 else b[i + 1]
				var u := -1.0 if half == 0 else 1.0
				if one and half == 0:
					u = -0.6
				var across := (b[i] - a[i] + b[i + 1] - a[i + 1]).normalized() * (-1.0 if half == 0 else 1.0)
				var n := Vector3(across.x * 0.7, across.y * 0.7, side * 0.7).normalized()
				var vs := [[m0, 0.0, ls[i], th * 0.5], [m1, 0.0, ls[i + 1], th * 0.5], [e1, u, ls[i + 1], th * 0.22], [e0, u, ls[i], th * 0.22]]
				var order := [0, 1, 2, 0, 2, 3]
				var va: Vector2 = vs[0][0]
				var area := ((vs[1][0] as Vector2) - va).cross((vs[2][0] as Vector2) - va) + ((vs[2][0] as Vector2) - va).cross((vs[3][0] as Vector2) - va)
				if (area > 0.0) == (side > 0.0):
					order.reverse()
				for k: int in order:
					var v: Array = vs[k]
					st.set_normal(n)
					st.set_uv(Vector2(v[1], v[2]))
					st.set_uv2(Vector2(float(v[2]) / maxf(len, 0.01), 0))
					st.add_vertex(Vector3((v[0] as Vector2).x, (v[0] as Vector2).y, side * float(v[3])))
		for half in 2:  # 옆면(날 선)
			var p0 := a[i] if half == 0 else b[i]
			var p1 := a[i + 1] if half == 0 else b[i + 1]
			var out2 := (b[i] - a[i]).normalized() * (-1.0 if half == 0 else 1.0)
			st.set_uv(Vector2(-0.6 if one and half == 0 else 1.0, 0))
			_quad(st, Vector3(p0.x, p0.y, th * 0.22), Vector3(p1.x, p1.y, th * 0.22), Vector3(p1.x, p1.y, -th * 0.22), Vector3(p0.x, p0.y, -th * 0.22), Vector3(out2.x, out2.y, 0))
	return r._mesh(g, st.commit(), mt, Vector3(0, 0, z))


## 막대(y0 → y1, 굵기 r0 → r1)
static func rod(r: Node3D, g: Node3D, y0: float, y1: float, r0: float, r1: float, mt: Material, x := 0.0, sides := 8) -> void:
	var cm := CylinderMesh.new()
	cm.bottom_radius = r0
	cm.top_radius = r1
	cm.height = absf(y1 - y0)
	cm.radial_segments = sides
	cm.rings = 1
	r._mesh(g, cm, mt, Vector3(x, (y0 + y1) * 0.5, 0))


## 구불구불한 막대: 점 [[x, y, 굵기] …]을 마디로 잇는다(지팡이·뿔·덩굴·사슬 고리 사이)
static func bend(r: Node3D, g: Node3D, path: Array, mt: Material, z := 0.0) -> void:
	for i in path.size() - 1:
		var a := Vector3(float(path[i][0]), float(path[i][1]), z)
		var b := Vector3(float(path[i + 1][0]), float(path[i + 1][1]), z)
		seg(r, g, a, b, float(path[i][2]), float(path[i + 1][2]), mt)


static func seg(r: Node3D, g: Node3D, a: Vector3, b: Vector3, r0: float, r1: float, mt: Material) -> void:
	var d := b - a
	if d.length() < 0.01:
		return
	var cm := CylinderMesh.new()
	cm.bottom_radius = r0
	cm.top_radius = r1
	cm.height = d.length() + minf(r0, r1) * 0.5
	cm.radial_segments = 7
	cm.rings = 1
	var mi: MeshInstance3D = r._mesh(g, cm, mt, (a + b) * 0.5)
	mi.basis = basis_up(d.normalized())


static func basis_up(d: Vector3) -> Basis:
	var side := Vector3.FORWARD.cross(d) if absf(d.z) < 0.95 else Vector3.RIGHT
	if side.length() < 0.01:
		side = Vector3.RIGHT
	side = side.normalized()
	if side.x < 0.0:
		side = -side
	return Basis(side, d, side.cross(d).normalized())


## 뿔·가시(밑동 at → dir 쪽 h)
static func spike(r: Node3D, g: Node3D, at: Vector3, dir: Vector3, rad: float, h: float, mt: Material) -> void:
	var mi: MeshInstance3D = r._cone(g, rad, h, mt, at + dir.normalized() * h * 0.5)
	mi.basis = basis_up(dir.normalized())


static func ball(r: Node3D, g: Node3D, rad: float, mt: Material, at: Vector3, scl := Vector3.ONE) -> void:
	r._ball(g, rad, mt, at, scl)


## 깎은 보석(위아래 8면)
static func gem(r: Node3D, g: Node3D, rad: float, mt: Material, at: Vector3, tall := 1.3) -> void:
	for s: float in [1.0, -1.0]:
		var cm := CylinderMesh.new()
		cm.top_radius = 0.0
		cm.bottom_radius = rad
		cm.height = rad * tall
		cm.radial_segments = 6
		cm.rings = 0
		r._mesh(g, cm, mt, at + Vector3(0, s * rad * tall * 0.5, 0), Vector3(0 if s > 0.0 else 180, 0, 0))


## 고리(축 z — 정면에서 동그라미)
static func ring(r: Node3D, g: Node3D, at: Vector3, rad: float, th: float, mt: Material, rot := Vector3(90, 0, 0), scl := Vector3.ONE) -> void:
	var tm := TorusMesh.new()
	tm.inner_radius = maxf(rad - th * 0.5, 0.05)
	tm.outer_radius = rad + th * 0.5
	tm.rings = 18
	tm.ring_segments = 6
	r._mesh(g, tm, mt, at, rot, scl)


static func box(r: Node3D, g: Node3D, size: Vector3, mt: Material, at: Vector3, rot := Vector3.ZERO) -> void:
	r._box(g, size, mt, at, rot)


## 자루 감개(띠 n줄)
static func wraps(r: Node3D, g: Node3D, y0: float, y1: float, rad: float, n: int, mt: Material) -> void:
	for i in n:
		var y := lerpf(y0, y1, (float(i) + 0.5) / n)
		var cm := CylinderMesh.new()
		cm.top_radius = rad
		cm.bottom_radius = rad
		cm.height = absf(y1 - y0) / n * 0.5
		cm.radial_segments = 8
		r._mesh(g, cm, mt, Vector3(0, y, 0), Vector3(0, 0, 14))


## 해골
static func skull(r: Node3D, g: Node3D, at: Vector3, rad: float, bone: Material, hole: Material) -> void:
	r._ball(g, rad, bone, at, Vector3(1.0, 1.05, 0.95))
	r._box(g, Vector3(rad * 1.15, rad * 0.7, rad * 1.2), bone, at + Vector3(0, -rad * 0.85, 0.1))
	for s: float in [-1.0, 1.0]:
		for z: float in [-1.0, 1.0]:
			r._ball(g, rad * 0.32, hole, at + Vector3(s * rad * 0.42, -rad * 0.02, z * rad * 0.78))


## 사슬(점에서 아래로 고리 n개)
static func chain(r: Node3D, g: Node3D, a: Vector3, b: Vector3, n: int, mt: Material) -> void:
	for i in n:
		var p := a.lerp(b, (float(i) + 0.5) / n)
		var tm := TorusMesh.new()
		tm.inner_radius = 0.28
		tm.outer_radius = 0.72
		tm.rings = 8
		tm.ring_segments = 4
		r._mesh(g, tm, mt, p, Vector3(90, 0 if i % 2 == 0 else 70, 0), Vector3(1.0, 1.0, 1.35))
