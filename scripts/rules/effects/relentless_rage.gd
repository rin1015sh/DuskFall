extends "res://scripts/rules/effect_script.gd"
## 끈질긴 분노(바바리안 11레벨, BG3): 분노 중 0 HP가 되면 쓰러지는 대신 HP 1로 남는다. 짧은 휴식 1회(자원 relentless_rage).
## 내성 굴림 없음(bg3.wiki Relentless Rage).


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var info: Dictionary = ctx["res"]
	if info.get("prevented", false) or not c.has_condition("raging") or c.resource("relentless_rage") <= 0:
		return {"ok": false}
	if int(info.get("remainder", 0)) >= c.hp_max:
		return {"ok": false}  # 즉사
	c.spend_resource("relentless_rage")
	c.hp = 1
	info["prevented"] = true
	Dice.log_text("%s 끈질긴 분노: HP 1" % c.label())
	return {"ok": true}
