extends RefCounted
## 쏘는 이(ai.role "archer", 2026-12-28): 쏘고 남은 이동력으로 거리를 벌린다. 붙잡히지 않았을 때만 움직이고(기회 공격을 부르지 않는다),
##   다음 턴에도 누군가를 쏠 수 있는 칸(사거리·시야) 가운데 가장 가까운 적에게서 가장 먼 칸으로 간다. 높은 칸이 조금 낫다.
##   누구를 쏠지는 tactics.gd role_score, 처음 고지로 오르기는 _high_ground, 붙었을 때 이탈은 simple_ai._skirmish_back.

const Combat := preload("res://scripts/rules/combat.gd")
const ShootSpot := preload("res://scripts/ai/shoot_spot.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")

const ENOUGH := 7  # 이만큼 떨어지면 더 물러나지 않는다


static func keep_away(world: Dictionary, m: Node, danger: Dictionary) -> void:
	if Tactics.role_of(m, world) != "archer" or m.dead or int(m.turn.get("movement", 0)) <= 0 or Combat.is_threatened(world, m):
		return
	var grid: Node = world["grid"]
	var foes: Array = grid.creatures().filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and m.is_hostile_to(o))
	var here: Vector2i = grid.cell_of(m)
	var now := _gap(grid, foes, here)
	if foes.is_empty() or now >= ENOUGH:
		return
	var budget := int(m.turn["movement"])
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != m and not o.is_hostile_to(m))
	var rng: int = ShootSpot.reach_of(m)
	var best := here
	var best_score: float = float(now) + 0.5 * grid.height(here)
	var costs: Dictionary = grid.path_costs(m, allies, danger, budget)["g"]
	for n: Vector2i in costs:
		if grid.creature_at(n) != null or grid.blocks_movement(n) or Tactics.cell_danger(grid, n) > 0:
			continue
		var gap := _gap(grid, foes, n)
		var score: float = minf(gap, ENOUGH) + 0.5 * grid.height(n)
		if gap <= now or score <= best_score:
			continue
		if not foes.any(func(o: Node) -> bool: return grid.distance(n, grid.cell_of(o)) <= rng and grid.has_line_of_sight(n, grid.cell_of(o))):
			continue
		best = n
		best_score = score
	if best != here:
		Combat.move(world, m, best, {"penalty": danger})


static func _gap(grid: Node, foes: Array, at: Vector2i) -> int:
	var d := 99
	for o: Node in foes:
		d = mini(d, grid.distance(at, grid.cell_of(o)))
	return d
