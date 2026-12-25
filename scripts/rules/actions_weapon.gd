extends RefCounted
## 무기 액션 실행(룰북 6단계 무기 마스터리·BG3 무기 액션) — 특수 공격·돌진·자루 치기·보너스 무기 공격·상태 조건.
## actions.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Actions.

const Combat := preload("res://scripts/rules/combat.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Actions := preload("res://scripts/rules/actions.gd")


## 마법 무기(items.json base)면 바탕 무기 ID
static func _base_weapon(wid: String) -> String:
	return str(Combat.weapon_data(wid).get("id", wid))


static func _proficient(c: Node, wid: String) -> bool:
	var w := Combat.weapon_data(wid)
	var cat: String = str(w.get("category", "")).get_slice("_", 0)
	return c.weapon_proficiencies.has(cat) or c.weapon_proficiencies.has(str(w.get("id", wid))) or c.has_meta("monster")


static func _size_rank(s: String) -> int:
	return ["tiny", "small", "medium", "large", "huge", "gargantuan"].find(s)


## 무기를 든 대상인가(무기 쳐내기): 캐릭터는 쥔 무기, 몬스터는 무기 이름의 공격이 있으면.
static func _has_weapon(t: Node) -> bool:
	if t.has_meta("monster"):
		return preload("res://scripts/rules/monster_factory.gd").actions(t).any(func(a: Dictionary) -> bool:
			return a.get("type", "") == "attack" and RulesDB.has_entry("weapon", str(a["id"])))
	return t.weapon("main") != "" and t.weapon("main") != "unarmed"


static func _weapon_action(world: Dictionary, c: Node, key: String, t: Node) -> Dictionary:
	var wa := RulesDB.get_entry("weapon_action", key)
	var wid := Actions._wa_weapon(c, key)
	if wid == "":
		return {"ok": false, "reason": "이 무기로는 쓸 수 없다"}
	if wa.has("group"):
		return _special_attack(world, c, key, wa, wid, t)
	var cost := str(wa["cost"])
	# 자세(버티기·조준·힘 모으기): 이동력을 쓰고 이번 턴 효과
	if wa.has("stance"):
		var mv := int(wa.get("move_tiles", 0))
		if int(c.turn.get("movement", 0)) < mv:
			return {"ok": false, "reason": "이동력이 모자란다"}
		c.turn["movement"] = int(c.turn["movement"]) - mv
		c.turn["stance_" + str(wa["stance"])] = true
		c.spend_resource(key)
		Dice.log_text("%s: %s" % [c.label(), wa["name"]["ko"]])
		return {"ok": true}
	if t == null or t.dead:
		return {"ok": false, "reason": "대상이 없다"}
	if wa.has("max_size") and _size_rank(str(t.size)) > _size_rank(str(wa["max_size"])):
		return {"ok": false, "reason": "너무 큰 대상"}
	if wa.get("needs_weapon", false) and not _has_weapon(t):
		return {"ok": false, "reason": "무기를 든 대상만"}
	var grid: Node = world["grid"]
	# 돌진: 6칸 안 적에게 달려가 붙는다(이동력을 쓴다 — 기회 공격은 그대로)
	if wa.has("charge_tiles") and grid.distance_between(c, t) > 1:
		if grid.distance_between(c, t) > int(wa["charge_tiles"]):
			return {"ok": false, "reason": "너무 멀다(%d칸까지)" % int(wa["charge_tiles"])}
		var best := Vector2i(-1, -1)
		var best_d := 999
		for dd: Vector2i in grid.DIRS_8:
			var cell: Vector2i = grid.cell_of(t) + dd
			if grid.in_bounds(cell) and not grid.blocks_movement(cell) and grid.creature_at(cell) == null:
				var d0: int = grid.distance(grid.cell_of(c), cell)
				if d0 < best_d:
					best_d = d0
					best = cell
		if best.x < 0 or not Combat.can_spend(c, "action") and int(c.turn.get("attacks_left", 0)) <= 0:
			return {"ok": false, "reason": "달려갈 곳이 없다"}
		var mres := Combat.move(world, c, best)
		if not mres.get("ok", false) or c.dead or c.is_down() or grid.distance_between(c, t) > 1:
			return {"ok": false, "reason": mres.get("reason", "닿지 못했다")}
	# 비용: action은 공격 행동의 공격 하나(남은 추가 공격이 있으면 그것을 쓴다), 나머지는 그 비용
	if cost == "action":
		if int(c.turn.get("attacks_left", 0)) <= 0:
			if not Combat.spend(c, "action"):
				return {"ok": false, "reason": "행동이 없다"}
			c.turn["attacks_left"] = c.attacks_per_action
		c.turn["attacks_left"] = int(c.turn["attacks_left"]) - 1
	elif not Combat.spend(c, cost):
		return {"ok": false, "reason": "비용이 없다"}
	var set_name := "ranged" if c.weapon_sets.get("ranged", {}).get("main", "") == wid else "melee"
	if c.active_set != set_name:
		Combat.switch_weapon_set(c)
	var atk := Combat.build_weapon_attack(c, wid)
	if wa.has("damage"):
		var dtype := str(wa.get("damage_type", atk["damage"][0]["damage_type"]))
		var mod := 0 if wa.get("no_mod", false) else int(atk["ability_mod"])
		atk["damage"] = [{"dice": "%s%+d" % [wa["damage"], mod] if mod != 0 else str(wa["damage"]), "damage_type": dtype}]
	if wa.get("half_damage", false):
		atk["half_damage"] = true
	atk["name"] = str(wa.get("name", {}).get("ko", wa["id"]))
	atk["weapon_action"] = key  # 화면: 무기 액션 동작(actor_view)
	var res := Combat._do_attack(world, c, t, atk)
	if not res.get("ok", true):
		return res
	c.spend_resource(key)  # 빗나가도 쓴 것(BG3)
	_wa_condition(c, key, t, res)
	# 휩쓸기: 대상 곁(1칸)이면서 내 도달 안, 대상 쪽에 있는 적 최대 (cleave_targets - 1)명
	if int(wa.get("cleave_targets", 0)) > 1:
		var extra: Array = []
		var me: Vector2i = grid.cell_of(c)
		var dir: Vector2i = grid.cell_of(t) - me
		for o: Node in grid.creatures():
			if extra.size() >= int(wa["cleave_targets"]) - 1:
				break
			if o == t or o == c or o.dead or not c.is_hostile_to(o):
				continue
			var v: Vector2i = grid.cell_of(o) - me
			if grid.distance_between(o, t) <= 1 and grid.distance_between(c, o) <= Combat.reach_of(c) and v.x * dir.x + v.y * dir.y >= 0:
				extra.append(o)
		res["cleave"] = []
		for o: Node in extra:
			var atk2 := atk.duplicate(true)
			res["cleave"].append(Combat._do_attack(world, c, o, atk2))
	if world.get("turns") != null:
		world["turns"].notify_hostile_action(c)
	return res


## 기법(배틀 마스터)·비전 사격(아케인 아처): 배운 것만, 자원(우월 주사위·비전 화살)을 쓴다. kind별 장치.
static func _special_attack(world: Dictionary, c: Node, key: String, wa: Dictionary, wid: String, t: Node) -> Dictionary:
	var grid: Node = world["grid"]
	var res_id := str(wa.get("resource", key if str(wa["group"]) == "gear" and not wa.get("unlimited", false) else ""))
	if res_id != "" and c.resource(res_id) <= 0:
		return {"ok": false, "reason": "남은 횟수가 없다"}
	var kind := str(wa.get("kind", ""))
	var die := Actions.special_die(c, res_id)
	var name := str(wa["name"]["ko"])
	if kind == "gear":
		return load("res://scripts/rules/gear_actions.gd").use(world, c, key, wa, t)
	match kind:
		"self_buff":
			c.spend_resource(res_id)
			c.apply_condition(str(wa["condition"]), int(wa.get("turns", 1)), c)
			Dice.log_text("%s: %s" % [c.label(), name])
			return {"ok": true}
		"ally_temp_hp":
			if t == null or t.dead or c.is_hostile_to(t) or grid.distance_between(c, t) > int(wa.get("range_tiles", 12)):
				return {"ok": false, "reason": "아군을 골라야 한다"}
			if not Combat.spend(c, str(wa["cost"])):
				return {"ok": false, "reason": "보너스 행동이 없다"}
			c.spend_resource(res_id)
			if t.is_down():
				Resolver.heal(t, 1, c)  # 쓰러진 아군은 먼저 HP 1로
			Resolver.grant_temp_hp(t, int(wa.get("temp_hp", 8)))
			Dice.log_text("%s %s → %s 임시 HP %d" % [c.label(), name, t.label(), int(wa.get("temp_hp", 8))])
			return {"ok": true}
		"passive":
			return {"ok": false, "reason": "상시 설정으로 쓴다"}
	if t == null or t.dead:
		return {"ok": false, "reason": "대상이 없다"}
	if wa.has("max_size") and _size_rank(str(t.size)) > _size_rank(str(wa["max_size"])):
		return {"ok": false, "reason": "너무 큰 대상"}
	if wa.get("needs_weapon", false) and not _has_weapon(t):
		return {"ok": false, "reason": "무기를 든 대상만"}
	# 지휘 일격: 대상 곁의 아군이 반응으로 근접 무기 공격(우월 주사위 피해) — 내 공격 하나 + 보너스 행동
	var helper: Node = null
	if kind == "command":
		for o: Node in grid.creatures():
			if o != c and not o.dead and not o.is_hostile_to(c) and o.can_react() and grid.distance_between(o, t) <= Combat.reach_of(o) \
					and o.active_set == "melee" and o.weapon("main") != "" and not Combat.is_ranged_weapon(Combat.weapon_data(o.weapon("main"))):
				helper = o
				break
		if helper == null:
			return {"ok": false, "reason": "대상 곁에 근접 무기를 든 아군이 없다"}
	if str(wa.get("also_costs", "")) != "" and not Combat.can_spend(c, str(wa["also_costs"])):
		return {"ok": false, "reason": "보너스 행동이 없다"}
	# 비용: 행동이면 공격 행동의 공격 하나, 보너스 행동이면 그것
	if str(wa["cost"]) == "action":
		if int(c.turn.get("attacks_left", 0)) <= 0:
			if not Combat.spend(c, "action"):
				return {"ok": false, "reason": "행동이 없다"}
			c.turn["attacks_left"] = c.attacks_per_action
		c.turn["attacks_left"] = int(c.turn["attacks_left"]) - 1
	elif str(wa["cost"]) == "bonus" and not Combat.spend(c, "bonus"):
		return {"ok": false, "reason": "보너스 행동이 없다"}
	if str(wa.get("also_costs", "")) != "":
		Combat.spend(c, str(wa["also_costs"]))
	load("res://scripts/rules/gear_actions.gd").mark(c, wa)
	var out := {"ok": true}
	if kind == "command":
		c.spend_resource(res_id)
		helper.turn["reaction"] = int(helper.turn.get("reaction", 1)) - 1
		var hatk := Combat.build_weapon_attack(helper, helper.weapon("main"))
		hatk["damage"] = hatk["damage"] + [{"dice": die, "damage_type": hatk["damage"][0]["damage_type"]}]
		hatk["name"] = "%s(%s)" % [name, helper.label()]
		out = Combat._do_attack(world, helper, t, hatk)
		out["ok"] = true
		if world.get("turns") != null:
			world["turns"].notify_hostile_action(c)
		return out
	if wid != "-":
		var set_name := "ranged" if c.weapon_sets.get("ranged", {}).get("main", "") == wid else "melee"
		if c.active_set != set_name:
			Combat.switch_weapon_set(c)
	if kind == "save_only":
		# 내성만(지저분한 수법 '조롱'): 사거리 안 대상 내성 실패 → 피해 + 상태
		if grid.distance_between(c, t) > int(wa.get("range_tiles", 12)):
			return {"ok": false, "reason": "너무 멀다"}
		var svo := Resolver.saving_throw(t, str(wa["save"]), Actions.weapon_action_dc(c, key), {"source": c, "weapon_action": true})
		if not svo["success"]:
			Resolver.apply_damage(t, [{"amount": Dice.roll(Actions._scaled_dice(c, wa), name)["total"], "damage_type": str(wa["damage_type"])}], {"attacker": c})
			if not t.dead and wa.has("condition"):
				t.apply_condition(str(wa["condition"]), int(wa.get("turns", 1)), c)
			if wa.has("self_condition"):
				c.apply_condition(str(wa["self_condition"]), int(wa.get("self_turns", 1)), c)  # 지저분한 유리
		if world.get("turns") != null:
			world["turns"].notify_hostile_action(c)
		return {"ok": true, "save": svo}
	var atk := Combat.build_weapon_attack(c, wid)
	atk["name"] = name
	atk["weapon_action"] = key  # 화면: 무기 액션 동작(actor_view)
	if wa.has("damage"):
		var mod0 := 0 if wa.get("no_mod", false) else int(atk["ability_mod"])
		atk["damage"] = [{"dice": "%s%+d" % [wa["damage"], mod0] if mod0 != 0 else str(wa["damage"]),
			"damage_type": str(wa.get("damage_type", atk["damage"][0]["damage_type"]))}]
	if atk["kind"] == "ranged" and c.has_cap("magic_ranged"):
		atk["magical"] = true
	for e: Dictionary in wa.get("extra_damage", []):
		var dice: String = die if str(e["dice"]) == "superiority" else str(e["dice"])
		var dt: String = atk["damage"][0]["damage_type"] if str(e["damage_type"]) == "weapon" else str(e["damage_type"])
		atk["damage"] = atk["damage"] + [{"dice": dice, "damage_type": dt}]
	if wa.get("advantage", false):
		atk["advantage_add"] = [name]
	match kind:
		"sweep":
			# 휩쓸어 치기: 앞쪽 호(대상 쪽, 내 도달 안)의 적 모두, 피해는 우월 주사위만
			if not wa.get("keep_weapon_damage", false):
				atk["damage"] = [{"dice": die, "damage_type": atk["damage"][0]["damage_type"]}]
				atk["flat_damage"] = 0
			var me: Vector2i = grid.cell_of(c)
			var dir: Vector2i = grid.cell_of(t) - me
			out["sweep"] = []
			var maxn := int(wa.get("max_targets", 99))
			var any_hit := false
			for o: Node in [t] + grid.creatures().duplicate():
				if out["sweep"].size() >= maxn:
					break
				if o.dead or o == c or not c.is_hostile_to(o) or grid.distance_between(c, o) > Combat.reach_of(c) or (o != t and out.has("_t_" + str(o.get_instance_id()))):
					continue
				var v: Vector2i = grid.cell_of(o) - me
				if (o == t or wa.get("around", false) or v.x * dir.x + v.y * dir.y > 0) and not out.has("_t_" + str(o.get_instance_id())):
					out["_t_" + str(o.get_instance_id())] = true
					var rr := Combat._do_attack(world, c, o, atk.duplicate(true))
					any_hit = any_hit or rr.get("hit", false)
					out["sweep"].append(rr)
			if str(wa.get("consume", "always")) == "always" or any_hit:
				c.spend_resource(res_id)
		"line":
			# 관통 화살: 곧게 line_tiles 선 위 모두 민첩 내성 — 무기 피해, 실패하면 추가 피해(명중 굴림 없음)
			c.spend_resource(res_id)
			var from: Vector2i = grid.cell_of(c)
			var step := Vector2i(signi(grid.cell_of(t).x - from.x), signi(grid.cell_of(t).y - from.y))
			var hit_list: Array = []
			var cur := from
			for i in int(wa.get("line_tiles", 7)):
				cur += step
				if not grid.in_bounds(cur) or grid.has_flag(cur, "wall"):
					break
				var o: Node = grid.creature_at(cur)
				if o != null and o != c and not o in hit_list:
					hit_list.append(o)
			out["line"] = []
			for o: Node in hit_list:
				var sv := Resolver.saving_throw(o, str(wa["save"]), Actions.weapon_action_dc(c, key), {"source": c, "weapon_action": true})
				var dmg: int = Dice.roll(atk["damage"][0]["dice"], name)["total"]
				var parts := [{"amount": dmg, "damage_type": atk["damage"][0]["damage_type"]}]
				if not sv["success"]:
					parts.append({"amount": Dice.roll(str(wa["line_extra"]["dice"]), name)["total"], "damage_type": str(wa["line_extra"]["damage_type"])})
				out["line"].append(Resolver.apply_damage(o, parts, {"attacker": c}))
		"auto_hit":
			# 추적 화살: 굴림 없이 맞는다
			c.spend_resource(res_id)
			var parts2: Array = []
			for p: Dictionary in atk["damage"]:
				parts2.append({"amount": Dice.roll(str(p["dice"]), name)["total"], "damage_type": p["damage_type"]})
			out["damage"] = Resolver.apply_damage(t, parts2, {"attacker": c})
			out["hit"] = true
			_wa_condition(c, key, t, out)
		_:
			out = Combat._do_attack(world, c, t, atk)
			if not out.get("ok", true):
				return out
			if out.get("hit", false) or str(wa.get("consume", "hit")) == "always":
				c.spend_resource(res_id)
			_wa_condition(c, key, t, out)
			if out.get("hit", false) and not t.dead:
				if int(wa.get("push_tiles", 0)) > 0:
					var pushed := true
					if wa.has("save"):
						pushed = not Resolver.saving_throw(t, str(wa["save"]), Actions.weapon_action_dc(c, key), {"source": c, "weapon_action": true})["success"]
					if pushed:
						out["push"] = Combat._push_up_to(world, c, t, int(wa["push_tiles"]))  # 내성 없는 밀기(기동적 기만 공격)
				if wa.has("on_hit_do"):
					load("res://scripts/rules/item_fx.gd").run(c, wa["on_hit_do"], {"foe": t, "atk": atk}, "foe", wid)  # 장비 고유 무기 동작
				if wa.has("self_condition"):
					c.apply_condition(str(wa["self_condition"]), int(wa.get("self_turns", 1)), c)  # 방어적 기만 공격: AC +4
				if wa.has("ally_condition"):
					var best: Node = null
					for o: Node in grid.creatures():
						if o != c and not o.dead and not o.is_hostile_to(c) and grid.distance_between(c, o) <= 6 \
								and (best == null or grid.distance_between(c, o) < grid.distance_between(c, best)):
							best = o
					if best != null:
						best.apply_condition(str(wa["ally_condition"]), int(wa.get("turns", 1)), c)
			if out.get("hit", false) and wa.has("burst_tiles"):
				var bd: Dictionary = wa["burst_damage"]
				var amount: int = Dice.roll(str(bd["dice"]), name)["total"]
				for o: Node in grid.creatures().duplicate():
					if not o.dead and grid.distance_between(o, t) <= int(wa["burst_tiles"]):
						Resolver.apply_damage(o, [{"amount": amount, "damage_type": str(bd["damage_type"])}], {"attacker": c})
	out["ok"] = true
	if world.get("turns") != null:
		world["turns"].notify_hostile_action(c)
	return out


static func _wa_condition(c: Node, key: String, t: Node, res: Dictionary) -> void:
	var wa := RulesDB.get_entry("weapon_action", key)
	if not res.get("hit", false) or not wa.has("condition") or t.dead or str(wa.get("kind", "")) == "self_buff":
		return
	if not wa.has("save"):
		t.apply_condition(str(wa["condition"]), int(wa.get("turns", 1)), c)  # 내성 없는 상태(주의 돌리기)
		return
	var sv := Resolver.saving_throw(t, str(wa["save"]), Actions.weapon_action_dc(c, key), {"source": c, "weapon_action": true})
	res["wa_save"] = sv
	if not sv["success"]:
		var turns := int(wa.get("turns", 1))
		if wa.has("double_turns_cap") and c.has_cap(str(wa["double_turns_cap"])):
			turns *= 2  # 쇠뇌 전문가: 관통 사격 상처 2배
		t.apply_condition(str(wa["condition"]), turns, c)


# ======================================================================
# 재주 행동(BG3 재주 묶음 B)
# ======================================================================


## 강타 추가 공격(대형 무기 강타): 치명타·처치 뒤 보너스 행동으로 쥔 근접 무기 공격 1회.
static func _bonus_weapon_attack(world: Dictionary, c: Node, t: Node, flag: String = "bonus_attack_ready") -> Dictionary:
	if t == null or not c.turn.get(flag, false):
		return {"ok": false, "reason": "지금은 쓸 수 없다"}
	if flag != "bonus_attack_ready":
		if not Combat.spend(c, "bonus"):
			return {"ok": false, "reason": "보너스 행동이 없다"}
		c.turn[flag] = false
		var watk := Combat.build_weapon_attack(c, c.weapon("main"))
		watk["name"] = "전쟁 마법 공격"
		return Combat._do_attack(world, c, t, watk)
	if c.active_set != "melee":
		Combat.switch_weapon_set(c)
	if not Combat.spend(c, "bonus"):
		return {"ok": false, "reason": "보너스 행동이 없다"}
	c.turn["bonus_attack_ready"] = false
	var atk := Combat.build_weapon_attack(c, c.weapon("main"))
	atk["name"] = "강타 추가 공격"
	atk["gwm_bonus"] = true
	return Combat._do_attack(world, c, t, atk)


## 자루 공격(장병기의 달인): 장병기로 공격한 턴에 보너스 행동 1d4 타격 + 근력·민첩 중 높은 수정치(턴당 1회).
static func _haft_strike(world: Dictionary, c: Node, t: Node) -> Dictionary:
	if t == null or not c.turn.get("haft_ready", false):
		return {"ok": false, "reason": "지금은 쓸 수 없다"}
	if not Combat.spend(c, "bonus"):
		return {"ok": false, "reason": "보너스 행동이 없다"}
	c.turn["haft_ready"] = false
	c.turn["haft_used"] = true
	var atk := Combat.build_weapon_attack(c, c.weapon("main"))
	var mod := maxi(c.ability_mod("str"), c.ability_mod("dex"))
	atk["damage"] = [{"dice": "1d4%+d" % mod if mod != 0 else "1d4", "damage_type": "bludgeoning"}]
	atk["flat_damage"] = int(atk.get("flat_damage", 0))
	atk["name"] = "자루 공격"
	return Combat._do_attack(world, c, t, atk)


## 돌격(돌격병): 행동 + 보너스 행동. 곧은 선으로 6칸까지 기회 공격 없이 달려가(이동력은 쓰지 않는다) 처음 만나는 적에게
## 무기 공격(피해 +5, 공격 행동의 공격 하나 — 추가 공격과 이어짐) 또는 밀치기.
static func _charge(world: Dictionary, c: Node, t: Node, shove: bool) -> Dictionary:
	var grid: Node = world["grid"]
	if t == null or t.dead or t == c:
		return {"ok": false, "reason": "대상을 골라야 한다"}
	var from: Vector2i = grid.cell_of(c)
	var goal: Vector2i = grid.cell_of(t)
	if grid.distance(from, goal) > 7:
		return {"ok": false, "reason": "너무 멀다(6칸까지)"}
	# 곧은 선: 한 칸씩 목표 쪽으로. 처음 만나는 적이 대상이 된다.
	var cur := from
	var hit: Node = null
	while true:
		var step := Vector2i(signi(goal.x - cur.x), signi(goal.y - cur.y))
		var nxt := cur + step
		var o: Node = grid.creature_at(nxt)
		if o != null and o != c:
			if c.is_hostile_to(o):
				hit = o
			break
		if not grid.can_step_sized(cur, nxt, grid.size_of(c), c, []) or grid.distance(from, nxt) > 6:
			break
		cur = nxt
	if hit == null:
		return {"ok": false, "reason": "가는 길에 적이 없다"}
	if not Combat.can_spend(c, "bonus") or (int(c.turn.get("attacks_left", 0)) <= 0 and not Combat.can_spend(c, "action")):
		return {"ok": false, "reason": "행동과 보너스 행동이 필요하다"}
	if cur != from:
		grid.move_creature(c, cur)  # 돌진: 기회 공격 없음, 이동력 쓰지 않음
	Combat.spend(c, "bonus")
	if int(c.turn.get("attacks_left", 0)) <= 0:
		Combat.spend(c, "action")
		c.turn["attacks_left"] = c.attacks_per_action
	c.turn["attacks_left"] = int(c.turn["attacks_left"]) - 1
	if shove:
		var plan := Physics.plan_shove(grid, c, hit)
		if not plan["valid"]:
			return {"ok": true, "reason": plan["reason"], "moved": cur != from}
		var r := Physics.shove(grid, c, hit, false)
		r["ok"] = true
		return r
	if c.active_set != "melee":
		Combat.switch_weapon_set(c)
	var atk := Combat.build_weapon_attack(c, c.weapon("main"))
	atk["flat_damage"] = int(atk.get("flat_damage", 0)) + 5
	atk["name"] = "돌격 공격"
	var res := Combat._do_attack(world, c, hit, atk)
	if world.get("turns") != null:
		world["turns"].notify_hostile_action(c)
	return res
