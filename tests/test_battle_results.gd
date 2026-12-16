extends "res://tests/test_case.gd"
## 전투 결과 플래그(2026-12-16, H9): 대화 효과 result_flags — 미리 켜지 않고 죽음(death)·물리침(defeat)에, 도망치면 안 켜짐.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const BattleResults := preload("res://scripts/rules/battle_results.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


func _world() -> Dictionary:
	var w := make_world(["......"])
	var hero := make_creature({"team": "party"})
	var foe := make_creature({"team": "enemy", "hp": 10, "hp_max": 10})
	foe.name = "niv"
	w["grid"].place(hero, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	w["party"] = [hero]
	return w


func _fight(w: Dictionary, on: String) -> Node:
	var d: RefCounted = Dialogue.new()
	d.world = w
	d.speaker = w["party"][0]
	d.npc = w["grid"].creatures()[1]
	d._apply([{"type": "result_flags", "flags": ["goblins_slain"], "on": on}])
	return d.npc


func test_set_on_death_not_before() -> void:
	var w := _world()
	var foe := _fight(w, "death")
	assert_false(w.get("flags", {}).has("goblins_slain"), "전투를 열 때는 켜지 않는다")
	BattleResults.record_deaths(w)
	assert_false(w.get("flags", {}).has("goblins_slain"), "살아 있으면(도망쳤으면) 없다")
	Resolver.apply_damage(foe, [{"amount": 30, "damage_type": "slashing"}])
	assert_true(foe.dead)
	w["turns"].end_combat("victory")
	assert_true(w["flags"].has("goblins_slain"), "죽으면 — 전투가 끝날 때 켠다")


func test_defeat_includes_retreat_death_does_not() -> void:
	var w := _world()
	var foe := _fight(w, "defeat")
	foe.set_meta("retreat", {})
	Resolver.apply_damage(foe, [{"amount": 30, "damage_type": "slashing"}])
	assert_false(foe.dead)
	assert_true(w.get("flags", {}).has("goblins_slain"), "물러나도 물리친 것")
	var w2 := _world()
	var foe2 := _fight(w2, "death")
	foe2.set_meta("retreat", {})
	Resolver.apply_damage(foe2, [{"amount": 30, "damage_type": "slashing"}])
	BattleResults.record_deaths(w2)
	assert_false(w2.get("flags", {}).has("goblins_slain"), "death는 물러남으로 켜지지 않는다")


func test_story_data_no_longer_presets() -> void:
	for id: String in ["ashcloak_ambush", "greyear_hollow", "tithe_night", "vesperon_last"]:
		for n: Dictionary in RulesDB.get_entry("dialogue", id)["nodes"]:
			if n["id"] == "fight":
				var types: Array = n["effects"].map(func(e: Dictionary) -> String: return e["type"])
				assert_true("result_flags" in types, id)
				for e: Dictionary in n["effects"]:
					assert_false(e["type"] == "set_flag" and str(e["flag"]).ends_with("_slain"), "%s: 결과를 미리 켜지 않는다" % id)


func test_marked_result_is_saved() -> void:
	var b := WorldBuilder.build("fallen_watch")
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	var boss: Node = null
	for c: Node in w["grid"].creatures():
		if str(c.name) == "camp_boss":
			boss = c
	BattleResults.mark(w, boss, "death", ["goblins_slain"])
	var snap := SaveGame.snapshot(w)
	assert_true(snap["creatures"]["camp_boss"]["metas"].has("result_flags"), "저장 사이에도 남는다")
