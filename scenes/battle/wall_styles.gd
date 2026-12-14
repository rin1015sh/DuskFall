extends RefCounted
## 벽 세우는 방식(2026-12-14 사용자: 견본 6가지 비교 뒤 0번 갓돌 + 4번 솟은 벽 섞기로 확정 — 나머지 견본 지움).
## 고르기: 맵 art.wall_style 또는 --wall_style=<키>.
##   mix   기본 — 북쪽 끝까지 벽이고 앞이 바닥인 바깥 벽은 tall, 나머지는 a(map_surround.cell_style)
##   a     판석 갓돌(내민 턱·그림자 띠 — map_surround._ruin_cap)
##   tall  윗면 없음: 벽을 화면 위 끝까지 올려(높이 TALL_H) 윗면이 안 보임. 벽면은 map_chunks._tall_face가 위로 쌓으며 어둡게.
## 그림은 assets/pixel_decor/wall_cap.png 한 장(tools/make_wall_cap.py — 영역은 아래 상수, px).

const V := preload("res://scenes/battle/view3d.gd")
const MeshBuilder := preload("res://scenes/battle/mesh_builder.gd")
const SHEET := Vector2(512, 272)
const VOID := Vector2(0, 144)
const TALL_H := 9.0         # tall: 화면 밖까지 오르는 벽 높이
const TALL_FACE := 0.82     # tall 벽면 밝기 곱


static func face_mul(style: String) -> float:
	return TALL_FACE if style == "tall" else 1.0


## 벽 높이(그림): tall은 TALL_H, 나머지는 원래 높이(h — 칸마다 들쭉날쭉한 폐허 높이).
static func vis_height(style: String, base: float, h: float) -> float:
	return base + TALL_H if style == "tall" else h


## 솟은 벽 칸 c의 윗면(어둠 — 대부분 앞 벽에 가려 거의 안 보임). k = 칸 밝기.
static func draw_tall_top(mb: MeshBuilder, c: Vector2i, top: float, k: float) -> void:
	var x0 := float(c.x)
	var z0 := float(c.y)
	var col := Color(k * 0.4, k * 0.4, k * 0.4)
	var src := Rect2(VOID.x + posmod(c.x, 4) * V.T, VOID.y + posmod(c.y, 2) * V.T, V.T, V.T)
	mb.quad([Vector3(x0, top, z0), Vector3(x0 + 1.0, top, z0), Vector3(x0 + 1.0, top, z0 + 1.0), Vector3(x0, top, z0 + 1.0)], src, SHEET, [col, col, col, col])
