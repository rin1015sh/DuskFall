extends "res://tests/test_case.gd"
## 적의 가방(ai/satchel.gd)과 쏘는 이(ai/archer.gd) — 2026-12-28

const AI := preload("res://scripts/ai/simple_ai.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const Satchel := preload("res://scripts/ai/satchel.gd")
const Loot := preload("res://scripts/rules/loot.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")
const ROW := "..............."


func _foe(at: Vector2i, w: Dictionary) -> Node:
	var c := make_creature({"team": "party", "hp_max": 500, "ac_base": 1})
	c.reset_turn()
	w["grid"].place(c, at)
	return c


func _mob(id: String, at: Vector2i, w: Dictionary, bag: Dictionary = {}) -> Node:
	var m: Node = own(MF.spawn(id))
	m.reset_turn()
	m.inventory.merge(bag, true)
	w["grid"].place(m, at)
	return m


func test_flask_hits_a_cluster() -> void:
	var w := make_world([ROW, ROW, ROW])
	var k := _mob("kobold_flinger", Vector2i(0, 1), w, {"alchemists_fire": 2})
	var a := _foe(Vector2i(4, 1), w)
	var b := _foe(Vector2i(5, 1), w)
	AI.monster_turn(w, k)
	assert_eq(int(k.inventory.get("alchemists_fire", 0)), 1, "한 병만 줄었다")
	assert_true(a.has_condition("burning") and b.has_condition("burning"), "둘 다 불이 붙었다")
	assert_true(w["grid"].distance_between(k, a) >= 4, "던지고 달려들지 않는다")


func test_flask_spares_friends() -> void:
	var w := make_world([ROW, ROW, ROW])
	var k := _mob("kobold_flinger", Vector2i(0, 1), w, {"alchemists_fire": 1})
	_mob("goblin_warrior", Vector2i(5, 2), w)
	_foe(Vector2i(4, 1), w)
	_foe(Vector2i(5, 1), w)
	AI.monster_turn(w, k)
	assert_eq(int(k.inventory.get("alchemists_fire", 0)), 1, "제 편이 휘말리면 안 던진다")


func test_one_flask_a_round() -> void:
	var w := make_world([ROW, ROW, ROW])
	var a := _mob("kobold_flinger", Vector2i(0, 0), w, {"alchemists_fire": 1})
	var b := _mob("kobold_flinger", Vector2i(0, 2), w, {"alchemists_fire": 1})
	var p := _foe(Vector2i(5, 1), w)
	_foe(Vector2i(6, 1), w)
	assert_true(Satchel.throw_best(w, a, p), "첫 병")
	w["turns"] = own(load("res://scripts/rules/turn_manager.gd").new())
	w["throws"] = {"enemy": w["turns"].round_number}
	assert_false(Satchel.throw_best(w, b, p), "같은 라운드에는 하나")
	w["turns"].round_number += 1
	assert_true(Satchel.throw_best(w, b, p), "다음 라운드에는 또")


func test_special_arrow_is_spent() -> void:
	var w := make_world([ROW, ROW, ROW])
	var g := _mob("goblin_archer", Vector2i(0, 1), w, {"arrow_of_fire": 2})
	var p := _foe(Vector2i(6, 1), w)
	Dice.force([15])
	var hp: int = p.hp
	AI.monster_turn(w, g)
	Dice.clear_forced()
	assert_eq(int(g.inventory.get("arrow_of_fire", 0)), 1, "불 화살 하나")
	assert_true(p.hp < hp, "맞았다")


func test_dull_beast_keeps_its_bag_shut() -> void:
	var w := make_world([ROW])
	var b := _mob("wolf", Vector2i(0, 0), w, {"alchemists_fire": 1})
	assert_false(Satchel.handy(b), "늑대는 가방을 모른다")


func test_poison_then_strike() -> void:
	var w := make_world([ROW])
	var c := _mob("bandit_captain", Vector2i(0, 0), w, {"simple_toxin": 1})
	var p := _foe(Vector2i(1, 0), w)
	Satchel.open(w, c, p)
	assert_true(c.has_condition("coat_simple_toxin"), "칼에 독을 발랐다")
	assert_false(c.inventory.has("simple_toxin"), "독병을 비웠다")


func test_hurt_man_drinks() -> void:
	var w := make_world([ROW])
	var c := _mob("bandit", Vector2i(0, 0), w, {"potion_of_healing": 1})
	_foe(Vector2i(8, 0), w)
	c.hp = 4
	AI.monster_turn(w, c)
	assert_true(c.hp > 4, "마셨다")
	assert_false(c.inventory.has("potion_of_healing"), "물약이 줄었다")


func test_archer_backs_off_after_shooting() -> void:
	var w := make_world([ROW, ROW, ROW])
	var g := _mob("bandit_crossbowman", Vector2i(6, 1), w)
	var p := _foe(Vector2i(9, 1), w)
	AI.monster_turn(w, g)
	assert_true(g.turn.get("ai_ranged_used", false), "쐈다")
	assert_true(w["grid"].distance_between(g, p) > 3, "쏘고 물러났다(%d)" % w["grid"].distance_between(g, p))


func test_swordsman_runs_in() -> void:
	var w := make_world([ROW])
	var g := _mob("goblin_warrior", Vector2i(0, 0), w)
	var p := _foe(Vector2i(13, 0), w)
	AI.monster_turn(w, g)
	assert_true(g.turn.get("dashed", false), "닿지 않으면 질주")
	assert_true(w["grid"].distance_between(g, p) <= 2, "붙었다(%d)" % w["grid"].distance_between(g, p))


## 갈라진 잡몹: 검사에게는 활이 없고, 궁수는 활이 있으며 원래 무리와 한패다. 가방 물건은 모두 AI가 쓸 줄 아는 것
func test_split_mobs_and_packs() -> void:
	var kin := 0
	for id: String in RulesDB.ids("monster"):
		var m := RulesDB.get_entry("monster", id)
		if m.has("kin"):
			kin += 1
			assert_false(RulesDB.get_entry("monster", str(m["kin"])).is_empty(), id)
			assert_eq(str(m["ai"]["role"]), "archer", id)
			assert_eq(own(MF.spawn(id)).faction, str(m["kin"]), id + " 한패")
			assert_false(MF.actions(own(MF.spawn(str(m["kin"])))).any(func(a: Dictionary) -> bool: return a.get("kind", "") == "ranged"), str(m["kin"]) + "에게는 활이 없다")
		for r: Dictionary in m.get("pack", []):
			var it := RulesDB.get_entry("item", str(r["item"]))
			var use: Dictionary = it.get("use", {})
			assert_true(use.has("throw") or use.has("coat") or use.has("arrow") or str(r["item"]) == "potion_of_speed" or str(r["item"]).ends_with("healing"), "%s: %s" % [id, r["item"]])
			if use.has("arrow"):
				assert_false(Satchel.ranged_action(own(MF.spawn(id))).is_empty(), "%s: 화살에 활이 없다" % id)
	assert_true(kin >= 8, "갈라진 잡몹 %d" % kin)


func test_pack_is_rolled_once_per_place() -> void:
	var a: Node = own(MF.spawn("goblin_boss"))
	a.name = "boss_a"
	Loot.roll("hill_path", a)
	assert_true(int(a.inventory.get("potion_of_healing", 0)) >= 1, "두목은 물약을 갖고 있다 %s" % a.inventory)
	var n: int = a.inventory.get("potion_of_healing", 0)
	Loot.roll("hill_path", a)
	assert_eq(int(a.inventory.get("potion_of_healing", 0)), n, "두 번 굴리지 않는다")
