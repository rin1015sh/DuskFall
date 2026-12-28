extends "res://scripts/rules/effect_script.gd"
## 지배(야수 지배·인간형 지배·이차원인 속박 — BG3 수치, 2026-12-28): 정해진 종류의 적이 지혜 내성에 실패하면 집중하는 10턴 동안 내 편으로 싸운다.
## 피해를 받을 때마다 다시 내성, 성공하면 풀린다. 누구를 고를 수 있는지는 주문 데이터 target_types.
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t := U.target(ctx)
	if t == null or not t.is_hostile_to(c) or not str(t.creature_type) in ctx["spell"].get("target_types", []):
		return {"ok": false, "reason": "지배할 수 없는 대상"}
	var dc := U.dc(ctx)
	if Resolver.saving_throw(t, "wis", dc, {"source": c, "against_conditions": ["charmed"]})["success"]:
		c.break_concentration("버텨 냈다")
		return {"ok": true, "saved": true}
	U.set_until_end(ctx, t, "team", c.team)
	U.add_condition(ctx, t, "dominated")
	var id: int = ctx["instance"]["id"]
	var cb := func(info: Dictionary) -> void:
		if info.get("target") == t and int(info.get("amount", 0)) > 0 and not t.dead and Resolver.saving_throw(t, "wis", dc, {"source": c})["success"]:
			U.finish(id, "지배에서 벗어났다")
	EventBus.on_damage_taken.connect(cb)
	U.on_end(ctx, func() -> void:
		if EventBus.on_damage_taken.is_connected(cb):
			EventBus.on_damage_taken.disconnect(cb))
	return {"ok": true, "controlled": true}
