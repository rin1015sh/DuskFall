extends RefCounted
## 벽 세우는 방식 견본(2026-12-14 사용자: 외곽선 걷고, 텍스처만이 아니라 벽 자체를 여러 방식으로 세워 비교).
## 돌벽(폐허) 맵의 갓돌 자리(map_surround._ruin_cap)에서 고른 방식으로 그린다. 고르기: 맵 art.wall_style 또는 --wall_style=<키>.
##   mix      기본 — 바깥 벽은 tall, 안쪽 벽은 a(map_surround.cell_style)
##   a        지금 판석 갓돌(내민 턱·그림자 띠 — map_surround 그대로, 비교 기준)
##   outline  테두리: 윗면 열린 변·벽면 양 끝·밑동에 벽 색을 어둡게 한 1~2도트 선 — 덩어리 실루엣이 또렷
##   contrast 센 명암: 윗면 아주 밝게, 벽면 아주 어둡게, 앞 모서리 빛 줄, 바닥에 벽 그림자(남동쪽으로 드리움 — map_chunks)
##   crenel   성벽 구조: 열린 변을 따라 총안 돌기(凸), 벽면 2칸마다 버팀 기둥이 앞으로 튀어나옴
##   tall     윗면 없음: 벽을 화면 위 끝까지 올려(높이 TALL_H) 윗면이 안 보임 — 옛 탑뷰 RPG식 벽
##   cut      잘라 낸 단면: 벽을 허리 높이(CUT_H)로 잘라 두께 단면(돌 테두리 + 어두운 속)을 보여 줌 — 컷어웨이
##   tier     층진 벽: 밑동 기단(앞으로 내민 낮은 단) + 위 처마돌(크게 내민 판) + 그 위 한 층 더 들인 돌단, 처마 밑 깊은 그늘
## 그림은 assets/pixel_decor/wall_cap.png 한 장(tools/make_wall_cap.py — 영역은 아래 상수, px).
## 보이는 면은 윗면(수평)과 남쪽 면뿐이다(카메라가 회전 없이 남쪽에서 봄 — 동서 면은 모서리로만 보임).

const V := preload("res://scenes/battle/view3d.gd")
const MeshBuilder := preload("res://scenes/battle/mesh_builder.gd")
const SHEET := Vector2(512, 432)
const STONE := Vector2(0, 0)
const VOID := Vector2(0, 272)
const RUBBLE := Vector2(256, 272)
const WHITE := Vector2(0, 424)
const CUT_H := 0.9          # cut: 잘린 벽 높이(유닛 — 원래 2.8)
const TALL_H := 9.0         # tall: 화면 밖까지 오르는 벽 높이
const FACE_MUL := {"a": 1.0, "outline": 0.92, "contrast": 0.42, "crenel": 0.85, "tall": 0.82, "cut": 0.9, "tier": 0.85}
const DOT := 1.0 / 25.0     # 윗면 1도트(유닛, 세로 방향 대략)
const HDOT := 1.0 / 32.0    # 가로 1도트(유닛)


static func face_mul(style: String) -> float:
	return float(FACE_MUL.get(style, 1.0))


## 벽 높이(그림): cut·tall은 높이 자체를 바꾼다. 나머지는 원래 높이(h).
static func vis_height(style: String, base: float, h: float, f: float) -> float:
	match style:
		"cut":
			return base + CUT_H  # 한 높이로 — 칸마다 다르면 단면 테두리가 칸마다 생긴다
		"tall":
			return base + TALL_H
		"a":
			return h
	return base + V.WALL_H * 0.85  # 견본은 한 높이로 — 칸마다 높이가 다르면 칸 경계마다 턱·선이 생겨 칸 모양이 보인다


## 윗면 네모(xa~xb, za~zb, 높이 h)를 4×2칸 반복 그림 영역(o)으로 — 칸 경계에서 잘라 반복이 끊기지 않게
static func top_quad(mb: MeshBuilder, xa: float, xb: float, za: float, zb: float, h: float, o: Vector2, col: Color) -> void:
	for xs: Vector2 in cut(xa, xb):
		for zs: Vector2 in cut(za, zb):
			var src := Rect2(o.x + fposmod(xs.x, 4.0) * V.T, o.y + fposmod(zs.x, 2.0) * V.T, (xs.y - xs.x) * V.T, (zs.y - zs.x) * V.T)
			mb.quad([Vector3(xs.x, h, zs.x), Vector3(xs.y, h, zs.x), Vector3(xs.y, h, zs.y), Vector3(xs.x, h, zs.y)], src, SHEET, [col, col, col, col])


## 남쪽을 보는 세운 네모(xa~xb, z, y0~y1)에 o 영역 그림(돌 판석을 벽돌처럼)
static func face_quad(mb: MeshBuilder, xa: float, xb: float, z: float, y0: float, y1: float, o: Vector2, col: Color) -> void:
	var ph := clampf((y1 - y0) * V.STEP_PX, 1.0, 128.0)
	for xs: Vector2 in cut(xa, xb):
		var src := Rect2(o.x + fposmod(xs.x, 4.0) * V.T, o.y, (xs.y - xs.x) * V.T, ph)
		mb.quad([Vector3(xs.x, y1, z), Vector3(xs.y, y1, z), Vector3(xs.y, y0, z), Vector3(xs.x, y0, z)], src, SHEET, [col, col, col, col])


## 한 색 수평 네모(cols = 북서·북동·남동·남서 꼭짓점 색 — 그러데이션 가능)
static func flat(mb: MeshBuilder, xa: float, xb: float, za: float, zb: float, h: float, cols: Array) -> void:
	mb.quad([Vector3(xa, h, za), Vector3(xb, h, za), Vector3(xb, h, zb), Vector3(xa, h, zb)], Rect2(WHITE, Vector2(2, 2)), SHEET, cols)


## 한 색 남쪽 면 네모
static func flat_face(mb: MeshBuilder, xa: float, xb: float, z: float, y0: float, y1: float, top_col: Color, bot_col: Color) -> void:
	mb.quad([Vector3(xa, y1, z), Vector3(xb, y1, z), Vector3(xb, y0, z), Vector3(xa, y0, z)], Rect2(WHITE, Vector2(2, 2)), SHEET, [top_col, top_col, bot_col, bot_col])


## 상자: 윗면(y1) + 보이는 남쪽 면(zb, y1 → y0)
static func box(mb: MeshBuilder, xa: float, xb: float, za: float, zb: float, y0: float, y1: float, o: Vector2, top_col: Color, face_col: Color) -> void:
	top_quad(mb, xa, xb, za, zb, y1, o, top_col)
	face_quad(mb, xa, xb, zb, y0, y1, o, face_col)


static func cut(a: float, b: float) -> Array[Vector2]:
	var out: Array[Vector2] = []
	var x := a
	while x < b - 0.0001:
		var nx := minf(floorf(x + 0.0001) + 1.0, b)
		out.append(Vector2(x, nx))
		x = nx
	return out


static func _gray(k: float, m: float) -> Color:
	return Color(k * m, k * m, k * m)


## 고른 방식으로 칸 c의 벽 윗부분을 그린다(a는 map_surround가 그린다). k = 칸 밝기.
## ctx: open {방향: 그쪽이 열렸나}, face(남쪽 면이 보이나), base(밑동 높이), below(남쪽 면 아래 끝), cont_w·cont_e(옆 칸 벽면이 이어지나)
static func draw(style: String, mb: MeshBuilder, c: Vector2i, top: float, k: float, ctx: Dictionary) -> void:
	var x0 := float(c.x)
	var z0 := float(c.y)
	var open: Dictionary = ctx["open"]
	var face: bool = ctx["face"]
	var below: float = ctx["below"]
	var zf := z0 + 1.0 + V.LIFT * 0.3  # 벽면 바로 앞(덧그림)
	match style:
		"outline":
			top_quad(mb, x0, x0 + 1.0, z0, z0 + 1.0, top, STONE, _gray(k, 0.9))
			var lc := Color(0.2 * k, 0.16 * k, 0.19 * k)  # 돌 색을 어둡게(검정 아님)
			var w := 2.0 * DOT
			var hy := top + 0.003
			if open[Vector2i.UP]:
				flat(mb, x0, x0 + 1.0, z0, z0 + w, hy, [lc, lc, lc, lc])
			if open[Vector2i.DOWN]:
				flat(mb, x0, x0 + 1.0, z0 + 1.0 - w, z0 + 1.0, hy, [lc, lc, lc, lc])
			if open[Vector2i.LEFT]:
				flat(mb, x0, x0 + 2.0 * HDOT, z0, z0 + 1.0, hy, [lc, lc, lc, lc])
			if open[Vector2i.RIGHT]:
				flat(mb, x0 + 1.0 - 2.0 * HDOT, x0 + 1.0, z0, z0 + 1.0, hy, [lc, lc, lc, lc])
			if face:
				if not ctx["cont_w"]:
					flat_face(mb, x0, x0 + 2.0 * HDOT, zf, below, top, lc, lc)
				if not ctx["cont_e"]:
					flat_face(mb, x0 + 1.0 - 2.0 * HDOT, x0 + 1.0, zf, below, top, lc, lc)
				flat_face(mb, x0, x0 + 1.0, zf, below, below + 2.0 / V.STEP_PX * 2.0, lc, lc)  # 밑동 선
		"contrast":
			top_quad(mb, x0, x0 + 1.0, z0, z0 + 1.0, top, STONE, Color(k * 1.3, k * 1.24, k * 1.12))
			if open[Vector2i.DOWN]:
				var hc := Color(k * 1.6, k * 1.45, k * 1.2)
				flat(mb, x0, x0 + 1.0, z0 + 1.0 - DOT, z0 + 1.0, top + 0.003, [hc, hc, hc, hc])
			if face:  # 벽면 위쪽은 반사광 없이 더 어둡게 — 아래로 갈수록 바닥 반사로 약간 밝게
				flat_face(mb, x0, x0 + 1.0, zf, top - 0.35, top, Color(0.05 * k, 0.04 * k, 0.07 * k), Color(0.18 * k, 0.16 * k, 0.2 * k))
		"crenel":
			var ty := Color(k * 1.2, k * 1.14, k * 1.02)  # 돌기 윗면: 빛 받음
			var fy := _gray(k, 0.62)
			top_quad(mb, x0, x0 + 1.0, z0, z0 + 1.0, top, VOID, _gray(k, 0.9))  # 돌기 사이 통로: 어둡게
			var mh := 0.6   # 돌기 높이
			var md := 0.32  # 돌기 깊이
			if open[Vector2i.DOWN]:
				for a: float in [0.08, 0.58]:
					box(mb, x0 + a, x0 + a + 0.34, z0 + 1.0 - md, z0 + 1.0, top, top + mh, STONE, ty, fy)
			if open[Vector2i.UP]:
				for a: float in [0.08, 0.58]:
					box(mb, x0 + a, x0 + a + 0.34, z0, z0 + md, top, top + mh, STONE, ty, fy)
			if open[Vector2i.LEFT]:
				for a: float in [0.08, 0.58]:
					box(mb, x0, x0 + md, z0 + a, z0 + a + 0.34, top, top + mh, STONE, ty, fy)
			if open[Vector2i.RIGHT]:
				for a: float in [0.08, 0.58]:
					box(mb, x0 + 1.0 - md, x0 + 1.0, z0 + a, z0 + a + 0.34, top, top + mh, STONE, ty, fy)
			if face and posmod(c.x, 2) == 0 and top - below > 1.0:  # 버팀 기둥(남쪽 바닥으로 튀어나옴)
				var pz := z0 + 1.0
				var ph := top - 0.25
				box(mb, x0 + 0.3, x0 + 0.7, pz, pz + 0.3, below, ph, STONE, Color(k * 1.15, k * 1.1, k), Color(k * 1.05, k * 1.0, k * 0.92))
				var sc := Color(0.08 * k, 0.07 * k, 0.12 * k)  # 기둥 동쪽 벽면 그늘
				flat_face(mb, x0 + 0.7, x0 + 0.9, zf, below, ph, sc, sc)
		"tall":
			top_quad(mb, x0, x0 + 1.0, z0, z0 + 1.0, top, VOID, _gray(k, 0.4))
			# 벽면은 map_chunks가 위로 갈수록 어둡게 쌓는다(화면 위 끝으로 사라짐)
		"cut":
			top_quad(mb, x0, x0 + 1.0, z0, z0 + 1.0, top, RUBBLE, _gray(k, 0.62))  # 벽 속(흙·잡석)
			var r := 0.2  # 돌 테두리 두께(단면에서 겉돌)
			var sc2 := Color(k * 1.05, k * 1.0, k * 0.92)
			var ry := top + 0.003
			if open[Vector2i.UP]:
				top_quad(mb, x0, x0 + 1.0, z0, z0 + r, ry, STONE, sc2)
			if open[Vector2i.DOWN]:
				top_quad(mb, x0, x0 + 1.0, z0 + 1.0 - r, z0 + 1.0, ry, STONE, sc2)
				var hc2 := Color(k * 1.3, k * 1.2, k * 1.05)
				flat(mb, x0, x0 + 1.0, z0 + 1.0 - DOT, z0 + 1.0, ry + 0.002, [hc2, hc2, hc2, hc2])
			if open[Vector2i.LEFT]:
				top_quad(mb, x0, x0 + r, z0, z0 + 1.0, ry + 0.001, STONE, sc2)
			if open[Vector2i.RIGHT]:
				top_quad(mb, x0 + 1.0 - r, x0 + 1.0, z0, z0 + 1.0, ry + 0.001, STONE, sc2)
		"tier":
			var ov := 0.2   # 처마 내민 폭
			var th := 0.2   # 처마 두께
			var xa := x0 - (ov if open[Vector2i.LEFT] else 0.0)
			var xb := x0 + 1.0 + (ov if open[Vector2i.RIGHT] else 0.0)
			var za := z0 - (ov if open[Vector2i.UP] else 0.0)
			var zb := z0 + 1.0 + (ov if open[Vector2i.DOWN] else 0.0)
			top_quad(mb, xa, xb, za, zb, top + th, STONE, _gray(k, 0.85))
			if open[Vector2i.DOWN]:
				face_quad(mb, xa, xb, zb, top, top + th, STONE, _gray(k, 1.05))
			# 위 돌단: 열린 변에서 0.18 들여 한 층 더
			var ins := 0.18
			var ia := x0 + (ins if open[Vector2i.LEFT] else 0.0)
			var ib := x0 + 1.0 - (ins if open[Vector2i.RIGHT] else 0.0)
			var ja := z0 + (ins if open[Vector2i.UP] else 0.0)
			var jb := z0 + 1.0 - (ins if open[Vector2i.DOWN] else 0.0)
			top_quad(mb, ia, ib, ja, jb, top + th + 0.24, STONE, _gray(k, 1.0))
			if open[Vector2i.DOWN]:
				face_quad(mb, ia, ib, jb, top + th, top + th + 0.24, STONE, _gray(k, 0.72))
			if face:
				var sh := minf(0.45, top - below)  # 처마 밑 깊은 그늘
				var dc := Color(0.12 * k, 0.1 * k, 0.16 * k)
				flat_face(mb, x0, x0 + 1.0, zf, top - sh, top, dc, dc)
				# 밑동 기단: 앞으로 0.16 내민 낮은 단
				box(mb, x0, x0 + 1.0, z0 + 1.0, z0 + 1.16, below, below + 0.45, STONE, _gray(k, 0.95), _gray(k, 0.8))
