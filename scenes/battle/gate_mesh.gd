extends "res://scenes/battle/mover_meshes.gd"
## 일곱째 관문의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "gate_mesh", "fn"}:
##   span {to: [dx, dy, dz], sag, sz} 두 자리를 잇는 거대한 쇠사슬 · weight {r, h} 사슬에 매달린 추 · post {h, jib: 앞으로 내민 팔 길이} 사슬 매는 쇠기둥 · cradle {r} 추 받침 돌 · heap {n} 떨어져 쌓인 사슬

const DARK := Color(0.1, 0.1, 0.115)
const EDGE := Color(0.22, 0.21, 0.21)
const RUST := Color(0.2, 0.1, 0.05)
const BRASS2 := Color(0.45, 0.28, 0.08)
const STONE2 := Color(0.3, 0.29, 0.26)


func _ring_link(c: Vector3, ax: Vector3, side: Vector3, sz: float, col: Color) -> void:
	var up := ax.cross(side).normalized()
	var n := 10
	# 네 면 모두, 마디 이음새는 같은 점을 나눠 쓴다(2026-12-29 — 한쪽 면이 없어 뒤의 먹선이 검은 톱니로 드러났다)
	var w := up * sz * 0.13
	for i in n:
		var q: Array[Vector3] = []
		for t: float in [TAU * i / n, TAU * (i + 1) / n]:
			var m := c + ax * cos(t) * sz * 0.62 + side * sin(t) * sz * 0.36
			var o := (ax * cos(t) * 0.36 + side * sin(t) * 0.62).normalized() * sz * 0.13
			q.append_array([m - o, m + o])
		var out := (q[1] + q[3] - q[0] - q[2]).normalized()
		_quad1("m", q[1] - w, q[3] - w, q[3] + w, q[1] + w, out, col)
		_quad1("m", q[1] + w, q[3] + w, q[2] + w, q[0] + w, up, col * 1.5)
		_quad1("m", q[0] - w, q[2] - w, q[3] - w, q[1] - w, -up, col * 1.5)
		_quad1("m", q[0] + w, q[2] + w, q[2] - w, q[0] - w, -out, col * 0.6)


func span(d: Dictionary) -> void:
	var to := Vector3(float(d["to"][0]), float(d["to"][1]), float(d["to"][2]))
	var sag := float(d.get("sag", 1.5))
	var sz := float(d.get("sz", 1.0))
	var n := maxi(4, roundi(to.length() / (sz * 0.98)))
	var at := func(t: float) -> Vector3: return to * t - Vector3(0, sag * 4.0 * t * (1.0 - t), 0)
	for i in n:
		var a: Vector3 = at.call(float(i) / n)
		var b: Vector3 = at.call(float(i + 1) / n)
		var ax := (b - a).normalized()
		var flat := ax.cross(Vector3.UP if absf(ax.y) < 0.95 else Vector3.RIGHT).normalized()  # 곧게 드리운 사슬(추)도 그려지게
		_ring_link((a + b) * 0.5, ax, flat if i % 2 == 0 else flat.cross(ax).normalized(), sz, DARK if i % 2 == 0 else EDGE)


func weight(d: Dictionary) -> void:
	var r := float(d.get("r", 1.5))
	var h := float(d.get("h", 3.4))
	var prof := [[0.0, 0.0], [0.5, 0.1], [1.0, h * 0.24], [1.06, h * 0.7], [0.86, h * 0.86], [0.4, h * 0.95], [0.34, h]]
	var n := 12
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		var da := Vector3(sin(a), 0, cos(a))
		var db := Vector3(sin(b), 0, cos(b))
		for j in prof.size() - 1:
			var q0: Array = prof[j]
			var q1: Array = prof[j + 1]
			_quad1("m", da * r * q0[0] + Vector3(0, q0[1], 0), db * r * q0[0] + Vector3(0, q0[1], 0), db * r * q1[0] + Vector3(0, q1[1], 0), da * r * q1[0] + Vector3(0, q1[1], 0), da + db,
				(EDGE if i % 2 else DARK * 1.5) * (1.0 + 0.3 * (0.5 - 0.5 * sin((a + b) * 0.5))))
		for y: float in [h * 0.3, h * 0.62]:
			_quad1("m", da * r * 1.08 + Vector3(0, y, 0), db * r * 1.08 + Vector3(0, y, 0), db * r * 1.1 + Vector3(0, y + 0.2, 0), da * r * 1.1 + Vector3(0, y + 0.2, 0), da + db, BRASS2)
	for i in 3:
		_ring_link(Vector3(0, h + 0.35 + i * 0.95, 0), Vector3.UP, Vector3.RIGHT if i % 2 == 0 else Vector3.BACK, 1.0, DARK if i % 2 else EDGE)


func post(d: Dictionary) -> void:
	var h := float(d.get("h", 6.0))
	box(Vector3(0, 0.35, 0), Vector3(1.0, 0.35, 0.9), STONE2)
	box(Vector3(0, 0.9, 0), Vector3(0.72, 0.25, 0.66), STONE2 * 0.85)
	box(Vector3(0, h * 0.5, 0), Vector3(0.3, h * 0.5, 0.3), EDGE)
	for s: float in [-1.0, 1.0]:
		bar(Vector3(s * 0.8, 0.7, 0.2), Vector3(0, h * 0.72, 0), 0.12, DARK * 1.4)
	for y: float in [h * 0.35, h * 0.7, h * 0.97]:
		box(Vector3(0, y, 0), Vector3(0.38, 0.1, 0.38), RUST)
	var j := float(d.get("jib", 0.0))
	if j > 0.0:
		box(Vector3(0, h * 0.95, j * 0.5), Vector3(0.2, 0.18, j * 0.5 + 0.25), EDGE)
		bar(Vector3(0, h * 0.62, 0.2), Vector3(0, h * 0.92, j * 0.85), 0.11, DARK * 1.4)


func cradle(d: Dictionary) -> void:
	var r := float(d.get("r", 1.6))
	ring(Vector3(0, 0.12, 0), r + 0.35, 0.4, 0.14, STONE2, Basis(), 20)
	for i in 20:
		var a := TAU * i / 20.0
		var b := TAU * (i + 1) / 20.0
		_tri("m", Vector3(0, 0.03, 0), Vector3(cos(a), 0.03, sin(a)) * r, Vector3(cos(b), 0.03, sin(b)) * r, Vector3.UP, DARK, DARK * 0.7, DARK * 0.7)


func heap(d: Dictionary) -> void:
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(d.get("seed", 3))
	var p := Vector3(-0.42 * float(d.get("n", 12)), 0.1, 0)
	for i in int(d.get("n", 12)):
		var ax := Vector3(1, 0, rnd.randf_range(-0.8, 0.8)).normalized()
		p += ax * 0.85
		p.y = 0.12 + 0.14 * (i % 3)
		_ring_link(p, ax, ax.cross(Vector3.UP) if i % 2 else (ax.cross(Vector3.UP) + Vector3.UP * 0.7).normalized(), 0.95, DARK if i % 2 else EDGE)
