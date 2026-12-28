extends RefCounted
## 전설적 행동(2026-12-24 — SRD 5.2.1 Legendary Actions를 BG3 명예 모드처럼 우두머리에게): 다른 이의 턴이 끝난 직후 우두머리가 한 수 더 둔다.
##   왜: 혼자인 우두머리는 네 사람의 턴 사이에 한 번만 움직여 두어 라운드 만에 잡혔다(사람 모형 승률 100%, 남은 HP 80~100%).
##   몬스터 데이터 "legendary": {"count": 라운드마다 최대, "actions": [행동 id — 앞에서부터 쓸 수 있는 것], "move": 닿는 적이 없으면 속도 절반만큼 다가선다,
##   "moves": [내성 행동 정의 — 본 턴에는 쓰지 않는다. 라운드마다 하나씩 먼저 쓴다]}. 실제 횟수 = min(count, 난이도 legendary).
##   한 턴에 한 번, 행동·반응을 쓰지 않는다. 행동 불능이면 못 쓴다. 재충전 행동은 쓰지 않는다(본 턴의 몫).

const Difficulty := preload("res://scripts/rules/difficulty.gd")


static func left(world: Dictionary, m: Node) -> int:
	var l: Dictionary = m.get_meta("monster", {}).get("legendary", {}) if m.has_meta("monster") else {}
	if l.is_empty() or m.team != "enemy":
		return 0
	var used: Dictionary = m.get_meta("legendary_used", {})
	var n := int(used.get("n", 0)) if int(used.get("round", -1)) == int(world["turns"].round_number) else 0
	return maxi(0, mini(int(l["count"]), int(Difficulty.of(world)["legendary"])) - n)


## c의 턴이 끝났다(TurnManager.end_turn). 우두머리가 두면 그 결과, 아니면 {}
static func after_turn(world: Dictionary, c: Node) -> Dictionary:
	for m: Node in world["turns"].order:
		if m == c or m.dead or m.is_down() or not m.is_hostile_to(c) or m.is_incapacitated() or m.has_flag("cannot_act") or left(world, m) <= 0:
			continue
		var r := _act(world, m)
		if r.get("ok", false):
			var rn := int(world["turns"].round_number)
			var used: Dictionary = m.get_meta("legendary_used", {})
			m.set_meta("legendary_used", {"round": rn, "n": (int(used["n"]) if int(used.get("round", -1)) == rn else 0) + 1})
			return r
	return {}


static func _act(world: Dictionary, m: Node) -> Dictionary:
	var MF := load("res://scripts/rules/monster_factory.gd")
	var Combat := load("res://scripts/rules/combat.gd")
	var CombatMonster := load("res://scripts/rules/combat_monster.gd")
	var foe: Node = load("res://scripts/ai/tactics.gd").pick_target(world, m)
	if foe == null:
		return {}
	for mv: Dictionary in m.get_meta("monster")["legendary"].get("moves", []):  # 내성 한 수(위압·날갯짓·벌레 떼): 라운드마다 한 번
		var key := "leg_" + str(mv["id"])
		if int(m.cooldowns.get(key, 0)) > 0 or not load("res://scripts/ai/simple_ai.gd")._area_ok(world, m, mv, foe):
			continue
		var held: Array = mv.get("fail", []).filter(func(e: Dictionary) -> bool: return e["type"] == "apply_condition")
		if not held.is_empty() and held.all(func(e: Dictionary) -> bool: return foe.has_condition(str(e["id"]))):
			continue
		var rs: Dictionary = CombatMonster._monster_save_action(world, m, mv, foe)
		if rs.get("ok", false):
			m.cooldowns[key] = 1
			Dice.log_text("%s — 전설적 행동(%s)" % [m.label(), mv["name"]["ko"]])
			return rs
	for id: String in m.get_meta("monster")["legendary"]["actions"]:
		var a: Dictionary = MF.action(m, id)
		if a.is_empty() or a.has("recharge") or a["type"] != "attack":
			continue
		var targets: Array = [foe]  # 고른 상대가 닿지 않으면 닿는 다른 적
		for o: Node in world["grid"].creatures():
			if o != foe and not o.dead and not o.is_down() and m.is_hostile_to(o):
				targets.append(o)
		for t: Node in targets:
			var atk: Dictionary = MF.to_attack(a, "ranged" if str(a.get("kind", "melee")) == "ranged" else "melee")
			if Combat.attack_context(world, m, t, atk).has("invalid"):
				continue
			atk["name"] = "전설적 행동(%s)" % atk["name"]
			var r: Dictionary = Combat._do_attack(world, m, t, atk)
			if r.get("ok", false):
				CombatMonster._monster_on_hit(world, m, t, a, r)
				return r
	if m.get_meta("monster")["legendary"].get("move", false) and m.speed() > 0:
		# 닿는 적이 없으면 절반만큼 움직인다(BG3 명예 모드 우두머리 — 멀리서 쏘기만 하는 싸움을 막는다)
		var had := int(m.turn.get("movement", 0))
		m.turn["movement"] = maxi(1, m.speed() / 2)
		var moved: bool = load("res://scripts/ai/simple_ai.gd")._approach(world, m, foe)
		m.turn["movement"] = had
		if moved:
			Dice.log_text("%s — 전설적 행동(다가선다)" % m.label())
			return {"ok": true, "moved": true}
	return {}
