extends StyleBox
## 장식 틀(2026-12-08 처음, 2026-12-23 먹선 화풍으로 다시). ui_style의 panel·slot·pill·bar가 이걸 돌려준다.
## 원칙(맵 그림과 같은 손): 짙은 갈색 1도트 먹선으로 두르고, 그 안을 나무·쇠의 밝음·가운데·어둠 3단으로 칠한다. 빛은 늘 왼쪽 위.
## 매끈한 곡선·번지는 빛 없이 사각형 도트로만 — 그리기도 싸다(사각형은 한 번에 묶임).
## StyleBoxFlat과 같은 이름의 값(bg_color·border_color·shadow_*·set_border_width_all·set_corner_radius_all)을 받아
## 부르는 쪽 코드는 그대로 둔다. 모양(kind):
##   window  창: 나무 띠 + 네 모서리 쇠판(못) + 넓으면 위아래 가운데 쇠 못판
##   tooltip 작은 카드: 먹선 + 가는 쇠 테 + 작은 모서리 쇠판
##   slot    아이콘 칸: 정사각, 안쪽 그늘, 가는 테(등급 색이면 그 색), 고르면 밝은 테 + 바깥 띠
##   pill    단추·탭: 먹선 + 쇠 테, 켜진 것은 양옆 못 + 안쪽 테
##   bar     막대 바탕: 파인 홈   fill 막대 채움   sep 나눔선(새긴 홈 + 가운데 못판)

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

const INK := Color(0.055, 0.036, 0.026, 0.97)  # 짙은 갈색 먹선(그림 외곽선과 같은 결)
const WOOD := Color(0.33, 0.235, 0.15)  # 창 둘레 나무 띠 가운데 색


func set_border_width_all(w: int) -> void:
	border_width = w
	emit_changed()


func set_corner_radius_all(r: int) -> void:
	corner_radius = r
	emit_changed()


func _draw(ci: RID, rect: Rect2) -> void:
	batch_begin()
	_draw_kind(ci, rect)
	batch_flush(ci)


func _draw_kind(ci: RID, rect: Rect2) -> void:
	match kind:
		"slot":
			_draw_slot(ci, rect)
		"pill":
			_draw_pill(ci, rect)
		"bar":
			_vgrad_rects(ci, rect, bg_color.darkened(0.3), bg_color)
			if border_width > 0:
				_frame_rects(ci, rect.grow(-0.5), border_color, float(border_width))
		"sep":
			sep(ci, rect.get_center().y, rect.position.x, rect.end.x, border_color)
		"fill":  # 막대 채움: 색 하나, 아래로 조금 어둡게 + 위 1px 같은 색 밝게
			_vgrad_rects(ci, rect, bg_color, bg_color.darkened(0.3))
			if rect.size.y > 3:
				_add_rect(ci, Rect2(rect.position, Vector2(rect.size.x, 1)), Color(bg_color.lightened(0.25), 0.8))
		_:
			_draw_window(ci, rect)


# ---------- 한 번에 그리기(렉 줄이기 5차 — 2026-12-20) ----------
# 틀 하나를 그리는 다각형·매끈한 선·사각형을 삼각형 목록 하나로 모아 그리기 호출 한 번에(전에는 도형마다 한 번 — 둥근 단추 하나 7~30번).
# 선은 꺾이는 곳을 맞댄(miter) 띠 + 양쪽 1px 흐려지는 가장자리(canvas_item_add_polyline 매끈한 선과 같은 모양).
# _draw가 batch_begin·batch_flush로 감싼다. 밖에서 정적 함수(gold·vine·knot)를 부를 때도 감쌀 수 있다(안 감싸면 예전처럼 바로 그림).
const FEATHER := 1.0
static var _batching := false
static var _bp := PackedVector2Array()
static var _bc := PackedColorArray()
static var _bi := PackedInt32Array()


static func batch_begin() -> void:
	_batching = true
	_bp = PackedVector2Array()
	_bc = PackedColorArray()
	_bi = PackedInt32Array()


static func batch_flush(ci: RID) -> void:
	_batching = false
	if not _bi.is_empty():
		RenderingServer.canvas_item_add_triangle_array(ci, _bi, _bp, _bc)
	_bp = PackedVector2Array()
	_bc = PackedColorArray()
	_bi = PackedInt32Array()


static func _add_rect(ci: RID, r: Rect2, col: Color) -> void:
	if not _batching:
		RenderingServer.canvas_item_add_rect(ci, r, col)
		return
	if r.size.x <= 0.0 or r.size.y <= 0.0:
		return
	_add_poly(ci, PackedVector2Array([r.position, Vector2(r.end.x, r.position.y), r.end, Vector2(r.position.x, r.end.y)]), PackedColorArray([col]))


## 볼록 다각형(부채꼴로 삼각형)
static func _add_poly(ci: RID, pts: PackedVector2Array, cols: PackedColorArray) -> void:
	if not _batching:
		RenderingServer.canvas_item_add_polygon(ci, pts, cols)
		return
	var base := _bp.size()
	var one := cols.size() != pts.size()
	for i in pts.size():
		_bp.append(pts[i])
		_bc.append(cols[0] if one else cols[i])
	for i in range(1, pts.size() - 1):
		_bi.append(base)
		_bi.append(base + i)
		_bi.append(base + i + 1)


static func _perp(d: Vector2) -> Vector2:
	return Vector2(-d.y, d.x)


## 매끈한 선(처음 점 = 끝 점이면 닫힌 선 — 꺾임 맞댐)
static func _add_polyline(ci: RID, pts: PackedVector2Array, cols: PackedColorArray, w: float) -> void:
	if not _batching:
		RenderingServer.canvas_item_add_polyline(ci, pts, cols, w, true)
		return
	var n := pts.size()
	if n < 2:
		return
	var closed := n > 2 and pts[0].distance_squared_to(pts[n - 1]) < 1e-6
	var m := n - 1 if closed else n  # 닫힌 선은 끝 점(= 처음 점) 빼고
	var dirs: Array[Vector2] = []  # 점 i → i+1 방향
	for i in m:
		var j := (i + 1) % m if closed else mini(i + 1, n - 1)
		var d := pts[j] - pts[i]
		if d.length_squared() < 1e-8:
			d = dirs[-1] if not dirs.is_empty() else Vector2.RIGHT
		dirs.append(d.normalized())
	var hw := w * 0.5
	var base := _bp.size()
	var one := cols.size() != n
	for i in m:
		var nm: Vector2
		var d_in: Vector2 = dirs[(i - 1 + m) % m] if (closed or i > 0) else dirs[0]
		var d_out: Vector2 = dirs[i] if (closed or i < m - 1) else dirs[maxi(i - 1, 0)]
		var n0 := _perp(d_in)
		var n1 := _perp(d_out)
		nm = (n0 + n1)
		if nm.length_squared() < 1e-6:
			nm = n1
		nm = nm.normalized()
		nm /= maxf(nm.dot(n1), 0.3)
		var c: Color = cols[0] if one else cols[i]
		var cz := Color(c, 0.0)
		_bp.append(pts[i] + nm * (hw + FEATHER))
		_bc.append(cz)
		_bp.append(pts[i] + nm * hw)
		_bc.append(c)
		_bp.append(pts[i] - nm * hw)
		_bc.append(c)
		_bp.append(pts[i] - nm * (hw + FEATHER))
		_bc.append(cz)
	var segs := m if closed else m - 1
	for i in segs:
		var a := base + i * 4
		var b := base + ((i + 1) % m) * 4
		for k in 3:  # 바깥 흐림 · 몸통 · 안 흐림
			_bi.append_array(PackedInt32Array([a + k, b + k, b + k + 1, a + k, b + k + 1, a + k + 1]))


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
	_add_poly(ci, pts, cols)


## 렉 줄이기 5차(2026-12-20): 모서리를 깎지 않는 틀(slot·bar·fill)은 사각형만으로 그린다 — 다각형·매끈한 선은 그리기 호출이 하나씩 따로라
## 단축 막대 칸마다 4~6번이었다(사각형은 한 번에 묶임). 세로 그라데이션은 1px 줄마다 사각형(UI 배율에서 같은 그림).
static func _vgrad_rects(ci: RID, rect: Rect2, top: Color, bottom: Color) -> void:
	var h := maxi(1, int(ceilf(rect.size.y)))
	if top == bottom or h <= 1:
		_add_rect(ci, rect, top)
		return
	var y := rect.position.y
	for i in h:
		var y1 := minf(rect.position.y + float(i + 1), rect.end.y)
		var t := (float(i) + 0.5) / float(h)
		_add_rect(ci, Rect2(rect.position.x, y, rect.size.x, y1 - y), top.lerp(bottom, t))
		y = y1


## 사각 테(polyline을 rect 둘레에 너비 w로 그린 것과 같은 자리): 바깥 rect.grow(w/2) − 안 rect.grow(−w/2)
static func _frame_rects(ci: RID, rect: Rect2, col: Color, w: float) -> void:
	var o := rect.grow(w * 0.5)
	var i := rect.grow(-w * 0.5)
	if i.size.x <= 0.0 or i.size.y <= 0.0:
		_add_rect(ci, o, col)
		return
	_add_rect(ci, Rect2(o.position.x, o.position.y, o.size.x, i.position.y - o.position.y), col)
	_add_rect(ci, Rect2(o.position.x, i.end.y, o.size.x, o.end.y - i.end.y), col)
	_add_rect(ci, Rect2(o.position.x, i.position.y, i.position.x - o.position.x, i.size.y), col)
	_add_rect(ci, Rect2(i.end.x, i.position.y, o.end.x - i.end.x, i.size.y), col)


## 선 하나를 쇠붙이 선으로(밑에 짙은 갈색 먹선을 깔아 윤곽).
static func gold(ci: RID, pts: PackedVector2Array, col: Color, w: float) -> void:
	if pts.size() < 2:
		return
	_add_polyline(ci, pts, PackedColorArray([Color(INK, INK.a * col.a)]), w + 2.0)
	_add_polyline(ci, pts, PackedColorArray([col]), w)


## 못 머리: 먹선 네모 + 쇠 바탕 + 왼쪽 위 밝은 도트. s = 반지름쯤(정수로 맞춤)
static func stud(ci: RID, c: Vector2, s: float, col: Color) -> void:
	var n := maxf(1.0, roundf(s))
	c = c.round()
	_add_rect(ci, Rect2(c - Vector2(n + 1, n), Vector2(n * 2 + 2, n * 2)), INK)
	_add_rect(ci, Rect2(c - Vector2(n, n + 1), Vector2(n * 2, n * 2 + 2)), INK)
	_add_rect(ci, Rect2(c - Vector2(n, n), Vector2(n * 2, n * 2)), col.darkened(0.35))
	_add_rect(ci, Rect2(c - Vector2(n, n), Vector2(n * 2 - 1, n * 2 - 1)), col)
	_add_rect(ci, Rect2(c - Vector2(n, n), Vector2(maxf(1.0, n - 1), maxf(1.0, n - 1))), col.lightened(0.35))


## 부호가 있는 크기의 사각형(모서리 방향으로 뒤집어 놓을 때)
static func _rect_at(o: Vector2, sx: float, sy: float, x: float, y: float, w: float, h: float) -> Rect2:
	var a := o + Vector2(x * sx, y * sy)
	var b := o + Vector2((x + w) * sx, (y + h) * sy)
	return Rect2(Vector2(minf(a.x, b.x), minf(a.y, b.y)), (b - a).abs())


## 모서리 쇠 장식: 두 변을 감싸는 ㄱ자 쇠판 + 못. o = 모서리 점, sx·sy = 안쪽 방향(+1/-1), s = 크기(팔 길이 = s × 3.4, 너비 = s).
static func corner_plate(ci: RID, o: Vector2, sx: float, sy: float, s: float, col: Color) -> void:
	var th := maxf(3.0, roundf(s))
	var arm := roundf(s * 3.4)
	var lit := col.lightened(0.22)
	var dim := col.darkened(0.42)
	for r: Array in [[-1, -1, arm + 2, th + 2], [-1, -1, th + 2, arm + 2]]:
		_add_rect(ci, _rect_at(o, sx, sy, r[0], r[1], r[2], r[3]), INK)
	_add_rect(ci, _rect_at(o, sx, sy, 0, 0, arm, th), col)
	_add_rect(ci, _rect_at(o, sx, sy, 0, 0, th, arm), col)
	# 빛은 늘 왼쪽 위: 위·왼쪽 변은 밝게, 아래·오른쪽 변은 어둡게
	_add_rect(ci, _rect_at(o, sx, sy, 0, 0 if sy > 0 else th - 1, arm, 1), lit)
	_add_rect(ci, _rect_at(o, sx, sy, 0, th - 1 if sy > 0 else 0, arm, 1), dim)
	_add_rect(ci, _rect_at(o, sx, sy, 0 if sx > 0 else th - 1, 0, 1, arm), lit)
	_add_rect(ci, _rect_at(o, sx, sy, th - 1 if sx > 0 else 0, 0, 1, arm), dim)
	_add_rect(ci, _rect_at(o, sx, sy, 0, 0, th, th), col)
	if th >= 4.0:
		stud(ci, o + Vector2(sx, sy) * th * 0.5, 1.0, lit)


## 가로 쇠 막대(제목 양옆): from에서 dir(+1/-1) 쪽으로 length, 끝은 못 머리, 가운데 작은 못.
static func bar_arm(ci: RID, from: Vector2, dir: float, length: float, col: Color, _w := 1.2, s := 4.0) -> void:
	from = from.round()
	_add_rect(ci, _rect_at(from, dir, 1, 0, -1, length - s, 3), INK)
	_add_rect(ci, _rect_at(from, dir, 1, 1, 0, length - s - 1, 1), col)
	stud(ci, from + Vector2(dir * (length - s), 0), s * 0.6, col)
	stud(ci, from + Vector2(dir * 2.0, 0), 1.0, Color(col.darkened(0.15), col.a))


## 나눔선: 새겨진 홈(먹선 + 밑에 흐린 밝은 선), 양끝은 옅어진다 + 가운데 쇠 못판.
static func sep(ci: RID, y: float, x0: float, x1: float, bc: Color) -> void:
	y = roundf(y)
	var w := x1 - x0
	for e: Array in [[0.0, 1.0, 0.35], [0.08, 0.84, 0.45], [0.2, 0.6, 0.6]]:
		_add_rect(ci, Rect2(x0 + w * e[0], y - 1, w * e[1], 1), Color(INK, e[2]))
		_add_rect(ci, Rect2(x0 + w * e[0], y, w * e[1], 1), Color(bc, float(e[2]) * 0.55))
	if w > 120:
		knot(ci, Vector2((x0 + x1) * 0.5, y), bc.lightened(0.1), 4.0)


## 가운데 쇠 못판(창 위아래 가운데·나눔선): 납작한 판 + 못 셋.
static func knot(ci: RID, c: Vector2, col: Color, s := 4.0) -> void:
	c = c.round()
	var hw := roundf(s * 2.6)
	var hh := maxf(2.0, roundf(s * 0.6))
	_add_rect(ci, Rect2(c - Vector2(hw + 1, hh), Vector2(hw * 2 + 2, hh * 2)), INK)
	_add_rect(ci, Rect2(c - Vector2(hw, hh + 1), Vector2(hw * 2, hh * 2 + 2)), INK)
	_add_rect(ci, Rect2(c - Vector2(hw, hh), Vector2(hw * 2, hh * 2)), col.darkened(0.25))
	_add_rect(ci, Rect2(c - Vector2(hw, hh), Vector2(hw * 2, 1)), col.lightened(0.15))
	_add_rect(ci, Rect2(c + Vector2(-hw, hh - 1), Vector2(hw * 2, 1)), col.darkened(0.55))
	for d: float in [-1.0, 1.0]:
		_add_rect(ci, Rect2(c + Vector2(d * (hw - 2.0) - 1.0, -1), Vector2(2, 2)), INK)
	stud(ci, c, s * 0.75, col)


## 나무 띠 하나(창 둘레): 먹선 사이에 밝은 결 → 몸 → 어두운 결. w = 띠 너비
static func _wood_frame(ci: RID, rect: Rect2, w: float, tone: Color) -> void:
	var o := rect.grow(-1.0)
	_frame_rects(ci, rect.grow(-0.5), INK, 1.0)
	_frame_rects(ci, o.grow(-w * 0.5), tone, w)
	var lit := tone.lightened(0.2)
	var dim := tone.darkened(0.38)
	_add_rect(ci, Rect2(o.position, Vector2(o.size.x, 1)), lit)
	_add_rect(ci, Rect2(o.position, Vector2(1, o.size.y)), lit)
	_add_rect(ci, Rect2(o.position.x, o.end.y - 1, o.size.x, 1), dim)
	_add_rect(ci, Rect2(o.end.x - 1, o.position.y, 1, o.size.y), dim)
	_add_rect(ci, Rect2(o.position.x + w - 1, o.position.y + w - 1, o.size.x - w * 2 + 2, 1), dim)
	_add_rect(ci, Rect2(o.position.x + w - 1, o.position.y + w - 1, 1, o.size.y - w * 2 + 2), dim)
	# 나뭇결: 자리로 정해지는 짧은 어두운 도막(같은 창은 늘 같은 결)
	var step := 23.0
	for side in 4:
		var horiz := side < 2
		var ln := o.size.x if horiz else o.size.y
		var i := 0
		while i * step < ln - 20.0:
			var h := posmod(hash([side, i]), 97)
			var at := i * step + float(h % 11)
			var l := minf(5.0 + float(h % 13), ln - at - 4.0)
			var k := 1.0 + float(h % maxi(1, int(w) - 2))
			var c := dim if h % 3 else Color(lit, 0.55)
			if horiz:
				_add_rect(ci, Rect2(o.position.x + at, (o.position.y if side == 0 else o.end.y - w) + k, l, 1), Color(c, c.a * 0.75))
			else:
				_add_rect(ci, Rect2((o.position.x if side == 2 else o.end.x - w) + k, o.position.y + at, 1, l), Color(c, c.a * 0.75))
			i += 1
	_frame_rects(ci, o.grow(-w - 0.5), INK, 1.0)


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
	_shadow(ci, rect)
	_add_rect(ci, rect, bg_color)
	var sink := minf(26.0, rect.size.y * 0.25)  # 아래로 갈수록 조금 더 어둡게(두 단)
	_add_rect(ci, Rect2(rect.position.x, rect.end.y - sink, rect.size.x, sink), Color(0, 0, 0, 0.12 * bg_color.a))
	_add_rect(ci, Rect2(rect.position.x, rect.end.y - sink * 0.5, rect.size.x, sink * 0.5), Color(0, 0, 0, 0.12 * bg_color.a))
	if border_width <= 0:
		return
	var heavy := kind == "window" and border_width >= 2 and minf(rect.size.x, rect.size.y) > 40.0
	var bc := border_color
	var iron := Color(bc.lerp(Color(0.56, 0.53, 0.46), 0.35), bc.a)
	if heavy:
		_wood_frame(ci, rect, 4.0, WOOD.lerp(bc, 0.18))
	else:
		_frame_rects(ci, rect.grow(-0.5), INK, 1.0)
		_frame_rects(ci, rect.grow(-1.5), bc, 1.0)
		_add_rect(ci, Rect2(rect.position + Vector2.ONE, Vector2(rect.size.x - 2.0, 1)), bc.lightened(0.18))
		_frame_rects(ci, rect.grow(-2.5), Color(INK, 0.7), 1.0)
	if glow > 0.0:
		_frame_rects(ci, rect.grow(1.0), Color(bc, 0.35 * glow), 2.0)
	if not ornament:
		return
	if heavy and rect.size.x > 90 and rect.size.y > 60:
		var s := clampf(roundf(minf(rect.size.x, rect.size.y) * 0.025), 4.0, 6.0)
		_corners(ci, rect, s, iron)
		if rect.size.x > 300:
			for y: float in [rect.position.y + 3.0, rect.end.y - 3.0]:
				knot(ci, Vector2(rect.get_center().x, y), iron, 4.0)
	elif rect.size.x > 70 and rect.size.y > 34:
		_corners(ci, rect, 3.0, iron)


## 네 모서리 쇠 장식
static func _corners(ci: RID, rect: Rect2, s: float, col: Color) -> void:
	for sx: float in [1.0, -1.0]:
		for sy: float in [1.0, -1.0]:
			corner_plate(ci, Vector2(rect.position.x if sx > 0 else rect.end.x, rect.position.y if sy > 0 else rect.end.y), sx, sy, s, col)


func _draw_slot(ci: RID, rect: Rect2) -> void:
	_shadow(ci, rect)
	var bc := border_color
	# 정사각 칸: 바탕 + 안쪽 그늘(위·왼쪽 어두운 띠) — 밝히지 않는다. 사각형만(_vgrad_rects·_frame_rects — 그리기 호출 묶임)
	_add_rect(ci, rect, bg_color)
	var sh := minf(5.0, rect.size.y * 0.2)
	_vgrad_rects(ci, Rect2(rect.position, Vector2(rect.size.x, sh)), Color(0, 0, 0, 0.45), Color(0, 0, 0, 0.0))
	# 등급 색 칸(테가 청동이 아니면): 아래쪽에 그 색이 은은히 고인다
	if bc.s > 0.35 and glow <= 0.0:
		var hgt := rect.size.y * 0.45
		_vgrad_rects(ci, Rect2(rect.position + Vector2(0, rect.size.y - hgt), Vector2(rect.size.x, hgt)), Color(bc, 0.0), Color(bc, 0.16))
	_frame_rects(ci, rect.grow(-0.5), Color(0, 0, 0, 0.8), 1.0)
	_frame_rects(ci, rect.grow(-1.0 - float(border_width) * 0.5 + 0.5), bc, float(border_width))
	if glow > 0.0:
		_frame_rects(ci, rect.grow(1.0), Color(bc, 0.35 * glow), 2.0)


func _draw_pill(ci: RID, rect: Rect2) -> void:
	_shadow(ci, rect)
	var bc := border_color
	_add_rect(ci, rect.grow(-1.0), bg_color)
	_add_rect(ci, Rect2(rect.position.x + 1, rect.position.y + rect.size.y * 0.55, rect.size.x - 2, rect.size.y * 0.45 - 1), Color(0, 0, 0, 0.16 * bg_color.a))
	# 먹선(모서리 한 도트는 비워 둥글게) → 쇠 테 → 안쪽 위 밝은 결
	for r: Rect2 in [Rect2(rect.position + Vector2(1, 0), Vector2(rect.size.x - 2, 1)), Rect2(rect.position.x + 1, rect.end.y - 1, rect.size.x - 2, 1),
			Rect2(rect.position + Vector2(0, 1), Vector2(1, rect.size.y - 2)), Rect2(rect.end.x - 1, rect.position.y + 1, 1, rect.size.y - 2)]:
		_add_rect(ci, r, INK)
	if border_width > 0:
		_frame_rects(ci, rect.grow(-1.0 - float(border_width) * 0.5), bc, float(border_width))
		_add_rect(ci, Rect2(rect.position + Vector2(2, 1), Vector2(rect.size.x - 4, 1)), Color(bc.lightened(0.22), bc.a))
	if glow > 0.0 and rect.size.x > 24 and rect.size.y > 14:
		_frame_rects(ci, rect.grow(-2.0 - float(border_width)), Color(bc, 0.35 * glow), 1.0)
		var y := rect.get_center().y
		for x: float in [rect.position.x + 1.0, rect.end.x - 1.0]:
			stud(ci, Vector2(x, y), 2.0, bc.lightened(0.1))


## 막대 채움(HP 등).
static func fill_box(color: Color, radius: int = 0) -> StyleBox:
	var b: StyleBox = load("res://scenes/ui/ornate_box.gd").new()
	b.kind = "fill"
	b.bg_color = color
	b.border_width = 0
	b.corner_radius = radius
	return b
