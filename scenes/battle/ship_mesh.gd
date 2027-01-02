extends "res://scenes/battle/stage_mesh.gd"
## 별배(2026-12-29 — 사용자: 관짝 같다, 뱃머리가 너무 깔끔하게 잘렸다, 갑판 무늬가 되풀이된다). map_movers "grand"가 부른다.
## ship_hull {path, end, h, gap}: 배가 부른 옆구리(판 아홉 줄) + 갈비뼈 + 흙더미·버팀목  ·  ship_deck {path, end, masts, star}: 뱃머리로 모이는 널 갑판 + 뱃전 + 부러진 돛대
## path = 부러진 끝(북) → 뱃머리 → 부러진 끝(남)의 꺾은선([x, z] 도면 자리), 둥글게 다듬는다. end = 부러진 쪽(−1 서, 1 동)

const HULL := Color(0.25, 0.165, 0.115)
const DECK := Color(0.41, 0.31, 0.225)
const PROF := [[0.02, 0.0], [0.3, 0.1], [0.62, 0.22], [0.84, 0.35], [0.92, 0.48], [0.84, 0.61], [0.62, 0.74], [0.32, 0.87], [0.05, 1.0]]  # [밖으로, 갑판에서 내려온 비율]


func _course(d: Dictionary) -> PackedVector2Array:
	var p := PackedVector2Array()
	for q: Array in d["path"]:
		p.append(Vector2(float(q[0]) - 0.5, float(q[1]) - 0.5))
	for k in 3:
		var o := PackedVector2Array([p[0]])
		for i in p.size() - 1:
			if i > 0:
				o.append(p[i].lerp(p[i + 1], 0.25))
			if i < p.size() - 2:
				o.append(p[i].lerp(p[i + 1], 0.75))
		o.append(p[-1])
		p = o
	var out := PackedVector2Array()  # 고른 간격
	for i in p.size() - 1:
		var n := maxi(1, roundi(p[i].distance_to(p[i + 1]) / 0.55))
		for j in n:
			out.append(p[i].lerp(p[i + 1], float(j) / n))
	out.append(p[-1])
	return out


func _outs(p: PackedVector2Array) -> PackedVector2Array:
	var mid := Vector2.ZERO
	for q in p:
		mid += q / p.size()
	var out := PackedVector2Array()
	for i in p.size():
		var t := (p[mini(i + 1, p.size() - 1)] - p[maxi(i - 1, 0)]).normalized()
		var n := Vector2(-t.y, t.x)
		out.append(n if n.dot(p[i] - mid) > 0.0 else -n)
	return out


func ship_hull(d: Dictionary) -> void:
	_begin(d)
	var p := _course(d)
	var o := _outs(p)
	var h := float(d.get("h", 5.0))
	var gap: Array = d.get("gap", [])
	var rows := PROF.size() - 1
	var len0 := 0.0
	var total := 0.0
	for i in p.size() - 1:
		total += p[i].distance_to(p[i + 1])
	var jag := []
	for r in rows:
		jag.append([_r.randf_range(0.0, 1.9), _r.randf_range(0.0, 1.9)])
	var at := func(i: int, r: int, lip: float) -> Vector3:
		var q: Array = PROF[r]
		var v := p[i] + o[i] * (float(q[0]) + lip)
		return Vector3(v.x, h * (1.0 - float(q[1])), v.y)
	for i in p.size() - 1:
		var seg := p[i].distance_to(p[i + 1])
		if o[i].y > -0.55 or absf(o[i].x) > 0.5:
			for r in rows:
				if len0 < float(jag[r][0]) or total - len0 - seg < float(jag[r][1]):
					continue
				if not gap.is_empty() and o[i].y > 0.4 and p[i].x > float(gap[0]) - 0.5 - 0.35 * (r % 3) and p[i].x < float(gap[1]) - 0.5 + 0.3 * ((r + 1) % 3) and r >= 2:
					continue
				var f := Vector3(o[i].x, 0.7 - 1.5 * float(r) / rows, o[i].y)
				var board := int((len0 + 3.7 * r) / 3.1)
				var tone := 0.78 + 0.4 * fposmod(sin(board * 12.99 + r * 78.2) * 4375.5, 1.0)
				var light := (1.35 - 0.95 * float(r) / rows) * (1.0 + 0.22 * -o[i].x)
				var c := HULL * tone * light
				if r == 1:
					c = Color(0.13, 0.16, 0.27) * light * tone  # 남빛 띠
				var a: Vector3 = at.call(i, r, 0.0)
				var b: Vector3 = at.call(i + 1, r, 0.0)
				var b2: Vector3 = at.call(i + 1, r + 1, 0.05)
				var a2: Vector3 = at.call(i, r + 1, 0.05)
				_quad("m", a, b, b2, a2, f, [c * 1.12, c * 1.12, c * 0.86, c * 0.86])
				_quad1("m", a2, b2, at.call(i + 1, r + 1, -0.03), at.call(i, r + 1, -0.03), Vector3.DOWN + f, DARK * 1.4)  # 널 겹친 턱
				if int((len0 + seg + 3.7 * r) / 3.1) != board:
					bar(b + Vector3(o[i].x, 0, o[i].y) * 0.01, b2 + Vector3(o[i].x, 0, o[i].y) * 0.01, 0.022, DARK * 1.5)
				if i % 2 == 0:
					ball(a.lerp(a2, 0.5) + Vector3(o[i].x, 0, o[i].y) * 0.015, 0.022, Color(0.5, 0.37, 0.2))
			# 금 테 두 줄
			for q: float in [0.98, 1.9]:
				if len0 > 1.2 and total - len0 > 1.4:
					var r0 := int(q)
					var fr := q - r0
					bar((at.call(i, r0, 0.03) as Vector3).lerp(at.call(i, r0 + 1, 0.06), fr), (at.call(i + 1, r0, 0.03) as Vector3).lerp(at.call(i + 1, r0 + 1, 0.06), fr), 0.06, GOLD_D * 1.5)
		# 둥근 창
		if o[i].y > 0.35 and i % 6 == 3 and len0 > 2.5 and total - len0 > 2.6 and (gap.is_empty() or p[i].x < float(gap[0]) - 1.6 or p[i].x > float(gap[1]) + 0.8):
			var c0: Vector3 = (at.call(i, 3, 0.06) as Vector3)
			var u := Vector3(o[i].x, 0.12, o[i].y).normalized()
			var side := Vector3(-u.z, 0, u.x).normalized()
			var up := side.cross(u).normalized() * -1.0
			for k in 14:
				var a := TAU * k / 14.0
				var b := TAU * (k + 1) / 14.0
				var va := side * cos(a) + up * sin(a)
				var vb := side * cos(b) + up * sin(b)
				_tri("m", c0 + u * 0.03, c0 + va * 0.2 + u * 0.03, c0 + vb * 0.2 + u * 0.03, u, Color(0.5, 0.75, 1.1), Color(0.12, 0.2, 0.42), Color(0.12, 0.2, 0.42))
				bar(c0 + va * 0.24 + u * 0.05, c0 + vb * 0.24 + u * 0.05, 0.075, GOLD_D * 1.6)
		len0 += seg
	# 부러진 끝: 드러난 갈비뼈와 찢긴 널
	var end := float(d.get("end", -1.0))
	for s: int in [0, 1]:
		var i0 := 0 if s == 0 else p.size() - 1
		for k in 4:
			var x := -end * (0.15 + 0.62 * k) + end * 0.45
			if s == 0 and k > 1:
				continue
			for r in rows:
				var a: Vector3 = at.call(i0, r, -0.13)
				var b: Vector3 = at.call(i0, r + 1, -0.13)
				if k == 0 and r < 2 + s:
					continue
				bar(a + Vector3(x, 0, 0), b + Vector3(x, 0, 0), 0.13, HULL * (1.5 if s == 1 else 1.1))
		for r in range(0, rows):
			var a: Vector3 = at.call(i0, r, 0.02)
			var j := float(jag[r][s])
			for t in 2:
				var ln := _r.randf_range(0.25, 0.75)
				var y := lerpf(a.y, (at.call(i0, r + 1, 0.02) as Vector3).y, 0.3 + 0.4 * t)
				var q := Vector3(a.x - end * j, y, a.z)
				bar(q, q + Vector3(end * ln, _r.randf_range(-0.12, 0.1), _r.randf_range(-0.05, 0.12)), 0.06, HULL * _r.randf_range(1.3, 2.0))
	_berth(d, p, o, h, gap)


## 배가 서 있을 수 있는 까닭: 밀려 쌓인 흙과 바위, 야영한 사람들이 괸 버팀목
func _berth(d: Dictionary, p: PackedVector2Array, o: PackedVector2Array, h: float, gap: Array) -> void:
	var soil := _c(d.get("soil"), Color(0.27, 0.215, 0.145))
	var len0 := 0.0
	for i in p.size() - 1:
		var seg := p[i].distance_to(p[i + 1])
		len0 += seg
		if o[i].y < 0.1 and absf(o[i].x) < 0.6:
			continue
		var open: bool = not gap.is_empty() and o[i].y > 0.4 and p[i].x > float(gap[0]) - 1.2 and p[i + 1].x < float(gap[1]) + 0.3
		if open:
			continue
		var prof := func(k: int) -> Array:
			var n := 0.5 + 0.5 * sin(p[k].x * 1.7) * cos(p[k].y * 1.3 + p[k].x * 0.6)
			return [[-0.1, 1.05 + 0.5 * n], [0.4, 0.78 + 0.4 * n], [0.72, 0.36 + 0.2 * n], [1.0 + 0.25 * n, -0.03]]
		var pa: Array = prof.call(i)
		var pb: Array = prof.call(i + 1)
		for r in 3:
			var va := p[i] + o[i] * float(pa[r][0])
			var vb := p[i + 1] + o[i + 1] * float(pb[r][0])
			var wa := p[i] + o[i] * float(pa[r + 1][0])
			var wb := p[i + 1] + o[i + 1] * float(pb[r + 1][0])
			var c := soil * (1.25 - 0.17 * r) * _r.randf_range(0.93, 1.07)
			_quad("m", Vector3(va.x, pa[r][1], va.y), Vector3(vb.x, pb[r][1], vb.y), Vector3(wb.x, pb[r + 1][1], wb.y), Vector3(wa.x, pa[r + 1][1], wa.y), Vector3(o[i].x, 1.0, o[i].y), [c, c, c * 0.86, c * 0.86])
		if _r.randf() < 0.5:
			var q := p[i] + o[i] * _r.randf_range(0.55, 1.0)
			ball_sq(Vector3(q.x, 0.16, q.y), Vector3(1.0, 0.7, 0.85) * _r.randf_range(0.16, 0.4), Color(0.33, 0.33, 0.31) * _r.randf_range(0.8, 1.25))
		if _r.randf() < 0.5:  # 풀
			var q := p[i] + o[i] * _r.randf_range(0.5, 1.1)
			for k in 5:
				bar(Vector3(q.x, 0.2, q.y), Vector3(q.x + _r.randf_range(-0.16, 0.16), _r.randf_range(0.4, 0.62), q.y + 0.05), 0.03, Color(0.3, 0.34, 0.13) * _r.randf_range(0.7, 1.3))
		if i % 7 == 2 and o[i].y > 0.2:  # 버팀목: 배 부른 데를 받친다
			var top := p[i] + o[i] * 0.9
			var foot := p[i] + o[i] * 1.55
			bar(Vector3(foot.x + 0.2, 0.0, foot.y), Vector3(top.x, h * 0.5, top.y), 0.15, LOG * 2.0)
			box(Vector3(top.x, h * 0.5, top.y), Vector3(0.24, 0.07, 0.12), LOG * 2.6)
			box(Vector3(foot.x + 0.2, 0.06, foot.y), Vector3(0.24, 0.07, 0.16), LOG * 1.6)


func ship_deck(d: Dictionary) -> void:
	_begin(d)
	var p := _course(d)
	var o := _outs(p)
	var end := float(d.get("end", -1.0))
	var zmin := INF
	var zmax := -INF
	for q in p:
		zmin = minf(zmin, q.y)
		zmax = maxf(zmax, q.y)
	var bx := p[0].x
	var hole: Array = d.get("holes", [])
	var n := roundi((zmax - zmin) / 0.36)
	var pw := (zmax - zmin) / n
	_quad1("m", Vector3(minf(bx, bx - end * 3.0), -0.12, zmin + 0.3), Vector3(maxf(bx, bx - end * 3.0), -0.12, zmin + 0.3), Vector3(maxf(bx, bx - end * 3.0), -0.12, zmax - 0.3), Vector3(minf(bx, bx - end * 3.0), -0.12, zmax - 0.3), Vector3.UP, DARK * 0.8)
	for k in n:
		var z0 := zmin + pw * k
		var zc := z0 + pw * 0.5
		var far := bx
		for i in p.size() - 1:  # 뱃머리 쪽 끝
			if (p[i].y - zc) * (p[i + 1].y - zc) <= 0.0 and p[i].y != p[i + 1].y:
				far = p[i].lerp(p[i + 1], (zc - p[i].y) / (p[i + 1].y - p[i].y)).x
		var tear := _r.randf_range(-0.35, 1.5) if k > 0 and k < n - 1 else 0.2
		var x0 := minf(bx - end * tear, far)
		var x1 := maxf(bx - end * tear, far)
		var x := x0
		while x < x1 - 0.05:
			var ln := minf(_r.randf_range(1.6, 4.6), x1 - x)
			if x1 - x - ln < 0.5:
				ln = x1 - x
			var gone := false
			for q: Array in hole:
				gone = gone or (absf(zc + 0.5 - float(q[1])) < float(q[3]) * 0.5 * _r.randf_range(0.7, 1.2) and x + ln * 0.5 + 0.5 > float(q[0]) - float(q[2]) * 0.5 and x + 0.5 < float(q[0]) + float(q[2]) * 0.3)
			if not gone:
				var warm := _r.randf()
				var c := DECK.lerp(Color(0.33, 0.315, 0.3), warm * 0.55) * _r.randf_range(0.74, 1.14)  # 바랜 널
				var y := 0.05 + _r.randf_range(-0.012, 0.016)
				var a := Vector3(x + 0.012, y, z0 + 0.018)
				var e := Vector3(x + ln - 0.012, y, z0 + pw - 0.018)
				_quad("m", a, Vector3(e.x, y, a.z), e, Vector3(a.x, y, e.z), Vector3.UP, [c * 1.08, c * 1.02, c * 0.9, c * 0.96])
				_quad1("m", Vector3(a.x, y + 0.002, a.z), Vector3(e.x, y + 0.002, a.z), Vector3(e.x, y + 0.002, a.z + 0.035), Vector3(a.x, y + 0.002, a.z + 0.035), Vector3.UP, c * 1.4)
				for g in _r.randi() % 3:  # 나뭇결
					var gx := _r.randf_range(a.x, maxf(a.x, e.x - 0.7))
					var gz := _r.randf_range(a.z + 0.08, e.z - 0.05)
					var gl := minf(_r.randf_range(0.4, 1.6), e.x - gx)
					_quad1("m", Vector3(gx, y + 0.003, gz), Vector3(gx + gl, y + 0.003, gz), Vector3(gx + gl, y + 0.003, gz + 0.014), Vector3(gx, y + 0.003, gz + 0.014), Vector3.UP, c * 0.66)
				for s: float in [a.x + 0.07, e.x - 0.07]:
					for t: float in [0.28, 0.72]:
						_quad1("m", Vector3(s - 0.018, y + 0.004, lerpf(a.z, e.z, t) - 0.018), Vector3(s + 0.018, y + 0.004, lerpf(a.z, e.z, t) - 0.018), Vector3(s + 0.018, y + 0.004, lerpf(a.z, e.z, t) + 0.018), Vector3(s - 0.018, y + 0.004, lerpf(a.z, e.z, t) + 0.018), Vector3.UP, Color(0.13, 0.1, 0.09))
				if _r.randf() < 0.08:  # 별가루 이끼
					ball_sq(Vector3(_r.randf_range(a.x, e.x), y + 0.01, zc), Vector3(_r.randf_range(0.1, 0.3), 0.02, 0.12), Color(0.25, 0.33, 0.2))
			x += ln
	for k in range(1, 9):  # 뚫린 데 밑의 들보
		for q: Array in hole:
			var hx := float(q[0]) - 0.5 + (k - 4.5) * 0.7
			if absf(k - 4.5) * 0.7 < float(q[2]) * 0.5:
				bar(Vector3(hx, -0.14, float(q[1]) - 0.5 - float(q[3]) * 0.6), Vector3(hx, -0.14, float(q[1]) - 0.5 + float(q[3]) * 0.6), 0.12, HULL * 0.9)
	for q: Array in hole:
		box(Vector3(float(q[0]) - 0.5, -0.34, float(q[1]) - 0.5), Vector3(float(q[2]) * 0.55, 0.02, float(q[3]) * 0.6), DARK * 0.7)
	_bulwark(p, o, end)
	if d.has("star"):
		_deck_star(Vector3(float(d["star"][0]) - 0.5, 0.075, float(d["star"][1]) - 0.5), float(d["star"][2]))
	for q: Array in d.get("masts", []):
		_mast(Vector3(float(q[0]) - 0.5, 0, float(q[1]) - 0.5), float(q[2]), float(q[3]), float(q[4]) if q.size() > 4 else 0.0)
	for q: Array in d.get("hatches", []):
		_hatch(Vector3(float(q[0]) - 0.5, 0.05, float(q[1]) - 0.5), float(q[2]) * 0.5, float(q[3]) * 0.5)


func _bulwark(p: PackedVector2Array, o: PackedVector2Array, _end: float) -> void:
	var n := p.size() - 1
	for i in n:
		var lost: bool = fposmod(sin(i * 91.7 + seed_v) * 437.5, 1.0) < 0.1
		var a := Vector3(p[i].x, 0, p[i].y)
		var b := Vector3(p[i + 1].x, 0, p[i + 1].y)
		var u := Vector3(o[i].x, 0, o[i].y)
		bar(a + Vector3(0, 0.08, 0), b + Vector3(0, 0.08, 0), 0.22, Color(0.33, 0.235, 0.165))
		if lost or i < 1 or i >= n - 1:
			continue
		var c := HULL * _r.randf_range(1.1, 1.45)
		_quad1("m", a + Vector3(0, 0.12, 0), b + Vector3(0, 0.12, 0), b + Vector3(0, 0.6, 0), a + Vector3(0, 0.6, 0), -u, c * 0.8)
		_quad1("m", a + u * 0.07 + Vector3(0, 0.0, 0), b + u * 0.07 + Vector3(0, 0.0, 0), b + u * 0.07 + Vector3(0, 0.6, 0), a + u * 0.07 + Vector3(0, 0.6, 0), u, c * 1.15)
		bar(a + Vector3(0, 0.63, 0), b + Vector3(0, 0.63, 0), 0.17, Color(0.46, 0.35, 0.25))
		bar(a + u * 0.09 + Vector3(0, 0.42, 0), b + u * 0.09 + Vector3(0, 0.42, 0), 0.05, GOLD_D * 1.5)
		if i % 3 == 0:
			box(a + Vector3(0, 0.34, 0) - u * 0.05, Vector3(0.07, 0.36, 0.07), HULL * 1.9)
			ball(a + Vector3(0, 0.76, 0) - u * 0.03, 0.08, GOLD_D * 1.7)
	# 뱃머리 별
	var tip := 0
	for i in p.size():
		if absf(p[i].x - p[0].x) > absf(p[tip].x - p[0].x):
			tip = i
	var c := Vector3(p[tip].x, 0.75, p[tip].y)
	var out := Vector3(o[tip].x, 0, o[tip].y)
	bar(c, c + out * 1.7 + Vector3(0, 0.75, 0), 0.2, HULL * 1.9)
	c += out * 1.75 + Vector3(0, 0.8, 0)
	for i in 8:
		var a := TAU * i / 8.0
		var r := 0.62 if i % 2 == 0 else 0.34
		var v := Vector3(cos(a), sin(a), 0)
		var s := Vector3(-sin(a), cos(a), 0)
		_tri("m", c + v * r, c + s * 0.12 + Vector3(0, 0, 0.1), c + Vector3(0, 0, 0.16), Vector3(0, 0, 1), GOLD_L, GOLD, GOLD_L)
		_tri("m", c + v * r, c - s * 0.12 + Vector3(0, 0, 0.1), c + Vector3(0, 0, 0.16), Vector3(0, 0, 1), GOLD_D, GOLD_D, GOLD)
	ball(c + Vector3(0, 0, 0.14), 0.13, Color(0.55, 0.8, 1.2))


## 갑판에 박은 별 지도: 남빛 원판 + 놋 고리 + 여덟 살 별
func _deck_star(c: Vector3, r: float) -> void:
	var keep := xf
	xf = xf * Transform3D(Basis(), c)
	inlay(0.0, r, 0.0, Color(0.1, 0.13, 0.25), 40)
	inlay(r * 0.94, r * 1.03, 0.006, GOLD_D * 1.6, 40)
	inlay(r * 0.6, r * 0.64, 0.006, GOLD_D * 1.4, 40)
	for i in 16:
		var a := TAU * i / 16.0
		var q := r * (0.9 if i % 4 == 0 else (0.56 if i % 2 == 0 else 0.38))
		var u := Vector3(sin(a), 0, -cos(a))
		var s := Vector3(cos(a), 0, sin(a)) * r * (0.09 if i % 2 == 0 else 0.13)
		var up := Vector3(0, 0.01 + 0.001 * i + (0.032 if i % 4 == 0 else (0.016 if i % 2 == 0 else 0.0)), 0)  # 살마다 높이가 달라야 한다(같으면 겹친 데가 빗살처럼 얼룩진다). 긴 살이 위
		_tri("m", up + u * q, up + s, up, Vector3.UP, GOLD_L, GOLD, GOLD)
		_tri("m", up + u * q, up - s, up, Vector3.UP, GOLD_D, GOLD_D * 0.9, GOLD_D)
	for i in 26:
		var a := _r.randf() * TAU
		disc_flat(Vector3(cos(a), 0, sin(a)) * r * _r.randf_range(0.66, 0.9) + Vector3(0, 0.012, 0), _r.randf_range(0.02, 0.05), Color(0.75, 0.88, 1.1))
	xf = keep


## 부러진 돛대: 굽·쇠테·찢긴 끝·밧줄·늘어진 돛
func _mast(c: Vector3, h: float, lean: float, sail: float) -> void:
	var up := Vector3(lean, 1.0, lean * 0.3).normalized()
	lathe("m", c, [[0.42, 0.05], [0.42, 0.2], [0.3, 0.32]], 12, HULL * 1.6)
	_tube(c, c + up * h, 0.24, 0.16, HULL * 1.75)
	for t: float in [0.2, 0.5, 0.78]:
		_tube(c + up * h * t, c + up * (h * t + 0.12), 0.27 - 0.07 * t, 0.27 - 0.07 * t, GOLD_D * 1.3)
	for i in 6:
		var a := TAU * i / 6.0
		var q := Vector3(cos(a), 0, sin(a)) * 0.1
		bar(c + up * h + q, c + up * (h + _r.randf_range(0.25, 0.75)) + q * 1.4, 0.07, HULL * _r.randf_range(2.0, 2.8))
	var y := c + up * h * 0.72
	bar(y + Vector3(-1.5, 0.15, 0.1), y + Vector3(1.3, -0.2, 0.1), 0.11, HULL * 1.9)
	for s: Vector3 in [Vector3(-2.6, 0, 2.9), Vector3(2.4, 0, 3.1), Vector3(-2.4, 0, -2.8), Vector3(2.7, 0, -2.6)]:
		bar(c + up * h * 0.9, Vector3(c.x, 0.1, c.z) + s, 0.03, Color(0.42, 0.34, 0.22))
	if sail > 0.0:
		var n := 9
		for i in n:
			var x0 := lerpf(-1.4, 1.15, float(i) / n)
			var x1 := lerpf(-1.4, 1.15, float(i + 1) / n)
			var l0 := sail * (0.75 + 0.35 * sin(i * 2.1))
			var l1 := sail * (0.75 + 0.35 * sin((i + 1) * 2.1))
			var fold := 0.12 * (1 if i % 2 == 0 else -1)
			var t0 := y + Vector3(x0, 0.15 - 0.13 * (x0 + 1.5), 0.16)
			var t1 := y + Vector3(x1, 0.15 - 0.13 * (x1 + 1.5), 0.16)
			var c2 := (Color(0.2, 0.22, 0.4) if i % 3 else Color(0.5, 0.48, 0.44)) * _r.randf_range(0.85, 1.15)
			_quad("m", t0, t1, t1 + Vector3(0, -l1, 0.3 - fold), t0 + Vector3(0, -l0, 0.3 + fold), Vector3(0, 0.3, 1), [c2 * 1.2, c2 * 1.2, c2 * 0.8, c2 * 0.8])


func _hatch(c: Vector3, hw: float, hd: float) -> void:
	box(c + Vector3(0, 0.03, 0), Vector3(hw, 0.02, hd), DARK * 0.6)
	for s: float in [-1.0, 1.0]:
		box(c + Vector3(s * hw, 0.13, 0), Vector3(0.08, 0.14, hd + 0.08), HULL * 1.8)
		box(c + Vector3(0, 0.13, s * hd), Vector3(hw + 0.08, 0.14, 0.08), HULL * 2.0)
	var n := roundi(hw * 2.0 / 0.28)
	for i in range(1, n):
		bar(c + Vector3(-hw + hw * 2.0 * i / n, 0.17, -hd), c + Vector3(-hw + hw * 2.0 * i / n, 0.17, hd), 0.07, DECK * 1.05)
	n = roundi(hd * 2.0 / 0.28)
	for i in range(1, n):
		bar(c + Vector3(-hw, 0.19, -hd + hd * 2.0 * i / n), c + Vector3(hw, 0.19, -hd + hd * 2.0 * i / n), 0.07, DECK * 1.2)


## 지붕 위 널길 {path, w: 너비, rail: 바깥쪽 난간} — 길을 따라 가로로 깐 널, 휘는 데는 부채꼴(천문관 돔 바깥길 등)
func catwalk(d: Dictionary) -> void:
	_begin(d)
	var p := _course(d)
	var o := _outs(p)
	var hw := float(d.get("w", 2.2)) * 0.5
	var at := func(i: int, s: float, y: float) -> Vector3: return Vector3(p[i].x + o[i].x * hw * s, y, p[i].y + o[i].y * hw * s)
	for i in p.size() - 1:
		for h in 2:  # 한 마디에 널 두 장
			var t0 := h * 0.5 + 0.03
			var t1 := h * 0.5 + 0.47
			var c := DECK.lerp(Color(0.34, 0.33, 0.31), _r.randf() * 0.5) * _r.randf_range(0.85, 1.25)
			var s0 := 1.0 + _r.randf_range(-0.04, 0.06)
			var a := (at.call(i, -1.0, 0.1) as Vector3).lerp(at.call(i + 1, -1.0, 0.1), t0)
			var b := (at.call(i, -1.0, 0.1) as Vector3).lerp(at.call(i + 1, -1.0, 0.1), t1)
			var e := (at.call(i, s0, 0.1) as Vector3).lerp(at.call(i + 1, s0, 0.1), t1)
			var f := (at.call(i, s0, 0.1) as Vector3).lerp(at.call(i + 1, s0, 0.1), t0)
			_quad("m", a, b, e, f, Vector3.UP, [c, c * 1.05, c * 0.95, c * 1.08])
			_quad1("m", f, e, e - Vector3(0, 0.1, 0), f - Vector3(0, 0.1, 0), Vector3(o[i].x, 0, o[i].y), c * 0.55)
		for s: float in [-0.8, 0.8]:
			bar(at.call(i, s, 0.03), at.call(i + 1, s, 0.03), 0.12, HULL * 0.9)
		bar(at.call(i, 1.0, 0.72), at.call(i + 1, 1.0, 0.72), 0.06, GOLD_D * 1.5)
		if i % 4 == 0:
			bar(at.call(i, 1.0, 0.0), at.call(i, 1.0, 0.8), 0.09, HULL * 1.9)
			ball((at.call(i, 1.0, 0.84) as Vector3), 0.07, GOLD_D * 1.7)
