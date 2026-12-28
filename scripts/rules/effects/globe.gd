extends "res://scripts/rules/effect_script.gd"
## 무적의 구체(6레벨 — BG3 수치): 겨눈 칸 둘레 2칸, 집중 3턴. 안에 있는 생물은 누구든 피해를 받지 않는다. 나가면 곧바로 풀리고 들어오면 곧바로 걸린다.
const U := preload("res://scripts/rules/spell_util.gd")
const COND := "globe_warded"


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var g := U.grid(ctx)
	var cells: Array = U.circle(ctx, U.aim_cell(ctx), int(ctx["spell"]["area"]["radius_tiles"]))
	var fit := func(_w: Dictionary, o: Node) -> void:
		if o.dead or not g.has_creature(o):
			return
		var inside: bool = g.occupied_cells(o).any(func(q: Vector2i) -> bool: return q in cells)
		if inside and not o.has_condition(COND):
			U.add_condition(ctx, o, COND, -1)
		elif not inside and o.has_condition(COND) and o.condition_instance(COND).get("params", {}).get("instance") == ctx["instance"]["id"]:
			o.remove_condition(COND)
	for o: Node in g.creatures().duplicate():
		fit.call(ctx["world"], o)
	ctx["instance"]["auras"].append({"on_enter": fit, "on_turn_start": fit})
	return {"ok": true}
