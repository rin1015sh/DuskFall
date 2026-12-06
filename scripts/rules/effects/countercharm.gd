extends "res://scripts/rules/effect_script.gd"
## 대항 매혹(바드 6레벨, BG3): 행동. 나와 range_tiles(6칸 = 9m) 안 아군에게 상태 countercharm(turns 3턴 — 매혹·공포 내성 유리).
func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var f: Dictionary = ctx.get("feature", {})
	var grid: Node = ctx["world"]["grid"]
	var n := 0
	for o: Node in grid.creatures():
		if o.dead or o.is_hostile_to(c) or (o != c and grid.distance_between(c, o) > int(f.get("range_tiles", 6))):
			continue
		o.apply_condition("countercharm", int(f.get("turns", 3)), c)
		n += 1
	return {"ok": true, "count": n}
