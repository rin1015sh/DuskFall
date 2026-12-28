extends Node
## 턴 관리. 룰북 3단계 '턴 진행 순서', '턴 자원·이니셔티브·전투 전환'.
## 탐험 중에는 실시간 6초 틱(tick)마다 한 턴이 흐르고, 전투 구역에서 전투가 시작되면 턴제로 바뀐다.
## 순서가 이어진 아군(party)은 공유 턴으로 묶여 원하는 순서로 행동한다.
## 턴은 바깥(화면·AI·테스트)이 end_turn으로 끝낸다.

const MonsterTraits := preload("res://scripts/rules/monster_traits.gd")
const Boss := preload("res://scripts/rules/boss.gd")
const Arena := preload("res://scripts/rules/arena.gd")
const CaveIn := preload("res://scripts/rules/cave_in.gd")
const Trials := preload("res://scripts/rules/trials.gd")
const Legendary := preload("res://scripts/rules/legendary.gd")
const Encounters := preload("res://scripts/rules/encounters.gd")
const Retreat := preload("res://scripts/rules/retreat.gd")
const Goals := preload("res://scripts/rules/goals.gd")
const ZoneEscape := preload("res://scripts/rules/zone_escape.gd")
const TimeLoop := preload("res://scripts/rules/time_loop.gd")
const March := preload("res://scripts/rules/march.gd")
const HoldOut := preload("res://scripts/rules/hold_out.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const SummonLife := preload("res://scripts/rules/summon_life.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
## 이니셔티브 주사위(BG3: d4 + 민첩 — 룰북 3단계)
const INITIATIVE_DIE := 4

var world: Dictionary = {}
var in_combat := false
## "realtime" | "combat" | "manual"(적 없는 수동 턴제)
var mode := "realtime"
var round_number := 0
var zone := ""
## 이니셔티브 순서
var order: Array = []
## 공유 턴 묶음(배열의 배열)
var groups: Array = []
var group_index := 0
var _done := {}
var _pending: Array = []
var _tiebreak := {}
## 마지막 전투 결과: "" | "victory" | "defeat"(활성 파티 전원이 죽거나 쓰러짐 — 7단계 게임 오버) | "fled"
var result := ""


## 다음 라운드에 합류할 생물(턴 순서 줄 — 화면은 읽기만).
func pending() -> Array:
	return _pending.duplicate()


func setup(w: Dictionary) -> Node:
	world = w
	world["turns"] = self
	if not EventBus.on_enter_tile.is_connected(_on_enter_tile):
		EventBus.on_enter_tile.connect(_on_enter_tile)
	if not EventBus.on_after_attack_roll.is_connected(_on_attacked):
		EventBus.on_after_attack_roll.connect(_on_attacked)
	if not EventBus.on_damage_taken.is_connected(_on_damaged):
		EventBus.on_damage_taken.connect(_on_damaged)
	if not EventBus.on_hp_zero.is_connected(_on_hp_zero):
		EventBus.on_hp_zero.connect(_on_hp_zero)
		EventBus.on_heal.connect(_on_heal)
		EventBus.on_save.connect(_on_save)
	return self


func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE and world.has("loop"):  # 싸우는 중에 판이 닫히면 되풀이 기록을 놓는다(안의 신호 연결이 세계를 다시 물어 저절로 안 지워진다)
		world["loop"]["tape"].snap = {}
	if what == NOTIFICATION_PREDELETE:
		if EventBus.on_enter_tile.is_connected(_on_enter_tile):
			EventBus.on_enter_tile.disconnect(_on_enter_tile)
		if EventBus.on_after_attack_roll.is_connected(_on_attacked):
			EventBus.on_after_attack_roll.disconnect(_on_attacked)
		if EventBus.on_damage_taken.is_connected(_on_damaged):
			EventBus.on_damage_taken.disconnect(_on_damaged)
		if EventBus.on_hp_zero.is_connected(_on_hp_zero):
			EventBus.on_hp_zero.disconnect(_on_hp_zero)
			EventBus.on_heal.disconnect(_on_heal)
			EventBus.on_save.disconnect(_on_save)


## 참가자에게 공격받거나 피해를 입은 구역 밖 생물은 다음 라운드에 합류한다
## (구역 밖으로 쫓아 나간 적에게 맞는 파티원이 턴을 못 받던 문제 — changes.md).
func _on_attacked(res: Dictionary) -> void:
	if res.get("preview", false):
		return
	_join_if_hit(res.get("attacker"), res.get("target"))


func _on_damaged(info: Dictionary) -> void:
	_join_if_hit(info.get("opts", {}).get("attacker"), info.get("target"))
	Retreat.on_damage(world, info)  # HP 비율로 물러나는 적(스폰 retreat)


## 0 HP: 물러나는 적은 죽지 않고 떠난다(스폰 retreat — retreat.gd)
func _on_hp_zero(info: Dictionary) -> void:
	Retreat.on_hp_zero(world, info)
	Goals.on_hp_zero(world, info)


func _on_heal(info: Dictionary) -> void:
	if in_combat:
		Goals.on_heal(world, info)


func _on_save(res: Dictionary) -> void:
	Goals.on_save(world, res)


func _join_if_hit(attacker: Variant, target: Variant) -> void:
	if mode != "combat" or not (attacker is Node) or not (target is Node):
		return
	if target.has_meta("marching"):
		return  # 등을 들고 걷는 이는 순서에 들지 않는다(march.gd)
	if attacker in order and not target in order and not target in _pending and not target.dead:
		_pending.append(target)


# ======================================================================
# 이니셔티브
# ======================================================================

## d4 + 민첩 수정치 + 이니셔티브 보너스(BG3 — bg3.wiki Initiative). 투명이면 유리, 무력화면 불리(상태 데이터의 initiative 수정치).
func roll_initiative(c: Node) -> int:
	var res := {"advantage": [], "disadvantage": [], "distance": 1}
	for m in c.modifier_entries():
		Resolver._add_adv(m, "initiative", "self", c, null, res)
	var d := Dice.dn(INITIATIVE_DIE, Resolver.mode_of(res["advantage"], res["disadvantage"]), "%s 이니셔티브" % c.label())
	c.initiative = d["natural"] + c.ability_mod("dex") + c.initiative_bonus + load("res://scripts/rules/consumables.gd").stat_sum(c, "initiative")  # 경계의 영약
	_tiebreak[c] = Dice.die(1000)
	_uncanny_metabolism(c)
	return c.initiative


## 능력 태그 uncanny_metabolism(몽크 신비한 대사): 이니셔티브를 굴릴 때 기가 모자라면 긴 휴식마다 1회 —
## 기를 전부 되찾고 몽크 레벨 + 무술 주사위만큼 회복.
func _uncanny_metabolism(c: Node) -> void:
	if not c.has_cap("uncanny_metabolism") or c.resource("uncanny_metabolism") <= 0 or not c.resources.has("focus"):
		return
	var f: Dictionary = c.resources["focus"]
	if int(f["current"]) >= int(f["max"]):
		return
	c.spend_resource("uncanny_metabolism")
	f["current"] = f["max"]
	var n: int = Dice.roll(load("res://scripts/rules/combat.gd").martial_arts_die(c), "신비한 대사")["total"] + c.feature_level("uncanny_metabolism")
	Resolver.heal(c, n, c)
	Dice.log_text("%s 신비한 대사: 기 회복, HP +%d" % [c.label(), n])


## 정렬: 이니셔티브 → 민첩 점수 → 아군 우선 → 무작위(2단계 동률 처리).
func _sort_order() -> void:
	order.sort_custom(func(a: Node, b: Node) -> bool:
		if a.initiative != b.initiative:
			return a.initiative > b.initiative
		if a.abilities["dex"] != b.abilities["dex"]:
			return a.abilities["dex"] > b.abilities["dex"]
		if (a.team == "party") != (b.team == "party"):
			return a.team == "party"
		return _tiebreak.get(a, 0) > _tiebreak.get(b, 0))
	groups.clear()
	for c: Node in order:
		if c.team == "party" and not groups.is_empty() and groups.back()[0].team == "party":
			groups.back().append(c)
		else:
			groups.append([c])


# ======================================================================
# 전투 시작·끝
# ======================================================================

## 전투 시작: 전투 구역 안의 생물만 참가한다. surprised = 상대를 감지하지 못한 생물(첫 턴 이동·행동·반응 불가).
## extra: 구역 밖이어도 참가하는 생물(발견된 캐릭터, 구역 밖에서 적대 행동을 한 공격자 — 3단계 전투 시작·참가).
func start_combat(zone_id: String, surprised: Array = [], extra: Array = []) -> void:
	zone = zone_id
	(world.get_or_add("zones_hot", {}) as Dictionary)[zone_id] = true  # 싸움이 난 구역(정리 보상 — Exploration.check_zone_rewards)
	in_combat = true
	_tick_queue.clear()  # 나눠 돌던 탐험 틱은 버림(전투가 턴을 새로 시작)
	_tick_live = false
	EventBus.realtime = false
	mode = "combat"
	round_number = 1
	order.clear()
	_pending.clear()
	var grid: Node = world["grid"]
	load("res://scripts/rules/allies.gd").join(world, zone_id)  # 이 구역에서 함께 싸우는 이웃(맵 allies)
	for c: Node in grid.creatures():
		# 파티(파티원·소환체 등 파티 편)는 구역 밖이어도 처음부터 전원 참가(changes.md 2026-11-30 — 한 명만 먼저 들어가 맞던 문제).
		# 적·중립은 전투 구역 방식 그대로.
		if not c.dead and (_in_zone(c) or c in extra or c.team == "party"):
			order.append(c)
	for c: Node in order:
		roll_initiative(c)
		c.refresh_reaction()
		SpellPrep.close_window(c)  # 준비 주문 교체 창은 전투가 시작되면 닫힌다
		c.set_meta("not_acted_yet", true)  # 암살자형: 아직 턴을 갖지 않은 생물
		if c in surprised and not c.has_cap("surprise_immune"):  # 경계(재주): 기습당하지 않는다
			c.apply_condition("surprised", -1, "combat_start")
	March.combat_start(world)  # 등을 든 이들은 순서에서 빠져 길을 걷는다
	_sort_order()
	Encounters.combat_start(world)  # 난이도 수치·증원 예고
	HoldOut.combat_start(world)  # 버티기 알림
	load("res://scripts/rules/vows.gd").combat_start(world, order)  # 마지막 밤의 약속
	MonsterTraits.combat_start(order)
	world.erase("throws")  # 투척병 한 라운드 하나(ai/satchel.gd)
	EventBus.on_combat_start.emit()
	for c: Node in order:
		load("res://scripts/rules/item_traits.gd").fire("combat_start", c)
	CaveIn.round_start(world)
	Trials.round_start(world)  # 거울 속의 나
	Arena.round_start(world)
	TimeLoop.begin(world)  # 되풀이하는 싸움이면 이 순간을 찍어 둔다
	EventBus.on_round_start.emit()
	group_index = 0
	_begin_group()


## 수동 턴제: 적 없이 파티만 순서대로(3단계).
func start_manual(party: Array) -> void:
	zone = ""
	in_combat = true
	_tick_queue.clear()  # 나눠 돌던 탐험 틱은 버림(전투가 턴을 새로 시작)
	_tick_live = false
	mode = "manual"
	EventBus.realtime = false  # 턴제이므로 반응이 발동한다(2026-12-05 — 전에는 실시간 표시가 남아 반응이 모두 막혔다)
	round_number = 1
	order = party.duplicate()
	for c: Node in order:
		roll_initiative(c)
	_sort_order()
	group_index = 0
	_begin_group()


## 수동 턴제 끝내기(2026-12-05, B16): 실시간 탐험으로 돌아간다. 전투가 아니므로 경험치·일으키기·전투 끝 신호 없음.
func end_manual() -> bool:
	if mode != "manual":
		return false
	in_combat = false
	mode = "realtime"
	result = ""
	EventBus.realtime = world.get("explore") != null
	order.clear()
	groups.clear()
	_pending.clear()
	_done.clear()
	group_index = 0
	return true


func end_combat(outcome: String = "victory") -> void:
	in_combat = false
	mode = "realtime"
	result = outcome
	EventBus.realtime = world.get("explore") != null
	if outcome == "victory":
		Goals.on_victory(world, order)  # 일으키기 전에: 쓰러진 이가 없었는가
	# 이기면 쓰러진 캐릭터는 안정 상태로 HP 1이 되어 일어난다(7단계 안정 상태·전투 밖 쓰러짐).
	# 전멸이면 게임 오버라 일으키지 않는다.
	for c: Node in order:
		if outcome != "defeat" and c.is_player_character and c.is_down():
			c.stable = true
			Resolver.heal(c, 1, "combat_end")
		c.remove_condition("surprised")
	if world.has("grid"):
		HoldOut.finish(world, outcome)
		March.finish(world, outcome)
		CaveIn.finish(world, outcome)
		load("res://scripts/rules/allies.gd").leave(world)
		load("res://scripts/rules/battle_results.gd").record_deaths(world)  # 이야기 인물 사망·전투 결과 플래그(H9)
		Arena.refresh(world)  # 예고 칸 지우기
	TimeLoop.finish(world)
	load("res://scripts/rules/name_theft.gd").finish(world)
	if outcome == "victory" and world.has("xp"):
		load("res://scripts/rules/progression.gd").award_defeated(world, order)
	MonsterTraits.combat_end(order)
	order.clear()
	groups.clear()
	EventBus.on_round_end.emit()


## 적대 생물이 모두 쓰러지거나 이탈하면 끝난다.
func check_end() -> bool:
	if mode != "combat":
		return false
	var party_alive := false
	var foes_alive := false
	var charred: Array = []
	for c: Node in order:
		if not c.dead and c.team == "enemy" and c.get_meta("regen_down", false):
			# 0 HP로 누워 있지만 다시 일어날 것(트롤): 불·산을 맞았으면 끝, 아니면 아직 싸움이다
			if c.get_meta("regen_blocked", false):
				charred.append(c)
			else:
				foes_alive = true
			continue
		if c.dead or c.is_down():
			continue
		if c.team == "party":
			party_alive = true
		elif c.team == "enemy":
			foes_alive = true
	# 다음 라운드에 들어올 적(구역 밖에서 맞고 달려오는 무리·불러낸 것)이 남아 있으면 아직 끝나지 않았다(2026-12-25, 기획서 A2)
	for c: Node in _pending:
		if is_instance_valid(c) and c.team == "enemy" and not c.dead and not c.is_down():
			foes_alive = true
	# 전멸은 활성 파티 전원이 죽거나 쓰러졌을 때(7단계). 구역 밖 파티원이 서 있으면 전투가 이어진다.
	for c: Node in world.get("party", []):
		if not c.dead and not c.is_down():
			party_alive = true
	if not party_alive:
		TimeLoop.update(world)
		if TimeLoop.is_open(world):
			TimeLoop.rewind(world)  # 되풀이 속에서는 쓰러진 것도 없던 일이 된다
			return true
		end_combat("defeat")
		return true
	if not foes_alive:
		for c: Node in charred:
			Resolver._die(c, "재생하지 못하고 0 HP")
		if not in_combat:
			return true  # 죽음이 전투를 이미 끝냈다
		end_combat("victory")
		return true
	return false


func _in_zone(c: Node) -> bool:
	var grid: Node = world["grid"]
	for cell in grid.occupied_cells(c):
		if zone in grid.zones(cell):
			return true
	return false


## 구역 밖 파티원이 구역에 들어오면 다음 라운드에 합류. 참가한 적이 구역을 벗어나면 이탈.
func _on_enter_tile(c: Object, _cell: Vector2i) -> void:
	if mode != "combat" or not world["grid"].has_creature(c):
		return
	if c.team == "party" and ZoneEscape.check(world):
		return
	if c in order:
		# 이탈은 도주하는 적만(메타 fleeing). 쫓아 나가는 적은 구역 밖에서도 참가자다(9단계 악용 5).
		if c.team == "enemy" and c.get_meta("fleeing", false) and not _in_zone(c):
			leave(c)
	elif _in_zone(c) and c.team == "party" and not c in _pending and not c.has_meta("marching"):
		_pending.append(c)


## 구역 밖에서 공격하는 등 적대 행동을 하면 참가한다(다음 라운드부터).
func notify_hostile_action(c: Node) -> void:
	if mode == "combat" and not c in order and not c in _pending:
		_pending.append(c)


## 전투 중 새로 나타난 생물(소환체 등)은 다음 라운드부터 참가한다.
func add_participant(c: Node) -> void:
	if in_combat and not c in order and not c in _pending:
		_pending.append(c)


func leave(c: Node) -> void:
	order.erase(c)
	for g: Array in groups:
		g.erase(c)
	check_end()


# ======================================================================
# 턴
# ======================================================================

func current_group() -> Array:
	if group_index >= groups.size():
		return []
	return groups[group_index].filter(func(c: Node) -> bool: return not c.dead and not _done.has(c))


func is_current(c: Node) -> bool:
	return c in current_group()


func _begin_group() -> void:
	_done.clear()
	Arena.update(world)
	TimeLoop.update(world)
	Boss.update(world)  # 우두머리 단계 전환·수호막(boss.gd)
	while group_index < groups.size():
		var alive: Array = groups[group_index].filter(func(c: Node) -> bool: return not c.dead)
		if not alive.is_empty():
			for c: Node in alive:
				begin_turn(c)
			# 턴 시작 처리 중 모두 죽거나 끝났으면 다음 묶음으로
			if not current_group().is_empty() or not in_combat:
				return
		group_index += 1
	_end_round()


## 턴 시작(3단계 턴 순서 2): 반응 회복 → 턴 시작 효과(표면·연소) → 사망 내성 → 재충전 쿨다운 −1.
func begin_turn(c: Node) -> void:
	if Retreat.on_turn(world, c):
		return  # 물러나겠다던 이가 떠났다(retreat.gd mercy)
	c.set_meta("acting", true)  # 자기 턴(넘어지면 턴이 끝나는 판정 — BG3)
	if c.has_meta("not_acted_yet"):
		c.remove_meta("not_acted_yet")
	c.refresh_reaction()
	for other: Node in world["grid"].creatures():
		if other.extra_modifiers.is_empty():
			continue  # 렉 줄이기 5차: 생물 수² 번 배열 복사를 건너뜀
		for m in other.extra_modifiers.duplicate():
			if m.get("until_turn_start_of") == c:
				other.extra_modifiers.erase(m)
	c.reset_turn()
	if world.get("surfaces") != null:
		world["surfaces"].creature_turn_start(c)
	Resolver.start_turn(c, {"in_combat": in_combat})
	c.tick_conditions("start_turn")  # tick start_turn 상태(BG3 냉기·빙결·감전): 턴 시작 효과 뒤 지속시간 −1
	load("res://scripts/rules/spellcasting.gd").on_turn_start(world, c)
	for k: String in c.cooldowns.keys():
		c.cooldowns[k] = maxi(int(c.cooldowns[k]) - 1, 0)
	if not c.has_flag("cannot_act"):
		c.reset_turn()  # 턴 시작 효과로 바뀐 상태(넘어짐·연소 등)를 반영
		c.turn["movement"] = c.speed()
		if c.has_condition("prone") and c.speed() > 0 and not c.is_incapacitated():
			load("res://scripts/rules/combat.gd").stand_up(c)  # BG3: 턴 시작에 남은 이동력 절반으로 일어선다
		load("res://scripts/rules/primal.gd").turn_start(world, c)
		if c.has_cap("light_bound") and load("res://scripts/rules/shadow.gd").frozen_at(world["grid"], world["grid"].cell_of(c)):
			# 빛에 묶임(2026-12-18 — 호박 망령): 밝은 칸(그림자 칸은 광원이 비출 때만)에서 턴을 시작하면 굳는다(반응도)
			c.turn["action"] = 0
			c.turn["bonus"] = 0
			c.turn["movement"] = 0
			c.turn["reaction"] = 0
			Dice.log_text("%s: 빛 속에서 굳었다" % c.label())
		if c.has_cap("dread_ambusher") and round_number == 1:
			c.turn["movement"] = int(c.turn.get("movement", 0)) + 2  # 공포의 매복자(어둠 추적자, BG3): 첫 턴 이동 +2칸·추가 공격 1회(+1d8)
			c.turn["dread_ambush"] = true
		for m in c.modifier_entries():
			var e: Dictionary = m["effect"]
			if e["type"] == "grant_action" and e.get("action", "") == "haste_action" and not c.is_incapacitated():
				c.turn["action"] = int(c.turn.get("action", 0)) + 1  # Haste: 추가 행동(공격 1회·질주·이탈·숨기·활용)
				c.turn["surge_actions"] = int(c.turn.get("surge_actions", 0)) + 1
	load("res://scripts/rules/item_traits.gd").on_turn_start(c)
	if mode == "combat":
		load("res://scripts/rules/name_theft.gd").turn_start(world, c)  # 이름을 부르는 왕
		MonsterTraits.turn_start(world, c)  # 다시 떠오르기·공포 오라
		Boss.turn_start(world, c)  # 예고 공격이 떨어지고 새로 예고한다


## 턴 끝(3단계 턴 순서 4): 턴 종료 효과 → 상태 지속시간 감소. 기습은 첫 턴이 끝나면 풀린다.
func end_turn(c: Node) -> void:
	EventBus.on_turn_end.emit(c)
	if in_combat and c.has_meta("monster"):
		MonsterTraits.turn_end(world, c)  # 불꽃 오라
	load("res://scripts/rules/item_traits.gd").fire("turn_end", c)
	# 분노(원문): 이번 턴에 적을 공격·내성 강요·분노 연장을 하지 않았거나 무력화면 끝난다
	if c.has_condition("raging") and ((not c.turn.get("rage_kept", false) and not c.has_meta("rage_damaged")) or c.is_incapacitated()):
		c.remove_condition("raging")
		Dice.log_text("%s: 분노가 끝났다" % c.label())
	if c.has_meta("rage_damaged"):
		c.remove_meta("rage_damaged")
	if c.dead and not c.has_meta("died_round"):
		c.set_meta("died_round", round_number)
	if c.has_cap("self_restoration") and not c.dead:
		for cid: String in ["charmed", "frightened", "poisoned"]:
			if c.has_condition(cid):
				c.remove_condition(cid)  # 자기 회복(몽크 10레벨): 턴 끝마다 매혹·공포·중독 중 하나
				Dice.log_text("%s 자기 회복: %s 해제" % [c.label(), cid])
				break
	c.tick_conditions()
	if c.has_meta("acting"):
		c.remove_meta("acting")
	for m in c.extra_modifiers.duplicate():
		if m.has("turn_ends_left"):
			m["turn_ends_left"] -= 1
			if m["turn_ends_left"] <= 0:
				c.extra_modifiers.erase(m)
	for other: Node in world["grid"].creatures():
		for m in other.extra_modifiers.duplicate():
			if m.get("expires_after_turn_end_of") == c:
				m["turn_end_count"] = int(m.get("turn_end_count", 1)) - 1
				if m["turn_end_count"] <= 0:
					other.extra_modifiers.erase(m)
	load("res://scripts/rules/spellcasting.gd").on_turn_end(world, c)
	_done[c] = true
	SummonLife.on_turn_end(world, c)
	if not in_combat:
		return
	if mode == "combat" and (check_end() or ZoneEscape.check(world)):
		return
	if mode == "combat":
		March.after_turn(world)
		if mode != "combat":
			return
	if mode == "combat" and not Legendary.after_turn(world, c).is_empty() and check_end():
		return  # 우두머리의 전설적 행동(legendary.gd)
	if current_group().is_empty():
		group_index += 1
		_begin_group()


func _end_round() -> void:
	EventBus.on_round_end.emit()
	if round_number == 1:
		for c: Node in world["grid"].creatures():
			c.remove_condition("surprised")  # BG3: 기습당함은 첫 라운드 끝까지(그 라운드 반응도 없다)
	if world.get("surfaces") != null:
		world["surfaces"].end_round()
	if mode == "combat" and TimeLoop.round_end(world):
		return
	round_number += 1
	if mode == "combat" and HoldOut.round_start(world):
		check_end()
		if mode != "combat":  # 마지막 적이 물러나며 이미 끝났을 수 있다(retreat → leave)
			return  # 다 버텼다(hold_out.gd)
	if mode == "combat":
		var risen := March.round_start(world)
		if mode != "combat":
			return  # 마지막 등이 라운드 끝에 닿았다
		_pending.append_array(risen)
		_pending.append_array(Encounters.round_start(world))  # 때가 된 증원은 이 라운드부터
	for c: Node in _pending:
		if not c.dead:
			roll_initiative(c)
			c.refresh_reaction()
			order.append(c)
	_pending.clear()
	order = order.filter(func(c: Node) -> bool: return not c.dead)
	_sort_order()
	if mode == "combat" and check_end():
		return
	CaveIn.round_start(world)  # 내려앉는 천장(감방 복도)
	Trials.round_start(world)  # 거울 속의 나
	Arena.round_start(world)  # 도는 그림자·무너지는 고리(보스 싸움터)
	if mode == "combat" and check_end():
		return
	EventBus.on_round_start.emit()
	group_index = 0
	_begin_group()


# ======================================================================
# 실시간
# ======================================================================

## 탐험 중 6초 틱: 모든 생물에게 턴 시작·끝 처리, 표면 라운드 끝(3단계 라운드 시간).
func tick() -> void:
	if tick_start():
		tick_step(1 << 30)


## 나눠 도는 틱(렉 줄이기 5차 — 2026-12-20): 화면은 tick_start 뒤 프레임마다 tick_step(n)으로 생물 n마리씩(생물 50이면 한 번에 3.5밀리초가 한 프레임에 몰렸다).
## 규칙 결과는 tick()과 같다 — 순서·처리 그대로, 사이에 전투가 시작되면 남은 생물은 건너뛴다(전투가 턴을 새로 시작).
var _tick_queue: Array = []
var _tick_live := false


func tick_start() -> bool:
	if _tick_live:
		tick_step(1 << 30)  # 나눠 돌던 틱이 남았으면 먼저 끝낸다(쉬기·기다리기가 한 번에 틱을 부를 때)
	if in_combat:
		return false
	EventBus.on_round_start.emit()
	_tick_queue = world["grid"].creatures()
	_tick_queue.reverse()  # 뒤에서 꺼내므로 원래 순서대로
	_tick_live = true
	return true


func tick_pending() -> bool:
	return _tick_live


## n마리 처리. 틱이 끝나면(또는 전투로 끊기면) true
func tick_step(n: int) -> bool:
	if not _tick_live:
		return true
	if in_combat:
		_tick_queue.clear()
		_tick_live = false
		return true
	while n > 0 and not _tick_queue.is_empty():
		var c: Node = _tick_queue.pop_back()
		if not is_instance_valid(c) or c.dead:
			continue
		begin_turn(c)
		EventBus.on_turn_end.emit(c)
		c.tick_conditions()
		SummonLife.on_turn_end(world, c)
		n -= 1
	if not _tick_queue.is_empty():
		return false
	_tick_live = false
	if world.get("surfaces") != null:
		world["surfaces"].end_round()
	EventBus.on_round_end.emit()
	return true
