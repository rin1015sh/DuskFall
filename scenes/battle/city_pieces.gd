extends "res://scenes/battle/set_pieces.gd"
## 도시의 큰 볼거리(칼레단 — 2026-12-24 스테이지 개별화). 맵 `art.ruin_build`에 kind로 쓴다. 그림만, 막힘은 맵 데이터가 정한다.
##   float 축제 수레 {x, z(가운데)} — 여덟 칸 × 세 칸, 바퀴 넷·두 단·금빛 해 · garland 거리를 가로지르는 깃발 줄 {x0, z0, x1, z1, y, "sag"}
##   constellation 바닥 별자리 {x, z, rx, rz, seed} · hanger 성벽에 매달린 집 {x, z, y, w, h, d, key, lit}
##   ring_arcade 둥근 흰 회랑 {x, z, y, r, n, "h"} · cots 침상 줄 {cells, y} · balustrade {x, z0, z1, y, "y1"} = 남북 난간
##   balustrade 돌난간 {x0, x1, z, "y"} · arches 다리 남쪽 면의 홍예 {x0, x1, z(면), top, bot} · hours 바닥에 새긴 해시계 눈금 {x, z, r, n}

const CLOTH := [Color(0.95, 0.4, 0.32), Color(1.1, 0.8, 0.36), Color(0.42, 0.62, 0.86), Color(1.05, 0.98, 0.86), Color(0.5, 0.74, 0.5)]
const GILT := Color(1.2, 0.82, 0.32)


## 원판(남쪽을 봄, 살짝 뒤로 누움)
func _disc(key: String, o: Vector3, r: float, col: Color, up: Vector3, n := 24) -> void:
	var nrm := Vector3.RIGHT.cross(up).normalized()
	for i in n:
		var a := TAU * i / n
		var b := TAU * (i + 1) / n
		_tri(key, o, o + (Vector3.RIGHT * cos(a) + up * sin(a)) * r, o + (Vector3.RIGHT * cos(b) + up * sin(b)) * r, nrm, col, col, col, Vector2(0.5, 0.5), Vector2(0.5 + cos(a) * 0.5, 0.5 + sin(a) * 0.5), Vector2(0.5 + cos(b) * 0.5, 0.5 + sin(b) * 0.5))


func _p_float(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])), float(p["z"]))
	var up := Vector3(0, 0.95, -0.3).normalized()
	for s: float in [-2.7, 2.7]:  # 바퀴: 앞쪽 둘(뒤는 가린다)
		var c := o + Vector3(s, 0.85, 1.42)
		_disc("planks", c, 0.92, Color.WHITE * 0.62, Vector3.UP)
		_disc("planks", c + Vector3(0, 0, 0.03), 0.74, Color(0.16, 0.13, 0.12), Vector3.UP)
		for i in 8:
			var a := TAU * i / 8.0
			_box("planks", c + Vector3(cos(a) * 0.4, sin(a) * 0.4, 0.06), Vector3(0.42, 0.06, 0.03), Basis(Vector3(0, 0, 1), a), Color.WHITE * 0.95, "planks")
		_disc("plaster", c + Vector3(0, 0, 0.12), 0.2, GILT, Vector3.UP, 12)
	# 바닥 널과 치마 천(물결 주름)
	_box("planks", o + Vector3(0, 1.32, 0), Vector3(3.9, 0.12, 1.32), Basis(), Color.WHITE, "planks")
	for i in 26:
		var x := -3.9 + 7.8 * i / 26.0
		var c: Color = CLOTH[0] if (i / 2) % 2 == 0 else CLOTH[3]
		var dip := 0.62 + 0.14 * sin(PI * float(i % 13) / 12.0)
		_quad1("plaster", o + Vector3(x, 1.3, 1.36), o + Vector3(x + 0.3, 1.3, 1.36), o + Vector3(x + 0.3, 1.3 - dip, 1.4), o + Vector3(x, 1.3 - dip, 1.4), Vector3(0, 0, 1), c * (0.86 if i % 2 else 1.0))
	_box("plaster", o + Vector3(0, 1.42, 1.34), Vector3(3.95, 0.07, 0.06), Basis(), GILT, "plaster")
	# 두 단
	_box("plaster", o + Vector3(0, 1.85, -0.15), Vector3(2.9, 0.42, 1.0), Basis(), CLOTH[2], "planks")
	_box("plaster", o + Vector3(0, 2.28, -0.13), Vector3(2.96, 0.06, 1.03), Basis(), GILT, "plaster")
	_box("plaster", o + Vector3(0, 2.7, -0.3), Vector3(1.8, 0.4, 0.7), Basis(), CLOTH[3], "planks")
	_box("plaster", o + Vector3(0, 3.12, -0.28), Vector3(1.86, 0.06, 0.73), Basis(), GILT, "plaster")
	for i in 9:  # 단 앞의 둥근 장식
		_disc("plaster", o + Vector3(-2.5 + 5.0 * i / 8.0, 1.86, 0.87), 0.17, GILT if i % 2 == 0 else CLOTH[0], Vector3.UP, 10)
	# 지평선에 걸린 해
	var sun := o + Vector3(0, 4.7, -0.3)
	for i in 24:
		var a := TAU * i / 24.0
		var d := Vector3.RIGHT * cos(a) + up * sin(a)
		var t := Vector3.RIGHT * -sin(a) + up * cos(a)
		var ln := 2.35 if i % 2 == 0 else 1.95
		_tri("plaster", sun + d * 1.35 + t * 0.2, sun + d * 1.35 - t * 0.2, sun + d * ln, Vector3(0, 0.3, 1), GILT * 0.85, GILT * 0.85, GILT * 1.1)
	_disc("plaster", sun + Vector3(0, 0, 0.05), 1.45, GILT * 0.72, up)
	_disc("plaster", sun + Vector3(0, 0, 0.1), 1.25, GILT * 1.05, up)
	for s: float in [-1.0, 1.0]:  # 감은 눈
		for i in 6:
			var a := PI * i / 6.0
			var b := PI * (i + 1) / 6.0
			var e := sun + Vector3(0.45 * s, 0, 0.16) + up * 0.18
			_quad1("planks", e + Vector3(cos(a) * 0.26, 0, 0) - up * sin(a) * 0.16, e + Vector3(cos(b) * 0.26, 0, 0) - up * sin(b) * 0.16, e + Vector3(cos(b) * 0.2, 0, 0) - up * sin(b) * 0.09, e + Vector3(cos(a) * 0.2, 0, 0) - up * sin(a) * 0.09, Vector3(0, 0, 1), Color(0.3, 0.2, 0.12))
	_box("planks", sun - up * 0.5 + Vector3(0, 0, 0.17), Vector3(0.26, 0.035, 0.02), Basis(), Color(0.3, 0.2, 0.12), "planks")
	for i in 14:  # 해 아래의 지평선(종이 물결)
		var x := -1.7 + 3.4 * i / 13.0
		_box("plaster", o + Vector3(x, 3.42 + 0.1 * (i % 2), 0.05 + 0.03 * (i % 3)), Vector3(0.2, 0.3, 0.04), Basis(Vector3(0, 0, 1), 0.2 * (1 if i % 2 else -1)), CLOTH[2] * (0.8 + 0.14 * (i % 3)), "plaster")
	for s: float in [-1.0, 1.0]:  # 네 귀퉁이 장대와 깃발 줄
		_cyl("planks", o + Vector3(3.6 * s, 1.4, 0.95), 0.07, 3.0, 6, 0.8)
		_box("plaster", o + Vector3(3.6 * s, 4.45, 0.95), Vector3(0.12, 0.12, 0.12), Basis(Vector3(0, 0, 1), PI / 4.0), GILT, "plaster")
		_garland(o + Vector3(3.6 * s, 4.3, 0.95), o + Vector3(1.3 * s, 5.2, 0.0), 0.5, 7)


func _garland(a: Vector3, b: Vector3, sag: float, n: int) -> void:
	var pt := func(t: float) -> Vector3: return a.lerp(b, t) - Vector3(0, sag * 4.0 * t * (1.0 - t), 0)
	var ax := (b - a).normalized()
	for i in n:
		var p0: Vector3 = pt.call(float(i) / n)
		var p1: Vector3 = pt.call(float(i + 1) / n)
		_quad1("planks", p0, p1, p1 - Vector3(0, 0.05, 0), p0 - Vector3(0, 0.05, 0), Vector3(0, 0.3, 1), Color.WHITE * 0.5)
		var m := p0.lerp(p1, 0.5)
		var w := minf(0.3, p0.distance_to(p1) * 0.42)
		var c: Color = CLOTH[i % CLOTH.size()]
		_tri("plaster", m - ax * w - Vector3(0, 0.04, 0), m + ax * w - Vector3(0, 0.04, 0), m + Vector3(0.05, -0.62, 0.08), Vector3(0, 0.3, 1), c, c, c * 0.82)


func _p_garland(p: Dictionary) -> void:
	var a := Vector3(float(p["x0"]), float(p["y"]), float(p["z0"]))
	var b := Vector3(float(p["x1"]), float(p.get("y1", p["y"])), float(p["z1"]))
	_garland(a, b, float(p.get("sag", 1.0)), maxi(4, roundi(a.distance_to(b) / 0.95)))


func _p_balustrade(p: Dictionary) -> void:
	if p.has("z0"):  # 남북으로 놓인 난간(다리 양옆) {x, z0, z1, y, "y1"}
		_rail_ns(float(p["x"]), float(p["z0"]), float(p["z1"]), float(p.get("y", 2.0)), float(p.get("y1", p.get("y", 2.0))))
		return
	var x0 := float(p["x0"])
	var x1 := float(p["x1"])
	var z := float(p["z"])
	var y := float(p.get("y", 2.0))
	_box("carved", Vector3((x0 + x1) * 0.5, y + 0.62, z), Vector3((x1 - x0) * 0.5, 0.07, 0.13), Basis(), Color.WHITE, "block_top")
	_box("carved", Vector3((x0 + x1) * 0.5, y + 0.06, z), Vector3((x1 - x0) * 0.5, 0.06, 0.12), Basis(), Color.WHITE * 0.85, "block_top")
	var n := maxi(2, roundi((x1 - x0) / 0.38))
	for i in n:
		_cyl("carved", Vector3(lerpf(x0, x1, (i + 0.5) / n), y + 0.1, z), 0.07, 0.48, 6, 0.8)
	for x: float in [x0, x1]:
		_box("carved", Vector3(x, y + 0.42, z), Vector3(0.2, 0.42, 0.2), Basis(), Color.WHITE, "block_top")
		_box("carved", Vector3(x, y + 0.92, z), Vector3(0.13, 0.1, 0.13), Basis(Vector3.UP, PI / 4.0), Color.WHITE * 1.05, "block_top")


## 다리 남쪽 면: 어두운 홍예 구멍 + 돌 고리
func _p_arches(p: Dictionary) -> void:
	var cx := (float(p["x0"]) + float(p["x1"])) * 0.5
	var r := (float(p["x1"]) - float(p["x0"])) * 0.5 - 0.15
	var z := float(p["z"]) + 0.05
	var bot := float(p.get("bot", 0.0))
	var hgt := float(p["top"]) - 0.32 - bot
	var n := 16
	for i in n:
		var a := PI * i / n
		var b := PI * (i + 1) / n
		var f := func(t: float, k: float) -> Vector3: return Vector3(cx + cos(t) * r * k, bot + sin(t) * hgt * (k + (k - 1.0) * 0.6), z)
		_tri("void", Vector3(cx, bot, z), f.call(a, 1.0), f.call(b, 1.0), Vector3(0, 0, 1), Color.WHITE, Color.WHITE, Color.WHITE)
		_quad1("carved", f.call(a, 1.0) + Vector3(0, 0, 0.04), f.call(b, 1.0) + Vector3(0, 0, 0.04), f.call(b, 1.13) + Vector3(0, 0, 0.04), f.call(a, 1.13) + Vector3(0, 0, 0.04), Vector3(0, 0, 1), Color.WHITE * (0.95 if i % 2 else 1.08))


## 해시계 광장: 탑 발치에서 부챗살로 뻗은 시각 눈금과 둥근 테
func _p_hours(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), float(p["y"]) + 0.045, float(p["z"]))
	var r := float(p["r"])
	var n := int(p.get("n", 12))
	var dk := Color(0.42, 0.42, 0.46)
	for i in range(n + 1):
		var a := PI * i / n
		var d := Vector3(cos(a), 0, sin(a))
		var t := Vector3(-d.z, 0, d.x)
		var w := 0.16 if i % 3 == 0 else 0.08
		_quad1("carved", o + d * 4.0 - t * w, o + d * 4.0 + t * w, o + d * r + t * w, o + d * r - t * w, Vector3.UP, dk)
		if i % 3 == 0:
			_quad1("carved", o + d * (r - 1.2) - t * 0.55, o + d * (r - 1.2) + t * 0.55, o + d * (r + 0.5) , o + d * (r + 0.5), Vector3.UP, GILT * 0.8)
	for q: Array in [[r * 0.5, 0.1], [r - 1.6, 0.14], [r, 0.22]]:
		var m := 72
		for i in m:
			var a := PI * i / m
			var b := PI * (i + 1) / m
			var d0 := Vector3(cos(a), 0, sin(a))
			var d1 := Vector3(cos(b), 0, sin(b))
			_quad1("carved", o + d0 * (float(q[0]) - float(q[1])), o + d1 * (float(q[0]) - float(q[1])), o + d1 * (float(q[0]) + float(q[1])), o + d0 * (float(q[0]) + float(q[1])), Vector3.UP, dk)


func _rail_ns(x: float, z0: float, z1: float, y0: float, y1: float) -> void:
	var n := maxi(2, roundi((z1 - z0) / 2.0))
	for i in n:
		var a := Vector3(x, lerpf(y0, y1, float(i) / n), lerpf(z0, z1, float(i) / n))
		var b := Vector3(x, lerpf(y0, y1, float(i + 1) / n), lerpf(z0, z1, float(i + 1) / n))
		var o := Vector3(0.13, 0, 0)
		_quad1("plaster", a - o + Vector3(0, 0.7, 0), a + o + Vector3(0, 0.7, 0), b + o + Vector3(0, 0.7, 0), b - o + Vector3(0, 0.7, 0), Vector3.UP, WHITE_STONE)
		for s: float in [-1.0, 1.0]:
			_quad1("plaster", a + o * s + Vector3(0, 0.7, 0), b + o * s + Vector3(0, 0.7, 0), b + o * s + Vector3(0, 0.05, 0), a + o * s + Vector3(0, 0.05, 0), Vector3(s, 0.2, 0), WHITE_STONE * 0.74)
	for i in n + 1:
		var c := Vector3(x, lerpf(y0, y1, float(i) / n), lerpf(z0, z1, float(i) / n))
		_box("plaster", c + Vector3(0, 0.45, 0), Vector3(0.2, 0.45, 0.2), Basis(), WHITE_STONE * 0.9, "plaster")
		_box("plaster", c + Vector3(0, 0.96, 0), Vector3(0.25, 0.06, 0.25), Basis(), WHITE_STONE, "plaster")


const WHITE_STONE := Color(1.18, 1.16, 1.1)


## 둥근 회랑: 흰 기둥 고리와 홍예 {x, z, r, n, "h", "gaps": 비울 기둥 사이 번호}
func _p_ring_arcade(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), 0, float(p["z"]))
	var r := float(p["r"])
	var n := int(p["n"])
	var h := float(p.get("h", 2.5))
	var y := float(p["y"])
	for i in n:
		var a := TAU * (i + 0.5) / n
		var b := TAU * (i + 1.5) / n
		var c0 := o + Vector3(cos(a) * r, y, sin(a) * r)
		var c1 := o + Vector3(cos(b) * r, y, sin(b) * r)
		_box("plaster", c0 + Vector3(0, 0.12, 0), Vector3(0.3, 0.12, 0.3), Basis(), WHITE_STONE * 0.86, "plaster")
		_cyl("plaster", c0 + Vector3(0, 0.24, 0), 0.17, h - 0.5, 10, 0.88, WHITE_STONE)
		_box("plaster", c0 + Vector3(0, h - 0.2, 0), Vector3(0.28, 0.09, 0.28), Basis(), WHITE_STONE, "plaster")
		var out := ((c0 + c1) * 0.5 - o - Vector3(0, y, 0)).normalized()
		for s: float in [1.0, -1.0]:  # 홍예 면(안쪽·바깥쪽)
			var off := out * 0.16 * s
			var m := 8
			for k in m:
				var t0 := float(k) / m
				var t1 := float(k + 1) / m
				var q0 := c0.lerp(c1, t0) + off
				var q1 := c0.lerp(c1, t1) + off
				var up0 := h - 0.12 + 0.62 * sin(PI * t0)
				var up1 := h - 0.12 + 0.62 * sin(PI * t1)
				_quad1("plaster", q0 + Vector3(0, h + 0.86, 0), q1 + Vector3(0, h + 0.86, 0), q1 + Vector3(0, up1, 0), q0 + Vector3(0, up0, 0), out * s + Vector3(0, 0.25, 0), WHITE_STONE * (0.95 if s > 0.0 else 0.84))
		var w := out * 0.3
		_quad1("plaster", c0 - w + Vector3(0, h + 0.88, 0), c1 - w + Vector3(0, h + 0.88, 0), c1 + w + Vector3(0, h + 0.88, 0), c0 + w + Vector3(0, h + 0.88, 0), Vector3.UP, WHITE_STONE * 1.04)


## 침상 줄: 돌 받침에 흰 홑이불과 베개 {"cells": [[x, y]…], "y"}
func _p_cots(p: Dictionary) -> void:
	for c: Array in p["cells"]:
		var o := Vector3(float(c[0]) + 0.5, float(p["y"]), float(c[1]) + 0.5)
		var k := 0.86 + 0.1 * float(absi(hash(Vector2i(int(c[0]), int(c[1])))) % 3)
		_box("carved", o + Vector3(0, 0.16, 0), Vector3(0.36, 0.16, 0.62), Basis(), Color.WHITE * 0.7, "block_top")
		_box("plaster", o + Vector3(0, 0.38, 0.06), Vector3(0.34, 0.07, 0.54), Basis(), Color(1.0, 0.98, 0.94) * k, "plaster")
		_box("plaster", o + Vector3(0, 0.46, 0.16), Vector3(0.35, 0.03, 0.42), Basis(), Color(0.74, 0.8, 0.9) * k, "plaster")
		_box("plaster", o + Vector3(0, 0.49, -0.42), Vector3(0.24, 0.07, 0.13), Basis(), Color(1.12, 1.1, 1.04) * k, "plaster")


## 바닥에 놋쇠로 새긴 별자리 {x, z, rx, rz, seed}
func _p_constellation(p: Dictionary) -> void:
	var o := Vector3(float(p["x"]), _y(p, float(p["x"]), float(p["z"])) + 0.05, float(p["z"]))
	var rx := float(p["rx"])
	var rz := float(p["rz"])
	for i in 72:
		for q: Array in [[1.0, 0.03], [0.93, 0.012]]:
			var a := TAU * i / 72.0
			var b := TAU * (i + 1) / 72.0
			var d0 := Vector3(cos(a) * rx, 0, sin(a) * rz)
			var d1 := Vector3(cos(b) * rx, 0, sin(b) * rz)
			_quad1("plaster", o + d0 * (float(q[0]) - float(q[1])), o + d1 * (float(q[0]) - float(q[1])), o + d1 * float(q[0]), o + d0 * float(q[0]), Vector3.UP, GILT * 0.62)
	var rnd := RandomNumberGenerator.new()
	rnd.seed = int(p.get("seed", 1))
	var last := Vector3.INF
	for i in 26:
		var a := i * 2.4
		var k := sqrt((i + 0.5) / 26.0) * 0.86
		var c := o + Vector3(cos(a) * rx * k + rnd.randf_range(-0.5, 0.5), 0.01, sin(a) * rz * k + rnd.randf_range(-0.3, 0.3))
		var s := rnd.randf_range(0.12, 0.3)
		for j in 4:
			var u := Vector3(cos(j * PI * 0.5), 0, sin(j * PI * 0.5))
			var v := Vector3(cos((j + 0.5) * PI * 0.5), 0, sin((j + 0.5) * PI * 0.5)) * 0.3
			var w := Vector3(cos((j - 0.5) * PI * 0.5), 0, sin((j - 0.5) * PI * 0.5)) * 0.3
			_quad1("plaster", c, c + w * s, c + u * s, c + v * s, Vector3.UP, GILT * 0.95)
		if i % 6 != 0 and last.is_finite() and c.distance_to(last) < 5.5:
			var t := (c - last).cross(Vector3.UP).normalized() * 0.025
			_quad1("plaster", last - t, last + t, c + t, c - t, Vector3.UP, GILT * 0.45)
		last = c


## 성벽 앞에 기둥으로 받친 집 {x, z(벽면), y(바닥), w, "h", "d", "ground": 기둥이 딛는 땅 높이, "key", "lit"} — 외쪽 지붕이 벽에 기댄다(2026-12-29 — 벽에 박힌 박공을 고침)
func _p_hanger(p: Dictionary) -> void:
	var x := float(p["x"])
	var z := float(p["z"])
	var y := float(p["y"])
	var w := float(p["w"]) * 0.5
	var h := float(p.get("h", 1.7))
	var d := float(p.get("d", 1.5))
	var ground := float(p.get("ground", 2.0))
	var wood := Color(0.62, 0.52, 0.44)
	var wall: Color = [Color(0.95, 0.88, 0.74), Color(0.86, 0.74, 0.62), Color(0.78, 0.82, 0.78)][absi(roundi(x)) % 3]
	var rc: Color = {"shingle": Color(0.72, 0.5, 0.4), "tile": Color(0.8, 0.5, 0.42), "slate": Color(0.5, 0.62, 0.78), "thatch": Color(1.0, 0.86, 0.56)}[p.get("key", "shingle")]
	var f := z + d + 0.02
	_box("planks", Vector3(x, y - 0.1, z + d * 0.5 + 0.1), Vector3(w + 0.22, 0.1, d * 0.5 + 0.2), Basis(), wood, "planks")
	_box("plaster", Vector3(x, y + h * 0.5, z + d * 0.5), Vector3(w, h * 0.5, d * 0.5), Basis(), wall, "plaster")
	var n := maxi(1, roundi(w * 2.0 / 1.3))
	for i in n + 1:  # 뼈대와 땅까지 내려온 기둥·가새
		var bx := lerpf(x - w, x + w, float(i) / n)
		_box("planks", Vector3(bx, y + h * 0.5, f), Vector3(0.07, h * 0.5, 0.05), Basis(), wood * 0.8, "planks")
		_box("planks", Vector3(bx, (y - 0.2 + ground) * 0.5, z + d), Vector3(0.1, (y - 0.2 - ground) * 0.5, 0.1), Basis(), wood * 0.75, "planks")
		_box("block_top", Vector3(bx, ground + 0.08, z + d), Vector3(0.18, 0.1, 0.18), Basis(), Color(0.8, 0.8, 0.8), "block_top")
		if i < n:
			var nx := lerpf(x - w, x + w, (i + 1.0) / n)
			var a := Vector3(bx if i % 2 == 0 else nx, ground + 0.3, z + d)
			var b := Vector3(nx if i % 2 == 0 else bx, y - 0.25, z + d)
			_box("planks", (a + b) * 0.5, Vector3(0.05, 0.05, a.distance_to(b) * 0.5), Basis.looking_at((b - a).normalized(), Vector3.BACK), wood * 0.62, "planks")
	for k: float in [0.04, 0.45, 0.97]:
		_box("planks", Vector3(x, y + h * k, f), Vector3(w, 0.06, 0.05), Basis(), wood * 0.8, "planks")
	for i in n:  # 창과 덧문
		var c := Vector3(lerpf(x - w, x + w, (i + 0.5) / n), y + h * 0.7, f + 0.02)
		_box("planks", c, Vector3(0.27, 0.27, 0.03), Basis(), wood * 0.7, "planks")
		var gk := "glass_lit" if bool(p.get("lit", false)) and i % 2 == 0 else "glass"
		_box(gk, c + Vector3(0, 0, 0.03), Vector3(0.2, 0.2, 0.01), Basis(), Color.WHITE, gk)
	# 외쪽 지붕: 벽에서 남쪽 처마로 내려온다 — 너와 다섯 줄
	var hi := y + h + 0.42 + d * 0.32
	var ro := w + 0.26
	for k in 5:
		var t0 := k / 5.0
		var t1 := (k + 1) / 5.0
		var z0 := lerpf(z - 0.02, f + 0.34, t0)
		var z1 := lerpf(z - 0.02, f + 0.34, t1) + 0.05
		var y0 := lerpf(hi, y + h - 0.06, t0)
		var y1 := lerpf(hi, y + h - 0.06, t1) + 0.05
		var c := rc * (0.9 + 0.07 * ((k * 3 + absi(roundi(x))) % 4))
		c.a = 1.0
		_quad1("planks", Vector3(x - ro, y0, z0), Vector3(x + ro, y0, z0), Vector3(x + ro, y1, z1), Vector3(x - ro, y1, z1), Vector3(0, 0.9, 0.4), c)
		_quad1("planks", Vector3(x - ro, y1, z1), Vector3(x + ro, y1, z1), Vector3(x + ro, y1 - 0.12, z1), Vector3(x - ro, y1 - 0.12, z1), Vector3(0, 0, 1), rc * 0.45)
	_box("block_top", Vector3(x, hi + 0.03, z + 0.06), Vector3(ro, 0.07, 0.09), Basis(), Color(0.75, 0.75, 0.75), "block_top")  # 벽에 물린 물끊기
	for s: float in [-1.0, 1.0]:  # 옆 세모 벽
		_tri("plaster", Vector3(x + s * w, y + h, z), Vector3(x + s * w, y + h, f), Vector3(x + s * w, hi - 0.1, z), Vector3(s, 0, 0), wall, wall, wall * 0.9)
	_box("masonry", Vector3(x + w * 0.55, hi + 0.18, z + d * 0.34), Vector3(0.16, 0.42, 0.16), Basis(), Color(0.8, 0.8, 0.8), "block_top")  # 굴뚝
