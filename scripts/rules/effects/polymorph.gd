extends "res://scripts/rules/effect_script.gd"
## 변신(4레벨 — BG3 수치, 2026-12-28): 지혜 내성에 실패한 생물을 집중하는 5턴 동안 해롭지 않은 작은 짐승(고양이)으로 바꾼다.
## 짐승 HP가 0이 되면 원래 모습과 원래 HP로 돌아온다(야생 형상과 같은 장치 — wild_shape.gd). 아군에게는 내성 없이.
const U := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const FORM := "cat"


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var t := U.target(ctx)
	var Shape: Variant = load("res://scripts/rules/effects/wild_shape.gd")
	if t == null or t == c or t.has_meta("beast_form") or int(t.get_meta("cells", 1)) > 1:
		return {"ok": false, "reason": "바꿀 수 없는 대상"}
	if t.is_hostile_to(c) and Resolver.saving_throw(t, "wis", U.dc(ctx), {"source": c})["success"]:
		c.break_concentration("버텨 냈다")
		return {"ok": true, "saved": true}
	Shape.shape_stats(t, FORM)
	U.add_condition(ctx, t, "polymorphed")
	t.set_meta("shape_by", ctx["instance"]["id"])  # 0 HP로 돌아오면 주문도 끝난다(wild_shape.revert)
	U.on_end(ctx, func() -> void:
		if is_instance_valid(t):
			t.remove_meta("shape_by")
			Shape.revert(t))
	return {"ok": true, "form": FORM}
