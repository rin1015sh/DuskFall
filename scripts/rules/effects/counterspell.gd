extends "res://scripts/rules/effect_script.gd"
## Counterspell(BG3): 반응. 12칸 안 시전하는 생물의 주문 — 그 주문 레벨(시전 슬롯)이 주문 방해 슬롯 이하면 자동으로 끊고,
## 더 높으면 시전 능력 판정 DC 10 + 주문 레벨. 높은 슬롯으로 올려 쓰면 그만큼 자동. 소마법도 끊긴다. 주문 방해는 끊을 수 없다(bg3.wiki).
## ReactionQueue가 on_spell_cast에서 반응 창을 열고 opts.cast_ctx로 넘긴다.
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var cast_ctx: Dictionary = ctx["opts"].get("cast_ctx", {})
	if cast_ctx.is_empty():
		return {"ok": false, "reason": "끊을 주문이 없다"}
	if str(cast_ctx.get("spell", "")) == "counterspell":
		return {"ok": false, "reason": "주문 방해는 끊을 수 없다"}
	var c: Node = ctx["self"]
	var lv := int(cast_ctx.get("slot", 0))
	var ok := lv <= int(ctx["slot"])
	if not ok:
		ok = Resolver.ability_check(c, Spellcasting.ability_for(c, "counterspell"), 10 + lv, {"visible": true})["success"]
	if ok:
		cast_ctx["countered"] = true
	return {"ok": true, "countered": ok}
