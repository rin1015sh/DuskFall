extends RefCounted
## 손 모양(2026-12-25 2차): 손목은 좁고 손가락 뿌리에서 넓어지는 둥근 손바닥 + 길이가 저마다 다르고 살짝 굽은 손가락.
## 인형(손 전체가 네 도트)은 손가락을 한 덩이로, 아이콘 사진(look.photo)은 다섯 손가락까지. 단위 a = 팔 굵기, 아래(-y) = 손끝, 앞(+z) = 손등.

const Kit := preload("res://scenes/battle/gear_kit.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const ROUND := 2.5  # 단면 둥글기(2 = 타원, 클수록 네모)
## 손바닥 단면: 높이·앞뒤 자리·반너비·반두께
const PALM := [[0.35, 0.0, 0.66, 0.6], [-0.25, 0.02, 0.8, 0.62], [-0.85, 0.06, 0.95, 0.58], [-1.3, 0.08, 0.98, 0.5], [-1.6, 0.06, 0.88, 0.38], [-1.72, 0.05, 0.6, 0.2]]
## 손가락 한 덩이(인형): 손바닥 끝에서 이어져 안으로 굽는다
const FIST := [[-1.2, 0.08, 0.93, 0.48], [-1.75, 0.04, 0.9, 0.44], [-2.2, -0.1, 0.78, 0.38], [-2.45, -0.2, 0.5, 0.24]]
const MITT := [[-1.2, 0.08, 0.98, 0.52], [-1.8, 0.06, 1.0, 0.5], [-2.35, -0.02, 0.86, 0.44], [-2.7, -0.1, 0.56, 0.3], [-2.82, -0.12, 0.28, 0.16]]
## 검지·중지·약지·새끼: 뿌리 높이·길이·굵기·벌어짐(도)
const FINGER := [[-1.42, 1.12, 0.25, 7.0], [-1.52, 1.3, 0.26, 1.5], [-1.48, 1.18, 0.25, -4.0], [-1.34, 0.9, 0.22, -10.0]]


## 단면을 이은 매끈한 덩이
static func loft(r: Node3D, g: Node3D, secs: Array, k: float, mt: Material, sides := 14) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var ring := func(s: Array) -> Array:
		var out := []
		for i in sides:
			var t := TAU * i / sides
			var c := cos(t)
			var n := sin(t)
			out.append(Vector3(signf(n) * pow(absf(n), 2.0 / ROUND) * float(s[2]), float(s[0]), float(s[1]) + signf(c) * pow(absf(c), 2.0 / ROUND) * float(s[3])) * k)
		return out
	var prev: Array = ring.call(secs[0])
	for q in range(1, secs.size()):
		var cur: Array = ring.call(secs[q])
		for i in sides:
			var j := (i + 1) % sides
			for v: Vector3 in [prev[i], cur[j], cur[i], prev[i], prev[j], cur[j]]:
				st.set_smooth_group(1)
				st.add_vertex(v)
		prev = cur
	var end: Array = secs[-1]
	var tip := Vector3(0, float(end[0]) - 0.04, float(end[1])) * k
	for i in sides:
		for v: Vector3 in [prev[i], prev[(i + 1) % sides], tip]:
			st.set_smooth_group(1)
			st.add_vertex(v)
	st.generate_normals()
	return r._mesh(g, st.commit(), mt, Vector3.ZERO)


static func hand(r: Node3D, hn: Node3D, s: float, a: float, base: String, m: Dictionary, tabs := false) -> void:
	var photo: bool = r.look.has("photo")
	if photo:
		a *= 1.12
	var palm: Material = m["main"] if base != "wraps" else m["plain"]
	var tips: Material = m["c2"] if base == "wraps" else m["plain"]
	loft(r, hn, PALM, a, palm)
	if base == "mitten":
		loft(r, hn, MITT, a, m["plain"])
	elif photo:
		for k in 4:
			_finger(r, hn, s, a, k, base, m["c2"] if tabs and k < 2 else tips, m)  # tabs = 검지·중지에 덧댄 가죽
	elif base != "fingerless":
		loft(r, hn, FIST, a, tips if base == "wraps" else m["shade"])
	_thumb(r, hn, s, a, tips if base != "fingerless" else m["plain"], base, m)
	if base == "gauntlet":
		_lames(r, hn, s, a, m)
	elif base == "wraps":  # 손바닥을 비껴 감은 천
		for k in 2:
			Armor.ring(r, hn, a * (0.9 + k * 0.1), a * (0.94 + k * 0.1), a * 0.3, m["c2"], Vector3(0, -a * (0.35 + k * 0.62), 0.1), Vector3(0, 0, 14.0 - k * 26.0), Vector3(1.03, 1, 0.68), 12)


## 두 마디 손가락: 뿌리는 곧고 끝 마디가 손바닥 쪽으로 살짝 굽는다
static func _finger(r: Node3D, hn: Node3D, s: float, a: float, k: int, base: String, mt: Material, m: Dictionary) -> void:
	var f: Array = FINGER[k]
	var rad: float = a * float(f[2])
	var x := -s * (1.5 - k) * a * 0.47
	var side := deg_to_rad(float(f[3]))
	var dir := Vector3(-s * sin(side), -cos(side), 0)
	var p0 := Vector3(x, a * (float(f[0]) + 0.35), a * 0.08)
	var bare := base == "fingerless"
	var ln: float = a * float(f[1]) * (0.62 if bare else 1.0)
	var p1 := Vector3(x, a * float(f[0]), a * 0.08) + dir * ln * 0.52
	Kit.seg(r, hn, p0, p1, rad * 1.06, rad, mt)
	if bare:  # 잘린 끝: 접은 단
		Armor.ring(r, hn, rad * 1.16, rad * 1.16, a * 0.2, m["shade"], p1, Vector3.ZERO, Vector3.ONE, 10)
		return
	var p2 := p1 + (dir + Vector3(0, 0, -0.35)).normalized() * ln * 0.48
	Kit.seg(r, hn, p1, p2, rad, rad * 0.86, mt)
	r._ball(hn, rad * 1.0, mt, p1)
	r._ball(hn, rad * 0.86, mt, p2)
	if base == "gauntlet":  # 마디마다 겹친 짧은 판
		for q: Array in [[p0.lerp(p1, 0.62), 0.42], [p1.lerp(p2, 0.45), 0.36]]:
			Armor.ring(r, hn, rad * 1.22, rad * 1.1, a * float(q[1]), m["lite"], q[0], Vector3(0, 0, rad_to_deg(side) * s), Vector3.ONE, 8)


static func _thumb(r: Node3D, hn: Node3D, s: float, a: float, mt: Material, base: String, m: Dictionary) -> void:
	var q0 := Vector3(-s * a * 0.5, -a * 0.1, a * 0.1)
	var q1 := Vector3(-s * a * 1.26, -a * 0.72, a * 0.22)
	var q2 := Vector3(-s * a * 1.55, -a * (1.05 if base == "fingerless" else 1.42), a * 0.18)
	Kit.seg(r, hn, q0, q1, a * 0.42, a * 0.31, mt)
	r._ball(hn, a * 0.31, mt, q1)
	Kit.seg(r, hn, q1, q2, a * 0.3, a * 0.25, mt)
	r._ball(hn, a * 0.25, m["shade"] if base == "fingerless" else mt, q2)


## 판 건틀릿 손등: 손목에서 손가락 뿌리로 겹쳐 내려가는 휜 판 셋
static func _lames(r: Node3D, hn: Node3D, _s: float, a: float, m: Dictionary) -> void:
	for k in 3:
		var y := -a * (0.12 + k * 0.5)
		var w := a * (0.84 + k * 0.09)
		Armor.ring(r, hn, w, w * 1.06, a * 0.5, m["plain"] if k % 2 == 0 else m["lite"], Vector3(0, y, a * 0.1), Vector3.ZERO, Vector3(1, 1, 0.68), 12)
