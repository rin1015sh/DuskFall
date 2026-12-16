extends "res://tests/test_case.gd"
## 죽지 않고 물러나는 적(2026-12-16): 스폰 retreat — 0 HP·HP 비율, 플래그 바꾸기, 같은 세력, 전투 끝, 다시 짓지 않음.

const Roster := preload("res://scenes/battle/test_roster.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const PartyLeave := preload("res://scripts/rules/party_leave.gd")


func _world() -> Dictionary:
	var w := make_world(["......"])
	w["map_id"] = "ember_road"
	var hero := make_creature({"team": "party"})
	var foe := make_creature({"team": "enemy", "hp": 20, "hp_max": 20})
	foe.name = "sayra"
	foe.faction = "ashcloak"
	w["grid"].place(hero, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	w["party"] = [hero]
	w["flags"] = {"ashcloak_slain": true}
	return w


func test_zero_hp_retreats_instead_of_dying() -> void:
	var w := _world()
	var foe: Node = w["grid"].creatures()[1]
	foe.set_meta("retreat", {"set": ["ashcloak_fled"], "clear": ["ashcloak_slain"], "line": {"ko": "…그만.", "en": "...Enough."}})
	var said := []
	var on_bark := func(_c: Object, t: Dictionary) -> void: said.append(t["ko"])
	EventBus.on_bark.connect(on_bark)
	Resolver.apply_damage(foe, [{"amount": 50, "damage_type": "slashing"}])
	EventBus.on_bark.disconnect(on_bark)
	assert_false(foe.dead, "죽지 않는다")
	assert_eq(foe.hp, 1)
	assert_eq(foe.team, "neutral")
	assert_false(w["grid"].creatures().has(foe), "맵을 떠난다")
	assert_true(w["flags"].has("ashcloak_fled"))
	assert_false(w["flags"].has("ashcloak_slain"), "미리 켠 결과 플래그를 바꾼다(H11)")
	assert_eq(said, ["…그만."])
	assert_true(w["gone"].has("ember_road:sayra"))


func test_hp_fraction_and_faction() -> void:
	var w := _world()
	var foe: Node = w["grid"].creatures()[1]
	var knight := make_creature({"team": "enemy", "hp": 10, "hp_max": 10})
	knight.faction = "ashcloak"
	w["grid"].place(knight, Vector2i(4, 0))
	foe.set_meta("retreat", {"at_hp": 0.5, "with_faction": true})
	Resolver.apply_damage(foe, [{"amount": 6, "damage_type": "slashing"}])
	assert_true(w["grid"].creatures().has(foe), "절반 위에서는 싸운다")
	Resolver.apply_damage(foe, [{"amount": 5, "damage_type": "slashing"}])
	assert_false(w["grid"].creatures().has(foe), "절반 아래로 — 물러난다")
	assert_eq(foe.hp, 9)
	assert_false(w["grid"].creatures().has(knight), "같은 세력도 함께")
	assert_false(knight.dead)


func test_battle_ends_when_all_retreat() -> void:
	Dice.set_seed(3)
	var b := Roster.build()
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	for f: Node in b["foes"]:
		f.set_meta("retreat", {})
	var tm: Node = w["turns"]
	tm.start_combat("arena")
	var steps := 0
	while tm.in_combat and steps < 400:
		steps += 1
		var group: Array = tm.current_group()
		if group.is_empty():
			break
		SimpleAI.take_turn(w, group[0])
		if tm.in_combat:
			tm.end_turn(group[0])
	assert_false(tm.in_combat, "전투가 끝난다")
	if tm.result == "victory":
		assert_eq(b["foes"].filter(func(c: Node) -> bool: return c.dead).size(), 0, "아무도 죽지 않았다 — 모두 물러남")


func test_gone_not_rebuilt() -> void:
	var b := WorldBuilder.build("ashbrook_vale", {"story": StorySpawns.story_of({}, {}, [], {"ashbrook_vale:toll_boss": true, "tis": true})})
	for n: Node in b["nodes"]:
		own(n)
	var names: Array = b["world"]["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	assert_false("toll_boss" in names, "물러난 적은 그 맵에 다시 없다")
	assert_false("tis" in names, "떠난 동료는 어느 맵에도 다시 없다")
	assert_true("bruna" in names)


func test_leave_marks_gone() -> void:
	var w := make_world(["...."])
	var a := make_creature({"team": "party"})
	var t := make_creature({"team": "party"})
	t.name = "torvan"
	w["grid"].place(a, Vector2i(0, 0))
	w["grid"].place(t, Vector2i(1, 0))
	w["party"] = [a, t]
	PartyLeave.leave(w, t)
	assert_true(w["gone"].has("torvan"))
