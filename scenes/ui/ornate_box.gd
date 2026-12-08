extends StyleBox
## 장식 틀(2026-12-08 — UI 보강: 한 줄 테두리 → 그라데이션·명암·겹선·모서리 문양). ui_style의 panel·slot·pill·bar가 이걸 돌려준다.
## StyleBoxFlat과 같은 이름의 값(bg_color·border_color·shadow_*·set_border_width_all·set_corner_radius_all)을 받아
## 부르는 쪽 코드는 그대로 두고 그리는 법만 바꾼다. 모양(kind):
##   window  창·카드: 세로 그라데이션 + 위 빛 띠 + 바깥 어두운 선·금 선·안쪽 가는 선(겹선) + 네 모서리 문양 + 위아래 가운데 마름모
##   tooltip 작은 카드: 그라데이션 + 겹선 + 모서리 꺾쇠
##   slot    아이콘 칸: 안으로 파인 명암(위 어둡고 아래 밝은 테) + 고르면 금빛 테·모서리 점
##   pill    단추·탭: 볼록한 그라데이션(위 밝게) + 위 빛 줄 + 양끝 작은 마름모(active)
##   bar     막대 바탕: 파인 홈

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
@export var glow := 0.0  # 0~1 테두리 빛(고른 칸)
@export var ornament := true  # window: 모서리 문양·마름모

const GOLD_LINE := Color(0.82, 0.66, 0.38)
const DARK_LINE := Color(0.02, 0.016, 0.012, 0.95)


func set_border_width_all(w: int) -> void:
	border_width = w
	emit_changed()


func set_corner_radius_all(r: int) -> void:
	corner_radius = r
	emit_changed()


func _draw(ci: RID, rect: Rect2) -> void:
	match kind:
		"slot":
			_draw_slot(ci, rect)
		"pill":
			_draw_pill(ci, rect)
		"bar":
			_draw_bar(ci, rect)
		"sep":  # 나눔선: 가운데서 양끝으로 흐려지는 금선 + 가운데 마름모
			var y := rect.get_center().y
			var cx := rect.get_center().x
			var col := Color(border_color.lightened(0.2), 0.85)
			_fade_line(ci, Vector2(cx - 6, y), Vector2(rect.position.x, y), col, 1.2)
			_fade_line(ci, Vector2(cx + 6, y), Vector2(rect.end.x, y), col, 1.2)
			_fade_line(ci, Vector2(cx - 6, y + 1.5), Vector2(rect.position.x + rect.size.x * 0.25, y + 1.5), Color(0, 0, 0, 0.5), 1.0)
			_fade_line(ci, Vector2(cx + 6, y + 1.5), Vector2(rect.end.x - rect.size.x * 0.25, y + 1.5), Color(0, 0, 0, 0.5), 1.0)
			if rect.size.x > 60:
				_diamond(ci, Vector2(cx, y), 4.0, DARK_LINE)
				_diamond(ci, Vector2(cx, y), 2.8, col)
		"fill":
			_fill(ci, rect, float(corner_radius), bg_color.lightened(0.18), bg_color.darkened(0.25))
			RenderingServer.canvas_item_add_rect(ci, Rect2(rect.position + Vector2(1, 1), Vector2(maxf(rect.size.x - 2, 0), minf(2.0, rect.size.y * 0.3))), Color(1, 1, 1, 0.12))
		_:
			_draw_window(ci, rect)


# ---------- 도형 ----------

## 둥근 사각형 둘레 점(시계 방향). r은 rect 크기 안으로 줄인다.
static func _rounded(rect: Rect2, r: float, seg: int = 5) -> PackedVector2Array:
	r = minf(r, minf(rect.size.x, rect.size.y) * 0.5)
	var pts := PackedVector2Array()
	if r <= 0.5:
		pts.append_array([rect.position, Vector2(rect.end.x, rect.position.y), rect.end, Vector2(rect.position.x, rect.end.y)])
		return pts
	var centers := [Vector2(rect.end.x - r, rect.position.y + r), Vector2(rect.end.x - r, rect.end.y - r),
		Vector2(rect.position.x + r, rect.end.y - r), Vector2(rect.position.x + r, rect.position.y + r)]
	var start := [-PI / 2, 0.0, PI / 2, PI]
	for k in 4:
		for i in seg + 1:
			var a: float = start[k] + (PI / 2) * float(i) / seg
			pts.append(centers[k] + Vector2(cos(a), sin(a)) * r)
	return pts


## 세로 그라데이션으로 채운 둥근 사각형(위 top, 아래 bottom).
static func _fill(ci: RID, rect: Rect2, r: float, top: Color, bottom: Color) -> void:
	var pts := _rounded(rect, r)
	var cols := PackedColorArray()
	for p in pts:
		cols.append(top.lerp(bottom, clampf((p.y - rect.position.y) / maxf(rect.size.y, 1.0), 0.0, 1.0)))
	RenderingServer.canvas_item_add_polygon(ci, pts, cols)


static func _line(ci: RID, rect: Rect2, r: float, col: Color, w: float) -> void:
	var pts := _rounded(rect, r)
	pts.append(pts[0])
	RenderingServer.canvas_item_add_polyline(ci, pts, PackedColorArray([col]), w, true)


## 테두리를 위는 a, 아래는 b 색으로(명암 — 볼록·오목).
static func _line_shade(ci: RID, rect: Rect2, r: float, a: Color, b: Color, w: float) -> void:
	var pts := _rounded(rect, r)
	pts.append(pts[0])
	var cols := PackedColorArray()
	for p in pts:
		cols.append(a.lerp(b, clampf((p.y - rect.position.y) / maxf(rect.size.y, 1.0), 0.0, 1.0)))
	RenderingServer.canvas_item_add_polyline(ci, pts, cols, w, true)


static func _diamond(ci: RID, c: Vector2, s: float, col: Color) -> void:
	RenderingServer.canvas_item_add_polygon(ci, PackedVector2Array([c + Vector2(0, -s), c + Vector2(s, 0), c + Vector2(0, s), c + Vector2(-s, 0)]),
		PackedColorArray([col]))


## 끝으로 갈수록 흐려지는 선(문양 줄기).
static func _fade_line(ci: RID, a: Vector2, b: Vector2, col: Color, w: float) -> void:
	RenderingServer.canvas_item_add_polyline(ci, PackedVector2Array([a, a.lerp(b, 0.5), b]),
		PackedColorArray([col, Color(col, col.a * 0.6), Color(col, 0.0)]), w, true)


func _shadow(ci: RID, rect: Rect2, r: float) -> void:
	if shadow_size <= 0 or shadow_color.a <= 0.0:
		return
	var n := 4
	for i in n:
		var g := float(shadow_size) * float(n - i) / n
		var c := Color(shadow_color, shadow_color.a * 0.35 / n * (i + 1))
		_fill(ci, rect.grow(g).grow_individual(0, -g * 0.3, 0, g * 0.3), r + g, c, c)


# ---------- 모양별 ----------

func _draw_window(ci: RID, rect: Rect2) -> void:
	var r := float(corner_radius)
	_shadow(ci, rect, r)
	var top := bg_color.lightened(0.10)
	var bottom := bg_color.darkened(0.35)
	_fill(ci, rect, r, top, Color(bottom, bg_color.a))
	# 위쪽 빛 띠(종이에 비친 해질녘 빛)
	var band := Rect2(rect.position + Vector2(3, 3), Vector2(rect.size.x - 6, minf(rect.size.y * 0.22, 46)))
	_fill(ci, band, maxf(r - 3, 0), Color(1.0, 0.82, 0.55, 0.06), Color(1.0, 0.82, 0.55, 0.0))
	if border_width <= 0:
		return
	var heavy := kind == "window" and border_width >= 2
	# 겹선: 바깥 어두운 선 → 테두리색(금 쪽으로 밝힘, 위가 밝게) → 안쪽 가는 어두운 선 → 안쪽 금 실선
	_line(ci, rect.grow(0.5), r + 0.5, DARK_LINE, 2.0)
	var bc := border_color
	_line_shade(ci, rect.grow(-1.0), maxf(r - 1.0, 0), bc.lightened(0.25), bc.darkened(0.25), float(border_width) * (1.0 if heavy else 0.8))
	if heavy or kind == "tooltip":
		var inset := 3.5 + float(border_width)
		_line(ci, rect.grow(-inset), maxf(r - inset, 0), Color(0, 0, 0, 0.5), 1.0)
		_line(ci, rect.grow(-inset - 1.0), maxf(r - inset - 1.0, 0), Color(bc.lightened(0.1), 0.35), 1.0)
	if glow > 0.0:
		_line(ci, rect.grow(1.5), r + 1.5, Color(bc, 0.35 * glow), 3.0)
	if not ornament:
		return
	if heavy and rect.size.x > 120 and rect.size.y > 80:
		_corners(ci, rect, r, bc)
		var mid_t := Vector2(rect.get_center().x, rect.position.y)
		var mid_b := Vector2(rect.get_center().x, rect.end.y)
		for m: Vector2 in [mid_t, mid_b]:
			_diamond(ci, m, 6.0, DARK_LINE)
			_diamond(ci, m, 4.5, bc.lightened(0.3))
			_diamond(ci, m, 1.8, DARK_LINE)
			var reach := minf(rect.size.x * 0.18, 90.0)
			_fade_line(ci, m + Vector2(8, 0), m + Vector2(8 + reach, 0), Color(bc.lightened(0.2), 0.8), 1.2)
			_fade_line(ci, m - Vector2(8, 0), m - Vector2(8 + reach, 0), Color(bc.lightened(0.2), 0.8), 1.2)
	elif rect.size.x > 60 and rect.size.y > 30:
		_ticks(ci, rect, r, bc)


## 큰 창 모서리 문양: 꺾인 겹선 + 마름모 + 흐려지는 줄기.
func _corners(ci: RID, rect: Rect2, r: float, bc: Color) -> void:
	var light := bc.lightened(0.35)
	var arm := clampf(minf(rect.size.x, rect.size.y) * 0.12, 14.0, 34.0)
	var o := 6.0 + float(border_width)
	for k in 4:
		var sx := 1.0 if k in [0, 3] else -1.0  # 0 왼위 1 오위 2 오아래 3 왼아래
		var sy := 1.0 if k in [0, 1] else -1.0
		var corner := Vector2(rect.position.x if sx > 0 else rect.end.x, rect.position.y if sy > 0 else rect.end.y)
		var p := corner + Vector2(sx, sy) * o
		_fade_line(ci, p, p + Vector2(sx * arm, 0), Color(light, 0.85), 1.4)
		_fade_line(ci, p, p + Vector2(0, sy * arm), Color(light, 0.85), 1.4)
		var q := p + Vector2(sx, sy) * 4.0
		_fade_line(ci, q, q + Vector2(sx * arm * 0.6, 0), Color(light, 0.45), 1.0)
		_fade_line(ci, q, q + Vector2(0, sy * arm * 0.6), Color(light, 0.45), 1.0)
		_diamond(ci, p, 3.2, DARK_LINE)
		_diamond(ci, p, 2.2, light)


## 작은 카드 모서리 꺾쇠.
func _ticks(ci: RID, rect: Rect2, r: float, bc: Color) -> void:
	var light := Color(bc.lightened(0.35), 0.8)
	var arm := 7.0
	var o := 3.0
	for k in 4:
		var sx := 1.0 if k in [0, 3] else -1.0
		var sy := 1.0 if k in [0, 1] else -1.0
		var p := Vector2(rect.position.x if sx > 0 else rect.end.x, rect.position.y if sy > 0 else rect.end.y) + Vector2(sx, sy) * (o + r * 0.3)
		RenderingServer.canvas_item_add_polyline(ci, PackedVector2Array([p + Vector2(sx * arm, 0), p, p + Vector2(0, sy * arm)]), PackedColorArray([light]), 1.2, true)


func _draw_slot(ci: RID, rect: Rect2) -> void:
	var r := float(corner_radius)
	_shadow(ci, rect, r)
	# 오목: 위가 더 어둡고 아래가 살짝 밝다 + 안쪽 그림자 선
	_fill(ci, rect, r, bg_color.darkened(0.35), bg_color.lightened(0.06))
	_line(ci, rect.grow(-1.5), maxf(r - 1.5, 0), Color(0, 0, 0, 0.45), 1.5)
	var bc := border_color
	_line_shade(ci, rect.grow(-0.5), maxf(r - 0.5, 0), Color(bc.darkened(0.3), bc.a), Color(bc.lightened(0.3), bc.a), float(border_width))
	if glow > 0.0:
		_line(ci, rect.grow(1.5), r + 1.5, Color(bc, 0.4 * glow), 2.5)
		for k in 4:
			var c := Vector2(rect.position.x if k in [0, 3] else rect.end.x, rect.position.y if k in [0, 1] else rect.end.y)
			_diamond(ci, c, 3.0, bc.lightened(0.4))


func _draw_pill(ci: RID, rect: Rect2) -> void:
	var r := float(corner_radius)
	_shadow(ci, rect, r)
	# 볼록: 위가 밝고 아래가 어둡다 + 위 빛 줄
	_fill(ci, rect, r, bg_color.lightened(0.16), bg_color.darkened(0.3))
	var hi := Rect2(rect.position + Vector2(r * 0.5 + 2, 1.5), Vector2(maxf(rect.size.x - r - 4, 0), 1.2))
	RenderingServer.canvas_item_add_rect(ci, hi, Color(1, 0.9, 0.7, 0.10))
	_line(ci, rect.grow(0.5), r + 0.5, Color(0, 0, 0, 0.6), 1.5)
	var bc := border_color
	_line_shade(ci, rect, r, Color(bc.lightened(0.25), bc.a), Color(bc.darkened(0.2), bc.a), float(border_width))
	if glow > 0.0 and rect.size.x > 40:
		var y := rect.get_center().y
		_diamond(ci, Vector2(rect.position.x + 1, y), 3.0, bc.lightened(0.3))
		_diamond(ci, Vector2(rect.end.x - 1, y), 3.0, bc.lightened(0.3))


func _draw_bar(ci: RID, rect: Rect2) -> void:
	var r := float(corner_radius)
	_fill(ci, rect, r, bg_color.darkened(0.4), bg_color.lightened(0.05))
	if border_width > 0:
		_line_shade(ci, rect, r, Color(border_color.darkened(0.3), border_color.a), Color(border_color.lightened(0.2), border_color.a), float(border_width))


## 막대 채움(HP 등): 볼록한 그라데이션 + 위 빛.
static func fill_box(color: Color, radius: int = 3) -> StyleBox:
	var b: StyleBox = load("res://scenes/ui/ornate_box.gd").new()
	b.kind = "fill"
	b.bg_color = color
	b.border_width = 0
	b.corner_radius = radius
	return b
