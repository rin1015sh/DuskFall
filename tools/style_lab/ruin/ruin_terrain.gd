extends RefCounted
## 유적 실험실 지형 — 칸 높이 맵(ruin_map.gd)을 실제 3D 그물로.
## 윗면: 칸을 3×3으로 나눠 공유 잡음으로 흔듦(칸 선이 곧지 않게) + 높은 이웃 밑 그늘(정점 색) + 다른 재질 이웃 쪽 가장자리 알파(풀 밑깔개와 덩이 모양으로 섞임).
## 절벽: n = 쪼개진 바위 기둥(세로 판 2~3개, 앞뒤 들쭉·윗 모서리 깎아 빛 받는 1도트 띠·중간 턱에 이끼), m = 크게 다듬은 돌 쌓기 + 갓돌.

const M = preload("res://tools/style_lab/ruin/ruin_map.gd")
const S := 3
const AMP := 0.18

var mesh
var nx := FastNoiseLite.new()
var nz := FastNoiseLite.new()
var cam_face := Vector3(0, 0.78, 0.62)
var cam_up := Vector3(0, 0.62, -0.78)

const TOP_KEY := {"g": "grass", "G": "grass_dry", "d": "dirt", "c": "cobble", "s": "flag", "m": "moss", "r": "rock_top", "w": "sand"}


func _init(m) -> void:
	mesh = m
	nx.seed = 7
	nz.seed = 19
	nx.frequency = 0.9
	nz.frequency = 0.9


func is_stair(x: int, z: int) -> bool:
	return M.STAIRS.has(Vector2i(x, z))


func _dir_low(d: String) -> Vector2i:
	return {"^": Vector2i(0, 1), "v": Vector2i(0, -1), "<": Vector2i(1, 0), ">": Vector2i(-1, 0)}[d]


func floor_h(x: int, z: int) -> int:
	if is_stair(x, z):
		return M.h(x + _dir_low(M.STAIRS[Vector2i(x, z)]).x, z + _dir_low(M.STAIRS[Vector2i(x, z)]).y)
	return M.h(x, z)


func _rigid(p: Vector3) -> bool:
	# 점이 닿은 칸(격자선 위면 양쪽 칸 모두) 중 쌓은 돌·계단이 있으면 흔들지 않는다
	var xs := [int(floor(p.x))]
	var zs := [int(floor(p.z))]
	if absf(p.x - round(p.x)) < 0.01:
		xs = [int(round(p.x)) - 1, int(round(p.x))]
	if absf(p.z - round(p.z)) < 0.01:
		zs = [int(round(p.z)) - 1, int(round(p.z))]
	for cz in zs:
		for cx in xs:
			if M.cliff(cx, cz) == "m" or is_stair(cx, cz):
				return true
	return false


func disp(p: Vector3) -> Vector3:
	if _rigid(p):
		return p
	return p + _round_corner(p) + Vector3(nx.get_noise_2d(p.x, p.z), 0, nz.get_noise_2d(p.x, p.z)) * AMP


func _round_corner(p: Vector3) -> Vector3:
	## 격자 꼭짓점 둘레 네 칸 중 가장 높은 칸이 하나면(볼록 모서리) 그 칸 안쪽으로, 셋이면(오목) 낮은 칸 쪽으로 당겨 모서리를 깎는다
	if absf(p.x - round(p.x)) > 0.01 or absf(p.z - round(p.z)) > 0.01:
		return Vector3.ZERO
	var gx := int(round(p.x))
	var gz := int(round(p.z))
	var cells := [Vector2i(gx - 1, gz - 1), Vector2i(gx, gz - 1), Vector2i(gx - 1, gz), Vector2i(gx, gz)]
	var hs := []
	var top := -99
	for c in cells:
		var hh := floor_h(c.x, c.y)
		hs.append(hh)
		top = maxi(top, hh)
	var hi := []
	var lo := []
	for i in 4:
		if hs[i] == top:
			hi.append(i)
		else:
			lo.append(i)
	var dirs := [Vector3(-1, 0, -1), Vector3(1, 0, -1), Vector3(-1, 0, 1), Vector3(1, 0, 1)]
	if hi.size() == 1:
		return dirs[hi[0]] * 0.3
	if hi.size() == 3:
		return dirs[lo[0]] * 0.3
	return Vector3.ZERO


func build() -> void:
	for z in M.H:
		for x in M.W:
			if is_stair(x, z):
				_stair(x, z)
			_top(x, z)
			_faces(x, z)


# ── 윗면 ───────────────────────────────────────────
func _ao(x: int, z: int, px: float, pz: float) -> float:
	var hc := floor_h(x, z)
	var dark := 0.0
	for dz in range(-1, 2):
		for dx in range(-1, 2):
			var nh := M.h(x + dx, z + dz)
			if nh <= hc:
				continue
			var rx := clampf(px, x + dx, x + dx + 1)
			var rz := clampf(pz, z + dz, z + dz + 1)
			var d := Vector2(px - rx, pz - rz).length()
			dark = maxf(dark, clampf(1.0 - d / 0.9, 0.0, 1.0) * minf(1.0, (nh - hc) * 0.35))
	return 1.0 - 0.5 * dark


func _top(x: int, z: int) -> void:
	var m: String = M.mat(x, z)
	var hc := float(floor_h(x, z))
	if is_stair(x, z):
		return
	var key: String = TOP_KEY.get(m, "grass")
	# 다른 재질 이웃(같은 높이) 쪽 가장자리
	var fade := [false, false, false, false]  # -x +x -z +z
	var any := false
	if m != "g" and m != "w":
		var os := [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]
		for i in 4:
			var o: Vector2i = os[i]
			if floor_h(x + o.x, z + o.y) == int(hc) and M.mat(x + o.x, z + o.y) != m and M.mat(x + o.x, z + o.y) != "w" and not is_stair(x + o.x, z + o.y):
				fade[i] = true
				any = true
	if any:
		_top_quads(x, z, hc - 0.005, "grass", [false, false, false, false])
	_top_quads(x, z, hc, key + ("_blend" if any else ""), fade)


func _top_quads(x: int, z: int, hc: float, key: String, fade: Array) -> void:
	var pts := []
	for j in S + 1:
		var row := []
		for i in S + 1:
			var p := disp(Vector3(x + float(i) / S, hc, z + float(j) / S))
			var a := 1.0
			if fade[0] and i == 0: a = 0.0
			if fade[1] and i == S: a = 0.0
			if fade[2] and j == 0: a = 0.0
			if fade[3] and j == S: a = 0.0
			var ao := _ao(x, z, x + float(i) / S, z + float(j) / S)
			row.append([p, Color(ao, ao, ao, a)])
		pts.append(row)
	for j in S:
		for i in S:
			var a: Array = pts[j][i]
			var b: Array = pts[j][i + 1]
			var c: Array = pts[j + 1][i + 1]
			var d: Array = pts[j + 1][i]
			mesh.quad(key, a[0], b[0], c[0], d[0], Vector3.UP, [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [a[1], b[1], c[1], d[1]])


# ── 옆면 ───────────────────────────────────────────
func _faces(x: int, z: int) -> void:
	var top := M.h(x, z)
	var edges := [
		[Vector2i(0, -1), Vector3(x + 1, 0, z), Vector3(x, 0, z), Vector3(0, 0, -1)],
		[Vector2i(1, 0), Vector3(x + 1, 0, z + 1), Vector3(x + 1, 0, z), Vector3(1, 0, 0)],
		[Vector2i(0, 1), Vector3(x, 0, z + 1), Vector3(x + 1, 0, z + 1), Vector3(0, 0, 1)],
		[Vector2i(-1, 0), Vector3(x, 0, z), Vector3(x, 0, z + 1), Vector3(-1, 0, 0)],
	]
	if is_stair(x, z):
		top = floor_h(x, z)
	for e in edges:
		var o: Vector2i = e[0]
		var nh := M.h(x + o.x, z + o.y)
		if is_stair(x + o.x, z + o.y):
			nh = mini(nh, floor_h(x + o.x, z + o.y))
		if nh >= top:
			continue
		if M.cliff(x, z) == "m" or is_stair(x, z):
			_masonry(x, z, e[1], e[2], e[3], float(nh), float(top), o)
		else:
			_rock(x, z, e[1], e[2], e[3], float(nh), float(top), o)


func _shade(y: float, y0: float, y1: float) -> Color:
	# 아래로 갈수록 어둡게(골 그늘)
	var f := clampf((y - y0) / maxf(1.5, y1 - y0), 0.0, 1.0)
	return Color.WHITE.darkened(0.45 * (1.0 - f))


func _rock(x: int, z: int, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(x, z, o.x * 3 + o.y))
	var along := (c1 - c0).normalized()
	var top_key: String = TOP_KEY.get(M.mat(x, z), "grass")
	var ledge_key := "moss" if rnd.randf() < 0.6 else "rock_top"
	# 뒤 판(틈 그늘)
	var p0 := disp(Vector3(c0.x, y1, c0.z))
	var p1 := disp(Vector3(c1.x, y1, c1.z))
	var dk := Color(0.32, 0.32, 0.34)
	mesh.quad("rock", Vector3(p0.x, y0, p0.z) - n * 0.04, Vector3(p1.x, y0, p1.z) - n * 0.04, Vector3(p1.x, y1, p1.z) - n * 0.04, Vector3(p0.x, y1, p0.z) - n * 0.04, n,
		[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [dk, dk, dk, dk])
	# 세로 판 나누기
	var cuts := [0.0]
	var t := 0.0
	while true:
		t += rnd.randf_range(0.3, 0.55)
		if t > 0.85:
			break
		cuts.append(t)
	cuts.append(1.0)
	for ci in cuts.size() - 1:
		var t0: float = cuts[ci] + 0.015
		var t1: float = cuts[ci + 1] - 0.015
		var a := p0.lerp(p1, t0)
		var b := p0.lerp(p1, t1)
		var pro := rnd.randf_range(0.02, 0.17)
		var drop := 0.0
		if y1 - y0 > 1.5 and rnd.randf() < 0.45:
			drop = rnd.randf_range(0.25, minf(0.9, (y1 - y0) * 0.3))
		var ytop := y1 - drop
		# 세로 마디(위에서 아래로)
		var ys := [ytop]
		var y := ytop
		while y - y0 > 1.3:
			y -= rnd.randf_range(0.7, 1.4)
			ys.append(y)
		ys.append(y0)
		for si in ys.size() - 1:
			var yt: float = ys[si]
			var yb: float = ys[si + 1]
			var pr := pro + rnd.randf_range(-0.05, 0.05) if si > 0 else pro
			pr = maxf(0.01, pr)
			var bev := minf(0.09, (yt - yb) * 0.2)
			var fa := a + n * pr
			var fb := b + n * pr
			var ct := _shade(yt, y0, y1)
			var cb := _shade(yb, y0, y1)
			# 앞면
			mesh.quad("rock", Vector3(fa.x, yb, fa.z), Vector3(fb.x, yb, fb.z), Vector3(fb.x, yt - bev, fb.z), Vector3(fa.x, yt - bev, fa.z), n,
				[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [cb, cb, ct, ct])
			# 깎은 윗 모서리(위를 보는 비스듬한 면 — 빛 띠)
			var ba := a + n * maxf(0.0, pr - bev)
			var bb := b + n * maxf(0.0, pr - bev)
			var hi := ct.lightened(0.15)
			mesh.quad("rock", Vector3(fa.x, yt - bev, fa.z), Vector3(fb.x, yt - bev, fb.z), Vector3(bb.x, yt, bb.z), Vector3(ba.x, yt, ba.z), (n + Vector3.UP).normalized(),
				[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [hi, hi, hi, hi])
			# 옆면(판 사이 틈 그늘)
			for side in [[a, fa, -along], [b, fb, along]]:
				var q0: Vector3 = side[0]
				var q1: Vector3 = side[1]
				var sc := cb.darkened(0.25)
				mesh.quad("rock", Vector3(q0.x, yb, q0.z), Vector3(q1.x, yb, q1.z), Vector3(q1.x, yt - bev, q1.z), Vector3(q0.x, yt - bev, q0.z), side[2],
					[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [sc, sc, ct.darkened(0.25), ct.darkened(0.25)])
			# 마디 턱 윗면
			if si == 0 and drop > 0.0:
				var lc := Color.WHITE
				mesh.quad(ledge_key, Vector3(a.x, yt, a.z) - n * 0.04, Vector3(b.x, yt, b.z) - n * 0.04, Vector3(bb.x, yt, bb.z), Vector3(ba.x, yt, ba.z), Vector3.UP,
					[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [lc, lc, lc, lc])
	# 풀 턱: 윗면 재질이 풀이면 테두리를 살짝 내밀어 덮음
	if top_key in ["grass", "grass_dry", "moss"]:
		var lip := 0.12
		var la := p0 + n * 0.1
		var lb := p1 + n * 0.1
		var c := Color.WHITE
		mesh.quad(top_key, p0, p1, Vector3(lb.x, y1, lb.z), Vector3(la.x, y1, la.z), Vector3.UP, [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [c, c, c, c])
		var dc := Color.WHITE.darkened(0.3)
		mesh.quad(top_key, Vector3(la.x, y1, la.z), Vector3(lb.x, y1, lb.z), Vector3(lb.x, y1 - lip, lb.z), Vector3(la.x, y1 - lip, la.z), n,
			[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [c, c, dc, dc])
	# 담쟁이 늘어짐(높은 벽 몇 곳)
	if y1 - y0 >= 2.0 and rnd.randf() < 0.14:
		var tt := rnd.randf_range(0.2, 0.8)
		var hp := p0.lerp(p1, tt) + n * 0.2
		var ln := rnd.randf_range(1.0, minf(3.0, y1 - y0))
		var k := 0.0
		while k < ln:
			var pc := Vector3(hp.x, y1 - 0.25 - k, hp.z) + along * rnd.randf_range(-0.12, 0.12)
			mesh.card("ivy", pc, along * 0.42, Vector3.UP * 0.36, n, (n + Vector3.UP * 0.4).normalized())
			k += 0.42


func _masonry(x: int, z: int, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(x, z, o.x * 5 + o.y))
	var mortar := Color(0.3, 0.3, 0.32)
	mesh.quad("masonry", Vector3(c0.x, y0, c0.z), Vector3(c1.x, y0, c1.z), Vector3(c1.x, y1, c1.z), Vector3(c0.x, y1, c0.z), n,
		[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [mortar, mortar, mortar, mortar])
	var along := (c1 - c0).normalized()
	var bas := Basis(along, Vector3.UP, n)
	var y := y1
	var row := 0
	while y > y0 + 0.01:
		var rh := 0.5 if row % 3 != 2 else 0.34
		var yb := maxf(y0, y - rh)
		var t := 0.0 if row % 2 == 0 else -rnd.randf_range(0.2, 0.45)
		while t < 1.0:
			var wdt := rnd.randf_range(0.55, 1.05)
			var t0 := maxf(0.0, t)
			var t1 := minf(1.0, t + wdt)
			if t1 - t0 > 0.1 and rnd.randf() > 0.04:
				var pro := rnd.randf_range(0.0, 0.04)
				var ctr := c0.lerp(c1, (t0 + t1) * 0.5) + n * (pro * 0.5 + 0.04)
				ctr.y = (y + yb) * 0.5
				var shade := _shade(ctr.y, y0, y1).darkened(rnd.randf_range(0.0, 0.12))
				mesh.box("masonry", ctr, Vector3((t1 - t0) * 0.5 - 0.02, (y - yb) * 0.5 - 0.02, 0.05 + pro * 0.5), bas, shade, "block_top")
			t += wdt
		y = yb
		row += 1
	# 갓돌
	if not is_stair(x, z) and y1 - y0 >= 0.9:
		var t := 0.0
		while t < 1.0:
			var wdt := rnd.randf_range(0.45, 0.75)
			var t1 := minf(1.0, t + wdt)
			if rnd.randf() > 0.12:
				var ctr := c0.lerp(c1, (t + t1) * 0.5) - n * 0.1
				ctr.y = y1 + 0.06
				mesh.box("masonry", ctr, Vector3((t1 - t) * 0.5 - 0.02, 0.07, 0.2), bas, Color.WHITE, "block_top")
			t = t1
	if y1 - y0 >= 1.5 and rnd.randf() < 0.12:
		var hp := c0.lerp(c1, rnd.randf_range(0.2, 0.8)) + n * 0.15
		var k := 0.0
		var ln := rnd.randf_range(0.8, minf(2.5, y1 - y0))
		while k < ln:
			mesh.card("ivy", Vector3(hp.x, y1 - 0.2 - k, hp.z), along * 0.3, Vector3.UP * 0.3, n, (n + Vector3.UP * 0.4).normalized())
			k += 0.4


func _stair(x: int, z: int) -> void:
	var d: String = M.STAIRS[Vector2i(x, z)]
	var o := _dir_low(d)
	var lo := float(floor_h(x, z))
	var hi := float(M.h(x, z))
	var n := int(round((hi - lo) * 3.0))
	var low_dir := Vector3(o.x, 0, o.y)
	var side := Vector3(-low_dir.z, 0, low_dir.x)
	var ctr := Vector3(x + 0.5, 0, z + 0.5)
	var bas := Basis(side, Vector3.UP, low_dir)
	for k in n:
		var ytop := lo + (hi - lo) * float(k + 1) / n
		var s0 := float(k) / n
		var near := 0.5 - s0
		var far := -0.5
		var mid := ctr + low_dir * ((near + far) * 0.5)
		mid.y = (ytop + lo) * 0.5
		var shade := Color.WHITE.darkened(0.08 * (n - k) / n)
		mesh.box("masonry", mid, Vector3(0.48, (ytop - lo) * 0.5, (near - far) * 0.5), bas, shade, "block_top")
