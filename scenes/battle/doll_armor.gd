extends RefCounted
## 갑옷·옷 모형의 기본 도형(깎은 공·통·테·겹 어깨) — 갑옷 재단은 gear_suit.gd, 덧옷은 doll_outfit.gd가 쓴다.
## 판은 면 수를 줄여(8각) 깎은 면이 쇠 음영 띠로 또렷하게 갈린다. 좌표: 오른쪽 = -x, 앞 = +z.


## 깎은 공(면 수 적게 — 쇠 띠가 면마다 또렷하게)
static func facet_ball(r: Node3D, parent: Node3D, rad: float, m: Material, pos: Vector3, scl := Vector3.ONE, radial := 8, rings := 4, half := false) -> MeshInstance3D:
	var sm := SphereMesh.new()
	sm.radius = rad
	sm.height = rad if half else rad * 2.0
	sm.is_hemisphere = half
	sm.radial_segments = radial
	sm.rings = rings
	return r._mesh(parent, sm, m, pos, Vector3.ZERO, scl)


## 깎은 통(위 반지름 a, 아래 b)
static func ring(r: Node3D, parent: Node3D, a: float, b: float, h: float, m: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE, radial := 8) -> MeshInstance3D:
	var cm := CylinderMesh.new()
	cm.top_radius = a
	cm.bottom_radius = b
	cm.height = h
	cm.radial_segments = radial
	cm.rings = 1
	return r._mesh(parent, cm, m, pos, rot, scl)


## 테(얇은 고리) — 판 가장자리 청동·금
static func rim(r: Node3D, parent: Node3D, rad: float, m: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE, th := 0.45) -> void:
	var tm := TorusMesh.new()
	tm.inner_radius = rad
	tm.outer_radius = rad + th
	tm.rings = 16
	tm.ring_segments = 4
	r._mesh(parent, tm, m, pos, rot, scl)


## 겹 어깨(돔 + 아래로 벌어지는 띠 lames장): 바깥으로 기울어 팔을 덮는다. s = 옆(-1 오른쪽), k = 크기
static func pauldron(r: Node3D, sj: Node3D, s: float, ar: float, k: float, lames: int, m: Material, m2: Material, trim: Material) -> void:
	var rad := ar * 1.7 * k
	var tilt := Vector3(0, 0, -s * 24.0)
	var g := Node3D.new()
	g.position = Vector3(s * 0.5 * k, 0.5, 0)
	g.rotation_degrees = tilt
	sj.add_child(g)
	facet_ball(r, g, rad, m, Vector3.ZERO, Vector3(1.0, 0.85, 1.05), 8, 3, true)
	for i in lames:
		var a := rad * (1.0 + i * 0.07)
		ring(r, g, a, a + 0.35, 1.3, m2 if i % 2 == 0 else m, Vector3(0, -0.75 - i * 1.15, 0), Vector3.ZERO, Vector3(1, 1, 1.05))
	if trim != null:
		var last := rad * (1.0 + maxi(lames - 1, 0) * 0.07) + 0.35
		rim(r, g, last - 0.1, trim, Vector3(0, -1.4 - maxi(lames - 1, 0) * 1.15, 0), Vector3.ZERO, Vector3(1, 1, 1.05))
