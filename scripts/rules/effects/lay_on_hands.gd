extends "res://scripts/rules/effect_script.gd"
## 신성한 손길(팔라딘 1레벨, BG3): 행동, 옆 생물(자신 포함). 충전 1레벨 3회·4레벨 4회·10레벨 5회(긴 휴식).
## 기능 mode "heal"(기본, 충전 1) = 팔라딘 레벨 × 2 회복, mode "cure"(충전 2 — 기능 resource_amount) = 독·질병 모두 치료.
## 언데드·구조물에는 효과 없음(bg3.wiki Lay on Hands).
const Resolver := preload("res://scripts/rules/resolver.gd")


func is_implemented() -> bool:
	return true


static func _cure_list(t: Node) -> Array:
	var out: Array = []
	for e: Dictionary in t.conditions:
		var cid := str(e["id"])
		if not cid in out and (cid == "poisoned" or bool(RulesDB.get_entry("condition", cid).get("disease", false))):
			out.append(cid)
	return out


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var f: Dictionary = ctx.get("feature", {})
	var t: Variant = ctx.get("target")
	if not (t is Node):
		t = c
	if t.dead:
		return {"ok": false, "reason": "대상이 없다"}
	if t != c and ctx.get("world", {}).has("grid") and ctx["world"]["grid"].distance_between(c, t) > 1:
		return {"ok": false, "reason": "옆의 생물만"}
	if str(t.creature_type) in ["undead", "construct"]:
		return {"ok": false, "reason": "언데드·구조물에는 효과가 없다"}
	if str(f.get("mode", "heal")) == "cure":
		var ids := _cure_list(t)
		if ids.is_empty():
			return {"ok": false, "reason": "치료할 독·질병이 없다"}
		for cid: String in ids:
			t.remove_condition(cid)
		Dice.log_text("%s: 신성한 손길 치료 → %s (%s)" % [c.label(), t.label(), ", ".join(ids)])
		return {"ok": true, "cured": true}
	if t.hp >= t.hp_max:
		return {"ok": false, "reason": "회복할 것이 없다"}
	var n: int = Resolver.heal(t, 2 * c.feature_level("lay_on_hands"), c)
	Dice.log_text("%s: 신성한 손길 → %s %d 회복" % [c.label(), t.label(), n])
	return {"ok": true, "healed": n}
