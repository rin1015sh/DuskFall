extends "res://tests/test_case.gd"
## 던질 것 고르기·빈 칸·생물 던지기, 비살상, 염력(2026-12-25, 룰북 3·4단계).

const Actions := preload("res://scripts/rules/actions.gd")
const Throwing := preload("res://scripts/rules/throwing.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Results := preload("res://scripts/rules/battle_results.gd")
const Nonlethal := preload("res://scripts/rules/nonlethal.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Monsters := preload("res://scripts/rules/monster_factory.gd")


func _scene() -> Array:
	var w := make_world(["..........", "..........", ".........."])
	w["flags"] = {}
	var c := make_creature({"team": "party", "abilities": {"str": 18}})
	c.name = "hero"
	c.is_player_character = true
	w["party"] = [c]
	w["grid"].place(c, Vector2i(2, 1))
	c.reset_turn()
	return [w, c]


func test_choose_what_to_throw_and_throw_at_empty_cell() -> void:
	var s := _scene()
	var w: Dictionary = s[0]
	var c: Node = s[1]
	w["grid"].place_object(Vector2i(1, 1), {"id": "oil", "material": "wood", "hp": 8, "weight_kg": 30, "art": "barrel.intact", "contents": {"surface": "grease", "radius": 1}})
	w["grid"].place_object(Vector2i(3, 0), {"id": "box", "material": "wood", "hp": 18, "weight_kg": 20, "art": "crate.intact", "loot": {"gold": 7}})
	var keys: Array = Actions.list_for(w, c)["common"].filter(func(k: String) -> bool: return k.begins_with("throw"))
	assert_eq(keys, ["throw:3_0", "throw:1_1"])
	assert_eq(str(Actions.def_of("throw:1_1")["name"]["ko"]), "던지기: 기름통")
	var r: Dictionary = Actions.execute(w, c, "throw:3_0", Vector2i(6, 1))
	assert_true(r["ok"], str(r))
	assert_eq(int(w["grid"].object_at(Vector2i(6, 1)).get("loot", {}).get("gold", 0)), 7, "상자는 물건째 옮겨 간다")
	assert_true(w["grid"].object_at(Vector2i(3, 0)).is_empty())
	c.reset_turn()
	assert_true(Actions.execute(w, c, "throw:1_1", Vector2i(5, 1))["ok"])
	assert_eq(w["grid"].surface_id(Vector2i(5, 1)), "grease", "기름통은 떨어진 자리에서 깨진다")


func test_throw_a_goblin_off() -> void:
	var s := _scene()
	var w: Dictionary = s[0]
	var c: Node = s[1]
	var g: Node = own(Monsters.spawn("goblin_warrior", "enemy"))
	w["grid"].place(g, Vector2i(3, 1))
	assert_true(Throwing.liftable(c, g), "%skg" % g.weight_kg)
	Dice.force([1])
	var r: Dictionary = Actions.execute(w, c, "throw:3_1", Vector2i(6, 1))
	assert_eq(r.get("success"), false, "못 들면 공격 하나만 쓴다")
	assert_eq(w["grid"].cell_of(g), Vector2i(3, 1))
	c.reset_turn()
	Dice.force([20])
	r = Actions.execute(w, c, "throw:3_1", Vector2i(6, 1))
	assert_true(r["success"])
	assert_eq(w["grid"].cell_of(g), Vector2i(6, 1))
	assert_true(g.dead or g.hp < g.hp_max)
	assert_true(r["hostile"], "적대 행동이다")


func test_heavy_or_large_creatures_stay_put() -> void:
	var s := _scene()
	var o: Node = own(Monsters.spawn("ogre", "enemy"))
	s[0]["grid"].place(o, Vector2i(3, 1), 1)
	assert_false(Throwing.liftable(s[1], o))


func test_nonlethal_melee_knocks_out() -> void:
	var s := _scene()
	var w: Dictionary = s[0]
	var c: Node = s[1]
	Actions.toggle_passive(c, "nonlethal")
	var g: Node = own(Monsters.spawn("goblin_warrior", "enemy"))
	g.set_meta("story_id", "gob")
	g.hp = 1
	w["grid"].place(g, Vector2i(3, 1))
	Dice.force([15])
	Combat.attack(w, c, g)
	assert_true(g.dead and Nonlethal.is_spared(g), "기절")
	Results.record_deaths(w)
	assert_true(w["flags"].has("spared_gob") and w["flags"].has("dead_gob"))
	Nonlethal.wake_all(w)
	assert_true(w["grid"].creature_at(Vector2i(3, 1), true) == null, "깨어나 떠났다")


func test_nonlethal_not_for_undead_or_ranged() -> void:
	var c := make_creature({"team": "party"})
	c.options["nonlethal"] = "on"
	assert_false(Nonlethal.wants(c, {"kind": "ranged"}))
	assert_true(Nonlethal.wants(c, {"kind": "melee"}))
	var z: Node = own(Monsters.spawn("zombie", "enemy"))
	assert_false(Nonlethal.can(z))


func test_telekinesis_hurls_and_recasts() -> void:
	var s := _scene()
	var w: Dictionary = s[0]
	var c: Node = s[1]
	c.spells = ["telekinesis"]
	c.spellcasting_ability = "int"
	c.resources["spell_slot_5"] = {"current": 1, "max": 1, "recharge": "long"}
	var g: Node = own(Monsters.spawn("ogre", "enemy"))
	w["grid"].place(g, Vector2i(5, 1), 1)
	Dice.force([1])
	var r: Dictionary = Spellcasting.cast(w, c, "telekinesis", Vector2i(5, 1), {"second_cell": Vector2i(8, 1)})
	assert_true(r["ok"], str(r))
	assert_eq(w["grid"].cell_of(g), Vector2i(8, 1), "오우거도 던진다")
	w["grid"].place_object(Vector2i(4, 0), {"id": "rock", "material": "stone", "hp": 60, "weight_kg": 800, "art": "boulder_mossy.a"})
	c.reset_turn()
	r = Spellcasting.cast(w, c, "telekinesis", Vector2i(4, 0), {"second_cell": Vector2i(6, 2)})
	assert_true(r["ok"] and r.get("recast", false), str(r))
	assert_eq(str(w["grid"].object_at(Vector2i(6, 2)).get("id", "")), "rock")
	assert_eq(c.resource("spell_slot_5"), 0)
