extends RefCounted
## 스타일 실험실 소품 — 모두 실제 3D 덩어리(상자·통·잎 덩이). 이야기 단위로 무리 짓는다:
## 북쪽 고원 = 무너진 사당(아치·낮은 담·비석·화로), 서쪽 단 = 일행 야영(모닥불·천막·통나무), 협곡 = 돌 아치 다리·폭포,
## 남쪽 = 광장(우물·통·상자·가로등·집 한 채), 동쪽 = 울타리 언덕·나무 잔교, 동쪽 턱 = 고블린 망루.

const M = preload("res://tools/style_lab/lab_map.gd")

var mesh  # lab_mesh.gd
var rnd := RandomNumberGenerator.new()
var lights := []   # [위치, 색, 세기, 반지름]
var flames := []   # 불꽃 판 위치·크기
var actors := []   # [시트, 열, 행, 위치]
var shafts := []   # 빛줄기
var cam_pitch := deg_to_rad(51.3)


func _init(m) -> void:
	mesh = m
	rnd.seed = 4242


func gy(x: float, z: float) -> float:
	return float(M.h(floori(x), floori(z)))


func build() -> void:
	_shrine()
	_camp()
	_bridge()
	_square()
	_east()
	_trees()
	_rocks()


# ── 사당 ───────────────────────────────────────────
func _pillar(x: float, z: float, hgt: float, broken := false) -> void:
	var y := gy(x, z)
	mesh.box("brick", Vector3(x, y + 0.15, z), Vector3(0.45, 0.15, 0.45), Basis(), Color.WHITE, "brick_top")
	var yy := y + 0.3
	var n := int(hgt / 0.5)
	for i in n:
		var off := Vector3(rnd.randf_range(-0.03, 0.03), 0, rnd.randf_range(-0.03, 0.03))
		var w := 0.3 - (0.04 if i % 2 == 1 else 0.0)
		mesh.box("brick", Vector3(x, yy + 0.24, z) + off, Vector3(w, 0.23, w), Basis(Vector3.UP, rnd.randf_range(-0.08, 0.08)))
		yy += 0.49
	if not broken:
		mesh.box("brick", Vector3(x, yy + 0.12, z), Vector3(0.42, 0.12, 0.42), Basis(), Color.WHITE, "brick_top")


func _shrine() -> void:
	# 아치: 기둥 둘 + 부서진 인방
	_pillar(4.2, 4.4, 2.6)
	_pillar(7.2, 4.4, 2.0, true)
	var y := 6.0
	mesh.box("brick", Vector3(5.1, y + 3.12, 4.4), Vector3(1.25, 0.22, 0.36), Basis(Vector3.FORWARD, 0.04), Color.WHITE, "moss_top")
	# 떨어진 인방 조각·기둥 토막
	mesh.box("brick", Vector3(8.0, y + 0.22, 5.6), Vector3(0.7, 0.22, 0.3), Basis(Vector3.UP, 0.5) * Basis(Vector3.FORWARD, 0.12), Color.WHITE, "moss_top")
	mesh.box("brick", Vector3(8.4, y + 0.2, 4.4), Vector3(0.25, 0.2, 0.25), Basis(Vector3.UP, 0.3), Color.WHITE, "moss_top")
	mesh.cyl("brick", Vector3(11.4, y, 3.5), 0.3, 0.45, 8, 1.0, Color.WHITE)
	mesh.box("brick", Vector3(11.5, y + 0.22, 4.4), Vector3(0.6, 0.22, 0.25), Basis(Vector3.UP, 1.1), Color.WHITE, "moss_top")
	# 뒤 담(높이가 들쭉날쭉한 무너진 담)
	var x := 3.0
	while x < 9.2:
		var hgt := 0.5 + 1.2 * absf(sin(x * 1.7)) * (1.0 - (x - 3.0) / 9.0) + rnd.randf_range(0, 0.3)
		var yy := y
		while yy < y + hgt:
			var bw := rnd.randf_range(0.3, 0.5)
			mesh.box("brick", Vector3(x + bw * 0.5, yy + 0.2, 3.2), Vector3(bw * 0.5 - 0.02, 0.19, 0.22), Basis(), Color.WHITE, "brick_top")
			yy += 0.4
		x += rnd.randf_range(0.35, 0.55)
	# 비석
	for p in [Vector2(3.6, 6.3), Vector2(7.9, 6.1), Vector2(5.6, 3.7), Vector2(6.4, 6.5)]:
		var b := Basis(Vector3.UP, rnd.randf_range(-0.3, 0.3)) * Basis(Vector3.RIGHT, rnd.randf_range(-0.12, 0.1))
		mesh.box("brick", Vector3(p.x, y + 0.08, p.y), Vector3(0.38, 0.08, 0.2), b, Color.WHITE, "moss_top")
		mesh.box("brick", Vector3(p.x, y + 0.6, p.y) + b.y * 0.0, Vector3(0.27, 0.45, 0.09), b, Color.WHITE, "brick_top")
	# 화로 둘
	for p in [Vector2(3.8, 5.4), Vector2(7.6, 5.3)]:
		mesh.cyl("brick", Vector3(p.x, y, p.y), 0.14, 0.55, 6, 0.8, Color.WHITE)
		mesh.cyl("brick", Vector3(p.x, y + 0.55, p.y), 0.3, 0.2, 8, 1.2, Color.WHITE.darkened(0.2))
		_fire(Vector3(p.x, y + 0.75, p.y), 0.55, 4.5)


func _fire(p: Vector3, size: float, rad: float, col := Color(1.0, 0.62, 0.3)) -> void:
	flames.append([p, size])
	lights.append([p + Vector3(0, 0.4, 0), col, 1.0, rad])


# ── 야영 ───────────────────────────────────────────
func _camp() -> void:
	var c := Vector3(5.0, 3.0, 8.7)
	for i in 9:
		var a := TAU * i / 9
		mesh.blob("rockb", c + Vector3(cos(a) * 0.42, 0.08, sin(a) * 0.36), Vector3(0.12, 0.09, 0.1), 50 + i, 0.15, 3, 6)
	mesh.cyl("bark", c + Vector3(-0.2, 0.04, 0), 0.06, 0.45, 5, 1.0, Color.WHITE, false)
	mesh.box("bark", c + Vector3(0, 0.08, 0), Vector3(0.28, 0.05, 0.05), Basis(Vector3.UP, 0.6))
	mesh.box("bark", c + Vector3(0, 0.1, 0), Vector3(0.28, 0.05, 0.05), Basis(Vector3.UP, -0.7))
	_fire(c + Vector3(0, 0.25, 0), 0.8, 6.0, Color(1.0, 0.6, 0.28))
	# 통나무 의자
	mesh.box("bark", c + Vector3(0, 0.12, 1.1), Vector3(0.6, 0.12, 0.13), Basis(Vector3.UP, 0.08), Color.WHITE, "planks")
	# 천막(삼각 덩어리)
	var t := Vector3(1.8, 3.0, 8.2)
	var a0 := t + Vector3(-0.8, 0, -0.6)
	var a1 := t + Vector3(0.8, 0, -0.6)
	var b0 := t + Vector3(-0.8, 0, 0.7)
	var b1 := t + Vector3(0.8, 0, 0.7)
	var r0 := t + Vector3(-0.85, 1.15, 0.05)
	var r1 := t + Vector3(0.85, 1.15, 0.05)
	mesh.quad("cloth", a0, a1, r1, r0, Vector3(0, 0.4, -1))
	mesh.quad("cloth", b0, b1, r1, r0, Vector3(0, 0.4, 1))
	mesh.tri("cloth_dark", b0, r0, a0, Vector3(-1, 0, 0))
	mesh.tri("cloth_dark", b1, r1, a1, Vector3(1, 0, 0))
	# 상자·자루
	mesh.box("planks", Vector3(3.0, 3.25, 7.4), Vector3(0.25, 0.25, 0.25), Basis(Vector3.UP, 0.3))
	mesh.blob("cloth", Vector3(3.4, 3.18, 7.2), Vector3(0.17, 0.2, 0.15), 77, 0.15, 4, 6, Color.WHITE, true)
	# 일행
	actors.append(["party", 0, 0, Vector3(4.1, 3.0, 9.1)])
	actors.append(["party", 0, 1, Vector3(6.0, 3.0, 8.5)])
	actors.append(["party", 1, 2, Vector3(4.6, 3.0, 9.9)])
	actors.append(["party", 0, 3, Vector3(6.0, 3.0, 9.6)])
	# 사다리(고원 남쪽 면)
	_ladder(Vector3(1.5, 3.0, 6.12), 3.0)


func _ladder(base: Vector3, hgt: float) -> void:
	for sx in [-0.22, 0.22]:
		mesh.box("planks", base + Vector3(sx, hgt * 0.5, 0), Vector3(0.045, hgt * 0.5 + 0.1, 0.045))
	var y := 0.25
	while y < hgt:
		mesh.box("planks", base + Vector3(0, y, 0.0), Vector3(0.24, 0.03, 0.035))
		y += 0.3


# ── 다리 ───────────────────────────────────────────
func _bridge() -> void:
	var x0 := 6.9
	var x1 := 9.1
	var z0 := 9.9
	var z1 := 14.1
	var deck := 3.0
	var seg := 16
	var deck_at := func(zz: float) -> float:
		var t := clampf((zz - z0) / (z1 - z0), 0.0, 1.0)
		return lerpf(3.0, 2.0, t) + 0.35 * sin(PI * t)
	for i in seg:
		var za := lerpf(z0, z1, float(i) / seg)
		var zb := lerpf(z0, z1, float(i + 1) / seg)
		var zm := (za + zb) * 0.5
		deck = deck_at.call(zm)
		var u := 0.45 + 1.7 * pow(sin(PI * clampf((zm - 10.0) / 4.0, 0.0, 1.0)), 0.7)
		if zm < 10.0 or zm > 14.0:
			u = 0.0
		# 아치 위 벽(옆에서 보이는 면은 돌 블록 무늬 — 삼면 투영)
		mesh.box("masonry", Vector3((x0 + x1) * 0.5, (u + deck) * 0.5, zm), Vector3((x1 - x0) * 0.5, (deck - u) * 0.5, (zb - za) * 0.5 + 0.002))
		# 아치 돌(종석 줄)
		if u > 0.1:
			for sx in [x0 - 0.04, x1 + 0.04]:
				mesh.box("brick", Vector3(sx, u + 0.12, zm), Vector3(0.06, 0.16, (zb - za) * 0.5 - 0.01), Basis(Vector3.RIGHT, -(zm - 12.0) * 0.35))
	# 바닥 판석·난간
	var z := z0
	while z < z1:
		var l := rnd.randf_range(0.3, 0.5)
		deck = deck_at.call(z + l * 0.5)
		mesh.box("brick", Vector3((x0 + x1) * 0.5, deck + 0.04, z + l * 0.5), Vector3((x1 - x0) * 0.5 - 0.25, 0.04, l * 0.5 - 0.015), Basis(), Color.WHITE.darkened(rnd.randf_range(0, 0.15)), "slab_top")
		z += l
	for sx in [x0 + 0.12, x1 - 0.12]:
		var zz := z0
		while zz < z1:
			var l := rnd.randf_range(0.4, 0.6)
			var hh := 0.42 if rnd.randf() > 0.15 else 0.22
			deck = deck_at.call(zz + l * 0.5)
			mesh.box("brick", Vector3(sx, deck + hh * 0.5, zz + l * 0.5), Vector3(0.12, hh * 0.5, l * 0.5 - 0.02), Basis(), Color.WHITE, "brick_top")
			zz += l
	# 교각 받침(물속)
	for zz in [10.0, 14.0]:
		mesh.box("brick", Vector3((x0 + x1) * 0.5, 0.3, zz), Vector3((x1 - x0) * 0.5 + 0.15, 0.3, 0.35), Basis(), Color.WHITE.darkened(0.25), "moss_top")
	# 다리 끝 등불
	_lamp(Vector3(6.6, 3.0, 9.6))
	_lamp(Vector3(9.4, 2.0, 14.6))


func _lamp(p: Vector3) -> void:
	mesh.box("bark", p + Vector3(0, 0.7, 0), Vector3(0.05, 0.7, 0.05))
	mesh.box("bark", p + Vector3(0.15, 1.36, 0), Vector3(0.2, 0.03, 0.03))
	mesh.box("iron", p + Vector3(0.3, 1.2, 0), Vector3(0.08, 0.1, 0.08))
	flames.append([p + Vector3(0.3, 1.18, 0), 0.22])
	lights.append([p + Vector3(0.3, 1.2, 0), Color(1.0, 0.72, 0.4), 0.8, 4.0])


# ── 광장 ───────────────────────────────────────────
func _square() -> void:
	var y := 1.0
	# 우물
	var w := Vector3(9.5, y, 19.0)
	var n := 10
	for i in n:
		var a := TAU * i / n
		mesh.box("brick", w + Vector3(cos(a) * 0.55, 0.3, sin(a) * 0.55), Vector3(0.17, 0.3, 0.12), Basis(Vector3.UP, -a + PI * 0.5), Color.WHITE, "brick_top")
	mesh.quad("water_dark", w + Vector3(-0.45, 0.45, -0.45), w + Vector3(0.45, 0.45, -0.45), w + Vector3(0.45, 0.45, 0.45), w + Vector3(-0.45, 0.45, 0.45), Vector3.UP)
	for sx in [-0.62, 0.62]:
		mesh.box("bark", w + Vector3(sx, 0.9, 0), Vector3(0.05, 0.9, 0.05))
	mesh.box("planks", w + Vector3(0, 1.85, 0), Vector3(0.8, 0.06, 0.5), Basis(Vector3.RIGHT, 0.0), Color.WHITE, "roof")
	# 통·상자 무리
	for p in [Vector3(1.4, y, 17.5), Vector3(2.05, y, 17.35), Vector3(1.7, y, 18.15)]:
		_barrel(p)
	for p in [Vector3(13.4, y, 20.4), Vector3(14.1, y, 20.6)]:
		mesh.box("planks", p + Vector3(0, 0.28, 0), Vector3(0.28, 0.28, 0.28), Basis(Vector3.UP, rnd.randf_range(-0.2, 0.2)), Color.WHITE, "planks")
	mesh.box("planks", Vector3(13.75, y + 0.76, 20.5), Vector3(0.22, 0.2, 0.22), Basis(Vector3.UP, 0.5))
	# 노점(기둥 넷 + 줄무늬 천)
	var st := Vector3(5.5, y, 19.8)
	for c in [Vector2(-0.7, -0.45), Vector2(0.7, -0.45), Vector2(-0.7, 0.45), Vector2(0.7, 0.45)]:
		mesh.box("bark", st + Vector3(c.x, 0.65, c.y), Vector3(0.04, 0.65, 0.04))
	mesh.quad("awning", st + Vector3(-0.85, 1.45, -0.6), st + Vector3(0.85, 1.45, -0.6), st + Vector3(0.85, 1.2, 0.65), st + Vector3(-0.85, 1.2, 0.65), Vector3.UP,
		[Vector2(0, 0), Vector2(4, 0), Vector2(4, 1), Vector2(0, 1)])
	mesh.box("planks", st + Vector3(0, 0.45, 0.2), Vector3(0.75, 0.05, 0.3))
	for i in 4:
		mesh.blob("fruit", st + Vector3(-0.5 + i * 0.32, 0.55, 0.2), Vector3(0.1, 0.07, 0.1), 90 + i, 0.2, 3, 6)
	_lamp(Vector3(3.2, y, 19.5))
	_lamp(Vector3(12.2, y, 17.4))
	# 집 한 채(서남쪽 모서리 — 둘레 액자)
	var hx0 := -0.4
	var hx1 := 3.0
	var hz0 := 19.6
	var hz1 := 23.0
	var wall := 2.4
	mesh.box("plaster", Vector3((hx0 + hx1) * 0.5, y + wall * 0.5, (hz0 + hz1) * 0.5), Vector3((hx1 - hx0) * 0.5, wall * 0.5, (hz1 - hz0) * 0.5))
	for xx in [hx0 + 0.05, hx1 - 0.05, 1.3]:
		mesh.box("bark", Vector3(xx, y + wall * 0.5, hz0 - 0.03), Vector3(0.07, wall * 0.5, 0.05))
	mesh.box("bark", Vector3((hx0 + hx1) * 0.5, y + wall - 0.05, hz0 - 0.04), Vector3((hx1 - hx0) * 0.5, 0.06, 0.05))
	mesh.box("bark", Vector3((hx0 + hx1) * 0.5, y + 1.2, hz0 - 0.04), Vector3((hx1 - hx0) * 0.5, 0.05, 0.05))
	mesh.box("window", Vector3(0.6, y + 1.65, hz0 - 0.06), Vector3(0.28, 0.22, 0.03))
	mesh.box("window", Vector3(2.2, y + 1.65, hz0 - 0.06), Vector3(0.28, 0.22, 0.03))
	lights.append([Vector3(1.4, y + 1.6, hz0 - 0.6), Color(1.0, 0.7, 0.4), 0.5, 2.5])
	mesh.box("planks", Vector3(2.4, y + 0.6, hz0 - 0.05), Vector3(0.3, 0.6, 0.04))  # 문
	# 지붕(맞배)
	var rp := y + wall
	var ridge := rp + 1.4
	var mz := (hz0 + hz1) * 0.5
	mesh.quad("roof", Vector3(hx0 - 0.3, rp - 0.15, hz0 - 0.4), Vector3(hx1 + 0.3, rp - 0.15, hz0 - 0.4), Vector3(hx1 + 0.3, ridge, mz), Vector3(hx0 - 0.3, ridge, mz), Vector3(0, 1, -0.6),
		[Vector2(0, 2.2), Vector2(4, 2.2), Vector2(4, 0), Vector2(0, 0)])
	mesh.quad("roof", Vector3(hx0 - 0.3, rp - 0.15, hz1 + 0.4), Vector3(hx1 + 0.3, rp - 0.15, hz1 + 0.4), Vector3(hx1 + 0.3, ridge, mz), Vector3(hx0 - 0.3, ridge, mz), Vector3(0, 1, 0.6),
		[Vector2(0, 2.2), Vector2(4, 2.2), Vector2(4, 0), Vector2(0, 0)])
	mesh.tri("plaster", Vector3(hx1, rp, hz0), Vector3(hx1, rp, hz1), Vector3(hx1, ridge - 0.1, mz), Vector3.RIGHT)
	mesh.box("brick", Vector3(0.4, ridge + 0.1, mz - 0.3), Vector3(0.2, 0.5, 0.2), Basis(), Color.WHITE, "brick_top")  # 굴뚝


func _barrel(p: Vector3) -> void:
	mesh.cyl("barrel", p, 0.22, 0.55, 10, 1.0, Color.WHITE)
	mesh.cyl("iron", p + Vector3(0, 0.1, 0), 0.228, 0.05, 10, 1.0, Color.WHITE, false)
	mesh.cyl("iron", p + Vector3(0, 0.42, 0), 0.228, 0.05, 10, 1.0, Color.WHITE, false)


# ── 동쪽 ───────────────────────────────────────────
func _east() -> void:
	# 언덕 가장자리 울타리 — 열마다 물가 첫 언덕 칸 앞
	var prev := Vector3.INF
	for xi in range(17, 28):
		var ze := -1
		for zi in range(10, M.H):
			if M.h(xi, zi) >= 2 and M.mat(xi, zi) != "w":
				ze = zi
				break
		if ze < 0 or xi == 22:
			prev = Vector3.INF
			continue
		var y := float(M.h(xi, ze))
		var p := Vector3(xi + 0.5, y, ze + 0.22)
		mesh.box("planks", p + Vector3(0, 0.4, 0), Vector3(0.05, 0.4, 0.05), Basis(Vector3.FORWARD, rnd.randf_range(-0.08, 0.08)))
		if prev != Vector3.INF and absf(prev.y - y) < 0.1:
			var mid := (prev + p) * 0.5
			var L := prev.distance_to(p)
			var bas := Basis(Vector3.UP, -atan2(p.z - prev.z, p.x - prev.x))
			mesh.box("planks", mid + Vector3(0, 0.55, 0), Vector3(L * 0.5, 0.03, 0.025), bas)
			mesh.box("planks", mid + Vector3(0, 0.3, 0), Vector3(L * 0.5, 0.03, 0.025), bas)
		prev = p
	# 잔교
	var dy := 1.0
	var z0 := 12.4
	var xx := 21.2
	while xx < 26.6:
		var w := rnd.randf_range(0.22, 0.3)
		mesh.box("planks", Vector3(xx + w * 0.5, dy, (z0 + 14.0) * 0.5), Vector3(w * 0.5 - 0.015, 0.04, (14.0 - z0) * 0.5 + rnd.randf_range(-0.05, 0.05)), Basis(Vector3.UP, rnd.randf_range(-0.02, 0.02)))
		xx += w
	for px in [21.3, 23.3, 25.3, 26.4]:
		for pz in [z0 + 0.1, 13.9]:
			mesh.cyl("bark", Vector3(px, -0.2, pz), 0.07, dy + 0.35, 6, 1.0, Color.WHITE)
	_ladder(Vector3(22.5, 1.0, 14.08), 1.0)
	# 동쪽 턱 고블린 망루
	var t := Vector3(24.8, 4.0, 6.6)
	for c in [Vector2(-0.6, -0.6), Vector2(0.6, -0.6), Vector2(-0.6, 0.6), Vector2(0.6, 0.6)]:
		mesh.box("bark", t + Vector3(c.x, 1.0, c.y), Vector3(0.06, 1.0, 0.06), Basis(Vector3.FORWARD, c.x * 0.06))
	mesh.box("planks", t + Vector3(0, 1.9, 0), Vector3(0.8, 0.06, 0.8))
	for c in [Vector3(0, 2.2, -0.78), Vector3(0, 2.2, 0.78)]:
		mesh.box("planks", t + c, Vector3(0.8, 0.25, 0.03))
	mesh.quad("cloth_red", t + Vector3(-0.9, 2.9, -0.9), t + Vector3(0.9, 2.9, -0.9), t + Vector3(0.9, 2.6, 0.9), t + Vector3(-0.9, 2.6, 0.9), Vector3.UP)
	for c in [Vector2(-0.6, -0.6), Vector2(0.6, -0.6), Vector2(-0.6, 0.6), Vector2(0.6, 0.6)]:
		mesh.box("bark", t + Vector3(c.x, 2.4, c.y), Vector3(0.04, 0.4, 0.04))
	actors.append(["mon", 0, 0, Vector3(23.0, 4.0, 7.8)])
	actors.append(["mon", 1, 1, Vector3(20.8, 4.0, 6.4)])
	_fire(Vector3(22.0, 4.2, 7.9), 0.5, 4.0)
	for i in 6:
		var a := TAU * i / 6
		mesh.blob("rockb", Vector3(22.0 + cos(a) * 0.3, 4.06, 7.9 + sin(a) * 0.26), Vector3(0.09, 0.07, 0.08), 120 + i, 0.15, 3, 6)


# ── 나무·덤불·바위 ─────────────────────────────────
func _canopy(key: String, c: Vector3, r: Vector3, n: int, tuft: float, seed_v: int) -> void:
	## 잎 무리 판을 덩어리 겉에 흩뿌림 — 판은 카메라를 보고, 빛은 덩어리 법선으로(위·왼쪽 밝고 아래 그늘)
	var rr := RandomNumberGenerator.new()
	rr.seed = seed_v
	var up := Vector3(0, cos(cam_pitch), -sin(cam_pitch))
	var face := Vector3(0, sin(cam_pitch), cos(cam_pitch))
	var right := Vector3.RIGHT
	for i in n:
		var yv := 1.0 - 2.0 * (i + 0.5) / n
		var rad := sqrt(1.0 - yv * yv)
		var th := i * 2.39996 + rr.randf_range(-0.3, 0.3)
		var d := Vector3(cos(th) * rad, yv, sin(th) * rad)
		var k := rr.randf_range(0.75, 1.0)
		var p := c + Vector3(d.x * r.x, d.y * r.y, d.z * r.z) * k
		var nrm := (d + Vector3(0, 0.25, 0)).normalized()
		var sz := tuft * rr.randf_range(0.8, 1.15)
		var col := Color.WHITE.darkened(0.25 * (1.0 - k))
		mesh.card(key, p, right * sz, up * sz, face, nrm, col)


func _tree(x: float, z: float, s: float, leaf := "tuft", seed_v := 0) -> void:
	var y := gy(x, z)
	mesh.cyl("bark", Vector3(x, y - 0.1, z), 0.16 * s, 1.5 * s, 7, 0.6, Color.WHITE)
	for i in 3:
		var a := TAU * i / 3 + seed_v
		mesh.box("bark", Vector3(x + cos(a) * 0.18 * s, y + 0.05, z + sin(a) * 0.18 * s), Vector3(0.12 * s, 0.05, 0.05), Basis(Vector3.UP, -a))
	# 가지 둘
	mesh.box("bark", Vector3(x - 0.22 * s, y + 1.25 * s, z), Vector3(0.25 * s, 0.04, 0.04), Basis(Vector3.FORWARD, 0.6))
	mesh.box("bark", Vector3(x + 0.22 * s, y + 1.35 * s, z), Vector3(0.25 * s, 0.04, 0.04), Basis(Vector3.FORWARD, -0.7))
	var top := Vector3(x, y + 1.45 * s, z)
	_canopy(leaf, top + Vector3(0, 0.35 * s, 0), Vector3(0.85, 0.65, 0.8) * s, 46, 0.42 * s, seed_v)
	_canopy(leaf, top + Vector3(-0.5 * s, 0.0, 0.15 * s), Vector3(0.5, 0.4, 0.5) * s, 16, 0.36 * s, seed_v + 1)
	_canopy(leaf, top + Vector3(0.5 * s, 0.05, -0.1 * s), Vector3(0.5, 0.4, 0.45) * s, 16, 0.36 * s, seed_v + 2)


func _bush(x: float, z: float, s := 1.0, leaf := "tuft") -> void:
	var y := gy(x, z)
	_canopy(leaf, Vector3(x, y + 0.22 * s, z), Vector3(0.4, 0.22, 0.36) * s, 12, 0.3 * s, int(x * 13 + z * 7))


func _trees() -> void:
	for t in [[18.4, 2.8, 1.15], [20.6, 2.3, 1.0], [24.6, 1.3, 1.25], [26.8, 2.8, 1.0], [16.8, 3.6, 0.8], [8.5, 0.6, 1.1], [3.6, 0.7, 1.2]]:
		_tree(t[0], t[1], t[2], "tuft_autumn", int(t[0] * 10))
	for t in [[1.0, 3.4, 1.3], [0.8, 7.6, 1.2], [26.6, 8.2, 1.1], [19.0, 8.6, 0.9], [26.6, 17.0, 1.25], [26.8, 20.6, 1.1], [18.4, 20.8, 1.0], [11.6, 3.2, 0.85], [0.6, 11.6, 1.0]]:
		_tree(t[0], t[1], t[2], "tuft", int(t[1] * 10 + t[0]))
	for b in [[2.2, 4.8], [9.6, 4.2], [16.6, 2.6], [17.4, 4.3], [7.6, 7.6], [11.4, 9.5], [0.6, 10.2], [3.3, 10.2], [20.0, 16.2], [24.0, 20.6], [17.5, 16.4], [27.3, 15.2], [18.6, 6.0], [27.2, 9.0], [15.2, 15.3], [9.0, 2.0], [14.6, 2.4]]:
		_bush(b[0], b[1], rnd.randf_range(0.8, 1.2), "tuft_autumn" if b[1] < 6 and b[0] > 15 else "tuft")


func _rocks() -> void:
	for r in [[12.6, 6.0, 0.5], [17.3, 9.2, 0.55], [11.6, 11.3, 0.35], [14.0, 12.6, 0.4], [26.4, 11.5, 0.5], [1.2, 12.0, 0.4], [21.0, 2.2, 0.35], [8.4, 8.2, 0.3], [23.0, 21.0, 0.4], [16.4, 3.0, 0.3]]:
		var y := gy(r[0], r[1])
		var s: float = r[2]
		mesh.blob("rockb", Vector3(r[0], y + s * 0.35, r[1]), Vector3(s, s * 0.7, s * 0.85), int(r[0] * 7 + r[1]), 0.3, 4, 7, Color.WHITE, true)
