extends "res://scripts/rules/effect_script.gd"
## 호박 시선(낙인의 힘): 보너스 행동, 긴 휴식 1회, 12칸 안 적 지혜 내성 — 실패하면 다음 한 턴을 빼앗긴다(기절 1턴).
const Resolver := preload("res://scripts/rules/resolver.gd")
const REACH := 12


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t: Variant = ctx.get("target")
	var grid: Node = ctx["world"]["grid"]
	if not (t is Node) or t.dead or not t.is_hostile_to(c):
		return {"ok": false, "reason": "적을 골라야 한다"}
	if grid.distance_between(c, t) > REACH or not grid.can_see(c, t):
		return {"ok": false, "reason": "%d칸 안 보이는 적" % REACH}
	var m: int = maxi(c.ability_mod("int"), maxi(c.ability_mod("wis"), c.ability_mod("cha")))
	load("res://scripts/rules/brand.gd").used(ctx["world"])
	if Resolver.saving_throw(t, "wis", 8 + c.proficiency_bonus + m, {"source": c})["success"]:
		return {"ok": true, "applied": false}
	t.apply_condition("stunned", 1, c)
	return {"ok": true, "applied": true}
