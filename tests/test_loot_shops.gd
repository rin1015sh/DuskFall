extends "res://tests/test_case.gd"
## 전리품 표·이름 있는 물건·상점의 성격·신뢰·되사기·주인의 죽음(2026-12-25, 룰북 5단계).

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Loot := preload("res://scripts/rules/loot.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Monsters := preload("res://scripts/rules/monster_factory.gd")

const Results := preload("res://scripts/rules/battle_results.gd")


func _mon(id: String, nm: String) -> Node:
	var c: Node = own(Monsters.spawn(id, "enemy"))
	c.name = nm
	return c


func test_same_seed_same_loot() -> void:
	var a := _mon("wolf", "w1")
	var b := _mon("wolf", "w1")
	Loot.roll("ember_road", a)
	Loot.roll("ember_road", b)
	assert_eq(a.inventory, b.inventory)
	var before: Dictionary = a.inventory.duplicate()
	Loot.roll("ember_road", a)
	assert_eq(a.inventory, before, "한 번만 굴린다")


func test_kin_decides_loot() -> void:
	var pelts := 0
	for i in 40:
		var w := _mon("wolf", "w%d" % i)
		Loot.roll("ember_road", w)
		pelts += int(w.inventory.get("wolf_pelt", 0))
		assert_false(w.inventory.has("gold"), "늑대는 돈을 갖고 다니지 않는다")
	assert_true(pelts > 15 and pelts < 40, "가죽 70%% — %d" % pelts)


func test_every_legendary_place_exists() -> void:
	for map_id: String in ["starwreck", "gnomon", "olune_sanctum", "lightless_gaol", "lent_market", "old_observatory", "ashbrook_vale", "calledan"]:
		var b := WorldBuilder.build(map_id, {})
		var w: Dictionary = b["world"]
		var g: Node = w["grid"]
		for n: Node in b["nodes"]:
			own(n)
		var held: Array = w.get("held_spawns", {}).values().map(func(h: Dictionary) -> Node: return h["c"])
		for p: Dictionary in RulesDB.entries("loot_table"):
			if str(p.get("map", "")) != map_id:
				continue
			var found := false
			if p.has("on"):
				for c: Node in g.creatures() + held:
					found = found or (str(c.name) == p["on"] and int(c.inventory.get(p["item"], 0)) > 0)
			else:
				for cell: Vector2i in g.objects:
					found = found or int(g.objects[cell].get("loot", {}).get(p["item"], 0)) > 0
			assert_true(found, "%s: %s 자리(%s)" % [map_id, p["item"], str(p.get("on", p.get("at", "")))])


func _hero() -> Array:
	var c := make_creature({"team": "party"})
	c.name = "hero"
	return [c, {"party": [c], "xp": 0, "flags": {}}]


func test_trust_opens_the_back_room() -> void:
	var h := _hero()
	var c: Node = h[0]
	var w: Dictionary = h[1]
	Interact.gain(w, "gold", 5000, c)
	var has := func() -> bool: return Shop.stock(w, "shop_mill", c).any(func(r: Dictionary) -> bool: return r["item"] == "ring_of_the_guarded_will")
	assert_false(has.call())
	assert_eq(Shop.trust_price(w), 4)
	for i in 12:
		assert_true(Shop.gift(w, "shop_mill", c)["ok"])
	assert_eq(Shop.attitude(w, "shop_mill", c), 60)
	assert_true(has.call(), "신뢰 60이면 뒷방")
	assert_true(Shop.buy(w, "shop_mill", "ring_of_the_guarded_will", c)["ok"])
	assert_false(has.call(), "한 번뿐이다")


func test_buyback_at_sold_price_until_the_bell() -> void:
	var h := _hero()
	var c: Node = h[0]
	var w: Dictionary = h[1]
	Interact.gain(w, "elixir_of_viciousness", 1, c)
	var got := int(Shop.sell(w, "shop_mill", "elixir_of_viciousness", c)["price"])
	assert_eq(Shop.buy_price("shop_mill", "elixir_of_viciousness", w, c), got, "판 값 그대로")
	w["bell"] = 2
	assert_true(Shop.buy_price("shop_mill", "elixir_of_viciousness", w, c) > got, "종이 울리면 제값")


func test_shops_keep_to_their_trade() -> void:
	for b in 8:
		var w := {"xp": 60000, "bell": b}
		Shop.stock(w, "madi_glass")
		for item: String in w["shop_magic"]["madi_glass"]["items"]:
			var e := Shop.entry(item)
			if str(e["category"]) == "magic":  # 나머지는 선반(shelf — 묶음에서 고른 약병·정수·두루마리)
				assert_true(str(e["slot"]) in ["ring", "amulet"], item)


func test_dead_keeper_drops_three_wares() -> void:
	var w := make_world(["....", "...."])
	w["flags"] = {}
	w["party"] = []
	var k := make_creature({"team": "neutral"})
	k.name = "vello"
	w["grid"].place(k, Vector2i(1, 1))
	k.dead = true
	Results.record_deaths(w)
	assert_eq(k.inventory.keys().filter(func(i: String) -> bool: return i != "gold").size(), 3)
	var n: int = k.inventory.size()
	Results.record_deaths(w)
	assert_eq(k.inventory.size(), n, "두 번 떨어뜨리지 않는다")
