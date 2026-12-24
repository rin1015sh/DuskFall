extends RefCounted
## 사격 자리(2026-12-24): 상대 곁까지 걸어갈 길이 없을 때(절벽·무너진 길 건너), 멀리 쏠 수 있는 이는 쏠 수 있는 칸으로 옮긴다.
##   전에는 활을 든 적도 닿지 않는 상대 앞에서 그대로 서 있었다 — 사거리 밖 절벽 위에서 일방적으로 쏘는 꼼수가 됐고, 자동 전투는 끝나지 않았다.

const RANGE_CAP := 12  # 사거리 상한(18m)


## c가 멀리 쏠 수 있는 칸 수(없으면 0)
static func reach_of(c: Node) -> int:
	if not c.has_meta("monster"):
		return RANGE_CAP
	var best := 0
	for a: Dictionary in load("res://scripts/rules/monster_factory.gd").actions(c):
		var r: Variant = a.get("range_tiles", 1)
		var n := int(r[0]) if r is Array else int(r)
		if str(a.get("kind", "")) in ["ranged", "both"] or (a["type"] == "save" and n > 1):
			best = maxi(best, mini(n, RANGE_CAP))
	return best


## 걸어서 닿는 칸(reach) 가운데 target을 쏠 수 있는 칸들. 그런 칸이 없으면 가장 가까워지는 칸들(지금보다 가까울 때만).
static func goals(world: Dictionary, c: Node, target: Node, reach: Dictionary) -> Dictionary:
	var grid: Node = world["grid"]
	var rng := reach_of(c)
	var at: Vector2i = grid.cell_of(target)
	var out := {}
	if rng <= 1:
		return out
	var near := {}
	var best: int = grid.distance(grid.cell_of(c), at)
	for n: Vector2i in reach:
		if grid.blocks_movement(n) or grid.creature_at(n) != null:
			continue
		var d: int = grid.distance(n, at)
		if d <= rng and grid.has_line_of_sight(n, at):
			out[n] = true
		if d < best:
			best = d
			near = {n: true}
		elif d == best and not near.is_empty():
			near[n] = true
	return out if not out.is_empty() else near
