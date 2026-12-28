extends "res://scripts/rules/effect_script.gd"
## 믿음의 수호자(4레벨 — BG3 수치): 6칸 안 빈 칸에 수호자가 10턴 동안 선다. 둘레 2칸에 들어오거나 거기서 턴을 시작하는 적은 민첩 내성 — 광휘 20(성공 절반).
## 준 피해가 모두 합쳐 60이 되면 사라진다. 집중 없음.
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const POOL := 60
const REACH := 2


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var g := U.grid(ctx)
	var c: Node = ctx["self"]
	var at := U.aim_cell(ctx)
	if g.blocks_movement(at) or g.creature_at(at) != null:
		return {"ok": false, "reason": "빈 칸을 골라야 한다"}
	U.entity(ctx, "guardian", at)
	var id: int = ctx["instance"]["id"]
	var dc := U.dc(ctx)
	var left := [POOL, int(ctx["spell"]["duration"]["turns"])]
	var marks := {}
	var strike := func(w: Dictionary, o: Node) -> void:
		if left[0] <= 0 or o.dead or not o.is_hostile_to(c) or g.distance(at, g.cell_of(o)) > REACH:
			return
		var key := "%d:%d" % [o.get_instance_id(), w["turns"].round_number if w.get("turns") != null else 0]
		if marks.has(key):
			return
		marks[key] = true
		var n := 10 if Resolver.saving_throw(o, "dex", dc, {"source": c, "magic": true})["success"] else 20
		Resolver.apply_damage(o, [{"amount": n, "damage_type": "radiant"}], {"attacker": c})
		left[0] -= n
		if left[0] <= 0:
			U._sp().end_instance.call_deferred(id)
	var tick := func(_w: Dictionary, o: Node) -> void:
		if o == c:
			left[1] -= 1
			if left[1] <= 0:
				U._sp().end_instance.call_deferred(id)
	ctx["instance"]["auras"].append({"on_enter": strike, "on_turn_start": strike, "on_turn_end": tick})
	return {"ok": true}
