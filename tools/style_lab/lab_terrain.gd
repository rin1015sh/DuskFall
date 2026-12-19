extends RefCounted
## 스타일 실험실 지형 — 칸 높이를 '실제 3D 덩어리'로 세운다(담요처럼 덮은 그물이 아니라 면이 꺾이는 단).
## · 윗면: 칸마다 3×3 조각, 모든 점을 같은 잡음장으로 옆으로 흔들어 칸 경계·절벽 선이 곧게 보이지 않게(이웃이 같은 점을 쓰므로 틈 없음).
## · 자연 절벽: 높이 차만큼 세운 면 — 안쪽 점은 바깥으로 부풀려 바위 덩이·지층 턱, 맨 위는 풀 턱이 살짝 튀어나옴.
## · 석축 절벽: 한 장 한 장 상자로 쌓은 돌(줄눈은 뒤 판의 그늘색), 맨 위 갓돌.
## · 계단: 단마다 상자(디딤면 밝고 챌면 어두움), 옆 칸이 낮으면 옆면까지 세움.

const M = preload("res://tools/style_lab/lab_map.gd")
const S := 3
const AMP := 0.2

var mesh  # lab_mesh.gd
var nx := FastNoiseLite.new()
var nz := FastNoiseLite.new()
var nb := FastNoiseLite.new()
var cam_pitch := deg_to_rad(51.3)
var grass_cards := false


func _init(m) -> void:
	mesh = m
	nx.seed = 11; nx.frequency = 0.45
	nz.seed = 23; nz.frequency = 0.45
	nb.seed = 37; nb.frequency = 0.9


func is_stair(x: int, z: int) -> bool:
	return M.STAIRS.has(Vector2i(x, z))


func stair_low(x: int, z: int) -> int:
	var d: String = M.STAIRS[Vector2i(x, z)]
	var o := _dir_low(d)
	return M.h(x + o.x, z + o.y)


static func _dir_low(d: String) -> Vector2i:
	match d:
		"^": return Vector2i(0, 1)
		"v": return Vector2i(0, -1)
		"<": return Vector2i(1, 0)
		_: return Vector2i(-1, 0)


## 다른 칸이 보는 이 칸의 '바닥 높이'(계단이면 낮은 끝)
func floor_h(x: int, z: int) -> int:
	if is_stair(x, z):
		return stair_low(x, z)
	return M.h(x, z)


## 이 점을 감싸는 칸 중 석축·계단이 있으면 흔들지 않는다(곧은 돌 선)
func _rigid(p: Vector3) -> bool:
	var fx := p.x
	var fz := p.z
	for cx in [floori(fx - 0.001), floori(fx + 0.001)]:
		for cz in [floori(fz - 0.001), floori(fz + 0.001)]:
			if M.cliff(cx, cz) == "m" or is_stair(cx, cz):
				return true
	return false


func disp(p: Vector3) -> Vector3:
	if _rigid(p):
		return p
	var k := 1.0 + 0.4 * sin(p.y * 2.1)  # 높이마다 다른 흔들림 → 지층 턱
	return p + Vector3(nx.get_noise_3d(p.x, p.y * 0.7, p.z), 0, nz.get_noise_3d(p.x, p.y * 0.7, p.z)) * AMP * k


const TOP_KEY := {"g": "grass", "G": "grass_b", "d": "dirt", "c": "cobble", "s": "slab", "b": "brick_top", "w": "bed"}


## 윗면 점의 접촉 그늘(높은 이웃 절벽 밑은 어둡게)
func _ao(x: int, z: int, px: float, pz: float) -> float:
	var hc := M.h(x, z)
	var ao := 1.0
	var dirs := [[Vector2i(-1, 0), px - x], [Vector2i(1, 0), x + 1 - px], [Vector2i(0, -1), pz - z], [Vector2i(0, 1), z + 1 - pz]]
	for d in dirs:
		var o: Vector2i = d[0]
		if floor_h(x + o.x, z + o.y) > hc:
			ao *= 1.0 - 0.45 * max(0.0, 1.0 - float(d[1]) / 0.7)
	return ao


func build() -> void:
	for z in M.H:
		for x in M.W:
			if is_stair(x, z):
				_stair(x, z)
			else:
				_top(x, z)
			_faces(x, z)


func _grass_nb(x: int, z: int) -> Array:
	## 같은 높이의 풀 이웃 방향(섞일 가장자리)
	var out := []
	var hc := M.h(x, z)
	for o in [Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]:
		if M.mat(x + o.x, z + o.y) in ["g", "G"] and floor_h(x + o.x, z + o.y) == hc:
			out.append(o)
	return out


func _top(x: int, z: int) -> void:
	var hc := float(M.h(x, z))
	var key: String = TOP_KEY.get(M.mat(x, z), "grass")
	var gnb := []
	if not key in ["grass", "grass_b", "bed", "brick_top"]:
		gnb = _grass_nb(x, z)
	if not gnb.is_empty():
		_top_quads(x, z, hc - 0.004, "grass", [])
		key = key + "_blend"
	_top_quads(x, z, hc, key, gnb)
	if grass_cards and key in ["grass", "grass_b"]:
		_grass_cards(x, z, hc)


## 반실사: 풀 칸에 카메라를 보는 풀 덤불 판(잎 끝이 위로 — 땅이 평평한 판으로 안 보이게)
func _grass_cards(x: int, z: int, hc: float) -> void:
	var rr := RandomNumberGenerator.new()
	rr.seed = hash(Vector2i(x, z)) + 99
	var up := Vector3(0, 1, 0)
	var face := Vector3(0, sin(cam_pitch), cos(cam_pitch))
	for k in rr.randi_range(3, 7):
		var b := Vector3(x + rr.randf_range(0.08, 0.92), hc, z + rr.randf_range(0.08, 0.92))
		var p := disp(b)
		var sz := rr.randf_range(0.14, 0.26)
		var tint := Color.WHITE.darkened(rr.randf_range(0.0, 0.25)) * _ao(x, z, b.x, b.z)
		tint.a = 1.0
		mesh.card("grass_card", p + Vector3(0, sz, 0), Vector3.RIGHT * sz * 1.3, up * sz, face, Vector3(0.0, 1.0, 0.25).normalized(), tint)


func _top_quads(x: int, z: int, hc: float, key: String, gnb: Array) -> void:
	var pts := []
	var cols := []
	for j in S + 1:
		var row := []
		var crow := []
		for i in S + 1:
			var b := Vector3(x + float(i) / S, hc, z + float(j) / S)
			row.append(disp(b))
			var a := _ao(x, z, b.x, b.z)
			var al := 1.0
			for o in gnb:
				if (o.x == -1 and i == 0) or (o.x == 1 and i == S) or (o.y == -1 and j == 0) or (o.y == 1 and j == S):
					al = 0.0
			crow.append(Color(a, a, a, al))
		pts.append(row)
		cols.append(crow)
	for j in S:
		for i in S:
			mesh.quad(key, pts[j][i], pts[j][i + 1], pts[j + 1][i + 1], pts[j + 1][i], Vector3.UP,
				[Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [cols[j][i], cols[j][i + 1], cols[j + 1][i + 1], cols[j + 1][i]])


## 이 칸 둘레 네 면: 이웃이 낮으면 세운다
func _faces(x: int, z: int) -> void:
	var top := floor_h(x, z)
	var edges := [
		[Vector2i(0, -1), Vector3(x, 0, z), Vector3(x + 1, 0, z), Vector3(0, 0, -1)],
		[Vector2i(1, 0), Vector3(x + 1, 0, z), Vector3(x + 1, 0, z + 1), Vector3(1, 0, 0)],
		[Vector2i(0, 1), Vector3(x + 1, 0, z + 1), Vector3(x, 0, z + 1), Vector3(0, 0, 1)],
		[Vector2i(-1, 0), Vector3(x, 0, z + 1), Vector3(x, 0, z), Vector3(-1, 0, 0)],
	]
	for e in edges:
		var o: Vector2i = e[0]
		var nh := floor_h(x + o.x, z + o.y)
		if is_stair(x + o.x, z + o.y):
			nh = mini(nh, M.h(x + o.x, z + o.y))
		if nh >= top:
			continue
		if M.cliff(x, z) == "m" or is_stair(x, z):
			_masonry(x, z, e[1], e[2], e[3], float(nh), float(top), o)
		else:
			_rock(x, z, e[1], e[2], e[3], float(nh), float(top))


func _rock(x: int, z: int, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float) -> void:
	var key := "rock_warm" if M.cliff(x, z) == "k" else "rock"
	var lip_key: String = TOP_KEY.get(M.mat(x, z), "grass")
	var grassy := lip_key in ["grass", "grass_b"]
	var ys := []
	var y := y0
	while y < y1 - 0.3:
		ys.append(y)
		y += 0.5
	if y1 - y0 > 0.6:
		ys.append(y1 - 0.22)
	ys.append(y1)
	var grid := []
	for yi in ys.size():
		var row := []
		for i in S + 1:
			var t := float(i) / S
			var b := c0.lerp(c1, t)
			b.y = ys[yi]
			var p := disp(b)
			var edge_row: bool = yi == 0 or yi == ys.size() - 1
			if i > 0 and i < S and not edge_row:
				var bul := 0.09 + 0.12 * nb.get_noise_3dv(b)
				if yi == ys.size() - 2 and y1 - y0 > 0.6:
					bul += 0.07  # 풀 턱
				p += n * bul
			row.append(p)
		grid.append(row)
	# 튀어나온 바위 덩이(줄무늬처럼 보이지 않게 면을 깨뜨림)
	if y1 - y0 >= 1.5 and M.mat(x, z) != "w":
		var rr := RandomNumberGenerator.new()
		rr.seed = hash(Vector3i(x, z, int(n.x * 3 + n.z)))
		for k in rr.randi_range(0, 2):
			var b := c0.lerp(c1, rr.randf_range(0.2, 0.8))
			b.y = rr.randf_range(y0 + 0.2, y1 - 0.7)
			var sz := rr.randf_range(0.22, 0.42)
			mesh.blob(key, disp(b) + n * (0.12 + sz * 0.3), Vector3(sz * 1.2, sz * 0.8, sz), rr.randi(), 0.3, 4, 7, Color(1.25, 1.25, 1.25))
	for yi in ys.size() - 1:
		var is_lip: bool = grassy and yi == ys.size() - 2 and y1 - y0 > 0.6
		var k := lip_key if is_lip else key
		for i in S:
			var a: Vector3 = grid[yi][i]
			var b: Vector3 = grid[yi][i + 1]
			var c: Vector3 = grid[yi + 1][i + 1]
			var d: Vector3 = grid[yi + 1][i]
			# 아래로 갈수록 어둡게(골 그늘)
			var f0 := clampf((float(ys[yi]) - y0) / maxf(1.0, y1 - y0), 0.0, 1.0)
			var f1 := clampf((float(ys[yi + 1]) - y0) / maxf(1.0, y1 - y0), 0.0, 1.0)
			var c0c := Color.WHITE.darkened(0.42 * (1.0 - f0))
			var c1c := Color.WHITE.darkened(0.42 * (1.0 - f1))
			mesh.quad(k, a, b, c, d, n, [Vector2.ZERO, Vector2.ZERO, Vector2.ZERO, Vector2.ZERO], [c0c, c0c, c1c, c1c])


func _masonry(x: int, z: int, c0: Vector3, c1: Vector3, n: Vector3, y0: float, y1: float, o: Vector2i) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = hash(Vector3i(x, z, o.x * 3 + o.y))
	# 뒤 판(줄눈 그늘)
	var mortar := Color(0.35, 0.33, 0.42)
	mesh.quad("brick", Vector3(c0.x, y0, c0.z), Vector3(c1.x, y0, c1.z), Vector3(c1.x, y1, c1.z), Vector3(c0.x, y1, c0.z), n,
		[Vector2(0.5, 0.5), Vector2(0.5, 0.5), Vector2(0.5, 0.5), Vector2(0.5, 0.5)], [mortar, mortar, mortar, mortar])
	var along := (c1 - c0).normalized()
	var bas := Basis(along, Vector3.UP, n)
	var y := y1
	var row := 0
	var rh := 0.5
	while y > y0 + 0.01:
		var yb := maxf(y0, y - rh)
		var t := 0.0 if row % 2 == 0 else -0.25
		while t < 1.0:
			var wdt := rnd.randf_range(0.6, 1.0)
			var t0 := maxf(0.0, t)
			var t1 := minf(1.0, t + wdt)
			if t1 - t0 > 0.08:
				var pro := rnd.randf_range(0.0, 0.03)
				var ctr := c0.lerp(c1, (t0 + t1) * 0.5) + n * (pro * 0.5 + 0.03)
				ctr.y = (y + yb) * 0.5
				var shade := Color.WHITE.darkened(rnd.randf_range(0.0, 0.18) + 0.3 * (1.0 - (y - y0) / maxf(1.0, y1 - y0)))
				mesh.box("brick", ctr, Vector3((t1 - t0) * 0.5 - 0.018, (y - yb) * 0.5 - 0.018, 0.06 + pro * 0.5), bas, shade)
			t += wdt
		y = yb
		row += 1
	# 갓돌
	if not is_stair(x, z) and y1 - y0 >= 0.9:
		var t := 0.0
		while t < 1.0:
			var wdt := rnd.randf_range(0.45, 0.7)
			var t1 := minf(1.0, t + wdt)
			var ctr := c0.lerp(c1, (t + t1) * 0.5) - n * 0.12
			ctr.y = y1 + 0.05
			mesh.box("brick", ctr, Vector3((t1 - t) * 0.5 - 0.015, 0.06, 0.2), bas, Color.WHITE, "brick_top")
			if rnd.randf() < 0.3:
				var up := Vector3(0, cos(cam_pitch), -sin(cam_pitch))
				var face := Vector3(0, sin(cam_pitch), cos(cam_pitch))
				for k in rnd.randi_range(2, 4):
					var p := ctr + n * 0.2 + along * rnd.randf_range(-0.3, 0.3) + Vector3(0, -k * 0.16 + 0.05, 0)
					mesh.card("tuft", p, Vector3.RIGHT * 0.2, up * 0.2, face, (n + Vector3(0, 0.6, 0)).normalized())
			t = t1


func _stair(x: int, z: int) -> void:
	var d: String = M.STAIRS[Vector2i(x, z)]
	var o := _dir_low(d)
	var lo := float(stair_low(x, z))
	var hi := float(M.h(x, z))
	var n := int(round((hi - lo) * 3.0))
	var low_dir := Vector3(o.x, 0, o.y)  # 낮은 쪽
	var side := Vector3(-low_dir.z, 0, low_dir.x)
	var ctr := Vector3(x + 0.5, 0, z + 0.5)
	var bas := Basis(side, Vector3.UP, low_dir)
	for k in n:
		var ytop := lo + (hi - lo) * float(k + 1) / n
		var s0 := float(k) / n  # 낮은 끝에서 잰 거리(0~1)
		# 단 k: 낮은 끝(0.5)에서 s0만큼 들어간 곳부터 높은 끝(-0.5)까지 채운 덩어리
		var near := 0.5 - s0
		var far := -0.5
		var mid := ctr + low_dir * ((near + far) * 0.5)
		mid.y = (ytop + lo) * 0.5 if k == 0 else (ytop + ytop - (hi - lo) / n) * 0.5
		var hgt := (ytop - lo) if k == 0 else (hi - lo) / n
		var shade := Color.WHITE.darkened(0.06 * (n - k) / n)
		mesh.box("brick", mid, Vector3(0.5, hgt * 0.5, (near - far) * 0.5), bas, shade, "brick_top")
