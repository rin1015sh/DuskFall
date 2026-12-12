extends RefCounted
## 판정에 끼어드는 클래스·재주 기능 — 고무·영웅심·운·예언·비전 보호막·원소 약화·성역·거울상·매혹 대항 등.
## resolver.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Resolver.

const Features := preload("res://scripts/rules/features.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const ResolverHit := preload("res://scripts/rules/resolver_hit.gd")


## 바드의 영감(상태 bardic_inspiration, params.die): 실패한 d20 시험에 자동으로 굴려 더하고 사라진다(BG3식 자동). 더한 값.
static func inspire(c: Node) -> int:
	var inst: Dictionary = c.condition_instance("bardic_inspiration")
	if inst.is_empty():
		return 0
	var n: int = Dice.roll(str(inst.get("params", {}).get("die", "1d6")), "바드의 영감")["total"]
	c.remove_condition("bardic_inspiration")
	Dice.log_text("%s: 바드의 영감 +%d" % [c.label(), n])
	return n


## 반응 대항 매혹(능력 태그 countercharm을 caps로 준 것만 — 바드 대항 매혹은 2026-12-06부터 BG3식 행동 effects/countercharm.gd): 자신 또는 6칸 안 생물이 매혹·공포를 거는 효과의 내성에 실패하면
## 반응으로 유리하게 다시 굴린다(반응 설정을 따른다 — 자동 기본).
static func _countercharm(creature: Node, res: Dictionary, opts: Dictionary) -> void:
	var against: Array = opts.get("against_conditions", [])
	if not ("charmed" in against or "frightened" in against):
		return
	var rq: Node = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid"):
		return
	var grid: Node = rq.world["grid"]
	if not grid.creatures().has(creature):
		return
	for b: Node in grid.creatures():
		if b.dead or not b.caps.has("countercharm") or not b.can_react() or (b != creature and b.is_hostile_to(creature)):
			continue
		if b != creature and grid.distance_between(b, creature) > 6:
			continue
		Features.offer_reaction(b, "countercharm", {"target": creature}, func() -> void:
			b.turn["reaction"] = 0
			var d := luck(creature, Dice.d20(1, "%s 대항 매혹" % creature.label()))
			res["natural"] = d["natural"]
			res["total"] = int(d["natural"]) + int(res["bonus"]) + Resolver.roll_bonus_dice(creature, "saving_throw")
			res["success"] = res["total"] >= int(res["dc"])
			Dice.log_text("%s 대항 매혹(%s): %d → %s" % [creature.label(), b.label(), res["total"], "성공" if res["success"] else "실패"]))
		return


static func heroic(c: Node) -> bool:
	for a in c.active_conditions():
		if a["def"].get("flags", {}).get("reroll_failed_d20", false):
			c.remove_condition(a["id"])
			Dice.log_text("%s: 영웅적 영감 — 다시 굴린다" % c.label())
			return true
	return false


## 믿음직한 재능(능력 태그 reliable_talent): 숙련 기능 판정의 d20 9 이하를 10으로(자연 1·20 판정은 원래 눈으로).
static func _reliable(c: Node, skill: String, natural: int) -> int:
	if skill != "" and c.skill_bonuses.has(skill) and c.has_cap("reliable_talent"):
		return maxi(natural, 10)
	return natural


## 능력 태그 dark_ones_blessing(악마 후원자): 적을 0 HP로 만들면(또는 2칸 안에서 누가 만들면) 임시 HP = 매력 + 워락 레벨(최소 1).
static func _dark_ones_blessing(target: Node, opts: Dictionary) -> void:
	var cands: Array = []
	var atk: Variant = opts.get("attacker")
	if atk is Node and atk.has_cap("dark_ones_blessing"):
		cands.append(atk)
	var rq: Node = EventBus.reaction_queue
	if rq != null and is_instance_valid(rq) and rq.world.has("grid"):
		var grid: Node = rq.world["grid"]
		if grid.creatures().has(target):
			for o: Node in grid.creatures():
				if o != target and not o.dead and o.has_cap("dark_ones_blessing") and not o in cands and grid.distance_between(o, target) <= 2:
					cands.append(o)
	for o: Node in cands:
		if o.is_hostile_to(target):
			Resolver.grant_temp_hp(o, maxi(1, o.ability_mod("cha") + o.feature_level("dark_ones_blessing")))
			Dice.log_text("%s 어둠의 축복: 임시 HP" % o.label())


## 0 HP가 된 생물의 상태 중 transfer_on_drop이 있는 것은 건 시전자가 볼 수 있는 가장 가까운 적(range 칸 안)에게 옮긴다(사냥꾼의 표식).
static func _transfer_on_drop(target: Node) -> void:
	for a in target.active_conditions():
		var tr: Dictionary = a["def"].get("transfer_on_drop", {})
		var caster: Variant = a["instance"].get("source")
		if tr.is_empty() or not (caster is Node) or caster.dead:
			continue
		var inst_id: Variant = a["instance"].get("params", {}).get("instance")
		var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
		if inst_id == null or not Sp.instances.has(inst_id):
			continue
		var world: Dictionary = Sp.instances[inst_id]["world"]
		if not world.has("grid"):
			continue
		var grid: Node = world["grid"]
		var best: Node = null
		var best_d := 1 << 20
		for o: Node in grid.creatures():
			if o == target or o.dead or o.hp <= 0 or not caster.is_hostile_to(o) or not grid.can_see(caster, o):
				continue
			var dd: int = grid.distance_between(caster, o)
			if dd <= int(tr["range"]) and dd < best_d:
				best_d = dd
				best = o
		target.remove_condition(str(a["id"]))
		if best != null:
			best.apply_condition(str(a["id"]), int(a["instance"].get("turns_left", -1)), caster, a["instance"].get("params", {}).duplicate())
			Dice.log_text("%s → %s로 옮김" % [a["def"]["name"]["ko"], best.label()])


## 예지(예언학파, 능력 태그 portent — 반응 기능 portent, 반응은 쓰지 않음): 긴 휴식에 굴려 둔 d20(meta portent_values)으로
## 12칸 안 생물의 d20을 바꾼다. 자동: 적의 명중을 빗나감으로, 아군의 빗나감을 명중으로 바꿀 수 있는 가장 알맞은 눈을 쓴다.
static func _diviners(a: Node, b: Variant) -> Array:
	var rq: Node = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid") or EventBus.realtime:
		return []
	var grid: Node = rq.world["grid"]
	return grid.creatures().filter(func(o: Node) -> bool:
		return not o.dead and o.has_cap("portent") and o.resource("portent_dice") > 0 and not (o.get_meta("portent_values", []) as Array).is_empty() \
			and ((grid.creatures().has(a) and grid.distance_between(o, a) <= 12) or (b is Node and grid.creatures().has(b) and grid.distance_between(o, b) <= 12)))


static func _use_portent(o: Node, v: int, what: String) -> void:
	var vals: Array = o.get_meta("portent_values", []).duplicate()
	vals.erase(v)
	o.set_meta("portent_values", vals)
	o.spend_resource("portent_dice")
	Dice.log_text("%s 예지(%d): %s" % [o.label(), v, what])


static func _portent_attack(res: Dictionary) -> void:
	var attacker: Node = res["attacker"]
	var target: Node = res["target"]
	for o: Node in _diviners(attacker, target):
		var vals: Array = (o.get_meta("portent_values", []) as Array).duplicate()
		vals.sort()
		var need: int = int(res["ac"]) + int(res["ac_bonus"]) - (int(res["total"]) - int(res["natural"]))
		var pick := -1
		if o.is_hostile_to(attacker) and res["hit"] and not res["crit"]:
			for v: int in vals:
				if v < need and v != 20:
					pick = v  # 가장 큰 '빗나가는' 눈은 아끼지 않고 가장 작은 것을 쓴다
					break
		elif not o.is_hostile_to(attacker) and not res["hit"]:
			for v: int in vals:
				if v >= need and v != 1:
					pick = v
					break
		if pick < 0:
			continue
		var rq: Node = EventBus.reaction_queue
		if not rq.offer(o, "portent", {"attack": res}, func() -> void: pass):
			continue
		_use_portent(o, pick, "공격 굴림 → %d" % pick)
		res["total"] = int(res["total"]) - int(res["natural"]) + pick
		res["natural"] = pick
		Resolver._decide_hit(res)
		return


static func _portent_save(res: Dictionary, creature: Node, dc: int, src: Variant) -> void:
	if res.get("auto", false):
		return
	for o: Node in _diviners(creature, src):
		var vals: Array = (o.get_meta("portent_values", []) as Array).duplicate()
		vals.sort()
		var mod: int = int(res["total"]) - int(res["natural"])
		var pick := -1
		if not o.is_hostile_to(creature) and not res["success"]:
			for v: int in vals:
				if v + mod >= dc:
					pick = v
					break
		elif o.is_hostile_to(creature) and res["success"] and src is Node and not o.is_hostile_to(src):
			for v: int in vals:
				if v + mod < dc:
					pick = v
					break
		if pick < 0:
			continue
		var rq: Node = EventBus.reaction_queue
		if not rq.offer(o, "portent", {"save": res}, func() -> void: pass):
			continue
		_use_portent(o, pick, "내성 → %d" % pick)
		res["natural"] = pick
		res["total"] = pick + mod
		res["success"] = res["total"] >= dc
		return


## 비전 결계(방호학파, 능력 태그 arcane_ward — 자원 arcane_ward = 충전): 받는 피해를 충전만큼(최대 20) 막고 충전 1을 잃는다.
## 투사 결계(반응 trigger projected_ward): 6칸 안 아군이 피해를 받으면 반응으로 내 결계가 대신 막는다.
static func _arcane_ward(target: Node, total: int, out: Dictionary) -> int:
	if target.has_cap("arcane_ward") and target.resource("arcane_ward") > 0:
		var block := mini(total, mini(target.resource("arcane_ward"), 20))
		target.resources["arcane_ward"]["current"] = target.resource("arcane_ward") - 1
		out["ward_blocked"] = block
		Dice.log_text("%s 비전 결계: %d 막음" % [target.label(), block])
		return total - block
	var rq: Node = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid") or EventBus.realtime:
		return total
	var grid: Node = rq.world["grid"]
	if not grid.creatures().has(target):
		return total
	for o: Node in grid.creatures():
		if o == target or o.dead or o.is_hostile_to(target) or not o.can_react() or o.resource("arcane_ward") <= 0 or grid.distance_between(o, target) > 6:
			continue
		var fid: String = rq._trigger_feature(o, "projected_ward")
		if fid == "":
			continue
		var block2 := mini(total, mini(o.resource("arcane_ward"), 20))
		if rq.offer(o, fid, {"target": target}, func() -> void:
			o.turn["reaction"] = int(o.turn.get("reaction", 1)) - 1
			o.resources["arcane_ward"]["current"] = o.resource("arcane_ward") - 1
			Dice.log_text("%s 투사 결계: %s의 피해 %d 막음" % [o.label(), target.label(), block2])):
			out["ward_blocked"] = block2
			return total - block2
	return total


## 원소 누그러뜨리기(자연 영역, 반응 trigger ally_elemental_damage): 나 또는 6칸 안 아군이 산·냉기·화염·번개·천둥 피해를 받으면
## 반응으로 그 피해를 절반(저항). 자동 설정이면 그 종류 피해가 있을 때 쓴다.
static func _dampen_elements(target: Node, raw: Dictionary, opts: Dictionary) -> void:
	var kinds: Array = raw.keys().filter(func(t: String) -> bool: return t in ["acid", "cold", "fire", "lightning", "thunder"] and int(raw[t]) > 0 \
		and not target.resists(t) and not target.immune_to(t))
	var rq: Node = EventBus.reaction_queue
	if kinds.is_empty() or rq == null or not is_instance_valid(rq) or not rq.world.has("grid") or EventBus.realtime:
		return
	var grid: Node = rq.world["grid"]
	if not grid.creatures().has(target):
		return
	for o: Node in grid.creatures():
		if o.dead or o.is_hostile_to(target) or not o.can_react() or grid.distance_between(o, target) > 6:
			continue
		var fid: String = rq._trigger_feature(o, "ally_elemental_damage")
		if fid == "":
			continue
		if rq.offer(o, fid, {"target": target}, func() -> void:
			o.turn["reaction"] = int(o.turn.get("reaction", 1)) - 1
			for t: String in kinds:
				raw[t] = int(raw[t]) / 2
			Dice.log_text("%s 원소 누그러뜨리기: %s 피해 절반" % [o.label(), target.label()])):
			return


## 행운(하플링): d20 테스트의 자연 1은 다시 굴려 새 값을 쓴다.
static func luck(c: Node, d: Dictionary) -> Dictionary:
	if d["natural"] == 1 and c != null and c.has_cap("reroll_natural_1"):
		var again := Dice.die(20)
		Dice.log_text("%s 행운: 1 → %d" % [c.label(), again])
		d["natural"] = again
	return d


## 성역(Sanctuary): 보호받는 대상을 공격하려면 지혜 내성, 실패하면 그 공격을 잃는다.
static func _sanctuary(attacker: Node, target: Node) -> String:
	for m in target.modifier_entries():
		var e: Dictionary = m["effect"]
		if e["type"] == "modify" and e["stat"] == "sanctuary":
			var s := Resolver.saving_throw(attacker, "wis", int(e["dc"]), {"source": target})
			if not s["success"]:
				return "성역: 공격을 잃었다"
	return ""


## 거울 분신(Mirror Image): 명중하면 남은 분신마다 d6, 하나라도 3 이상이면 분신이 대신 맞는다.
## 공격자가 실명·진시야면 소용없다.
static func _mirror_image(attacker: Node, target: Node, res: Dictionary) -> void:
	var n: int = int(target.get_meta("mirror_images", 0))
	if n <= 0 or not res["hit"] or attacker.has_condition("blinded") or attacker.senses.has("truesight"):
		return
	for i in n:
		if Dice.die(6) >= 3:
			target.set_meta("mirror_images", n - 1)
			res["hit"] = false
			res["crit"] = false
			res["mirror_image"] = true
			Dice.log_text("%s의 분신이 대신 맞았다(남은 %d)" % [target.label(), n - 1])
			return


## 능력 판정. opts: {"skill": String, "bonus": int, "advantage": [], "disadvantage": [],
##   "requires_sight": bool, "social": bool, "other": Node}
## 자연 20 자동 성공, 자연 1 자동 실패(2단계 공통 처리 규칙 1).
## 혼돈의 물결(야생 마법 소서러, 상태 tides_of_chaos): 다음 공격·판정·내성 하나에 유리, 쓰면 끝.
static func _tides(c: Node, res: Dictionary) -> void:
	if c.has_condition("tides_of_chaos"):
		res["advantage"].append("혼돈의 물결")
		c.remove_condition("tides_of_chaos")


## 술꾼의 행운(술 취한 달인 11레벨, 능력 태그 drunkards_luck): 불리가 있는 굴림(공격·내성·능력 판정)에 기 2로 불리를 없앤다(설정 켜면 자동).
static func drunkards_luck(c: Node, res: Dictionary) -> void:
	if not c.has_cap("drunkards_luck") or (res["disadvantage"] as Array).is_empty() or str(c.options.get("drunkards_luck", "on")) != "on" \
			or c.resource("focus") < 2:
		return
	if not (res["advantage"] as Array).is_empty():
		return  # 유리·불리가 상쇄되면 쓰지 않는다
	c.spend_resource("focus", 2)
	res["disadvantage"] = []
	Dice.log_text("%s 술꾼의 행운: 불리 없앰(기 2)" % c.label())


## 짐승의 면모: 늑대(능력 태그 aspect_wolf): 그 생물과 12칸 안 아군(나 포함)의 은신 판정 + 그 생물 민첩 수정치(가장 큰 하나).
static func _wolf_stealth(creature: Node) -> int:
	var rq: Variant = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid"):
		return 0
	var grid: Node = rq.world["grid"]
	if not grid.creatures().has(creature):
		return 0
	var best := 0
	for o: Node in grid.creatures():
		if o.has_cap("aspect_wolf") and not o.dead and not o.is_hostile_to(creature) and grid.distance_between(o, creature) <= 12:
			best = maxi(best, o.ability_mod("dex"))
	return best
