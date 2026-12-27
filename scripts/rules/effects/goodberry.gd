extends "res://scripts/rules/effect_script.gd"
## 맛있는 열매(SRD 5.2.1 Goodberry, 레인저 1레벨): 맛있는 열매 10개를 시전자 소지품에 만든다.
## 열매는 아이템 데이터(goodberry: 보너스 행동으로 먹으면 HP 1, expires long_rest — 긴 휴식에 사라짐).

const Interact := preload("res://scripts/rules/interact.gd")
const COUNT := 10


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	if ctx.get("opts", {}).get("restore", false):
		return {"ok": true}  # 불러오기: 열매는 소지품에 저장돼 있다(부를 때마다 10개씩 늘던 것)
	var w: Dictionary = ctx.get("world", {})
	Interact.gain(w, "goodberry", COUNT, ctx["self"])
	Dice.log_text("%s: 맛있는 열매 %d개" % [ctx["self"].label(), COUNT])
	return {"ok": true}
