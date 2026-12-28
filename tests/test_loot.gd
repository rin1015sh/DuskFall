extends "res://tests/test_case.gd"
## 전리품(2026-11-30): 상자에서 하나씩·전부 가져가기, 시체 소지품, 시체를 통째로 소지품에(무게 = 몬스터 weight_kg, 사람은 크기별).

const Interact := preload("res://scripts/rules/interact.gd")


func test_take_one_then_all() -> void:
	var w := make_world(["...", "..."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party"})
	g.place(a, Vector2i(0, 0))
	g.place_object(Vector2i(1, 0), {"id": "box", "loot": {"honeyed_ham": 2, "gold": 5}, "blocks_movement": true})
	var r := Interact.take_loot(w, a, Vector2i(1, 0), "gold")
	assert_true(r.get("ok", false))
	assert_eq(int(a.inventory.get("gold", 0)), 5, "하나만")
	assert_eq(g.object_at(Vector2i(1, 0))["loot"], {"honeyed_ham": 2}, "나머지는 남는다")
	Interact.take_loot(w, a, Vector2i(1, 0))
	assert_eq(int(a.inventory.get("honeyed_ham", 0)), 2)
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
	assert_true(not g.has_creature(foe), "맵에서 빠진다")
	assert_eq(int(a.inventory.get("gold", 0)), 3, "시체 소지품도 같이")
	assert_true(absf(Interact.carried_kg(a) - before - 70.0) < 0.01, "무게 70kg(보통 체구)")
	var ally: Node = make_creature({"team": "party"})
	g.place(ally, Vector2i(2, 0))
	ally.dead = true
	assert_true(not Interact.pick_up_corpse(w, a, ally).get("ok", false), "동료 시체는 안 된다")


## 적 시체의 장비(BG3): 몬스터는 무기 행동(시미터·단궁 등)이 소지품에 있고, 사람 적은 착용 장비를 시체에서 가져간다.
func test_corpse_drops_gear() -> void:
	var MonsterFactory := preload("res://scripts/rules/monster_factory.gd")
	var gob: Node = own(MonsterFactory.spawn("goblin_warrior"))
	assert_true(gob.inventory.has("scimitar") and gob.inventory.has("shortbow"), "고블린 무기 %s" % gob.inventory)
	var w := make_world(["...", "..."])
	var g: Node = w["grid"]
	var a: Node = make_creature({"team": "party"})
	var foe: Node = make_creature({"team": "enemy"})
	g.place(a, Vector2i(0, 0))
	g.place(foe, Vector2i(1, 0))
	foe.equipment = {"melee_main": "longsword", "armor": "leather_armor"}
	foe.dead = true
	var cont := Interact.corpse_contents(foe)
	assert_true(cont.has("longsword") and cont.has("leather_armor"), "착용 장비가 시체 내용에")
	Interact.take_from_corpse(w, a, foe, "longsword")
	assert_eq(int(a.inventory.get("longsword", 0)), 1)
	assert_eq(str(foe.equipment["melee_main"]), "", "시체에서 빠졌다")
	Interact.take_from_corpse(w, a, foe)
	assert_true(Interact.corpse_contents(foe).is_empty(), "전부")


## 묶음(2026-12-26): 사람을 뒤지면 대개 무언가 나오고, 묶음의 물건은 모두 있는 아이템이며 마법 장비가 아니다
func test_loot_bags() -> void:
	var MonsterFactory := preload("res://scripts/rules/monster_factory.gd")
	var Loot := preload("res://scripts/rules/loot.gd")
	for t: Dictionary in RulesDB.entries_ro("loot_table"):
		for i: String in t.get("bag", []):
			var cat := str(RulesDB.get_entry("item", i).get("category", ""))
			if cat == "" and (RulesDB.has_entry("weapon", i) or RulesDB.has_entry("armor", i)):
				cat = "arms"  # 병기 묶음(상점 선반 — 2026-12-28)
			assert_true(cat != "" and cat != "magic", "%s: %s" % [t["id"], i])
	for row: Array in [["bandit", "enemy"], ["commoner", "neutral"]]:
		var some := 0
		var gold := 0
		for n in 60:
			var c: Node = own(MonsterFactory.spawn(row[0]))
			c.name = "loot_%s_%d" % row_name(row, n)
			c.team = row[1]
			var before: Dictionary = c.inventory.duplicate()
			Loot.roll("nowhere", c)
			gold += int(c.inventory.get("gold", 0))
			some += int(c.inventory.keys().any(func(i: String) -> bool: return i != "gold" and not before.has(i)))
		assert_true(some >= 42, "%s: 열에 일곱은 금화 말고도 무언가 있다(%d/60)" % [row[0], some])
		assert_true(gold >= 300, "%s: 금화도 있다(%d)" % [row[0], gold])


func row_name(row: Array, n: int) -> Array:
	return [row[0], n]
