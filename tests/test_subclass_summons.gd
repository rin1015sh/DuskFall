extends "res://tests/test_case.gd"
## 동작이 없던 하위 클래스 기능 여덟(2026-12-28): 생각 읽기·위장 신분·곰팡이 감염·저주받은 망령·언데드 노예·실험적 연금술·마법사의 손·새 모습

const Builder := preload("res://scripts/rules/character_builder.gd")
const Features := preload("res://scripts/rules/features.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const CombatMonster := preload("res://scripts/rules/combat_monster.gd")
const Life := preload("res://scripts/rules/summon_life.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const U := preload("res://scripts/rules/spell_util.gd")


func _pc(cls: String, lv: int, sub: String) -> Node:
	var spec := Builder.default_spec(cls, lv)
	spec["subclass"] = sub
	spec["species"] = "human"
	var r := Builder.build(spec)
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	return own(r["creature"])


func _foe(v: Dictionary = {}) -> Node:
	var d := {"name": "foe", "team": "enemy", "ac_base": 5, "hp_max": 10, "creature_type": "humanoid"}
	d.merge(v, true)
	return make_creature(d)


func _world(c: Node, foe: Node = null, at := Vector2i(2, 0)) -> Dictionary:
	var w := make_world(["..............", "..............", ".............."])
	w["party"] = [c]
	w["grid"].place(c, Vector2i(0, 0))
	if foe != null:
		w["grid"].place(foe, at)
	c.reset_turn()
	c.refresh_reaction()
	return w


func _kill(t: Node, by: Node) -> void:
	Resolver.apply_damage(t, [{"amount": 99, "damage_type": "slashing"}], {"attacker": by})


func _summons(w: Dictionary) -> Array:
	var out: Array = w.get("summons", []).filter(func(o: Variant) -> bool: return is_instance_valid(o) and not o.dead)
	for o: Node in w.get("summons", []):
		if not o in _owned:
			own(o)
	return out


func test_read_thoughts_and_false_identity() -> void:
	var c := _pc("cleric", 6, "knowledge")
	var w := _world(c)
	var n: int = c.resource("channel_divinity")
	assert_true(Features.use(w, c, "read_thoughts")["ok"])
	assert_eq(c.resource("channel_divinity"), n - 1)
	assert_true(w["dialogue_tags"].has("thoughts"), "말할 때 속마음")
	assert_eq(str(c.concentration["id"]), "detect_thoughts")
	var r := _pc("rogue", 9, "assassin")
	var w2 := _world(r)
	assert_true(Features.use(w2, r, "infiltration_expertise")["ok"])
	assert_true(r.has_meta("disguised") and w2["dialogue_tags"].has("disguised"))


func test_fungal_infestation() -> void:
	var c := _pc("druid", 6, "spores")
	var foe := _foe({"inventory": {"gold": 7, "dagger": 1}})
	var w := _world(c, foe)
	assert_eq(c.resource("fungal_infestation"), 4)
	_kill(foe, c)
	var s := _summons(w)
	assert_eq(s.size(), 1, "좀비 하나")
	var z: Node = s[0]
	assert_eq(str(z.get_meta("monster")["id"]), "fungal_zombie")
	assert_eq(w["grid"].cell_of(z), Vector2i(2, 0), "시체가 있던 자리에서")
	assert_eq(str(z.team), str(c.team))
	assert_false(w["grid"].has_creature(foe), "시체가 몸째 일어났다")
	assert_eq(int(w["grid"].object_at(Vector2i(2, 0))["loot"]["gold"]), 7, "지닌 것은 바닥에")
	assert_eq(c.resource("fungal_infestation"), 3)
	assert_false(c.can_react(), "반응을 썼다")
	# 곰팡이 물림: 문 자국을 단 채 죽으면 새끼 좀비(반응 없이)
	var bitten := _foe({"name": "bitten"})
	w["grid"].place(bitten, Vector2i(5, 1))
	bitten.apply_condition("crawling_gnaw", 10, z)
	_kill(bitten, c)
	s = _summons(w)
	assert_eq(s.size(), 2)
	var baby: Node = s[1]
	assert_eq(baby.hp, 10)
	for i in 9:
		Life.on_turn_end(w, baby)
	assert_true(w["grid"].has_creature(baby))
	Life.on_turn_end(w, baby)
	assert_false(w["grid"].has_creature(baby), "열 턴 뒤 삭는다")


func test_fungal_limits() -> void:
	var c := _pc("druid", 6, "spores")
	var far := _foe()
	var w := _world(c, far, Vector2i(3, 0))
	_kill(far, c)
	assert_eq(_summons(w).size(), 0, "세 칸은 멀다")
	var dead := _foe({"name": "bones", "creature_type": "undead"})
	w["grid"].place(dead, Vector2i(1, 0))
	_kill(dead, c)
	assert_eq(_summons(w).size(), 0, "짐승·인간형만")
	c.reaction_settings["fungal_infestation"] = "off"
	var near := _foe({"name": "near"})
	w["grid"].place(near, Vector2i(1, 1))
	_kill(near, c)
	assert_eq(_summons(w).size(), 0, "꺼 두면 안 쓴다")


func test_accursed_spectre() -> void:
	var c := _pc("warlock", 6, "hexblade")
	var foe := _foe()
	var w := _world(c, foe, Vector2i(6, 0))
	assert_true(Features.use(w, c, "hexblades_curse", foe)["ok"])
	var ally := make_creature({"name": "pal", "team": "party", "hp_max": 20})
	w["grid"].place(ally, Vector2i(5, 0))
	_kill(foe, ally)
	var s := _summons(w)
	assert_eq(s.size(), 1, "12칸 안 아군이 죽여도")
	var m: Node = s[0]
	assert_eq(str(m.get_meta("monster")["id"]), "bound_shade", "보통 크기")
	assert_eq(m.speed_tiles, 0)
	assert_eq(m.temp_hp, 3)
	assert_true(w["grid"].has_creature(foe), "넋만 일어난다 — 시체는 남는다")
	# 넋 삼키기: 피해 + 매력, 워락이 절반 회복 / 넋 당기기: 끌려온다
	var prey := _foe({"name": "prey", "hp_max": 200, "abilities": {"con": 1}})
	w["grid"].place(prey, Vector2i(11, 0))
	c.hp = 1
	var acts: Array = m.get_meta("monster")["actions"]
	assert_true(str(acts[0]["fail"][0]["dice"]).ends_with("%+d" % c.ability_mod("cha")))
	Dice.force([1, 6, 6])
	CombatMonster._monster_save_action(w, m, acts[0], prey)
	assert_eq(200 - prey.hp, 12 + c.ability_mod("cha"))
	assert_eq(c.hp, 1 + (12 + c.ability_mod("cha")) / 2)
	Dice.force([1, 3])
	CombatMonster._monster_save_action(w, m, acts[1], prey)
	assert_eq(w["grid"].cell_of(prey), Vector2i(8, 0), "세 칸 끌려온다")


func test_spectre_needs_curse_and_soul() -> void:
	var c := _pc("warlock", 6, "hexblade")
	var foe := _foe()
	var w := _world(c, foe)
	_kill(foe, c)
	assert_eq(_summons(w).size(), 0, "저주 없이는 안 일어난다")
	var golem := _foe({"name": "golem", "creature_type": "construct"})
	w["grid"].place(golem, Vector2i(3, 1))
	golem.apply_condition("hexblades_curse", -1, c)
	_kill(golem, c)
	assert_eq(_summons(w).size(), 0, "구조물엔 넋이 없다")


func test_undead_thralls() -> void:
	var c := _pc("wizard", 6, "necromancer")
	var foe := _foe()
	var w := _world(c, foe, Vector2i(1, 0))
	_kill(foe, c)
	assert_true(Spellcasting.cast(w, c, "animate_dead", Vector2i(1, 0))["ok"])
	var s := _summons(w)
	assert_eq(s.size(), 2, "하나 더")
	assert_eq(s.map(func(o: Node) -> String: return o.get_meta("monster")["id"]), ["zombie", "skeleton"])
	assert_eq(s[0].hp_max, 15 + 6)
	assert_eq(int(s[0].get_meta("bonus_damage")), c.proficiency_bonus)
	c.reset_turn()
	assert_true(Spellcasting.cast(w, c, "animate_dead", Vector2i(1, 0))["ok"])
	assert_eq(_summons(w).size(), 2, "다시 쓰면 앞의 것은 무너진다")
	# 저장해도 일어난 시체의 주인이 산 채로 돌아오지 않는다
	assert_true(w["gone"].has(":foe"))


func test_experimental_alchemy() -> void:
	var Alchemy := preload("res://scripts/rules/alchemy.gd")
	var c := _pc("wizard", 2, "transmuter")
	var w := _world(c)
	c.inventory["amber_petal"] = 2
	c.inventory["spore_cap"] = 4
	var had := int(c.inventory.get("potion_of_healing", 0))
	Dice.force([20])
	assert_eq(int(Alchemy.make(w, "potion_of_healing", c)["count"]), 2)
	assert_eq(int(c.inventory["potion_of_healing"]), had + 2)
	Dice.force([2])
	assert_eq(int(Alchemy.make(w, "potion_of_healing", c)["count"]), 1)


func test_lasting_hand() -> void:
	var r := _pc("rogue", 3, "arcane_trickster")
	var guard := _foe({"name": "guard", "team": "neutral"})
	guard.faction = "watch"
	var w := _world(r, guard, Vector2i(3, 1))
	guard.facing = Vector2i(-1, 0)
	for x: int in [2, 4]:
		w["grid"].place_object(Vector2i(x, 0), {"id": "chest", "owner": "watch", "loot": {"dagger": 1}})
	assert_true(Spellcasting.cast(w, r, "mage_hand", Vector2i(1, 0))["ok"])
	assert_true(U.find_entity(r, "mage_hand")["entity"]["unseen"])
	for i in 15:
		Spellcasting.on_turn_end(w, r)
	assert_false(U.find_entity(r, "mage_hand").is_empty(), "열 턴이 지나도 남는다")
	r.reset_turn()
	var none: Dictionary = Actions._entity_action(w, r, "mage_hand", Vector2i(2, 0), null)
	assert_true(none["ok"])
	assert_eq(none.get("witness"), null, "첫 손질은 아무도 못 본다")
	r.reset_turn()
	assert_true(Actions._entity_action(w, r, "mage_hand", Vector2i(4, 0), null).get("witness") != null, "드러난 뒤에는 들킨다")
	var wz := _pc("wizard", 3, "transmuter")
	wz.spells.append("mage_hand")
	var w2 := _world(wz)
	Spellcasting.cast(w2, wz, "mage_hand", Vector2i(1, 0))
	for i in 10:
		Spellcasting.on_turn_end(w2, wz)
	assert_true(U.find_entity(wz, "mage_hand").is_empty(), "보통 손은 열 턴")


func test_bird_form() -> void:
	var c := _pc("wizard", 10, "transmuter")
	var w := _world(c)
	var hp: int = c.hp
	var ac: int = c.ac_base
	assert_true(Features.use(w, c, "shapechanger")["ok"])
	assert_eq([c.hp, c.ac_base, c.speed_tiles, str(c.size)], [5, 12, 12, "tiny"])
	assert_true(c.has_condition("flying"))
	assert_eq(c.resource("shapechanger"), 0)
	assert_eq(str(preload("res://scripts/rules/cutout.gd").look(c)["body"]), "bird")
	Resolver.apply_damage(c, [{"amount": 30, "damage_type": "slashing"}], {})
	assert_false(c.has_meta("beast_form"))
	assert_true(c.concentration.is_empty() and not c.has_condition("flying"), "형태가 다하면 집중도 끝")
	assert_eq(c.ac_base, ac)
	assert_true(c.hp > hp - 13 and c.hp <= hp, "넘친 피해는 이어지지 않는다(떨어진 만큼만)")
	assert_eq(c.altitude, 0)
	# 다섯 턴 뒤 저절로
	Resolver.heal(c, 99)
	c.resources["shapechanger"]["current"] = 1
	c.reset_turn()
	Features.use(w, c, "shapechanger")
	for i in 5:
		Spellcasting.on_turn_end(w, c)
	assert_false(c.has_meta("beast_form"))


func test_bird_form_survives_save() -> void:
	var c := _pc("wizard", 10, "transmuter")
	c.name = "bird"
	var w := _world(c)
	var hp: int = c.hp
	Features.use(w, c, "shapechanger")
	c.hp = 3
	var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
	c.break_concentration("시험")
	assert_true(SaveGame.restore(w, snap))
	assert_eq(str(c.get_meta("beast_form", "")), "blue_jay")
	assert_eq(c.hp, 3)
	assert_true(c.has_condition("flying"))
	c.break_concentration("시험")
	assert_false(c.has_meta("beast_form"))
	assert_true(c.hp > hp - 13 and c.hp <= hp)
	assert_eq(c.altitude, 0)


func test_shade_fights_from_where_it_stands() -> void:
	var c := _pc("warlock", 6, "hexblade")
	var prey := _foe({"name": "prey", "hp_max": 60, "abilities": {"con": 1}})
	var w := _world(c, prey, Vector2i(12, 1))
	var m: Node = Life.raise(w, c, "bound_shade", Vector2i(3, 1), 10)
	own(m)
	m.reset_turn()
	Dice.force([1, 6, 6])
	load("res://scripts/ai/simple_ai.gd").take_turn(w, m)
	assert_eq(w["grid"].cell_of(m), Vector2i(3, 1), "움직이지 못한다")
	assert_true(prey.hp < 60, "아홉 칸 밖에서도 넋을 노린다")
