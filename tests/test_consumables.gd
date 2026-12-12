extends "res://tests/test_case.gd"
## 마시는 소모품(scripts/rules/consumables.gd): 영약 하나만·긴 휴식까지, 물약 지속시간, 술 취함, 던진 물약 상태.

const Actions := preload("res://scripts/rules/actions.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func _hero(w: Dictionary, cell: Vector2i = Vector2i(0, 0)) -> Node:
	var f := make_creature({"team": "party", "abilities": {"str": 10, "dex": 14}, "hp_max": 30})
	w["grid"].place(f, cell)
	return f


func test_elixir_until_long_rest_and_one_at_a_time() -> void:
	var w := make_world(["...."])
	var f := _hero(w)
	f.inventory = {"elixir_of_hill_giant_strength": 1, "elixir_of_fire_resistance": 1}
	assert_true(Actions.execute(w, f, "drink:elixir_of_hill_giant_strength", Vector2i(0, 0))["ok"])
	assert_eq(f.ability_mod("str"), 5, "근력 21")
	assert_eq(f.inventory.get("elixir_of_hill_giant_strength", 0), 0, "마시면 사라진다")
	f.reset_turn()
	assert_true(Actions.execute(w, f, "drink:elixir_of_fire_resistance", Vector2i(0, 0))["ok"])
	assert_eq(f.ability_mod("str"), 0, "새 영약이 앞 영약을 지운다")
	assert_eq(int(Resolver.modify_amount(f, 10.0, "fire")), 5, "화염 저항")
	Rest.pass_time(w, 600)
	assert_true(Resolver.modify_amount(f, 10.0, "fire") < 10, "짧은 휴식으로는 안 끝난다")
	Rest.pass_time(w, -1)
	assert_eq(int(Resolver.modify_amount(f, 10.0, "fire")), 10, "긴 휴식에 끝난다")


func test_potion_turns_and_feed_rules() -> void:
	var w := make_world(["...."])
	var f := _hero(w)
	f.inventory = {"potion_of_speed": 1, "mug_of_beer": 1}
	var base: int = f.speed()
	assert_true(Actions.execute(w, f, "drink:potion_of_speed", Vector2i(0, 0))["ok"])
	assert_eq(f.speed(), base * 2, "가속: 속도 2배")
	for i in 3:
		f.tick_conditions()
	assert_eq(f.speed(), base, "3턴 뒤 끝")
	var keys: Array = Actions.list_for(w, f)["items"]
	assert_true("drink:mug_of_beer" in keys and not "feed:mug_of_beer" in keys and not "throw_potion:mug_of_beer" in keys, "술은 자기만 마신다")
	f.reset_turn()
	assert_true(Actions.execute(w, f, "drink:mug_of_beer", Vector2i(0, 0))["ok"])
	assert_true(f.has_condition("drunk"), "술 → 취함")


func test_thrown_potion_applies_condition() -> void:
	var w := make_world(["....."])
	var f := _hero(w)
	var g := make_creature({"team": "enemy", "hp_max": 20})
	w["grid"].place(g, Vector2i(3, 0))
	f.inventory = {"potion_of_sleep": 1}
	assert_true(Actions.execute(w, f, "throw_potion:potion_of_sleep", Vector2i(3, 0))["ok"])
	assert_true(g.has_condition("asleep"), "던진 수면 물약 → 잠듦")


func test_vigilance_and_viciousness() -> void:
	var w := make_world(["...."])
	var f := _hero(w)
	var before: int = Resolver.crit_threshold_for(f, f, {})
	f.inventory = {"elixir_of_viciousness": 1}
	assert_true(Actions.execute(w, f, "drink:elixir_of_viciousness", Vector2i(0, 0))["ok"])
	assert_eq(Resolver.crit_threshold_for(f, f, {}), before - 1, "치명타 눈 −1")
	f.reset_turn()
	f.inventory = {"elixir_of_vigilance": 1}
	assert_true(Actions.execute(w, f, "drink:elixir_of_vigilance", Vector2i(0, 0))["ok"])
	assert_eq(Resolver.crit_threshold_for(f, f, {}), before, "영약은 하나만")
	assert_false(f.apply_condition("surprised", -1, "combat_start"), "기습 면역")


func test_special_arrow_hits_and_is_used_up() -> void:
	var w := make_world([".......", "......."])
	var f := _hero(w)
	f.weapon_proficiencies = ["simple", "martial"]
	f.weapon_sets = {"melee": {"main": "dagger", "off": ""}, "ranged": {"main": "longbow"}}
	var g := make_creature({"team": "enemy", "hp_max": 60, "creature_type": "beast"})
	w["grid"].place(g, Vector2i(4, 0))
	f.inventory = {"arrow_of_beast_slaying": 1, "barbed_arrow": 1}
	assert_true("shoot_arrow:barbed_arrow" in Actions.list_for(w, f)["items"], "활이 있으면 특수 화살")
	Dice.force([20, 8, 8, 8, 8])
	var r := Actions.execute(w, f, "shoot_arrow:arrow_of_beast_slaying", w["grid"].cell_of(g))
	assert_true(r.get("hit", false))
	Dice.clear_forced()
	assert_true(g.hp_max - g.hp >= 26, "야수 처치: 무기 주사위 한 번 더(처치 없으면 최대 18)")
	assert_eq(f.inventory.get("arrow_of_beast_slaying", 0), 0, "쏘면 사라진다")
	f.reset_turn()
	Dice.force([19])
	assert_true(Actions.execute(w, f, "shoot_arrow:barbed_arrow", w["grid"].cell_of(g)).get("hit", false))
	assert_true(g.has_condition("bleeding"), "미늘 화살 → 출혈")
	f.weapon_sets["ranged"] = {"main": "dagger"}
	f.inventory = {"barbed_arrow": 1}
	assert_false("shoot_arrow:barbed_arrow" in Actions.list_for(w, f)["items"], "활이 없으면 못 쏜다")


func test_weapon_coating() -> void:
	var w := make_world(["...."])
	var f := _hero(w)
	f.weapon_proficiencies = ["simple", "martial"]
	f.weapon_sets = {"melee": {"main": "longsword", "off": ""}, "ranged": {"main": "longbow"}}
	var g := make_creature({"team": "enemy", "hp_max": 60})
	w["grid"].place(g, Vector2i(1, 0))
	f.inventory = {"basic_poison": 1, "oil_of_accuracy": 1}
	assert_true(Actions.execute(w, f, "coat:basic_poison", Vector2i(0, 0))["ok"])
	assert_eq(f.turn["bonus"], 0, "바르기는 보너스 행동")
	assert_true(f.has_condition("coat_basic_poison"))
	Dice.force([19, 5, 1])
	Actions.execute(w, f, "attack", Vector2i(1, 0))
	assert_true(g.has_condition("poisoned"), "명중 → 건강 DC 11 실패 → 중독")
	f.reset_turn()
	assert_true(Actions.execute(w, f, "coat:oil_of_accuracy", Vector2i(0, 0))["ok"])
	assert_false(f.has_condition("coat_basic_poison"), "코팅은 하나만")
	assert_true(f.has_condition("coat_oil_of_accuracy"))
	f.reset_turn()
	f.inventory["basic_poison"] = 1
	f.active_set = "ranged"
	assert_true(Actions.execute(w, f, "coat:basic_poison", Vector2i(0, 0))["ok"])
	assert_true(f.has_condition("coat_oil_of_accuracy"), "BG3: 코팅은 세트마다 하나 — 근접 세트 코팅은 남는다")
	assert_true(f.has_condition("coat_basic_poison"))
	g.remove_condition("poisoned")
	f.active_set = "melee"
	f.reset_turn()
	Dice.force([19, 5, 1])
	Actions.execute(w, f, "attack", Vector2i(1, 0))
	assert_false(g.has_condition("poisoned"), "원거리 세트에 바른 독은 근접 명중에 안 듣는다")
