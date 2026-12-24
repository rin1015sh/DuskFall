extends "res://scenes/battle/mover_meshes.gd"
## 언덕길의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "ember_mesh", "fn"}:
##   grove {trees: [[x, z, 키]…], seed} 속이 아직 타는 숯나무들 · wagon {seed, dip} 벼랑 끝에 걸린 마차(남쪽 아래로 쏟아진다)

const CHAR := Color(0.13, 0.1, 0.095)
const CHAR_L := Color(0.24, 0.19, 0.175)
const COAL := Color(1.5, 0.58, 0.16)


func grove(d: Dictionary) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 2))
	for t: Array in d["trees"]:
		var o := Vector3(float(t[0]), 0, float(t[1]))
		var h := float(t[2])
		var p := o
		var w := 0.19 * h / 4.0 + 0.04
		var lean := Vector3(rnd.randf_range(-0.12, 0.12), 0, rnd.randf_range(-0.05, 0.08))
		var n := 6
		for i in n:
			var q := p + Vector3(rnd.randf_range(-0.09, 0.09), h / n, rnd.randf_range(-0.05, 0.05)) + lean * h / n
			bar(p, q, w, CHAR.lerp(CHAR_L, rnd.randf() * 0.6))
			if i < 4 and rnd.randf() < 0.85:  # 껍질 틈의 불씨
				var m := p.lerp(q, rnd.randf_range(0.2, 0.8))
				var c := COAL * rnd.randf_range(0.6, 1.1)
				bar(m + Vector3(rnd.randf_range(-0.5, 0.5) * w, -0.16, w), m + Vector3(rnd.randf_range(-0.5, 0.5) * w, 0.14, w), 0.022, c)
				if i < 2:
					halo(m + Vector3(0, 0, w + 0.02), 0.42, Color(1.0, 0.42, 0.14, 0.24))
			if i >= 2:
				for b in rnd.randi_range(1, 2):
					var s := -1.0 if rnd.randf() < 0.5 else 1.0
					var e := q + Vector3(s * rnd.randf_range(0.35, 0.95) * (1.1 - i / 7.0), rnd.randf_range(0.15, 0.6), rnd.randf_range(-0.2, 0.25))
					bar(q, e, w * 0.4, CHAR)
					var f := e + Vector3(s * rnd.randf_range(0.1, 0.35), rnd.randf_range(0.2, 0.45), 0)
					bar(e, f, w * 0.24, CHAR)
					if rnd.randf() < 0.45:
						box(f, Vector3(0.03, 0.04, 0.03), COAL)
			p = q
			w *= 0.82
		bar(p, p + Vector3(rnd.randf_range(-0.1, 0.1), h * 0.12, 0), w * 0.6, CHAR)
		for r in 4:  # 뿌리
			var a := TAU * r / 4.0 + rnd.randf()
			bar(o + Vector3(0, 0.12, 0), o + Vector3(cos(a) * 0.38, 0.0, sin(a) * 0.3), 0.06, CHAR)


## 벼랑 끝 마차: 원점 = 벼랑 끝선 위. 몸통이 남쪽으로 기울어 매달리고, 밧줄이 뒤 말뚝에 걸려 있다.
func wagon(d: Dictionary) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 1))
	var dip := deg_to_rad(float(d.get("dip", 48.0)))
	var b := Basis(Vector3.UP, rnd.randf_range(-0.18, 0.18)) * Basis(Vector3.RIGHT, dip)
	var c := Vector3(0, 0.25, 0.55)
	var at := func(v: Vector3) -> Vector3: return c + b * v
	var wood := WOOD * 0.72
	for i in 6:  # 바닥 널
		box(at.call(Vector3(-0.75 + i * 0.3, 0.3, 0)), Vector3(0.14, 0.05, 1.5), wood * rnd.randf_range(0.7, 1.05), b)
	for s: float in [-1.0, 1.0]:
		for k in 2:
			box(at.call(Vector3(s * 0.92, 0.5 + k * 0.26, 0)), Vector3(0.05, 0.11, 1.5), wood * rnd.randf_range(0.65, 1.0), b)
		for z: float in [-1.4, 0.0, 1.4]:
			box(at.call(Vector3(s * 0.94, 0.55, z)), Vector3(0.06, 0.36, 0.06), WOOD_D * 0.8, b)
		for z: float in [-0.95, 0.95]:  # 바퀴
			if s > 0.0 and z > 0.0:
				continue  # 하나는 빠졌다
			var hub: Vector3 = at.call(Vector3(s * 1.2, 0.28, z))
			var pv := Vector3.ZERO
			for i in 13:
				var a := TAU * i / 12.0
				var r: Vector3 = hub + b * Vector3(0, cos(a) * 0.64, sin(a) * 0.64)
				if i > 0:
					bar(pv, r, 0.07, WOOD * 0.95)
				if i % 3 == 0:
					bar(hub, r, 0.04, WOOD * 0.8)
				pv = r
	var prev := Vector3.ZERO
	for i in 6:  # 타다 남은 덮개 살
		var t := i / 5.0
		var top: Vector3 = at.call(Vector3(-0.92 + 1.84 * t, 0.9 + sin(t * PI) * 0.75, -0.9))
		if i > 0:
			bar(prev, top, 0.035, CHAR_L)
		prev = top
	for s: float in [-0.6, 0.6]:  # 버티는 밧줄
		bar(at.call(Vector3(s, 0.3, -1.45)), Vector3(s * 1.6, 0.35, -2.1), 0.028, PAPER * 0.55)
		bar(Vector3(s * 1.6, 0, -2.15), Vector3(s * 1.6, 0.6, -2.15), 0.07, WOOD_D)
	for i in 5:  # 쏟아지다 걸린 짐
		box(at.call(Vector3(rnd.randf_range(-0.6, 0.6), 0.5, rnd.randf_range(0.2, 1.4))), Vector3(0.18, 0.16, 0.2) * rnd.randf_range(0.7, 1.3), [Color(0.4, 0.28, 0.16), Color(0.34, 0.17, 0.14), Color(0.42, 0.38, 0.3)][i % 3], b * Basis(Vector3.UP, rnd.randf()))


## 재를 뒤집어쓰고 웅크린 자리(재망토가 일어서기 전): 사람 하나를 덮는 재 더미
func heap(d: Dictionary) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 1))
	var n := 14
	var rings := 6
	var pt := {}
	for v in rings + 1:
		for u in n:
			var a := TAU * u / n
			var k := float(v) / rings
			var r := (1.0 - k * k * k) * 0.74 * rnd.randf_range(0.86, 1.14) + 0.02
			pt[Vector2i(u, v)] = Vector3(cos(a) * r, k * 2.35, sin(a) * r * 0.62 + 0.3)
	for v in rings:
		for u in n:
			var c := Color(0.36, 0.34, 0.335) * rnd.randf_range(0.72, 1.1)
			var p0: Vector3 = pt[Vector2i(u, v)]
			var p1: Vector3 = pt[Vector2i((u + 1) % n, v)]
			var p2: Vector3 = pt[Vector2i((u + 1) % n, v + 1)]
			var p3: Vector3 = pt[Vector2i(u, v + 1)]
			var hint := Vector3(p0.x, 0.3, p0.z)
			_tri("m", p0, p1, p2, hint, c * 0.8, c * 0.8, c * 1.15)
			_tri("m", p0, p2, p3, hint, c * 0.8, c * 1.15, c * 1.15)
	for i in 5:
		box(Vector3(rnd.randf_range(-0.6, 0.6), 0.04, rnd.randf_range(0.2, 0.6)), Vector3(0.05, 0.04, 0.05), COAL * rnd.randf_range(0.4, 0.9))
