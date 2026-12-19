extends RefCounted
## 유적 실험실 소품 — 바위벽에 새긴 아치 회랑(가운데 큰 아치에서 폭포)·석상, 호수를 건너는 아치 돌다리, 가운데 섬 제단 고리·선돌,
## 비석·부서진 기둥·무너진 벽·감시탑 폐허, 붉은 잎·초록 나무, 고사리·덤불, 화로 불빛, 파티·고블린.

const M = preload("res://tools/style_lab/ruin/ruin_map.gd")

var mesh
var lights := []   # [위치, 색, 세기, 반지름]
var flames := []   # [위치, 크기]
var actors := []   # [시트, 행, 열, 위치]
var cam_face := Vector3(0, 0.78, 0.62)
var cam_up := Vector3(0, 0.62, -0.78)
var cam_right := Vector3.RIGHT
var rnd := RandomNumberGenerator.new()


func _init(m) -> void:
	mesh = m
	rnd.seed = 2027


func gy(x: float, z: float) -> float:
	return float(M.h(floori(x), floori(z)))


func build() -> void:
	_arcade()
	_bridge()
	_island()
	_steles()
	_towers()
	_ruins()
	_vegetation()
	_actors()


# ── 기본 조각 ──────────────────────────────────────
func _column(x: float, y: float, z: float, hgt: float, r := 0.2, broken := false) -> void:
	mesh.box("masonry", Vector3(x, y + 0.12, z), Vector3(r + 0.1, 0.12, r + 0.1), Basis(), Color.WHITE, "block_top")
	var sh := hgt - 0.24 - (0.0 if broken else 0.16)
	mesh.cyl("carved", Vector3(x, y + 0.24, z), r, sh, 8, 0.92, Color.WHITE, broken)
	if not broken:
		mesh.box("masonry", Vector3(x, y + hgt - 0.08, z), Vector3(r + 0.09, 0.08, r + 0.09), Basis(), Color.WHITE, "block_top")


func _arch(cx: float, spring: float, z: float, r: float, depth: float, key := "masonry", segs := 9) -> void:
	## 반원 아치 쐐기돌: 가운데 cx, 솟는 높이 spring, 안 반지름 r
	for k in segs:
		var a0 := PI * float(k) / segs
		var a1 := PI * float(k + 1) / segs
		var am := (a0 + a1) * 0.5
		var rad := Vector3(cos(am), sin(am), 0)
		var tan := Vector3(-sin(am), cos(am), 0)
		var c := Vector3(cx, spring, z) + rad * (r + 0.16)
		var half_t := (r + 0.16) * (a1 - a0) * 0.5 - 0.015
		var b := Basis(tan, rad, Vector3(0, 0, 1))
		var shade := Color.WHITE if k != segs / 2 else Color.WHITE.lightened(0.08)
		mesh.box(key, c, Vector3(half_t, 0.16, depth), b, shade)


func _recess(x0: float, x1: float, y0: float, spring: float, z: float) -> void:
	## 아치 안 어둠(사각 + 반원 부채)
	var cx := (x0 + x1) * 0.5
	var r := (x1 - x0) * 0.5
	var n := Vector3(0, 0, 1)
	var c := Color.WHITE
	mesh.quad("void", Vector3(x0, y0, z), Vector3(x1, y0, z), Vector3(x1, spring, z), Vector3(x0, spring, z), n)
	for k in 10:
		var a0 := PI * float(k) / 10
		var a1 := PI * float(k + 1) / 10
		mesh.tri("void", Vector3(cx, spring, z), Vector3(cx + cos(a0) * r, spring + sin(a0) * r, z), Vector3(cx + cos(a1) * r, spring + sin(a1) * r, z), n,
			Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, c, c, c)


func _statue(x: float, y: float, z: float, s := 1.0) -> void:
	mesh.box("masonry", Vector3(x, y + 0.18 * s, z), Vector3(0.32, 0.18, 0.28) * s, Basis(), Color.WHITE, "block_top")
	mesh.cyl("carved", Vector3(x, y + 0.36 * s, z), 0.26 * s, 1.1 * s, 7, 0.55, Color.WHITE)
	mesh.blob("carved", Vector3(x, y + 1.55 * s, z), Vector3(0.17, 0.2, 0.17) * s, 77 + int(x * 10), 0.1, 4, 7)
	# 두건 어깨
	mesh.blob("carved", Vector3(x, y + 1.3 * s, z), Vector3(0.24, 0.16, 0.2) * s, 78 + int(x * 10), 0.12, 4, 7)


func _brazier(p: Vector3) -> void:
	mesh.cyl("iron", p, 0.06, 0.55, 6, 1.0)
	mesh.cyl("iron", p + Vector3(0, 0.55, 0), 0.18, 0.14, 8, 1.4)
	flames.append([p + Vector3(0, 0.72, 0), 0.7])
	lights.append([p + Vector3(0, 1.0, 0), Color(1.0, 0.62, 0.32), 1.0, 4.5])


func _rubble(c: Vector3, n: int, spread: float) -> void:
	for i in n:
		var p := c + Vector3(rnd.randf_range(-spread, spread), 0, rnd.randf_range(-spread, spread))
		var s := rnd.randf_range(0.1, 0.22)
		var b := Basis(Vector3.UP, rnd.randf() * TAU)
		mesh.box("masonry", p + Vector3(0, s * 0.7, 0), Vector3(s * 1.3, s * 0.7, s), b, Color.WHITE.darkened(rnd.randf() * 0.15), "block_top")


# ── 회랑(북쪽 바위벽에 새김) ───────────────────────
func _arcade() -> void:
	var zf := 3.3
	var y0 := 8.0
	# 날개 아치 4개 + 가운데 큰 아치
	var wings := [[10.2, 12.1], [12.1, 14.0], [18.0, 19.9], [19.9, 21.8]]
	for w in wings:
		var x0: float = w[0] + 0.22
		var x1: float = w[1] - 0.22
		var r := (x1 - x0) * 0.5
		_recess(x0, x1, y0, 9.5, zf - 0.22)
		_arch((x0 + x1) * 0.5, 9.5, zf, r, 0.24)
	for x in [10.2, 12.1, 14.0, 18.0, 19.9, 21.8]:
		_column(x, y0, zf, 9.5 - y0 + 0.02, 0.2)
	# 큰 아치(폭포가 나오는 굴)
	_recess(14.22, 17.78, y0, 9.3, zf - 0.22)
	_arch(16.0, 9.3, zf, 1.78, 0.28, "masonry", 13)
	# 띠돌·처마
	for i in 12:
		var xa := 10.0 + i
		mesh.box("carved", Vector3(xa + 0.5, 11.42, zf - 0.05), Vector3(0.49, 0.26, 0.3), Basis(), Color.WHITE, "block_top")
	mesh.box("masonry", Vector3(16.0, 11.78, zf - 0.08), Vector3(6.1, 0.1, 0.42), Basis(), Color.WHITE, "block_top")
	# 석상(날개 아치 안)
	_statue(11.15, y0, zf - 0.05, 0.85)
	_statue(20.85, y0, zf - 0.05, 0.85)
	_rubble(Vector3(13.0, y0, 4.0), 4, 0.4)
	# 화로
	_brazier(Vector3(12.9, y0, 4.9))
	_brazier(Vector3(19.1, y0, 4.9))


# ── 아치 돌다리(호수 가로지름) ─────────────────────
func _bridge() -> void:
	var zc := 11.5
	var hw := 0.62
	var deck := 4.0
	var xa := 7.6
	var xb := 25.4
	var piers := [10.6, 14.2, 17.8, 21.4]
	var bas := Basis()
	# 교각
	for px in piers:
		mesh.box("masonry", Vector3(px, deck * 0.5 - 0.2, zc), Vector3(0.42, deck * 0.5 - 0.2, hw + 0.08), bas, Color.WHITE.darkened(0.1), "block_top")
		# 물가르기 뾰족 머리
		mesh.box("masonry", Vector3(px, 0.6, zc + hw + 0.2), Vector3(0.3, 0.6, 0.3), Basis(Vector3.UP, PI * 0.25), Color.WHITE.darkened(0.2), "block_top")
	# 아치 사이 몸통(세로 조각) — 아치 밑면을 따라 위는 다리 판까지
	var spans := [[xa, piers[0]], [piers[0], piers[1]], [piers[1], piers[2]], [piers[2], piers[3]], [piers[3], xb]]
	for sp in spans:
		var s0: float = sp[0] + (0.42 if sp[0] != xa else 0.0)
		var s1: float = sp[1] - (0.42 if sp[1] != xb else 0.0)
		var cx := (s0 + s1) * 0.5
		var r := (s1 - s0) * 0.5
		var spring := deck - 0.42 - r * 0.85
		var x := s0
		while x < s1 - 0.01:
			var w := minf(0.25, s1 - x)
			var xm := x + w * 0.5
			var u := clampf((xm - cx) / r, -1.0, 1.0)
			var ya := spring + sqrt(1.0 - u * u) * r * 0.85
			if sp[0] == xa or sp[1] == xb:
				ya = minf(ya, gy(xm, zc) + 0.0) if gy(xm, zc) > 0.5 else ya
			var hh := (deck - 0.12 - ya) * 0.5
			if hh > 0.02:
				mesh.box("masonry", Vector3(xm, ya + hh, zc), Vector3(w * 0.5 - 0.005, hh, hw), bas, Color.WHITE.darkened(0.05), "block_top")
			x += w
		if sp[0] != xa and sp[1] != xb:
			_arch(cx, spring, zc + hw - 0.05, r - 0.02, 0.08, "masonry", 9)
			_arch(cx, spring, zc - hw + 0.05, r - 0.02, 0.08, "masonry", 9)
	# 다리 판(판돌) + 난간 돌(군데군데 빠짐)
	var x := xa
	while x < xb:
		var w := rnd.randf_range(0.42, 0.62)
		mesh.box("masonry", Vector3(x + w * 0.5, deck - 0.06, zc), Vector3(w * 0.5 - 0.01, 0.06, hw + 0.05), bas, Color.WHITE, "flag")
		for side in [-1.0, 1.0]:
			if rnd.randf() < 0.78:
				mesh.box("masonry", Vector3(x + w * 0.5, deck + 0.14, zc + side * (hw - 0.02)), Vector3(w * 0.5 - 0.02, 0.14, 0.09), bas, Color.WHITE, "block_top")
		x += w
	# 다리 위 담쟁이
	for px in [12.4, 19.6]:
		for k in 4:
			mesh.card("ivy", Vector3(px + rnd.randf_range(-0.4, 0.4), deck - 0.4 - k * 0.38, zc + hw + 0.1), Vector3.RIGHT * 0.3, Vector3.UP * 0.3, Vector3(0, 0, 1), Vector3(0, 0.4, 1).normalized())


# ── 섬 제단 ────────────────────────────────────────
func _island() -> void:
	var c := Vector3(17.0, 1.0, 15.6)
	mesh.cyl("masonry", c, 1.6, 0.16, 16, 1.0, Color.WHITE)
	mesh.cyl("flag", c + Vector3(0, 0.16, 0), 1.25, 0.14, 16, 1.0, Color.WHITE)
	mesh.cyl("carved", c + Vector3(0, 0.3, 0), 0.55, 0.22, 10, 0.95, Color.WHITE)
	flames.append([c + Vector3(0, 0.55, 0), 0.5])
	lights.append([c + Vector3(0, 1.4, 0), Color(0.55, 0.95, 0.8), 1.1, 5.0])
	# 선돌 고리
	for i in 9:
		var a := TAU * i / 9 + 0.2
		var p := c + Vector3(cos(a) * 2.05, 0, sin(a) * 1.85)
		if sin(a) > 0.55:
			# 앞쪽(카메라 쪽)은 쓰러진 돌 — 가리지 않게
			mesh.box("carved", p + Vector3(0, 0.14, 0), Vector3(0.5, 0.14, 0.16), Basis(Vector3.UP, a + PI * 0.5), Color.WHITE.darkened(0.1), "block_top")
			continue
		var hgt := rnd.randf_range(0.9, 1.6)
		var b := Basis(Vector3.UP, a + PI * 0.5).rotated(Vector3(cos(a + PI * 0.5), 0, sin(a + PI * 0.5)), rnd.randf_range(-0.12, 0.12))
		mesh.box("carved", p + Vector3(0, hgt * 0.5, 0), Vector3(0.22, hgt * 0.5, 0.14), b, Color.WHITE, "block_top")
	_statue(15.25, 1.0, 14.3, 1.0)
	_statue(18.75, 1.0, 14.3, 1.0)
	# 징검 기둥 윗면 판
	for p in [Vector3(17.5, 1.0, 19.5), Vector3(16.5, 1.0, 20.5), Vector3(17.5, 1.0, 21.5)]:
		mesh.cyl("flag", p, 0.42, 0.06, 7, 1.0)


# ── 비석·무덤돌 ────────────────────────────────────
func _stele(x: float, z: float, s := 1.0, tilt := 0.0) -> void:
	var y := gy(x, z)
	var b := Basis(Vector3(0, 0, 1), tilt)
	mesh.box("masonry", Vector3(x, y + 0.14, z), Vector3(0.55, 0.14, 0.32) * Vector3(s, 1, s), Basis(), Color.WHITE, "block_top")
	mesh.box("masonry", Vector3(x, y + 0.34, z), Vector3(0.42, 0.08, 0.26) * Vector3(s, 1, s), Basis(), Color.WHITE, "block_top")
	mesh.box("carved", Vector3(x, y + 0.42 + 0.9 * s, z) , Vector3(0.34 * s, 0.9 * s, 0.13 * s), b, Color.WHITE, "block_top")
	mesh.box("masonry", Vector3(x, y + 0.42 + 1.85 * s, z), Vector3(0.4 * s, 0.08, 0.18 * s), b, Color.WHITE, "block_top")


func _steles() -> void:
	_stele(7.6, 4.6, 1.0)
	_stele(24.4, 4.6, 1.0, 0.06)
	_stele(4.5, 9.4, 0.6, -0.1)
	_stele(26.5, 8.6, 0.6)
	_stele(3.6, 19.6, 0.7, 0.08)
	_stele(28.4, 20.4, 0.75)
	_stele(11.4, 21.5, 0.55, -0.15)


# ── 감시탑 폐허(바위벽 위) ─────────────────────────
func _towers() -> void:
	for t in [[3.6, 1.2, 3.6], [28.4, 1.4, 2.8]]:
		var x: float = t[0]
		var z: float = t[1]
		var hgt: float = t[2]
		var y := 12.0
		mesh.box("masonry", Vector3(x, y + 0.2, z), Vector3(1.25, 0.2, 1.05), Basis(), Color.WHITE, "block_top")
		# 무너진 윗단: 모서리 기둥 높이 다르게
		for q in [[-1, -1, 1.0], [1, -1, 0.75], [1, 1, 0.55], [-1, 1, 0.9]]:
			var hq: float = hgt * q[2]
			mesh.box("masonry", Vector3(x + q[0] * 0.62, y + 0.4 + hq * 0.5, z + q[1] * 0.5), Vector3(0.5, hq * 0.5, 0.42), Basis(), Color.WHITE, "block_top")
		mesh.box("masonry", Vector3(x, y + 0.4 + hgt * 0.27, z), Vector3(1.05, hgt * 0.27, 0.9), Basis(), Color.WHITE, "block_top")
		# 창(남쪽 면)
		_recess(x - 0.2, x + 0.2, y + 1.1, y + 1.6, z + 0.93)
		_rubble(Vector3(x + 1.4, y, z + 1.1), 5, 0.5)


# ── 부서진 기둥·무너진 벽 ──────────────────────────
func _ruins() -> void:
	_column(10.6, gy(10.6, 8.6), 8.6, 2.2, 0.22, true)
	_column(21.4, gy(21.4, 8.6), 8.6, 1.5, 0.22, true)
	_column(9.4, gy(9.4, 18.4), 18.4, 1.2, 0.2, true)
	# 쓰러진 기둥 조각
	for p in [Vector3(9.9, 0, 17.4), Vector3(22.6, 0, 17.9), Vector3(4.4, 0, 12.4)]:
		var y := gy(p.x, p.z)
		mesh.box("carved", Vector3(p.x, y + 0.2, p.z), Vector3(0.55, 0.2, 0.2), Basis(Vector3.UP, rnd.randf_range(-0.5, 0.5)), Color.WHITE, "carved")
	# 무너진 낮은 벽(서쪽·동쪽 단)
	for w in [[3.2, 12.2, 2.4, 0.0], [27.0, 15.0, 2.0, 0.3], [5.4, 21.3, 2.8, 0.0], [25.2, 21.6, 3.0, 0.0]]:
		var x0: float = w[0]
		var z0: float = w[1]
		var y := gy(x0, z0)
		var n := int(w[2] / 0.5)
		for i in n:
			var hh := rnd.randf_range(0.25, 0.75) if rnd.randf() > 0.2 else 0.15
			mesh.box("masonry", Vector3(x0 + i * 0.5 + 0.25, y + hh * 0.5, z0), Vector3(0.24, hh * 0.5, 0.2), Basis(Vector3.UP, w[3]), Color.WHITE, "block_top")
		_rubble(Vector3(x0 + w[2] * 0.5, y, z0 + 0.5), 4, w[2] * 0.4)


# ── 나무·덤불·고사리 ───────────────────────────────
func _canopy(key: String, c: Vector3, r: Vector3, n: int, tuft: float, seed_v: int) -> void:
	var rr := RandomNumberGenerator.new()
	rr.seed = seed_v
	for i in n:
		var yv := 1.0 - 2.0 * (i + 0.5) / n
		var rad := sqrt(1.0 - yv * yv)
		var th := i * 2.39996 + rr.randf_range(-0.3, 0.3)
		var d := Vector3(cos(th) * rad, yv, sin(th) * rad)
		var k := rr.randf_range(0.7, 1.0)
		var p := c + Vector3(d.x * r.x, d.y * r.y, d.z * r.z) * k
		var nrm := (d + Vector3(0, 0.3, 0)).normalized()
		var sz := tuft * rr.randf_range(0.85, 1.15)
		mesh.card(key, p, cam_right * sz, cam_up * sz, cam_face, nrm, Color.WHITE.darkened(0.2 * (1.0 - k)))


func _tree(x: float, z: float, s: float, leaf: String) -> void:
	var y := gy(x, z)
	mesh.cyl("bark", Vector3(x, y - 0.1, z), 0.14 * s, 1.6 * s, 6, 0.6)
	var c := Vector3(x, y + 1.9 * s, z)
	_canopy(leaf, c, Vector3(1.0, 0.8, 1.0) * s, 18, 0.55 * s, int(x * 31 + z * 7))
	_canopy(leaf, c + Vector3(0.1, 0.5, 0.05) * s, Vector3(0.6, 0.45, 0.6) * s, 8, 0.48 * s, int(x * 17 + z * 3))


func _bush(x: float, z: float, s: float, leaf: String) -> void:
	_canopy(leaf, Vector3(x, gy(x, z) + 0.28 * s, z), Vector3(0.45, 0.28, 0.4) * s, 6, 0.36 * s, int(x * 13 + z * 29))


func _fern(x: float, z: float, s := 1.0) -> void:
	var y := gy(x, z)
	mesh.card("fern", Vector3(x, y + 0.3 * s, z), cam_right * 0.42 * s, Vector3.UP * 0.32 * s + cam_up * 0.05, cam_face, Vector3(0, 1, 0.3).normalized())


func _vegetation() -> void:
	for t in [[6.6, 1.4, 1.2, "leaves_red"], [9.0, 0.8, 0.9, "leaves_red"], [24.0, 1.6, 1.25, "leaves_red"], [1.2, 7.0, 1.0, "leaves_red"],
			[30.6, 10.0, 1.1, "leaves_red"], [3.0, 5.4, 1.0, "leaves_green"], [28.6, 4.8, 1.05, "leaves_green"], [1.4, 13.5, 0.9, "leaves_green"],
			[29.8, 17.6, 1.0, "leaves_red"], [2.0, 21.4, 1.2, "leaves_green"], [30.0, 22.4, 1.0, "leaves_red"], [20.6, 0.8, 0.85, "leaves_green"]]:
		_tree(t[0], t[1], t[2], t[3])
	var r2 := RandomNumberGenerator.new()
	r2.seed = 99
	for z in M.H:
		for x in M.W:
			var hh := M.h(x, z)
			var m: String = M.mat(x, z)
			if m == "w" or M.STAIRS.has(Vector2i(x, z)) or hh <= 1:
				continue
			if z >= 10 and z <= 12 and x >= 7 and x <= 25:
				continue
			if not m in ["g", "G", "m", "r"]:
				continue
			var roll := r2.randf()
			var px := x + r2.randf_range(0.2, 0.8)
			var pz := z + r2.randf_range(0.2, 0.8)
			if roll < 0.12:
				_fern(px, pz, r2.randf_range(0.8, 1.2))
			elif roll < 0.2:
				_bush(px, pz, r2.randf_range(0.8, 1.2), "leaves_dark" if r2.randf() < 0.6 else "leaves_red")


func _actors() -> void:
	actors.append(["party", 0, 0, Vector3(9.2, 4.0, 11.5)])
	actors.append(["party", 1, 0, Vector3(10.1, 4.0, 11.3)])
	actors.append(["party", 2, 0, Vector3(8.4, 4.0, 11.7)])
	actors.append(["party", 3, 0, Vector3(11.0, 4.0, 11.6)])
	actors.append(["mon", 0, 0, Vector3(16.2, 1.3, 16.4)])
	actors.append(["mon", 1, 0, Vector3(18.0, 1.3, 16.6)])
