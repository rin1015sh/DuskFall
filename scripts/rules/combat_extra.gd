extends RefCounted
## 기회 공격 보조(위협하는 적·장대 무기 진입·휘는 화살)와 공격 뒤 클래스 기능(호드 브레이커·짐승 동료).
## combat.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Combat.

const POLEARMS := ["glaive", "halberd", "pike", "quarterstaff", "spear"]
const Combat := preload("res://scripts/rules/combat.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")


## 야생 변신 중 공격: 짐승의 첫 근접 공격(명중 보너스·피해·맞으면 효과는 몬스터 데이터 그대로).
static func _beast_attack(world: Dictionary, attacker: Node, target: Node) -> Dictionary:
	var m := RulesDB.get_entry("monster", str(attacker.get_meta("beast_form")))
	var a: Dictionary = {}
	for x: Dictionary in m.get("actions", []):
		if x.get("type", "") == "attack":
			a = x
			break
	if a.is_empty():
		return Combat._fail("짐승 공격이 없다")
	var batk: Dictionary = preload("res://scripts/rules/monster_factory.gd").to_attack(a, "melee")
	var wsf: Dictionary = attacker.feature_data.get("wild_shape", {})
	var bonus_die := ""
	for k: String in wsf.get("form_bonus_dice", {}):
		if attacker.feature_level("wild_shape") >= int(k):
			bonus_die = str(wsf["form_bonus_dice"][k]) if bonus_die == "" or int(k) >= 8 else bonus_die
	if bonus_die != "":
		batk["damage"] = batk["damage"] + [{"dice": bonus_die, "damage_type": batk["damage"][0]["damage_type"]}]  # 형태 피해 증가(BG3 — 4레벨 1d6, 8레벨 1d8)
	if attacker.has_cap("primal_strike"):
		batk["magical"] = true  # 원초의 일격(달 회합): 짐승 공격은 마법 공격
	var res := Combat._do_attack(world, attacker, target, batk)
	if not res.get("ok", true):
		return res
	attacker.turn["attacks_left"] -= 1
	attacker.turn["attacks_made"] = int(attacker.turn.get("attacks_made", 0)) + 1
	CombatMonster._monster_on_hit(world, attacker, target, a, res)
	if world.get("turns") != null:
		world["turns"].notify_hostile_action(attacker)
	return res


## 무리 파괴자(능력 태그 horde_breaker): 턴당 1회 무기 공격 뒤, 원래 대상 1칸 안의 다른 적(이번 턴에 공격하지 않은)에게
## 같은 무기로 공격 하나 더 — 자동(사용자 결정: 단순화). 공격 횟수·행동을 쓰지 않는다.
static func _horde_breaker(world: Dictionary, attacker: Node, target: Node, wid: String, opts: Dictionary) -> void:
	if not attacker.has_cap("horde_breaker") or attacker.turn.get("horde_used", false) or attacker.dead:
		return
	var grid: Node = world["grid"]
	var attacked: Array = attacker.turn.get("attacked", [])
	attacked.append(target)
	attacker.turn["attacked"] = attacked
	var reach := Combat.reach_of(attacker) if not Combat.is_ranged_weapon(Combat.weapon_data(wid)) else 99
	for o: Node in grid.creatures():
		if o == target or o.dead or not attacker.is_hostile_to(o) or o in attacked:
			continue
		if grid.distance_between(o, target) <= 1 and grid.distance_between(attacker, o) <= reach and grid.can_see(attacker, o):
			attacker.turn["horde_used"] = true
			var o2 := opts.duplicate()
			o2["horde_breaker"] = true
			o2["weapon"] = wid
			attacker.turn["attacks_left"] = int(attacker.turn.get("attacks_left", 0)) + 1  # 추가 공격은 남은 공격을 쓰지 않는다
			Dice.log_text("%s 무리 파괴자" % attacker.label())
			Combat.attack(world, attacker, o, o2)
			return


## 공격 뒤 기능: 교활한 일격(급소 공격이 정해 둔 효과).
static func _after_attack_features(world: Dictionary, attacker: Node, target: Node, res: Dictionary) -> void:
	var Features := preload("res://scripts/rules/features.gd")
	for k: String in ["cunning_strike", "cunning_strike_2"]:  # 향상된 교활한 일격(로그 11레벨): 효과 둘
		if str(res.get(k, "")) != "":
			Features.run("cunning_strike", {"world": world, "self": attacker, "target": target, "res": res,
				"opts": {"option": res[k]}})


## cur → nxt 걸음에서 도달을 벗어나는 적(볼 수 있고, 반응이 있고, 근접 세트를 든 적).
static func _provokers(world: Dictionary, mover: Node, cur: Vector2i, nxt: Vector2i) -> Array:
	var grid: Node = world["grid"]
	var out: Array = []
	var sz: int = grid.size_of(mover)
	for e: Node in grid.creatures():
		if e == mover or e.dead or not e.is_hostile_to(mover) or not e.can_react():
			continue
		if e.has_meta("no_opportunity_until"):
			continue
		if mover.has_cap("no_oa_from_melee_target") and e in mover.turn.get("melee_targets", []):
			continue  # 날랜 발: 이번 턴 근접 공격한 대상은 기회 공격 못 함
		if e.has_meta("monster"):
			if preload("res://scripts/rules/monster_factory.gd").melee_reach(e) <= 0:
				continue
		elif e.active_set != "melee" or Combat.is_ranged_weapon(Combat.weapon_data(e.weapon("main"))):
			continue  # 원거리 무기를 든 생물은 기회 공격 불가(3단계)
		var reach := Combat.reach_of(e)
		var before := _dist_cells(grid, grid.occupied_cells(e), grid.footprint(cur, sz))
		var after := _dist_cells(grid, grid.occupied_cells(e), grid.footprint(nxt, sz))
		if before <= reach and after > reach and grid.can_see(e, mover):
			out.append(e)
	return out


static func _dist_cells(grid: Node, a: Array, b: Array) -> int:
	var best := 1 << 30
	for x: Vector2i in a:
		for y: Vector2i in b:
			best = mini(best, grid.distance(x, y))
	return best


## 휘는 화살(능력 태그 curving_shot, 설정 켬): 원거리 무기 공격이 빗나가면 보너스 행동으로 원래 대상에 가장 가까운 다른 적을 같은 공격으로.
static func _curving_shot(world: Dictionary, attacker: Node, target: Node, atk: Dictionary, res: Dictionary) -> void:
	if res.get("hit", true) or not res.get("valid", false) or atk.get("curved", false) or str(atk.get("kind", "")) != "ranged" or not atk.get("weapon", false):
		return
	if not attacker.has_cap("curving_shot") or str(attacker.options.get("curving_shot", "on")) != "on" or not Combat.can_spend(attacker, "bonus"):
		return
	var grid: Node = world["grid"]
	var best: Node = null
	for o: Node in grid.creatures():
		if o != target and o != attacker and not o.dead and attacker.is_hostile_to(o) \
				and (best == null or grid.distance_between(o, target) < grid.distance_between(best, target)):
			best = o
	if best == null:
		return
	Combat.spend(attacker, "bonus")
	var atk2 := atk.duplicate(true)
	atk2["curved"] = true
	atk2["name"] = "휘는 화살(%s)" % atk.get("name", "")
	res["curving"] = Combat._do_attack(world, attacker, best, atk2)


## 장병기 달인(능력 태그 polearm_enter_oa): 장병기를 쥔 적의 도달 밖에서 안으로 들어오면 그 적이 반응으로 기회 공격(반응 id = 재주 기능).
static func _polearm_enter_oa(world: Dictionary, mover: Node, prev: Vector2i, now: Vector2i) -> void:
	var grid: Node = world["grid"]
	var sz: int = grid.size_of(mover)
	for e: Node in grid.creatures():
		if e == mover or e.dead or not e.is_hostile_to(mover) or not e.can_react() or not e.has_cap("polearm_enter_oa"):
			continue
		if e.active_set != "melee" or not str(e.weapon("main")) in POLEARMS:
			continue
		var reach := Combat.reach_of(e)
		var before := _dist_cells(grid, grid.occupied_cells(e), grid.footprint(prev, sz))
		var after := _dist_cells(grid, grid.occupied_cells(e), grid.footprint(now, sz))
		if before > reach and after <= reach and grid.can_see(e, mover):
			load("res://scripts/rules/features.gd").offer_reaction(e, "polearm_master", {"target": mover},
				func() -> void: Combat.opportunity_attack(world, e, mover))
		if mover.dead or mover.is_down():
			return


static func _opportunity_attacks(world: Dictionary, mover: Node, cur: Vector2i, nxt: Vector2i) -> void:
	var rq: Variant = world.get("reactions")
	var provokers := _provokers(world, mover, cur, nxt)
	# 반응 창이 여럿 열리면 이니셔티브 순으로 하나씩(8단계 우선순위 규칙 4).
	provokers.sort_custom(func(a: Node, b: Node) -> bool: return a.initiative > b.initiative)
	for e in provokers:
		if mover.dead or mover.is_down():
			return
		if rq != null:
			rq.offer(e, "opportunity_attack", {"target": mover},
				func() -> void: Combat.opportunity_attack(world, e, mover))
		elif e.reaction_setting("opportunity_attack") != "off":
			Combat.opportunity_attack(world, e, mover)


# ======================================================================
# 공통 행동
# ======================================================================
