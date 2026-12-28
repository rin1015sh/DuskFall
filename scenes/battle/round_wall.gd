extends RefCounted
## 휘어진 돌단 면·갓돌(2026-12-28 — 사용자: 투기장 단이 칸 계단처럼 각지다). 맵 art.round_walls 칸만 — terrain_ruin이 부른다.
## 면 = 편 경계선(ruin_contour)을 따라가는 돌벽 띠, 갓돌 = 안쪽 테 + 앞으로 내민 턱 + 턱 밑 그늘. 규칙 칸은 그대로다.

const LIP := 0.09    # 갓돌이 면 밖으로 내민 폭
const BAND := 0.3    # 갓돌 폭
const RISE := 0.1


static func face(t: RefCounted, c: Vector2i, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float) -> void:
	var ep: Array = t._edge_pts(c0, c1, y1)
	var en: Array = t._edge_normals(c0, c1, n)
	var lo: Color = t._shade(y0, y0, y1)
	var hi: Color = t._shade(y1, y0, y1)
	for i in ep.size() - 1:
		t._wall_quad("masonry", ep[i], ep[i + 1], y0, en[i], en[i + 1], lo, hi, Vector2.ZERO)
	if not t.grid.has_flag(c, "wall"):
		curb(t, c0, c1, n, y1)
	if n.z > 0.5:  # 발치 그늘 — 아랫단과 벌어져 보이게
		var k := Color(0, 0, 0, 0.4)
		var z := Color(0, 0, 0, 0)
		for i in ep.size() - 1:
			var a: Vector3 = ep[i] - Vector3(0, y1 - y0 - 0.012, 0)
			var b: Vector3 = ep[i + 1] - Vector3(0, y1 - y0 - 0.012, 0)
			t._quad("shade", a, b, b + (en[i + 1] as Vector3).normalized() * 0.35, a + (en[i] as Vector3).normalized() * 0.35, Vector3.UP, [k, k, z, z])


static func curb(t: RefCounted, c0: Vector3, c1: Vector3, n: Vector3, y1: float) -> void:
	var ep: Array = t._edge_pts(c0, c1, y1 + RISE)
	var en: Array = t._edge_normals(c0, c1, n)
	for i in ep.size() - 1:
		var na := (en[i] as Vector3).normalized()
		var nb := (en[i + 1] as Vector3).normalized()
		var a: Vector3 = ep[i] + na * LIP
		var b: Vector3 = ep[i + 1] + nb * LIP
		var ai: Vector3 = ep[i] - na * (BAND - LIP)
		var bi: Vector3 = ep[i + 1] - nb * (BAND - LIP)
		t._quad1("block_top", a, b, bi, ai, Vector3.UP, Color(1.06, 1.06, 1.06))
		t._quad1("block_top", a, b, b - nb * 0.05, a - na * 0.05, Vector3.UP, Color(1.22, 1.22, 1.22))  # 모서리 빛
		var dn := Vector3(0, RISE + 0.1, 0)
		t._quad1("masonry", a - dn, b - dn, b, a, na + nb, Color(0.9, 0.9, 0.9))
		if n.z > 0.3:
			var k := Color(0, 0, 0, 0.45)
			var z := Color(0, 0, 0, 0)
			var o := Vector3(0, 0, 0.012)
			t._quad("shade", a - dn - na * LIP * 0.8 + o, b - dn - nb * LIP * 0.8 + o, b - dn * 2.2 - nb * LIP * 0.8 + o, a - dn * 2.2 - na * LIP * 0.8 + o, na + nb, [k, k, z, z])
