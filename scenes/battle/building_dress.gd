extends RefCounted
## 건물 덧붙이(먹선 화풍 — 화면 마감이 재질 폴더를 바꾼 맵만, 2026-12-23): 처마 밑 흰 무늬 띠, 벽에 기댄 장작, 처마에서 늘어진 담쟁이.
## 그림 한 장 assets/ink_tex/dress.png(tools/art/make_ink_dress.py). 규칙 칸에는 아무것도 놓지 않는다(벽에 붙은 얇은 그림만).

const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const KEY := "dress"
const ATLAS := {"ivy_a": Rect2(0, 0, 96, 72), "ivy_b": Rect2(96, 0, 72, 100), "ivy_c": Rect2(168, 0, 80, 56), "logs": Rect2(0, 112, 96, 32), "lace": Rect2(0, 160, 256, 6)}
const VK := 20.0  # 세운 면 1유닛 = 화면 20도트


static func on() -> bool:
	return TerrainRuin.tex_dir != ""


## 세운 판: 왼쪽 위 (x, y), 그림 조각 r(도트) — 1도트 = 화면 1도트
static func _card(m, r: Rect2, x: float, y: float, z: float, flip := false, col := Color.WHITE) -> void:
	var w := r.size.x / 32.0
	var h := r.size.y / VK
	var u0 := r.end.x if flip else r.position.x
	var u1 := r.position.x if flip else r.end.x
	m.quad_uv(KEY, [Vector3(x, y - h, z), Vector3(x + w, y - h, z), Vector3(x + w, y, z), Vector3(x, y, z)],
		[Vector2(u0, r.end.y), Vector2(u1, r.end.y), Vector2(u1, r.position.y), Vector2(u0, r.position.y)], Vector3(0, 0, 1), [col, col, col, col])


## 처마 도리에 두른 흰 무늬(나무집)
static func lace(m, x0: float, x1: float, y1: float, z: float) -> void:
	if not on():
		return
	var x := x0
	while x < x1 - 0.05:
		var w := minf(8.0, x1 - x)
		var r: Rect2 = ATLAS["lace"]
		_card(m, Rect2(r.position, Vector2(w * 32.0, 6)), x, y1 - 0.13, z + 0.07)
		x += w


## 벽 밑 장작더미: 벽 토막 끝(문에서 먼 쪽)에
static func logs(m, x0: float, x1: float, y0: float, z: float, seed_v: int) -> void:
	if not on() or x1 - x0 < 2.6 or m.h01(seed_v, roundi(x0), 31) > 0.6:
		return
	var w := clampf(roundf((x1 - x0) * 0.45 * 32.0), 40.0, 96.0)
	var r: Rect2 = ATLAS["logs"]
	var left: bool = m.h01(seed_v, roundi(x1), 33) < 0.5
	_card(m, Rect2(r.position, Vector2(w, 32)), x0 + 0.1 if left else x1 - 0.1 - w / 32.0, y0 + 1.6, z + 0.32)


## 처마 끝에서 늘어진 담쟁이(지붕 묶음 — 다가가면 지붕과 함께 걷힌다)
static func ivy(m, b: Dictionary, eave_y: float, eave: float) -> void:
	if not on():
		return
	var rc: Rect2i = b["rect"]
	if eave_y - m._base(Vector2i(rc.position.x, rc.end.y - 1)) > 4.2:
		return  # 높은 집은 처마 바로 밑이 위층 창이다 — 담쟁이가 창을 덮었다(2026-12-29)
	var z: float = float(rc.end.y) - 0.5 + m.HT + eave + 0.06
	var s := rc.position.x * 7 + rc.position.y
	m._grp = "roof"
	var names := ["ivy_a", "ivy_b", "ivy_c"]
	for side in 2:
		var t: float = m.h01(s, side, 41)
		if t > 0.72:
			continue
		var r: Rect2 = ATLAS[names[int(t * 100.0) % 3]]
		var w := r.size.x / 32.0
		var x := float(rc.position.x) - 0.1 + t if side == 0 else float(rc.end.x) - w + 0.1 - t
		_card(m, r, x, eave_y + 1.1 + t, z, side == 1)
