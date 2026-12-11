extends RefCounted
## 전투 이동의 걸음 사이 처리(combat.gd move에서 떼어 냄 2026-12-11).
## - 움직이면 피해(휘감김·우레 칼날)
## - 걸음 중 넘어지면 그 칸에서 멈춘다(감사 D-11 — BG3)
## - 숨은 채 움직이면 적 시야 원뿔에 '들어갈 때' 은신 판정(감사 D-12, 룰북 5단계 은신 판정 — 전투에서도). 발견되면 드러난다.

const Resolver := preload("res://scripts/rules/resolver.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")


## 움직이기 전에: 이동 피해 상태. 쓰러지면 false(움직이지 않는다).
static func before(c: Node) -> bool:
	for a in c.active_conditions():
		var md: Dictionary = a["def"].get("move_damage", {})
		if not md.is_empty():
			var mdice := str(a["instance"].get("params", {}).get("move_dice", md["dice"]))  # 우레 칼날: 건 쪽 레벨의 주사위
			Resolver.apply_damage(c, [{"amount": Dice.roll(mdice, str(a["def"]["name"]["ko"]))["total"], "damage_type": str(md["damage_type"])}],
				{"attacker": a["instance"].get("source")})  # 휘감김: 움직이면 피해
			if md.get("once", false):
				c.remove_condition(str(a["id"]))
	return not (c.dead or c.is_down())


## 걸음 처리 상태: 처음부터 넘어져 있었나, 이미 원뿔 안에 있던 관찰자(다시 굴리지 않음).
static func start(world: Dictionary, c: Node) -> Dictionary:
	var inside := {}
	if c.sneaking:
		for o: Node in _watchers(world, c):
			if Stealth.in_cone(world["grid"], o, c):
				inside[o] = true
	return {"prone": c.has_flag("ends_own_turn"), "inside": inside}


## 한 걸음 뒤. 멈출 까닭(없으면 "").
static func after(world: Dictionary, c: Node, st: Dictionary, budget_key: String) -> String:
	if not st["prone"] and c.has_flag("ends_own_turn"):
		c.turn[budget_key] = maxi(0, int(c.turn[budget_key]))
		return "넘어짐"
	if c.sneaking and _turn_based(world):
		for o: Node in _watchers(world, c):
			var now: bool = Stealth.in_cone(world["grid"], o, c)
			if now and not st["inside"].has(o) and Stealth.observe(world["grid"], o, c) == "alerted":
				c.sneaking = false  # 들켰다 — 숨기가 풀린다(이동은 계속)
				Dice.log_text("%s: 은신이 들켰다" % c.label())
				break
			if now:
				st["inside"][o] = true
			else:
				st["inside"].erase(o)
	return ""


static func _watchers(world: Dictionary, c: Node) -> Array:
	return world["grid"].creatures().filter(func(o: Node) -> bool: return o != c and o.is_hostile_to(c) and not o.dead)


## 턴제 전투 중(탐험은 exploration.gd가 틱마다 원뿔을 본다)
static func _turn_based(world: Dictionary) -> bool:
	return world.get("turns") != null and world["turns"].in_combat
