extends "res://scenes/ui/action_icons.gd"
## 클래스·하위 클래스 인장(2026-12-06 사용자 '마법 스킬 아이콘 같은 느낌 → 인장처럼').
## ActionIcons 문양(motif)을 그대로 쓰되, 빛 번짐 붓획 대신 금속 메달에 돋을새김한 문양으로 그린다:
##   class    — 뾰족한 별 테(8갈래) 위에 청동 고리 메달, 안쪽 판은 클래스 색을 짙게 깐다.
##   subclass — 구슬 테 두른 둥근 인장(동전), 안쪽 판은 같은 클래스 색.
## 문양 = 금빛 몸통 + 오른쪽 아래 어두운 그림자 + 왼쪽 위 밝은 테(빛은 왼쪽 위 — UI·맵과 같음).
## kind는 ActionIcons와 같은 "glyph:<문양>:<#색>".
## 문장(2026-12-06 사용자 '안쪽 아이콘이 짜침 — 두껍고 고딕의 고급스럽게'): 클래스·하위 클래스 문양마다 채운 도형으로 그린 전용 문장
## (_emblem — 칼·방패·하프·책·해·왕관·해골 …). 금속 결(왼쪽 위 밝게 → 오른쪽 아래 어둡게) + 비탈 테(빛 쪽 밝은 선·그늘 쪽 어두운 선) + 진한 윤곽 + 바닥 그림자,
## 새긴 홈(G)·파인 구멍(H)으로 세부. 전용 문장이 없는 문양만 옛 붓획을 돋을새김으로.

const GOLD_HI := Color(1.0, 0.92, 0.66)
const GOLD := Color(0.84, 0.65, 0.33)
const BRONZE := Color(0.56, 0.38, 0.18)
const BRONZE_DK := Color(0.26, 0.16, 0.07)
const SHADOW := Color(0.08, 0.05, 0.02)
const LIGHT_DIR := Vector2(-0.7071, -0.7071)

var style := "class"


func _bake_key() -> String:
	return "crest:%s|%s" % [style, super._bake_key()]


func _setup_copy(ic: Control) -> void:
	ic.style = style


func _m(c: Color) -> Color:
	if dim:
		var g := c.get_luminance()
		return Color(Color(g, g, g).lerp(c, 0.25) * 0.75, c.a * 0.8)
	return c


func _draw() -> void:
	if bake and not baking and size.x >= 1.0 and DisplayServer.get_name() != "headless" and is_inside_tree():
		var key := _bake_key()
		if _baked.has(key):
			if _premult == null:
				_premult = CanvasItemMaterial.new()
				_premult.blend_mode = CanvasItemMaterial.BLEND_MODE_PREMULT_ALPHA
			material = _premult
			draw_texture(_baked[key], Vector2.ZERO)
			return
		_request_bake(key)
	material = null
	var sp := spec(kind)
	_c = size / 2.0
	_k = minf(size.x, size.y) / 40.0
	_col = sp[1]
	var tint: Color = sp[1]
	var plate := Color(0.07, 0.05, 0.04).lerp(tint, 0.30)
	var plate_lo := Color(0.03, 0.02, 0.02).lerp(tint, 0.12)
	if style == "class":
		# 8갈래 별 테(긴 4갈래 + 짧은 4갈래)
		var pts: Array = []
		for i in 16:
			var a := -PI / 2 + i * TAU / 16
			var r := 19.6 if i % 4 == 0 else (16.6 if i % 2 == 0 else 13.2)
			pts.append(Vector2(cos(a), sin(a)) * r)
		_shape(pts, Vector2(0.9, 1.1), SHADOW, SHADOW, 0.55)
		_shape(pts, Vector2.ZERO, GOLD_HI.lerp(GOLD, 0.35), BRONZE_DK, 1.0)
		var inner: Array = pts.map(func(q: Vector2) -> Vector2: return q * 0.86)
		_shape(inner, Vector2.ZERO, BRONZE, GOLD.lerp(GOLD_HI, 0.3), 1.0)
		_ring_disc(15.2, 14.0, 12.4, plate, plate_lo)
		_emblem_scaled(1.06, 0.6)
	else:
		_disc(18.6, Vector2(0.8, 1.0), SHADOW, SHADOW, 0.55)
		_ring_disc(17.6, 16.0, 13.6, plate, plate_lo)
		# 구슬 테
		for i in 20:
			var a := i * TAU / 20
			var q := Vector2(cos(a), sin(a)) * 14.8
			var lit := (Vector2(cos(a), sin(a)).dot(LIGHT_DIR) + 1.0) * 0.5
			draw_circle(_p(q.x + 0.25, q.y + 0.3), 0.75 * _k, _m(Color(SHADOW, 0.8)))
			draw_circle(_p(q.x, q.y), 0.7 * _k, _m(BRONZE.lerp(GOLD_HI, lit)))
		_emblem_scaled(1.14, 0.6)


## 고리 메달: 바깥 고리(왼쪽 위 밝게) → 안쪽 비탈(반대로) → 판(위쪽 밝게)
func _ring_disc(r_out: float, r_bevel: float, r_plate: float, plate: Color, plate_lo: Color) -> void:
	_disc(r_out, Vector2.ZERO, GOLD_HI, BRONZE_DK, 1.0)
	_disc(r_bevel, Vector2.ZERO, BRONZE_DK, GOLD, 1.0)
	_disc(r_plate, Vector2.ZERO, plate.lightened(0.18), plate_lo, 1.0)
	# 판 안쪽 오목한 그늘(왼쪽 위 테에 어두운 초승달)
	var pv := PackedVector2Array()
	for i in 25:
		var a := PI * 0.75 + (i / 24.0 - 0.5) * PI * 0.9
		pv.append(_p(cos(a) * (r_plate - 0.9), sin(a) * (r_plate - 0.9)))
	draw_polyline(pv, _m(Color(0, 0, 0, 0.35)), 1.4 * _k, true)


func _disc(r: float, off: Vector2, lit: Color, dark: Color, alpha: float) -> void:
	var pts: Array = []
	for i in 48:
		var a := i * TAU / 48
		pts.append(Vector2(cos(a), sin(a)) * r)
	_shape(pts, off, lit, dark, alpha)


## 도형을 방향 따라 색을 섞어 채움(빛 = 왼쪽 위)
func _shape(pts: Array, off: Vector2, lit: Color, dark: Color, alpha: float) -> void:
	var pv := PackedVector2Array()
	var cv := PackedColorArray()
	for q: Vector2 in pts:
		pv.append(_p(q.x + off.x, q.y + off.y))
		var t := (q.normalized().dot(LIGHT_DIR) + 1.0) * 0.5
		var c := dark.lerp(lit, t)
		c.a *= alpha
		cv.append(_m(c))
	draw_polygon(pv, cv)


## 전용 문장(두꺼운 고딕 돋을새김)이 있으면 그것, 없으면 붓획 문양을 돋을새김으로
func _emblem_scaled(se: float, sm: float) -> void:
	var m: String = spec(kind)[0]
	if has_emblem(m):
		_k *= se
		_emblem(m)
		_k /= se
	else:
		_motif_scaled(sm)


func _motif_scaled(s: float) -> void:
	_k *= s
	_motif(spec(kind)[0])
	_k /= s


# ---------- 돋을새김 붓획(빛 번짐 없음) ----------

func L(pts: Array, w: float = 1.0) -> void:
	var base := 2.7 * _k * w
	var sh := Vector2(0.42, 0.5) * base
	var hi := Vector2(-0.22, -0.26) * base
	var pv := PackedVector2Array()
	for q: Vector2 in pts:
		pv.append(_p(q.x, q.y))
	var pv_s := PackedVector2Array()
	var pv_h := PackedVector2Array()
	for v: Vector2 in pv:
		pv_s.append(v + sh)
		pv_h.append(v + hi)
	var ends: Array = [pv[0], pv[pv.size() - 1]]
	draw_polyline(pv_s, _m(Color(SHADOW, 0.85)), base * 1.15, true)
	for e: Vector2 in ends:
		draw_circle(e + sh, base * 0.57, _m(Color(SHADOW, 0.85)))
	draw_polyline(pv, _m(BRONZE), base * 1.15, true)
	draw_polyline(pv, _m(GOLD), base * 0.9, true)
	for e: Vector2 in ends:
		draw_circle(e, base * 0.57, _m(BRONZE))
		draw_circle(e, base * 0.45, _m(GOLD))
	draw_polyline(pv_h, _m(Color(GOLD_HI, 0.9)), base * 0.3, true)


func D(x: float, y: float, r: float) -> void:
	var p := _p(x, y)
	var rr := r * _k
	draw_circle(p + Vector2(0.45, 0.55) * rr, rr * 1.08, _m(Color(SHADOW, 0.85)))
	draw_circle(p, rr * 1.08, _m(BRONZE))
	draw_circle(p, rr * 0.9, _m(GOLD))
	draw_circle(p - Vector2(0.3, 0.3) * rr, rr * 0.35, _m(GOLD_HI))


# ---------- 전용 문장(채운 도형 — 고딕 돋을새김) ----------

const EMBLEMS := ["sword", "shield", "sun", "leaf", "surge", "voice", "hand", "bow", "dagger_eye", "swirl", "eye", "book",
	"axe", "paw", "mountain", "sweep", "sparkle", "heal_cross", "rune", "bolt", "mask", "skull", "moon", "spore", "star", "crown",
	"chevrons", "bow_eye", "eye_slash", "orb", "drops", "flame", "crosshair", "cloud", "key", "spiral", "breath", "feather",
	"tentacle", "fireball", "swap", "plus"]
const HOLE := Color(0.10, 0.065, 0.04)


static func has_emblem(m: String) -> bool:
	return m in EMBLEMS


func _metal(q: Vector2) -> Color:
	var t := clampf(0.55 + q.dot(LIGHT_DIR) / 15.0, 0.0, 1.0)
	if t < 0.5:
		return BRONZE.lerp(GOLD, t * 2.0)
	return GOLD.lerp(GOLD_HI, (t - 0.5) * 2.0)


## 채운 돋을새김 도형: 그림자 → 금속 결 → 비탈 테 → 윤곽
func F(pts: Array) -> void:
	if pts.size() < 3:
		return
	var n := pts.size()
	var area := 0.0
	for i in n:
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[(i + 1) % n]
		area += a.x * b.y - b.x * a.y
	var sh := PackedVector2Array()
	var pv := PackedVector2Array()
	var cv := PackedColorArray()
	for q: Vector2 in pts:
		sh.append(_p(q.x + 0.55, q.y + 0.75))
		pv.append(_p(q.x, q.y))
		cv.append(_m(_metal(q)))
	draw_colored_polygon(sh, _m(Color(SHADOW, 0.8)))
	draw_polygon(pv, cv)
	for i in n:
		var a: Vector2 = pts[i]
		var b: Vector2 = pts[(i + 1) % n]
		var d := (b - a)
		if d.length() < 0.01:
			continue
		var nn := Vector2(d.y, -d.x).normalized() * (1.0 if area > 0.0 else -1.0)
		var lit := nn.dot(LIGHT_DIR)
		var inset := -nn * 0.42
		if lit > 0.15:
			draw_line(_p(a.x + inset.x, a.y + inset.y), _p(b.x + inset.x, b.y + inset.y), _m(Color(GOLD_HI, 0.55 + 0.4 * lit)), 0.55 * _k, true)
		elif lit < -0.15:
			draw_line(_p(a.x + inset.x, a.y + inset.y), _p(b.x + inset.x, b.y + inset.y), _m(Color(BRONZE_DK, 0.35 - 0.3 * lit)), 0.6 * _k, true)
	var ol := pv.duplicate()
	ol.append(pv[0])
	draw_polyline(ol, _m(Color(BRONZE_DK, 0.95)), 0.7 * _k, true)


## 왼쪽 절반(x ≥ 0, 위 가운데 → 아래 가운데)을 좌우로 이어 붙인 대칭 도형
func mir(half: Array) -> Array:
	var out := half.duplicate()
	for i in range(half.size() - 2, 0, -1):
		out.append(Vector2(-half[i].x, half[i].y))
	return out


func arc_pts(cx: float, cy: float, r: float, a0: float, a1: float, n := 24, rx := -1.0) -> Array:
	var out: Array = []
	for i in n + 1:
		var a := lerpf(a0, a1, float(i) / n)
		out.append(Vector2(cx + cos(a) * (r if rx < 0.0 else rx), cy + sin(a) * r))
	return out


## 굵기가 바뀌는 띠(가운데 선 + 반폭 목록)
func ribbon(pts: Array, w: Array) -> Array:
	var left: Array = []
	var right: Array = []
	var n := pts.size()
	for i in n:
		var a: Vector2 = pts[maxi(i - 1, 0)]
		var b: Vector2 = pts[mini(i + 1, n - 1)]
		var d := (b - a).normalized()
		var nn := Vector2(-d.y, d.x)
		var hw: float = w[i]
		left.append(pts[i] + nn * hw)
		right.push_front(pts[i] - nn * hw)
	return left + right


func bez(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, n := 16) -> Array:
	var out: Array = []
	for i in n + 1:
		var t := float(i) / n
		var u := 1.0 - t
		out.append(p0 * u * u * u + p1 * 3.0 * u * u * t + p2 * 3.0 * u * t * t + p3 * t * t * t)
	return out


## 가운데 선을 따라 끝이 뾰족한 띠(w0 시작 반폭 → 끝 0, taper_start면 시작도 뾰족)
func taper(pts: Array, w0: float, taper_start := false, w_end := 0.12) -> Array:
	var w: Array = []
	var n := pts.size()
	for i in n:
		var t := float(i) / (n - 1)
		var v := lerpf(w0, w_end, t)
		if taper_start:
			v = maxf(w_end, w0 * pow(sin(PI * t), 0.75))
		w.append(v)
	return ribbon(pts, w)


func lens(a: Vector2, b: Vector2, h: float, n := 12) -> Array:
	var d := b - a
	var nn := Vector2(-d.y, d.x).normalized()
	var top: Array = []
	var bot: Array = []
	for i in n + 1:
		var t := float(i) / n
		var q := a + d * t
		top.append(q + nn * h * sin(PI * t))
		if i > 0 and i < n:
			bot.push_front(q - nn * h * sin(PI * t))
	return top + bot


func star_pts(k: int, ro: float, ri: float, cx := 0.0, cy := 0.0, rot := -PI / 2) -> Array:
	var out: Array = []
	for i in k * 2:
		var a := rot + i * PI / k
		var r := ro if i % 2 == 0 else ri
		out.append(Vector2(cx + cos(a) * r, cy + sin(a) * r))
	return out


func rect_pts(c: Vector2, axis: Vector2, hl: float, ht: float) -> Array:
	var u := axis.normalized()
	var v := Vector2(-u.y, u.x)
	return [c - u * hl - v * ht, c + u * hl - v * ht, c + u * hl + v * ht, c - u * hl + v * ht]


func capsule(a: Vector2, b: Vector2, r: float) -> Array:
	var d := (b - a).normalized()
	var ang := d.angle()
	var out: Array = []
	out.append_array(arc_pts(b.x, b.y, r, ang - PI / 2, ang + PI / 2, 8))
	out.append_array(arc_pts(a.x, a.y, r, ang + PI / 2, ang + PI * 1.5, 8))
	return out


## 돋을새김 원
func C(x: float, y: float, r: float) -> void:
	var pts := arc_pts(x, y, r, 0.0, TAU, maxi(16, int(r * 6)))
	pts.pop_back()
	F(pts)


## 새긴 홈(어두운 선 + 오른쪽 아래 밝은 턱)
func G(pts: Array, w := 0.6, closed := false) -> void:
	var pv := PackedVector2Array()
	var pl := PackedVector2Array()
	for q: Vector2 in pts:
		pv.append(_p(q.x, q.y))
		pl.append(_p(q.x + w * 0.45, q.y + w * 0.55))
	if closed:
		pv.append(pv[0])
		pl.append(pl[0])
	draw_polyline(pl, _m(Color(GOLD_HI, 0.55)), w * 0.55 * _k, true)
	draw_polyline(pv, _m(Color(BRONZE_DK, 0.95)), w * _k, true)


## 파인 구멍(판 색으로 움푹)
func H(pts: Array) -> void:
	var pv := PackedVector2Array()
	for q: Vector2 in pts:
		pv.append(_p(q.x, q.y))
	draw_colored_polygon(pv, _m(HOLE))
	var ol := pv.duplicate()
	ol.append(pv[0])
	draw_polyline(ol, _m(Color(BRONZE_DK, 0.9)), 0.55 * _k, true)


func Hc(x: float, y: float, r: float) -> void:
	var pts := arc_pts(x, y, r, 0.0, TAU, 18)
	pts.pop_back()
	H(pts)
	draw_arc(_p(x, y), (r - 0.25) * _k, 0.2, 2.0, 10, _m(Color(GOLD_HI, 0.6)), 0.4 * _k, true)


## 굵은 금속 선(닫힌 고리도) — 고리·시위
func Tk(pts: Array, w: float, closed := false) -> void:
	var pv := PackedVector2Array()
	var ps := PackedVector2Array()
	var ph := PackedVector2Array()
	for q: Vector2 in pts:
		pv.append(_p(q.x, q.y))
		ps.append(_p(q.x + 0.5, q.y + 0.7))
		ph.append(_p(q.x - w * 0.2, q.y - w * 0.22))
	if closed:
		pv.append(pv[0])
		ps.append(ps[0])
		ph.append(ph[0])
	draw_polyline(ps, _m(Color(SHADOW, 0.8)), w * _k, true)
	draw_polyline(pv, _m(BRONZE_DK), (w + 0.7) * _k, true)
	draw_polyline(pv, _m(GOLD), w * _k, true)
	draw_polyline(ph, _m(Color(GOLD_HI, 0.85)), w * 0.3 * _k, true)


func ring(x: float, y: float, r: float, w: float) -> void:
	var pts := arc_pts(x, y, r, 0.0, TAU, 40)
	pts.pop_back()
	Tk(pts, w, true)


func _eye_emblem(y := 0.0, s := 1.0) -> void:
	F(lens(Vector2(-10.4 * s, y), Vector2(10.4 * s, y), 5.4 * s))
	Hc(0, y, 3.9 * s)
	ring(0, y, 3.9 * s, 0.7 * s)
	F(lens(Vector2(0, y - 3.2 * s), Vector2(0, y + 3.2 * s), 1.05 * s))


func _bow_emblem() -> void:
	var c := Vector2(-6.0, 0.0)
	var mid: Array = arc_pts(c.x, c.y, 10.4, -1.12, 1.12, 20)
	F(taper(mid, 2.1, true, 0.45))
	var tip_a: Vector2 = mid[0]
	var tip_b: Vector2 = mid[mid.size() - 1]
	Tk([tip_a, Vector2(-1.4, 0), tip_b], 0.55)
	F(rect_pts(Vector2(0.4, 0), Vector2(1, 0), 8.2, 0.7))
	F([Vector2(7.2, -2.4), Vector2(10.8, 0), Vector2(7.2, 2.4), Vector2(8.0, 0)])
	F([Vector2(-8.6, 0), Vector2(-6.2, -2.8), Vector2(-4.4, -2.8), Vector2(-6.4, 0), Vector2(-4.4, 2.8), Vector2(-6.2, 2.8)])
	C(4.4, 0, 1.25)


func _drop(cx: float, cy: float, s: float) -> void:
	var pts: Array = [Vector2(cx, cy - 6.0 * s)]
	pts.append_array(arc_pts(cx, cy + 1.6 * s, 3.4 * s, -0.55, PI + 0.55, 18))
	F(pts)
	G(arc_pts(cx, cy + 1.6 * s, 2.0 * s, 0.4, 1.6, 6), 0.45)


func _spiral(rot: float, turns: float, r_max: float, w_max: float) -> Array:
	var pts: Array = []
	var w: Array = []
	var n := int(turns * 22)
	for i in n + 1:
		var t := float(i) / n
		var th := t * turns * TAU
		var r := 0.8 + (r_max - 0.8) * t
		pts.append(Vector2(cos(th + rot), sin(th + rot)) * r)
		w.append(lerpf(0.35, w_max, t) * (1.0 if t < 0.9 else (1.0 - t) / 0.1 * 0.85 + 0.15))
	return ribbon(pts, w)


func _emblem(m: String) -> void:
	match m:
		"sword":
			F(mir([V2(0, -10.8), V2(2.3, -7.8), V2(2.3, 1.8), V2(4.6, 1.6), V2(5.6, 0.6), V2(7.2, 1.6), V2(7.2, 4.0), V2(5.6, 5.0),
				V2(4.6, 4.0), V2(1.6, 4.0), V2(1.6, 7.0), V2(2.5, 7.6), V2(2.9, 9.0), V2(2.1, 10.4), V2(0, 10.9)]))
			G([V2(0, -7.4), V2(0, 1.0)], 0.8)
			C(0, 2.8, 1.45)
		"shield":
			var sh := mir([V2(0, -9.8), V2(3.6, -8.4), V2(7.8, -9.4), V2(8.0, -2.6), V2(6.8, 3.2), V2(3.9, 7.4), V2(0, 10.2)])
			F(sh)
			G(sh.map(func(q: Vector2) -> Vector2: return q * 0.78 + Vector2(0, 0.2)), 0.55, true)
			F(mir([V2(0, -6.2), V2(1.2, -6.2), V2(1.2, -2.6), V2(4.2, -2.6), V2(4.2, -1.0), V2(1.2, -1.0), V2(1.2, 5.4), V2(0, 6.3)]))
		"sun":
			for i in 16:
				var a := -PI / 2 + i * TAU / 16
				var big := i % 2 == 0
				var ro := 10.6 if big else 7.8
				var hw := 0.19 if big else 0.22
				F([Vector2(cos(a - hw), sin(a - hw)) * 4.4, Vector2(cos(a), sin(a)) * ro, Vector2(cos(a + hw), sin(a + hw)) * 4.4])
			C(0, 0, 4.9)
			G(arc_pts(0, 0, 3.2, 0, TAU, 24), 0.5)
			C(0, 0, 1.3)
		"leaf":
			F(mir([V2(0, -10.4), V2(1.8, -8.6), V2(3.4, -8.9), V2(3.2, -6.4), V2(5.5, -5.4), V2(4.6, -3.4), V2(6.6, -1.6), V2(5.1, 0.4),
				V2(6.0, 2.8), V2(3.5, 3.6), V2(2.9, 6.0), V2(0.9, 6.2), V2(0.9, 10.4), V2(0, 10.6)]))
			G([V2(0, -8.4), V2(0, 6.6)], 0.6)
			for sgn: float in [-1.0, 1.0]:
				G([V2(0, -4.6), V2(3.0 * sgn, -6.6)], 0.45)
				G([V2(0, -1.0), V2(4.6 * sgn, -2.2)], 0.45)
				G([V2(0, 2.6), V2(4.0 * sgn, 2.4)], 0.45)
		"surge":
			for x: float in [-5.2, 0.0, 5.2]:
				F(taper(bez(V2(x - 3.6, -9.6), V2(x - 0.4, -4.0), V2(x + 1.6, 2.0), V2(x + 2.6, 9.8), 14), 1.9, true, 0.1))
		"voice":
			for sgn: float in [-1.0, 1.0]:
				F(taper(bez(V2(1.8 * sgn, 6.8), V2(9.6 * sgn, 2.0), V2(7.8 * sgn, -6.0), V2(4.6 * sgn, -9.8), 16), 1.6, false, 0.45))
			for x: float in [-2.1, -0.7, 0.7, 2.1]:
				Tk([V2(x, -5.0), V2(x, 5.2)], 0.32)
			F(rect_pts(V2(0, -5.6), V2(1, 0), 6.8, 0.75))
			F(mir([V2(0, 4.6), V2(3.8, 4.6), V2(5.2, 6.5), V2(3.8, 8.6), V2(0, 8.6)]))
			C(0, -7.3, 1.3)
			C(0, 6.6, 0.9)
		"hand":
			for f: Array in [[-3.4, -8.4], [-1.15, -10.2], [1.15, -9.8], [3.4, -7.8]]:
				F(capsule(V2(f[0], 0.5), V2(f[0], f[1]), 1.05))
			F(capsule(V2(4.0, 3.6), V2(8.0, -1.6), 1.1))
			F(mir([V2(0, -1.4), V2(4.5, -1.4), V2(4.9, 3.0), V2(3.9, 6.4), V2(2.6, 8.8), V2(0, 9.3)]))
			G(arc_pts(0, 3.6, 2.2, 0, TAU, 20), 0.5)
			C(0, 3.6, 0.9)
		"bow":
			_bow_emblem()
		"bow_eye":
			_bow_emblem()
			F(star_pts(4, 3.2, 0.9, -7.0, -7.0))
		"dagger_eye":
			F(lens(V2(-10.4, -1.0), V2(10.4, -1.0), 4.4))
			Hc(0, -1.0, 3.2)
			F(mir([V2(0, -10.6), V2(1.5, -8.0), V2(1.6, 1.4), V2(3.6, 1.4), V2(4.5, 2.5), V2(3.6, 3.6), V2(1.1, 3.6), V2(1.1, 7.4),
				V2(1.9, 8.4), V2(1.3, 9.9), V2(0, 10.3)]))
			G([V2(0, -7.4), V2(0, 0.8)], 0.55)
		"swirl":
			F(_spiral(0.0, 1.6, 10.2, 1.75))
			C(0, 0, 1.6)
		"spiral":
			F(_spiral(0.0, 0.85, 9.8, 1.6))
			F(_spiral(PI, 0.85, 9.8, 1.6))
			F(star_pts(4, 3.0, 1.0))
		"eye":
			for i in 5:
				var a := -PI / 2 + (i - 2) * 0.42
				var base := Vector2(cos(a), sin(a))
				F([base * 6.0 + Vector2(-base.y, base.x) * 0.8, base * 10.6, base * 6.0 - Vector2(-base.y, base.x) * 0.8])
			_eye_emblem(1.2)
		"eye_slash":
			_eye_emblem()
			F(rect_pts(V2(0, 0), V2(1, -0.85), 10.2, 1.1))
		"book":
			F(mir([V2(0, -5.0), V2(5.0, -6.4), V2(10.4, -5.4), V2(10.4, 7.8), V2(5.0, 7.0), V2(0, 8.6)]))
			for sgn: float in [-1.0, 1.0]:
				var pg: Array = [V2(0.5 * sgn, -6.4), V2(4.0 * sgn, -7.8), V2(9.2 * sgn, -7.0), V2(9.2 * sgn, 5.8), V2(4.0 * sgn, 5.2), V2(0.5 * sgn, 6.6)]
				F(pg)
				for y: float in [-4.0, -1.6, 0.8, 3.2]:
					G([V2(2.0 * sgn, y), V2(4.0 * sgn, y - 0.7), V2(7.6 * sgn, y - 0.3)], 0.4)
			F([V2(1.4, 6.0), V2(3.2, 6.0), V2(3.2, 10.6), V2(2.3, 9.4), V2(1.4, 10.6)])
		"axe":
			F(capsule(V2(0, 10.2), V2(0, -10.0), 1.05))
			F(mir([V2(0, -6.6), V2(2.0, -5.8), V2(6.4, -9.0), V2(8.4, -4.4), V2(8.6, 0.0), V2(6.6, 4.6), V2(2.0, 2.4), V2(0, 3.2)]))
			G([V2(5.2, -6.8), V2(6.6, -2.2), V2(5.4, 2.8)], 0.45)
			G([V2(-5.2, -6.8), V2(-6.6, -2.2), V2(-5.4, 2.8)], 0.45)
			C(0, -1.8, 1.2)
		"paw":
			for t: Array in [[-6.2, -2.4, -0.9], [-2.3, -5.8, -0.3], [2.3, -5.8, 0.3], [6.2, -2.4, 0.9]]:
				var d := Vector2(sin(t[2]), -cos(t[2]))
				var base: Vector2 = V2(t[0], t[1]) + d * 1.4
				F([base + Vector2(-d.y, d.x) * 0.9, base + d * 3.4, base - Vector2(-d.y, d.x) * 0.9])
				C(t[0], t[1], 2.05)
			F(mir([V2(0, -0.4), V2(2.6, -0.2), V2(5.0, 2.2), V2(5.2, 5.6), V2(3.2, 7.8), V2(0, 7.0)]))
		"mountain":
			F([V2(-10.4, 7.4), V2(-3.6, -5.6), V2(-1.4, -2.2), V2(3.2, -9.6), V2(10.4, 7.4)])
			G([V2(1.2, -6.4), V2(2.6, -5.0), V2(3.6, -6.4), V2(4.8, -5.2)], 0.5)
			G([V2(-5.0, -2.8), V2(-3.6, -1.8), V2(-2.4, -3.0)], 0.45)
			G([V2(3.2, -9.0), V2(1.2, 7.0)], 0.4)
		"sweep":
			var cc := V2(-10, -10)
			var cl := arc_pts(cc.x, cc.y, 17.0, 1.3, 0.18, 18)
			F(taper(cl, 2.2, false, 0.15))
			var g: Vector2 = cl[0]
			var tg := Vector2(sin(1.3), -cos(1.3))
			F(capsule(g - tg * 1.0, g - tg * 4.2, 1.05))
			F(rect_pts(g, Vector2(cos(1.3), sin(1.3)), 3.8, 1.0))
			C((g - tg * 4.8).x, (g - tg * 4.8).y, 1.25)
			G(arc_pts(cc.x, cc.y, 16.6, 1.2, 0.35, 10), 0.4)
		"sparkle":
			F(star_pts(4, 10.2, 2.4, -0.8, 0.8))
			F(star_pts(4, 4.0, 1.0, 6.4, -6.0))
			F(star_pts(4, 2.6, 0.7, -7.0, -6.6))
		"heal_cross", "plus":
			F(mir([V2(0, -10.2), V2(3.6, -10.2), V2(1.4, -1.4), V2(10.2, -3.6), V2(10.2, 3.6), V2(1.4, 1.4), V2(3.6, 10.2), V2(0, 10.2)]))
			C(0, 0, 1.8)
		"rune":
			F(mir([V2(0, -10.4), V2(3.2, -8.4), V2(5.8, -3.8), V2(5.8, 9.6), V2(0, 9.6)]))
			G([V2(0, -6.4), V2(0, 7.0)], 0.7)
			G([V2(0, -3.4), V2(3.0, -5.8)], 0.6)
			G([V2(0, -3.4), V2(-3.0, -1.0)], 0.6)
			G([V2(0, 1.8), V2(3.0, 4.4)], 0.6)
		"bolt":
			F([V2(2.4, -10.6), V2(-5.8, 1.4), V2(-0.8, 1.4), V2(-3.8, 10.6), V2(6.0, -2.4), V2(0.9, -2.4), V2(4.8, -10.6)])
		"mask":
			F(mir([V2(0, -8.6), V2(4.8, -8.2), V2(8.2, -5.0), V2(7.8, 0.6), V2(5.2, 5.6), V2(2.3, 8.7), V2(0, 9.4)]))
			for sgn: float in [-1.0, 1.0]:
				H(lens(V2(1.4 * sgn, -2.8), V2(5.6 * sgn, -2.2), 1.4))
				G(arc_pts(3.6 * sgn, -3.4, 3.0, PI + 0.5, TAU - 0.5, 8), 0.45)
			H(lens(V2(-3.2, 3.6), V2(3.2, 3.6), 1.3))
		"skull":
			F(mir([V2(0, -9.8), V2(4.7, -9.0), V2(7.6, -5.6), V2(7.8, -0.6), V2(6.1, 2.6), V2(4.7, 3.4), V2(4.5, 6.4), V2(2.7, 8.6), V2(0, 8.8)]))
			Hc(-3.2, -1.6, 2.3)
			Hc(3.2, -1.6, 2.3)
			H([V2(0, 1.4), V2(1.1, 3.8), V2(-1.1, 3.8)])
			for x: float in [-2.4, -0.8, 0.8, 2.4]:
				G([V2(x, 5.6), V2(x, 8.2)], 0.45)
			G([V2(-3.6, 5.6), V2(3.6, 5.6)], 0.4)
		"moon":
			var pts := arc_pts(0, 0, 9.6, -1.05, -TAU + 1.05, 30)
			pts.append_array(arc_pts(5.3, 0, 8.3, 1.63, TAU - 1.63, 24))
			F(pts)
			F(star_pts(4, 3.0, 0.8, 6.0, 0.4))
		"spore":
			F(mir([V2(0, -0.8), V2(2.0, -0.8), V2(2.7, 7.0), V2(3.8, 9.2), V2(0, 9.2)]))
			F(mir([V2(0, -9.0), V2(4.8, -8.0), V2(8.8, -3.8), V2(9.4, -0.4), V2(0, -0.4)]))
			for q: Vector2 in [V2(-4.4, -4.2), V2(1.2, -6.2), V2(5.2, -3.0), V2(-0.8, -2.4)]:
				Hc(q.x, q.y, 1.0)
		"star":
			F(star_pts(8, 10.6, 4.2))
			G(star_pts(8, 5.4, 2.4), 0.45, true)
			C(0, 0, 1.6)
		"crown":
			F(mir([V2(0, -8.0), V2(2.3, -2.0), V2(4.7, -6.4), V2(6.2, -1.4), V2(9.3, -4.8), V2(8.2, 5.6), V2(0, 5.6)]))
			F(mir([V2(0, 4.2), V2(8.6, 4.2), V2(8.6, 7.6), V2(0, 7.6)]))
			C(0, -8.8, 1.4)
			C(4.7, -7.2, 1.15)
			C(-4.7, -7.2, 1.15)
			C(9.3, -5.6, 1.1)
			C(-9.3, -5.6, 1.1)
			for q: Vector2 in [V2(0, 5.9), V2(-4.4, 5.9), V2(4.4, 5.9)]:
				Hc(q.x, q.y, 0.95)
		"chevrons":
			for y: float in [-4.8, 2.4]:
				F([V2(-10.0, y + 4.2), V2(0, y - 4.4), V2(10.0, y + 4.2), V2(10.0, y + 7.8), V2(0, y - 0.6), V2(-10.0, y + 7.8)])
		"orb":
			var ell := arc_pts(0, 0, 3.2, 0, TAU, 40, 10.2)
			ell.pop_back()
			var rot := ell.map(func(q: Vector2) -> Vector2: return q.rotated(-0.45))
			C(0, 0, 6.6)
			G(arc_pts(0, 0, 4.6, PI + 0.3, PI * 1.6, 8), 0.5)
			Tk(rot, 0.85, true)
			F(star_pts(4, 3.0, 0.8, 7.0, -7.2))
		"drops":
			_drop(-5.2, -1.2, 0.85)
			_drop(5.0, -3.0, 0.85)
			_drop(0, 4.0, 0.95)
		"flame":
			F(mir([V2(0, -10.6), V2(2.4, -6.2), V2(1.9, -3.4), V2(4.8, -7.0), V2(7.2, -1.4), V2(6.6, 3.6), V2(3.9, 7.6), V2(0, 9.0)]))
			G(mir([V2(0, -3.0), V2(1.6, 0.2), V2(3.0, -1.2), V2(3.6, 3.0), V2(1.8, 5.8), V2(0, 6.4)]), 0.5, true)
		"crosshair":
			ring(0, 0, 7.2, 1.4)
			for i in 4:
				var a := i * PI / 2
				var d := Vector2(cos(a), sin(a))
				var nn := Vector2(-d.y, d.x)
				F([d * 10.8 + nn * 1.4, d * 4.6, d * 10.8 - nn * 1.4])
			C(0, 0, 1.6)
		"cloud":
			F(capsule(V2(-6.6, 3.6), V2(6.6, 3.6), 3.0))
			C(-5.0, 1.0, 3.4)
			C(5.0, 1.4, 3.2)
			C(0.0, -1.8, 4.8)
			for q: Vector2 in [V2(-5, 8.6), V2(0, 9.6), V2(5, 8.6)]:
				C(q.x, q.y, 0.9)
		"key":
			ring(0, -5.4, 3.7, 1.7)
			C(0, -5.4, 1.1)
			F([V2(-1.0, -1.6), V2(1.0, -1.6), V2(1.0, 5.4), V2(4.2, 5.4), V2(4.2, 7.0), V2(2.8, 7.0), V2(2.8, 8.2), V2(4.2, 8.2), V2(4.2, 10.0),
				V2(1.0, 10.0), V2(0, 10.8), V2(-1.0, 10.0)])
		"breath":
			F([V2(-9.0, 7.6), V2(-5.4, -0.8), V2(1.2, -9.8), V2(4.4, -8.8), V2(10.2, -6.4), V2(8.6, -1.4), V2(6.0, -2.4), V2(5.2, 2.6),
				V2(2.4, 0.8), V2(0.8, 5.6), V2(-2.0, 3.4), V2(-4.4, 7.6), V2(-6.4, 6.4)])
			var j := V2(1.4, -8.6)
			for e: Vector2 in [V2(8.4, -2.0), V2(5.0, 2.0), V2(0.9, 4.8)]:
				G([j, e], 0.5)
			C(j.x, j.y, 1.2)
		"feather":
			F(lens(V2(-6.0, 8.6), V2(6.2, -10.4), 3.6, 14))
			G([V2(-7.8, 10.8), V2(6.0, -9.6)], 0.55)
			for t in [0.25, 0.42, 0.58, 0.74]:
				var q := V2(-6.0, 8.6).lerp(V2(6.2, -10.4), t)
				G([q, q + V2(-3.0, -0.6)], 0.4)
				G([q, q + V2(1.6, 2.6)], 0.4)
		"tentacle":
			var path := bez(V2(-4.6, 10.6), V2(-9.0, -2.0), V2(5.4, -12.4), V2(4.8, -3.0), 18)
			path.append(V2(2.6, -4.2))
			F(taper(path, 3.2, false, 0.4))
			for t in [0.22, 0.4, 0.56, 0.7]:
				var q: Vector2 = path[int(t * 18)]
				Hc(q.x + 0.6, q.y + 0.2, 0.75)
		"fireball":
			F([V2(-6.0, 0.6), V2(3.0, -9.8), V2(1.8, -4.6), V2(9.8, -6.6), V2(5.2, -0.6), V2(10.4, 1.6), V2(0.6, 6.4)])
			C(-2.6, 2.8, 5.2)
			G(arc_pts(-2.6, 2.8, 3.4, PI, PI * 1.7, 8), 0.5)
		"swap":
			Tk([V2(0, -10.2), V2(9.0, 6.4), V2(-9.0, 6.4)], 1.5, true)
			ring(0, 1.0, 3.9, 1.1)
			C(0, 1.0, 1.3)
		_:
			_motif(m)
