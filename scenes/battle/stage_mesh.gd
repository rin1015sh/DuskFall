extends "res://scenes/battle/arch_mesh.gd"
## 방마다의 세간(2026-12-29 — 사용자: 서고가 서고 같지 않다, 하수로가 지하감옥 같다). map_movers "grand"가 부른다.
## 서고: book_wall(벽을 채운 책장) · book_stack(양면 서가) · reading_table · globe · card_index
## 하수로: sewer_mouth(큰 토출구) · sewer_pipe(벽 관) · canal_edge(물길 갓돌) · sewer_bridge(널다리) · sluice(수문)

const WALNUT := Color(0.2, 0.125, 0.075)
const PIPE := Color(0.2, 0.19, 0.17)
const SLIME := Color(0.2, 0.3, 0.09)


# ── 서고 ───────────────────────────────────────────
## 벽을 가득 채운 책장: {"w": 칸 수, "h": 높이, "bay": 한 칸 너비, "ladder": 사다리 자리(왼쪽에서 칸)} — 뿌리 = 왼쪽 끝 칸, 북벽에 붙는다
func book_wall(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 5))
	var h := float(d.get("h", 3.3))
	var wood: Color = _c(d.get("wood"), WALNUT)
	var x0 := -0.5
	var z0 := -0.48
	var z1 := -0.06
	var n := maxi(1, roundi(w / float(d.get("bay", 1.25))))
	var bw := w / n
	box(Vector3(x0 + w * 0.5, h * 0.5, z0 + 0.01), Vector3(w * 0.5, h * 0.5, 0.02), wood * 0.3)
	box(Vector3(x0 + w * 0.5, 0.1, (z0 + z1) * 0.5 + 0.04), Vector3(w * 0.5, 0.1, (z1 - z0) * 0.5 + 0.05), wood * 0.85)
	box(Vector3(x0 + w * 0.5, 0.21, (z0 + z1) * 0.5 + 0.04), Vector3(w * 0.5, 0.018, (z1 - z0) * 0.5 + 0.07), wood * 1.5)
	for i in n + 1:  # 기둥: 굽·몸·금 띠·머리
		var x := x0 + bw * i
		box(Vector3(x, h * 0.5, (z0 + z1) * 0.5 + 0.03), Vector3(0.065, h * 0.5, (z1 - z0) * 0.5 + 0.03), wood * 1.15)
		box(Vector3(x, h * 0.5, z1 + 0.065), Vector3(0.028, h * 0.42, 0.012), wood * 1.6)
		box(Vector3(x, h - 0.3, z1 + 0.07), Vector3(0.085, 0.035, 0.03), GOLD_D * 1.3)
		box(Vector3(x, 0.32, z1 + 0.07), Vector3(0.085, 0.035, 0.03), GOLD_D * 1.1)
	var rows := maxi(3, roundi((h - 0.55) / 0.46))
	var rh := (h - 0.55) / rows
	for i in n:
		var bx := x0 + bw * i + 0.075
		var iw := bw - 0.15
		for r in rows:
			var y := 0.24 + rh * r
			box(Vector3(bx + iw * 0.5, y, (z0 + z1) * 0.5), Vector3(iw * 0.5, 0.022, (z1 - z0) * 0.5), wood * 1.3)
			_books(Vector3(bx + 0.01, y + 0.022, z1 - 0.05), iw - 0.02, rh - 0.06, 0.97 if _r.randf() < 0.85 else 0.6)
		# 칸 머리의 둥근 아치 장식과 갈래 표
		var cx := bx + iw * 0.5
		for k in 8:
			var a := PI * k / 8.0
			var b := PI * (k + 1) / 8.0
			var q := iw * 0.5
			_quad1("m", Vector3(cx + cos(a) * q, h - 0.31 + sin(a) * 0.17, z1 + 0.03), Vector3(cx + cos(b) * q, h - 0.31 + sin(b) * 0.17, z1 + 0.03), Vector3(cx + cos(b) * q, h - 0.1, z1 + 0.03), Vector3(cx + cos(a) * q, h - 0.1, z1 + 0.03), Vector3(0, 0, 1), wood * 1.1)
		disc(Vector3(cx, h - 0.09, z1 + 0.1), 0.075, 0.02, GOLD, 10)
	box(Vector3(x0 + w * 0.5, h - 0.05, (z0 + z1) * 0.5 + 0.06), Vector3(w * 0.5 + 0.07, 0.06, (z1 - z0) * 0.5 + 0.08), wood * 1.45)
	box(Vector3(x0 + w * 0.5, h + 0.03, (z0 + z1) * 0.5 + 0.08), Vector3(w * 0.5 + 0.12, 0.03, (z1 - z0) * 0.5 + 0.12), wood * 1.75)
	bar(Vector3(x0, h - 0.42, z1 + 0.12), Vector3(x0 + w, h - 0.42, z1 + 0.12), 0.02, GOLD_D * 1.5)
	if d.has("ladder"):
		_ladder(x0 + float(d["ladder"]), h - 0.36, z1 + 0.13)


func _ladder(x: float, h: float, z: float) -> void:
	var lw := Color(0.42, 0.27, 0.12)
	for s: float in [-1.0, 1.0]:
		bar(Vector3(x + 0.23 * s, 0.05, z + 0.5), Vector3(x + 0.2 * s, h, z), 0.035, lw)
		disc(Vector3(x + 0.23 * s, 0.06, z + 0.53), 0.06, 0.02, GOLD_D, 8)
	for i in 9:
		var t := (i + 0.7) / 9.5
		bar(Vector3(x - 0.22, h * t, z + 0.5 * (1.0 - t)), Vector3(x + 0.22, h * t, z + 0.5 * (1.0 - t)), 0.026, lw * 1.15)


## 양면 서가: {"w": 칸 수, "h"} — 뿌리 = 왼쪽 끝 칸
func book_stack(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 4))
	var h := float(d.get("h", 1.9))
	var wood: Color = _c(d.get("wood"), WALNUT)
	var x0 := -0.44
	w -= 0.12
	var hz := 0.3
	box(Vector3(x0 + w * 0.5, h * 0.5, 0), Vector3(w * 0.5, h * 0.5, 0.03), wood * 0.4)
	box(Vector3(x0 + w * 0.5, 0.07, 0), Vector3(w * 0.5, 0.07, hz + 0.03), wood * 0.85)
	var n := maxi(1, roundi(w / 1.1))
	for i in n + 1:
		var x := x0 + w * i / n
		var end := i == 0 or i == n
		box(Vector3(x, h * 0.5, 0), Vector3(0.045 if not end else 0.06, h * 0.5, hz + (0.04 if end else 0.0)), wood * (1.3 if end else 1.05))
	var rows := maxi(2, roundi((h - 0.3) / 0.42))
	var rh := (h - 0.24) / rows
	for i in n:
		var bx := x0 + w * i / n + 0.055
		for r in rows:
			var y := 0.14 + rh * r
			box(Vector3(bx + w / n * 0.5 - 0.055, y, 0), Vector3(w / n * 0.5 - 0.05, 0.02, hz), wood * 1.3)
			_books(Vector3(bx, y + 0.02, hz - 0.03), w / n - 0.11, rh - 0.05, 0.95 if _r.randf() < 0.8 else 0.5)
	# 윗판과 그 위에 쌓인 책·두루마리(위에서 내려다보는 면이라 여기가 가장 잘 보인다)
	box(Vector3(x0 + w * 0.5, h, 0), Vector3(w * 0.5 + 0.05, 0.035, hz + 0.05), wood * 1.7)
	for s: float in [-1.0, 1.0]:
		box(Vector3(x0 + w * 0.5, h + 0.05, s * (hz + 0.03)), Vector3(w * 0.5 + 0.06, 0.035, 0.022), wood * 2.0)
	var x := x0 + 0.2
	while x < x0 + w - 0.2:
		var k := _r.randf()
		if k < 0.42:
			for i in 1 + _r.randi() % 4:
				box(Vector3(x, h + 0.065 + 0.06 * i, _r.randf_range(-0.05, 0.05)), Vector3(0.15 - 0.012 * i, 0.028, 0.115), _pick(BOOKS), Basis(Vector3.UP, _r.randf_range(-0.4, 0.4)))
		elif k < 0.62:
			for i in 4:
				bar(Vector3(x - 0.12 + 0.08 * i, h + 0.08, -0.18), Vector3(x - 0.12 + 0.08 * i + 0.02, h + 0.08, 0.18), 0.05, IVORY * _r.randf_range(0.7, 0.95))
		elif k < 0.7:
			ball(Vector3(x, h + 0.2, 0), 0.13, Color(0.15, 0.28, 0.33))
			bar(Vector3(x, h, 0), Vector3(x, h + 0.36, 0), 0.02, GOLD)
		x += _r.randf_range(0.34, 0.62)
	for s: float in [0.0, 1.0]:  # 끝판의 갈래 표
		box(Vector3(x0 + w * s, h * 0.72, hz + 0.055), Vector3(0.05, 0.1, 0.012), GOLD_D * 1.6)


## 긴 읽는 책상: {"w"} — 초록 갓 등, 펼친 책, 잉크
func reading_table(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 3))
	var x0 := -0.45
	w -= 0.1
	var wood := WALNUT * 1.5
	box(Vector3(x0 + w * 0.5, 0.56, 0), Vector3(w * 0.5, 0.035, 0.42), wood)
	box(Vector3(x0 + w * 0.5, 0.605, 0), Vector3(w * 0.5 - 0.09, 0.008, 0.33), Color(0.07, 0.17, 0.12))
	for q: float in [0.08, w - 0.08]:
		for s: float in [-1.0, 1.0]:
			lathe("m", Vector3(x0 + q, 0, 0.32 * s), [[0.05, 0.0], [0.035, 0.1], [0.06, 0.28], [0.035, 0.42], [0.05, 0.54]], 8, WALNUT)
	box(Vector3(x0 + w * 0.5, 0.16, 0), Vector3(w * 0.5 - 0.08, 0.025, 0.03), WALNUT)
	var x := x0 + 0.4
	var i := 0
	while x < x0 + w - 0.2:
		if i % 2 == 0:
			for s: float in [-1.0, 1.0]:  # 펼친 책
				box(Vector3(x + s * 0.095, 0.635, 0.12), Vector3(0.09, 0.014, 0.12), IVORY * (1.0 if s < 0.0 else 0.9), Basis(Vector3(0, 0, 1), -s * 0.12))
				for l in 4:
					box(Vector3(x + s * 0.095, 0.654, 0.05 + l * 0.045), Vector3(0.06, 0.002, 0.006), Color(0.3, 0.24, 0.18))
			for k in 2 + _r.randi() % 3:
				box(Vector3(x + 0.06, 0.64 + 0.05 * k, -0.22), Vector3(0.13, 0.024, 0.09), _pick(BOOKS), Basis(Vector3.UP, _r.randf_range(-0.3, 0.3)))
		else:
			lathe("m", Vector3(x, 0.6, 0), [[0.1, 0.0], [0.09, 0.03], [0.025, 0.05], [0.025, 0.3]], 10, GOLD_D * 1.5)
			lathe("m", Vector3(x, 0.86, 0), [[0.2, 0.0], [0.17, 0.09], [0.06, 0.15], [0.0, 0.16]], 12, Color(0.1, 0.5, 0.26), 0.7)
			lathe("m", Vector3(x, 0.84, 0), [[0.16, 0.0], [0.14, 0.03]], 12, Color(1.5, 1.2, 0.6), 0.7)
			box(Vector3(x + 0.3, 0.625, 0.1), Vector3(0.09, 0.006, 0.12), IVORY * 0.95, Basis(Vector3.UP, 0.25))
		x += 0.62
		i += 1


## 큰 지구의(별 지도 공): {"r"}
func globe(d: Dictionary) -> void:
	_begin(d)
	var r := float(d.get("r", 0.42))
	for i in 3:
		var a := TAU * i / 3.0 + 0.5
		bar(Vector3(cos(a) * 0.36, 0.0, sin(a) * 0.36), Vector3(cos(a) * 0.1, 0.42, sin(a) * 0.1), 0.05, WALNUT * 1.4)
	var c := Vector3(0, 0.5 + r, 0)
	ball(c, r, Color(0.13, 0.26, 0.36))
	for i in 14:  # 땅 덩이
		var a := _r.randf_range(0.0, PI)
		var e := _r.randf_range(-0.7, 1.1)
		var u := Vector3(cos(a) * cos(e), sin(e), sin(a) * cos(e))
		ball_sq(c + u * r * 0.93, Vector3(1, 0.8, 1) * r * _r.randf_range(0.12, 0.26), Color(0.5, 0.42, 0.24) * _r.randf_range(0.8, 1.15))
	ring(c, r * 1.12, 0.05, 0.05, GOLD_D * 1.6, Basis(Vector3(0, 0, 1), 0.4) * Basis(Vector3(1, 0, 0), PI * 0.5))
	ring(c, r * 1.2, 0.09, 0.03, WALNUT * 1.7)


## 색인 서랍장: 작은 서랍 스무 칸
func card_index(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 1)) - 0.08
	var x := -0.46 + w * 0.5
	box(Vector3(x, 0.5, -0.2), Vector3(w * 0.5, 0.5, 0.24), WALNUT * 1.1)
	box(Vector3(x, 1.02, -0.2), Vector3(w * 0.5 + 0.03, 0.03, 0.27), WALNUT * 1.9)
	var nx := roundi(w / 0.22)
	for j in 5:
		for i in nx:
			var q := Vector3(x - w * 0.5 + (i + 0.5) * w / nx, 0.14 + j * 0.18, 0.05 + (0.09 if _r.randf() < 0.12 else 0.0))
			box(q, Vector3(w / nx * 0.44, 0.075, 0.012), WALNUT * _r.randf_range(1.5, 1.9))
			ball(q + Vector3(0, -0.01, 0.02), 0.018, GOLD)
			box(q + Vector3(0, 0.035, 0.014), Vector3(0.045, 0.016, 0.003), IVORY)


# ── 하수로 ─────────────────────────────────────────
## 북벽의 큰 토출구: 벽돌 아치 + 쇠살 + 쏟아지는 구정물. {"w", "h", "dry"}
func sewer_mouth(d: Dictionary) -> void:
	_begin(d)
	var r := float(d.get("w", 2.0)) * 0.5
	var cy := float(d.get("h", 1.0))
	var x := float(d.get("dx", 0.5))
	var z := -0.44
	var st := Color(0.3, 0.31, 0.26)
	for i in 16:
		var a := TAU * i / 16.0
		var b := TAU * (i + 1) / 16.0
		var k := _r.randf_range(0.8, 1.2)
		var p := func(t: float, q: float, zz: float) -> Vector3: return Vector3(x + cos(t) * q, cy + sin(t) * q, zz)
		_quad1("m", p.call(a, r, z + 0.24), p.call(b, r, z + 0.24), p.call(b, r * 1.26, z + 0.24), p.call(a, r * 1.26, z + 0.24), Vector3(0, 0, 1), st * k)
		_quad1("m", p.call(a, r * 1.26, z + 0.24), p.call(b, r * 1.26, z + 0.24), p.call(b, r * 1.26, z), p.call(a, r * 1.26, z), Vector3(cos(a), sin(a), 0), st * k * 0.8)
		_quad1("m", p.call(a, r, z + 0.24), p.call(b, r, z + 0.24), p.call(b, r * 0.94, z - 0.02), p.call(a, r * 0.94, z - 0.02), Vector3(-cos(a), -sin(a), 0.3), st * 0.4)
		_tri("m", Vector3(x, cy, z + 0.005), p.call(a, r * 0.95, z + 0.005), p.call(b, r * 0.95, z + 0.005), Vector3(0, 0, 1), DARK * 0.4, DARK * 0.7, DARK * 0.7)
	for i in 5:
		var q := (i - 2) * r * 0.36
		var hh := sqrt(maxf(0.0, r * r - q * q))
		bar(Vector3(x + q, cy - hh, z + 0.16), Vector3(x + q, cy + hh, z + 0.16), 0.045, Color(0.2, 0.13, 0.08))
	bar(Vector3(x - r * 0.95, cy + 0.12, z + 0.17), Vector3(x + r * 0.95, cy + 0.12, z + 0.17), 0.045, Color(0.24, 0.15, 0.09))
	if not bool(d.get("dry", false)):  # 넘쳐 떨어지는 물
		var n := 11
		for i in n:
			var q := lerpf(-r * 0.62, r * 0.62, float(i) / (n - 1))
			var y1 := cy - sqrt(maxf(0.0, r * r - q * q)) + 0.18
			var c := Color(0.22, 0.32, 0.22).lerp(Color(0.44, 0.52, 0.36), _r.randf())
			bar(Vector3(x + q, y1, z + 0.22), Vector3(x + q, y1 - 0.1, z + 0.4), r * 0.13, c)
			bar(Vector3(x + q, y1 - 0.1, z + 0.4), Vector3(x + q + _r.randf_range(-0.03, 0.03), -0.2, z + 0.55), r * 0.13, c * _r.randf_range(0.75, 1.1))
		for i in 9:
			ball_sq(Vector3(x + _r.randf_range(-r, r) * 0.8, 0.0, z + _r.randf_range(0.5, 0.85)), Vector3(0.13, 0.05, 0.09), Color(0.5, 0.58, 0.44) * _r.randf_range(0.8, 1.1))
	for i in 8:  # 물때·이끼
		var a := _r.randf_range(PI * 0.9, PI * 2.1)
		var p := Vector3(x + cos(a) * r * 1.15, cy + sin(a) * r * 1.15, z + 0.25)
		bar(p, p - Vector3(0, _r.randf_range(0.12, 0.4), 0), 0.05, SLIME * _r.randf_range(0.6, 1.2))


## 벽을 따라가는 굵은 쇠관: {"w": 길이(칸), "y": 높이, "r", "drip": 새는 자리(칸)}
func sewer_pipe(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 5))
	var y := float(d.get("h", 1.5))
	var r := float(d.get("r", 0.16))
	var a := Vector3(-0.5, y, -0.3)
	var b := Vector3(-0.5 + w, y, -0.3)
	_tube(a, b, r, r, PIPE)
	var n := int(w / 1.1) + 1
	for i in n + 1:
		var p := a.lerp(b, float(i) / n)
		_tube(p - Vector3(0.05, 0, 0), p + Vector3(0.05, 0, 0), r * 1.3, r * 1.3, Color(0.3, 0.2, 0.12) * _r.randf_range(0.8, 1.2))
		bar(p + Vector3(0, r, -0.1), p + Vector3(0, r + 0.02, -0.18), 0.05, DARK)
	for s in [0, 1]:
		if d.has(["down_l", "down_r"][s]):
			var p: Vector3 = [a, b][s]
			_tube(p, Vector3(p.x, 0.0, p.z), r, r, PIPE * 0.9)
			ball(p, r * 1.15, PIPE * 1.1)
	if d.has("drip"):
		var p := Vector3(-0.5 + float(d["drip"]), y - r, -0.24)
		for i in 5:
			bar(p + Vector3(0.03 * (i - 2), 0.02, 0), p + Vector3(0.03 * (i - 2), -y + r, 0.05), 0.02, Color(0.4, 0.5, 0.36))
		ball_sq(p + Vector3(0, -y + r + 0.01, 0.05), Vector3(0.34, 0.02, 0.2), Color(0.16, 0.22, 0.12))


## 물길 가장자리 갓돌 + 이끼: {"cells": [[x, y, w, h]…]} 도면 뿌리 기준 물길 네모들
func canal_edge(d: Dictionary) -> void:
	_begin(d)
	var cells := {}
	for q: Array in d["cells"]:
		for y in int(q[3]):
			for x in int(q[2]):
				cells[Vector2i(int(q[0]) + x, int(q[1]) + y)] = true
	var up := float(d.get("up", 1.0))
	var st := Color(0.34, 0.34, 0.29)
	for c: Vector2i in cells:
		for o: Vector2i in [Vector2i.LEFT, Vector2i.RIGHT, Vector2i.UP, Vector2i.DOWN]:
			if cells.has(c + o) or (d.get("open", []) as Array).any(func(v: Array) -> bool: return Vector2i(int(v[0]), int(v[1])) == c + o):
				continue
			var m := Vector3(c.x + o.x * 0.5, 0, c.y + o.y * 0.5)
			var al := Vector3(absf(o.y), 0, absf(o.x))
			for i in 2:  # 갓돌 두 장
				var p := m + al * (i * 0.5 - 0.25) + Vector3(o.x, 0, o.y) * 0.13
				box(p + Vector3(0, up + 0.03, 0), al * 0.235 + Vector3(absf(o.x), 0, absf(o.y)) * 0.15 + Vector3(0, 0.05, 0), st * _r.randf_range(0.8, 1.2))
			for i in 3:  # 늘어진 물때
				var p := m + al * _r.randf_range(-0.45, 0.45) - Vector3(o.x, 0, o.y) * 0.02
				bar(p + Vector3(0, up + 0.05, 0), p + Vector3(0, up - _r.randf_range(0.2, 0.75), 0), 0.055, SLIME * _r.randf_range(0.5, 1.1))
		for i in 2:  # 떠내려가는 것
			if _r.randf() < 0.28:
				var p := Vector3(c.x + _r.randf_range(-0.35, 0.35), 0.13, c.y + _r.randf_range(-0.35, 0.35))
				ball_sq(p, Vector3(_r.randf_range(0.06, 0.16), 0.02, _r.randf_range(0.05, 0.1)), [SLIME, Color(0.3, 0.24, 0.13), Color(0.45, 0.5, 0.33)][_r.randi() % 3])


## 물길 위 널다리: {"w": 가로 칸, "l": 세로 칸, "up"} — 뿌리 = 북서 칸
func sewer_bridge(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 2))
	var l := float(d.get("l", 1))
	var y := float(d.get("up", 1.0)) + 0.09
	var n := roundi(w / 0.24)
	for s: float in [0.12, l - 0.12]:
		bar(Vector3(-0.7, y - 0.09, -0.5 + s), Vector3(w - 0.3, y - 0.09, -0.5 + s), 0.09, WOOD * 0.7)
	for i in n:
		if i == n / 2 and bool(d.get("gap", false)):
			continue
		box(Vector3(-0.62 + (i + 0.5) * (w + 0.24) / n, y + _r.randf_range(-0.01, 0.015), -0.5 + l * 0.5), Vector3((w + 0.24) / n * 0.46, 0.035, l * 0.5 - 0.04), Color(0.32, 0.23, 0.13) * _r.randf_range(0.75, 1.2), Basis(Vector3.UP, _r.randf_range(-0.04, 0.04)))


## 수문: 돌기둥 둘 + 쇠문 + 돌림바퀴. {"w": 물길 너비, "up", "lift": 열린 만큼}
func sluice(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 2))
	var up := float(d.get("up", 1.0))
	var h := up + 1.5
	for x: float in [-0.62, w - 0.38]:
		box(Vector3(x, h * 0.5, 0), Vector3(0.16, h * 0.5, 0.2), Color(0.33, 0.33, 0.29))
		box(Vector3(x, h, 0), Vector3(0.2, 0.06, 0.24), Color(0.44, 0.44, 0.38))
	bar(Vector3(-0.7, h - 0.12, 0), Vector3(w - 0.3, h - 0.12, 0), 0.13, WOOD * 0.8)
	var g0 := float(d.get("lift", 0.3))
	box(Vector3(w * 0.5 - 0.5, g0 + 0.55, 0), Vector3(w * 0.5 - 0.05, 0.55, 0.045), Color(0.19, 0.13, 0.09))
	for i in 3:
		box(Vector3(w * 0.5 - 0.5, g0 + 0.15 + i * 0.4, 0.06), Vector3(w * 0.5 - 0.05, 0.035, 0.02), Color(0.3, 0.2, 0.12))
	for i in roundi(w * 4.0):
		ball(Vector3(-0.38 + i * 0.25, g0 + 0.95, 0.07), 0.022, Color(0.45, 0.32, 0.2))
	bar(Vector3(w * 0.5 - 0.5, g0 + 1.0, 0), Vector3(w * 0.5 - 0.5, h + 0.35, 0), 0.05, PIPE * 1.4)
	ring(Vector3(w * 0.5 - 0.5, h + 0.36, 0.1), 0.26, 0.05, 0.05, Color(0.5, 0.16, 0.08), Basis(Vector3(1, 0, 0), PI * 0.5), 20)
	for i in 3:
		var a := PI * i / 3.0
		bar(Vector3(w * 0.5 - 0.5 - cos(a) * 0.25, h + 0.36 - sin(a) * 0.25, 0.1), Vector3(w * 0.5 - 0.5 + cos(a) * 0.25, h + 0.36 + sin(a) * 0.25, 0.1), 0.03, Color(0.42, 0.14, 0.08))
