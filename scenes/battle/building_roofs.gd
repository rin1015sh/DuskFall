extends RefCounted
## 지붕(map_buildings.gd의 "roof" 데이터): 박공(동서·남북 용마루), 앞 박공·지붕창·굴뚝·종탑, 처짐과 뚫린 구멍.
## 재질은 그물 UV(가로 = 용마루 방향, 세로 = 물매 방향)를 화면 도트로 주어 겹이 물매를 따라 눕는다: 남쪽 물매 1칸 = 25 + 20 × 물매 줄.

const V := preload("res://scenes/battle/view3d.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const Dress := preload("res://scenes/battle/building_dress.gd")
const Dome := preload("res://scenes/battle/building_dome.gd")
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
var _bx := [0.0, 0.0, 0.0, 0.0, 0.0]  # 지붕 x0·x1·z0·z1·벽 위 높이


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
	build_box(rc.position.x + 0.5 - m.HT, rc.end.x - 0.5 + m.HT, rc.position.y + 0.5 - m.HT, rc.end.y - 0.5 + m.HT, float(b["eave_y"]))


## 네모 하나를 덮는 지붕(꺾인 집은 날개마다 — building_shape "parts")
func build_box(x0: float, x1: float, z0: float, z1: float, y: float) -> void:
	_bx = [x0, x1, z0, z1, y]
	if String(r.get("type", "ew")) == "flat":  # 성탑 옥상: 내민 돌림띠 + 판석 + 성가퀴(관문 탑, 2026-12-23)
		_flat_top(x0, x1, z0, z1, y)
		return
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
	if r.has("dome"):
		Dome.build(m, st, r["dome"], y)
	if r.has("belfry"):
		load("res://scenes/battle/building_belfry.gd").build(m, r["belfry"], x0, x1, z1, y)
	Dress.ivy(m, b, y, eave)


func _flat_top(x0: float, x1: float, z0: float, z1: float, y: float) -> void:
	var o := 0.2
	var cx := (x0 + x1) * 0.5
	var hw := (x1 - x0) * 0.5 + o
	m._box("block_top", Vector3(cx, y + 0.1, z1 + o * 0.5), Vector3(hw, 0.1, o * 0.5 + 0.02), Basis(), Color.WHITE, "block_top")
	var n := maxi(2, roundi((x1 - x0) / 0.7))
	for i in n:  # 돌림띠를 받치는 까치발 돌
		m._box("block_top", Vector3(lerpf(x0, x1, (i + 0.5) / n), y - 0.1, z1 + 0.09), Vector3(0.1, 0.1, 0.1), Basis(), Color(0.86, 0.86, 0.86), "block_top")
	m._quad1("paver", Vector3(cx - hw, y + 0.2, z0 - o), Vector3(cx + hw, y + 0.2, z0 - o), Vector3(cx + hw, y + 0.2, z1 + o), Vector3(cx - hw, y + 0.2, z1 + o), Vector3.UP, Color(0.7, 0.7, 0.7))
	var tooth := func(x: float, z: float, ex: float, ez: float) -> void:
		m._box("masonry", Vector3(x, y + 0.5, z), Vector3(ex, 0.3, ez), Basis(), Color.WHITE, "block_top")
	for z: float in [z0 - o + 0.13, z1 + o - 0.13]:
		var k := maxi(2, roundi(hw * 2.0 / 0.9))
		for i in k + 1:
			tooth.call(lerpf(cx - hw + 0.22, cx + hw - 0.22, float(i) / k), z, 0.22, 0.13)
	var kz := maxi(2, roundi((z1 - z0) / 0.9))
	for i in range(1, kz):
		for x: float in [cx - hw + 0.13, cx + hw - 0.13]:
			tooth.call(x, lerpf(z0, z1, float(i) / kz), 0.13, 0.22)


## 지붕 면 높이(굴뚝·종탑이 앉는 자리)
func height_at(x: float, z: float, x0: float, x1: float, z0: float, z1: float, y: float) -> float:
	if String(r.get("type", "ew")) == "flat":
		return y + 0.2
	if String(r.get("type", "ew")) == "ns":
		return y + maxf(0.0, (x1 - x0) * 0.5 - absf(x - (x0 + x1) * 0.5)) * pitch
	return y + maxf(0.0, (z1 - z0) * 0.5 - absf(z - (z0 + z1) * 0.5)) * pitch


func _hole(x: float, z: float) -> bool:
	for h: Array in r.get("holes", []):
		var d := Vector2(x - float(h[0]), z - float(h[1])).length()
		if d < float(h[2]) * (0.75 + 0.5 * m.h01(roundi(x * 2.0), roundi(z * 2.0), seed_v)):
			return true
	return false


## 처짐(꼭짓점마다 흔드는 들쭉은 뺌 2026-12-22 — 기와 줄이 늘어나 뭉개졌다. 손맛은 재질 그림이 낸다)
func _wob(t: float, _a := 0.0, _s := 0.0) -> float:
	return -sag * sin(PI * clampf(t, 0.0, 1.0))


## 이끼·그을음 얼룩(넓은 덩이, 꼭짓점 색)
func _tone(x: float, z: float) -> Color:
	var n: float = m.mv.ruin_t._smooth3(Vector2i(roundi(x * 1.5) + 40, roundi(z * 1.5) + 90))
	if key != "slate" and n > 0.62:
		return Color(0.92, 0.96, 0.84)
	return Color(0.94, 0.94, 0.95) if n < 0.3 else Color.WHITE


const SCR := Vector3(0.0, -20.0, 25.0)  # 세계 → 화면 세로 도트
const TIER := 1.5   # 지붕 한 단(칸) — 단마다 두께 턱과 그늘

## 한쪽 물매: 용마루 선(along 방향)에서 처마까지. along_x = 용마루가 동서.
## o = 용마루 시작점(세계), len = 용마루 길이, run = 물매 수평 길이, sgn = 남(+)·북(-) 또는 동(+)·서(-)
## 2026-12-22 다시(사용자: 뭉개진 픽셀·입체감 없는 지붕): 재질 1도트 = 화면 1도트가 되게 UV를 **화면 세로 도트**로 주고(처진 만큼 늘어나지 않는다),
## 물매를 1.5칸 단으로 나눠 단 끝마다 덮개 두께(앞면)·빛 모서리·아래 그늘. 네 방향 물매는 밝기가 다르다(해 북서).
func _slope(along_x: bool, o: Vector3, ln: float, run: float, sgn: float) -> void:
	var na := maxi(2, ceili(ln / GRID))
	var tiers := maxi(1, roundi(run / TIER))
	var per := maxi(1, ceili(run / tiers / GRID))
	var nd := tiers * per
	var lip := 0.17 if key == "thatch" else 0.11
	var hint := Vector3(0, 1, 0.6 * sgn) if along_x else Vector3(0.6 * sgn, 1, 0)
	var face := (0.9 if sgn > 0.0 else 1.2) if along_x else (0.74 if sgn > 0.0 else 1.1)
	# up = 단 안에서 처마 쪽으로 갈수록 조금씩 들려 단 끝이 다음 단 위에 lip만큼 뜬다
	var at := func(i: int, d: float, up: float) -> Vector3:
		var a := ln * i / na
		var y := o.y - d * pitch + _wob(float(i) / na) + up
		return Vector3(o.x + a, y, o.z + d * sgn) if along_x else Vector3(o.x + d * sgn, y, o.z + a)
	var pt := func(i: int, j: int) -> Vector3: return at.call(i, run * j / nd, 0.0)
	var inked := TerrainRuin.tex_dir != ""
	var slip := [0.0]  # 단마다 무늬를 옆으로 어긋나게 — 넓은 지붕에서 얼룩이 8칸마다 줄지어 되풀이되지 않게
	var uv := func(p: Vector3, d: float) -> Vector2:
		var row := p.dot(SCR)
		if inked and not along_x:  # 먹선 화풍: 남북 지붕도 조각이 세로로 서고 단이 박공 선을 따라 눕는다
			return Vector2(d * 32.0 * sgn + slip[0], row - 20.0 * pitch * d)
		return Vector2(p.x * 32.0 + slip[0], row * sgn) if along_x else Vector2(row - 20.0 * pitch * d + slip[0], d * 32.0)
	var strip := func(i: int, da: float, ua: float, db: float, ub: float, c0: Color, c1: Color) -> void:
		var p: Array = [at.call(i, da, ua), at.call(i + 1, da, ua), at.call(i + 1, db, ub), at.call(i, db, ub)]
		m.quad_uv(key, p, [uv.call(p[0], da), uv.call(p[1], da), uv.call(p[2], db), uv.call(p[3], db)], hint, [c0, c0, c1, c1])
	for t in tiers:
		var d0 := run * t / tiers
		var d1 := run * (t + 1) / tiers
		slip[0] = float(t * 93 + seed_v % 64)
		var tone := face * lerpf(1.14, 0.82, float(t) / maxf(1.0, tiers - 1))
		for i in na:
			for j in per:
				var a := lerpf(d0, d1, float(j) / per)
				var e := lerpf(d0, d1, float(j + 1) / per)
				var q: Vector3 = at.call(i, (a + e) * 0.5, 0.0)
				var mid := Vector2(q.x + (GRID * 0.5 if along_x else 0.0), q.z + (0.0 if along_x else GRID * 0.5))
				if _hole(mid.x, mid.y):
					continue
				var c := _tone(snappedf(mid.x, 3.0), snappedf(mid.y, 3.0)) * tone
				var ua := lip * float(j) / per
				var ub := lip * float(j + 1) / per
				if j == per - 1:  # 단 끝 2도트 빛 모서리
					var cut := e - 0.07
					strip.call(i, a, ua, cut, ub, c, c)
					strip.call(i, cut, ub, e, ub, c * (1.2 if sgn > 0.0 or not along_x else 1.08), c * (1.2 if sgn > 0.0 or not along_x else 1.08))
				else:
					strip.call(i, a, ua, e, ub, c, c)
				if j == 0 and t > 0:  # 윗단이 드리운 그늘
					var sp: Array = [at.call(i, a, ua + 0.012), at.call(i + 1, a, ua + 0.012), at.call(i + 1, a + 0.16, ua + 0.03), at.call(i, a + 0.16, ua + 0.03)]
					var sk := Color(0, 0, 0, 0.42 if sgn > 0.0 else 0.2)
					m._quad("shade", sp[0], sp[1], sp[2], sp[3], hint, [sk, sk, sk, sk])
				if j == per - 1 and t < tiers - 1 and along_x and sgn > 0.0:  # 단 두께(남쪽 앞면)
					var f0: Vector3 = at.call(i, e, ub)
					var f1: Vector3 = at.call(i + 1, e, ub)
					var dn := Vector3(0, lip, 0)
					var fc := c * 0.55
					m.quad_uv(key, [f0, f1, f1 - dn, f0 - dn], [uv.call(f0, e), uv.call(f1, e), uv.call(f1 - dn, e), uv.call(f0 - dn, e)], Vector3(0, 0, 1), [fc, fc, fc, fc])
	if not (r.get("holes", []) as Array).is_empty():
		for i in range(0, na + 1, 2):  # 구멍으로 보이는 서까래
			var p: Vector3 = pt.call(i, 0)
			var q: Vector3 = pt.call(i, nd)
			var w := Vector3(0.06, 0, 0) if along_x else Vector3(0, 0, 0.06)
			var dn := Vector3(0, -0.14, 0)
			m._quad1("timber", p - w + dn, p + w + dn, q + w + dn, q - w + dn, hint, Color(0.8, 0.8, 0.8))
	if along_x and sgn > 0.0:
		# 남쪽 처마 끝 두께(초가는 두툼한 짚 단면, 나머지는 처마 널) + 밑 그늘
		var th := (0.34 if key == "thatch" else 0.24) + lip
		for i in na:
			var p: Vector3 = at.call(i, run, lip)
			var q: Vector3 = at.call(i + 1, run, lip)
			var c := Color(0.66, 0.66, 0.66) if key == "thatch" else Color(0.86, 0.86, 0.86)
			if key == "thatch":
				m.quad_uv(key, [p, q, q - Vector3(0, th, 0), p - Vector3(0, th, 0)], [Vector2(p.x * 32.0, 8), Vector2(q.x * 32.0, 8), Vector2(q.x * 32.0, 14), Vector2(p.x * 32.0, 14)], Vector3(0, 0, 1), [c, c, c * 0.8, c * 0.8])
			else:
				var dl := Vector3(0, lip, 0)
				var ec := c * 0.62
				m.quad_uv(key, [p, q, q - dl, p - dl], [uv.call(p, run), uv.call(q, run), uv.call(q - dl, run), uv.call(p - dl, run)], Vector3(0, 0, 1), [ec, ec, ec, ec])
				m._quad1("timber", p - dl, q - dl, q - Vector3(0, th - 0.06, 0), p - Vector3(0, th - 0.06, 0), Vector3(0, 0, 1), c * 1.12)
				m._quad1("timber", p - Vector3(0, th - 0.06, 0), q - Vector3(0, th - 0.06, 0), q - Vector3(0, th, 0), p - Vector3(0, th, 0), Vector3(0, 0, 1), c * 0.5)


## 처마 밑 벽에 드리운 그늘 띠
func _eave_shade(x0: float, x1: float, y: float, z: float) -> void:
	var a := Color(0, 0, 0, 0.62)
	var o := Color(0, 0, 0, 0.0)
	m._quad("shade", Vector3(x0, y, z + 0.13), Vector3(x1, y, z + 0.13), Vector3(x1, y - 0.95, z + 0.13), Vector3(x0, y - 0.95, z + 0.13), Vector3(0, 0, 1), [a, a, o, o])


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
	var west := x < (float((b["rect"] as Rect2i).position.x) + float((b["rect"] as Rect2i).end.x)) * 0.5
	for s: float in [1.0, -1.0]:
		var a := Vector3(x, yr + up + 0.08, zr)
		var e := Vector3(x, yr - run * pitch + up + 0.08, zr + run * s)
		var ww := Vector3(w, 0, 0)
		var n := maxi(1, roundi(run / 0.8))
		for k in n:
			var p := a.lerp(e, float(k) / n)
			var q := a.lerp(e, (k + 0.93) / n)
			var q2 := a.lerp(e, float(k + 1) / n)
			var g := 0.96 + 0.1 * float(k % 2)
			var c := Color(g, g, g)
			var hl := Vector3(w * 0.7, 0, 0)  # 서쪽 모서리 빛, 동쪽 모서리 그늘
			m._quad1(tk, p - ww, p - hl, q - hl, q - ww, Vector3(0, 1, 0.3 * s), c * 1.2)
			m._quad1(tk, p - hl, p + hl, q + hl, q - hl, Vector3(0, 1, 0.3 * s), c)
			m._quad1(tk, p + hl, p + ww, q + ww, q + hl, Vector3(0, 1, 0.3 * s), c * 0.72)
			m._quad1(tk, q - ww, q + ww, q2 + ww, q2 - ww, Vector3(0, 1, 0.3 * s), c * 0.62)
		if s > 0.0:
			m._quad1(tk, e - ww, e + ww, e + ww - Vector3(0, up + 0.2, 0), e - ww - Vector3(0, up + 0.2, 0), Vector3(0, 0, 1), Color(0.85, 0.85, 0.85))
		if west:  # 솟은 갓돌이 지붕 안쪽(동쪽)에 드리운 그늘
			var lift := Vector3(0, 0.13 - up - 0.08, 0)
			var sh := Color(0, 0, 0, 0.4)
			var wd := Vector3(0.2, 0, 0)
			m._quad("shade", a + ww + lift, a + ww + wd + lift, e + ww + wd + lift, e + ww + lift, Vector3(0, 1, 0.3 * s), [sh, sh, sh, sh])


func _ridge(along_x: bool, o: Vector3, ln: float) -> void:
	var n := maxi(2, ceili(ln / GRID))
	var hw := 0.24 if key == "thatch" else 0.15
	var k := "timber" if key in ["shingle", "thatch"] else ("block_top" if key == "slate" else "brick")
	for i in n:
		var a := ln * i / n
		var a1 := ln * (i + 1) / n
		var y0 := o.y + 0.12 + _wob(float(i) / n, (o.x + a) if along_x else (o.z + a), o.z if along_x else o.x)
		var y1 := o.y + 0.12 + _wob(float(i + 1) / n, (o.x + a1) if along_x else (o.z + a1), o.z if along_x else o.x)
		if _hole(o.x + a if along_x else o.x, o.z if along_x else o.z + a):
			continue
		if along_x:
			var p := Vector3(o.x + a, y0, o.z)
			var q := Vector3(o.x + a1, y1, o.z)
			var d := Vector3(0, -hw * pitch, hw)
			var g := 1.04 + 0.12 * float(i % 2)
			m._quad1(k, p, q, q + d, p + d, Vector3(0, 1, 0.5), Color(g, g, g))
			var sa := Color(0, 0, 0, 0.45)
			var sd := Vector3(0, -(hw + 0.24) * pitch - 0.06, hw + 0.24)
			m._quad("shade", p + d - Vector3(0, 0.06, 0), q + d - Vector3(0, 0.06, 0), q + sd, p + sd, Vector3(0, 1, 0.5), [sa, sa, sa, sa])
			m._quad1(k, p + d, q + d, q + d - Vector3(0, 0.07, 0), p + d - Vector3(0, 0.07, 0), Vector3(0, 0, 1), Color(0.6, 0.6, 0.6))
			m._quad1(k, p, q, q - Vector3(0, hw * pitch, hw), p - Vector3(0, hw * pitch, hw), Vector3(0, 1, -0.5), Color.WHITE)
		else:
			var p := Vector3(o.x, y0, o.z + a)
			var q := Vector3(o.x, y1, o.z + a1)
			for s: float in [-1.0, 1.0]:
				var d := Vector3(hw * s, -hw * pitch, 0)
				var g := (1.12 if s < 0.0 else 0.8) + 0.08 * float(i % 2)
				m._quad1(k, p, q, q + d, p + d, Vector3(0.5 * s, 1, 0), Color(g, g, g))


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
	gable(x0, x1, z1, y, 0.8)


## 박공 벽(삼각)과 꾸밈, 옆선 널. z1 = 벽 면, over = 처마가 나온 정도(처마 길이의 배). 비스듬한 집은 옆 박공도 이걸로(building_shape)
func gable(x0: float, x1: float, z1: float, y: float, over: float) -> void:
	var xr := (x0 + x1) * 0.5
	var half := (x1 - x0) * 0.5
	var run := half + eave
	var yr := y + half * pitch + 0.06
	var ze := z1 + eave * over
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


## 비스듬한 남북 지붕의 보이는 옆 처마: 널 두께 + 벽에 드리운 그늘(ln = 옆벽 길이, half = 앞 반너비)
func side_eave(ln: float, y: float, _half: float) -> void:
	var ye := y + 0.06 - eave * pitch
	var bk := key if key == "thatch" else "timber"
	var x0 := -eave * 0.8
	var x1 := ln + eave * 0.8
	var th := 0.3 if key == "thatch" else 0.18
	var c := Color(0.82, 0.82, 0.82)
	m.quad_uv(bk, [Vector3(x0, ye, eave), Vector3(x1, ye, eave), Vector3(x1, ye - th, eave), Vector3(x0, ye - th, eave)], [Vector2(0, 8), Vector2((x1 - x0) * 32.0, 8), Vector2((x1 - x0) * 32.0, 14), Vector2(0, 14)], Vector3(0, 0, 1), [c, c, c * 0.8, c * 0.8]) if bk == "thatch" else m._quad1(bk, Vector3(x0, ye, eave), Vector3(x1, ye, eave), Vector3(x1, ye - th, eave), Vector3(x0, ye - th, eave), Vector3(0, 0, 1), c)
	_eave_shade(0.0, ln, y, 0.0)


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
	_drop(x - hw, x + hw, z + hw, 1.1)
	if bool(b["data"].get("lit", false)):
		m.smokes.append(Vector3(x, top + 0.2, z))


## 지붕 위에 선 것이 물매에 드리운 그림자(해 북서 → 동남쪽으로 눕는다): x0~x1 밑변(z), 길이 ln
func _drop(x0: float, x1: float, z: float, ln: float) -> void:
	var sh := Color(0.02, 0.0, 0.06, 0.42)
	var y := func(x: float, zz: float) -> Vector3: return Vector3(x, height_at(x, zz, _bx[0], _bx[1], _bx[2], _bx[3], _bx[4]) + 0.2, zz)
	m._quad("shade", y.call(x1, z - 0.5), y.call(x1 + ln, z - 0.05), y.call(x1 + ln, z + 0.45), y.call(x0, z + 0.02), Vector3(0, 1, 0.5), [sh, sh, sh, sh])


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
