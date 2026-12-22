extends RefCounted
## 3/4 탑뷰 3D 좌표(표현 계층). 규칙 엔진은 이 파일을 모른다(룰북 8단계: 표현 계층만 화면 좌표를 안다).
## 세계 좌표: 1칸 = 1유닛(x = 칸 x, z = 칸 y — 남쪽이 +z), 높이 1단계(5피트) = 1유닛(y 위).
## 카메라: 직교 투영, 남쪽 위에서 PITCH만큼 내려다본다(회전 없음). 1유닛 = 화면 64px(확대 1)일 때
##   가로 1칸 = 64px, 높이 1단계 = 64·cos(PITCH) = 40px(옛 2D와 같다), 바닥 세로 1칸 = 64·sin(PITCH) ≈ 50px(원근 반영).
## 서 있는 그림(캐릭터·소품)은 세운 판에 그리고 세로를 1/cos(PITCH)배 늘려 화면 크기가 옛 2D와 같게 한다.

## 칸 한 변의 그림 px(던전 에셋 키트 px_per_tile)
const T := 64
## 높이 1단계의 화면 px(확대 1)
const STEP_PX := 40.0
## 카메라가 내려다보는 각(수평에서): cos = 40/64
const PITCH := 0.8956648938  # acos(0.625)
const COS_P := 0.625
const SIN_P := 0.7806247498
## 서 있는 그림 세로 배율(화면에서 옛 2D 크기 그대로)
const UPRIGHT := 1.6
## 벽 높이(유닛) = 옛 벽면 112px / 40px
const WALL_H := 2.8
## 방 남쪽 벽(안을 가리지 않게 잘라 낸 낮은 벽) 높이 = 옛 20px
const LOW_WALL_H := 0.5
## 바닥 위에 까는 것(표면·하이라이트)의 들림
const LIFT := 0.012
## 카메라와 바라보는 점 사이 거리(직교라 화면에는 영향 없음, 깊이 범위만)
const CAM_DIST := 60.0
## 그림 거르기: 옛 2D(가장 가까운 점)와 같게
const TEX_FILTER := BaseMaterial3D.TEXTURE_FILTER_NEAREST
## 빛 단계별 어둠(어둠·어스름·밝음) — 그림 밝기를 (1 − 값)배로
const DARK_ALPHA := [0.82, 0.5, 0.06]


## 칸 빛 단계에 따른 그림 색(서 있는 판·캐릭터에 곱한다)
static func light_tint(grid: Node, c: Vector2i) -> Color:
	var k: float = 1.0 - DARK_ALPHA[clampi(grid.light_at(c), 0, 2)] if grid.in_bounds(c) else 1.0
	return Color(k, k, k)


## 칸 가운데(높이 h 단계)
static func pos(cell: Vector2i, h: float = 0.0) -> Vector3:
	return Vector3(cell.x + 0.5, h, cell.y + 0.5)


## 칸 좌표(실수, 칸 단위 평면) → 세계(높이 h)
static func flat(p: Vector2, h: float = 0.0) -> Vector3:
	return Vector3(p.x, h, p.y)


## 방의 남쪽 벽(북쪽이 바닥이고 남쪽이 막힘)은 방 안을 가리지 않게 낮게 자른다(옛 2D 규칙).
static func is_low_wall(grid: Node, c: Vector2i) -> bool:
	# 동서로 이어진 줄일 때만(2026-12-14 사용자: 세로로 뻗은 벽 맨 위 칸만 낮아 단차로 보임) — 세로 벽 끝 칸은 제 높이
	return _low_base(grid, c) and (_low_base(grid, c + Vector2i.LEFT) or _low_base(grid, c + Vector2i.RIGHT))


static func _low_base(grid: Node, c: Vector2i) -> bool:
	if not grid.in_bounds(c) or not grid.has_flag(c, "wall"):
		return false
	var south := c + Vector2i.DOWN
	var north := c + Vector2i.UP
	var open_south: bool = grid.in_bounds(south) and not grid.has_flag(south, "wall")
	return not open_south and grid.in_bounds(north) and not grid.has_flag(north, "wall")


## 벽이 서는 바닥 높이: 남쪽(화면 앞)이 바닥이면 그 칸 높이, 아니면 동·서·북 바닥 중 가장 높은 것(없으면 자기 높이).
## 고지대 앞뒤의 벽이 땅에 묻히거나 떠 보이지 않게 한다.
static func wall_base(grid: Node, c: Vector2i) -> float:
	if is_low_wall(grid, c):
		return float(grid.height(c))  # 방 남쪽의 낮은 벽은 앞 언덕에 들리지 않고 제자리(덩어리처럼 솟지 않게)
	var south := c + Vector2i.DOWN
	if grid.in_bounds(south) and not grid.has_flag(south, "wall"):
		return float(grid.height(south))
	var h: int = grid.height(c)
	for d: Vector2i in [Vector2i.UP, Vector2i.LEFT, Vector2i.RIGHT]:
		var n := c + d
		if grid.in_bounds(n) and not grid.has_flag(n, "wall"):
			h = maxi(h, grid.height(n))
	return float(h)


## 칸 윗면 높이(유닛). 벽은 보이는 꼭대기(서는 바닥 + 벽 높이).
static func cell_top(grid: Node, c: Vector2i) -> float:
	if grid.has_flag(c, "wall"):
		if grid.has_meta("wall_vis") and (grid.get_meta("wall_vis") as Dictionary).has(c):
			return grid.get_meta("wall_vis")[c]  # 건물 층이 그리는 벽(map_buildings — 지붕을 걷으면 앞벽이 낮다)
		return wall_base(grid, c) + (LOW_WALL_H if is_low_wall(grid, c) else WALL_H)
	return float(grid.height(c))


## 칸 윗면 가운데
static func top(grid: Node, c: Vector2i) -> Vector3:
	return pos(c, cell_top(grid, c))


## 카메라 자세: 바라보는 점 target, 확대 zoom(1 = 1유닛 64px), 화면 높이 px → (Transform3D, 직교 크기)
static func camera_transform(target: Vector3) -> Transform3D:
	var b := Basis(Vector3.RIGHT, -PITCH)
	return Transform3D(b, target + b.z * CAM_DIST)


static func ortho_size(viewport_h: float, zoom: float) -> float:
	return viewport_h / (T * zoom)


## 화면 끌기(px) → 바라보는 점 이동(세계)
static func pan_delta(screen_delta: Vector2, zoom: float) -> Vector3:
	return Vector3(screen_delta.x / (T * zoom), 0.0, screen_delta.y / (T * zoom * SIN_P))


## 광선 → 칸. 칸마다 바닥(−1)부터 윗면까지의 기둥 상자와 광선이 처음 만나는 칸(가장 가까운 것).
## 절벽·벽의 앞면을 누르면 그 높은 칸을 고른다.
## tall: 칸 → 그 위에 서 있는 그림 높이(유닛 — 상자·생물). 세운 그림의 윗부분을 눌러도 그 칸이 잡힌다(없으면 뒤 칸이 잡힘).
static func pick(grid: Node, origin: Vector3, dir: Vector3, tall: Dictionary = {}) -> Vector2i:
	var best := Vector2i(-1, -1)
	var best_t := INF
	for c: Vector2i in grid.all_cells():
		var t := _ray_box(origin, dir, Vector3(c.x, -1.0, c.y), Vector3(c.x + 1, cell_top(grid, c) + float(tall.get(c, 0.0)), c.y + 1))
		if t < best_t:
			best_t = t
			best = c
	return best


## 광선 → 칸(그려진 바닥 기준 — 자연 지형의 부드러운 비탈은 규칙 정수 높이와 달라 기둥 상자로 고르면 이웃 칸이 잡힌다).
## ground(Vector2 칸 평면 점) → 그려진 바닥 높이. 광선을 top 높이에서부터 조금씩 내려가며 바닥 밑으로 들어가는 곳을 찾고(이분법으로 다듬음),
## 서 있는 그림(tall — 그 칸 그려진 바닥에서 위로)과 먼저 만나면 그 칸. 맵 밖이면 (-1, -1).
static func pick_drawn(grid: Node, origin: Vector3, dir: Vector3, ground: Callable, tall: Dictionary, top: float) -> Vector2i:
	if dir.y > -1e-4:
		return pick(grid, origin, dir, tall)
	var t0 := (top + 0.5 - origin.y) / dir.y
	var t_end := (-3.0 - origin.y) / dir.y
	var step := 0.06
	var t_hit := INF
	var prev := t0
	var t := t0
	while t <= t_end:
		var p := origin + dir * t
		if p.y <= float(ground.call(Vector2(p.x, p.z))):
			var a := prev
			var b := t
			for _i in 8:
				var m := (a + b) * 0.5
				var q := origin + dir * m
				if q.y <= float(ground.call(Vector2(q.x, q.z))):
					b = m
				else:
					a = m
			t_hit = b
			break
		prev = t
		t += step
	var best := Vector2i(-1, -1)
	if t_hit < INF:
		var h := origin + dir * t_hit
		best = Vector2i(floori(h.x), floori(h.z))
	for c: Vector2i in tall:
		var gc := float(ground.call(Vector2(c) + Vector2(0.5, 0.5)))
		var tb := _ray_box(origin, dir, Vector3(c.x + 0.08, gc - 0.3, c.y + 0.08), Vector3(c.x + 0.92, gc + float(tall[c]), c.y + 0.92))
		if tb < t_hit:
			t_hit = tb
			best = c
	return best if grid.in_bounds(best) else Vector2i(-1, -1)


## 광선과 상자(최소·최대 모서리)가 만나는 거리(안 만나면 INF). 슬랩 방식.
static func _ray_box(o: Vector3, d: Vector3, lo: Vector3, hi: Vector3) -> float:
	var t0 := -INF
	var t1 := INF
	for i in 3:
		if absf(d[i]) < 1e-9:
			if o[i] < lo[i] or o[i] > hi[i]:
				return INF
			continue
		var a := (lo[i] - o[i]) / d[i]
		var b := (hi[i] - o[i]) / d[i]
		t0 = maxf(t0, minf(a, b))
		t1 = minf(t1, maxf(a, b))
	if t1 < maxf(t0, 0.0):
		return INF
	return maxf(t0, 0.0)


## 카메라 없이(테스트·도구) 화면을 흉내 낸 광선: 칸 평면 점 p(높이 h)를 지나 카메라 방향에서 오는 광선
static func ray_through(p: Vector3) -> Array:
	var back := Basis(Vector3.RIGHT, -PITCH).z
	return [p + back * CAM_DIST, -back]
