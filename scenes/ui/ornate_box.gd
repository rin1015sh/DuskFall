extends StyleBox
## 장식 틀(2026-12-08 — BG3 캐릭터 창 분석으로 다시). ui_style의 panel·slot·pill·bar가 이걸 돌려준다.
## 원칙: 모서리는 둥글리지 않고 살짝 깎는다(칸은 정사각), 바탕은 어두운 색 하나(밝히는 그라데이션·흰 빛 띠 없음 —
## 아래로 조금 더 어두워질 뿐), 테두리는 가는 금선 + 바깥 어두운 선(명암), 장식은 금선 덩굴(소용돌이 문양).
## StyleBoxFlat과 같은 이름의 값(bg_color·border_color·shadow_*·set_border_width_all·set_corner_radius_all)을 받아
## 부르는 쪽 코드는 그대로 둔다. corner_radius는 깎는 크기로만 쓴다(최대 4px). 모양(kind):
##   window  창: 가는 금 테 + 안쪽 흐린 겹선 + 네 모서리 덩굴 + 위아래 가운데 덩굴 매듭
##   tooltip 작은 카드: 가는 테 + 작은 모서리 덩굴
##   slot    아이콘 칸: 정사각, 안쪽 그늘, 가는 테(등급 색이면 그 색), 고르면 금 테 + 바깥 은은한 빛
##   pill    단추·탭: 깎은 모서리 사각, 가는 테, 켜진 것은 금 테 + 안쪽 금선
##   bar     막대 바탕: 파인 홈   fill 막대 채움   sep 나눔선(가운데 덩굴 매듭)

@export var kind := "window"
@export var bg_color := Color(0.075, 0.062, 0.052, 0.94):
	set(v):
		bg_color = v
		emit_changed()
@export var border_color := Color(0.5, 0.39, 0.24):
	set(v):
		border_color = v
		emit_changed()
@export var border_width := 2
@export var corner_radius := 8
@export var shadow_color := Color(0, 0, 0, 0.55)
@export var shadow_size := 0
@export var anti_aliasing := true  # StyleBoxFlat과 같은 이름(그리기는 늘 매끄럽게)
@export var glow := 0.0  # 0~1 고른 칸·켜진 단추
@export var ornament := true  # window: 덩굴 문양

const GOLD_LINE := Color(0.80, 0.64, 0.38)
const DARK_LINE := Color(0.015, 0.012, 0.01, 0.95)


func set_border_width_all(w: int) -> void:
	border_width = w
	emit_changed()


func set_corner_radius_all(r: int) -> void:
	corner_radius = r
	emit_changed()


func _cut() -> float:
	return clampf(float(corner_radius) * 0.3, 0.0, 4.0)


func _draw(ci: RID, rect: Rect2) -> void:
	match kind:
		"slot":
			_draw_slot(ci, rect)
		"pill":
			_draw_pill(ci, rect)
		"bar":
			_fill(ci, rect, 0.0, bg_color.darkened(0.3), bg_color)
			if border_width > 0:
				_line(ci, rect.grow(-0.5), 0.0, border_color, float(border_width))
		"sep":
			sep(ci, rect.get_center().y, rect.position.x, rect.end.x, border_color)
		"fill":  # 막대 채움: 색 하나, 아래로 조금 어둡게 + 위 1px 같은 색 밝게
			_fill(ci, rect, 0.0, bg_color, bg_color.darkened(0.3))
			if rect.size.y > 3:
				RenderingServer.canvas_item_add_rect(ci, Rect2(rect.position, Vector2(rect.size.x, 1)), Color(bg_color.lightened(0.25), 0.8))
		_:
			_draw_window(ci, rect)


# ---------- 도형 ----------

## 모서리를 c만큼 깎은 사각형 둘레 점(시계 방향).
static func _poly(rect: Rect2, c: float) -> PackedVector2Array:
	c = minf(c, minf(rect.size.x, rect.size.y) * 0.3)
	var p := rect.position
	var e := rect.end
	if c <= 0.25:
		return PackedVector2Array([p, Vector2(e.x, p.y), e, Vector2(p.x, e.y)])
	return PackedVector2Array([p + Vector2(c, 0), Vector2(e.x - c, p.y), Vector2(e.x, p.y + c), Vector2(e.x, e.y - c),
		Vector2(e.x - c, e.y), Vector2(p.x + c, e.y), Vector2(p.x, e.y - c), Vector2(p.x, p.y + c)])


## 세로 그라데이션(위 top → 아래 bottom).
static func _fill(ci: RID, rect: Rect2, c: float, top: Color, bottom: Color) -> void:
	var pts := _poly(rect, c)
	var cols := PackedColorArray()
	for p in pts:
		cols.append(top.lerp(bottom, clampf((p.y - rect.position.y) / maxf(rect.size.y, 1.0), 0.0, 1.0)))
	RenderingServer.canvas_item_add_polygon(ci, pts, cols)


static func _line(ci: RID, rect: Rect2, c: float, col: Color, w: float) -> void:
	var pts := _poly(rect, c)
	pts.append(pts[0])
	RenderingServer.canvas_item_add_polyline(ci, pts, PackedColorArray([col]), w, true)


static func _diamond(ci: RID, c: Vector2, s: float, col: Color) -> void:
	RenderingServer.canvas_item_add_polygon(ci, PackedVector2Array([c + Vector2(0, -s), c + Vector2(s, 0), c + Vector2(0, s), c + Vector2(-s, 0)]),
		PackedColorArray([col]))


## 소용돌이 점: 중심 c, 반지름 r에서 시작각 a0, 회전 turns(부호 = 방향), 끝 반지름 r*end_k.
static func spiral(c: Vector2, r: float, a0: float, turns: float, end_k := 0.3, n := 22) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in n + 1:
		var t := float(i) / n
		var a := a0 + TAU * turns * t
		pts.append(c + Vector2(cos(a), sin(a)) * r * lerpf(1.0, end_k, t))
	return pts


## 선 하나를 금선으로(밑에 어두운 그림자 선을 깔아 명암).
static func gold(ci: RID, pts: PackedVector2Array, col: Color, w: float) -> void:
	if pts.size() < 2:
		return
	RenderingServer.canvas_item_add_polyline(ci, pts, PackedColorArray([Color(0, 0, 0, 0.7 * col.a)]), w + 1.6, true)
	RenderingServer.canvas_item_add_polyline(ci, pts, PackedColorArray([col]), w, true)


## 로컬 점(왼쪽 위 기준)을 모서리 방향(sx, sy)으로 뒤집어 놓는다.
static func _xf(pts: PackedVector2Array, o: Vector2, sx: float, sy: float) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p in pts:
		out.append(o + Vector2(p.x * sx, p.y * sy))
	return out


## 모서리 덩굴(BG3 탭·창 모서리): 모서리에서 두 변을 따라 뻗다가 안쪽으로 말리는 소용돌이 둘 + 모서리 잎.
## o = 모서리 점, sx·sy = 안쪽 방향(+1/-1), s = 크기(소용돌이 반지름).
static func corner_curl(ci: RID, o: Vector2, sx: float, sy: float, s: float, col: Color, w := 1.2) -> void:
	var arm := s * 2.2
	var h := PackedVector2Array([Vector2(0, 0), Vector2(arm, 0)])
	h.append_array(spiral(Vector2(arm, s), s, -PI / 2, 1.15, 0.25))
	var v := PackedVector2Array()
	for p in h:
		v.append(Vector2(p.y, p.x))
	gold(ci, _xf(h, o, sx, sy), col, w)
	gold(ci, _xf(v, o, sx, sy), col, w)
	_diamond(ci, o + Vector2(sx, sy) * s * 0.75, s * 0.42, DARK_LINE)
	_diamond(ci, o + Vector2(sx, sy) * s * 0.75, s * 0.3, col)


## 가로 덩굴 가지(제목 양옆·매듭): from에서 dir(+1/-1) 쪽으로 len, 물결 한 번 + 끝 소용돌이.
static func vine(ci: RID, from: Vector2, dir: float, length: float, col: Color, w := 1.2, s := 4.0) -> void:
	var pts := PackedVector2Array()
	var n := 16
	var body := length - s * 2.0
	for i in n + 1:
		var t := float(i) / n
		pts.append(from + Vector2(dir * body * t, sin(t * TAU) * s * 0.45))
	var end := pts[pts.size() - 1]
	pts.append_array(spiral(end + Vector2(0, -s), s, PI / 2, -1.1 * dir, 0.25).slice(1))
	gold(ci, pts, col, w)
	# 가지 가운데 작은 잎(흐린 짧은 소용돌이)
	var mid := from + Vector2(dir * body * 0.5, 0)
	gold(ci, spiral(mid + Vector2(0, s * 0.9), s * 0.55, -PI / 2, 0.8 * dir, 0.3, 10), Color(col, col.a * 0.7), w * 0.8)


## 나눔선: 양쪽으로 흐려지는 가는 선 + 가운데 덩굴 매듭(마름모 + 양쪽 소용돌이).
static func sep(ci: RID, y: float, x0: float, x1: float, bc: Color) -> void:
	var cx := (x0 + x1) * 0.5
	var col := Color(bc.lightened(0.15), 0.85)
	var gap := 22.0 if x1 - x0 > 120 else 4.0
	for d: float in [-1.0, 1.0]:
		var a := Vector2(cx + d * gap, y)
		var b := Vector2(x0 if d < 0 else x1, y)
		RenderingServer.canvas_item_add_polyline(ci, PackedVector2Array([a, a.lerp(b, 0.6), b]),
			PackedColorArray([col, Color(col, 0.45), Color(col, 0.0)]), 1.0, true)
	if x1 - x0 > 120:
		knot(ci, Vector2(cx, y), col, 4.0)


## 덩굴 매듭: 가운데 마름모 + 양쪽으로 말린 소용돌이(창 위아래 가운데·나눔선).
static func knot(ci: RID, c: Vector2, col: Color, s := 4.0) -> void:
	for d: float in [-1.0, 1.0]:
		var pts := PackedVector2Array([c + Vector2(d * s * 0.8, 0), c + Vector2(d * s * 2.2, 0)])
		pts.append_array(spiral(c + Vector2(d * s * 2.2, -s * 0.9), s * 0.9, PI / 2, -1.0 * d, 0.3, 14).slice(1))
		gold(ci, pts, col, 1.1)
		var lo := PackedVector2Array([c + Vector2(d * s * 2.2, 0), c + Vector2(d * s * 3.6, 0)])
		lo.append_array(spiral(c + Vector2(d * s * 3.6, s * 0.7), s * 0.7, -PI / 2, 1.0 * d, 0.3, 12).slice(1))
		gold(ci, lo, Color(col, col.a * 0.8), 1.0)
	_diamond(ci, c, s * 1.05, DARK_LINE)
	_diamond(ci, c, s * 0.75, col)


func _shadow(ci: RID, rect: Rect2) -> void:
	if shadow_size <= 0 or shadow_color.a <= 0.0:
		return
	var n := 4
	for i in n:
		var g := float(shadow_size) * float(n - i) / n
		var c := Color(shadow_color, shadow_color.a * 0.3 / n * (i + 1))
		_fill(ci, rect.grow(g).grow_individual(0, -g * 0.4, 0, g * 0.4), g, c, c)


# ---------- 모양별 ----------

func _draw_window(ci: RID, rect: Rect2) -> void:
	var c := _cut()
	_shadow(ci, rect)
	_fill(ci, rect, c, bg_color, Color(bg_color.darkened(0.22), bg_color.a))  # 어두운 색 하나(아래로 조금 더 어둡게)
	if border_width <= 0:
		return
	var heavy := kind == "window" and border_width >= 2
	var bc := border_color
	_line(ci, rect.grow(0.5), c, DARK_LINE, 2.0)
	_line(ci, rect.grow(-0.5), c, Color(bc, bc.a), 1.3 if heavy else 1.0)
	if heavy:  # 안쪽 흐린 겹선
		_line(ci, rect.grow(-4.5), maxf(c - 1.0, 0.0), Color(bc, 0.28), 1.0)
	if glow > 0.0:
		_line(ci, rect.grow(1.5), c, Color(bc, 0.3 * glow), 2.5)
	if not ornament:
		return
	var col := Color(bc.lightened(0.18), 0.95)
	if heavy and rect.size.x > 140 and rect.size.y > 90:
		var s := clampf(minf(rect.size.x, rect.size.y) * 0.03, 4.0, 6.5)
		for k in 4:
			var sx := 1.0 if k in [0, 3] else -1.0
			var sy := 1.0 if k in [0, 1] else -1.0
			var o := Vector2(rect.position.x if sx > 0 else rect.end.x, rect.position.y if sy > 0 else rect.end.y) + Vector2(sx, sy) * 4.5
			corner_curl(ci, o, sx, sy, s, col)
		if rect.size.x > 300:
			for y: float in [rect.position.y, rect.end.y]:
				knot(ci, Vector2(rect.get_center().x, y), col, 4.5)
	elif rect.size.x > 70 and rect.size.y > 34:
		for k in 4:
			var sx := 1.0 if k in [0, 3] else -1.0
			var sy := 1.0 if k in [0, 1] else -1.0
			var o := Vector2(rect.position.x if sx > 0 else rect.end.x, rect.position.y if sy > 0 else rect.end.y) + Vector2(sx, sy) * 3.0
			corner_curl(ci, o, sx, sy, 2.6, Color(col, 0.8), 1.0)


func _draw_slot(ci: RID, rect: Rect2) -> void:
	_shadow(ci, rect)
	var bc := border_color
	# 정사각 칸: 바탕 + 안쪽 그늘(위·왼쪽 어두운 띠) — 밝히지 않는다
	RenderingServer.canvas_item_add_rect(ci, rect, bg_color)
	var sh := minf(5.0, rect.size.y * 0.2)
	_fill(ci, Rect2(rect.position, Vector2(rect.size.x, sh)), 0.0, Color(0, 0, 0, 0.45), Color(0, 0, 0, 0.0))
	# 등급 색 칸(테가 청동이 아니면): 아래쪽에 그 색이 은은히 고인다
	if bc.s > 0.35 and glow <= 0.0:
		var hgt := rect.size.y * 0.45
		_fill(ci, Rect2(rect.position + Vector2(0, rect.size.y - hgt), Vector2(rect.size.x, hgt)), 0.0, Color(bc, 0.0), Color(bc, 0.16))
	_line(ci, rect.grow(-0.5), 0.0, Color(0, 0, 0, 0.8), 1.0)
	_line(ci, rect.grow(-1.0 - float(border_width) * 0.5 + 0.5), 0.0, bc, float(border_width))
	if glow > 0.0:
		_line(ci, rect.grow(1.0), 0.0, Color(bc, 0.35 * glow), 2.0)


func _draw_pill(ci: RID, rect: Rect2) -> void:
	var c := minf(_cut(), 3.0)
	_shadow(ci, rect)
	_fill(ci, rect, c, bg_color, bg_color.darkened(0.25))
	var bc := border_color
	_line(ci, rect.grow(0.5), c, Color(0, 0, 0, 0.7), 1.5)
	_line(ci, rect.grow(-0.5), c, bc, float(border_width))
	if glow > 0.0 and rect.size.x > 24 and rect.size.y > 14:
		_line(ci, rect.grow(-3.0), maxf(c - 1.0, 0.0), Color(bc, 0.35 * glow), 1.0)
		var y := rect.get_center().y
		for x: float in [rect.position.x, rect.end.x]:
			_diamond(ci, Vector2(x, y), 3.2, DARK_LINE)
			_diamond(ci, Vector2(x, y), 2.2, bc.lightened(0.2))


## 막대 채움(HP 등).
static func fill_box(color: Color, radius: int = 0) -> StyleBox:
	var b: StyleBox = load("res://scenes/ui/ornate_box.gd").new()
	b.kind = "fill"
	b.bg_color = color
	b.border_width = 0
	b.corner_radius = radius
	return b
