extends "res://scenes/battle/ship_mesh.gd"
## 길가 기념물(2026-12-29 바르탄 경계 들판): 기마상·쓰러진 방첨탑·경계문·길가 제단·깃발 줄·버려진 노포. map_movers "grand"가 부른다.

const BRONZE := Color(0.3, 0.4, 0.33)
const OLD := Color(0.42, 0.4, 0.35)


## 깎은 돌 기단 (층마다 [반너비x, 반너비z, 높이])
func _plinth(rows: Array, col: Color) -> float:
	var y := 0.0
	for q: Array in rows:
		box(Vector3(0, y + float(q[2]) * 0.5, 0), Vector3(q[0], float(q[2]) * 0.5, q[1]), col * _r.randf_range(0.92, 1.08))
		box(Vector3(0, y + float(q[2]) - 0.03, 0), Vector3(float(q[0]) + 0.05, 0.05, float(q[1]) + 0.05), col * 1.22)
		y += float(q[2])
	return y


## 앞발을 든 말을 탄 옛 영주. {k: 크기, broken: 창이 부러짐}
func rider(d: Dictionary) -> void:
	_begin(d)
	var k := float(d.get("k", 1.0))
	var y := _plinth([[1.75, 1.35, 0.28], [1.45, 1.05, 0.3], [1.15, 0.72, 1.15], [1.28, 0.85, 0.16]], OLD)
	box(Vector3(0, 1.12, 0.76), Vector3(0.6, 0.26, 0.03), GOLD_D * 1.3)
	for i in 3:
		box(Vector3(0, 1.26 - 0.13 * i, 0.8), Vector3(0.42 - 0.06 * i, 0.02, 0.01), LINE * 2.0)
	var b := Vector3(0, y, 0)
	var c := BRONZE
	var hip := b + Vector3(-0.62, 0.95, 0) * k
	var chest := b + Vector3(0.38, 1.42, 0) * k
	_tube(hip, chest, 0.42 * k, 0.44 * k, c)
	ball(hip, 0.45 * k, c * 1.05)
	ball(chest, 0.45 * k, c * 1.15)
	var head := b + Vector3(1.05, 2.35, 0.08) * k
	_tube(chest + Vector3(0.12, 0.15, 0) * k, head, 0.33 * k, 0.18 * k, c * 1.1)
	_tube(head + Vector3(-0.05, 0.05, 0) * k, head + Vector3(0.48, -0.28, 0.06) * k, 0.19 * k, 0.11 * k, c * 1.2)
	for s: float in [-0.08, 0.1]:
		bar(head + Vector3(-0.04, 0.14, s) * k, head + Vector3(-0.06, 0.34, s) * k, 0.09 * k, c * 1.3)
	for i in 6:  # 갈기
		var q := (chest + Vector3(0.0, 0.4, 0) * k).lerp(head + Vector3(-0.12, 0.2, 0) * k, i / 5.0)
		bar(q, q + Vector3(-0.3, -0.16 - 0.05 * (i % 2), 0.05) * k, 0.12 * k, c * 0.75)
	for s: float in [-1.0, 1.0]:
		_tube(hip + Vector3(0.05, -0.1, s * 0.26) * k, b + Vector3(-0.35, 0.5, s * 0.3) * k, 0.2 * k, 0.12 * k, c * 0.95)
		_tube(b + Vector3(-0.35, 0.5, s * 0.3) * k, b + Vector3(-0.6, 0.02, s * 0.3) * k, 0.11 * k, 0.09 * k, c * 0.9)
		box(b + Vector3(-0.55, 0.05, s * 0.3) * k, Vector3(0.13, 0.05, 0.09) * k, c * 0.8)
		var knee := b + Vector3(1.05, 1.35 + 0.18 * s, s * 0.24) * k  # 든 앞발
		_tube(chest + Vector3(0.1, -0.15, s * 0.22) * k, knee, 0.17 * k, 0.1 * k, c)
		_tube(knee, knee + Vector3(-0.05, -0.5, 0) * k, 0.1 * k, 0.07 * k, c * 0.92)
		box(knee + Vector3(-0.02, -0.52, 0) * k, Vector3(0.09, 0.06, 0.08) * k, c * 0.8)
	for i in 5:  # 꼬리
		bar(hip + Vector3(-0.38, 0.12, 0) * k, hip + Vector3(-0.8 - 0.05 * i, -0.75 + 0.1 * i, 0.05 * i - 0.1) * k, 0.09 * k, c * 0.78)
	# 기수
	var seat := b + Vector3(-0.1, 1.62, 0) * k
	lathe("m", seat, [[0.34 * k, 0.0], [0.3 * k, 0.3 * k], [0.4 * k, 0.75 * k], [0.36 * k, 0.9 * k], [0.12 * k, 1.0 * k]], 12, c * 1.15, 0.75)
	var hd := seat + Vector3(0.04, 1.2, 0) * k
	ball(hd, 0.22 * k, c * 1.25)
	lathe("m", hd, [[0.25 * k, 0.0], [0.24 * k, 0.12 * k], [0.05 * k, 0.32 * k]], 10, c * 1.4)
	for i in 5:  # 투구 깃
		bar(hd + Vector3(0.05 - 0.08 * i, 0.3 - 0.02 * i, 0) * k, hd + Vector3(-0.1 - 0.12 * i, 0.5 - 0.09 * i, 0) * k, 0.08 * k, GOLD_D)
	for s: float in [-1.0, 1.0]:
		_tube(seat + Vector3(0, 0.05, s * 0.28) * k, seat + Vector3(0.38, -0.42, s * 0.44) * k, 0.17 * k, 0.13 * k, c * 1.05)
		_tube(seat + Vector3(0.38, -0.42, s * 0.44) * k, seat + Vector3(0.2, -0.95, s * 0.46) * k, 0.12 * k, 0.1 * k, c)
	for i in 6:  # 휘날리는 망토
		var z := lerpf(-0.36, 0.36, i / 5.0) * k
		_quad1("m", seat + Vector3(-0.2 * k, 0.85 * k, z * 0.7), seat + Vector3(-0.2 * k, 0.85 * k, (z + 0.14 * k) * 0.7), seat + Vector3(-1.35 * k, (0.0 + 0.16 * (i % 2)) * k, z * 1.6 + 0.2 * k), seat + Vector3(-1.35 * k, (0.0 + 0.16 * (i % 2)) * k, z * 1.6), Vector3(-0.4, 0.8, 0.4), c * (0.95 if i % 2 else 0.72))
	var hand := seat + Vector3(0.62, 0.72, 0.34) * k
	_tube(seat + Vector3(0.04, 0.78, 0.34) * k, hand, 0.13 * k, 0.09 * k, c * 1.15)
	var tip := hand + Vector3(0.9, 1.5, 0) * k * (0.45 if bool(d.get("broken", true)) else 1.0)
	bar(hand - Vector3(0.6, 1.0, 0) * k, tip, 0.075 * k, c * 1.35)
	for i in 14:  # 푸른 녹이 흘러내린 자국
		var a := _r.randf_range(-1.1, 1.1)
		var h := _r.randf_range(0.25, 0.9)
		_quad1("m", Vector3(a, y - 0.17, 0.735), Vector3(a + 0.05, y - 0.17, 0.735), Vector3(a + 0.03, y - 0.17 - h, 0.735), Vector3(a + 0.01, y - 0.17 - h, 0.735), Vector3(0, 0, 1), Color(0.2, 0.33, 0.27))
	for i in 9:
		var a := _r.randf_range(0.0, PI)
		ball_sq(Vector3(cos(a) * _r.randf_range(1.9, 2.4), 0.07, 0.2 + sin(a) * _r.randf_range(1.4, 1.9)), Vector3(0.2, 0.13, 0.16) * _r.randf_range(0.5, 1.2), OLD * _r.randf_range(0.75, 1.1))


## 쓰러져 세 토막 난 방첨탑. {l: 길이, turn: 돌림}
func obelisk_down(d: Dictionary) -> void:
	_begin(d)
	xf = Transform3D(Basis(Vector3.UP, float(d.get("turn", 0.3))), Vector3.ZERO)
	var st := OLD * 1.05
	var keep := xf
	box(Vector3(-2.9, 0.3, 0), Vector3(0.75, 0.3, 0.7), st * 0.9)
	box(Vector3(-2.9, 0.68, 0), Vector3(0.55, 0.12, 0.52), st * 1.1)
	for i in 9:
		bar(Vector3(-2.9 + _r.randf_range(-0.4, 0.4), 0.78, _r.randf_range(-0.36, 0.36)), Vector3(-2.9 + _r.randf_range(-0.4, 0.4), 0.98, _r.randf_range(-0.36, 0.36)), 0.18, st * _r.randf_range(0.7, 1.2))
	var x := -1.9
	for q: Array in [[1.7, 0.46, 0.4, 0.05, 0.0], [1.5, 0.39, 0.33, -0.14, 0.16], [1.3, 0.32, 0.24, 0.1, 0.42]]:
		xf = keep * Transform3D(Basis(Vector3.UP, float(q[3])) * Basis(Vector3.RIGHT, 0.12), Vector3(x + float(q[0]) * 0.5, 0, float(q[4])))
		var a := float(q[0]) * 0.5
		var r0 := float(q[1])
		var r1 := float(q[2])
		_quad("m", Vector3(-a, r0 * 2, -r0), Vector3(a, r1 * 2, -r1), Vector3(a, r1 * 2, r1), Vector3(-a, r0 * 2, r0), Vector3.UP, [st * 1.15, st * 1.2, st * 1.25, st * 1.1])
		_quad("m", Vector3(-a, r0 * 2, r0), Vector3(a, r1 * 2, r1), Vector3(a, 0, r1), Vector3(-a, 0, r0), Vector3(0, 0, 1), [st * 0.95, st, st * 0.6, st * 0.55])
		for s: float in [-1.0, 1.0]:
			var rr := r0 if s < 0 else r1
			_quad1("m", Vector3(s * a, rr * 2, -rr), Vector3(s * a, rr * 2, rr), Vector3(s * a, 0, rr), Vector3(s * a, 0, -rr), Vector3(s, 0, 0), st * 0.7)
			for i in 5:
				ball_sq(Vector3(s * a, _r.randf_range(0.1, rr * 2.0), _r.randf_range(-rr, rr)), Vector3(0.09, 0.08, 0.09), st * _r.randf_range(0.7, 1.15))
		for i in int(a * 5.0):  # 새긴 글줄과 지는 해
			var gx := -a + 0.25 + i * 0.38
			box(Vector3(gx, r0 * 1.0, r0 * 0.97), Vector3(0.1, 0.02, 0.03), LINE * 2.4)
			box(Vector3(gx, r0 * 1.35, r0 * 0.99), Vector3(0.06, 0.02, 0.03), LINE * 2.4)
		x += float(q[0]) + 0.22
	xf = keep
	for i in 14:
		ball_sq(Vector3(_r.randf_range(-3.2, 3.2), 0.05, _r.randf_range(0.5, 1.1)), Vector3(0.16, 0.1, 0.13) * _r.randf_range(0.4, 1.3), st * _r.randf_range(0.6, 1.15))


## 길을 가로지르는 경계문: 돌기둥 둘 + 들보 + 찢긴 깃발 + 멈춘 해 문장. {w: 안쪽 너비, h}
func border_gate(d: Dictionary) -> void:
	_begin(d)
	var w := float(d.get("w", 4.0)) * 0.5
	var h := float(d.get("h", 4.4))
	for s: float in [-1.0, 1.0]:
		var x := s * (w + 0.55)
		var hh := h if s < 0.0 else h * 0.94
		var y := 0.0
		var i := 0
		while y < hh:
			var t := _r.randf_range(0.36, 0.52)
			var e := 0.62 if i < 2 else 0.5
			_block(Vector3(x + _r.randf_range(-0.02, 0.02), y + t * 0.5, 0), Vector3(e, t * 0.5 - 0.012, e * 0.9), OLD * _r.randf_range(0.78, 1.12))
			y += t
			i += 1
		_block(Vector3(x, y + 0.1, 0), Vector3(0.68, 0.12, 0.62), OLD * 1.15)
		lathe("m", Vector3(x, y + 0.2, 0), [[0.3, 0.0], [0.42, 0.2], [0.44, 0.3], [0.2, 0.32]], 12, GOLD_D * 1.2)
		for q in 5:
			ball_sq(Vector3(x + _r.randf_range(-0.2, 0.2), y + 0.55 + 0.1 * q, 0), Vector3(0.2 - 0.03 * q, 0.12, 0.12), Color(1.3, 0.75 + 0.08 * q, 0.3))
		# 깃발
		var c := Color(0.42, 0.09, 0.08) if s < 0.0 else Color(0.36, 0.08, 0.075)
		for q in 5:
			var x0 := x - 0.34 + 0.136 * q
			var ln := 1.7 + 0.35 * sin(q * 2.3 + s)
			var f := 0.05 * (1.0 if q % 2 else -1.0)
			_quad("m", Vector3(x0, hh - 0.5, 0.56 + f), Vector3(x0 + 0.136, hh - 0.5, 0.56 - f), Vector3(x0 + 0.136, hh - 0.5 - ln, 0.62 - f), Vector3(x0, hh - 0.5 - ln, 0.62 + f), Vector3(0, 0, 1), [c * 1.3, c * 1.3, c * 0.7, c * 0.7])
		bar(Vector3(x - 0.45, hh - 0.48, 0.58), Vector3(x + 0.45, hh - 0.48, 0.58), 0.07, GOLD_D)
	bar(Vector3(-w - 0.3, h * 0.86, 0), Vector3(w + 0.3, h * 0.8, 0), 0.34, LOG * 2.2)
	bar(Vector3(-w - 0.3, h * 0.72, 0), Vector3(w * 0.2, h * 0.7, 0), 0.24, LOG * 1.8)
	xf = xf * Transform3D(Basis(Vector3.RIGHT, 0.15), Vector3(0, h * 0.83, 0.25))
	_deckless_sun(0.72)


func _deckless_sun(r: float) -> void:
	for i in 16:
		var a := TAU * i / 16.0
		var q := r * (1.45 if i % 2 == 0 else 1.15)
		var v := Vector3(cos(a), sin(a), 0)
		var s := Vector3(-sin(a), cos(a), 0) * r * 0.16
		_tri("m", v * q, v * r * 0.8 + s, v * r * 0.8 - s, Vector3(0, 0, 1), GOLD_L, GOLD, GOLD_D)
	for i in 24:
		var a := TAU * i / 24.0
		var b := TAU * (i + 1) / 24.0
		_tri("m", Vector3(0, 0, 0.16), Vector3(cos(a), sin(a), 0.3) * Vector3(r, r, 0.2), Vector3(cos(b), sin(b), 0.3) * Vector3(r, r, 0.2), Vector3(0, 0, 1), GOLD_L, GOLD, GOLD)
	box(Vector3(0, -r * 0.35, 0.14), Vector3(r * 0.85, 0.035, 0.03), GOLD_D * 0.6)


func _block(c: Vector3, e: Vector3, col: Color) -> void:
	box(c, e, col)
	box(c + Vector3(0, e.y - 0.015, 0), Vector3(e.x + 0.008, 0.018, e.z + 0.008), col * 1.25)


## 길가 제단: 지붕 얹은 감실 + 촛농 + 두고 간 신발·인형
func wayside(d: Dictionary) -> void:
	_begin(d)
	_block(Vector3(0, 0.35, 0), Vector3(0.62, 0.35, 0.5), OLD * 0.95)
	_block(Vector3(0, 0.76, 0), Vector3(0.7, 0.07, 0.56), OLD * 1.12)
	for s: float in [-1.0, 1.0]:
		_block(Vector3(s * 0.5, 1.28, -0.05), Vector3(0.1, 0.45, 0.38), OLD)
	_quad1("m", Vector3(-0.42, 0.83, -0.3), Vector3(0.42, 0.83, -0.3), Vector3(0.42, 1.75, -0.3), Vector3(-0.42, 1.75, -0.3), Vector3(0, 0, 1), Color(0.05, 0.045, 0.04))
	for s: float in [-1.0, 1.0]:
		_quad("m", Vector3(0, 2.25, -0.45), Vector3(0, 2.25, 0.5), Vector3(s * 0.82, 1.7, 0.5), Vector3(s * 0.82, 1.7, -0.45), Vector3(s * 0.4, 1, 0.2), [OLD * 1.1, OLD * 1.25, OLD * 0.9, OLD * 0.8])
	_tri("m", Vector3(-0.8, 1.7, 0.48), Vector3(0.8, 1.7, 0.48), Vector3(0, 2.23, 0.48), Vector3(0, 0, 1), OLD * 0.8, OLD * 0.8, OLD)
	var keep := xf
	xf = xf * Transform3D(Basis(), Vector3(0, 1.35, -0.2))
	_deckless_sun(0.24)
	xf = keep
	for i in 7:
		var x := _r.randf_range(-0.55, 0.55)
		var h := _r.randf_range(0.08, 0.22)
		_tube(Vector3(x, 0.83, 0.38), Vector3(x, 0.83 + h, 0.38), 0.045, 0.04, Color(0.75, 0.68, 0.5))
		if i % 2 == 0:
			ball_sq(Vector3(x, 0.87 + h, 0.38), Vector3(0.03, 0.06, 0.03), Color(1.5, 0.95, 0.4))
	for i in 9:  # 두고 간 신발들
		var x := -1.15 + 0.28 * i
		var c := Color(0.25, 0.15, 0.09) * _r.randf_range(0.7, 1.7)
		ball_sq(Vector3(x, 0.07, 0.85 + 0.12 * (i % 2)), Vector3(0.07, 0.06, 0.14), c)
		ball_sq(Vector3(x, 0.14, 0.78 + 0.12 * (i % 2)), Vector3(0.06, 0.08, 0.06), c * 1.15)


## 꽂힌 깃대 줄: 싸움에서 돌아오지 못한 부대마다 하나. {n, w}
func banners(d: Dictionary) -> void:
	_begin(d)
	var n := int(d.get("n", 5))
	var w := float(d.get("w", 6.0))
	var cs := [Color(0.4, 0.09, 0.07), Color(0.12, 0.17, 0.3), Color(0.42, 0.31, 0.1), Color(0.16, 0.24, 0.13), Color(0.32, 0.3, 0.27)]
	for i in n:
		var x := lerpf(-w * 0.5, w * 0.5, float(i) / maxi(1, n - 1)) + _r.randf_range(-0.2, 0.2)
		var z := _r.randf_range(-0.4, 0.4)
		var lean := _r.randf_range(-0.3, 0.3)
		var h := _r.randf_range(2.2, 3.1)
		var top := Vector3(x + lean, h, z)
		_heap(Vector3(x, 0, z), 0.32, Color(0.25, 0.18, 0.11))
		bar(Vector3(x, 0, z), top, 0.07, LOG * 2.4)
		ball(top, 0.08, GOLD_D)
		var c: Color = cs[i % cs.size()]
		for q in 4:
			var y0 := h - 0.1 - 0.28 * q
			var sw := 0.12 * sin(q * 1.7 + i)
			var ln := 0.85 - 0.12 * q * (0.6 + 0.6 * _r.randf())
			_quad("m", Vector3(x + lean * y0 / h, y0, z + 0.03), Vector3(x + lean * y0 / h + ln, y0 - 0.1 + sw, z + 0.16), Vector3(x + lean * y0 / h + ln * 0.93, y0 - 0.38 + sw, z + 0.18), Vector3(x + lean * (y0 - 0.28) / h, y0 - 0.28, z + 0.03), Vector3(0, 0.2, 1), [c * 1.25, c * 0.95, c * 0.8, c])


func _heap(c: Vector3, r: float, col: Color) -> void:
	for i in 6:
		var a := TAU * i / 6.0
		ball_sq(c + Vector3(cos(a) * r * 0.5, 0.04, sin(a) * r * 0.4), Vector3(r * 0.5, 0.1, r * 0.4), col * _r.randf_range(0.8, 1.3))


## 버려진 노포(바퀴 달린 큰 쇠뇌): 동쪽을 겨눈 채 굳었다
func ballista(d: Dictionary) -> void:
	_begin(d)
	xf = Transform3D(Basis(Vector3.UP, float(d.get("turn", 0.1))), Vector3.ZERO)
	var wd := LOG * 1.7
	for z: float in [-0.45, 0.45]:
		bar(Vector3(-1.2, 0.5, z), Vector3(0.9, 0.62, z), 0.16, wd)
		for x: float in [-0.75, 0.55]:
			for i in 12:
				var a := TAU * i / 12.0
				var b := TAU * (i + 1) / 12.0
				var ct := Vector3(x, 0.42, z * 1.45)
				bar(ct + Vector3(cos(a), sin(a), 0) * 0.42, ct + Vector3(cos(b), sin(b), 0) * 0.42, 0.09, wd * 0.8)
				if i % 2 == 0:
					bar(ct, ct + Vector3(cos(a), sin(a), 0) * 0.4, 0.05, wd)
			ball(Vector3(x, 0.42, z * 1.5), 0.09, GOLD_D * 0.8)
	bar(Vector3(-1.4, 0.85, 0), Vector3(1.5, 1.45, 0), 0.24, wd * 1.1)
	for s: float in [-1.0, 1.0]:
		bar(Vector3(0.95, 1.33, s * 0.12), Vector3(0.62, 1.4, s * 1.35), 0.14, wd * 1.25)
		bar(Vector3(0.62, 1.4, s * 1.35), Vector3(-0.7, 1.06, 0), 0.03, Color(0.55, 0.5, 0.4))
	bar(Vector3(-0.8, 1.14, 0), Vector3(1.9, 1.7, 0), 0.07, Color(0.4, 0.38, 0.36))
	_tri("m", Vector3(1.9, 1.78, 0), Vector3(1.9, 1.62, 0.06), Vector3(2.2, 1.77, 0), Vector3(0, 0.5, 1), GOLD_L, GOLD_D, GOLD)
	for i in 5:
		bar(Vector3(-1.2 + 0.1 * i, 0.05, 1.1 + 0.06 * i), Vector3(0.6 + 0.1 * i, 0.07, 1.0 + 0.09 * i), 0.06, wd * 1.3)


const SEAM := 0.021  # 줄눈 반 폭: 두 쪽을 더해 화면 1도트(1/32칸 ÷ 눌림 0.78)보다 가늘면 도트에 맞출 때 점선으로 끊긴다(2027-01-02)


## 돌을 고리 모양으로 하나하나 놓는다(줄눈은 밑에 깐 어두운 판이 드러난 것). size = 돌 하나의 길이
func stone_ring(q0: float, q1: float, y: float, size: float, col: Color, vary := 0.09, joint := SEAM) -> void:
	var n := maxi(8, roundi(TAU * (q0 + q1) * 0.5 / size))
	var off := _r.randf() * TAU / n
	var cut := []  # 이웃한 돌은 끝을 나눠 쓴다 — 따로 흔들면 줄눈이 없어지거나 끊겨 외톨이 점이 된다
	for i in n:
		cut.append(off + TAU * (i + _r.randf_range(-0.12, 0.12)) / n)
	cut.append(float(cut[0]) + TAU)
	for i in n:
		var k := _r.randf_range(1.0 - vary, 1.0 + vary)
		var c := Color(col.r * k, col.g * k, col.b * k * _r.randf_range(0.95, 1.04))
		var a: float = cut[i]
		var b: float = cut[i + 1]
		var g0 := joint / q0
		var g1 := joint / q1
		var p := func(t: float, q: float) -> Vector3: return Vector3(sin(t) * q, y, -cos(t) * q)
		_quad("m", p.call(a + g0, q0 + joint), p.call(b - g0, q0 + joint), p.call(b - g1, q1 - joint), p.call(a + g1, q1 - joint), Vector3.UP, [c * 0.95, c, c * 1.06, c * 1.02])


## 축제 광장의 해시계 돌바닥: 가운데 해 무늬 → 잔돌 고리와 열두 갈래 → 시각을 새긴 푸른 띠 → 둘레돌. {"r": 바깥 반지름}
func sun_plaza(d: Dictionary) -> void:
	var r := float(d.get("r", 13.8))
	var pale := Color(0.6, 0.57, 0.49)
	var warm := Color(0.5, 0.45, 0.36)
	var sand := Color(0.52, 0.44, 0.34)
	var blue := Color(0.17, 0.23, 0.31)
	var seam := Color(0.15, 0.145, 0.125)
	inlay(0.0, r + SEAM, 0.012, seam, 96)
	var star := r * 0.44
	var band := r * 0.88
	# 해 무늬 밑의 잔돌
	var q := 1.6
	var fine := (star - 0.12 - q) / roundi((star - 0.12 - q) / 0.42)
	while q < star - 0.2:
		stone_ring(q, q + fine, 0.016, 0.46, pale * 0.96, 0.07)
		q += fine
	for i in 16:  # 빛살: 반은 밝고 반은 어둡게(깎은 돌)
		var a := TAU * i / 16.0
		var big := i % 2 == 0
		var u := Vector3(sin(a), 0, -cos(a))
		var s := Vector3(cos(a), 0, sin(a))
		var tip := u * (star - 0.35 if big else star * 0.74)
		var hip := u * 2.1
		var w := 0.62 if big else 0.4
		var y := Vector3(0, 0.022 if big else 0.019, 0)
		var c0 := blue * 1.25 if big else sand * 1.12
		var c1 := blue * 0.78 if big else sand * 0.78
		_tri("m", hip - s * (w + 0.06) + y, hip + s * (w + 0.06) + y, tip + u * 0.14 + y, Vector3.UP, seam, seam, seam)
		y.y += 0.003
		_tri("m", hip - s * w + y, hip + y, tip + y, Vector3.UP, c0, c0, c0 * 1.1)
		_tri("m", hip + y, hip + s * w + y, tip + y, Vector3.UP, c1, c1, c1 * 1.1)
	stone_ring(star - 0.12, star + 0.14, 0.018, 0.5, GOLD * 0.66, 0.07)
	stone_ring(star + 0.14, star + 0.8, 0.018, 0.95, blue, 0.14)
	stone_ring(star + 0.8, star + 1.04, 0.018, 0.5, GOLD * 0.66, 0.07)
	# 잔돌 고리: 두 줄마다 조금씩 짙어져 안에서 밖으로 번진다
	var q0 := star + 1.04
	var rows := maxi(4, roundi((band - q0) / 0.52))
	var step := (band - q0) / rows
	for i in rows:
		var t := float(i) / rows
		stone_ring(q0 + step * i, q0 + step * (i + 1), 0.016, 0.62, (sand * 0.95 if i % 4 == 3 else pale.lerp(warm, t)), 0.11)
	for i in 12:  # 열두 갈래: 긴 판돌 줄
		var a := TAU * i / 12.0
		var main := i % 3 == 0
		var w := 0.95 if main else 0.27
		ray(a, q0, band, w + SEAM * 2.0, w + SEAM * 2.0, 0.02, seam)
		var n := roundi((band - q0) / (0.85 if main else 1.1))
		for j in n:
			var e0 := lerpf(q0, band, float(j) / n) + SEAM
			var e1 := lerpf(q0, band, float(j + 1) / n) - SEAM
			var c := pale * _r.randf_range(1.02, 1.2)
			if main:
				var cut := 0.0 if j % 2 else 0.32
				var u := Vector3(sin(a), 0, -cos(a))
				var s := Vector3(cos(a), 0, sin(a))
				for h: Array in [[-w, cut - SEAM], [cut + SEAM, w]]:
					c = pale * _r.randf_range(1.02, 1.2)
					_quad1("m", u * e0 + s * float(h[0]) + Vector3(0, 0.024, 0), u * e0 + s * float(h[1]) + Vector3(0, 0.024, 0), u * e1 + s * float(h[1]) + Vector3(0, 0.024, 0), u * e1 + s * float(h[0]) + Vector3(0, 0.024, 0), Vector3.UP, c)
			else:
				ray(a, e0, e1, w, w, 0.024, c)
	# 시각을 새긴 푸른 띠
	stone_ring(band, band + 0.2, 0.026, 0.5, GOLD * 0.66, 0.07)
	stone_ring(band + 0.2, r - 0.66, 0.026, 1.05, blue, 0.14)
	stone_ring(r - 0.66, r - 0.5, 0.026, 0.5, GOLD * 0.66, 0.07)
	stone_ring(r - 0.5, r, 0.026, 1.2, pale * 1.15, 0.08)
	var mid := (band + r - 0.46) * 0.5
	for i in 24:
		var a := TAU * i / 24.0
		var u := Vector3(sin(a), 0, -cos(a))
		var s := Vector3(cos(a), 0, sin(a))
		var c := u * mid + Vector3(0, 0.032, 0)
		var k := 0.36 if i % 2 == 0 else 0.13
		_quad1("m", c - u * k, c + s * k * 0.62, c + u * k, c - s * k * 0.62, Vector3.UP, GOLD * (1.0 if i % 2 == 0 else 0.8))
