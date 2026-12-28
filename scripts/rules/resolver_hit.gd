extends RefCounted
## 공격 판정의 명중 뒤 단계(룰북 8단계 판정 순서) — 피해 조각·굴림, 명중 효과(기능·재주·잔혹한 일격·기절 일격), 보복.
## resolver.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Resolver.

const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const Auras := preload("res://scripts/rules/auras.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const ResolverFeats := preload("res://scripts/rules/resolver_feats.gd")


## 상태 retaliate {dice, damage_type}(화염 방패): 1칸 안 생물이 근접 공격으로 나를 맞히면 그 생물이 피해를 받는다.
static func _retaliate(attacker: Node, target: Node, atk: Dictionary, res: Dictionary) -> void:
	if attacker == target:
		return
	var melee := str(atk.get("kind", "")) == "melee" and int(res.get("distance", 1)) <= 1
	var body: Dictionary = target.get_meta("monster", {}).get("retaliate", {}) if target.has_meta("monster") else {}
	if melee and not body.is_empty():  # 몸이 뜨겁거나 가시 돋친 몬스터
		Resolver.apply_damage(attacker, [{"amount": Dice.roll(str(body["dice"]), target.label())["total"], "damage_type": str(body["damage_type"])}], {"attacker": target})
	for a in target.active_conditions():
		var r: Dictionary = a["def"].get("retaliate", {})
		if r.is_empty() or not (melee or r.get("any_range", false)):
			continue  # any_range: 원거리로 맞혀도(야생 마법 — 마법 응징)
		if r.has("condition"):
			attacker.apply_condition(str(r["condition"]), int(r.get("turns", 1)), a["instance"].get("source"))  # 영감의 망토: 근접 공격자 매혹
			continue
		if r.get("while_temp_hp", false) and target.temp_hp <= 0:
			target.remove_condition(str(a["id"]))  # 서리 갑주: 임시 HP가 다 떨어지면 끝
			continue
		var n: int = Dice.roll(str(a["instance"].get("params", {}).get("retaliate_dice", r["dice"])), a["id"])["total"]
		Resolver.apply_damage(attacker, [{"amount": n, "damage_type": str(r["damage_type"])}], {"attacker": target})


## 잔혹한 일격(능력 태그 brutal_strike — 바바리안 9레벨): 무모한 공격 중 턴의 근력 공격 하나에서 유리를 버리면(불리가 없을 때)
## 명중 시 +1d10과 효과 하나(설정: forceful 강타 — 3칸 밀고 속도 절반 기회 공격 없이 / hamstring 오금 — 속도 −3칸).
static func _brutal_strike_setup(attacker: Node, atk: Dictionary, res: Dictionary, preview: bool) -> void:
	var opt := str(attacker.options.get("brutal_strike", ""))
	if opt == "" or not attacker.has_cap("brutal_strike") or not attacker.turn.get("reckless", false) \
			or attacker.turn.get("brutal_used", false) or str(atk.get("ability", "")) != "str":
		return
	if res["advantage"].is_empty() or not res["disadvantage"].is_empty():
		return
	res["advantage"].clear()
	res["brutal_strike"] = opt
	if not preview:
		attacker.turn["brutal_used"] = true


static func _attack_damage_parts(attacker: Node, atk: Dictionary, res: Dictionary) -> Array:
	var parts: Array = []
	parts.append_array(atk.get("damage", []))
	if int(atk.get("flat_damage", 0)) != 0:
		parts.append({"dice": str(int(atk["flat_damage"])), "damage_type": atk["damage"][0]["damage_type"]})  # 강타·저격수 +10
	if res.get("mode", 0) > 0:
		parts.append_array(atk.get("extra_if_advantage", []))
	# 공격자 상태의 on_hit 피해(무기 담금 등)
	for a in attacker.active_conditions():
		for e: Dictionary in a["def"].get("hooks", {}).get("on_hit", []):
			if e["type"] != "damage":
				continue
			if e.get("requires", "") == "weapon_attack" and not atk.get("weapon", false):
				continue
			var t: String = e["damage_type"]
			if t == "chosen":
				t = a["instance"].get("params", {}).get("damage_type", "fire")
			parts.append({"dice": e["dice"], "damage_type": t})
	return parts


## 명중에 붙는 데이터 장치(주문·기능 이름을 모른다):
## - 대상의 상태 hooks.on_hit_by_source: 그 상태를 건 생물이 맞히면 피해를 더한다(사냥꾼의 표식).
## - 공격자의 상태 hooks.on_weapon_hit: 무기로 맞히면 대상 내성 → 실패 효과(속박의 일격). consume_on_trigger면 상태를 지운다.
## - 능력 태그 extra_damage_wounded: 턴당 1회 HP가 줄어든 대상에게 무기 명중 +1d8(거상 학살자).
static func _hit_riders(attacker: Node, target: Node, atk: Dictionary, res: Dictionary) -> void:
	res["extra_damage"] = res.get("extra_damage", []) + load("res://scripts/rules/item_riders.gd").extra(attacker, target, atk, load("res://scripts/rules/item_traits.gd").attack_info(res))  # 특수 화살·장비 명중 효과(item_riders.gd)
	# 대상 상태 hit_against_damage(벌어진 상처 — 무기 액션): 맞힌 공격에 고정 피해
	for a in target.active_conditions():
		var had: Dictionary = a["def"].get("hit_against_damage", {})
		if not had.is_empty():
			res["extra_damage"].append({"dice": str(int(had["amount"])), "damage_type": str(had["damage_type"])})
	# 죽음의 손길(죽음 영역, 능력 태그 touch_of_death, 설정 켬): 근접 명중에 신성한 권능 — 사령 5 + 클레릭 레벨 × 2
	if attacker.has_cap("touch_of_death") and str(atk.get("kind", "")) == "melee" and str(attacker.options.get("touch_of_death", "on")) == "on" \
			and attacker.resource("channel_divinity") > 0:
		attacker.spend_resource("channel_divinity")
		res["extra_damage"].append({"dice": str(5 + 2 * attacker.feature_level("touch_of_death")), "damage_type": "necrotic"})
	# 힘 모으기(무기 액션 자세 prepare): 이번 턴 근접 무기 명중마다 근력 수정치(최소 1)
	if attacker.turn.get("stance_prepare", false) and atk.get("weapon", false) and atk.get("kind", "") == "melee":
		res["extra_damage"].append({"dice": str(maxi(1, attacker.ability_mod("str"))), "damage_type": atk["damage"][0]["damage_type"]})
	for a in target.active_conditions():
		var src: Variant = a["instance"].get("source")
		if not (src is Node) or src != attacker:  # 출처가 글자(함정 등)이거나 다른 생물
			continue
		for e: Dictionary in a["def"].get("hooks", {}).get("on_hit_by_source", []):
			if e["type"] == "damage":
				if str(e.get("requires", "")) == "weapon_attack" and (not atk.get("weapon", false) or str(atk.get("weapon_id", "")) == "unarmed"):
					continue  # 사냥꾼의 표식(BG3): 무기 공격만
				var dt := str(e["damage_type"])
				if dt == "weapon":
					dt = str(atk["damage"][0]["damage_type"]) if not atk.get("damage", []).is_empty() else "bludgeoning"  # 무기 피해 종류를 따른다
				res["extra_damage"].append({"dice": str(e["dice"]), "damage_type": dt})
				if attacker.has_cap("mark_spread") and not attacker.turn.get("mark_spread_used", false):
					_mark_spread(attacker, target, {"dice": e["dice"], "damage_type": dt})
		EventBus.on_hit_by_source.emit(res)
	if atk.get("weapon", false):
		for a in attacker.active_conditions():
			var effs: Array = a["def"].get("hooks", {}).get("on_weapon_hit", [])
			if effs.is_empty() or load("res://scripts/rules/consumables.gd").coat_skips(a["instance"], atk):  # 코팅: 바른 세트만
				continue
			var inst: Dictionary = a["instance"]
			var caster: Variant = inst.get("source")
			var dc := int(a["def"].get("save_dc", 13))  # 코팅(아이템) 상태는 정의의 save_dc
			if caster is Node:
				var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
				var pushed: Variant = Sp.push_ability(caster, Sp.spell_id_of_instance(inst.get("params", {}).get("instance")))
				dc = Sp.spell_dc(caster)  # 멀티클래스: 강타 주문을 준비한 클래스의 능력
				Sp.pop_ability(caster, pushed)
			var params := {"instance": inst.get("params", {}).get("instance"), "escape_dc": dc}
			if a["def"].get("melee_only", false) and atk.get("kind", "") != "melee":
				continue  # 강타: 근접 무기·비무장 공격만(원거리 명중에는 남겨 둔다)
			for e: Dictionary in effs:
				if e["type"] == "damage":
					_weapon_hit_damage(attacker, target, inst, e, params, res)
					continue
				if e["type"] != "save":
					continue
				var sopts := {}
				if caster is Node and caster.has_cap("bounty_hunter") and a["id"] == "ensnaring_ready":
					sopts["disadvantage"] = ["현상금 사냥꾼"]  # 선호하는 적: 현상금 사냥꾼(BG3)
				if e["save"].get("large_advantage", false) and str(target.size) in ["large", "huge", "gargantuan"]:
					sopts["advantage"] = ["큰 생물"]
				var sv := Resolver.saving_throw(target, str(e["save"]["ability"]), dc, sopts)
				if not sv.get("success", false):
					_hit_save_fail(attacker, target, caster, e.get("on_fail", []), params)
			EventBus.on_weapon_hit.emit(res)
			if a["def"].get("consume_on_trigger", false):
				attacker.remove_condition(str(a["id"]))
		_stunning_strike(attacker, target, atk)
		_feature_hit_bonus(attacker, target, atk, res)
		if res["crit"] and attacker.has_cap("brutal_critical") and str(atk.get("kind", "")) == "melee" and str(atk.get("hand", "main")) != "off" and not atk["damage"].is_empty():
			# 잔혹한 치명타(바바리안 9레벨, BG3): 주 손 근접 무기·비무장 치명타에 피해 주사위 하나 더
			res["extra_damage"].append({"dice": str(atk["damage"][0]["dice"]).get_slice("+", 0).get_slice("-", 0).replace("2d", "1d"), "damage_type": atk["damage"][0]["damage_type"], "no_crit": true})
		if res["crit"] and attacker.has_cap("savage_attacks") and atk.get("weapon", false) and str(atk.get("kind", "")) == "melee" and not atk["damage"].is_empty():
			# 야만적인 공격(하프오크, BG3): 근접 무기 치명타의 무기 주사위가 두 배 대신 세 배 — 더하는 몫은 치명타로 또 배가 되지 않는다
			var d0 := str(atk["damage"][0]["dice"]).get_slice("+", 0).get_slice("-", 0)
			res["extra_damage"].append({"dice": d0, "damage_type": atk["damage"][0]["damage_type"], "no_crit": true})
		var hc: Dictionary = target.condition_instance("hexblades_curse")
		if not hc.is_empty() and is_same(hc.get("source"), attacker):
			res["extra_damage"].append({"dice": str(attacker.proficiency_bonus), "damage_type": atk["damage"][0]["damage_type"]})  # 주술검사의 저주: 피해 + 숙련
		if attacker.has_cap("lifedrinker") and attacker.has_cap("pact_blade") and str(atk.get("kind", "")) == "melee" and atk.get("weapon", false) and str(atk.get("weapon_id", "")) != "unarmed":
			res["extra_damage"].append({"dice": str(maxi(1, attacker.ability_mod("cha"))), "damage_type": "necrotic"})  # 생명을 마시는 자(영창 12, BG3)
		if attacker.has_meta("bonus_damage") and int(attacker.get_meta("bonus_damage")) > 0:
			res["extra_damage"].append({"dice": str(attacker.get_meta("bonus_damage")), "damage_type": atk["damage"][0]["damage_type"]})  # 동료의 결속(야수 조련사)
		if atk.get("weapon", false) and str(atk.get("kind", "")) == "melee":
			var hate := Auras.melee_bonus(attacker)
			if hate > 0:
				res["extra_damage"].append({"dice": str(hate), "damage_type": atk["damage"][0]["damage_type"]})
		if attacker.has_cap("manifestation") and str(atk.get("weapon_id", "")) == "unarmed":
			# 발현(열린 손 6레벨, BG3): 비무장 명중 +1d4 + 지혜(설정 manifestation: body 사령·mind 정신·soul 광휘)
			var mt: String = {"body": "necrotic", "mind": "psychic", "soul": "radiant"}.get(str(attacker.options.get("manifestation", "body")), "necrotic")
			var wm: int = attacker.ability_mod("wis")
			res["extra_damage"].append({"dice": "1d4%+d" % wm if wm != 0 else "1d4", "damage_type": mt})
		if res.has("brutal_strike"):
			res["extra_damage"].append({"dice": "1d10", "damage_type": atk["damage"][0]["damage_type"]})
			_brutal_effect(attacker, target, str(res["brutal_strike"]))
		if attacker.has_cap("extra_damage_wounded") and target.hp < target.hp_max and not attacker.turn.get("wounded_bonus_used", false):
			attacker.turn["wounded_bonus_used"] = true
			res["extra_damage"].append({"dice": "1d8", "damage_type": atk["damage"][0]["damage_type"]})


## 무기 명중 훅 save의 실패 효과: apply_condition(turns, repeat_save — 없으면 주문 동안), push(칸, 시전자에게서).
static func _hit_save_fail(attacker: Node, target: Node, caster: Variant, list: Array, params: Dictionary) -> void:
	for f: Dictionary in list:
		match str(f["type"]):
			"apply_condition":
				var p := params.duplicate()
				if f.has("repeat_save") and caster is Node:
					p["repeat_save"] = {"ability": str(f["repeat_save"]["ability"]), "dc": load("res://scripts/rules/spellcasting.gd").spell_dc(caster)}
				target.apply_condition(str(f["id"]), int(f.get("turns", -1)), caster, p)
			"push":
				var rq: Node = EventBus.reaction_queue
				if rq != null and is_instance_valid(rq) and rq.world.has("grid") and not target.dead:
					load("res://scripts/rules/combat.gd")._push_up_to(rq.world, attacker, target, int(f["tiles"]))


static func _brutal_effect(attacker: Node, target: Node, opt: String) -> void:
	match opt:
		"forceful":
			var rq: Node = EventBus.reaction_queue
			if rq != null and is_instance_valid(rq) and rq.world.has("grid"):
				load("res://scripts/rules/combat.gd")._push_up_to(rq.world, attacker, target, 3)
			attacker.turn["free_move_no_oa"] = maxi(int(attacker.turn.get("free_move_no_oa", 0)), attacker.speed() / 2)
		"hamstring":
			for old in target.extra_modifiers.duplicate():
				if is_same(old.get("source"), "hamstring"):
					target.extra_modifiers.erase(old)
			target.extra_modifiers.append({"effect": {"type": "modify", "stat": "speed_tiles", "add": -3},
				"source": "hamstring", "until_turn_start_of": attacker})


## 뛰어난 사냥꾼의 먹잇감(사냥꾼 11레벨): 턴당 1회 표식 추가 피해를 첫 대상 6칸 안의 보이는 다른 적에게도.
static func _mark_spread(attacker: Node, target: Node, e: Dictionary) -> void:
	var rq: Node = EventBus.reaction_queue
	if rq == null or not is_instance_valid(rq) or not rq.world.has("grid"):
		return
	var grid: Node = rq.world["grid"]
	var best: Node = null
	for o: Node in grid.creatures():
		if o == target or o.dead or not o.is_hostile_to(attacker) or grid.distance_between(o, target) > 6 or not grid.can_see(attacker, o):
			continue
		if best == null or grid.distance_between(o, target) < grid.distance_between(best, target):
			best = o
	if best == null:
		return
	attacker.turn["mark_spread_used"] = true
	Resolver.apply_damage(best, [{"amount": Dice.roll(str(e["dice"]), "먹잇감 확산")["total"], "damage_type": str(e["damage_type"])}], {"attacker": attacker})


## 기능 부여 weapon_hit_bonus(신성한 일격·원초적 일격): 턴당 1회 무기 명중에 dice_by_level(기능의 클래스 레벨) 추가 피해.
## damage_types 중 대상이 면역·저항이 아닌 첫 종류(BG3식 자동 고르기).
static func _feature_hit_bonus(attacker: Node, target: Node, atk: Dictionary, res: Dictionary) -> void:
	for hb: Dictionary in attacker.get_meta("weapon_hit_bonus", []):
		var key := "hit_bonus_" + str(hb["feature"])
		if attacker.turn.get(key, false) and not hb.get("every_hit", false):
			continue
		if hb.get("melee_only", false) and str(atk.get("kind", "")) != "melee":
			continue  # 빛나는 일격(팔라딘 11레벨): 근접 무기·비무장 명중마다
		if hb.get("weapon_only", false) and (not atk.get("weapon", false) or str(atk.get("weapon_id", "")) == "unarmed" or atk.get("thrown", false)):
			continue  # 신성한 일격(클레릭 8레벨, BG3): 무기 공격만 — 비무장·던지기 제외
		var dice := ""
		var best_lv := 0
		var lv: int = attacker.feature_level(str(hb["feature"]))
		for k: String in hb.get("dice_by_level", {}):
			if lv >= int(k) and int(k) >= best_lv:
				best_lv = int(k)
				dice = str(hb["dice_by_level"][k])
		if dice == "":
			continue
		var types: Array = hb.get("damage_types", ["radiant"])
		if types == ["weapon"]:
			types = [str(atk["damage"][0]["damage_type"]) if not atk.get("damage", []).is_empty() else "bludgeoning"]  # 전쟁 권역: 무기 피해 종류
		var dtype := str(types[0])
		for t: String in types:
			if not t in target.damage_immunities and not t in target.damage_resistances:
				dtype = t
				break
		attacker.turn[key] = true
		res["extra_damage"].append({"dice": dice, "damage_type": dtype})


## 능력 태그 stunning_strike(몽크 충격의 일격): 턴당 1회, 무술 공격 명중 + 설정 on + 기 1 → 건강 내성(DC 8 + 지혜 + 숙련).
## 실패: 기절(대상의 다음 턴 동안). 성공: 다음 자기 턴 시작까지 속도 절반, 다음 공격받을 때 유리.
static func _stunning_strike(attacker: Node, target: Node, atk: Dictionary) -> void:
	if not attacker.has_cap("stunning_strike") or not atk.get("martial", false) or attacker.turn.get("stun_used", false):
		return
	if str(attacker.options.get("stunning_strike", "on")) != "on" or attacker.resource("focus") <= 0 or target.dead:
		return
	attacker.turn["stun_used"] = true
	attacker.spend_resource("focus")
	var dc: int = 8 + attacker.ability_mod("wis") + attacker.proficiency_bonus
	var s := Resolver.saving_throw(target, "con", dc)
	if not s["success"]:
		target.apply_condition("stunned", 1, attacker)
		Dice.log_text("%s 충격의 일격: %s 기절" % [attacker.label(), target.label()])
	else:
		target.extra_modifiers.append({"effect": {"type": "modify", "stat": "speed_tiles", "multiply": 0.5}, "source": "stunning_strike", "until_turn_start_of": attacker})
		target.extra_modifiers.append({"effect": {"type": "advantage", "roll": "attack", "side": "against", "value": "advantage"},
			"source": "stunning_strike", "consume_on_attacked": true, "until_turn_start_of": attacker})


## 무기 명중 피해 장치(on_weapon_hit damage — 강타·신의 은총): dice + 상위 슬롯마다 per_slot, 대상 종류가 bonus_vs.types면 + bonus_vs.dice.
## apply: 맞힌 대상에게 상태(repeat_save {ability}면 턴 끝 내성 — 시전자 DC, 지속 피해 주사위는 올린 슬롯만큼 함께 커진다).
static func _weapon_hit_damage(attacker: Node, target: Node, inst: Dictionary, e: Dictionary, params: Dictionary, res: Dictionary) -> void:
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	var extra := 0
	var spell_inst: Dictionary = Sp.instances.get(params.get("instance", -1), {})
	if not spell_inst.is_empty():
		extra = maxi(0, int(spell_inst.get("slot", 0)) - int(RulesDB.get_entry("spell", str(spell_inst["spell"])).get("level", 0)))
	var dice := str(inst.get("params", {}).get("hit_dice", e["dice"]))  # params.hit_dice: 건 쪽 수치(심문관의 힘 — 팔라딘 매력)
	for i in extra:
		dice += "+" + str(e.get("per_slot", ""))
	dice = dice.trim_suffix("+")
	var bonus: Dictionary = e.get("bonus_vs", {})
	if not bonus.is_empty() and str(target.creature_type) in bonus.get("types", []):
		dice += "+" + str(bonus["dice"])
	res["extra_damage"].append({"dice": dice, "damage_type": e["damage_type"]})
	var caster: Variant = inst.get("source")
	for f: Dictionary in e.get("apply", []):
		if f.has("if_hp_at_most") and target.hp - _expected_left(res) > int(f["if_hp_at_most"]):
			continue  # 추방 일격: 맞은 뒤 HP가 기준 이하일 때만
		var p := params.duplicate()
		if f.has("repeat_save") and caster is Node:
			p["repeat_save"] = {"ability": f["repeat_save"]["ability"], "dc": Sp.spell_dc(caster)}
		if f.has("dot_dice"):
			var dot := str(f["dot_dice"])
			for i in extra:
				dot += "+" + str(f["dot_dice"])
			p["dice"] = dot
		target.apply_condition(f["id"], int(f.get("turns", -1)), caster, p)


## 이번 명중에서 아직 들어가지 않은 피해의 평균(효과 조건 판정용 — 정확한 값은 굴린 뒤에야 안다).
static func _expected_left(res: Dictionary) -> int:
	var total := 0.0
	for d: Dictionary in res.get("attack", {}).get("damage", []) + res.get("extra_damage", []):
		total += float(DiceExpr.stats(str(d.get("dice", "0"))).get("avg", 0.0))
	return int(total)


## 피해 굴림(판정 순서 7). 야만적 공격(턴당 1회 무기 피해 두 번 굴려 큰 쪽), 대형 무기 전투(1·2 → 3).
static func _roll_damage(attacker: Node, atk: Dictionary, parts: Array, res: Dictionary) -> Array:
	var gwf: bool = attacker.has_cap("reroll_low_damage_two_handed") and atk.get("weapon", false) \
		and atk.get("kind", "") == "melee" and (atk.get("two_handed", false) or "two_handed" in atk.get("properties", []))
	gwf = gwf or atk.get("tweak", {}).get("reroll_low", false)  # 무기 성질: 1·2를 다시 굴린다
	var times := 1
	if attacker.has_cap("melee_damage_advantage") and atk.get("weapon", false) and atk.get("kind", "") == "melee":
		times = 2  # 야만적 공격(BG3): 근접 무기 피해를 매번 두 번 굴려 큰 쪽
	if atk.get("weapon", false) and attacker.turn.get("stance_brace_" + str(atk.get("kind", "")), false):
		times += 1  # 버티기·조준 자세(무기 액션): 이번 턴 그 종류 무기 피해를 한 번 더 굴려 큰 쪽(야만적 공격과 겹친다 — BG3)
	var best: Array = []
	var best_total := -1
	for t in times:
		var rolled: Array = []
		var total := 0
		for p: Dictionary in parts:
			var r := Dice.roll(p["dice"], "%s 피해" % atk.get("name", "공격"), res["crit"] and not p.get("no_crit", false),
				2 if atk.has("spell") and str(p["damage_type"]) in Resolver.adept_types(attacker) else 0, 2 if gwf else 0)
			rolled.append({"amount": r["total"], "damage_type": p["damage_type"]})
			total += r["total"]
		if total > best_total:
			best_total = total
			best = rolled
	for i in best.size():
		if i < parts.size() and str(parts[i]["damage_type"]) in ["lightning", "thunder"] and Resolver.destructive_max(attacker, str(parts[i]["damage_type"])):
			best[i]["amount"] = int(DiceExpr.stats(str(parts[i]["dice"]))["max"]) * (2 if res["crit"] else 1)
			break
	if atk.get("half_damage", false):
		for i in mini(atk.get("damage", []).size(), best.size()):
			best[i]["amount"] = int(best[i]["amount"]) / 2  # 휩쓸기(무기 액션): 무기 피해만 절반, 다른 추가 피해는 그대로
	return best
