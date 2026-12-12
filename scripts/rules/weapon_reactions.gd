extends RefCounted
## 무기 액션 반응(actions.gd에서 떼어 냄 — 2026-12-12): 끈기.

const Actions := preload("res://scripts/rules/actions.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


## 끈기(무기 액션 반응, 횟수 제한 없음): 근접 무기 공격이 빗나가면 반응으로 근력 수정치(최소 1) 타격 피해.
## 상시 설정 options["wa_follow_through"](기본 켬). Combat._do_attack 뒤 빗나감에서 부른다.
static func follow_through(c: Node, t: Node, atk: Dictionary, res: Dictionary) -> void:
	if res.get("hit", true) or not res.get("valid", false) or t == null or t.dead or atk.get("kind", "") != "melee" or not atk.get("weapon", false):
		return
	if str(c.options.get("wa_follow_through", "on")) != "on" or not c.can_react():
		return
	var wid := str(atk.get("weapon_id", ""))
	if not "wa_follow_through" in Actions.weapon_actions_for(c) or Actions._wa_weapon(c, "wa_follow_through") != wid:
		return
	c.turn["reaction"] = int(c.turn.get("reaction", 1)) - 1
	res["follow_through"] = Resolver.apply_damage(t, [{"amount": maxi(1, c.ability_mod("str")), "damage_type": "bludgeoning"}], {"attacker": c})
	Dice.log_text("%s 끈기: 빗나갔지만 %d" % [c.label(), maxi(1, c.ability_mod("str"))])
	EventBus.on_weapon_action.emit({"creature": c, "key": "wa_follow_through", "target": t})  # 화면: 끈기 동작
