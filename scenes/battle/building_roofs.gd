extends RefCounted
## 지붕(map_buildings.gd의 "roof" 데이터): 박공(동서·남북 용마루), 앞 박공·지붕창·굴뚝·종탑, 처짐과 뚫린 구멍.
## 재질은 그물 UV(가로 = 용마루 방향, 세로 = 물매 방향)를 화면 도트로 주어 겹이 물매를 따라 눕는다: 남쪽 물매 1칸 = 25 + 20 × 물매 줄.

const V := preload("res://scenes/battle/view3d.gd")
const GRID := 0.5   # 물매 그물 간격(칸) — 처짐·구멍이 이 단위

var m      # map_buildings
var b: Dictionary
var r: Dictionary
var st: Dictionary
var key := "shingle"
var pitch := 0.6
var eave := 0.45
var sag := 0.0
var seed_v := 0


func _init(host, building: Dictionary) -> void:
	m = host
	b = building
	r = b["data"]["roof"]
	st = b["style"]
	key = String(r.get("key", "shingle"))
	pitch = float(r.get("rise", 0.6))
	eave = float(r.get("eave", 0.28))
	sag = float(r.get("sag", 0.16 if key == "thatch" else (0.08 if key == "shingle" else 0.0)))
	var rc: Rect2i = b["rect"]
	seed_v = rc.position.x * 31 + rc.position.y * 17


func build() -> void:
	var rc: Rect2i = b["rect"]
	var y: float = m._base(Vector2i(rc.position.x, rc.end.y - 1)) + float(st["h"])
	var x0: float = rc.position.x + 0.5 - m.HT
	var x1: float = rc.end.x - 0.5 + m.HT
	var z0: float = rc.position.y + 0.5 - m.HT
	var z1: float = rc.end.y - 0.5 + m.HT
	if String(r.get("type", "ew")) == "ns":
		_ns(x0, x1, z0, z1, y, true)
	else:
		_ew(x0, x1, z0, z1, y)
	var zr := (z0 + z1) * 0.5
	for c: Array in r.get("cross", []):
		var hw := float(c[1]) * 0.5
		_ns(float(c[0]) - hw, float(c[0]) + hw, zr, z1 + 0.12, y + float(c[2] if c.size() > 2 else 0.0), true)
	for x: float in r.get("dormers", []):
		_dormer(x, y, z1)
	for c: Array in r.get("chimneys", []):
		_chimney(float(c[0]), float(c[1]), height_at(float(c[0]), float(c[1]), x0, x1, z0, z1, y))
	if r.has("turret"):
		_turret(r["turret"], height_at(float(r["turret"][0]), float(r["turret"][1]), x0, x1, z0, z1, y))


## 지붕 면 높이(굴뚝·종탑이 앉는 자리)
func height_at(x: float, z: float, x0: float, x1: float, z0: float, z1: float, y: float) -> float:
	if String(r.get("type", "ew")) == "ns":
		return y + maxf(0.0, (x1 - x0) * 0.5 - absf(x - (x0 + x1) * 0.5)) * pitch
	return y + maxf(0.0, (z1 - z0) * 0.5 - absf(z - (z0 + z1) * 0.5)) * pitch


func _hole(x: float, z: float) -> bool:
	for h: Array in r.get("holes", []):
		var d := Vector2(x - float(h[0]), z - float(h[1])).length()
		if d < float(h[2]) * (0.75 + 0.5 * m.h01(roundi(x * 2.0), roundi(z * 2.0), seed_v)):
			return true
	return false


## 처짐 + 손으로 이은 듯한 들쭉(꼭짓점 자리로 정해진 값)
func _wob(t: float, a: float, s: float) -> float:
	var jit := {"thatch": 0.07, "shingle": 0.045}.get(key, 0.012) as float
	return -sag * sin(PI * clampf(t, 0.0, 1.0)) + (m.h01(roundi(a * 4.0), roundi(s * 4.0), seed_v) - 0.5) * 2.0 * jit


## 이끼·그을음 얼룩(넓은 덩이, 꼭짓점 색)
func _tone(x: float, z: float) -> Color:
	var n: float = m.mv.ruin_t._smooth3(Vector2i(roundi(x * 1.5) + 40, roundi(z * 1.5) + 90))
	if key != "slate" and n > 0.62:
		return Color(0.92, 0.96, 0.84)
	return Color(0.94, 0.94, 0.95) if n < 0.3 else Color.WHITE


## 한쪽 물매: 용마루 선(along 방향)에서 처마까지. along_x = 용마루가 동서.
## o = 용마루 시작점(세계), len = 용마루 길이, run = 물매 수평 길이, sgn = 남(+)·북(-) 또는 동(+)·서(-)
func _slope(along_x: bool, o: Vector3, ln: float, run: float, sgn: float) -> void:
	var na := maxi(2, ceili(ln / GRID))
	var nd := maxi(2, ceili(run / GRID))
	var rows := 25.0 + 20.0 * pitch if sgn > 0.0 else maxf(6.0, 25.0 - 20.0 * pitch)
	if not along_x:
		rows = 32.0
	var au := 32.0 if along_x else 25.0
	var hint := Vector3(0, 1, 0.6 * sgn) if along_x else Vector3(0.6 * sgn, 1, 0)
	var pt := func(i: int, j: int) -> Vector3:
		var a := ln * i / na
		var d := run * j / nd
		var y := o.y - d * pitch + _wob(float(i) / na, (o.x + a) if along_x else (o.z + a), (o.z + d * sgn) if along_x else (o.x + d * sgn))
		return Vector3(o.x + a, y, o.z + d * sgn) if along_x else Vector3(o.x + d * sgn, y, o.z + a)
	for i in na:
		for j in nd:
			var p0: Vector3 = pt.call(i, j)
			var p1: Vector3 = pt.call(i + 1, j)
			var p2: Vector3 = pt.call(i + 1, j + 1)
			var p3: Vector3 = pt.call(i, j + 1)
			if _hole((p0.x + p2.x) * 0.5, (p0.z + p2.z) * 0.5):
				continue
			var a0 := ln * i / na * au + seed_v
			var a1 := ln * (i + 1) / na * au + seed_v
			var d0 := run * j / nd * rows
			var d1 := run * (j + 1) / nd * rows
			# 용마루에서 처마로 갈수록 조금 어둡게 — 큰 면이 한 색 판이 되지 않게
			var k0 := 1.04 - 0.14 * float(j) / nd
			var k1 := 1.04 - 0.14 * float(j + 1) / nd
			m.quad_uv(key, [p0, p1, p2, p3], [Vector2(a0, d0), Vector2(a1, d0), Vector2(a1, d1), Vector2(a0, d1)], hint,
				[_tone(p0.x, p0.z) * k0, _tone(p1.x, p1.z) * k0, _tone(p2.x, p2.z) * k1, _tone(p3.x, p3.z) * k1])
	if not (r.get("holes", []) as Array).is_empty():
		for i in range(0, na + 1, 2):  # 구멍으로 보이는 서까래
			var p: Vector3 = pt.call(i, 0)
			var q: Vector3 = pt.call(i, nd)
			var w := Vector3(0.06, 0, 0) if along_x else Vector3(0, 0, 0.06)
			var dn := Vector3(0, -0.14, 0)
			m._quad1("timber", p - w + dn, p + w + dn, q + w + dn, q - w + dn, hint, Color(0.8, 0.8, 0.8))
	if along_x and sgn > 0.0:
		# 남쪽 처마 끝 두께(초가는 두툼한 짚 단면, 나머지는 처마 널) + 밑 그늘
		var th := 0.26 if key == "thatch" else 0.13
		for i in na:
			var p: Vector3 = pt.call(i, nd)
			var q: Vector3 = pt.call(i + 1, nd)
			var c := Color(0.66, 0.66, 0.66) if key == "thatch" else Color(0.86, 0.86, 0.86)
			if key == "thatch":
				m.quad_uv(key, [p, q, q - Vector3(0, th, 0), p - Vector3(0, th, 0)], [Vector2(p.x * 32.0, 8), Vector2(q.x * 32.0, 8), Vector2(q.x * 32.0, 14), Vector2(p.x * 32.0, 14)], Vector3(0, 0, 1), [c, c, c * 0.8, c * 0.8])
			else:
				m._quad1("timber", p, q, q - Vector3(0, th, 0), p - Vector3(0, th, 0), Vector3(0, 0, 1), c)


## 처마 밑 벽에 드리운 그늘 띠
func _eave_shade(x0: float, x1: float, y: float, z: float) -> void:
	var a := Color(0, 0, 0, 0.5)
	var o := Color(0, 0, 0, 0)
	m._grp = "front"
	m._quad("shade", Vector3(x0, y, z + 0.13), Vector3(x1, y, z + 0.13), Vector3(x1, y - 0.75, z + 0.13), Vector3(x0, y - 0.75, z + 0.13), Vector3(0, 0, 1), [a, a, o, o])
	m._grp = "roof"


func _ew(x0: float, x1: float, z0: float, z1: float, y: float) -> void:
	var zr := (z0 + z1) * 0.5
	var run := (z1 - z0) * 0.5 + eave
	var yr := y + (z1 - z0) * 0.5 * pitch + 0.06
	var o := Vector3(x0 - eave * 0.7, yr, zr)
	var ln := x1 - x0 + eave * 1.4
	_slope(true, o, ln, run, 1.0)
	_slope(true, o, ln, run, -1.0)
	_ridge(true, o, ln)
	for x: float in [o.x, o.x + ln]:  # 박공 옆선: 지붕 끝을 마무리하는 널(돌집은 돌 갓)
		_rake(x, zr, yr, run)
	_eave_shade(x0, x1, y, z1)


func _rake(x: float, zr: float, yr: float, run: float) -> void:
	if key == "thatch":
		return
	var tk := "timber" if st["trim"] == "timber" else "block_top"
	var w := 0.07 if tk == "timber" else 0.13
	var up := 0.05 if tk == "timber" else 0.2
	for s: float in [1.0, -1.0]:
		var a := Vector3(x, yr + up, zr)
		var e := Vector3(x, yr - run * pitch + up, zr + run * s)
		var ww := Vector3(w, 0, 0)
		m._quad1(tk, a - ww, a + ww, e + ww, e - ww, Vector3(0, 1, 0.3 * s), Color.WHITE)
		if s > 0.0:
			m._quad1(tk, e - ww, e + ww, e + ww - Vector3(0, up + 0.12, 0), e - ww - Vector3(0, up + 0.12, 0), Vector3(0, 0, 1), Color(0.85, 0.85, 0.85))


func _ridge(along_x: bool, o: Vector3, ln: float) -> void:
	var n := maxi(2, ceili(ln / GRID))
	var hw := 0.2 if key == "thatch" else 0.11
	var k := "timber" if key in ["shingle", "thatch"] else ("block_top" if key == "slate" else "brick")
	for i in n:
		var a := ln * i / n
		var a1 := ln * (i + 1) / n
		var y0 := o.y + 0.07 + _wob(float(i) / n, (o.x + a) if along_x else (o.z + a), o.z if along_x else o.x)
		var y1 := o.y + 0.07 + _wob(float(i + 1) / n, (o.x + a1) if along_x else (o.z + a1), o.z if along_x else o.x)
		if _hole(o.x + a if along_x else o.x, o.z if along_x else o.z + a):
			continue
		if along_x:
			var p := Vector3(o.x + a, y0, o.z)
			var q := Vector3(o.x + a1, y1, o.z)
			var d := Vector3(0, -hw * pitch, hw)
			m._quad1(k, p, q, q + d, p + d, Vector3(0, 1, 0.5), Color(1.06, 1.06, 1.06))
			m._quad1(k, p + d, q + d, q + d - Vector3(0, 0.07, 0), p + d - Vector3(0, 0.07, 0), Vector3(0, 0, 1), Color(0.6, 0.6, 0.6))
			m._quad1(k, p, q, q - Vector3(0, hw * pitch, hw), p - Vector3(0, hw * pitch, hw), Vector3(0, 1, -0.5), Color.WHITE)
		else:
			var p := Vector3(o.x, y0, o.z + a)
			var q := Vector3(o.x, y1, o.z + a1)
			for s: float in [-1.0, 1.0]:
				var d := Vector3(hw * s, -hw * pitch, 0)
				m._quad1(k, p, q, q + d, p + d, Vector3(0.5 * s, 1, 0), Color(1.06, 1.06, 1.06))


## 용마루가 남북인 지붕: 앞(남쪽)에 삼각 박공이 보인다
func _ns(x0: float, x1: float, z0: float, z1: float, y: float, front: bool) -> void:
	var xr := (x0 + x1) * 0.5
	var half := (x1 - x0) * 0.5
	var run := half + eave
	var yr := y + half * pitch + 0.06
	var ze := z1 + eave * 0.8
	var zb := z0 - eave * 0.5
	var o := Vector3(xr, yr, zb)
	_slope(false, o, ze - zb, run, 1.0)
	_slope(false, o, ze - zb, run, -1.0)
	_ridge(false, o, ze - zb)
	if not front:
		return
	# 박공 벽(삼각)과 꾸밈
	var gk: String = st["gable"]
	var c := Color(0.97, 0.97, 0.97)
	m._tri(gk, Vector3(x0, y, z1), Vector3(x1, y, z1), Vector3(xr, yr - 0.1, z1), Vector3(0, 0, 1), c * 0.86, c * 0.86, c)
	var trim: String = st["trim"]
	var rise := yr - y
	if trim == "timber":
		m.panel(trim, x0, x1, y - 0.02, y + 0.14, z1, 0.05)
		m.panel(trim, xr - 0.07, xr + 0.07, y, yr - 0.15, z1, 0.04, Color.WHITE, false)
		if half > 2.2:
			for s: float in [-1.0, 1.0]:
				m.brace(trim, xr + s * half * 0.62, y + 0.1, xr, y + rise * 0.62, 0.15, z1 + 0.03)
				m.panel(trim, xr + s * half * 0.5 - 0.06, xr + s * half * 0.5 + 0.06, y, y + rise * 0.46, z1, 0.035, Color.WHITE, false)
	else:
		m.panel(trim, x0, x1, y - 0.02, y + 0.12, z1, 0.08)
		_rose(xr, y + rise * 0.42, z1, minf(0.75, half * 0.28))
	# 박공 옆선 널(앞에서 보이는 지붕 두께)
	var th := 0.3 if key == "thatch" else 0.17
	var bk := key if key == "thatch" else ("timber" if trim == "timber" else "block_top")
	for s: float in [-1.0, 1.0]:
		var a := Vector3(xr, yr + 0.03, ze)
		var e := Vector3(xr + s * run, yr + 0.03 - run * pitch, ze)
		var dn := Vector3(0, -th, 0)
		if bk == "thatch":
			m.quad_uv(bk, [a, e, e + dn, a + dn], [Vector2(0, 8), Vector2(run * 32.0, 8), Vector2(run * 32.0, 14), Vector2(0, 14)], Vector3(0, 0, 1), [Color(0.7, 0.7, 0.7), Color(0.7, 0.7, 0.7), Color(0.55, 0.55, 0.55), Color(0.55, 0.55, 0.55)])
		else:
			m._quad1(bk, a, e, e + dn, a + dn, Vector3(0, 0, 1), Color(1.02, 1.02, 1.02))
		# 처마 밑 그늘(박공 벽 위쪽)
		var g := Vector3(xr, yr - th, z1 + 0.09)
		var f := Vector3(xr + s * half, y - th * 0.4, z1 + 0.09)
		m._quad("shade", g, f, f - Vector3(0, 0.45, 0), g - Vector3(0, 0.45, 0), Vector3(0, 0, 1), [Color(0, 0, 0, 0.45), Color(0, 0, 0, 0.45), Color(0, 0, 0, 0), Color(0, 0, 0, 0)])


## 둥근 창(돌집 박공)
func _rose(cx: float, cy: float, z: float, rad: float) -> void:
	var lit := "glass_lit" if bool(b["data"].get("lit", false)) else "glass"
	for ring: Array in [[rad + 0.11, "block_top", 0.03, Color(1.03, 1.03, 1.0)], [rad, lit, 0.045, Color.WHITE]]:
		var rr: float = ring[0]
		for k in 12:
			var a0 := TAU * k / 12.0
			var a1 := TAU * (k + 1) / 12.0
			m._tri(ring[1], Vector3(cx, cy, z + ring[2]), Vector3(cx + cos(a0) * rr, cy + sin(a0) * rr, z + ring[2]), Vector3(cx + cos(a1) * rr, cy + sin(a1) * rr, z + ring[2]), Vector3(0, 0, 1), ring[3], ring[3], ring[3])
	for k in 3:
		var d := Vector2.from_angle(PI * k / 3.0 + 0.26) * rad
		var w := Vector2(-d.y, d.x).normalized() * 0.025
		m._quad1("block_top", Vector3(cx - d.x - w.x, cy - d.y - w.y, z + 0.055), Vector3(cx + d.x - w.x, cy + d.y - w.y, z + 0.055), Vector3(cx + d.x + w.x, cy + d.y + w.y, z + 0.055), Vector3(cx - d.x + w.x, cy - d.y + w.y, z + 0.055), Vector3(0, 0, 1), Color.WHITE)


## 지붕창: 남쪽 물매에서 튀어나온 작은 박공 상자
func _dormer(x: float, y: float, z1: float) -> void:
	var hw := 0.55
	var zf := z1 - 0.5
	var yb := y + 0.5 * pitch
	var h := 0.85
	m.wall(st["gable"], x - hw, x + hw, yb - 0.1, yb + h, zf, Color.WHITE, 0.9)
	load("res://scenes/battle/building_styles.gd").window(m, "casement", x, yb + 0.05, yb + h - 0.02, zf, bool(b["data"].get("lit", false)), 0.1)
	var p := pitch
	pitch = 0.8
	var s := sag
	sag = 0.0
	var e := eave
	eave = 0.2
	var run := (h + hw * 0.8) / maxf(0.2, p) + 0.2
	_ns(x - hw, x + hw, zf - run, zf, yb + h, true)
	pitch = p
	sag = s
	eave = e


const CAP := Color(0.5, 0.48, 0.46)
func _chimney(x: float, z: float, y: float) -> void:
	var k := "brick" if st["trim"] == "timber" else "masonry"
	var hw := 0.34
	var top := y + 1.15
	m.wall(k, x - hw, x + hw, y - 0.6, top, z + hw, Color(1.05, 1.05, 1.05), 0.85)
	m.panel("block_top", x - hw - 0.08, x + hw + 0.08, top - 0.02, top + 0.13, z + hw, 0.08, CAP)
	m._top("block_top", Rect2(x - hw - 0.08, z - hw - 0.08, hw * 2 + 0.16, hw * 2 + 0.16), top + 0.13, CAP)
	m._top("void", Rect2(x - 0.17, z - 0.17, 0.34, 0.34), top + 0.14, Color.WHITE)
	if bool(b["data"].get("lit", false)):
		m.smokes.append(Vector3(x, top + 0.2, z))


## 종탑: 네모 몸통 + 아치 틈 + 뾰족 지붕 [x, z, 반폭, 높이]
func _turret(t: Array, y: float) -> void:
	var x := float(t[0])
	var z := float(t[1])
	var hw := float(t[2])
	var top := y + float(t[3])
	m.wall(st["wall"], x - hw, x + hw, y - hw - 0.4, top, z + hw, Color(1.03, 1.03, 1.03), 0.85)
	m.panel("block_top", x - hw - 0.06, x + hw + 0.06, top - 0.14, top, z + hw, 0.08)
	var S := load("res://scenes/battle/building_styles.gd")
	S._pointed(m, "void", x, top - 1.15, top - 0.6, hw * 0.45, top - 0.28, z + hw + 0.02, Color.WHITE)
	m.panel("block_top", x - hw * 0.6, x + hw * 0.6, top - 1.27, top - 1.15, z + hw, 0.08)
	var e := hw + 0.22
	var tip := Vector3(x, top + hw * 2.5, z)
	var c := [Vector3(x - e, top - 0.04, z - e), Vector3(x + e, top - 0.04, z - e), Vector3(x + e, top - 0.04, z + e), Vector3(x - e, top - 0.04, z + e)]
	for k in 4:
		var a: Vector3 = c[k]
		var q: Vector3 = c[(k + 1) % 4]
		var mid := (a + q) * 0.5 - Vector3(x, 0, z)
		var ln := (a - q).length() * 32.0
		var dp := 70.0 * hw * 1.6
		m._tri(key, a, q, tip, Vector3(mid.x, 0.5, mid.z), Color(0.92, 0.92, 0.92), Color(0.92, 0.92, 0.92), Color(1.05, 1.05, 1.05), Vector2(0, dp) / 256.0, Vector2(ln, dp) / 256.0, Vector2(ln * 0.5, 0) / 256.0)
	m._quad1("timber", c[3], c[2], c[2] - Vector3(0, 0.1, 0), c[3] - Vector3(0, 0.1, 0), Vector3(0, 0, 1), Color(0.8, 0.8, 0.8))
	m._box("iron", tip + Vector3(0, 0.22, 0), Vector3(0.03, 0.28, 0.03), Basis(), Color.WHITE, "iron")
	m._box("iron", tip + Vector3(0, 0.3, 0), Vector3(0.13, 0.03, 0.03), Basis(), Color.WHITE, "iron")
