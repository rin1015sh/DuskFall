extends "res://scenes/battle/mover_meshes.gd"
## 옛 천문관의 큰 볼거리(2026-12-24 스테이지 개별화). map_movers "custom" {"file": "observatory_mesh", "fn"}:
##   dome_half {side: -1 서쪽 | 1 동쪽, r} 갈라지는 구리 돔 반쪽 · dome_drum {r} 몸통·속의 별 바닥·망원경
##   ring_walk {r0, r1, arm: 다리 끝 반지름, w, deck: 색} 허공에 뜬 고리 길(팔 하나는 +x) · island {r, arm, w} 가운데 렌즈 자리

const COPPER := Color(0.1, 0.2, 0.165)
const SEAM := Color(0.035, 0.1, 0.085)
const DRUM := Color(0.36, 0.35, 0.31)
const NIGHT := Color(0.012, 0.02, 0.06)
const BRASS2 := Color(0.5, 0.31, 0.09)
const SQUASH := 0.92


func dome_half(d: Dictionary) -> void:
	var r := float(d.get("r", 7.6))
	var s := float(d.get("side", 1))
	var at := func(a: float, t: float, q: float) -> Vector3: return Vector3(sin(a) * cos(t) * q * s, sin(t) * q * SQUASH, cos(a) * cos(t) * q)
	var na := 18
	var nt := 9
	for i in na:
		var a0 := PI * i / na
		var a1 := PI * (i + 1) / na
		for j in nt:
			var t0 := PI * 0.5 * j / nt
			var t1 := PI * 0.5 * (j + 1) / nt
			var mid: Vector3 = at.call((a0 + a1) * 0.5, (t0 + t1) * 0.5, 1.0)
			var c := COPPER * (1.0 + 0.55 * clampf(mid.y - mid.x * 0.7, -0.6, 1.1))
			if (i + j * 2) % 5 == 0:
				c = c * 0.88
			_quad1("m", at.call(a0, t0, r), at.call(a1, t0, r), at.call(a1, t1, r), at.call(a0, t1, r), mid, c)
			_quad1("m", at.call(a0, t0, r - 0.3), at.call(a1, t0, r - 0.3), at.call(a1, t1, r - 0.3), at.call(a0, t1, r - 0.3), -mid, SEAM * 0.6)
		if i % 3 == 0:  # 세로 골
			for j in nt:
				var t0 := PI * 0.5 * j / nt
				var t1 := PI * 0.5 * (j + 1) / nt
				_quad1("m", at.call(a0 - 0.02, t0, r + 0.05), at.call(a0 + 0.02, t0, r + 0.05), at.call(a0 + 0.02, t1, r + 0.05), at.call(a0 - 0.02, t1, r + 0.05), at.call(a0, t0, 1.0), COPPER * 1.7)  # 도드라진 밝은 골(검은 줄은 금 간 것처럼 보였다)
	for j in nt * 2:  # 갈라지는 자리의 놋쇠 테(앞 → 꼭대기 → 뒤)
		var t0 := PI * j / (nt * 2)
		var t1 := PI * (j + 1) / (nt * 2)
		var p0 := Vector3(0, sin(t0) * r * SQUASH, cos(t0) * r)
		var p1 := Vector3(0, sin(t1) * r * SQUASH, cos(t1) * r)
		var o := Vector3(0.17 * s, 0, 0)
		var k := 1.08
		_quad1("m", p0 * k, p1 * k, p1 * k + o, p0 * k + o, p0, BRASS2 * 0.7)
		_quad1("m", p0 * k, p1 * k, p1 * 0.95, p0 * 0.95, Vector3(-s, 0, 0), BRASS2 * 0.6)


func dome_drum(d: Dictionary) -> void:
	var r := float(d.get("r", 7.6)) + 0.35
	var n := 40
	for i in n:
		var a0 := TAU * i / n
		var a1 := TAU * (i + 1) / n
		var p0 := Vector3(sin(a0) * r, 0, cos(a0) * r)
		var p1 := Vector3(sin(a1) * r, 0, cos(a1) * r)
		var up := Vector3(0, 1.0, 0)
		var dn := Vector3(0, -0.6, 0)
		_quad1("m", p0 + dn, p1 + dn, p1 + up, p0 + up, p0, DRUM * (0.82 if i % 4 else 0.62))
		_quad1("m", p0 + up, p1 + up, p1 * 0.93 + up, p0 * 0.93 + up, Vector3.UP, DRUM * 1.1)
		_quad1("m", p0 * 1.03 + up * 0.8, p1 * 1.03 + up * 0.8, p1 * 1.03 + up, p0 * 1.03 + up, p0, BRASS2)
		_tri("m", Vector3(0, 0.95, 0), p0 * 0.94 + up * 0.95, p1 * 0.94 + up * 0.95, Vector3.UP, NIGHT * 2.2, NIGHT, NIGHT)
	var rnd := RandomNumberGenerator.new()
	rnd.seed = 7
	var last := Vector3.ZERO
	for i in 46:  # 속 바닥에 새긴 별과 별자리 줄
		var a := rnd.randf() * TAU
		var q := sqrt(rnd.randf()) * r * 0.86
		var p := Vector3(sin(a) * q, 1.02, cos(a) * q)
		box(p, Vector3(0.06, 0.02, 0.06) * rnd.randf_range(0.7, 1.7), Color(0.85, 0.75, 0.45))
		if i % 5 != 0 and p.distance_to(last) < 6.0:
			bar(p, last, 0.02, BRASS2)
		last = p
	var dir := Vector3(0, 0.62, 0.78).normalized()
	var o := Vector3(0, 2.4, -0.6)
	box(Vector3(0, 1.6, -0.6), Vector3(0.7, 0.8, 0.7), DRUM * 0.7)
	for k: Array in [[-1.4, 0.55], [0.4, 0.62], [2.6, 0.72], [4.3, 0.95]]:
		box(o + dir * float(k[0]), Vector3(float(k[1]), float(k[1]), 1.0 if float(k[0]) < 4.0 else 0.2), BRASS2 * (0.42 + float(k[1]) * 0.4), Basis.looking_at(-dir))


func ring_walk(d: Dictionary) -> void:
	_annulus(float(d["r0"]), float(d["r1"]), 60)
	_arm(float(d["r1"]) - 0.1, float(d["arm"]), float(d.get("w", 2.8)))
	for i in 24:  # 별자리 눈금
		var a := TAU * i / 24.0
		var m := (float(d["r0"]) + float(d["r1"])) * 0.5
		box(Vector3(cos(a) * m, 0.03, sin(a) * m), Vector3(0.09, 0.012, 0.09) * (1.8 if i % 3 == 0 else 1.0), Color(0.8, 0.62, 0.25), Basis(Vector3.UP, PI / 4.0 - a))


func island(d: Dictionary) -> void:
	_annulus(0.0, float(d["r"]), 36)
	_arm(float(d["r"]) - 0.1, float(d["arm"]), float(d.get("w", 2.8)))


func _annulus(r0: float, r1: float, n: int) -> void:
	for i in n:
		var d0 := Vector3(cos(TAU * i / n), 0, sin(TAU * i / n))
		var d1 := Vector3(cos(TAU * (i + 1) / n), 0, sin(TAU * (i + 1) / n))
		var c := Color(0.055, 0.075, 0.15) * (1.0 if i % 2 else 0.86)
		var up := Vector3(0, 0.02, 0)
		_quad1("m", d0 * r0 + up, d1 * r0 + up, d1 * r1 + up, d0 * r1 + up, Vector3.UP, c)
		for q: float in ([r0, r1 - 0.22] if r0 > 0.0 else [r1 - 0.22, r1 * 0.55]):
			_quad1("m", d0 * q + up * 1.6, d1 * q + up * 1.6, d1 * (q + 0.2) + up * 1.6, d0 * (q + 0.2) + up * 1.6, Vector3.UP, BRASS2)
		_quad1("m", d0 * r1 + up, d1 * r1 + up, d1 * r1 - Vector3(0, 0.55, 0), d0 * r1 - Vector3(0, 0.55, 0), d0, BRASS2 * 0.55)
		if r0 > 0.0:
			_quad1("m", d0 * r0 + up, d1 * r0 + up, d1 * r0 - Vector3(0, 0.55, 0), d0 * r0 - Vector3(0, 0.55, 0), -d0, BRASS2 * 0.4)
	if r0 <= 0.0:  # 가운데 자리를 받치는 기둥
		for i in 12:
			var a := TAU * i / 12.0
			var e := TAU * (i + 1) / 12.0
			var p := Vector3(cos(a), 0, sin(a)) * r1 * 0.45
			var q := Vector3(cos(e), 0, sin(e)) * r1 * 0.45
			_quad1("m", p, q, q - Vector3(0, 3.6, 0), p - Vector3(0, 3.6, 0), p, DRUM * 0.5)


func _arm(a: float, b: float, w: float) -> void:
	box(Vector3((a + b) * 0.5, -0.06, 0), Vector3((b - a) * 0.5, 0.09, w * 0.5), Color(0.09, 0.11, 0.18))
	for s: float in [-1.0, 1.0]:
		box(Vector3((a + b) * 0.5, 0.06, s * w * 0.5), Vector3((b - a) * 0.5, 0.06, 0.09), BRASS2)
	for i in 3:
		box(Vector3(lerpf(a, b, (i + 0.5) / 3.0), 0.035, 0), Vector3(0.05, 0.01, w * 0.42), BRASS2 * 0.8)
