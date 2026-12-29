extends RefCounted
## 휴식·캠프(룰북 7단계). 상태 없음 — 파티 상태는 world에.
##   world["short_rests_left"]: 긴 휴식 사이 남은 짧은 휴식(기본 2)
##   world["party_resources"]["camp_supplies"]: 보급품 수치(Create Food and Water 등) + 소지품 음식의 camp_supplies
##   캠프 서비스(부활 200gp·재분배 100gp): 파티 금화를 모아 낸다(고른 캐릭터 먼저)
##   world["inspiration"]: 파티 공용 영감(최대 4)

const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")

const SHORT_RESTS := 2
const LONG_REST_SUPPLIES := 40  # 보통 난이도 값 — 실제로는 난이도마다(Difficulty.supplies, 룰북 7단계 40·80)
const Difficulty := preload("res://scripts/rules/difficulty.gd")
const Bonds := preload("res://scripts/rules/bonds.gd")
const SHORT_REST_TURNS := 600  # 1시간 = 600턴: 100턴 이하 지속 효과가 모두 끝난다
const REVIVE_GP := 200
const RESPEC_GP := 100
const INSPIRATION_MAX := 4


## 그 자리에서 하룻밤 쉴 수 있는 방(맵 "bunks": 구역 id 목록 — 감방 의무실). 캠프로 가지 않고 여기서 긴 휴식.
static func bunk(world: Dictionary, c: Node) -> bool:
	var g: Node = world["grid"]
	if c == null or not g.has_creature(c):
		return false
	var here: PackedStringArray = g.zones(g.cell_of(c))
	return RulesDB.get_entry("map", str(world.get("map_id", ""))).get("bunks", []).any(func(z: String) -> bool: return here.has(z))


## 휴식할 수 없는 이유("" = 가능): 전투 중, 적이 의심 단계 이상.
static func blocked_reason(world: Dictionary, party: Array) -> String:
	if world.get("turns") != null and world["turns"].in_combat:
		return "전투 중에는 쉴 수 없다"
	for o: Node in world["grid"].creatures():
		if o.dead or o.team == "party":
			continue
		for p: Node in party:
			if o.awareness.get(p, {}).get("state", "") != "":
				return "적이 경계하고 있다"
	return ""


# ---------- 짧은 휴식 ----------

## 짧은 휴식: 긴 휴식 사이 2회, 활성 파티원 HP를 최대치 절반만큼 회복, 짧은 휴식 자원 회복, 1시간 경과.
## 예지 주사위 굴리기(예지술)
static func roll_portent(c: Node, n: int) -> Array:
	var out: Array = []
	for i in maxi(0, n):
		out.append(Dice.die(20))
	if n > 0:
		Dice.log_text("%s 예지: %s" % [c.label(), str(out)])
	return out


static func short_rest(world: Dictionary, party: Array) -> Dictionary:
	var why := blocked_reason(world, party)
	if why == "" and int(world.get("short_rests_left", SHORT_RESTS)) <= 0:
		why = "짧은 휴식을 모두 썼다"
	if why != "":
		return {"ok": false, "reason": why}
	world["short_rests_left"] = int(world.get("short_rests_left", SHORT_RESTS)) - 1
	pass_time(world, SHORT_REST_TURNS)
	for c: Node in party:
		if c.dead:
			continue
		_heal_to(c, c.hp_max if c.has_cap("short_rest_full_heal") else mini(c.hp_max, c.hp + c.hp_max / 2))  # 불굴: 전부
		c.remove_meta("hand_seen")  # 마법사의 손이 다시 보이지 않는다(짧은 휴식)
		SpellPrep.open_window(c, "short")  # 주문 암기(능력 태그 prepare_swap_short_rest): 1개 교체
		for id: String in c.get_meta("spent_innate", {}).keys():
			if str(c.get_meta("spent_innate")[id][1]) == "short":
				c.get_meta("spent_innate").erase(id)  # 벗어 둔 장비의 주문 횟수도 함께 찬다
		for id: String in c.resources:
			var r: Dictionary = c.resources[id]
			match r.get("recharge", ""):
				"short":
					r["current"] = r["max"]
				"short_one":
					r["current"] = mini(r["max"], r["current"] + 1)
		if c.has_cap("improved_abjuration") and c.resources.has("arcane_ward"):
			c.resources["arcane_ward"]["current"] = int(c.resources["arcane_ward"]["current"]) + c.feature_level("improved_abjuration")  # 향상된 방호
		if c.has_cap("expert_divination") and c.resources.has("portent_dice"):
			var pv: Array = c.get_meta("portent_values", []).duplicate()
			var miss: int = int(c.resources["portent_dice"]["max"]) - pv.size()
			pv.append_array(roll_portent(c, miss))  # 숙련된 예언(BG3 예언 과제 단순화): 짧은 휴식에 쓴 주사위를 새로
			c.set_meta("portent_values", pv)
			c.resources["portent_dice"]["current"] = pv.size()
		# 능력 태그 sorcerous_restoration(소서러 마법 회복): 짧은 휴식 뒤 마법 점수를 레벨 절반까지, 긴 휴식마다 1회(자동)
		if c.has_cap("sorcerous_restoration") and c.resource("sorcerous_restoration") > 0 and c.resources.has("sorcery_points"):
			var sp: Dictionary = c.resources["sorcery_points"]
			if int(sp["current"]) < int(sp["max"]):
				sp["current"] = mini(int(sp["max"]), int(sp["current"]) + c.level / 2)
				c.spend_resource("sorcerous_restoration")
	EventBus.on_short_rest.emit()
	load("res://scripts/rules/tutor.gd").did(world, "short_rest")
	Dice.log_text("짧은 휴식(남은 %d회)" % world["short_rests_left"])
	return {"ok": true}


# ---------- 긴 휴식 ----------

## 보급품을 찾는 가방: 파티·쉬는 동료의 소지품과 캠프 보관함(BG3: 캠프에서는 모두의 음식을 쓴다).
static func _bags(world: Dictionary) -> Array:
	var out: Array = []
	for c: Variant in world.get("party", []) + world.get("roster", []):
		if c is Node and is_instance_valid(c):
			out.append(c.inventory)
	if not world.has("stash"):
		world["stash"] = {}
	out.append(world["stash"])
	return out


static func supplies(world: Dictionary) -> int:
	var total := int(world.get("party_resources", {}).get("camp_supplies", 0))
	for bag: Dictionary in _bags(world):
		for item: String in bag:
			total += int(RulesDB.get_entry("item", item).get("camp_supplies", 0)) * int(bag[item])
	return total


## 보급품을 쓴다: 주문으로 만든 보급품 → 음식(값이 작은 것부터, 보관함 먼저).
static func _spend_supplies(world: Dictionary, need: int) -> void:
	var pr: Dictionary = world.get("party_resources", {})
	var from_pool := mini(need, int(pr.get("camp_supplies", 0)))
	if from_pool > 0:
		pr["camp_supplies"] = int(pr["camp_supplies"]) - from_pool
		need -= from_pool
	var foods: Array = []
	var bags := _bags(world)
	bags.push_front(bags.pop_back())  # 보관함 먼저
	for bag: Dictionary in bags:
		for item: String in bag:
			var v := int(RulesDB.get_entry("item", item).get("camp_supplies", 0))
			if v > 0:
				foods.append([v, item, bag])
	foods.sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])
	for f: Array in foods:
		var bag: Dictionary = f[2]
		while need > 0 and int(bag.get(f[1], 0)) > 0:
			bag[f[1]] = int(bag[f[1]]) - 1
			if int(bag[f[1]]) <= 0:
				bag.erase(f[1])
			need -= int(f[0])


## 파티 전멸(7단계): 활성 파티 전원이 죽거나 쓰러졌다 → 게임 오버(마지막 저장으로). 탐험 중 함정·낙하도(감사 D-17).
static func party_wiped(party: Array) -> bool:
	return not party.is_empty() and party.all(func(c: Node) -> bool: return not is_instance_valid(c) or c.dead or c.is_down())


## 긴 휴식: 캠프 불가 구역이 아니어야 한다(Tiny Hut이면 가능). 보급품 40이면 전부 회복,
## 모자라면 부분 휴식(HP·슬롯 최대치 절반까지, 짧은 휴식 충전 없음). 쉬는 동료(roster)도 긴 휴식은 받는다.
## opts: {"tiny_hut": bool, "partial": bool(보급품이 있어도 부분 휴식을 고름), "roster": [쉬는 동료]}
static func long_rest(world: Dictionary, party: Array, opts: Dictionary = {}) -> Dictionary:
	var why := blocked_reason(world, party)
	if why != "":
		return {"ok": false, "reason": why}
	var grid: Node = world["grid"]
	# 긴 휴식 = 캠프로 이동. 캠프 불가 판정은 휴식을 부르는 리더의 칸으로 한다(파티는 함께 캠프로 간다).
	var hut: Dictionary = world.get("tiny_hut", {})
	if not hut.is_empty() and Spellcasting.instances.has(hut.get("instance", -1)):
		opts["tiny_hut"] = true  # Tiny Hut이 서 있으면 캠프 불가 구역에서도
	if not opts.get("tiny_hut", false):
		var caller: Node = opts.get("caller", world["explore"].leader if world.get("explore") != null else null)
		if caller == null or caller.dead:
			for p: Node in party:
				if not p.dead:
					caller = p
					break
		if caller != null and grid.has_flag(grid.cell_of(caller), "no_camp"):
			return {"ok": false, "reason": load("res://scripts/rules/travel.gd").no_camp_reason(world)}
	var full: bool = supplies(world) >= Difficulty.supplies(world) and not opts.get("partial", false)
	if world.get("rest_owed", false):  # 점등인에게 하룻밤을 빚졌다(brand.gd): 이번 밤은 반만 쉰다
		full = false
		world.erase("rest_owed")
	if full:
		_spend_supplies(world, Difficulty.supplies(world))
	pass_time(world, -1)
	load("res://scripts/rules/nonlethal.gd").wake_all(world)
	load("res://scripts/rules/talk_tokens.gd").clear_spells(world)  # 매혹·변장·짐승의 말 등 주문이 연 대화
	for f: String in world.get("flags", {}).keys():
		if f.begins_with("wait_"):  # 하룻밤 뒤에 이어지는 이야기(동료의 갈등 등)
			world["flags"].erase(f)
	var everyone: Array = party.duplicate()
	everyone.append_array(opts.get("roster", world.get("roster", [])))  # 쉬는 동료도 긴 휴식은 받는다(7단계)
	for c: Node in everyone:
		if c.dead:
			continue
		c.temp_hp = 0
		c.remove_meta("spent_innate")
		if c.has_meta("hp_max_lost"):
			c.hp_max += int(c.get_meta("hp_max_lost"))  # 생명 흡수로 줄어든 최대 HP는 긴 휴식에 돌아온다(7단계)
			c.remove_meta("hp_max_lost")
		c.death_saves = {"successes": 0, "failures": 0}
		SpellPrep.open_window(c, "long")  # 준비 주문 교체 창(다음 전투까지)
		for sk: String in c.get_meta("temp_skills", []):
			c.skill_bonuses.erase(sk)  # 시대에 대한 지식(지식 영역): 긴 휴식까지
		c.set_meta("temp_skills", [])
		for sn: String in c.get_meta("temp_senses", []):
			c.senses.erase(sn)  # 셋째 눈: 긴 휴식까지
		c.set_meta("temp_senses", [])
		c.remove_meta("intimidation_resisted")  # 위협적인 존재감을 버텨 낸 기록: 긴 휴식까지
		if c.has_meta("base_darkvision"):
			c.darkvision_tiles = int(c.get_meta("base_darkvision"))
			c.remove_meta("base_darkvision")
		if c.has_cap("cosmic_omen"):
			c.set_meta("omen", "weal" if Dice.die(20) % 2 == 0 else "woe")
		if c.has_cap("tranquillity"):
			for m in c.extra_modifiers.duplicate():
				if str(m.get("source", "")) == "tranquillity":
					c.extra_modifiers.erase(m)
			c.extra_modifiers.append({"effect": {"type": "modify", "stat": "sanctuary", "dc": 8 + c.proficiency_bonus + c.ability_mod("wis")},
				"turns_left": -1, "source": "tranquillity"})  # 평온(열린 손 11레벨, BG3): 긴 휴식 뒤 공격할 때까지 성역
		if c.has_cap("portent"):
			c.set_meta("portent_values", roll_portent(c, c.resources.get("portent_dice", {}).get("max", 2)))  # 예지: 긴 휴식에 새로 굴린다
		if c.has_meta("beast_form"):
			load("res://scripts/rules/effects/wild_shape.gd").revert(c)  # 야생 형상은 긴 휴식까지(레벨 절반 시간)
		if full:
			_heal_to(c, c.hp_max)
			for id: String in c.resources:
				c.resources[id]["current"] = c.resources[id]["max"]
		else:
			_heal_to(c, maxi(c.hp, c.hp_max / 2))
			for id: String in c.resources:
				var r: Dictionary = c.resources[id]
				if id.begins_with("spell_slot_") or id.begins_with("pact_slot_"):
					r["current"] = maxi(r["current"], int(r["max"]) / 2)
	if full:
		world["short_rests_left"] = SHORT_RESTS
	load("res://scripts/rules/shop.gd").restock(world)  # 상인 금화가 다시 찬다(BG3)
	# 능력 태그 long_rest_inspiration(인간 '기지'): 긴 휴식 때 공용 영감 +1(5단계)
	for c: Node in party if full else []:
		if not c.dead and c.has_cap("long_rest_inspiration"):
			add_inspiration(world, 1)
	load("res://scripts/rules/table_games.gd").new_day(world)
	for f: Callable in world.get("on_long_rest", []):
		if f.is_valid():
			f.call()
	world["on_long_rest"] = []
	# 긴 휴식에 사라지는 아이템(아이템 데이터 expires: long_rest — 맛있는 열매)
	if world.has("grid"):
		for o: Node in world["grid"].creatures():
			if o.has_meta("controlled_from_team"):
				o.team = str(o.get_meta("controlled_from_team"))  # 언데드 조종(맹세파기자): 긴 휴식까지
				o.remove_meta("controlled_from_team")
	var bags := _bags(world)
	for c: Node in everyone:
		if not c.inventory in bags:
			bags.append(c.inventory)
	for inv: Dictionary in bags:
		for item: String in inv.keys():
			if str(RulesDB.get_entry("item", item).get("expires", "")) == "long_rest":
				inv.erase(item)
	EventBus.on_long_rest.emit()
	load("res://scripts/rules/tutor.gd").did(world, "long_rest")
	Dice.log_text("긴 휴식%s" % ("" if full else "(부분)"))
	var rd := rest_dialogue(world)
	if rd != "" and not world.has("pending_dialogue"):
		var seats: Dictionary = Bonds.seats(world, RulesDB.get_entry("dialogue", rd))
		world["pending_dialogue"] = {"id": rd, "npc": seats["npc"], "reason": "long_rest", "speaker": seats["speaker"]}  # 꿈·야영 장면(2026-12-15)
	return {"ok": true, "partial": not full}


## 긴 휴식 뒤 시작할 대화 id(없으면 ""). 대화 데이터의 on_long_rest.requires를 모두 만족하는 것 중 priority가 가장 큰 것.
## who가 있으면 그 동료가 곁에 있어야 하고, 같은 priority면 호감도가 높은 사람부터(bonds.gd).
static func rest_dialogue(world: Dictionary) -> String:
	var Dialogue: Variant = load("res://scripts/rules/dialogue.gd")
	var best := ""
	var best_p := -2147483648
	for d: Dictionary in RulesDB.entries("dialogue"):
		if not d.has("on_long_rest"):
			continue
		var r: Dictionary = d["on_long_rest"]
		var p := int(r.get("priority", 0)) * 1000
		if r.has("who"):
			if Bonds.present(world, str(r["who"])) == null:
				continue
			p += Bonds.Favor.value(world, str(r["who"]))
		if p > best_p and Dialogue.requires_met(world, r.get("requires", [])):
			best = str(d["id"])
			best_p = p
	return best


static func _heal_to(c: Node, value: int) -> void:
	if value > c.hp:
		c.hp = value
		c.stable = false
		c.death_saves = {"successes": 0, "failures": 0}
		c.remove_condition("unconscious")


# ---------- 시간 경과 ----------

## turns만큼 시간이 흐른다(-1 = 긴 휴식까지). 그 안에 끝나는 상태·수정치·집중·주문을 걷어낸다.
## '긴 휴식까지' 주문은 긴 휴식에서만, '영구'는 끝나지 않는다.
static func pass_time(world: Dictionary, turns: int) -> void:
	for id: int in Spellcasting.instances.keys():
		var inst: Dictionary = Spellcasting.instances[id]
		if not Spellcasting.in_world(inst, world):
			continue
		var spell := RulesDB.get_entry("spell", inst["spell"])
		var t: String = spell.get("duration", {}).get("type", "instant")
		var ends := t == "turns" or t == "instant" or (turns < 0 and t == "until_long_rest")
		if t == "turns" and turns >= 0:
			ends = int(spell["duration"]["turns"]) <= turns
		if ends:
			Spellcasting.end_instance(id)
	for c: Node in world["grid"].creatures():
		for cond in c.conditions.duplicate():
			var left: int = int(cond["turns_left"])
			if (left > 0 and (turns < 0 or left <= turns)) or (turns < 0 and cond.get("until_long_rest", false)):
				c.remove_condition(cond["id"])
		for m in c.extra_modifiers.duplicate():
			var left: int = int(m.get("turns_left", -1))
			if (left > 0 and (turns < 0 or left <= turns)) or (turns < 0 and m.get("until_long_rest", false)):
				c.extra_modifiers.erase(m)
		if not c.concentration.is_empty():
			var left: int = int(c.concentration.get("turns_left", -1))
			if turns < 0 or (left > 0 and left <= turns):
				c.break_concentration("시간 경과")
	if world.get("surfaces") != null and turns != 0:
		world["surfaces"].expire_timed(turns)


# ---------- 영감 ----------

## 공용 영감(최대 4). 이미 가득이면 넘친 만큼 돌려준다(경험치로 바꿀 몫).
static func add_inspiration(world: Dictionary, n: int) -> int:
	var cur := int(world.get("inspiration", 0))
	var after := mini(INSPIRATION_MAX, cur + n)
	world["inspiration"] = after
	return n - (after - cur)


# ---------- 캠프 서비스 ----------

static func gold(world: Dictionary) -> int:
	return Interact.count(world, "gold")


## 캠프 부활(200gp, 시간 제한 없음): HP 1로 되살린다.
static func camp_revive(world: Dictionary, c: Node) -> Dictionary:
	if not c.dead:
		return {"ok": false, "reason": "죽지 않았다"}
	if not Interact.take(world, "gold", REVIVE_GP):
		return {"ok": false, "reason": "골드가 모자란다"}
	c.dead = false
	c.hp = 1
	c.stable = false
	c.death_saves = {"successes": 0, "failures": 0}
	c.remove_condition("unconscious")
	return {"ok": true}


## 재분배(캠프지기 100gp — BG3 룰북 7단계): 새 1레벨 명세로 다시 만든다. 경험치(파티 공용)는 그대로라
## 레벨 업 창으로 지금 레벨까지 다시 올린다. 장비·소지품·이름은 남고, HP·자원은 가득. 전투 중·죽은 사람은 안 된다.
static func respec(world: Dictionary, c: Node, spec: Dictionary) -> Dictionary:
	if c.dead or (world.get("turns") != null and world["turns"].in_combat):
		return {"ok": false, "reason": "지금은 다시 고를 수 없다"}
	var Builder: Variant = load("res://scripts/rules/character_builder.gd")
	var s := spec.duplicate(true)
	var old: Dictionary = c.get_meta("spec", {})
	if old.has("equipment"):
		s["equipment"] = old["equipment"].duplicate()
	elif not c.equipment.is_empty():
		s["equipment"] = c.equipment.duplicate()
	s.erase("auto_armor")
	s["team"] = c.team
	var errs: PackedStringArray = Builder.validate(s)
	if not errs.is_empty():
		return {"ok": false, "reason": errs[0]}
	if not Interact.take(world, "gold", RESPEC_GP):
		return {"ok": false, "reason": "골드가 모자란다"}
	Builder.reapply(c, s)
	c.hp = c.hp_max
	for id: String in c.resources:
		c.resources[id]["current"] = c.resources[id]["max"]
	Dice.log_text("%s: 재분배 — 1레벨부터 다시" % c.label())
	return {"ok": true}
