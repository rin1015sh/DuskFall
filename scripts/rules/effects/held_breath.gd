extends "res://scripts/rules/effect_script.gd"
## 멈춘 숨(낙인의 힘): 0 HP가 되었지만 즉사가 아니면 HP 1로 버틴다. 긴 휴식 1회. 종족의 끈질긴 인내가 먼저 막았으면 쓰지 않는다.


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var info: Dictionary = ctx["res"]
	if info.get("prevented", false) or c.resource("held_breath") <= 0 or int(info.get("remainder", 0)) >= c.hp_max:
		return {"ok": false}
	c.spend_resource("held_breath")
	c.hp = 1
	info["prevented"] = true
	Dice.log_text("%s 멈춘 숨: HP 1" % c.label())
	c.set_meta("brand_pending", int(c.get_meta("brand_pending", 0)) + 1)  # 판정 훅은 세계를 모른다 — brand.gd sync가 센다
	return {"ok": true}
