extends "res://scripts/rules/effect_script.gd"
## Contagion(BG3): 근접 주문 공격. 맞으면 전염 중독(공격·능력 판정 불리) — 턴 끝마다 건강 내성(시전자 주문 DC),
## 3번 성공하면 낫고 3번 실패하면 고른 질병(opts.choice — 오물 열병·살 썩음·점액 파멸·발작·정신의 불·실명병)에 걸린다.
## 질병은 긴 휴식으로 낫지 않고 하급 회복·신성한 손길: 치료로 푼다. 상위 슬롯 효과 없음(bg3.wiki Contagion).
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")

const DISEASES := ["filth_fever", "flesh_rot", "slimy_doom", "seizure", "mindfire", "blinding_sickness"]


func is_implemented() -> bool:
	return true


func apply(ctx: Dictionary) -> Dictionary:
	var c: Node = ctx["self"]
	var grid: Node = ctx["world"]["grid"]
	var t: Node = grid.creature_at(ctx["aim"])
	if t == null or t == c:
		return {"ok": false, "reason": "대상이 없다"}
	if grid.distance_between(c, t) > 1:
		return {"ok": false, "reason": "옆의 생물만"}
	var choice := str(ctx["opts"].get("choice", "blinding_sickness"))
	if not choice in DISEASES:
		choice = "blinding_sickness"
	var atk := {"name": "Contagion", "bonus": Spellcasting.spell_attack_bonus(c), "kind": "melee", "weapon": false, "spell": "contagion", "damage": []}
	var r := Resolver.attack(c, t, atk, grid.attack_context(c, t))
	if not r["hit"]:
		return {"ok": true, "hit": false}
	t.apply_condition("contagion_poisoned", -1, c, {"repeat_save": {"ability": "con", "dc": Spellcasting.spell_dc(c), "count": 3,
		"on_count_fail": "disease_" + choice}})
	return {"ok": true, "hit": true}
