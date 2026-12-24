extends "res://tests/test_case.gd"
## 중첩 규칙(룰북 4단계 — 2026-12-24): 같은 이름의 주문·물약은 겹쳐 더하지 않고, 하나가 끝나도 남은 하나가 이어진다.
## 장비 교체·저장·맵 이동과 섞여도 값이 새거나 사라지지 않는다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Sp := preload("res://scripts/rules/spellcasting.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Consumables := preload("res://scripts/rules/consumables.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Rest := preload("res://scripts/rules/rest.gd")


## [세계, 시전자 A, 시전자 B, 대상(전사)]
func _setup() -> Array:
	var w := make_world(["........", "........", "........", "........"])
	var out: Array = [w]
	for i in 3:
		var c: Node = own(Builder.build(Builder.default_spec("fighter" if i == 2 else "wizard", 9))["creature"])
		c.team = "party"
		c.name = ["ca", "cb", "tank"][i]
		w["grid"].place(c, Vector2i(2, 1 + i) if i < 2 else Vector2i(3, 1))
		out.append(c)
	return out


func _cast(w: Dictionary, c: Node, sid: String, t: Node, opts: Dictionary = {}) -> void:
	if not c.spells.has(sid):
		c.spells.append(sid)
	var o := {"targets": [t], "free": true}
	o.merge(opts, true)
	var r := Sp.cast(w, c, sid, w["grid"].cell_of(t), o)
	assert_true(r.get("ok", false), "%s 시전: %s" % [sid, r.get("reason", "")])


func _end_first() -> void:
	var ids: Array = Sp.instances.keys()
	ids.sort()
	Sp.end_instance(ids[0])


func test_same_spell_from_two_casters_counts_once() -> void:
	for row: Array in [["shield_of_faith", func(t: Node) -> float: return t.ac()],
			["bless", func(t: Node) -> float: return Resolver.avg_bonus_dice(t, "attack_roll")],
			["longstrider", func(t: Node) -> float: return t.speed()],
			["aid", func(t: Node) -> float: return t.hp_max],
			["haste", func(t: Node) -> float: return t.speed() * 100 + t.ac()]]:
		var s := _setup()
		var t: Node = s[3]
		var get_v: Callable = row[1]
		var v0: float = get_v.call(t)
		_cast(s[0], s[1], row[0], t)
		var v1: float = get_v.call(t)
		assert_true(v1 > v0, "%s 효과가 있다" % row[0])
		_cast(s[0], s[2], row[0], t)
		assert_eq(get_v.call(t), v1, "%s 두 번이어도 하나만" % row[0])
		_end_first()
		assert_eq(get_v.call(t), v1, "%s 하나가 끝나도 남은 하나가 이어진다" % row[0])
		_end_first()
		if row[0] != "haste":  # 가속은 마지막 하나가 끝나면 무기력(속도 0)
			assert_eq(get_v.call(t), v0, "%s 모두 끝나면 원래대로" % row[0])
		cleanup()


func test_different_spells_still_add() -> void:
	var s := _setup()
	var t: Node = s[3]
	var ac: int = t.ac()
	_cast(s[0], s[1], "shield_of_faith", t)
	_cast(s[0], s[2], "haste", t)
	assert_eq(t.ac(), ac + 4, "신앙의 방패 +2 · 가속 +2는 이름이 달라 함께")


func test_aid_recast_by_same_caster_does_not_grow() -> void:
	var s := _setup()
	var t: Node = s[3]
	var hp: int = t.hp_max
	for i in 4:
		_cast(s[0], s[1], "aid", t)
	assert_eq(t.hp_max, hp + 5, "원조 네 번도 +5")
	Rest.pass_time(s[0], -1)
	assert_eq(t.hp_max, hp, "긴 휴식에 끝난다")


func test_overlapping_field_changes_restore() -> void:
	var s := _setup()
	var t: Node = s[3]
	var before := [t.weight_kg, t.darkvision_tiles, t.senses.duplicate(), t.altitude]
	for sid: String in ["darkvision", "see_invisibility", "enlarge_reduce", "fly"]:
		for c: Node in [s[1], s[2]]:
			if sid == "see_invisibility":
				continue
			_cast(s[0], c, sid, t)
	assert_eq(t.weight_kg, float(before[0]), "집중을 새로 잡으면 확대는 끝난다")
	for i in Sp.instances.size():
		_end_first()
	assert_eq([t.weight_kg, t.darkvision_tiles, t.senses, t.altitude], before, "순서대로 끝나도 원래 값")


func test_haste_potion_with_haste_spell() -> void:
	var s := _setup()
	var t: Node = s[3]
	var ac: int = t.ac()
	var sp: int = t.speed()
	var potion := RulesDB.get_entry("item", "potion_of_speed")
	Consumables.apply(t, potion)
	Consumables.apply(t, potion)
	assert_eq([t.ac(), t.speed()], [ac + 2, sp * 2], "물약 두 병은 한 병")
	_cast(s[0], s[1], "haste", t)
	assert_eq([t.ac(), t.speed()], [ac + 2, sp * 2], "가속 주문과도 겹치지 않는다")
	s[0]["turns"].begin_turn(t)
	assert_eq(int(t.turn["action"]), 2, "추가 행동도 하나")
	Consumables.apply(t, RulesDB.get_entry("item", "elixir_of_heroism"))
	_cast(s[0], s[2], "bless", t)
	assert_near(Resolver.avg_bonus_dice(t, "attack_roll"), 2.5, 0.01, "영웅심의 영약 = 축복")



func test_linked_condition_keeps_its_own_duration() -> void:
	var c := make_creature({"team": "enemy"})
	var a := make_creature({"team": "party"})
	c.apply_condition("charmed", 2, a)
	c.apply_condition("hypnotized", 1, a)
	c.tick_conditions()
	assert_true(c.has_condition("charmed"), "매혹 2턴은 최면이 먼저 끝나도 남는다")
	c.tick_conditions()
	assert_false(c.has_condition("charmed"), "제 지속시간이 끝나면 풀린다(영구 매혹이 되지 않는다)")
	c.apply_condition("charmed", 1, a)
	c.apply_condition("hypnotized", 3, a)
	c.tick_conditions()
	assert_true(c.has_condition("charmed"), "최면이 남아 있으면 매혹도 이어진다")
	c.tick_conditions()
	c.tick_conditions()
	assert_false(c.has_condition("charmed") or c.has_condition("hypnotized"), "함께 끝난다")


func test_gear_change_keeps_running_spells() -> void:
	var s := _setup()
	var t: Node = s[3]
	var base: int = t.hp_max
	_cast(s[0], s[1], "aid", t)
	_cast(s[0], s[1], "darkvision", t)
	t.hp -= 10
	var hp: int = t.hp
	Builder.reapply(t, t.get_meta("spec"))
	assert_eq([t.hp_max, t.hp], [base + 5, hp], "장비를 갈아입어도 원조가 남는다")
	assert_true(t.senses.has("darkvision") and t.darkvision_tiles > 0, "암시야도")
	Rest.pass_time(s[0], -1)
	assert_eq([t.hp_max, t.darkvision_tiles, t.senses], [base, 0, []], "끝나면 원래 최대 HP — 깎이지 않는다")


func test_life_drain_survives_gear_change_until_rest() -> void:
	var s := _setup()
	var t: Node = s[3]
	var base: int = t.hp_max
	var m := make_creature({"team": "enemy"})
	load("res://scripts/rules/combat_monster.gd")._monster_effect(s[0], m, t, {"type": "damage", "dice": "7", "damage_type": "necrotic", "reduce_hp_max": true})
	assert_eq(t.hp_max, base - 7, "생명 흡수")
	Builder.reapply(t, t.get_meta("spec"))
	assert_eq(t.hp_max, base - 7, "장비 교체로 낫지 않는다")
	s[0]["stash"] = {}
	Rest.long_rest(s[0], [s[1], s[2], t], {"tiny_hut": true, "partial": true})
	assert_eq(t.hp_max, base, "긴 휴식에 돌아온다")


func test_save_load_keeps_buffs_and_hp() -> void:
	var s := _setup()
	var w: Dictionary = s[0]
	w["party"] = [s[1], s[2], s[3]]
	var t: Node = s[3]
	var base: int = t.hp_max
	_cast(w, s[1], "aid", t, {"targets": [t, s[1], s[2]]})
	_cast(w, s[2], "haste", t)
	_cast(w, s[1], "protection_from_energy", t, {"choice": "cold"})
	t.hp = 9
	for i in 3:
		var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
		assert_true(SaveGame.restore(w, snap), "불러오기 %d" % i)
	assert_eq([t.hp_max, t.hp], [base + 5, 9], "불러오기를 되풀이해도 원조는 +5, HP는 저장값")
	assert_eq(Sp.instances.values().filter(func(x: Dictionary) -> bool: return x["spell"] == "aid")[0]["targets"].size(), 3, "대상 셋 모두")
	assert_true(t.resists("cold") and not t.resists("fire"), "고른 원소 그대로")
	assert_false(t.has_condition("incapacitated"), "불러오기로 가속 무기력이 오지 않는다")
	assert_eq(s[2].concentration.get("id", ""), "haste", "집중도 이어진다")


func test_dead_readers_now_work() -> void:
	var s := _setup()
	var t: Node = s[3]
	_cast(s[0], s[1], "enhance_ability", t)
	assert_eq(Resolver.check_mode(t, "str"), 1, "능력 강화: 근력 판정 유리")
	assert_eq(Resolver.check_mode(t, "dex"), 0, "고르지 않은 능력은 그대로")
	_cast(s[0], s[2], "enlarge_reduce", t)
	assert_eq(Resolver._save_setup(t, "str", 10, {})["advantage"].size(), 1, "확대: 근력 내성 유리")
	var dex: int = t.save_bonus("dex")
	t.extra_modifiers.append({"effect": {"type": "modify", "stat": "saving_throw_flat", "ability": "dex", "add": -2}, "source": "slow"})
	assert_eq(t.save_bonus("dex"), dex - 2, "둔화: 민첩 내성 −2")


func test_rehearsal_keeps_spells_in_the_real_world() -> void:
	var s := _setup()
	var w: Dictionary = s[0]
	var t: Node = s[3]
	var base: int = t.hp_max
	_cast(w, s[1], "aid", t)
	var Rehearsal: Variant = load("res://scripts/rules/rehearsal.gd")
	Rehearsal.restore(w, Rehearsal.take(w))
	w["flags"] = {"later": true}
	assert_true(is_same(Sp.instances.values()[0]["world"], w), "반응 미리 돌리기 뒤에도 같은 세계")
	Rest.pass_time(w, -1)
	assert_eq(t.hp_max, base, "긴 휴식에 끝난다")


func test_two_copies_of_one_item_count_once() -> void:
	var Equipment: Variant = load("res://scripts/rules/equipment.gd")
	var rings: Array = Equipment.active_effects({"ring1": "ring_of_protection", "ring2": "ring_of_protection"})
	assert_eq(rings.size(), 1, "보호의 반지 둘 — 착용 효과 하나")


func test_half_orc_crit_triples_weapon_dice() -> void:
	var Hit: Variant = load("res://scripts/rules/resolver_hit.gd")
	var c := make_creature({"team": "party"})
	var parts := [{"dice": "2d6", "damage_type": "slashing"}, {"dice": "2d6", "damage_type": "slashing", "no_crit": true}]
	Dice.force([1, 1, 1, 1, 1, 1])
	var r: Array = Hit._roll_damage(c, {"damage": [parts[0]]}, parts, {"crit": true})
	assert_eq(int(r[0]["amount"]) + int(r[1]["amount"]), 6, "치명타 2d6 두 배 + 추가 2d6 = 주사위 여섯 개(네 배가 아님)")


func test_spell_variant_picked_before_cast() -> void:
	var Variants: Variant = load("res://scripts/rules/spell_variants.gd")
	var s := _setup()
	var t: Node = s[3]
	Variants.pick(s[1], "protection_from_energy", "cold")
	_cast(s[0], s[1], "protection_from_energy", t)
	assert_true(t.resists("cold") and not t.resists("fire"), "고른 냉기")
	Variants.pick(s[2], "enlarge_reduce", "reduce")
	var kg: float = t.weight_kg
	_cast(s[0], s[2], "enlarge_reduce", t)
	assert_eq(t.weight_kg, kg * 0.5, "아군에게도 축소를 고를 수 있다")
	assert_eq(Variants.picked(s[1], "enhance_ability"), "str", "안 고르면 첫 항목")
