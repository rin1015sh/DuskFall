extends "res://scenes/battle/mover_meshes.gd"
## 잿개울 골짜기의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "vale_mesh", "fn"}:
##   tollhouse {w, seed} 다리 위에 걸터앉은 통행소(밑으로 지난다) · ribhall {len, r, h, seed} 큰 짐승 갈비에 천을 두른 고블린 집(남쪽이 열렸다) · bones {n, len, seed} 뼈와 천 조각을 꿴 줄

const BONE := Color(0.74, 0.68, 0.54)
const BONE_D := Color(0.42, 0.37, 0.28)
const RAGS: Array[Color] = [Color(0.4, 0.2, 0.14), Color(0.34, 0.31, 0.21), Color(0.46, 0.34, 0.18), Color(0.33, 0.27, 0.24)]


func _flat4(a: Vector3, b: Vector3, c: Vector3, d: Vector3, hint: Vector3, top: Color, low: Color) -> void:
	_tri("m", a, b, c, hint, top, top, low)
	_tri("m", a, c, d, hint, top, low, low)


func tollhouse(d: Dictionary) -> void:
	var w := float(d.get("w", 3.0))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 3))
	var y0 := 2.35
	var y1 := 4.1
	var zd := 1.15
	for s: float in [-1.0, 1.0]:
		for z: float in [-zd, zd]:  # 물에 박은 기둥
			bar(Vector3(s * (w + 0.1), -1.3, z), Vector3(s * (w - 0.1), y0, z), 0.13, WOOD_D)
		bar(Vector3(s * w, 0.3, -zd), Vector3(s * w, y0, zd), 0.06, WOOD_D)
		bar(Vector3(s * w, 0.3, zd), Vector3(s * w, y0, -zd), 0.06, WOOD_D)
		bar(Vector3(s * w, y0 - 0.9, zd), Vector3(s * (w - 1.1), y0, zd), 0.08, WOOD)
	for i in int(w * 2.0 / 0.32) + 1:  # 마루 널
		var x := -w - 0.15 + i * 0.32
		box(Vector3(x + 0.15, y0, 0), Vector3(0.14, 0.06, zd + 0.22), WOOD * rnd.randf_range(0.75, 1.05))
	box(Vector3(0, y0 - 0.1, zd), Vector3(w + 0.1, 0.09, 0.09), WOOD_D)
	var x2 := -w + 0.15
	while x2 < w - 0.1:  # 앞벽 널(가운데 창)
		var bw := rnd.randf_range(0.2, 0.32)
		var mid := x2 + bw * 0.5
		var c := WOOD * rnd.randf_range(0.7, 1.12)
		if absf(mid) < 0.62 or absf(absf(mid) - 1.95) < 0.3:
			box(Vector3(mid, y0 + 0.35, zd - 0.2), Vector3(bw * 0.47, 0.32, 0.05), c)
			box(Vector3(mid, y1 - 0.2, zd - 0.2), Vector3(bw * 0.47, 0.2, 0.05), c)
		else:
			box(Vector3(mid, (y0 + y1) * 0.5, zd - 0.2), Vector3(bw * 0.47, (y1 - y0) * 0.5 + rnd.randf_range(-0.05, 0.03), 0.05), c)
		x2 += bw
	for wx: float in [-1.95, 0.0, 1.95]:
		var hw := 0.62 if wx == 0.0 else 0.3
		box(Vector3(wx, y0 + 1.1, zd - 0.42), Vector3(hw, 0.42, 0.03), Color(0.85, 0.5, 0.2) if wx == 0.0 else Color(0.09, 0.07, 0.07))
		box(Vector3(wx, y0 + 0.69, zd - 0.12), Vector3(hw + 0.08, 0.05, 0.12), WOOD_D)
	halo(Vector3(0, y0 + 1.1, zd - 0.1), 0.95, Color(1.0, 0.6, 0.25, 0.24))
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * (w - 0.12), (y0 + y1) * 0.5, 0), Vector3(0.05, (y1 - y0) * 0.5, zd - 0.2), WOOD * 0.7)
	for k in 6:  # 판자 지붕(앞이 높은 외쪽) — 줄마다 턱
		var t0 := k / 6.0
		var t1 := (k + 1) / 6.0
		var xx := -w - 0.35
		while xx < w + 0.3:
			var tw := rnd.randf_range(0.28, 0.46)
			var c := Color(0.4, 0.33, 0.25) * rnd.randf_range(0.7, 1.12)
			var a := Vector3(xx, y1 + 0.95 - t0 * 0.95 + 0.05, -zd - 0.35 + t0 * (zd * 2.0 + 0.8))
			var b := Vector3(xx, y1 + 0.95 - t1 * 0.95 + 0.0, -zd - 0.35 + t1 * (zd * 2.0 + 0.8) + 0.05)
			var e := Vector3(tw - 0.03, 0, 0)
			if rnd.randf() > 0.06:
				_flat4(a, a + e, b + e, b, Vector3(0, 1, 0.4), c * 1.1, c * 0.75)
			xx += tw
	for i in 9:  # 통행세로 뺏은 것들을 매단 줄
		var hx := lerpf(-w + 0.4, w - 0.4, i / 8.0)
		var hl := rnd.randf_range(0.25, 0.7)
		if absf(hx) < 1.3:
			hl *= 0.45
		bar(Vector3(hx, y0 - 0.1, zd + 0.12), Vector3(hx, y0 - 0.1 - hl, zd + 0.12), 0.015, PAPER * 0.4)
		box(Vector3(hx, y0 - 0.2 - hl, zd + 0.12), Vector3(0.09, 0.12, 0.05), [BRASS, RAGS[0], IRON * 1.4, RAGS[2]][i % 4])


func ribhall(d: Dictionary) -> void:
	var ln := float(d.get("len", 8.0)) * 0.5
	var r := float(d.get("r", 2.2))
	var h := float(d.get("h", 3.0))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 4))
	var n := maxi(4, int(ln * 2.0 / 1.0))
	var arc := 9
	var at := func(i: int, k: int) -> Vector3:
		var t := lerpf(-1.0, 1.0, float(i) / n)
		var s := 0.5 + 0.5 * sqrt(maxf(1.0 - t * t * 0.9, 0.0))
		var a := PI * k / arc
		return Vector3(t * ln + sin(a) * 0.25, sin(a) * h * s * (1.0 + 0.1 * cos(a * 2.0)), -cos(a) * r * s)
	for i in n:  # 천: 북쪽과 지붕, 남쪽은 칸마다 다른 길이로 늘어졌다(가운데는 드나드는 틈)
		var drop := 4 if i == n / 2 else rnd.randi_range(5, 7)
		for k in arc:
			if k > drop:
				continue
			var c := RAGS[(i * 2 + k / 3) % 4] * rnd.randf_range(0.8, 1.15)
			var sag := Vector3(0, -0.09, 0)
			var p0: Vector3 = at.call(i, k)
			var p1: Vector3 = at.call(i + 1, k)
			var p2: Vector3 = at.call(i + 1, k + 1)
			var p3: Vector3 = at.call(i, k + 1)
			if k == drop:  # 해진 자락
				p2 = p1.lerp(p2, rnd.randf_range(0.25, 1.0))
				p3 = p0.lerp(p3, rnd.randf_range(0.25, 1.0))
			var m := (p0 + p1 + p2 + p3) * 0.25 + sag
			var hint := Vector3(0, 1, 0.6)
			_tri("m", p0, p1, m, hint, c, c, c * 0.8)
			_tri("m", p1, p2, m, hint, c, c * 1.1, c * 0.8)
			_tri("m", p2, p3, m, hint, c * 1.1, c, c * 0.8)
			_tri("m", p3, p0, m, hint, c, c, c * 0.8)
	for i in n + 1:  # 갈비
		for k in arc:
			var t2 := absf(float(k) / arc - 0.5) * 2.0
			bar(at.call(i, k), at.call(i, k + 1), lerpf(0.11, 0.05, t2), BONE * rnd.randf_range(0.86, 1.06))
	for i in n:  # 등뼈
		var a0: Vector3 = at.call(i, arc / 2)
		var a1: Vector3 = at.call(i + 1, arc / 2)
		bar(a0 + Vector3(0, 0.12, 0.1), a1 + Vector3(0, 0.12, 0.1), 0.1, BONE)
		var q := a0.lerp(a1, 0.5)
		bar(q + Vector3(0, 0.1, 0.1), q + Vector3(-0.12, 0.45, 0.05), 0.06, BONE * 0.9)
	for i in 3:  # 매단 해골 등
		var hp: Vector3 = at.call(1 + i * maxi(1, (n - 2) / 2), 6)
		bar(hp, hp - Vector3(0, 0.45, 0), 0.015, BONE_D)
		box(hp - Vector3(0, 0.6, 0), Vector3(0.12, 0.12, 0.12), BONE)
		box(hp - Vector3(0.05, 0.6, -0.12), Vector3(0.03, 0.04, 0.02), COAL_EYE)
		box(hp - Vector3(-0.05, 0.6, -0.12), Vector3(0.03, 0.04, 0.02), COAL_EYE)
		halo(hp - Vector3(0, 0.6, -0.16), 0.5, Color(0.75, 0.9, 0.3, 0.2))


const COAL_EYE := Color(1.1, 1.3, 0.4)


func bones(d: Dictionary) -> void:
	var ln := float(d.get("len", 6.0))
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 6))
	for s: float in [-0.5, 0.5]:
		bar(Vector3(s * ln, 0, 0), Vector3(s * ln * 1.03, 2.6, 0), 0.08, WOOD_D)
		box(Vector3(s * ln * 1.03, 2.75, 0), Vector3(0.14, 0.13, 0.14), BONE)
		for e: float in [-1.0, 1.0]:
			bar(Vector3(s * ln * 1.03 + e * 0.1, 2.82, 0), Vector3(s * ln * 1.03 + e * 0.36, 3.05, 0), 0.04, BONE * 0.9)
	var n := int(d.get("n", 12))
	var prev := Vector3(-0.515 * ln, 2.5, 0)
	for i in n:
		var t := float(i + 1) / n
		var p := Vector3((t - 0.5) * 1.03 * ln, 2.5 - sin(t * PI) * 0.55, 0)
		bar(prev, p, 0.016, BONE_D)
		var m := prev.lerp(p, 0.5)
		if i % 2 == 0:
			var c := RAGS[rnd.randi() % 4]
			_flat4(m + Vector3(-0.12, 0, 0.02), m + Vector3(0.12, 0, 0.02), m + Vector3(0.05, -rnd.randf_range(0.4, 0.75), 0.02), m + Vector3(-0.09, -rnd.randf_range(0.35, 0.7), 0.02), Vector3(0, 0, 1), c * 1.1, c * 0.8)
		else:
			bar(m, m - Vector3(0, 0.34, 0), 0.03, BONE)
			box(m - Vector3(0, 0.36, 0), Vector3(0.055, 0.04, 0.04), BONE)
		prev = p


## 빨간 문(위니의 집) — 널 세 장을 덧칠한 문짝이 반쯤 열려 있다
func red_door(_d: Dictionary) -> void:
	var red := Color(0.62, 0.13, 0.1)
	for i in 4:
		box(Vector3(-0.34 + i * 0.225, 0.95, 0.0), Vector3(0.1, 0.92, 0.045), red * [1.0, 0.86, 1.08, 0.92][i])
	for y: float in [0.45, 1.45]:
		box(Vector3(0.0, y, 0.06), Vector3(0.42, 0.05, 0.02), IRON)
	box(Vector3(0.3, 0.95, 0.09), Vector3(0.04, 0.09, 0.03), BRASS)
	for s: float in [-1.0, 1.0]:
		box(Vector3(s * 0.52, 0.98, -0.02), Vector3(0.07, 1.0, 0.09), red * 0.72)
	box(Vector3(0.0, 1.98, -0.02), Vector3(0.6, 0.08, 0.1), red * 0.72)
