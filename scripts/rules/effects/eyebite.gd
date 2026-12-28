extends "res://scripts/rules/effect_script.gd"
## 깨무는 눈길(6레벨 — BG3 수치): 집중 10턴. 12칸 안 하나가 지혜 내성에 실패하면 고른 것에 걸린다 — 잠듦·공포·구역(중독). 집중하는 동안 행동으로 다시 쓴다(슬롯 없음).
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const EFFECT := {"asleep": "asleep", "panicked": "frightened", "sickened": "poisoned"}


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	return _glare(ctx)


func recast(ctx: Dictionary) -> Dictionary:
	return _glare(ctx)


func _glare(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t := U.target(ctx)
	if t == null or not t.is_hostile_to(c) or U.grid(ctx).distance_between(c, t) > 12:
		return {"ok": false, "reason": "12칸 안의 적을 골라야 한다"}
	var opts: Dictionary = load("res://scripts/rules/spell_variants.gd").with(c, str(ctx["spell"]["id"]), ctx.get("opts", {}))
	var id: String = EFFECT.get(str(opts.get("choice", "")), "asleep")
	if Resolver.saving_throw(t, "wis", U.dc(ctx), {"source": c, "against_conditions": [id]})["success"]:
		return {"ok": true, "saved": true}
	U.add_condition(ctx, t, id, 10)
	return {"ok": true, "condition": id}
