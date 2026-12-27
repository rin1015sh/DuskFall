extends RefCounted
## 저장한 지속 주문 이어 걸기(룰북 9단계 저장·불러오기). save_game.gd에서 떼어 냄(2026-12-24).
## 다시 '시전'하지 않는다: 비용·사거리·시야·시전 훅(투명 해제·야생 마법·비전 방호 충전)·즉시 효과(회복·피해) 없이
## 그 주문이 건 상태·수정치·바꾼 값만 저장 때의 대상 모두에게 다시 건다.

const DROP := ["targets", "free", "fresh", "slot", "no_slot", "granted", "restore", "reaper", "cast_ctx"]


static func _sp() -> Variant:
	return load("res://scripts/rules/spellcasting.gd")


## 인스턴스에 남겨 둘 시전 선택(고른 원소·확대/축소·저주 종류…). 생물 참조가 든 값은 뺀다.
static func keep_opts(opts: Dictionary) -> Dictionary:
	var out := {}
	for k: Variant in opts:
		if k is String and not k in DROP and (opts[k] is String or opts[k] is bool or opts[k] is int or opts[k] is float):
			out[k] = opts[k]
	return out


## 이로운 대상에게만 걸면 다시 걸 수 있는 내성 주문(원치 않는 대상만 내성을 굴린다)
const FRIENDLY := ["haste", "enlarge_reduce", "sanctuary"]


## 다시 걸 수 있는 지속 주문: 내성·공격 판정이 없거나, 아군에게만 건 이로운 주문.
static func recastable(inst: Dictionary) -> bool:
	var id := str(inst["spell"])
	var sp := RulesDB.get_entry("spell", id)
	if sp.is_empty() or id in ["find_familiar", "find_steed", "animate_dead", "glyph_of_warding"]:  # 소환수는 save_extras.gd가 생물째 적는다
		return false
	if not sp.get("effects", {}).has("check"):
		return true
	return id in FRIENDLY and is_instance_valid(inst["caster"]) \
		and inst["targets"].all(func(t: Variant) -> bool: return is_instance_valid(t) and not t.is_hostile_to(inst["caster"]))


static func snapshot(world: Dictionary) -> Array:
	var Sp: Variant = _sp()
	var grid: Node = world["grid"]
	var out: Array = []
	for inst: Dictionary in Sp.instances.values():
		if not Sp.in_world(inst, world) or not recastable(inst) or not is_instance_valid(inst["caster"]):
			continue
		var c: Node = inst["caster"]
		var aim: Vector2i = inst.get("entity", {}).get("cell", grid.cell_of(c) if grid.has_creature(c) else Vector2i.ZERO)
		var names: Array = []
		for t: Variant in inst["targets"]:
			if is_instance_valid(t) and not str(t.name) in names:
				names.append(str(t.name))
		if not inst["targets"].is_empty() and is_instance_valid(inst["targets"][0]) and grid.has_creature(inst["targets"][0]):
			aim = grid.cell_of(inst["targets"][0])
		out.append({"spell": inst["spell"], "caster": str(c.name), "aim": [aim.x, aim.y], "slot": int(inst.get("slot", 0)),
			"targets": names, "opts": inst.get("opts", {}).duplicate(),
			"conc": int(c.concentration.get("turns_left", -1)) if c.concentration.get("instance") == inst["id"] else -2})
	return out


static func restore(world: Dictionary, list: Array, by_name: Dictionary) -> void:
	for rec: Dictionary in list:
		var caster: Node = by_name.get(rec["caster"])
		if caster == null or caster.dead:
			continue
		var targets: Array = rec.get("targets", []).filter(func(n: Variant) -> bool:
			return by_name.has(n) and not by_name[n].dead).map(func(n: Variant) -> Node: return by_name[n])
		if targets.is_empty() and not rec.get("targets", []).is_empty():
			continue  # 걸려 있던 생물이 이제 없다
		_apply(world, caster, rec, targets)


static func _apply(world: Dictionary, caster: Node, rec: Dictionary, targets: Array) -> void:
	var Sp: Variant = _sp()
	var spell := RulesDB.get_entry("spell", str(rec["spell"]))
	if spell.is_empty():
		return
	var slot := int(rec["slot"])
	var opts: Dictionary = (rec.get("opts", {}) as Dictionary).duplicate()
	opts.merge({"free": true, "restore": true, "slot": slot, "targets": targets}, true)
	var had: bool = caster.has_meta("casting_ability")
	var prev: Variant = caster.get_meta("casting_ability", "")
	caster.set_meta("casting_ability", str(opts.get("ability", Sp.ability_for(caster, spell["id"]))) if not opts.has("curse") else Sp.ability_for(caster, spell["id"]))
	var inst: Dictionary = Sp.new_instance(world, caster, spell, slot)
	inst["opts"] = keep_opts(opts)
	if spell["concentration"]:
		var left := int(rec["conc"])
		caster.start_concentration(spell["id"], {"instance": inst["id"], "turns_left": left if left > 0 else Sp._dur(spell, opts)})
	var ctx := {"world": world, "self": caster, "spell": spell, "aim": Vector2i(int(rec["aim"][0]), int(rec["aim"][1])),
		"opts": opts, "instance": inst, "slot": slot}
	if spell.has("script"):
		load("res://scripts/rules/features.gd").run(spell["script"], ctx)
	else:
		if not targets.is_empty():
			ctx["targets"] = targets
		Sp.resolve_effects(ctx)
	load("res://scripts/rules/spell_effects.gd")._finish_instance(inst)
	if had:
		caster.set_meta("casting_ability", prev)
	else:
		caster.remove_meta("casting_ability")


# ---------- 맵 이동 ----------

## 떠나기 전: 파티가 파티에게 건 '긴 휴식까지' 주문(마법 갑옷·원조…)과 지금 HP를 적어 둔다.
## 맵을 내릴 때 옛 맵에 묶인 인스턴스는 모두 끝난다 — 턴으로 세는 주문은 길을 가는 동안 끝난 것으로 친다.
static func pack(world: Dictionary) -> Dictionary:
	var names := {}
	for c: Variant in world.get("party", []):
		if is_instance_valid(c):
			names[str(c.name)] = [int(c.hp), int(c.temp_hp)]
	var spells: Array = snapshot(world).filter(func(rec: Dictionary) -> bool:
		return str(RulesDB.get_entry("spell", rec["spell"])["duration"]["type"]) in ["until_long_rest", "permanent"] and names.has(rec["caster"]) \
			and not rec["targets"].is_empty() and rec["targets"].all(func(n: String) -> bool: return names.has(n)))
	return {"spells": spells, "hp": names}


## 새 맵에 파티를 놓은 뒤 이어 건다.
static func unpack(world: Dictionary, party: Array, packed: Dictionary) -> void:
	var by_name := {}
	for c: Node in party:
		by_name[str(c.name)] = c
	var here: Dictionary = _sp().instances
	for id: Variant in here.keys():
		if here[id]["caster"] in party and not _sp().in_world(here[id], world):
			_sp().end_instance(id)  # 옛 맵에 묶인 것
	restore(world, packed.get("spells", []), by_name)
	for n: String in packed.get("hp", {}):
		if by_name.has(n) and not by_name[n].dead:
			by_name[n].hp = mini(int(packed["hp"][n][0]), by_name[n].hp_max)
			by_name[n].temp_hp = int(packed["hp"][n][1])
