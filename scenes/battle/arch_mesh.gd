extends "res://scenes/battle/furniture_mesh.gd"
## 큰 건축 덩어리(2026-12-28 — 사용자: 칼레단이 왕도 같지 않다, 거인의 돌계단이 이름값을 못 한다). map_movers "grand"가 부른다.
## 왕도: cathedral_crown(지붕 위 돔·첨탑) · twin_spires(정면 쌍탑) · triumph(개선문) · obelisk · banner_pole
## 거인: giant_riser(큰 돌 앞면 띠) · pylon(화로 기둥) · giant_head·giant_legs(무너진 거상) · ruin_columns(부러진 열주) · timber_crane(통나무 비계 + 기중기)

const BLUE := Color(0.1, 0.19, 0.36)
const GRANITE := Color(0.41, 0.39, 0.345)
const LOG := Color(0.23, 0.15, 0.09)


## 비늘 지붕 원뿔·돔: 켜마다 처마 그늘이 지게 쌓는다
func _scale_cone(base: Vector3, prof: Array, n: int, col: Color) -> void:
	for j in prof.size() - 1:
		var r0 := float(prof[j][0])
		var r1 := float(prof[j + 1][0])
		var y0 := float(prof[j][1])
		var y1 := float(prof[j + 1][1])
		for i in n:
			var a := TAU * i / n
			var b := TAU * (i + 1) / n
			var d0 := Vector3(cos(a), 0, sin(a))
			var d1 := Vector3(cos(b), 0, sin(b))
			var m := (d0 + d1).normalized()
			var lit := 0.82 - 0.42 * m.x + 0.12 * m.z
			var c := col * lit * (1.0 if (i + j) % 2 == 0 else 0.9)
			_quad("m", base + d0 * r0 + Vector3.UP * y0, base + d1 * r0 + Vector3.UP * y0, base + d1 * r1 + Vector3.UP * y1, base + d0 * r1 + Vector3.UP * y1, m + Vector3.UP * 0.8, [c * 0.72, c * 0.72, c * 1.2, c * 1.2])


func _arch_window(c: Vector3, w: float, h: float, lit := true) -> void:
	var g := Color(1.35, 0.86, 0.36) if lit else Color(0.09, 0.15, 0.24)
	box(c + Vector3(0, h * 0.5, 0), Vector3(w + 0.09, h * 0.5 + 0.07, 0.03), STONE * 1.1)
	var n := 8
	for i in n:
		var a := PI * i / n
		var b := PI * (i + 1) / n
		_tri("m", c + Vector3(0, h, 0.03), c + Vector3(cos(a) * (w + 0.09), h + sin(a) * (w + 0.09), 0.03), c + Vector3(cos(b) * (w + 0.09), h + sin(b) * (w + 0.09), 0.03), Vector3(0, 0, 1), STONE * 1.1, STONE * 1.1, STONE * 1.1)
		_tri("m", c + Vector3(0, h, 0.05), c + Vector3(cos(a) * w, h + sin(a) * w, 0.05), c + Vector3(cos(b) * w, h + sin(b) * w, 0.05), Vector3(0, 0, 1), g, g * 0.8, g * 0.8)
	_quad("m", c + Vector3(-w, 0.05, 0.05), c + Vector3(w, 0.05, 0.05), c + Vector3(w, h, 0.05), c + Vector3(-w, h, 0.05), Vector3(0, 0, 1), [g * 0.75, g * 0.75, g, g])
	box(c + Vector3(0, h * 0.55, 0.06), Vector3(0.025, h * 0.55 + w * 0.7, 0.012), LINE * 2.0)
	box(c + Vector3(0, h * 0.6, 0.06), Vector3(w, 0.025, 0.012), LINE * 2.0)


func finial(c: Vector3, k: float) -> void:
	ball(c, 0.16 * k, GOLD)
	bar(c, c + Vector3(0, 0.75 * k, 0), 0.05 * k, GOLD_D)
	ball(c + Vector3(0, 0.42 * k, 0), 0.09 * k, GOLD_L)
	for i in 8:
		var a := TAU * i / 8.0
		bar(c + Vector3(0, 0.82 * k, 0), c + Vector3(cos(a) * 0.24 * k, 0.82 * k + sin(a) * 0.24 * k, 0), 0.03 * k, GOLD_L)
	ball(c + Vector3(0, 0.82 * k, 0), 0.12 * k, GOLD_L)


## 흰 첨탑 하나: 기둥 몸(h) + 종창 + 난간 띠 + 푸른 원뿔 + 금 해
func spire(at: Vector3, r: float, h: float, cone: float, col := BLUE, lit := true) -> void:
	lathe("whitestone", at, [[r * 1.18, 0.0], [r * 1.18, 0.35], [r, 0.5], [r, h - 0.35], [r * 1.22, h - 0.1], [r * 1.22, h + 0.16]], 14, _w(1.05))
	for y: float in [h * 0.36, h * 0.7]:
		lathe("block_top", at, [[r * 1.08, y], [r * 1.08, y + 0.13], [r, y + 0.13]], 14, _w(1.1))
	for q: float in [-0.75, 0.0, 0.75]:
		var u := Vector3(sin(q), 0, cos(q))
		if q == 0.0:
			_arch_window(at + Vector3(0, h * 0.76, r + 0.02), r * 0.3, h * 0.12 + 0.25, lit)
			_arch_window(at + Vector3(0, h * 0.42, r + 0.02), r * 0.22, h * 0.1 + 0.2, lit)
		else:
			box(at + u * (r + 0.01) + Vector3(0, h * 0.82, 0), Vector3(0.1, 0.36, 0.03), Color(0.1, 0.15, 0.24), Basis(Vector3.UP, q))
	lathe("m", at, [[r * 1.3, h + 0.16], [r * 1.3, h + 0.24]], 14, GOLD)
	_scale_cone(at + Vector3(0, h + 0.22, 0), [[r * 1.36, 0.0], [r * 1.0, cone * 0.2], [r * 0.7, cone * 0.45], [r * 0.4, cone * 0.7], [0.05, cone]], 14, col)
	finial(at + Vector3(0, h + 0.22 + cone, 0), clampf(r, 0.6, 1.1))


## 평평한 큰 지붕 위에 얹는 관: {"w", "d": 지붕 너비·깊이, "r": 돔 반지름} — 가운데 금 갈비 돔 + 네 귀 첨탑 + 정면 시계 박공
func cathedral_crown(d: Dictionary) -> void:
	var w := float(d.get("w", 26.0)) * 0.5
	var dp := float(d.get("d", 12.0)) * 0.5
	var r := float(d.get("r", 4.6))
	var c := Vector3(0, 0, float(d.get("cz", 0.4)))
	lathe("whitestone", c, [[r * 1.24, 0.0], [r * 1.24, 0.5], [r * 1.08, 0.7], [r * 1.02, 2.3], [r * 1.14, 2.45], [r * 1.14, 2.7]], 32, _w(1.05))
	for i in 32:  # 돔받이 기둥과 창
		var a := TAU * i / 32.0
		var u := Vector3(cos(a), 0, sin(a))
		if u.z > -0.1:
			bar(c + u * r * 1.07 + Vector3(0, 0.7, 0), c + u * r * 1.07 + Vector3(0, 2.4, 0), 0.13, STONE * 1.25)
			var b := a + TAU / 64.0
			var v := Vector3(cos(b), 0, sin(b))
			box(c + v * (r * 1.045) + Vector3(0, 1.5, 0), Vector3(0.17, 0.48, 0.03), Color(1.2, 0.76, 0.34), Basis(Vector3.UP, PI * 0.5 - b))
	lathe("m", c, [[r * 1.17, 2.7], [r * 1.17, 2.84]], 32, GOLD)
	var prof := []
	for j in 9:
		var t := PI * 0.5 * j / 8.0
		prof.append([maxf(cos(t) * r * 1.06, 0.55), 2.8 + sin(t) * r * 1.02])
	_scale_cone(c, prof, 32, BLUE)
	for i in 16:  # 금 갈비
		var a := TAU * i / 16.0
		var u := Vector3(cos(a), 0, sin(a))
		if u.z < -0.45:
			continue
		for j in 8:
			bar(c + u * float(prof[j][0]) * 1.01 + Vector3(0, float(prof[j][1]), 0), c + u * float(prof[j + 1][0]) * 1.01 + Vector3(0, float(prof[j + 1][1]) + 0.02, 0), 0.075, GOLD)
	var top := c + Vector3(0, 2.8 + r * 1.0, 0)
	lathe("whitestone", top, [[0.9, 0.0], [0.72, 0.15], [0.72, 1.0], [0.9, 1.1]], 12, _w(1.1))
	for i in 6:
		var a := PI * (0.08 + 0.84 * i / 5.0)
		box(top + Vector3(cos(a) * 0.73, 0.55, sin(a) * 0.73), Vector3(0.1, 0.32, 0.03), Color(1.5, 1.0, 0.45), Basis(Vector3.UP, PI * 0.5 - a))
	_scale_cone(top + Vector3(0, 1.1, 0), [[1.0, 0.0], [0.6, 0.5], [0.05, 1.3]], 12, BLUE)
	finial(top + Vector3(0, 2.4, 0), 1.7)
	for s: float in [-1.0, 1.0]:
		spire(Vector3(s * (w - 1.3), 0, dp - 1.2), 1.05, 4.6, 4.0)
		spire(Vector3(s * (w - 1.3), 0, -dp + 1.4), 0.85, 2.0, 2.8)
		spire(Vector3(s * (r + 2.0), 0, dp - 0.9), 0.6, 2.6, 2.3)
		for k in 5:  # 난간을 따라 선 상
			var x: float = s * lerpf(r + 3.2, w - 3.0, k / 4.0)
			if k % 2 == 0:
				_statue_small(Vector3(x, 0.2, dp - 0.3), 0.8)
	if d.get("clock", true):  # 정면 박공 + 해시계 얼굴
		var z := dp + 0.1
		_box("whitestone", Vector3(0, 1.2, z - 0.5), Vector3(3.0, 1.3, 0.5), Basis(), _w(1.06), "block_top")
		_tri("whitestone", Vector3(-3.3, 2.5, z + 0.05), Vector3(3.3, 2.5, z + 0.05), Vector3(0, 4.6, z + 0.05), Vector3(0, 0, 1), _w(1.12), _w(1.12), _w(1.2))
		for s: float in [-1.0, 1.0]:
			bar(Vector3(s * 3.4, 2.45, z + 0.08), Vector3(0, 4.7, z + 0.08), 0.16, GOLD)
			lathe("whitestone", Vector3(s * 2.55, 0, z), [[0.36, 0.0], [0.27, 0.2], [0.24, 2.2], [0.36, 2.45]], 10, _w(1.15))
		bar(Vector3(-3.4, 2.45, z + 0.08), Vector3(3.4, 2.45, z + 0.08), 0.15, GOLD)
		disc(Vector3(0, 1.6, z + 0.06), 1.5, 0.08, STONE * 1.35, 36)
		ring(Vector3(0, 1.6, z + 0.12), 1.42, 0.12, 0.1, GOLD, Basis(Vector3(1, 0, 0), PI * 0.5), 36)
		sun_face(Vector3(0, 1.6, z + 0.14), 0.62)
		for h in 12:
			var a := TAU * h / 12.0
			box(Vector3(sin(a) * 1.18, 1.6 + cos(a) * 1.18, z + 0.16), Vector3(0.045, 0.12, 0.02), LINE * 1.5, Basis(Vector3(0, 0, 1), -a))
		finial(Vector3(0, 4.7, z), 1.2)


func _statue_small(p: Vector3, k: float) -> void:
	_box("whitestone", p + Vector3(0, 0.3 * k, 0), Vector3(0.3, 0.3, 0.3) * k, Basis(), _w(1.0), "block_top")
	lathe("m", p + Vector3(0, 0.6 * k, 0), [[0.27 * k, 0.0], [0.19 * k, 0.5 * k], [0.24 * k, 0.95 * k], [0.08 * k, 1.12 * k]], 9, IVORY * 0.85, 0.75)
	ball(p + Vector3(0, 1.85 * k, 0.02), 0.13 * k, IVORY)
	bar(p + Vector3(0.24 * k, 0.6 * k, 0.12), p + Vector3(0.24 * k, 2.15 * k, 0.12), 0.03, GOLD)


## 정면 양끝 쌍탑: {"w": 두 탑 사이, "h": 높이, "r"}
func twin_spires(d: Dictionary) -> void:
	for s: float in [-1.0, 1.0]:
		spire(Vector3(s * float(d.get("w", 26.0)) * 0.5, 0, 0), float(d.get("r", 1.25)), float(d.get("h", 13.0)), float(d.get("cone", 4.6)))


## 개선문(남쪽을 본다): {"w": 안쪽 너비, "h"} — 기둥 둘은 데이터가 막는다
func triumph(d: Dictionary) -> void:
	var w := float(d.get("w", 5.0)) * 0.5
	var h := float(d.get("h", 4.6))
	var pw := float(d.get("pw", 1.0))
	for s: float in [-1.0, 1.0]:
		var x := s * (w + pw)
		_box("whitestone", Vector3(x, h * 0.5, 0), Vector3(pw, h * 0.5, 0.8), Basis(), _w(1.05), "block_top")
		_box("whitestone", Vector3(x, 0.3, 0), Vector3(pw + 0.16, 0.3, 0.96), Basis(), _w(0.95), "block_top")
		_box("whitestone", Vector3(x, h * 0.62, 0.02), Vector3(pw + 0.1, 0.12, 0.88), Basis(), _w(1.12), "block_top")
		for q: float in [-0.62, 0.62]:
			lathe("whitestone", Vector3(x + q * pw, 0.6, 0.95), [[0.24, 0.0], [0.17, 0.15], [0.15, h * 0.62 - 0.9], [0.26, h * 0.62 - 0.7]], 9, _w(1.18))
		disc(Vector3(x, h * 0.8, 0.83), 0.42, 0.07, GOLD, 18)
	var n := 14
	for i in n:  # 아치 밑면·앞면
		var a := PI * i / n
		var b := PI * (i + 1) / n
		var y0 := h * 0.62
		var ry := h * 0.34
		var p := func(t: float, z: float) -> Vector3: return Vector3(cos(t) * w, y0 + sin(t) * ry, z)
		_quad1("whitestone", p.call(a, 0.8), p.call(b, 0.8), p.call(b, -0.8), p.call(a, -0.8), Vector3(0, -1, 0.4), _w(0.6))
		_quad1("whitestone", p.call(a, 0.8), p.call(b, 0.8), Vector3(cos(b) * w, h, 0.8), Vector3(cos(a) * w, h, 0.8), Vector3(0, 0, 1), _w(1.05))
		_quad1("m", p.call(a, 0.83), p.call(b, 0.83), p.call(b, 0.83) * Vector3(1.0, 1.0, 1.0) + Vector3(cos(b) * 0.24, sin(b) * 0.24, 0), p.call(a, 0.83) + Vector3(cos(a) * 0.24, sin(a) * 0.24, 0), Vector3(0, 0, 1), GOLD * (1.1 if i % 2 else 0.85))
	var tw := w + pw * 2.0
	_box("whitestone", Vector3(0, h + 0.55, 0), Vector3(tw + 0.1, 0.55, 0.85), Basis(), _w(1.08), "block_top")
	_box("whitestone", Vector3(0, h + 1.18, 0), Vector3(tw + 0.34, 0.1, 1.05), Basis(), _w(1.2), "block_top")
	_box("whitestone", Vector3(0, h + 0.03, 0), Vector3(tw + 0.24, 0.08, 0.97), Basis(), _w(1.15), "block_top")
	for i in 9:
		disc(Vector3(lerpf(-tw + 0.5, tw - 0.5, i / 8.0), h + 0.55, 0.88), 0.2, 0.05, GOLD_D if i % 2 else GOLD, 10)
	for s: float in [-1.0, 1.0]:
		_statue_small(Vector3(s * (w + pw), h + 1.26, 0), 1.05)
	sun_face(Vector3(0, h + 1.9, 0.1), 0.62)


## 오벨리스크: {"h"}
func obelisk(d: Dictionary) -> void:
	var h := float(d.get("h", 5.0))
	_box("whitestone", Vector3(0, 0.25, 0), Vector3(0.75, 0.25, 0.75), Basis(), _w(1.0), "block_top")
	_box("whitestone", Vector3(0, 0.75, 0), Vector3(0.52, 0.28, 0.52), Basis(), _w(1.1), "block_top")
	var q := Basis(Vector3.UP, PI * 0.25)
	for i in 4:
		var a: Vector3 = q * (Basis(Vector3.UP, PI * 0.5 * i) * Vector3(0, 0, 1))
		var b: Vector3 = q * (Basis(Vector3.UP, PI * 0.5 * (i + 1)) * Vector3(0, 0, 1))
		var m := (a + b).normalized()
		_quad1("whitestone", a * 0.5 + Vector3(0, 1.0, 0), b * 0.5 + Vector3(0, 1.0, 0), b * 0.3 + Vector3(0, h, 0), a * 0.3 + Vector3(0, h, 0), m, _w(1.12))
		_tri("m", a * 0.3 + Vector3(0, h, 0), b * 0.3 + Vector3(0, h, 0), Vector3(0, h + 0.65, 0), m + Vector3.UP * 0.4, GOLD, GOLD, GOLD_L)
	for i in 5:
		box(Vector3(0, 1.5 + i * (h - 2.2) / 5.0, 0.37 - i * 0.022), Vector3(0.12, 0.05, 0.03), GOLD_D)
	disc(Vector3(0, 0.76, 0.54), 0.2, 0.05, GOLD, 14)


## 긴 깃발 장대: {"h", "col"}
func banner_pole(d: Dictionary) -> void:
	var h := float(d.get("h", 4.6))
	var col: Color = _c(d.get("col"), Color(0.11, 0.2, 0.4))
	lathe("whitestone", Vector3.ZERO, [[0.34, 0.0], [0.34, 0.3], [0.2, 0.42], [0.0, 0.42]], 10, _w(1.05))
	bar(Vector3(0, 0.3, 0), Vector3(0, h, 0), 0.06, GOLD_D)
	ball(Vector3(0, h + 0.08, 0), 0.13, GOLD_L)
	bar(Vector3(-0.46, h - 0.25, 0.08), Vector3(0.46, h - 0.25, 0.08), 0.045, GOLD)
	var l := h * 0.55
	for i in 6:
		var x0 := -0.42 + 0.14 * i
		var z0 := 0.1 + 0.05 * sin(i * 1.7)
		var z1 := 0.1 + 0.05 * sin((i + 1) * 1.7)
		var k := 0.85 + 0.25 * (i % 2)
		var tip0 := h - 0.27 - l - 0.3 * (1.0 - absf(x0) / 0.42)
		var tip1 := h - 0.27 - l - 0.3 * (1.0 - absf(x0 + 0.14) / 0.42)
		_quad("m", Vector3(x0, h - 0.27, z0), Vector3(x0 + 0.14, h - 0.27, z1), Vector3(x0 + 0.14, tip1, z1), Vector3(x0, tip0, z0), Vector3(0, 0, 1), [col * k * 1.2, col * k * 1.2, col * k * 0.8, col * k * 0.8])
	sun_face(Vector3(0, h - 0.95, 0.2), 0.26)


# ── 거인의 돌계단 ─────────────────────────────────
## 단 앞면을 덮는 큰 돌 띠(남쪽을 본다): {"w": 너비, "h": 높이, "gaps": [[x0, x1]…] 비울 자리(사람 계단·무너진 곳)}
func giant_riser(d: Dictionary) -> void:
	var w := float(d.get("w", 28.0))
	var h := float(d.get("h", 2.0))
	var gaps: Array = d.get("gaps", [])
	var x := -w * 0.5
	var i := 0
	while x < w * 0.5 - 0.2:
		var bw := minf(_r.randf_range(2.3, 3.4), w * 0.5 - x)
		var mid := x + bw * 0.5
		var skip := gaps.any(func(g: Array) -> bool: return mid + bw * 0.42 > float(g[0]) and mid - bw * 0.42 < float(g[1]))
		if not skip:
			var out := _r.randf_range(0.2, 0.36)
			var tone := _r.randf_range(0.82, 1.08)
			var tilt := Basis(Vector3(0, 0, 1), _r.randf_range(-0.012, 0.012))
			var hh := h - 0.42
			box(Vector3(mid, hh * 0.5, 0.05), Vector3(bw * 0.5 - 0.05, hh * 0.5, out), GRANITE * tone, tilt)
			for e: float in [-1.0, 1.0]:  # 모서리 다듬은 테
				box(Vector3(mid + e * (bw * 0.5 - 0.14), hh * 0.5, 0.06 + out), Vector3(0.07, hh * 0.5 - 0.06, 0.035), GRANITE * tone * 1.25)
			box(Vector3(mid, hh - 0.1, 0.06 + out), Vector3(bw * 0.5 - 0.08, 0.06, 0.035), GRANITE * tone * 1.3)
			_glyph(Vector3(mid, hh * 0.5 - 0.02, 0.07 + out), minf(bw, 2.8) * 0.26, i, GRANITE * tone)
			box(Vector3(mid, h - 0.21, 0.12), Vector3(bw * 0.5 - 0.02, 0.2, out + 0.2), GRANITE * tone * 1.22, tilt)  # 갓돌
			if _r.randf() < 0.5:  # 이끼
				ball_sq(Vector3(mid + _r.randf_range(-0.4, 0.4) * bw, h - 0.02, 0.2), Vector3(0.5, 0.05, 0.2), Color(0.16, 0.22, 0.08))
			if _r.randf() < 0.35:  # 깨져 떨어진 조각
				ball_sq(Vector3(mid + _r.randf_range(-0.4, 0.4) * bw, 0.1, out + 0.45), Vector3(0.26, 0.17, 0.2), GRANITE * 0.9)
		x += bw
		i += 1


## 돌에 새긴 그림: 발자국·망치·해·산·손
func _glyph(c: Vector3, s: float, i: int, base: Color) -> void:
	var k := base * 0.42
	var f := Vector3(0, 0, 0.015)
	match i % 5:
		0:  # 발자국
			ball_sq(c + f + Vector3(0, -s * 0.12, 0), Vector3(s * 0.42, s * 0.66, 0.03), k)
			for t in 5:
				ball_sq(c + f + Vector3((t - 2) * s * 0.25, s * (0.86 - 0.05 * absf(t - 1.0)), 0), Vector3(s * 0.12, s * 0.14, 0.03), k)
		1:  # 망치
			box(c + f + Vector3(0, -s * 0.2, 0), Vector3(s * 0.09, s * 0.7, 0.02), k)
			box(c + f + Vector3(0, s * 0.55, 0), Vector3(s * 0.56, s * 0.22, 0.02), k)
		2:  # 해
			disc(c + f, s * 0.4, 0.02, k, 16)
			for t in 8:
				var a := TAU * t / 8.0
				bar(c + f + Vector3(cos(a), sin(a), 0) * s * 0.52, c + f + Vector3(cos(a), sin(a), 0) * s * 0.86, s * 0.055, k)
		3:  # 산과 계단
			for t in 4:
				box(c + f + Vector3((t - 1.5) * s * 0.42, s * (-0.62 + 0.2 * t), 0), Vector3(s * 0.21, s * (0.16 + 0.2 * t), 0.02), k)
		_:  # 손
			box(c + f + Vector3(0, -s * 0.3, 0), Vector3(s * 0.4, s * 0.36, 0.02), k)
			for t in 4:
				box(c + f + Vector3((t - 1.5) * s * 0.24, s * 0.36, 0), Vector3(s * 0.08, s * (0.36 - 0.06 * absf(t - 1.5)), 0.02), k)
			bar(c + f + Vector3(s * 0.4, -s * 0.36, 0), c + f + Vector3(s * 0.72, s * 0.06, 0), s * 0.09, k)


## 단 끝에 선 큰 기둥 받침 + 청동 화로: {"h", "lit", "broken"}
func pylon(d: Dictionary) -> void:
	var h := float(d.get("h", 3.6))
	var r := float(d.get("r", 1.0))
	box(Vector3(0, 0.25, 0), Vector3(r * 1.25, 0.25, r * 1.25), GRANITE * 0.9)
	for i in 3:
		var y := 0.5 + (h - 0.9) * i / 3.0
		var k := r * (1.0 - 0.07 * i)
		if bool(d.get("broken", false)) and i == 2:
			box(Vector3(0.12, y + 0.22, 0), Vector3(k * 0.8, 0.24, k * 0.8), GRANITE * 1.05, Basis(Vector3(0, 0, 1), -0.2))
			box(Vector3(r * 1.7, 0.3, r * 0.7), Vector3(k * 0.7, 0.34, k * 0.6), GRANITE, Basis(Vector3(0, 1, 0.3).normalized(), 0.6))
			return
		box(Vector3(0, y + (h - 0.9) / 6.0, 0), Vector3(k, (h - 0.9) / 6.0 - 0.03, k), GRANITE * (0.95 + 0.08 * (i % 2)))
		box(Vector3(0, y + (h - 0.9) / 6.0, k + 0.01), Vector3(k * 0.72, (h - 0.9) / 6.0 - 0.14, 0.03), GRANITE * 0.72)
		_glyph(Vector3(0, y + (h - 0.9) / 6.0, k + 0.05), minf(k * 0.5, (h - 0.9) / 6.0 * 0.8), i + seed_v, GRANITE * 1.1)
	box(Vector3(0, h - 0.25, 0), Vector3(r * 1.15, 0.16, r * 1.15), GRANITE * 1.25)
	lathe("m", Vector3(0, h - 0.1, 0), [[0.35 * r, 0.0], [0.3 * r, 0.18], [0.95 * r, 0.62], [1.02 * r, 0.7], [0.88 * r, 0.72], [0.3 * r, 0.5]], 14, Color(0.34, 0.24, 0.12))
	if d.get("lit", true):
		for i in 9:
			var a := TAU * i / 9.0
			var q := 0.5 * r * (0.4 + 0.6 * (i % 2))
			var b := Vector3(cos(a) * q, h + 0.55, sin(a) * q * 0.7)
			var hh := _r.randf_range(0.55, 1.15) * r
			_tri("m", b - Vector3(0.2 * r, 0, 0), b + Vector3(0.2 * r, 0, 0), b + Vector3(_r.randf_range(-0.1, 0.1), hh, 0), Vector3(0, 0, 1), Color(1.7, 0.75, 0.2), Color(1.7, 0.75, 0.2), Color(2.0, 1.5, 0.6))
		halo(Vector3(0, h + 0.9, 0.3), r * 2.6, Color(1.0, 0.55, 0.2, 0.28))


## 땅에 떨어져 반쯤 묻힌 거상의 머리(남쪽 위를 본다): {"r", "turn"}
func giant_head(d: Dictionary) -> void:
	var r := float(d.get("r", 1.5))
	var st := GRANITE * 1.12
	xf = xf * Transform3D(Basis(Vector3.UP, float(d.get("turn", 0.3))) * Basis(Vector3(0, 0, 1), float(d.get("roll", 0.35))) * Basis(Vector3(1, 0, 0), -0.35), Vector3(0, r * 0.62, 0))
	ball_sq(Vector3.ZERO, Vector3(r * 0.86, r * 1.05, r * 0.88), st)
	box(Vector3(0, r * 0.34, r * 0.74), Vector3(r * 0.66, r * 0.12, r * 0.17), st * 1.12)  # 눈두덩
	for s: float in [-1.0, 1.0]:
		ball_sq(Vector3(s * r * 0.33, r * 0.14, r * 0.8), Vector3(r * 0.19, r * 0.1, r * 0.09), st * 0.4)
		box(Vector3(s * r * 0.86, r * 0.05, 0), Vector3(r * 0.1, r * 0.26, r * 0.18), st * 0.9)
		ball_sq(Vector3(s * r * 0.42, -r * 0.18, r * 0.7), Vector3(r * 0.24, r * 0.18, r * 0.16), st * 1.05)
	box(Vector3(0, -r * 0.02, r * 0.96), Vector3(r * 0.13, r * 0.32, r * 0.15), st * 1.18)
	box(Vector3(0, -r * 0.44, r * 0.82), Vector3(r * 0.3, r * 0.05, r * 0.06), st * 0.4)
	for i in 7:  # 땋은 수염
		var x := (i - 3) * r * 0.2
		bar(Vector3(x, -r * 0.52, r * 0.74), Vector3(x * 0.72, -r * (1.35 - 0.07 * absf(i - 3.0)), r * 0.6), r * 0.115, st * (0.95 if i % 2 else 0.78))
	lathe("m", Vector3(0, r * 0.5, 0), [[r * 0.84, 0.0], [r * 0.9, r * 0.1], [r * 0.88, r * 0.26]], 18, st * 0.82)
	for i in 5:
		box(Vector3((i - 2) * r * 0.32, r * 0.64, r * (0.86 - 0.05 * absf(i - 2.0))), Vector3(r * 0.09, r * 0.09, r * 0.05), Color(0.38, 0.27, 0.13))
	bar(Vector3(-r * 0.5, r * 0.8, r * 0.5), Vector3(-r * 0.1, r * 0.05, r * 0.9), 0.03, st * 0.3)  # 금


## 무릎에서 부러진 거상: {"h"} — 발 둘·정강이·받침, 옆에 떨어진 망치
func giant_legs(d: Dictionary) -> void:
	var k := float(d.get("k", 1.0))
	var st := GRANITE * 1.1
	box(Vector3(0, 0.45 * k, 0), Vector3(1.75, 0.45, 1.25) * k, GRANITE * 0.9)
	box(Vector3(0, 0.96 * k, 0), Vector3(1.55, 0.1, 1.08) * k, GRANITE * 1.2)
	_glyph(Vector3(0, 0.45 * k, 1.27 * k), 0.36 * k, 0, GRANITE)
	for s: float in [-1.0, 1.0]:
		var f := Vector3(s * 0.72 * k, 1.05 * k, 0)
		ball_sq(f + Vector3(0, 0.2 * k, 0.42 * k), Vector3(0.42, 0.28, 0.62) * k, st)
		for t in 4:
			ball_sq(f + Vector3((t - 1.5) * 0.19 * k, 0.1 * k, 0.98 * k), Vector3(0.11, 0.12, 0.14) * k, st * 1.1)
		var hh := (2.3 if s < 0.0 else 1.2) * k
		lathe("m", f, [[0.4 * k, 0.2 * k], [0.36 * k, 0.6 * k], [0.5 * k, 1.2 * k], [0.47 * k, 1.8 * k]] if s < 0.0 else [[0.4 * k, 0.2 * k], [0.36 * k, 0.6 * k], [0.45 * k, 1.05 * k]], 12, st)
		for t in 5:  # 부러진 끝
			var a := TAU * t / 5.0
			ball_sq(f + Vector3(cos(a) * 0.24 * k, hh * 0.79 + 0.05, sin(a) * 0.24 * k), Vector3(0.2, 0.17, 0.2) * k, st * (0.8 + 0.1 * t))
	bar(Vector3(2.2, 0.2, 0.9) * k, Vector3(3.9, 0.35, 0.4) * k, 0.14 * k, st * 0.9)
	box(Vector3(4.1, 0.5, 0.35) * k, Vector3(0.42, 0.5, 0.75) * k, st, Basis(Vector3(0, 1, 0), 0.25))


## 부러진 큰 열주: {"n", "step", "h": [기둥마다 높이], "r", "beam": [[i, j]…] 남은 들보}
func ruin_columns(d: Dictionary) -> void:
	var hs: Array = d["h"]
	var st := float(d.get("step", 4.0))
	var r := float(d.get("r", 0.8))
	for i in hs.size():
		var p := Vector3((i - (hs.size() - 1) * 0.5) * st, 0, 0)
		var h := float(hs[i])
		box(p + Vector3(0, 0.2, 0), Vector3(r * 1.45, 0.2, r * 1.45), GRANITE * 0.95)
		lathe("m", p + Vector3(0, 0.4, 0), [[r * 1.3, 0.0], [r * 1.3, 0.16], [r * 1.02, 0.3]], 14, GRANITE * 1.2)
		for t in 12:  # 세로 골
			var a := PI * (0.02 + 0.96 * t / 11.0)
			var b := PI * (0.02 + 0.96 * (t + 1) / 11.0)
			if t < 11:
				_quad1("m", p + Vector3(cos(a) * r, 0.68, sin(a) * r), p + Vector3(cos(b) * r, 0.68, sin(b) * r), p + Vector3(cos(b) * r * 0.9, h, sin(b) * r * 0.9), p + Vector3(cos(a) * r * 0.9, h, sin(a) * r * 0.9), Vector3(cos(a), 0, sin(a)), GRANITE * (1.15 if t % 2 else 0.82) * (1.0 - 0.25 * cos(a)))
		for y: float in [h * 0.35, h * 0.68]:
			lathe("m", p, [[r * 1.0, y], [r * 0.98, y + 0.05]], 14, GRANITE * 0.45)
		if bool(hs[i] >= float(d.get("full", 5.0))):
			lathe("m", p + Vector3(0, h, 0), [[r * 0.9, 0.0], [r * 1.3, 0.35], [r * 1.3, 0.5]], 14, GRANITE * 1.2)
			box(p + Vector3(0, h + 0.62, 0), Vector3(r * 1.4, 0.13, r * 1.4), GRANITE * 1.25)
		else:
			for t in 6:
				var a := TAU * t / 6.0
				ball_sq(p + Vector3(cos(a) * r * 0.5, h + 0.02 + 0.12 * (t % 3), sin(a) * r * 0.5), Vector3(r * 0.4, 0.22, r * 0.36), GRANITE * (0.85 + 0.1 * (t % 3)))
			box(p + Vector3(r * 1.9, r * 0.5, r * 1.2), Vector3(r * 0.7, r * 0.5, r * 0.7), GRANITE * 0.95, Basis(Vector3(0.3, 1, 0).normalized(), 0.7 + i))
	for q: Array in d.get("beam", []):
		var x0 := (int(q[0]) - (hs.size() - 1) * 0.5) * st - r * 1.6
		var x1 := (int(q[1]) - (hs.size() - 1) * 0.5) * st + r * 1.6
		var y := float(hs[int(q[0])]) + 0.75
		box(Vector3((x0 + x1) * 0.5, y + 0.45, 0), Vector3((x1 - x0) * 0.5, 0.45, r * 1.25), GRANITE * 1.05)
		box(Vector3((x0 + x1) * 0.5, y + 1.0, 0.1), Vector3((x1 - x0) * 0.5 + 0.2, 0.13, r * 1.5), GRANITE * 1.28)
		for t in 5:
			_glyph(Vector3(lerpf(x0 + 0.7, x1 - 0.7, t / 4.0), y + 0.43, r * 1.27), 0.28, t, GRANITE * 1.05)


## 거인의 통나무 비계와 기중기: {"w", "d", "h"} — 껍질 벗긴 통나무·밧줄 매듭·널 두 층, 팔에 매달린 돌덩이
func timber_crane(d: Dictionary) -> void:
	var w := float(d.get("w", 3.4)) * 0.5
	var dp := float(d.get("d", 2.4)) * 0.5
	var h := float(d.get("h", 3.4))
	var rope := Color(0.55, 0.43, 0.26)
	for x: float in [-w, w]:
		for z: float in [-dp, dp]:
			bar(Vector3(x, 0, z), Vector3(x * 0.94, h + 0.55, z * 0.94), 0.14, LOG * _r.randf_range(0.85, 1.25))
			for y: float in [h * 0.48, h]:
				lathe("m", Vector3(x * 0.97, y - 0.12, z * 0.97), [[0.2, 0.0], [0.23, 0.12], [0.2, 0.24]], 9, rope)
	for y: float in [h * 0.48, h]:
		for z: float in [-dp, dp]:
			bar(Vector3(-w - 0.35, y - 0.05, z), Vector3(w + 0.35, y - 0.05, z), 0.11, LOG * 1.1)
		var n := 7
		for i in n:  # 널: 길이가 들쭉날쭉
			var z := lerpf(-dp + 0.05, dp - 0.05, float(i) / (n - 1))
			if y < h and i > 4:
				continue
			var a := -w - _r.randf_range(0.05, 0.4)
			var b := w + _r.randf_range(0.05, 0.4)
			box(Vector3((a + b) * 0.5, y + 0.09, z), Vector3((b - a) * 0.5, 0.045, dp / n * 0.86), Color(0.36, 0.25, 0.15) * _r.randf_range(0.78, 1.2), Basis(Vector3.UP, _r.randf_range(-0.02, 0.02)))
	bar(Vector3(-w, 0.15, dp), Vector3(w, h * 0.46, dp), 0.085, LOG * 0.95)
	bar(Vector3(w, h * 0.52, dp), Vector3(-w, h * 0.96, dp), 0.085, LOG * 0.95)
	bar(Vector3(w, 0.15, dp), Vector3(w, h * 0.46, -dp), 0.085, LOG * 0.8)
	var m := Vector3(w * 0.35, h + 0.1, 0)  # 기중기 팔
	bar(m, m + Vector3(0, 2.3, 0), 0.17, LOG * 1.15)
	var tip := m + Vector3(3.3, 2.5, 0.3)
	bar(m + Vector3(-1.1, 1.0, -0.1), tip, 0.13, LOG * 1.25)
	bar(m + Vector3(0, 2.25, 0), tip, 0.035, rope)
	bar(m + Vector3(0, 2.25, 0), Vector3(-w, h + 0.2, 0), 0.035, rope)
	disc(tip, 0.24, 0.14, Color(0.3, 0.2, 0.11), 14)
	var st := tip + Vector3(0.1, -2.6, 0)
	bar(tip, st + Vector3(0, 0.95, 0), 0.04, rope)
	for s: float in [-1.0, 1.0]:
		bar(st + Vector3(0, 0.95, 0), st + Vector3(s * 0.62, 0.42, 0.45), 0.035, rope)
		bar(st + Vector3(s * 0.62, 0.42, 0.46), st + Vector3(s * 0.62, -0.42, 0.46), 0.035, rope)
	box(st, Vector3(0.95, 0.42, 0.42), GRANITE * 1.15, Basis(Vector3(0, 0, 1), 0.05))
	_glyph(st + Vector3(0, 0, 0.44), 0.26, 3, GRANITE)
	var c := Vector3(-w * 0.45, h + 0.75, dp * 0.2)  # 쳇바퀴
	for z: float in [-0.28, 0.28]:
		for i in 14:
			var a := TAU * i / 14.0
			var b := TAU * (i + 1) / 14.0
			bar(c + Vector3(cos(a), sin(a), 0) * 0.62 + Vector3(0, 0, z), c + Vector3(cos(b), sin(b), 0) * 0.62 + Vector3(0, 0, z), 0.055, LOG * 1.4)
	for i in 14:
		var a := TAU * i / 14.0
		bar(c + Vector3(cos(a), sin(a), 0) * 0.62 + Vector3(0, 0, -0.28), c + Vector3(cos(a), sin(a), 0) * 0.62 + Vector3(0, 0, 0.28), 0.04, LOG * 1.2)


# ── 저녁의 집 ─────────────────────────────────────
const DUSK := Color(0.12, 0.125, 0.225)
const VIOLET := Color(0.23, 0.18, 0.31)


## 달 하나(누운 원판): phase 0 그믐 ~ 1 보름
func _moon(c: Vector3, r: float, phase: float, a: float) -> void:
	var keep := xf
	xf = xf * Transform3D(Basis(Vector3.UP, -a), c)
	inlay(0.0, r, 0.0, DUSK, 20)
	inlay(r, r * 1.16, 0.002, GOLD_D, 20)
	var n := 12
	for i in n:
		var t0 := PI * i / n
		var t1 := PI * (i + 1) / n
		var k := 1.0 - 2.0 * phase
		var p := func(t: float, q: float) -> Vector3: return Vector3(sin(t) * r * 0.84 * q, 0.006, -cos(t) * r * 0.84)
		_quad1("m", p.call(t0, 1.0), p.call(t1, 1.0), p.call(t1, k), p.call(t0, k), Vector3.UP, IVORY * 0.9)
	xf = keep


## 회랑 안뜰: 달의 차고 기욺을 새긴 고리 길 + 꽃밭 넷 + 초승달 분수. {"r": 안뜰 반지름, "up": 회랑 길이 안뜰보다 높은 만큼}
func evening_court(d: Dictionary) -> void:
	var r := float(d.get("r", 13.2))
	var up := float(d.get("up", 1.0))
	lathe("whitestone", Vector3.ZERO, [[r - 0.62, 0.0], [r - 0.55, up + 0.1], [r + 0.02, up + 0.1], [r + 0.08, up - 0.05]], 72, _w(1.02))
	inlay(r + 0.95, r + 1.12, up + 0.022, GOLD_D, 96)
	inlay(r + 1.12, r + 2.75, up + 0.018, DUSK * 0.9, 96)
	inlay(r + 2.75, r + 2.92, up + 0.022, GOLD_D, 96)
	for i in 24:
		var a := TAU * i / 24.0
		var u := Vector3(sin(a), 0, -cos(a)) * (r + 1.94)
		if i % 2 == 0:
			_moon(u + Vector3(0, up + 0.03, 0), 0.6, 1.0 - absf(i / 12.0 - 1.0), a)
		else:
			for t in 4:
				var b := a + PI * 0.5 * t
				var w := Vector3(sin(b), 0, -cos(b))
				var s := Vector3(cos(b), 0, sin(b))
				_tri("m", u + s * 0.09 + Vector3(0, up + 0.032, 0), u - s * 0.09 + Vector3(0, up + 0.032, 0), u + w * 0.36 + Vector3(0, up + 0.032, 0), Vector3.UP, GOLD_L, GOLD_L, GOLD)
	for i in 4:  # 네 갈래 길
		ray(PI * 0.5 * i, 3.2, r - 0.5, 1.02, 1.02, 0.03, STONE * 1.28)
		for s: float in [-1.0, 1.0]:
			var q := PI * 0.5 * i
			var n := Vector3(cos(q), 0, sin(q)) * s * 1.02
			var v := Vector3(sin(q), 0, -cos(q))
			box(n + v * (r + 2.7) * 0.5 + Vector3(0, 0.07, 0), Vector3(0.1, 0.08, (r - 3.7) * 0.5), STONE * 1.05, Basis(Vector3.UP, -q))
		for t in 9:
			var v := Vector3(sin(PI * 0.5 * i), 0, -cos(PI * 0.5 * i)) * lerpf(3.8, r - 1.0, t / 8.0)
			disc_flat(v + Vector3(0, 0.036, 0), 0.24, VIOLET if t % 2 else DUSK)
	inlay(2.6, 4.3, 0.034, STONE * 1.2, 48)
	inlay(3.3, 3.62, 0.04, DUSK, 48)
	for i in 4:  # 꽃밭: 낮은 생울타리 + 보라·흰 꽃
		var a0 := PI * 0.5 * i + 0.3
		var a1 := PI * 0.5 * (i + 1) - 0.3
		for q: float in [5.9, 10.4]:
			var n := 16
			for t in n:
				var a := lerpf(a0, a1, (t + 0.5) / n)
				_blob("m", Vector3(sin(a) * q, 0.17, -cos(a) * q), Vector3(0.36, 0.25, 0.3), 1, 0.0, 4, 10, Color(0.1, 0.17, 0.09) * _r.randf_range(0.8, 1.35))
		for q in range(1, 5):
			for e: float in [a0, a1]:
				_blob("m", Vector3(sin(e), 0, -cos(e)) * (5.9 + q * 0.9) + Vector3(0, 0.17, 0), Vector3(0.34, 0.25, 0.34), 1, 0.0, 4, 10, Color(0.1, 0.17, 0.09) * _r.randf_range(0.8, 1.35))
		for t in 110:
			var a := lerpf(a0 + 0.06, a1 - 0.06, _r.randf())
			var q := sqrt(lerpf(6.4 * 6.4, 9.9 * 9.9, _r.randf()))
			var band := int(q * 1.4) % 3
			var col: Color = [Color(0.42, 0.3, 0.62), Color(0.78, 0.76, 0.82), Color(0.24, 0.26, 0.56)][band]
			var p := Vector3(sin(a) * q, 0, -cos(a) * q)
			var h := _r.randf_range(0.22, 0.4)
			_bloom(p, h, 0.1, col * _r.randf_range(0.85, 1.2))
	moon_fountain({})


func disc_flat(c: Vector3, r: float, col: Color) -> void:
	for i in 12:
		var a := TAU * i / 12.0
		var b := TAU * (i + 1) / 12.0
		_tri("m", c, c + Vector3(cos(a), 0, sin(a)) * r, c + Vector3(cos(b), 0, sin(b)) * r, Vector3.UP, col, col, col)


## 마른 초승달 분수: 두 단 수반 + 물 긷는 여인 둘 + 큰 초승달
func moon_fountain(_d: Dictionary) -> void:
	lathe("whitestone", Vector3.ZERO, [[2.15, 0.0], [2.15, 0.16], [1.95, 0.2], [1.95, 0.62], [2.1, 0.72], [1.78, 0.74], [1.7, 0.3], [0.0, 0.3]], 28, _w(1.05))
	inlay(0.0, 1.72, 0.33, Color(0.13, 0.19, 0.26), 28)
	lathe("whitestone", Vector3.ZERO, [[0.62, 0.3], [0.42, 0.5], [0.34, 1.3], [0.5, 1.45], [1.05, 1.62], [1.1, 1.72], [0.95, 1.72], [0.4, 1.55]], 20, _w(1.12))
	for s: float in [-1.0, 1.0]:
		var keep := xf
		xf = xf * Transform3D(Basis(), Vector3(s * 1.22, 0.32, 0.55))
		_stand(Vector3.ZERO, 0.82, STONE * 1.2, 0.0, 4 if s < 0.0 else 1)
		xf = keep
	var c := Vector3(0, 3.05, 0)
	var n := 26
	for i in n:  # 초승달(남쪽을 본다)
		var a := lerpf(-2.5, 0.9, float(i) / n) - PI * 0.25
		var b := lerpf(-2.5, 0.9, float(i + 1) / n) - PI * 0.25
		var w := func(t: float) -> float: return 0.4 * sin(PI * clampf((t + PI * 0.25 + 2.5) / 3.4, 0.0, 1.0)) + 0.02
		for z: float in [0.16, -0.16]:
			_quad1("m", c + Vector3(cos(a), sin(a), 0) * 1.05 + Vector3(0, 0, z), c + Vector3(cos(b), sin(b), 0) * 1.05 + Vector3(0, 0, z), c + Vector3(cos(b), sin(b), 0) * (1.05 - w.call(b)) + Vector3(0, 0, z), c + Vector3(cos(a), sin(a), 0) * (1.05 - w.call(a)) + Vector3(0, 0, z), Vector3(0, 0, z), IVORY * (1.15 if i % 2 else 1.05))
		_quad1("m", c + Vector3(cos(a), sin(a), 0) * 1.05 + Vector3(0, 0, 0.16), c + Vector3(cos(b), sin(b), 0) * 1.05 + Vector3(0, 0, 0.16), c + Vector3(cos(b), sin(b), 0) * 1.05 - Vector3(0, 0, 0.16), c + Vector3(cos(a), sin(a), 0) * 1.05 - Vector3(0, 0, 0.16), Vector3(cos(a), sin(a), 0), GOLD_D)
		_quad1("m", c + Vector3(cos(a), sin(a), 0) * (1.05 - w.call(a)) + Vector3(0, 0, 0.16), c + Vector3(cos(b), sin(b), 0) * (1.05 - w.call(b)) + Vector3(0, 0, 0.16), c + Vector3(cos(b), sin(b), 0) * (1.05 - w.call(b)) - Vector3(0, 0, 0.16), c + Vector3(cos(a), sin(a), 0) * (1.05 - w.call(a)) - Vector3(0, 0, 0.16), Vector3(-cos(a), -sin(a), 0.2), IVORY * 0.7)
	bar(Vector3(0, 1.6, 0), Vector3(0, 2.05, 0), 0.1, GOLD_D)


## 멀리서 몇 도트로만 보이는 꽃송이: 카메라를 보는 판 둘(줄기 + 여덟모 꽃, 위는 밝고 아래는 어둡게). 구와 각재로 하면 한 송이에 삼각형 150개였다
func _bloom(p: Vector3, h: float, r: float, col: Color) -> void:
	var cam := Vector3(0, 0.780625, 0.625)
	var v := Vector3(0, 0.625, -0.780625)
	var s := Vector3(0.024, 0, 0)
	_quad1("m", p - s, p + s, p + s + Vector3(0, h, 0), p - s + Vector3(0, h, 0), Vector3(0, 0, 1), Color(0.14, 0.24, 0.1))
	var c := p + Vector3(0, h, 0) + cam * 0.06
	for i in 8:
		var a := TAU * (i + 0.5) / 8.0
		var b := TAU * (i + 1.5) / 8.0
		var q0 := Vector3.RIGHT * cos(a) * r + v * sin(a) * r * 0.9
		var q1 := Vector3.RIGHT * cos(b) * r + v * sin(b) * r * 0.9
		_tri("m", c, c + q0, c + q1, cam, col, col * (0.92 + 0.2 * sin(a)), col * (0.92 + 0.2 * sin(b)))


## 어둑한 홀 바닥에 깐 달길: {"w": 가로, "l": 세로} — 가운데 긴 융단 + 달 무늬
func moon_carpet(d: Dictionary) -> void:
	var w := float(d.get("w", 4.0)) * 0.5
	var l := float(d.get("l", 30.0)) * 0.5
	for q: Array in [[1.0, GOLD_D, 0.012], [0.94, DUSK, 0.016], [0.8, GOLD_D, 0.02], [0.76, VIOLET * 0.8, 0.024]]:
		var x := w * float(q[0])
		var z := l - (w - x)
		_quad1("m", Vector3(-x, q[2], -z), Vector3(x, q[2], -z), Vector3(x, q[2], z), Vector3(-x, q[2], z), Vector3.UP, q[1])
	var n := maxi(3, roundi(l * 2.0 / 4.0))
	for i in n:
		_moon(Vector3(0, 0.03, lerpf(-l + 2.2, l - 2.2, float(i) / (n - 1))), w * 0.5, 1.0 - absf(2.0 * i / (n - 1) - 1.0), 0.0)
