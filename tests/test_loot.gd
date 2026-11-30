extends "res://tests/test_case.gd"
## 전리품(2026-11-30): 상자에서 하나씩·전부 가져가기, 시체 소지품, 시체를 통째로 소지품에(무게 = 몬스터 weight_kg, 사람은 크기별).

const Interact := preload("res://scripts/rules/interact.gd")


func test_take_one_then_all() -> void:
	var w := make_world(["...", "..."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party"})
	g.place(a, Vector2i(0, 0))
	g.place_object(Vector2i(1, 0), {"id": "box", "loot": {"rations": 2, "gold": 5}, "blocks_movement": true})
	var r := Interact.take_loot(w, a, Vector2i(1, 0), "gold")
	assert_true(r.get("ok", false))
	assert_eq(int(a.inventory.get("gold", 0)), 5, "하나만")
	assert_eq(g.object_at(Vector2i(1, 0))["loot"], {"rations": 2}, "나머지는 남는다")
	Interact.take_loot(w, a, Vector2i(1, 0))
	assert_eq(int(a.inventory.get("rations", 0)), 2)
	assert_true(g.object_at(Vector2i(1, 0))["loot"].is_empty(), "전부")


func test_corpse_items_have_weight() -> void:
	for mid: String in RulesDB.ids("monster"):
		var e := RulesDB.get_entry("item", "corpse_" + mid)
		assert_true(not e.is_empty() and float(e["weight_kg"]) > 0.0, "corpse_%s" % mid)
	assert_eq(float(RulesDB.get_entry("item", "corpse_medium")["weight_kg"]), 70.0, "사람(보통 체구)")


func test_pick_up_corpse() -> void:
	var w := make_world(["...", "..."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party", "abilities": {"str": 16}})
	var foe: Node = make_creature({"team": "enemy"})
	g.place(a, Vector2i(0, 0))
	g.place(foe, Vector2i(1, 0))
	w["party"] = [a]
	foe.inventory["gold"] = 3
	foe.dead = true
	var before := Interact.carried_kg(a)
	var r := Interact.pick_up_corpse(w, a, foe)
	assert_true(r.get("ok", false), str(r))
	assert_true(not g.creatures().has(foe), "맵에서 빠진다")
	assert_eq(int(a.inventory.get("gold", 0)), 3, "시체 소지품도 같이")
	assert_true(absf(Interact.carried_kg(a) - before - 70.0) < 0.01, "무게 70kg(보통 체구)")
	var ally: Node = make_creature({"team": "party"})
	g.place(ally, Vector2i(2, 0))
	ally.dead = true
	assert_true(not Interact.pick_up_corpse(w, a, ally).get("ok", false), "동료 시체는 안 된다")
