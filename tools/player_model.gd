extends RefCounted
## 사람처럼 두는 파티 모형(2026-12-24 — 밸런스 측정 전용, 게임에서는 쓰지 않는다).
## 왜: 옛 측정은 파티도 단순 AI라 '사람이 두면 얼마나 쉬운가'를 알 수 없었다. 이 모형은 사람이 늘 하는 것만 한다:
##   1. 집중 공격 — 위협이 크고 곧 쓰러질 적부터(피해 하나하나의 값 = 줄인 위협)
##   2. 수마다 기대값을 견줌 — 무기·소마법·슬롯 주문(범위는 맞는 적의 합, 아군이 맞으면 크게 깎음)·행동 불능 거는 주문
##   3. 첫 라운드에 축복 같은 강화, 다치면 물약, 쓰러진 아군은 회복 주문·돕기
##   4. 원거리·시전자는 쏜 뒤 적에게서 물러남(기회 공격을 맞지 않을 때만)
## 못 하는 것(그래서 잘하는 사람보다는 약하다): 숨어서 먼저 치기, 두루마리·폭탄, 대화로 푼 뒤 자리 잡기, 맵 레버.

const Boss := preload("res://scripts/rules/boss.gd")
const AI := preload("res://scripts/ai/simple_ai.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")
const SpellRoles := preload("res://scripts/ai/spell_roles.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Features := preload("res://scripts/rules/features.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const POTIONS := ["potion_of_superior_healing", "potion_of_greater_healing", "potion_of_healing"]
const SOFT := ["frightened", "restrained", "blinded", "poisoned", "prone", "slowed", "baned", "outlined"]


## 적 하나의 한 턴 위협(대략의 기대 피해)
static func threat(f: Node) -> float:
	var best := 0.0
	for a: Dictionary in MF.actions(f):
		var avg := 0.0
		for p: Variant in (a.get("damage", []) if a.get("damage", []) is Array else []):
			if p is Dictionary:
				avg += float(DiceExpr.stats(str(p.get("dice", "0"))).get("avg", 0.0))
		best = maxf(best, avg * (1.0 if a.get("type", "") == "save" else float(f.attacks_per_action)))
	if not f.spells.is_empty():
		best = maxf(best, 6.0 + 2.0 * f.proficiency_bonus)
	return maxf(best, 3.0) * (0.2 if f.has_flag("cannot_act") else 1.0)


## 피해 dmg의 값: 위협 × 깎은 몫, 쓰러뜨리면 더(집중 공격이 여기서 나온다)
static func worth(f: Node, dmg: float) -> float:
	var part := minf(dmg / maxf(1.0, f.hp), 1.0)
	if f.has_condition("boss_ward"):
		part *= 0.45  # 수호막: 부하부터(사람은 화면 글을 읽는다)
	elif f.has_meta("summon_ward"):
		part *= 1.6
	return threat(f) * (part + (0.6 if part >= 1.0 else 0.0)) * (1.25 if not f.concentration.is_empty() else 1.0)


static func _disable_value(effects: Array, f: Node) -> float:
	var v := 0.0
	for e: Dictionary in effects:
		if str(e.get("type", "")) != "apply_condition":
			continue
		var id := str(e.get("id", ""))
		if f.has_condition(id) or id in f.condition_immunities:
			continue
		var def := RulesDB.get_entry("condition", id)
		var hard: bool = def.get("flags", {}).get("cannot_act", false) or "incapacitated" in def.get("also_applies", []) \
			or id in ["paralyzed", "stunned", "asleep", "hypnotized", "banished", "petrified", "incapacitated"]
		v = maxf(v, 2.0 if hard else (0.4 if id in SOFT else 0.0))
	return v * threat(f)


static func take_turn(world: Dictionary, c: Node) -> void:
	if c.dead or c.is_down() or c.has_flag("cannot_act"):
		return
	if c.has_condition("maddened"):
		AI.take_turn(world, c)
		return
	if c.has_condition("restrained") and c.condition_instance("restrained").get("params", {}).has("escape_dc"):
		Combat.escape(world, c)
	if c.has_condition("prone"):
		Combat.stand_up(c)
	load("res://scripts/rules/name_theft.gd").ai_call(world, c)
	_save_allies(world, c)
	_features(world, c)
	_potion(world, c)
	_buff(world, c)
	Tactics.pre_turn(world, c)
	var guard := 0
	while guard < 8 and not c.dead and not c.is_down():
		guard += 1
		if int(c.turn.get("action", 0)) <= 0 and int(c.turn.get("attacks_left", 0)) <= 0:
			break
		if AI._foes(world, c).is_empty():
			return
		if not _best_move(world, c):
			break
	_bonus(world, c)
	if not c.dead and not c.is_down():
		if not Boss.step_out(world, c):  # 붉은 칸에서 비킨다(사람이면 당연히)
			_step_back(world, c)
		AI._use_when(world, c, "end_of_turn", null)


static func _save_allies(world: Dictionary, c: Node) -> void:
	var grid: Node = world["grid"]
	for ally: Node in AI._allies(world, c):
		if not ally.is_down():
			continue
		for sid: String in SpellRoles.known(c, "heal"):
			if Spellcasting.can_cast(world, c, sid, grid.cell_of(ally)) == "":
				Spellcasting.cast(world, c, sid, grid.cell_of(ally))
				break
		if ally.is_down() and int(c.turn.get("action", 0)) > 0 and grid.distance_between(c, ally) <= 1 + int(c.turn.get("movement", 0)):
			if grid.distance_between(c, ally) > 1:
				AI._approach(world, c, ally)
			if grid.distance_between(c, ally) <= 1:
				Combat.help(world, c, ally)


static func _features(world: Dictionary, c: Node) -> void:
	for fid: String in c.feature_data.keys():
		var when := str(c.feature_data[fid].get("ai", {}).get("when", ""))
		var res := str(c.feature_data[fid].get("resource", ""))
		if when in ["", "never"] or (res != "" and c.resource(res) <= 0):
			continue
		if (when == "hp_below_half" and c.hp <= c.hp_max / 2) or (when == "foes_2plus" and AI._foes(world, c).size() >= 2):
			Features.use(world, c, fid)
		elif when == "ally_buff":
			for ally: Node in AI._allies(world, c):
				if not ally.is_down() and Features.use(world, c, fid, ally).get("ok", false):
					break


static func _potion(world: Dictionary, c: Node) -> void:
	if int(c.turn.get("bonus", 0)) <= 0 or c.hp * 100 > c.hp_max * 45:
		return
	for item: String in POTIONS:
		if Interact.count(world, item, c) > 0:
			if Combat.drink_potion(c, RulesDB.get_entry("item", item).get("effects", []), null, world).get("ok", false):
				Interact.take(world, item, 1, c)
			return


## 첫 두 라운드: 집중이 비었고 적의 위협이 크면 축복(데이터 ai.role buff)
static func _buff(world: Dictionary, c: Node) -> void:
	if int(c.turn.get("action", 0)) <= 0 or int(world["turns"].round_number) > 2 or not c.concentration.is_empty():
		return
	var foes := AI._foes(world, c)
	var hp := 0
	for f: Node in foes:
		hp += f.hp
	if hp < 20 * c.level:
		return
	var grid: Node = world["grid"]
	for sid: String in SpellRoles.known(c, "buff"):
		var sp := RulesDB.get_entry("spell", sid)
		var near: Array = (AI._allies(world, c) + [c]).filter(func(o: Node) -> bool:
			return not o.is_down() and grid.distance_between(c, o) <= Spellcasting.range_tiles(sp))
		near = near.slice(0, maxi(1, int(sp.get("targets_max", 1))))
		if near.size() >= 2 and Spellcasting.can_cast(world, c, sid, grid.cell_of(near[0])) == "":
			Spellcasting.cast(world, c, sid, grid.cell_of(near[0]), {"targets": near})
			return


## 가장 값진 수 하나를 둔다. 둘 것이 없으면 다가간다. 아무것도 못 하면 false.
static func _best_move(world: Dictionary, c: Node) -> bool:
	var grid: Node = world["grid"]
	var foes := AI._foes(world, c)
	var best := {"v": 0.0}
	var full: bool = int(c.turn.get("attacks_left", 0)) <= 0
	# 무기: 지금 묶음 둘 다(근접은 걸어가서 닿는 적도 — 걷는 값만큼 깎음)
	var was: String = c.active_set
	var n_atk := float(c.attacks_per_action if full else c.turn.get("attacks_left", 1))
	for set_id: String in ["melee", "ranged"]:
		if str(c.weapon_sets.get(set_id, {}).get("main", "")) == "" and set_id == "ranged":
			continue
		if c.active_set != set_id:
			Combat.switch_weapon_set(c)
		for f: Node in foes:
			var d: int = grid.distance_between(c, f)
			var walk := 0
			if set_id == "melee" and d > Combat.reach_of(c):
				walk = d - Combat.reach_of(c)
				if walk > int(c.turn.get("movement", 0)):
					continue
			var ch := 0.6
			var avg := 0.0
			var p := Combat.preview_attack(world, c, f)
			if p.get("valid", false):
				ch = float(p.get("hit_chance", 0.0))
				avg = float(p.get("damage", {}).get("avg", 0.0))
			elif walk == 0:
				continue
			else:
				avg = float(DiceExpr.stats("1d8").get("avg", 4.5)) + 3.0
			var v := worth(f, ch * avg * n_atk) - 0.15 * walk
			if walk > 0 and not Tactics.pinned_by(world, c).is_empty():
				v -= 3.0
			if v > float(best["v"]):
				best = {"v": v, "kind": "weapon", "set": set_id, "foe": f, "walk": walk}
	if c.active_set != was:
		Combat.switch_weapon_set(c)
	if full and int(c.turn.get("action", 0)) > 0 and not c.has_flag("no_spellcasting"):
		_spell_options(world, c, foes, best)
	match str(best.get("kind", "")):
		"spell":
			return Spellcasting.cast(world, c, best["spell"], best["cell"], best["opts"]).get("ok", false)
		"weapon":
			var foe: Node = best["foe"]
			if c.active_set != best["set"]:
				Combat.switch_weapon_set(c)
			if int(best["walk"]) > 0:
				if not AI._approach(world, c, foe):
					return _ranged_fallback(world, c)
				if c.dead or c.is_down():
					return false
				if grid.distance_between(c, foe) > Combat.reach_of(c):
					return true
			if best["set"] == "melee":
				AI._use_when(world, c, "before_attack", foe)
			AI.decide_toggles(world, c, foe)
			if best["set"] == "melee" and _smite(world, c, foe):
				return true
			if AI.try_weapon_action(world, c, foe):
				return true
			return Combat.attack(world, c, foe).get("ok", false)
	var near := AI._nearest_foe(world, c)
	return near != null and AI._approach(world, c, near)


## 강타 주문(script smite_attack — 근접 공격 하나를 대신한다): 곧 쓰러질 적에게는 아끼고, 튼튼한 적에게는 높은 슬롯부터(2026-12-25)
static func _smite(world: Dictionary, c: Node, foe: Node) -> bool:
	if foe.hp <= 8:
		return false
	var known: Array = Array(c.spells).filter(func(id: String) -> bool: return str(RulesDB.get_entry("spell", id).get("script", "")) == "smite_attack")
	known.sort_custom(func(a: String, b: String) -> bool: return a == "divine_smite" and b != a)  # 집중이 없는 것부터
	for sid: String in known:
		var sp := RulesDB.get_entry("spell", sid)
		if (bool(sp.get("concentration", false)) and not c.concentration.is_empty()):
			continue
		for lv: int in range(5, int(sp["level"]) - 1, -1):
			var opts := {"slot": lv}
			if (lv > int(sp["level"]) and foe.hp < 9 * lv) or Spellcasting.can_cast(world, c, sid, world["grid"].cell_of(foe), opts) != "":
				continue
			return Spellcasting.cast(world, c, sid, world["grid"].cell_of(foe), opts).get("ok", false)
	return false


static func _ranged_fallback(world: Dictionary, c: Node) -> bool:
	if str(c.weapon_sets.get("ranged", {}).get("main", "")) == "":
		return false
	if c.active_set != "ranged":
		Combat.switch_weapon_set(c)
	for f: Node in AI._foes(world, c):
		if Combat.preview_attack(world, c, f).get("valid", false):
			return Combat.attack(world, c, f).get("ok", false)
	return false


static func _spell_options(world: Dictionary, c: Node, foes: Array, best: Dictionary) -> void:
	var grid: Node = world["grid"]
	var total := 0.0
	for f: Node in foes:
		total += threat(f)
	for sid: String in c.spells:
		var sp := RulesDB.get_entry("spell", sid)
		var role := SpellRoles.role_of(sp)
		if not role in ["attack_cantrip", "area", "single", "aura"] or str(sp.get("game_status", "included")) != "included" \
				or str(sp.get("cast", {}).get("cost", "action")) != "action" or AI._breaks_concentration(c, sp):
			continue
		var lv := int(sp.get("level", 0))
		# 슬롯 값: 위협이 작은 싸움에서는 아낀다
		var price := 0.0 if lv == 0 else 1.2 * lv * clampf(12.0 * c.level / maxf(total * 4.0, 1.0), 0.3, 2.0)
		var aims: Array = foes.map(func(f: Node) -> Vector2i: return grid.cell_of(f))
		if role in ["area", "aura"] and str(sp.get("range", {}).get("type", "")) == "self":
			aims = grid.DIRS_8.map(func(d: Vector2i) -> Vector2i: return grid.cell_of(c) + d)
		elif role == "area":  # 적 자리와 그 둘레(아군을 피해 비껴 놓기)
			for f: Node in foes:
				for d: Vector2i in [Vector2i(2, 0), Vector2i(-2, 0), Vector2i(0, 2), Vector2i(0, -2)]:
					aims.append(grid.cell_of(f) + d)
		for i in aims.size():
			var cell: Vector2i = aims[i]
			if not grid.in_bounds(cell):
				continue
			var opts := {"targets": [foes[i]]} if role in ["attack_cantrip", "single"] else {}
			if Spellcasting.can_cast(world, c, sid, cell, opts) != "":
				continue
			var v := -price
			if role == "aura":
				var rad := int((sp.get("area", {}) as Dictionary).get("radius_tiles", 3)) + 1
				for f: Node in foes:
					if grid.distance_between(c, f) <= rad:
						v += worth(f, 9.0) * 1.8
			else:
				var pv := Spellcasting.preview(world, c, sid, cell, opts)
				for row: Dictionary in pv["targets"]:
					var t: Node = row["creature"]
					var ch := float(row.get("chance", 1.0))
					var dm := float(row.get("damage", {}).get("avg", 0.0))
					if t.dead or t.is_down():
						continue
					if not c.is_hostile_to(t):
						v -= 4.0 + 40.0 * dm / maxf(1.0, t.hp_max)
						continue
					var half: bool = sp["effects"].has("success") and dm > 0.0
					v += worth(t, dm * (ch + ((1.0 - ch) * 0.5 if half else 0.0)))
					v += ch * _disable_value(sp["effects"].get("fail", []) + sp["effects"].get("hit", []), t)
			if v > float(best["v"]):
				best.clear()
				best.merge({"v": v, "kind": "spell", "spell": sid, "cell": cell, "opts": opts})


static func _bonus(world: Dictionary, c: Node) -> void:
	if c.dead or c.is_down():
		return
	var grid: Node = world["grid"]
	var foe := Tactics.pick_target(world, c)
	if foe != null and grid.distance_between(c, foe) <= 1:
		AI._use_when(world, c, "after_attack", foe)
		if int(c.turn.get("bonus", 0)) > 0 and str(c.weapon_sets.get("melee", {}).get("off", "")) != "":
			Combat.offhand_attack(world, c, foe)
	for sid: String in c.spells:  # 영적 무기 같은 보너스 행동 공격
		var sp := RulesDB.get_entry("spell", sid)
		if int(c.turn.get("bonus", 0)) <= 0 or foe == null:
			return
		if str(sp.get("cast", {}).get("cost", "")) == "bonus_action" and str(sp.get("effects", {}).get("check", {}).get("type", "")) == "attack" \
				and not AI._breaks_concentration(c, sp) and Spellcasting.can_cast(world, c, sid, grid.cell_of(foe)) == "":
			Spellcasting.cast(world, c, sid, grid.cell_of(foe), {"targets": [foe]})


## 원거리·시전자: 남은 이동으로 적에게서 물러난다(붙어 있으면 기회 공격이라 그대로 — 교활한 행동이 있으면 이탈하고).
static func _step_back(world: Dictionary, c: Node) -> void:
	var role := str(RulesDB.get_entry("class", c.class_id).get("ai_role", "melee"))
	var budget := int(c.turn.get("movement", 0))
	if role not in ["ranged", "caster"] or budget <= 0:
		return
	if not Tactics.pinned_by(world, c).is_empty():
		if int(c.turn.get("bonus", 0)) <= 0 or not Combat.cunning_action(world, c, "disengage").get("ok", false):
			return
	var grid: Node = world["grid"]
	var foes := AI._foes(world, c)
	if foes.is_empty():
		return
	var danger := AI._danger_map(grid, c)
	var costs: Dictionary = grid.path_costs(c, [], danger, budget)["g"]
	var best: Vector2i = grid.cell_of(c)
	var best_s := -INF
	for n: Vector2i in costs:
		if danger.has(n) or (grid.creature_at(n) != null and grid.creature_at(n) != c):
			continue
		var near := 99
		for f: Node in foes:
			near = mini(near, grid.distance(n, grid.cell_of(f)))
		var s: float = minf(near, 9.0) - 0.05 * float(costs[n]) + 0.5 * grid.height(n)
		if s > best_s:
			best_s = s
			best = n
	if best != grid.cell_of(c):
		Combat.move(world, c, best, {"penalty": danger})
