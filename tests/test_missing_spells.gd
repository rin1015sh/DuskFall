extends "res://tests/test_case.gd"
## BG3에 있고 우리에게 없던 주문들(2026-12-28): 지배·변신·혼란·소환·수호자·구체·깨무는 눈길, 주문 설명.

const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const AI := preload("res://scripts/ai/simple_ai.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Factory := preload("res://scripts/rules/monster_factory.gd")


func _caster(w: Dictionary, sid: String, lv: int) -> Node:
	var r := preload("res://scripts/rules/character_builder.gd").build(preload("res://scripts/rules/character_builder.gd").default_spec("wizard", 12))
	var c := own(r["creature"])
	c.team = "party"
	c.abilities["int"] = 60  # 내성은 언제나 실패
	c.spells = [sid]
	_slots(c, [lv])
	w["grid"].place(c, Vector2i(0, 0))
	c.reset_turn()
	return c


func _slots(c: Node, lvs: Array) -> void:
	for lv: int in lvs:
		c.resources["spell_slot_%d" % lv] = {"current": 3, "max": 3}


func _foe(w: Dictionary, x: int, y: int, type: String = "humanoid") -> Node:
	var e := make_creature({"team": "enemy", "hp_max": 100, "creature_type": type})
	w["grid"].place(e, Vector2i(x, y))
	return e


func _cast(w: Dictionary, c: Node, sid: String, at: Vector2i, opts: Dictionary = {}) -> Dictionary:
	c.reset_turn()
	return Spellcasting.cast(w, c, sid, at, opts)


func test_dominate_switches_side_and_back() -> void:
	var w := make_world(["......", "......"])
	var c := _caster(w, "dominate_person", 5)
	var e := _foe(w, 3, 0)
	assert_true(_cast(w, c, "dominate_person", Vector2i(3, 0))["ok"])
	assert_eq(e.team, "party", "내 편으로 싸운다")
	assert_true(e.has_condition("dominated"))
	c.break_concentration("시험")
	assert_eq(e.team, "enemy", "주문이 끝나면 돌아간다")
	assert_false(e.has_condition("dominated"))
	var b := _foe(w, 5, 1, "beast")
	assert_false(_cast(w, c, "dominate_person", Vector2i(5, 1)).get("controlled", false), "인간형만")
	assert_eq(b.team, "enemy")


func test_polymorph_keeps_real_hp() -> void:
	var w := make_world(["......"])
	var c := _caster(w, "polymorph", 4)
	var e := _foe(w, 3, 0)
	e.hp = 77
	assert_true(_cast(w, c, "polymorph", Vector2i(3, 0))["ok"])
	assert_eq(str(e.get_meta("beast_form", "")), "cat")
	assert_true(e.is_incapacitated())
	Resolver.apply_damage(e, [{"amount": 50, "damage_type": "fire"}], {"attacker": c})
	assert_false(e.has_meta("beast_form"), "짐승이 쓰러지면 원래 모습")
	assert_eq(e.hp, 77, "원래 HP")
	assert_false(e.has_condition("polymorphed"))
	assert_true(c.concentration.is_empty(), "주문도 끝난다")


func test_confused_turn() -> void:
	var w := make_world(["......"])
	var c := _caster(w, "confusion", 4)
	var e := _foe(w, 3, 0)
	assert_true(_cast(w, c, "confusion", Vector2i(3, 0))["ok"])
	assert_true(e.has_condition("confused"))
	e.reset_turn()
	AI.take_turn(w, e)


func test_summons() -> void:
	var w := make_world(["........", "........", "........", "........"])
	var c := _caster(w, "conjure_elemental", 5)
	c.spells.append_array(["conjure_minor_elementals", "create_undead"])
	_slots(c, [4, 5, 6])
	assert_true(_cast(w, c, "conjure_elemental", Vector2i(4, 1), {"choice": "water_elemental"})["ok"])
	assert_eq(w["summons"].map(func(o: Node) -> String: return str(o.get_meta("monster")["id"])), ["water_elemental"])
	assert_true(_cast(w, c, "conjure_minor_elementals", Vector2i(1, 2))["ok"])
	assert_eq(w["summons"].filter(func(o: Node) -> bool: return not o.dead and o.team == "party").size(), 3, "메핏 둘")
	assert_false(_cast(w, c, "create_undead", Vector2i(1, 1))["ok"], "시체가 있어야 한다")
	var e := _foe(w, 1, 1)
	e.hp = 0
	e.dead = true
	assert_true(_cast(w, c, "create_undead", Vector2i(1, 1))["ok"])
	assert_eq(str(w["summons"][-1].get_meta("monster")["id"]), "mummy")


func test_guardian_spends_itself() -> void:
	var w := make_world(["........", "........"])
	var c := _caster(w, "guardian_of_faith", 4)
	assert_true(_cast(w, c, "guardian_of_faith", Vector2i(4, 0))["ok"])
	var e := _foe(w, 4, 1)
	Spellcasting.on_turn_start(w, e)
	assert_eq(e.hp, 80, "광휘 20")
	Spellcasting.on_turn_start(w, e)
	assert_eq(e.hp, 80, "한 턴에 한 번")


func test_globe_follows_steps() -> void:
	var w := make_world(["........", "........"])
	var c := _caster(w, "globe_of_invulnerability", 6)
	assert_true(_cast(w, c, "globe_of_invulnerability", Vector2i(1, 0))["ok"])
	var hp: int = c.hp
	Resolver.apply_damage(c, [{"amount": 30, "damage_type": "fire"}], {})
	assert_eq(c.hp, hp, "안에서는 다치지 않는다")
	w["grid"].move_creature(c, Vector2i(7, 1))
	Spellcasting.on_moved(w, c)
	assert_false(c.has_condition("globe_warded"), "나오면 풀린다")


func test_eyebite_recast_is_free() -> void:
	var w := make_world(["......", "......"])
	var c := _caster(w, "eyebite", 6)
	var a := _foe(w, 3, 0)
	var b := _foe(w, 4, 1)
	assert_true(_cast(w, c, "eyebite", Vector2i(3, 0), {"choice": "asleep"})["ok"])
	assert_true(a.has_condition("asleep"))
	assert_eq(c.resource("spell_slot_6"), 2)
	assert_true(_cast(w, c, "eyebite", Vector2i(4, 1), {"choice": "panicked"})["ok"])
	assert_true(b.has_condition("frightened"))
	assert_eq(c.resource("spell_slot_6"), 2, "다시 쓰기는 슬롯을 쓰지 않는다")


func test_every_spell_has_text() -> void:
	for sp: Dictionary in RulesDB.entries("spell"):
		if str(sp.get("game_status", "")) == "included":
			assert_true(str(sp.get("desc", {}).get("ko", "")) != "" and str(sp.get("desc", {}).get("en", "")) != "", "%s 설명" % sp["id"])
