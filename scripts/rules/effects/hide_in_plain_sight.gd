extends "res://scripts/rules/effect_script.gd"
## 눈앞에 숨기(레인저 10레벨, BG3): 행동, 횟수 제한 없음 — 전투 밖에서만, 긴 휴식까지. 투명(공격·주문으로 풀림 — [변형] 움직이면 풀림·은신 +10은 생략).
func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var w: Dictionary = ctx["world"]
	if w.get("turns") != null and w["turns"].in_combat:
		return {"ok": false, "reason": "전투 밖에서만"}
	c.apply_condition("invisible", -1, "hide_in_plain_sight", {"ends_on_attack": true})
	return {"ok": true}
