extends RefCounted
## 그림 빛(표현 계층, 2026-12-12 빛 개편): 규칙 빛 단계(밝음·어스름·어둠)는 그대로 두고, 화면 어둠만 매끄럽게.
## 전에는 칸 어둠 = DARK_ALPHA[빛 단계] 세 값뿐이라 횃불 둘레가 '지형 나누듯' 고원 세 겹으로 보였다.
## 이제 칸 어둠 = 맵 기본 빛 어둠에서 광원까지 거리로 매끄럽게 줄어든다(시야선이 닿는 광원만 — 규칙과 같은 시야선).
## 광원 위치 목록(lamps)은 도트 빛 판(pixel_light.gdshader)이 면 방향(노멀)으로 비추는 데 쓴다.
## map_view의 빛 캐시(_light_lv·_dark·_src_snap)를 대신 잰다 — map_view가 1,200줄을 넘어 여기로 떼어 냄.

const V := preload("res://scenes/battle/view3d.gd")
const LampField := preload("res://scenes/battle/lamp_field.gd")

## 광원 빛이 가장 밝은 곳의 어둠(DARK_ALPHA 밝음과 같다)
const LIT_DARK := 0.06
## 저녁 그림자 칸(shadow 플래그)의 어둠 — 밝음 테두리(0.36) 안
const SHADOW_DARK := 0.3
## 광원 높이(땅 위 유닛): 들고 다니는 횃불·놓인 광원(화로·모닥불)
const HELD_H := 1.25
const FIXED_H := 0.8


## 어둠 덜기(화면 마감 screen_look dark_ease, 0 = 그대로): 어두운 칸을 덜 검게 그린다 — 규칙 빛 단계는 그대로, 굴 안 모양이 눈에 들어오게
static var dark_ease := 0.0


## 칸 c의 그림 어둠(0 = 밝음 ~ 0.82 = 어둠). lv = 규칙 빛 단계(구름이 빛을 막으면 어둠 그대로).
static func dark_of(grid: Node, c: Vector2i, lv: int, los := Callable()) -> float:
	var base: float = V.DARK_ALPHA[clampi(grid.base_light(c), 0, 2)]
	if base <= LIT_DARK and grid.has_flag(c, "shadow"):
		base = SHADOW_DARK  # 저녁 그림자 칸(규칙 빛은 밝음 — shadow.gd): 조금만 어둡게, 광원이 비추면 다시 밝게
	if base <= LIT_DARK:
		return base
	var best := base
	for src: Dictionary in _sources(grid):
		var sc: Vector2i = src_cell(grid, src)
		var reach := float(int(src.get("bright", 0)) + int(src.get("dim", 0))) + 0.5
		var d := Vector2(c - sc).length()
		if d >= reach + 0.5 or not (los.call(sc, c) if los.is_valid() else grid.has_line_of_sight(sc, c, true)):
			continue
		var f := falloff(d, float(int(src.get("bright", 0))) + 0.5, reach + 0.5)
		best = minf(best, lerpf(base, LIT_DARK, f))
	# 규칙 빛 단계와 어긋나 보이지 않게 넓은 테두리 안에만 둔다(밝음 칸은 꽤 밝게, 어둠 칸은 거의 어둡게 — 마법 어둠 구름 포함)
	match lv:
		2:
			best = minf(best, 0.36)
		1:
			best = clampf(best, 0.3, maxf(0.72, base * 0.9))
		_:
			best = maxf(best, 0.7)
	return best - maxf(0.0, best - 0.4) * dark_ease


## 광원 빛 세기 0~1: 밝음 반지름 안은 거의 다 밝고, 그 밖은 끝까지 부드럽게 사라진다(끊긴 띠 없음).
static func falloff(d: float, bright_r: float, outer: float) -> float:
	var t := clampf(d / maxf(outer, 0.5), 0.0, 1.0)
	var b := clampf(bright_r / maxf(outer, 0.5), 0.0, 0.95)
	var core := 1.0 - 0.25 * smoothstep(0.0, maxf(b, 0.05), t)  # 가운데 1 → 밝음 끝 0.75
	return core * (1.0 - smoothstep(b * 0.6, 1.0, t))


static func _sources(grid: Node) -> Array:
	var all: Array = grid.light_sources + grid.lit_surfaces.values() if not grid.lit_surfaces.is_empty() else grid.light_sources
	return all.filter(func(s: Dictionary) -> bool: return not s.get("off", false))  # 꺼진 광원은 빼고


static func src_cell(grid: Node, src: Dictionary) -> Vector2i:
	var cr: Variant = src.get("creature")
	if cr != null and is_instance_valid(cr) and grid.has_creature(cr):
		return grid.cell_of(cr)
	return src.get("cell", Vector2i(-999, -999))


## 도트 빛 판에 넘길 광원: [Vector4(x, 높이, z, 반지름), Color, 일렁임, 든 생물 또는 null] — 세계 좌표(1칸 = 1유닛, 칸 가운데)
static func lamps(grid: Node, ground: Callable, color_of: Callable) -> Array:
	var out: Array = []
	for src: Dictionary in _sources(grid):
		var sc: Vector2i = src_cell(grid, src)
		if not grid.in_bounds(sc):
			continue
		var held: bool = src.get("creature") != null
		var p := Vector2(sc) + Vector2(0.5, 0.5)
		var h: float = float(ground.call(p)) + (HELD_H if held else FIXED_H)
		if grid.has_flag(sc, "wall"):
			p.y += 0.6  # 벽에 건 횃불: 벽면 앞
		var reach := float(int(src.get("bright", 0)) + int(src.get("dim", 0))) + 1.0
		out.append([Vector4(p.x, h, p.y, reach), color_of.call(String(src.get("id", ""))), LampField.flicker_of(String(src.get("id", ""))), src.get("creature")])
	return out


## 빛 단계 캐시를 처음부터(map_view._init_light)
static func init_light(mv: Node) -> void:
	var grid: Node = mv.grid
	var n: int = grid.size.x * grid.size.y
	mv._light_lv.resize(n)
	mv._dark.resize(n)
	mv._walls.resize(n)
	for c: Vector2i in grid.all_cells():
		var i: int = c.y * grid.size.x + c.x
		var lv: int = grid.light_at(c)
		mv._light_lv[i] = lv
		mv._dark[i] = dark_of(grid, c, lv)
		mv._walls[i] = 1 if grid.has_flag(c, "wall") else 0
	mv._src_snap = source_snapshot(grid)
	mv._dark_changed = {}


## 광원 모습 묶음("x,y,밝음,어스름" → 개수). 들고 다니는 광원은 생물 칸.
static func source_snapshot(grid: Node) -> Dictionary:
	var out := {}
	for src: Dictionary in grid.light_sources:
		if src.get("off", false):
			continue
		var sc: Vector2i = grid.cell_of(src["creature"]) if src.get("creature") != null and is_instance_valid(src["creature"]) and grid.has_creature(src["creature"]) else src.get("cell", Vector2i(-999, -999))
		var key := "%d,%d,%d,%d" % [sc.x, sc.y, int(src.get("bright", 0)), int(src.get("dim", 0))]
		out[key] = int(out.get(key, 0)) + 1
	return out


## 광원 칸마다 어느 칸이 보이나(벽만 — has_line_of_sight walls_only)의 기억
class Sight extends RefCounted:
	var _grid: Node
	var _w := 0
	var _by := {}  # 광원 칸 → PackedByteArray(0 아직, 1 보임, 2 안 보임)

	func _init(grid: Node) -> void:
		_grid = grid
		_w = grid.size.x

	## 지금 있는 광원 것만 남긴다(걸은 자리마다 쌓이지 않게)
	func keep(snap: Dictionary) -> void:
		var at := {}
		for key: String in snap:
			at[Vector2i(int(key.get_slice(",", 0)), int(key.get_slice(",", 1)))] = true
		for c: Vector2i in _by.keys():
			if not at.has(c):
				_by.erase(c)

	func sees(a: Vector2i, b: Vector2i) -> bool:
		if not _by.has(a):
			var blank := PackedByteArray()
			blank.resize(_w * _grid.size.y)
			_by[a] = blank
		var i := b.y * _w + b.x
		var v: int = _by[a][i]
		if v == 0:
			v = 1 if _grid.has_line_of_sight(a, b, true) else 2
			_by[a][i] = v
		return v == 1


## 빛을 든 사람이 칸을 넘었나(걷는 동안 매 프레임 — 든 빛이 없으면 바로 끝난다). 전에는 도착해야 빛이 따라왔다(2027-01-02)
static func bearer_moved(mv: Node) -> bool:
	for src: Dictionary in mv.grid.light_sources:
		var c: Variant = src.get("creature")
		if c == null or src.get("off", false) or not is_instance_valid(c) or not mv.grid.has_creature(c):
			continue
		var at: Vector2i = mv.grid.cell_of(c)
		if not mv._src_snap.has("%d,%d,%d,%d" % [at.x, at.y, int(src.get("bright", 0)), int(src.get("dim", 0))]):
			return true
	return false


## 빛이 달라질 수 있는 칸만 다시 잰다: 달라진 광원 둘레, 기본 빛·구름이 바뀐 칸, 벽이 바뀐 칸을 비추는 광원 둘레.
## 돌려줌: 빛 단계가 실제로 달라진 칸 → true. 그림 어둠만 달라진 칸까지는 mv._dark_changed(어둠 그림·소품 색만 고친다).
static func update_light(mv: Node, ch: Dictionary) -> Dictionary:
	const Change := preload("res://scripts/rules/grid_world.gd").Change
	var grid: Node = mv.grid
	var cand := {}
	var snap := source_snapshot(grid)
	var discs: Array = []
	for key: String in snap:
		if int(snap[key]) != int(mv._src_snap.get(key, 0)):
			discs.append(key)
	for key: String in mv._src_snap:
		if int(mv._src_snap[key]) != int(snap.get(key, 0)):
			discs.append(key)
	mv._sources_moved = not discs.is_empty()
	mv._src_snap = snap
	var rings: Array = []  # [가운데, 반지름] — 매끄러운 빛은 반지름 + 1칸까지 닿는다
	for key: String in discs:
		var p: PackedStringArray = key.split(",")
		rings.append([Vector2i(int(p[0]), int(p[1])), int(p[2]) + int(p[3]) + 2])
	var wall_changed: Array[Vector2i] = []
	for c: Vector2i in ch:
		var bits: int = ch[c]
		if bits & (Change.LIGHT | Change.CLOUD):
			cand[c] = true
		if bits & Change.FLAG:
			wall_changed.append(c)
	if not wall_changed.is_empty():
		for key: String in snap:
			var p2: PackedStringArray = key.split(",")
			var sc := Vector2i(int(p2[0]), int(p2[1]))
			var r := int(p2[2]) + int(p2[3]) + 2
			for c: Vector2i in wall_changed:
				if absi(c.x - sc.x) <= r and absi(c.y - sc.y) <= r:
					rings.append([sc, r])
					break
	for ring: Array in rings:
		var cen: Vector2i = ring[0]
		var r: int = ring[1]
		for y in range(maxi(cen.y - r, 0), mini(cen.y + r + 1, grid.size.y)):
			for x in range(maxi(cen.x - r, 0), mini(cen.x + r + 1, grid.size.x)):
				if (x - cen.x) * (x - cen.x) + (y - cen.y) * (y - cen.y) <= r * r:  # 네모 귀퉁이는 빛이 닿지 않는다
					cand[Vector2i(x, y)] = true
	# 시야선 기억: 칸 데이터가 그대로면(불 든 사람이 걷기만 하면) 서 있는 광원의 시야선은 다시 긋지 않는다
	if mv._sight == null or not ch.is_empty():
		mv._sight = Sight.new(grid)
	(mv._sight as Sight).keep(snap)
	var los: Callable = (mv._sight as Sight).sees
	var out := {}
	var dk_out := {}
	for c: Vector2i in cand:
		if not grid.in_bounds(c):
			continue
		var lv: int = grid.light_at(c, los)
		var i: int = c.y * grid.size.x + c.x
		var dk := dark_of(grid, c, lv, los)
		if lv != mv._light_lv[i]:
			mv._light_lv[i] = lv
			out[c] = true
		if lv != mv._light_lv[i] or absf(dk - mv._dark[i]) > 0.008 or out.has(c):
			mv._dark[i] = dk
			dk_out[c] = true
	mv._dark_changed = dk_out
	return out
