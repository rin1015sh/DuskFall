extends "res://scenes/ui/action_icons.gd"
## 클래스·하위 클래스 인장(2026-12-06 사용자 '마법 스킬 아이콘 같은 느낌 → 인장처럼').
## ActionIcons 문양(motif)을 그대로 쓰되, 빛 번짐 붓획 대신 금속 메달에 돋을새김한 문양으로 그린다:
##   class    — 뾰족한 별 테(8갈래) 위에 청동 고리 메달, 안쪽 판은 클래스 색을 짙게 깐다.
##   subclass — 구슬 테 두른 둥근 인장(동전), 안쪽 판은 같은 클래스 색.
## 문양 = 금빛 몸통 + 오른쪽 아래 어두운 그림자 + 왼쪽 위 밝은 테(빛은 왼쪽 위 — UI·맵과 같음).
## kind는 ActionIcons와 같은 "glyph:<문양>:<#색>".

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
		_ring_disc(14.6, 13.3, 11.6, plate, plate_lo)
		_motif_scaled(0.56)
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
		_motif_scaled(0.6)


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
