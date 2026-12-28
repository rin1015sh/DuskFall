extends "res://scripts/rules/effect_script.gd"
## 새 모습(변환술 10레벨 셰이프 체인저 — BG3): 주문 슬롯 없이 어치로 변신, 집중 5턴. 비행 12칸·고도 2, 부리 쪼기.
## 형태 HP가 0이 되거나 집중이 끊기면 원래 모습·원래 HP로(wild_shape.gd revert와 서로 끝낸다). 끝날 때 공중이면 떨어진다.

const U := preload("res://scripts/rules/spell_util.gd")
const Shape := preload("res://scripts/rules/effects/wild_shape.gd")
const FORM := "blue_jay"


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var again: bool = ctx.get("opts", {}).get("restore", false) and str(c.get_meta("beast_form", "")) == FORM  # 불러오기: 몸은 저장값 그대로
	if not again:
		Shape.revert(c)
		Shape.shape_stats(c, FORM)
		c.apply_condition("wild_shaped", -1, c)
	c.set_meta("shape_spell", ctx["instance"]["id"])
	U.add_condition(ctx, c, "flying")
	c.altitude = 2
	U.on_end(ctx, func() -> void:
		if not is_instance_valid(c):
			return
		c.remove_meta("shape_spell")
		Shape.revert(c)
		if not c.dead and not c.has_condition("flying"):
			c.altitude = 0
			preload("res://scripts/rules/physics.gd").fall(c, 2))
	return {"ok": true, "form": FORM}
