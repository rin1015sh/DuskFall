extends "res://scripts/rules/effect_script.gd"
## 탄력 구체(4레벨 — BG3 수치): 집중 3턴, 안팎으로 아무것도 통하지 않는 구체에 가둔다. 적은 민첩 내성으로 피하고, 아군은 그대로 감싼다.
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t := U.target(ctx)
	if t == null or t == c:
		return {"ok": false, "reason": "가둘 생물을 골라야 한다"}
	if t.is_hostile_to(c) and Resolver.saving_throw(t, "dex", U.dc(ctx), {"source": c})["success"]:
		c.break_concentration("빠져나갔다")
		return {"ok": true, "saved": true}
	U.add_condition(ctx, t, "force_sphere")
	return {"ok": true}
