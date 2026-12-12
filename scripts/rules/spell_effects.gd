extends RefCounted
## 주문 효과 적용(apply_effect·수정치)과 인스턴스 끝내기 보조(룰북 6단계 효과 모델 — 시전 흐름은 Spellcasting).
## spellcasting.gd에서 떼어 냄(2026-12-12) — 정적 함수 묶음, 나머지는 Spellcasting.

const SpellUtil := preload("res://scripts/rules/spell_util.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Area := preload("res://scripts/rules/area.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


## 별자리 성배(별 회합): 슬롯을 쓴 회복 주문을 쓰면 6칸 안 가장 다친 생물(자신 포함) 1d8(10레벨 2d8) + 지혜 회복.
static func _chalice(world: Dictionary, caster: Node) -> void:
	if not world.has("grid"):
		return
	var grid: Node = world["grid"]
	var best: Node = caster
	for o: Node in grid.creatures():
		if not o.dead and not o.is_hostile_to(caster) and grid.distance_between(caster, o) <= 6 and float(o.hp) / o.hp_max < float(best.hp) / best.hp_max:
			best = o
	var n := 2 if caster.has_cap("twinkling_constellations") else 1
	Resolver.heal(best, Dice.roll("%dd8" % n, "성배 회복")["total"] + caster.ability_mod("wis"), caster)


## 수확자(죽음 영역, 능력 태그 reaper): 한 생물만 노리는 사령술 소마법은 한 생물을 더 — 원래 대상에 가장 가까운 다른 적에게 한 번 더(무료).
static func _reaper(world: Dictionary, caster: Node, spell_id: String, aim: Vector2i) -> void:
	var sp := RulesDB.get_entry("spell", spell_id)
	if sp.get("area") != null or sp.get("range", {}).get("type", "") == "self":
		return
	var reap: bool = caster.has_cap("reaper") and int(sp.get("level", 1)) == 0 and str(sp.get("school", "")) == "necromancy"
	var split: bool = caster.has_cap("split_enchantment") and str(sp.get("school", "")) == "enchantment"  # 갈라진 환혹(환혹학파 10레벨): 한 생물 주문을 둘에게
	if not reap and not split:
		return
	var grid: Node = world["grid"]
	var best: Node = null
	for o: Node in grid.creatures():
		if o.dead or not caster.is_hostile_to(o) or grid.cell_of(o) == aim:
			continue
		if grid.distance(grid.cell_of(caster), grid.cell_of(o)) > Spellcasting.range_tiles(sp):
			continue
		if best == null or grid.distance(grid.cell_of(o), aim) < grid.distance(grid.cell_of(best), aim):
			best = o
	if best != null:
		Spellcasting.cast(world, caster, spell_id, grid.cell_of(best), {"free": true, "reaper": true})


## 효과 하나를 대상에 건다(룰북 8단계 효과 종류).
static func apply_effect(ctx: Dictionary, t: Node, e: Dictionary) -> void:
	var world: Dictionary = ctx["world"]
	var caster: Node = ctx["self"]
	var spell: Dictionary = ctx["spell"]
	var inst: Dictionary = ctx["instance"]
	var slot: int = ctx["slot"]
	var opts: Dictionary = ctx.get("opts", {})
	var dur := Spellcasting._dur(spell, opts)
	e = SpellUtil.upcast_add(spell, e, slot)
	match e["type"]:
		"damage":
			var dtype: String = e["damage_type"] if e["damage_type"] != "chosen" else opts.get("choice", "fire")
			var r := Dice.roll(Spellcasting.damage_dice(caster, spell, e["dice"], slot, dtype), spell["name"]["en"], false,
				2 if dtype in Resolver.adept_types(caster) else 0)  # 원소 통달: 1 → 2
			if Resolver.destructive_max(caster, dtype):
				r["total"] = int(DiceExpr.stats(Spellcasting.damage_dice(caster, spell, e["dice"], slot, dtype))["max"])  # 파괴의 분노
			Resolver.apply_damage(t, [{"amount": r["total"], "damage_type": dtype}], {"attacker": caster})
		"heal":
			var amount: int = Dice.roll(Spellcasting.scaled_dice(caster, spell, e["dice"], slot), spell["name"]["en"])["total"]
			if e.get("add") == "spell_mod":
				amount += Spellcasting.spell_mod(caster)
			if Spellcasting.level_of(spell) > 0 and caster.has_cap("spell_heal_bonus"):
				amount += 2 + slot  # 생명의 제자: 2 + 슬롯 레벨
			if has_max_healing(t):
				amount = _max_heal(caster, spell, e, slot)  # Beacon of Hope
			Resolver.heal(t, amount, caster)
			if slot > 0 and caster.has_condition("starry_chalice") and not inst.get("chalice", false):
				inst["chalice"] = true
				_chalice(Spellcasting.world_of(inst), caster)
			if Spellcasting.level_of(spell) > 0 and t != caster and caster.has_cap("blessed_healer") and not inst.get("blessed_healer", false):
				inst["blessed_healer"] = true  # 축복받은 치유자(생명 영역 6레벨): 남을 치유하면 나도 2 + 슬롯 레벨
				Resolver.heal(caster, 2 + slot, caster)
		"temp_hp":
			Resolver.grant_temp_hp(t, Dice.roll(Spellcasting.scaled_dice(caster, spell, e["dice"], slot), spell["name"]["en"])["total"])
		"apply_condition":
			var cparams := {"instance": inst["id"]}
			if e.get("escape", false):
				cparams["escape_dc"] = Spellcasting.spell_dc(caster)  # 행동으로 판정해 풀 수 있다(Entangle 등)
			t.apply_condition(e["id"], int(e.get("turns", dur)), caster, cparams)
		"remove_condition":
			t.remove_condition(e["id"])
		"modify", "advantage":
			_add_modifier(ctx, t, e)
		"light":
			var src := {"id": "spell_%d" % inst["id"], "cell": world["grid"].cell_of(t), "creature": t,
				"bright": int(e.get("bright_tiles", 0)), "dim": int(e.get("dim_tiles", 0)), "instance": inst["id"]}
			if e.has("dispels"):
				for c in Area.circle(world["grid"], world["grid"].cell_of(t), int(e.get("bright_tiles", 0))):
					if world["grid"].cloud_id(c) == e["dispels"]:
						world["grid"].set_cloud(c, null)
			world["grid"].light_sources.append(src)
		"teleport":
			var grid: Node = world["grid"]
			var to: Vector2i = ctx["aim"]
			if grid.distance(grid.cell_of(caster), to) <= int(e["tiles"]) and not grid.blocks_movement(to) \
					and grid.creature_at(to) == null and (e.get("no_los", false) or grid.has_line_of_sight(grid.cell_of(caster), to)):
				grid.remove(caster)
				grid.place(caster, to)
				EventBus.on_enter_tile.emit(caster, to)
		"create_surface", "create_cloud":
			var cells: Array = Spellcasting.area_cells(world, caster, spell, ctx["aim"])
			if cells.is_empty():
				cells = [ctx["aim"]]
			var sopts := {"turns": dur, "source": "spell_%d" % inst["id"], "dc": Spellcasting.spell_dc(caster)}
			if e["type"] == "create_surface":
				world["surfaces"].place_surface(cells, e["id"], sopts)
			else:
				world["surfaces"].place_cloud(cells, e["id"], sopts)
		"push":
			Combat._push_up_to(world, caster, t, int(e["tiles"]))
		"dialogue_unlock":
			if not world.has("dialogue_tags"):
				world["dialogue_tags"] = {}
			world["dialogue_tags"][e["tag"]] = true
		"resource":
			if not world.has("party_resources"):
				world["party_resources"] = {}
			world["party_resources"][e["id"]] = int(world["party_resources"].get(e["id"], 0)) + int(e.get("add", 0))
		"grant_action":
			_add_modifier(ctx, t, e)


static func has_max_healing(t: Node) -> bool:
	for m in t.modifier_entries():
		if m["effect"]["type"] == "modify" and m["effect"]["stat"] == "max_healing":
			return true
	return false


static func _max_heal(caster: Node, spell: Dictionary, e: Dictionary, slot: int) -> int:
	var s := DiceExpr.stats(Spellcasting.scaled_dice(caster, spell, e["dice"], slot))
	var v := int(s["max"])
	if e.get("add") == "spell_mod":
		v += Spellcasting.spell_mod(caster)
	if Spellcasting.level_of(spell) > 0 and caster.has_cap("spell_heal_bonus"):
		v += 2 + slot
	return v


## 수정치 효과 → 대상의 extra_modifiers(인스턴스·지속 기록). 일부 값은 대상에 바로 바꾸고 되돌릴 값을 기록한다.
static func _add_modifier(ctx: Dictionary, t: Node, e: Dictionary) -> void:
	var caster: Node = ctx["self"]
	var inst: Dictionary = ctx["instance"]
	var opts: Dictionary = ctx.get("opts", {})
	var effect := e.duplicate()
	if effect.get("type") == "modify":
		match effect["stat"]:
			"resistance":
				effect = {"type": "modify", "stat": "damage_resistance",
					"damage_types": [opts.get("choice", "fire") if e.get("damage_type") == "chosen" else e.get("damage_type", "")]}
			"hp_max":
				t.hp_max += int(e["add"])
				inst["reverts"].append({"creature": t, "field": "hp_max", "add": -int(e["add"])})
				return
			"darkvision_tiles":
				inst["reverts"].append({"creature": t, "field": "darkvision_tiles", "value": t.darkvision_tiles, "senses": t.senses.duplicate()})
				t.darkvision_tiles = maxi(t.darkvision_tiles, int(e["set"]))
				if not t.senses.has("darkvision"):
					t.senses.append("darkvision")
				return
			"sees_invisible":
				inst["reverts"].append({"creature": t, "field": "senses", "value": t.senses.duplicate()})
				t.senses.append("see_invisible")
				return
	var m := {"effect": effect, "source": "spell", "instance": inst["id"], "turns_left": Spellcasting.duration_turns(ctx["spell"])}
	match e.get("until", ""):
		"start_of_caster_next_turn":
			m["until_turn_start_of"] = caster
			m.erase("turns_left")
		"end_of_caster_next_turn":
			m["expires_after_turn_end_of"] = caster
			m["turn_end_count"] = 2
			m.erase("turns_left")
		"start_of_next_turn":
			m["until_turn_start_of"] = t
			m.erase("turns_left")
	if e.get("consume", "") == "attacked":
		m["consume_on_attacked"] = true
	if typeof(e.get("ability")) == TYPE_STRING and e.get("ability") == "chosen":
		effect["ability"] = [opts.get("choice", "str")]
	t.extra_modifiers.append(m)


## 즉시 주문이고 남은 효과가 없으면 기록을 지운다(집중·지속 주문은 남긴다).
static func _finish_instance(inst: Dictionary) -> void:
	var spell := RulesDB.get_entry("spell", inst["spell"])
	if spell["duration"]["type"] == "instant" and inst["reverts"].is_empty() and inst["auras"].is_empty():
		var used := false
		for t: Node in inst["targets"]:
			if is_instance_valid(t) and _has_instance_effects(t, inst["id"]):
				used = true
		if not used:
			Spellcasting.instances.erase(inst["id"])


static func _has_instance_effects(t: Node, id: int) -> bool:
	for c in t.conditions:
		if c.get("params", {}).get("instance") == id:
			return true
	for m in t.extra_modifiers:
		if m.get("instance") == id:
			return true
	return false


## 주문을 시전하면 끝나는 상태(Invisibility·Sanctuary — params.ends_on_cast).
static func _end_on_cast(c: Node) -> void:
	for cond in c.conditions.duplicate():
		if cond.get("params", {}).get("ends_on_cast", false):
			_end_for(c, cond)


static func _end_for(t: Node, cond: Dictionary) -> void:
	var id: Variant = cond.get("params", {}).get("instance")
	t.remove_condition(cond["id"])
	if id != null and Spellcasting.instances.has(id) and not Spellcasting.instances[id]["concentration"]:
		# 대상 하나만 끝나면 그 대상의 이 인스턴스 효과만 걷는다
		for m in t.extra_modifiers.duplicate():
			if m.get("instance") == id:
				t.extra_modifiers.erase(m)


# ======================================================================
# 턴 처리(TurnManager가 부른다)
# ======================================================================


## 턴 끝: 반복 내성(성공하면 그 대상에게서 주문이 끝난다 — 원문), 집중 지속시간 감소.
## 시전자가 사라진(메모리에서 지워진) 인스턴스를 정리한다.
static func _prune() -> void:
	for id: Variant in Spellcasting.instances.keys():
		if not is_instance_valid(Spellcasting.instances[id]["caster"]):
			Spellcasting.instances.erase(id)
