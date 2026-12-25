extends "res://scripts/rules/effect_script.gd"
## Magic Missile(SRD): 자동 명중 다트 3개(슬롯 1레벨 위마다 +1), 다트마다 1d4+1 역장.
## opts.targets에 대상을 나눠 준다(같은 생물 여러 번 가능). 없으면 조준 칸의 생물에게 모두.
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var grid: Node = ctx["world"]["grid"]
	var darts := 3 + maxi(int(ctx["slot"]) - 1, 0) + (1 if ctx["self"].has_cap("extra_dart") else 0)  # 다트 하나 더(장비)
	var targets: Array = ctx["opts"].get("targets", [])
	if targets.is_empty():
		var t: Node = grid.creature_at(ctx["aim"])
		if t == null:
			return {"ok": false, "reason": "대상이 없다"}
		targets = [t]
	var rq: Node = EventBus.reaction_queue
	var blocked := {}  # 방패(BG3): 맞는 생물마다 한 번 묻고, 쓰면 그 생물에게 가는 다트가 모두 막힌다
	for t: Node in targets:
		if not blocked.has(t) and rq != null and is_instance_valid(rq) and t != ctx["self"]:
			blocked[t] = rq.blocks_darts(t, ctx["self"], str(ctx["spell"].get("id", "magic_missile")))
	for i in darts:
		var t: Node = targets[i % targets.size()]
		if t.dead or blocked.get(t, false):
			continue
		Resolver.apply_damage(t, [{"amount": Dice.roll("1d4+1", "Magic Missile")["total"], "damage_type": "force"}],
			{"attacker": ctx["self"]})
	return {"ok": true, "darts": darts}
