extends "res://tests/test_case.gd"
## 꺼진 가로등(2026-12-23 — 황혼낙하 2막 [2-10]): 판정 장치(levers.gd attempt)·켤 때마다 늘어진 그림자 하나 소멸·그림자 칸의 빛 약점.

const Levers := preload("res://scripts/rules/levers.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const LAMP := Vector2i(1, 1)


func _world() -> Dictionary:
	var w := make_world([".........", ".........", "........."])
	var g: Node = w["grid"]
	g.light_sources.append({"id": "l", "cell": LAMP, "bright": 3, "dim": 3, "off": true})
	g.place_object(LAMP, {"id": "lamp", "blocks_movement": true, "art": "street_lamp.unlit", "lever": {"on": false, "once": true,
		"check": {"ability": "dex", "skill": "sleight_of_hand", "dc": 12}, "art_off": "street_lamp.unlit", "art_on": "street_lamp.lit",
		"links": [{"light": "l"}, {"vanish": "long_shadow"}]}})
	for c in g.all_cells():
		g.set_flag(c, "shadow", true)
	return w


func _shade(w: Dictionary, c: Vector2i) -> Node:
	var s: Node = own(MonsterFactory.spawn("long_shadow"))
	w["grid"].place(s, c)
	return s


func _hero(w: Dictionary) -> Node:
	var p := make_creature({"team": "party"})
	w["grid"].place(p, Vector2i(0, 1))
	w["party"] = [p]
	return p


func _try(w: Dictionary, p: Node, ok: bool) -> Dictionary:
	return Levers.attempt(w, LAMP, p, {"result": {"success": ok}})


func test_fail_keeps_lamp_dark_and_can_retry() -> void:
	var w := _world()
	var p := _hero(w)
	var s := _shade(w, Vector2i(4, 1))
	var r := _try(w, p, false)
	assert_true(r["ok"] and not r["success"])
	assert_false(Levers.is_on(w["grid"].object_at(LAMP)))
	assert_true(w["grid"].has_creature(s), "실패하면 그림자도 그대로")
	assert_true(_try(w, p, true)["success"], "다시 할 수 있다")
	assert_false(Levers.attempt(w, LAMP, p)["ok"], "켜진 등은 끝")
	assert_false(Levers.pull(w, LAMP, p)["ok"], "끌 수도 없다")


func test_lit_lamp_removes_nearest_shadow_only() -> void:
	var w := _world()
	var p := _hero(w)
	var near := _shade(w, Vector2i(4, 1))
	var far := _shade(w, Vector2i(8, 1))
	var other: Node = own(MonsterFactory.spawn("amber_wraith"))
	w["grid"].place(other, Vector2i(2, 0))
	_try(w, p, true)
	assert_false(w["grid"].has_creature(near), "가장 가까운 그림자가 사라진다")
	assert_true(w["grid"].has_creature(far) and w["grid"].has_creature(other), "하나만, 다른 종류는 그대로")
	assert_false(w["grid"].light_sources[0]["off"], "불빛도 켜진다")


func test_combat_costs_action_and_last_shadow_ends_fight() -> void:
	var w := _world()
	var p := _hero(w)
	var s := _shade(w, Vector2i(4, 1))
	for c in w["grid"].all_cells():
		w["grid"].add_zone(c, "z")
	var tm: Node = own(TurnManagerScript.new())
	tm.setup(w)
	w["turns"] = tm
	tm.start_combat("z", [], [p, s])
	p.turn["action"] = 1
	assert_true(_try(w, p, false)["ok"])
	assert_eq(int(p.turn["action"]), 0, "실패해도 행동을 쓴다")
	assert_eq(_try(w, p, true)["reason"], "행동이 없다")
	p.turn["action"] = 1
	_try(w, p, true)
	assert_false(tm.in_combat, "마지막 그림자가 사라지면 전투가 끝난다")


func test_shadow_tile_shields_until_lamp_is_lit() -> void:
	var w := _world()
	var p := _hero(w)
	var s := _shade(w, Vector2i(3, 1))
	var dis := func() -> bool: return "빛 민감" in Combat.attack_context(w, s, p, {"kind": "melee"})["disadvantage"]
	assert_false(dis.call(), "그림자 칸에서는 약점 없음")
	w["grid"].light_sources[0]["off"] = false
	assert_true(dis.call(), "가로등 빛이 닿으면 공격 불리")


func test_map_has_a_lamp_for_every_shadow() -> void:
	var b := WorldBuilder.build("amber_fields", {"story": {"flags": {}, "dialogue_tags": {}, "party": [], "gone": {}}})
	for n: Node in b.get("nodes", []):
		own(n)
	var g: Node = own(b["world"]["grid"])
	var shades: Array = g.creatures().filter(func(c: Node) -> bool: return str(c.name).begins_with("lamp_shade_"))
	assert_eq(shades.size(), 4, "그림자 셋과 등불 끄던 이 하나(2026-12-25 무리 섞기)")
	for c: Node in shades:
		assert_true("lamps" in g.zones(g.cell_of(c)) and g.has_flag(g.cell_of(c), "shadow"), "%s: 등불 길 그림자 칸" % c.name)
	var hero: Node = g.creatures().filter(func(c: Node) -> bool: return str(c.name) == "fighter")[0]
	g.move_creature(hero, Vector2i(104, 74))
	var n := 0
	for c: Vector2i in g.objects:
		if Levers.needs_check(g.objects[c]) and "lamps" in g.zones(c):
			n += 1
			var reach := false
			for d: Vector2i in [Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, 1)]:
				reach = reach or (not g.blocks_movement(c + d) and not g.find_path(hero, c + d).get("path", []).is_empty())
			assert_true(reach, "가로등 %s 옆까지 걸어간다" % c)
	assert_eq(n, 5, "켤 등 다섯(그림자보다 하나 많다)")
