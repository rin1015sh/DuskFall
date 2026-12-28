extends RefCounted
## 간단한 전투 AI(4단계 시험용). 한 생물의 턴을 끝까지 둔다.
## 쓰러진 아군 돕기 → 회복(Healing Word) → 근접 공격 → 사거리 주문·원거리 공격 → 다가가기.
## 적 AI의 난이도·성격은 5단계 이후에 데이터로 옮긴다.

const Boss := preload("res://scripts/rules/boss.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")
const SpellRoles := preload("res://scripts/ai/spell_roles.gd")
const ShootSpot := preload("res://scripts/ai/shoot_spot.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


const Archer := preload("res://scripts/ai/archer.gd")
const Satchel := preload("res://scripts/ai/satchel.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")
const MonsterTricks := preload("res://scripts/ai/monster_tricks.gd")
const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")

static func take_turn(world: Dictionary, c: Node) -> void:
	if c.team == "party":
		load("res://scripts/rules/name_theft.gd").ai_call(world, c)
	_take_turn(world, c)
	if not c.dead and not c.is_down() and not c.has_flag("cannot_act"):
		Boss.step_out(world, c)  # 예고된 칸에서 비킨다


static func _take_turn(world: Dictionary, c: Node) -> void:
	if c.dead or c.is_down() or c.has_flag("cannot_act") or c.get_meta("yielding", false):
		return  # yielding: 무기를 내리고 물러날 차례를 기다린다(retreat.gd)
	if c.has_condition("confused"):  # 혼란: 절반은 멍하니 턴을 보내고, 절반은 가장 가까운 아무나 친다
		if Dice.die(20) > 10:
			_maddened_turn(world, c)
		else:
			Dice.log_text("%s: 멍하니 서 있다" % c.label())
		return
	if c.has_condition("maddened"):
		_maddened_turn(world, c)
		return
	if c.has_meta("monster"):
		monster_turn(world, c)
		return
	var grid: Node = world["grid"]
	if Tactics.should_escape(world, c):
		Combat.escape(world, c)
	if c.has_condition("prone"):
		Combat.stand_up(c)
	# 1. 쓰러진 아군
	for ally: Node in _allies(world, c):
		if ally.is_down():
			var heal := ""
			for sid: String in SpellRoles.known(c, "heal"):
				if Spellcasting.can_cast(world, c, sid, grid.cell_of(ally)) == "":
					heal = sid
					break
			if heal != "":
				Spellcasting.cast(world, c, heal, grid.cell_of(ally))
			elif grid.distance_between(c, ally) <= 1:
				Combat.help(world, c, ally)
			else:
				_approach(world, c, ally)
				if grid.distance_between(c, ally) <= 1:
					Combat.help(world, c, ally)
	# 1-2. 기능: 기능 데이터 ai.when(HP 절반 이하·적 둘 이상)이 맞으면 쓴다(재기의 바람·행동 폭증 등), 영혼 수호자·범위 주문
	var Features := preload("res://scripts/rules/features.gd")
	for fid: String in c.feature_data.keys():
		var when := str(c.feature_data[fid].get("ai", {}).get("when", ""))
		var res := str(c.feature_data[fid].get("resource", ""))
		if when == "" or when == "never" or (res != "" and c.resource(res) <= 0):
			continue
		if (when == "hp_below_half" and c.hp <= c.hp_max / 2) or (when == "foes_2plus" and _foes(world, c).size() >= 2):
			Features.use(world, c, fid)
		elif when == "ally_buff":
			for ally: Node in _allies(world, c):
				if ally != c and not ally.is_down() and Features.use(world, c, fid, ally).get("ok", false):
					break  # 바드의 격려 등: 받을 수 있는 첫 아군
	Tactics.pre_turn(world, c)
	_cast_mass(world, c)
	_cast_best_area(world, c)
	_cast_best_single(world, c)
	_light_up(world, c)
	# 2. 공격 행동(기능 ai.when before_attack — 인접한 적이 있으면 먼저: 무모한 공격)
	var first := Tactics.pick_target(world, c)
	if first != null and grid.distance_between(c, first) <= Combat.reach_of(c):
		_use_when(world, c, "before_attack", first)
	var guard := 0
	while guard < 6 and not c.dead and not c.is_down():
		guard += 1
		var foe := Tactics.pick_target(world, c)
		if foe == null:
			return
		if int(c.turn.get("action", 0)) <= 0 and int(c.turn.get("attacks_left", 0)) <= 0:
			break
		if grid.distance_between(c, foe) <= Combat.reach_of(c):
			if c.active_set != "melee":
				Combat.switch_weapon_set(c)
			decide_toggles(world, c, foe)
			if try_weapon_action(world, c, foe):
				continue
			if not Combat.attack(world, c, foe).get("ok", false):
				break
			continue
		# 주문 공격(소마법)
		var cast := false
		for sid: String in SpellRoles.known(c, "attack_cantrip"):
			if c.spells.has(sid) and Spellcasting.can_cast(world, c, sid, grid.cell_of(foe)) == "" and grid.can_see(c, foe):
				Spellcasting.cast(world, c, sid, grid.cell_of(foe))
				cast = true
				break
		if cast:
			continue
		# 원거리 무기(위협받지 않을 때)
		var ranged: String = c.weapon_sets.get("ranged", {}).get("main", "")
		if ranged != "" and not Combat.is_threatened(world, c):
			if c.active_set != "ranged":
				Combat.switch_weapon_set(c)
			var p := Combat.preview_attack(world, c, foe)
			if p.get("valid", false):
				decide_toggles(world, c, foe)
				if try_weapon_action(world, c, foe):
					continue
				if Combat.attack(world, c, foe).get("ok", false):
					continue
		if c.active_set != "melee":
			Combat.switch_weapon_set(c)
		if not _approach(world, c, foe):
			break
	# 2-2. 공격 뒤 보너스 행동 기능(ai.when after_attack — 몽크 연타·보너스 비무장 공격, ai.priority 높은 것 먼저)
	var near := Tactics.pick_target(world, c)
	if near != null and not c.dead and grid.distance_between(c, near) <= 1:
		_use_when(world, c, "after_attack", near)
	# 3. 남은 이동으로 가장 가까운 적에게 붙기
	var f := _nearest_foe(world, c)
	if f != null and not c.dead and grid.distance_between(c, f) > 1:
		_approach(world, c, f)
	# 4. 턴 끝 기능(ai.when end_of_turn — 분노 연장: 스크립트가 필요할 때만 쓴다)
	if not c.dead:
		_use_when(world, c, "end_of_turn", null)


## ai.when이 그 시점인 기능을 우선순위(ai.priority) 순서로 하나 쓴다(자원·비용이 없으면 다음).
static func _use_when(world: Dictionary, c: Node, when: String, target: Node) -> void:
	var Features := preload("res://scripts/rules/features.gd")
	var fids: Array = c.feature_data.keys().filter(func(fid: String) -> bool:
		return str(c.feature_data[fid].get("ai", {}).get("when", "")) == when)
	fids.sort_custom(func(a: String, b: String) -> bool:
		return int(c.feature_data[a]["ai"].get("priority", 0)) > int(c.feature_data[b]["ai"].get("priority", 0)))
	for fid: String in fids:
		var res := str(c.feature_data[fid].get("resource", ""))
		if res != "" and c.resource(res) <= 0:
			continue
		var t: Variant = target if str(c.feature_data[fid].get("target", "self")) in ["enemy", "creature"] else null
		if Features.use(world, c, fid, t).get("ok", false):
			return


static func _approach(world: Dictionary, c: Node, target: Node) -> bool:
	var grid: Node = world["grid"]
	if int(c.turn.get("movement", 0)) <= 0:
		return false
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != c and not o.is_hostile_to(c))
	var reach: Dictionary = grid.reachable_from(c, allies)  # 닿지 않는 칸은 후보에서 뺀다(결과는 같다)
	# 한 번의 다익스트라로 모든 후보 칸의 길(후보마다 find_path를 돌리면 큰 맵·많은 적에서 턴이 수십 ms — 렉 줄이기 2026-12-07).
	# 닿는 후보가 다 정해지면 멈춘다.
	var goals := {}
	for cell in grid.occupied_cells(target):
		for d in grid.DIRS_8:
			var n: Vector2i = cell + d
			if grid.in_bounds(n) and not grid.blocks_movement(n) and grid.creature_at(n) == null and reach.has(n) \
					and absi(grid.height(n) + int(c.altitude) - grid.elevation(target)) <= 1:  # 근접은 높이 1단계까지(감사 D-18)
				goals[n] = true
	var leash := ZoneEscape.leash(world, c)
	if leash != "":  # 구역 밖으로 쫓아 나가지 않는다(정원 수호자 — zone_escape.gd)
		for n: Vector2i in goals.keys():
			if not leash in grid.zones(n):
				goals.erase(n)
		if goals.is_empty():
			return false
	if goals.is_empty():
		# 다른 층에 있으면 계단으로 쫓아간다(floor_links.gd chase — 2026-12-22 사용자 결정)
		var chased: bool = FloorLinks.chase(world, c, target, reach, func(end: Vector2i) -> bool:
			var near := {}
			for d: Vector2i in grid.DIRS_8 + [Vector2i.ZERO]:
				if reach.has(end + d) and not grid.blocks_movement(end + d) and grid.creature_at(end + d) == null:
					near[end + d] = true
			return _walk(world, c, near, allies))
		if chased or (grid.distance_between(c, target) <= ShootSpot.reach_of(c) and grid.can_see(c, target)):
			return chased
		return _walk(world, c, ShootSpot.goals(world, c, target, reach), allies)  # 닿을 길이 없으면 쏠 자리로
	return _walk(world, c, goals, allies)


## 목표 칸들 가운데 가장 싸게 닿는 칸으로 이동력만큼 걷는다. 움직였으면 true.
static func _walk(world: Dictionary, c: Node, goals: Dictionary, allies: Array) -> bool:
	var grid: Node = world["grid"]
	var budget := int(c.turn.get("movement", 0))
	if goals.is_empty() or budget <= 0:
		return false
	var best := Vector2i(-1, -1)
	var best_cost := 1 << 30
	var danger := _danger_map(grid, c)
	var pc: Dictionary = grid.path_costs(c, allies, danger, -1, goals)
	var costs: Dictionary = pc["g"]
	for n: Vector2i in goals:  # 넣은 차례 그대로(같은 비용이면 먼저 넣은 칸)
		if costs.has(n) and int(costs[n]) < best_cost:
			best_cost = int(costs[n])
			best = n
	if best.x < 0:
		return false
	# 이동력이 모자라면 경로를 따라 갈 수 있는 데까지
	var path: Dictionary = grid.path_to(pc, best)
	var stop: Vector2i = grid.cell_of(c)
	var spent := 0
	var cur: Vector2i = stop
	var leash := ZoneEscape.leash(world, c)
	var sz: int = grid.size_of(c)
	for n: Vector2i in path["path"]:
		# 걸음 비용은 Combat.move와 똑같이 — 큰 생물은 덮는 칸 중 가장 비싼 칸(거미줄 등 어려운 지형), 능력 태그(어려운 지형 무시)도
		var st := 0
		for fc in grid.footprint(n, sz):
			st = maxi(st, grid.step_cost(fc - (n - cur), fc, c))
		spent += st
		if spent > budget:
			break
		cur = n
		if grid.creature_at(n) == null and not danger.has(n) and (leash == "" or leash in grid.zones(n)):
			stop = n  # 위험한 표면 위에서는 멈추지 않는다
	if stop == grid.cell_of(c):
		return false
	return Combat.move(world, c, stop, {"penalty": danger}).get("ok", false)  # 걷는 길도 위험한 칸을 돌아간다


## AI 경로 가중치: 위험한 표면·구름 칸(Tactics.cell_danger)은 돌아가게. 비행하면 무시(구름도 — 날아도 구름은 맞지만 1차는 표면과 같게).
static func _danger_map(grid: Node, c: Node) -> Dictionary:
	var out := {}
	if c.has_flag("flying"):
		return out
	for cell in grid.layer_cells():  # 표면·구름이 있는 칸만(all_cells와 같은 순서)
		if grid.surface_id(cell) != "" or grid.cloud_id(cell) != "":
			var n: int = Tactics.cell_danger(grid, cell)
			if n > 0:
				out[cell] = 6 * n
	if grid.has_meta("warned"):  # 곧 무너질 바닥(arena.gd)
		for cell: Vector2i in grid.get_meta("warned"):
			out[cell] = 12
	return out


## 광기의 관: 건 생물이 아닌 가장 가까운 생물(아군이어도)에게 다가가 근접 공격 한 번.
static func _maddened_turn(world: Dictionary, c: Node) -> void:
	var grid: Node = world["grid"]
	var src: Variant = c.condition_instance("maddened").get("source")
	var best: Node = null
	for o: Node in grid.creatures():
		if o == c or o == src or o.dead or o.is_down():
			continue
		if best == null or grid.distance_between(c, o) < grid.distance_between(c, best):
			best = o
	if best == null:
		return
	if grid.distance_between(c, best) > 1:
		_approach(world, c, best)
	if grid.distance_between(c, best) <= 1:
		var w: String = c.weapon("main")
		Combat.attack(world, c, best, {} if w != "" and not Combat.is_ranged_weapon(Combat.weapon_data(w)) else {"weapon": "unarmed"})


static func _nearest_foe(world: Dictionary, c: Node) -> Node:
	var grid: Node = world["grid"]
	var best: Node = null
	var best_d := 1 << 30
	for o: Node in grid.creatures():
		if o.dead or o.is_down() or not c.is_hostile_to(o):
			continue
		var d: int = grid.distance_between(c, o) + int(ZoneEscape.out_of_leash(world, c, o))
		if d < best_d:
			best_d = d
			best = o
	return best


static func _allies(world: Dictionary, c: Node) -> Array:
	return world["grid"].creatures().filter(func(o: Node) -> bool: return o != c and not o.dead and o.team == c.team)


# ======================================================================
# 몬스터(데이터의 actions·multiattack·재충전)
# ======================================================================

static func monster_turn(world: Dictionary, m: Node) -> void:
	var MF := preload("res://scripts/rules/monster_factory.gd")
	var grid: Node = world["grid"]
	if m.has_condition("prone"):
		Combat.stand_up(m)
	if Tactics.should_escape(world, m):
		Combat.escape(world, m)
		return
	Tactics.pre_turn(world, m)
	_monster_bonus(world, m, "start")
	Boss.blink_spell(world, m, Tactics.pick_target(world, m))
	_monster_spells(world, m)
	Satchel.open(world, m, Tactics.pick_target(world, m))
	_skirmish_back(world, m)
	var guard := 0
	while guard < 8 and not m.dead and not m.is_down():
		guard += 1
		var foe := Tactics.pick_target(world, m)
		if foe == null:
			return
		if int(m.turn.get("action", 0)) <= 0 and int(m.turn.get("attacks_left", 0)) <= 0:
			break
		var dist: int = grid.distance_between(m, foe)
		var did := false
		# 재충전 능력(내성 행동) 먼저
		for a: Dictionary in MF.actions(m):
			if a["type"] == "save" and int(m.cooldowns.get(a["id"], 0)) == 0 and not a.get("replaces_attack", false) and not a.get("steals_name", false) \
					and (not a.get("needs_held", false) or MonsterTricks.holds(m, foe)):
				var rng: Variant = a.get("range_tiles", 1)
				var base_rng: int = mini(int(rng) if typeof(rng) != TYPE_ARRAY else int(rng[0]), 12)  # 사거리 상한 12칸(BG3 18m)
				if CombatMonster.from_self(a):
					base_rng = CombatMonster.self_reach(a)
				if dist <= (grid.effective_range(m, grid.cell_of(foe), base_rng) if base_rng > 1 else base_rng) and grid.can_see(m, foe) \
						and int(m.turn.get("attacks_left", 0)) <= 0 and _area_ok(world, m, a, foe):
					did = Combat.monster_action(world, m, a["id"], foe).get("ok", false)
					break
		if did:
			continue
		var best := _melee_pick(world, m, foe, dist)
		var use := "melee"
		if best == "" and not Combat.is_threatened(world, m):
			for a: Dictionary in MF.actions(m):
				if a["type"] == "attack" and a.get("kind", "melee") in ["ranged", "both"]:
					var atk := MF.to_attack(a, "ranged")
					var ctx := Combat.attack_context(world, m, foe, atk)
					if not ctx.has("invalid"):
						best = a["id"]
						use = "ranged"
						break
		if best != "":
			var shot := Satchel.shoot(world, m, MF.action(m, best), foe) if use == "ranged" else {}
			if shot.is_empty():
				shot = Combat.monster_action(world, m, best, foe, use)
			if not shot.get("ok", false):
				break
			Tactics.mark_focus(world, m, foe)
			var used: Array = m.turn.get("ai_multi_used", [])
			used.append(best)
			m.turn["ai_multi_used"] = used
			if use == "ranged":
				m.turn["ai_ranged_used"] = true
			continue
		# 행동을 아직 안 썼으면 다가간다. 쏠 것이 없는 이는 닿지 않으면 질주한다(활을 내려놓은 검사들 — 2026-12-28)
		if not _approach(world, m, foe):
			if m.turn.get("dashed", false) or ShootSpot.reach_of(m) > 1 or grid.distance_between(m, foe) <= MF.melee_reach(m) \
					or not Tactics.intelligence_ok(m) or not Combat.dash(m).get("ok", false):
				break
	var f := _nearest_foe(world, m)
	# 원거리형(원거리 공격을 쓸 수 있는 몬스터)은 쏜 뒤 적에게 붙지 않고 거리를 지킨다(BG3 — 2026-12-05)
	if f != null and not m.dead and grid.distance_between(m, f) > 1 and int(m.turn.get("movement", 0)) > 0 \
			and not m.turn.get("ai_ranged_used", false):
		_approach(world, m, f)
	Archer.keep_away(world, m, _danger_map(grid, m))
	_monster_bonus(world, m)


## 주문 쓰는 몬스터(SRD 5.2.1 Spellcasting — 하루 횟수, 2026-12-05): 주문 데이터 분류(SpellRoles)로 고른다.
## ① 회복 — 쓰러졌거나 HP 절반 이하인 아군(자신 포함, 보너스 행동 회복 먼저) ② 강화(주문 ai.role buff — 축복) — 적이 있고 집중 중이 아니면 아군에게
## ③ 범위·오라(영혼 수호자) ④ 단일 제압(괴물 포박·명령 — 역할 목표부터, HP 기준 없음) ⑤ 보너스 행동 공격 주문(영적 무기).
## 남은 행동은 평소처럼 무기 공격. 슬롯이 아니라 innate 횟수를 쓰므로 하루 횟수가 떨어지면 저절로 무기만.
static func _monster_spells(world: Dictionary, m: Node) -> void:
	if m.spells.is_empty() or m.has_flag("no_spellcasting"):
		return
	var grid: Node = world["grid"]
	var foes := _foes(world, m)
	if foes.is_empty():
		return
	var hurt: Array = (_allies(world, m) + [m]).filter(func(o: Node) -> bool: return not o.dead and (o.is_down() or o.hp * 2 <= o.hp_max))
	hurt.sort_custom(func(a: Node, b: Node) -> bool: return float(a.hp) / maxf(1.0, a.hp_max) < float(b.hp) / maxf(1.0, b.hp_max))
	for a: Node in hurt:
		var done := false
		for sid: String in SpellRoles.known(m, "heal"):
			if Spellcasting.can_cast(world, m, sid, grid.cell_of(a)) == "":
				Spellcasting.cast(world, m, sid, grid.cell_of(a), {"targets": [a]})
				done = true
				break
		if done:
			break
	for sid: String in SpellRoles.known(m, "buff"):
		var sp := RulesDB.get_entry("spell", sid)
		if _breaks_concentration(m, sp):
			continue
		var rng := Spellcasting.range_tiles(sp)
		var near: Array = (_allies(world, m) + [m]).filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and grid.distance_between(m, o) <= rng)
		near = near.slice(0, maxi(1, int(sp.get("targets_max", 1))))
		if near.size() >= mini(2, int(sp.get("targets_max", 1))) and Spellcasting.can_cast(world, m, sid, grid.cell_of(near[0])) == "":
			Spellcasting.cast(world, m, sid, grid.cell_of(near[0]), {"targets": near})
			break
	_cast_mass(world, m)
	_cast_best_area(world, m)
	_cast_best_single(world, m, 0, Tactics.pick_target(world, m))
	for sid: String in m.spells:
		var sp2 := RulesDB.get_entry("spell", sid)
		if int(sp2.get("level", 0)) <= 0 or str(sp2.get("cast", {}).get("cost", "")) != "bonus_action" \
				or str(sp2.get("effects", {}).get("check", {}).get("type", "")) != "attack":
			continue
		var f := Tactics.pick_target(world, m)
		if f != null and grid.can_see(m, f) and Spellcasting.can_cast(world, m, sid, grid.cell_of(f)) == "":
			Spellcasting.cast(world, m, sid, grid.cell_of(f), {"targets": [f]})
			break


## 근접 행동 고르기(다중 공격): 이번 턴에 아직 안 쓴 다중 공격 행동을 먼저 — 곰 물기 → 할퀴기, 와이번 물기 → 독침(2026-12-05 —
## 전에는 늘 첫 행동만 반복했다). 공격 하나를 대신하는 내성 행동(replaces_attack — 와이트 생명 흡수)도 다중 공격 중이면 후보.
static func _melee_pick(world: Dictionary, m: Node, foe: Node, dist: int) -> String:
	var MF := preload("res://scripts/rules/monster_factory.gd")
	var grid: Node = world["grid"]
	var multi: Array = m.get_meta("monster", {}).get("multiattack", {}).get("actions", [])
	var used: Array = m.turn.get("ai_multi_used", [])
	var cands: Array = []
	for a: Dictionary in MF.actions(m):
		if a["type"] == "attack" and str(a.get("kind", "melee")) in ["melee", "both"] and dist <= int(a.get("reach_tiles", 1)) \
				and absi(grid.elevation(m) - grid.elevation(foe)) <= 1:
			cands.append(a["id"])
		elif a["type"] == "save" and a.get("replaces_attack", false) and a["id"] in multi and int(m.cooldowns.get(a["id"], 0)) == 0 \
				and (not a.get("needs_held", false) or MonsterTricks.holds(m, foe)) \
				and dist <= maxi(int(a.get("range_tiles", 1)) if typeof(a.get("range_tiles", 1)) != TYPE_ARRAY else int(a["range_tiles"][0]), 1) \
				and grid.can_see(m, foe) and _area_ok(world, m, a, foe):
			cands.append(a["id"])
	if cands.is_empty():
		return ""
	for id: String in cands:
		if id in multi and not id in used:
			return id
	for id: String in cands:
		if MF.action(m, id)["type"] == "attack":
			return id  # 다 썼으면 첫 근접 공격
	return ""


## 치고 빠지기(날렵한 탈출류 — 보너스 행동 disengage를 가진 원거리형): 턴 시작에 적과 붙어 있으면 이탈하고
## 적과 붙지 않는 쏠 수 있는 칸으로 물러난다(BG3 고블린 궁수처럼 — 2026-12-05). 전에는 이동을 다 쓴 뒤에 이탈해 쓸모가 없었다.
static func _skirmish_back(world: Dictionary, m: Node) -> void:
	var MF := preload("res://scripts/rules/monster_factory.gd")
	var grid: Node = world["grid"]
	if int(m.turn.get("bonus", 0)) <= 0 or int(m.turn.get("movement", 0)) <= 0 or not Combat.is_threatened(world, m):
		return
	var can_disengage := false
	for b: Dictionary in m.get_meta("monster", {}).get("bonus_actions", []):
		can_disengage = can_disengage or "disengage" in b.get("options", [])
	var ranged: Dictionary = {}
	for a: Dictionary in MF.actions(m):
		if a["type"] == "attack" and str(a.get("kind", "melee")) == "ranged":
			ranged = a
			break
	var foe := Tactics.pick_target(world, m)
	if not can_disengage or ranged.is_empty() or foe == null:
		return
	var rng: Variant = ranged.get("range_tiles", [6, 6])
	var reach: int = mini(int(rng[0]) if rng is Array else int(rng), 12)
	var budget: int = int(m.turn["movement"])
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != m and not o.is_hostile_to(m))
	var danger := _danger_map(grid, m)
	var o: Vector2i = grid.cell_of(m)
	var best := Vector2i(-1, -1)
	var best_score := -1
	var costs = null  # 이동력 안에 닿는 칸(처음 필요할 때 한 번에 — path_costs)
	for dy in range(-budget, budget + 1):
		for dx in range(-budget, budget + 1):
			var n := o + Vector2i(dx, dy)
			if n == o or not grid.in_bounds(n) or grid.blocks_movement(n) or grid.creature_at(n) != null or danger.has(n):
				continue
			var near := 1 << 20
			for f: Node in _foes(world, m):
				near = mini(near, grid.distance(grid.cell_of(f), n))
			if near <= 1 or grid.distance(n, grid.cell_of(foe)) > grid.effective_range(m, grid.cell_of(foe), reach) \
					or not grid.has_line_of_sight(n, grid.cell_of(foe)):
				continue
			if near <= best_score:
				continue
			if costs == null:
				costs = grid.path_costs(m, allies, danger, budget)["g"]
			if not costs.has(n):
				continue
			best = n
			best_score = near
	if best.x < 0:
		return
	Combat.disengage(m, "bonus")
	Combat.move(world, m, best, {"penalty": danger})


## 범위 행동(숨결 등): 같은 편이 맞으면 적이 더 많이 맞을 때만 쓴다(BG3 AI는 아군 피격을 꺼린다).
static func _area_ok(world: Dictionary, m: Node, a: Dictionary, foe: Node) -> bool:
	if not a.has("area"):
		return true
	var hit: Array = Combat.monster_area_targets(world, m, a, foe)
	var friends := hit.filter(func(o: Node) -> bool: return not m.is_hostile_to(o)).size()
	var foes := hit.filter(func(o: Node) -> bool: return m.is_hostile_to(o)).size()
	return foes > 0 and friends * 2 < foes


## 몬스터 보너스 행동(데이터 bonus_actions, 이름이 아니라 필드로):
##   move "half_toward_enemy" — 턴 앞에서 속도 절반만큼 더 다가간다(돌진류).
##   options ["disengage", "hide"] — 턴 끝에 적과 붙어 있으면 숨기(안 보일 때) 또는 이탈(날렵한 탈출류).
static func _monster_bonus(world: Dictionary, m: Node, phase: String = "end") -> void:
	if m.dead or m.is_down() or int(m.turn.get("bonus", 0)) <= 0:
		return
	var grid: Node = world["grid"]
	var foe := _nearest_foe(world, m)
	if foe == null:
		return
	if MonsterTricks.use(world, m, phase, Tactics.pick_target(world, m) if phase == "start" else foe):
		return
	for b: Dictionary in m.get_meta("monster", {}).get("bonus_actions", []):
		if phase == "start" and str(b.get("move", "")) == "half_toward_enemy" and grid.distance_between(m, foe) > 1:
			m.turn["bonus"] = int(m.turn["bonus"]) - 1
			m.turn["movement"] = int(m.turn.get("movement", 0)) + m.speed() / 2
			_approach(world, m, foe)
			return
		if phase == "end" and b.has("options") and grid.distance_between(m, foe) <= 1:
			if "hide" in b["options"] and Combat.hide(world, m, "bonus").get("ok", false):
				return
			if "disengage" in b["options"]:
				Combat.disengage(m, "bonus")
				return


static func _foes(world: Dictionary, c: Node) -> Array:
	return world["grid"].creatures().filter(func(o: Node) -> bool: return not o.dead and not o.is_down() and c.is_hostile_to(o))


## 빛 주문: 파티 누구도 보지 못하는 적이 있으면 Dancing Lights(없으면 Light)로 그 자리를 밝힌다(예시 전투 1).
static func _light_up(world: Dictionary, c: Node) -> void:
	if int(c.turn.get("action", 0)) <= 0:
		return
	var grid: Node = world["grid"]
	var allies: Array = _allies(world, c) + [c]
	for f: Node in _foes(world, c):
		if allies.any(func(a: Node) -> bool: return grid.can_see(a, f)):
			continue
		var cell: Vector2i = grid.cell_of(f)
		for sid: String in SpellRoles.known(c, "light"):
			if Spellcasting.can_cast(world, c, sid, cell) == "":
				Spellcasting.cast(world, c, sid, cell)
				return


## 범위 주문: 아군을 맞히지 않고 적을 둘 이상 맞히는 조준을 찾는다(높은 레벨 주문부터).
## 슬롯을 쓸 만한 강한 적(지금 HP 기준 — 사용자 결정 전 1차 기준값).
const WORTHY_HP := 40


## 지금 집중 중이면 다른 집중 주문은 쓰지 않는다(쓰면 먼저 건 집중이 끊긴다).
static func _breaks_concentration(c: Node, spell: Dictionary) -> bool:
	return bool(spell.get("concentration", false)) and not c.concentration.is_empty()


static func _cast_best_area(world: Dictionary, c: Node) -> void:
	var grid: Node = world["grid"]
	var order: Array = SpellRoles.known(c, "aura") + SpellRoles.known(c, "area")  # 주문 데이터로 분류(높은 레벨부터)
	for sid: String in order:
		if not c.spells.has(sid) or int(c.turn.get("action", 0)) <= 0:
			continue
		var spell := RulesDB.get_entry("spell", sid)
		if _breaks_concentration(c, spell):
			continue
		var best_cell := Vector2i(-1, -1)
		var best := 1
		var candidates: Array = []
		for f: Node in _foes(world, c):
			candidates.append(grid.cell_of(f))
		if spell["range"]["type"] == "self":
			candidates = [grid.cell_of(c) + Vector2i(1, 0), grid.cell_of(c) + Vector2i(-1, 0), grid.cell_of(c) + Vector2i(0, 1),
				grid.cell_of(c) + Vector2i(0, -1), grid.cell_of(c) + Vector2i(1, 1), grid.cell_of(c) + Vector2i(-1, -1),
				grid.cell_of(c) + Vector2i(1, -1), grid.cell_of(c) + Vector2i(-1, 1)]
		for cell: Vector2i in candidates:
			if Spellcasting.can_cast(world, c, sid, cell) != "":
				continue
			var cells := Spellcasting.area_cells(world, c, spell, cell)
			# 실제로 맞는 생물(주문 대상 규칙 그대로) — 시전자 자신도 friends에 센다(감사 D-10: 화구로 자기 피격)
			var hit: Array = Spellcasting.targets_for(world, c, spell, cell, cells, {}, int(spell.get("level", 0)))
			var foes := hit.filter(func(o: Node) -> bool: return c.is_hostile_to(o) and not o.dead).size()
			var friends := hit.filter(func(o: Node) -> bool: return not c.is_hostile_to(o)).size()
			if SpellRoles.role_of(spell) == "aura":
				var rad := int(spell.get("area", {}).get("radius_tiles", 3)) + 1
				foes = _foes(world, c).filter(func(o: Node) -> bool: return grid.distance_between(c, o) <= rad).size()
				friends = 0
			# 적 둘 이상, 또는 강한 적 하나(HP WORTHY_HP 이상 — 큰 몬스터에게도 범위 주문을 쓴다)
			var score := foes
			if foes == 1 and SpellRoles.role_of(spell) == "area":
				var one: Array = hit.filter(func(o: Node) -> bool: return c.is_hostile_to(o) and not o.dead)
				if not one.is_empty() and int(one[0].hp) >= WORTHY_HP and _deals_area_damage(spell):
					score = 2
			if friends == 0 and score > best:
				best = score
				best_cell = cell
		if best_cell.x >= 0:
			Spellcasting.cast(world, c, sid, best_cell)
			return


## 여러 대상을 고르는 제압 주문(ai.role "mass" — 둔화·수면): 닿는 적 둘 이상에게. HP 합으로 재우는 주문(hp_pool)은 재울 만한 적이 있을 때만.
static func _cast_mass(world: Dictionary, c: Node) -> void:
	var grid: Node = world["grid"]
	for sid: String in SpellRoles.known(c, "mass"):
		var sp := RulesDB.get_entry("spell", sid)
		if int(c.turn.get("action", 0)) <= 0 or _breaks_concentration(c, sp):
			continue
		var pool := int(sp.get("hp_pool", {}).get("base", 0))
		var near: Array = _foes(world, c).filter(func(o: Node) -> bool: return grid.can_see(c, o) and grid.distance_between(c, o) <= Spellcasting.range_tiles(sp) \
			and (pool <= 0 or o.hp <= pool) and not _already_has(o, sp))
		near.sort_custom(func(a: Node, b: Node) -> bool: return a.hp < b.hp if pool > 0 else grid.distance_between(c, a) < grid.distance_between(c, b))
		near = near.slice(0, int(sp.get("targets_max", 6)))
		if near.size() >= (1 if pool > 0 else 2) and Spellcasting.can_cast(world, c, sid, grid.cell_of(near[0])) == "":
			Spellcasting.cast(world, c, sid, grid.cell_of(near[0]), {} if pool > 0 else {"targets": near})
			return


static func _deals_area_damage(spell: Dictionary) -> bool:
	for e: Dictionary in spell.get("effects", {}).get("fail", []):
		if str(e.get("type", "")) == "damage":
			return true
	return false


## 단일 대상 슬롯 주문: 사거리 안 보이는 적 중 HP가 가장 많은 적(WORTHY_HP 이상)에게 가장 높은 레벨 주문 하나.
static func _cast_best_single(world: Dictionary, c: Node, min_hp: int = WORTHY_HP, first: Node = null) -> void:
	if int(c.turn.get("action", 0)) <= 0:
		return
	var grid: Node = world["grid"]
	var foes: Array = _foes(world, c).filter(func(o: Node) -> bool: return int(o.hp) >= min_hp and grid.can_see(c, o))
	if foes.is_empty():
		return
	foes.sort_custom(func(a: Node, b: Node) -> bool: return a.hp > b.hp)
	if first != null and first in foes:
		foes.erase(first)
		foes.push_front(first)  # 몬스터: 역할이 고른 목표(Tactics.pick_target)부터
	for sid: String in SpellRoles.known(c, "single"):
		var spell := RulesDB.get_entry("spell", sid)
		if _breaks_concentration(c, spell):
			continue
		for f: Node in foes:
			if _already_has(f, spell):
				continue
			if Spellcasting.can_cast(world, c, sid, grid.cell_of(f)) == "":
				Spellcasting.cast(world, c, sid, grid.cell_of(f), {"targets": [f]})
				return


## 같은 상태를 이미 건 대상에게는 또 걸지 않는다(속박·추방 등).
static func _already_has(t: Node, spell: Dictionary) -> bool:
	for e: Dictionary in spell.get("effects", {}).get("fail", []):
		if str(e.get("type", "")) == "apply_condition" and t.has_condition(str(e["id"])):
			return true
	return false


## 명중 −5 / 피해 +10 재주(기능 ai.toggle accuracy_trade — 대형 무기 달인·저격수): 이 대상에게 켠 쪽의 기대 피해가 크면 켠다.
static func decide_toggles(world: Dictionary, c: Node, foe: Node) -> void:
	for fid: String in c.feature_data:
		if str(c.feature_data[fid].get("ai", {}).get("toggle", "")) != "accuracy_trade":
			continue
		c.options[fid] = "off"
		var off := Combat.preview_attack(world, c, foe)
		c.options[fid] = "on"
		var on := Combat.preview_attack(world, c, foe)
		if not off.get("valid", false) or not on.get("valid", false):
			c.options[fid] = "off"
			continue
		var avg := 0.0
		for p: Dictionary in off.get("attack", {}).get("damage", []):
			avg += float(DiceExpr.stats(str(p["dice"])).get("avg", 0.0))
		avg += float(off.get("attack", {}).get("flat_damage", 0))
		var gain_on := float(on.get("hit_chance", 0.0)) * (avg + 10.0)
		var gain_off := float(off.get("hit_chance", 0.0)) * avg
		c.options[fid] = "on" if gain_on > gain_off else "off"


## 무기 액션·특수 공격(BG3): 턴의 첫 공격에서, 대상에게 쓸 수 있는 공격형 무기 액션(자원이 남은 것)을 하나 쓴다.
## 자원이 짧은 휴식마다 회복되는 것만(무기 액션 1회·기법 주사위 등). 대상이 이미 그 효과에 걸렸으면 건너뛴다.
static func try_weapon_action(world: Dictionary, c: Node, foe: Node) -> bool:
	if c.turn.get("ai_wa_used", false) or c.has_meta("monster"):
		return false
	var Actions := preload("res://scripts/rules/actions.gd")
	for key: String in Actions.weapon_actions_for(c):
		var wa := RulesDB.get_entry("weapon_action", key)
		if str(wa.get("cost", "")) != "action" or str(wa.get("kind", "")) in ["self_buff", "ally_temp_hp", "passive", "command"]:
			continue
		if str(wa.get("target", "enemy")) != "enemy":
			continue
		var cond := str(wa.get("condition", ""))
		if cond != "" and foe.has_condition(cond):
			continue
		if Actions.unavailable(world, c, key) != "":
			continue
		var r: Dictionary = Actions.execute(world, c, key, world["grid"].cell_of(foe))
		if r.get("ok", true):
			c.turn["ai_wa_used"] = true
			return true
	return false
