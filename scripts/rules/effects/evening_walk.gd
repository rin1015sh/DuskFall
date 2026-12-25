extends "res://scripts/rules/effect_script.gd"
## 저녁 걸음(낙인의 힘): 보너스 행동, 짧은 휴식 1회, 6칸 안의 밝지 않은 빈 칸으로 순간 이동.
const REACH := 6


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t: Variant = ctx.get("target")
	var grid: Node = ctx["world"]["grid"]
	if not (t is Vector2i) or not grid.in_bounds(t):
		return {"ok": false, "reason": "칸을 골라야 한다"}
	if grid.light_at(t) == grid.Light.BRIGHT:
		return {"ok": false, "reason": "그늘진 칸으로만"}
	if grid.distance(grid.cell_of(c), t) > REACH or grid.creature_at(t) != null or grid.blocks_movement(t) or not grid.has_line_of_sight(grid.cell_of(c), t):
		return {"ok": false, "reason": "%d칸 안 보이는 빈 칸" % REACH}
	grid.move_creature(c, t)
	load("res://scripts/rules/brand.gd").used(ctx["world"])
	return {"ok": true}
