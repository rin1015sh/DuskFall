extends "res://tests/test_case.gd"
## 연금술(alchemy.gd — 2026-12-25)

const Alchemy := preload("res://scripts/rules/alchemy.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Tables := "res://data/content/loot_tables.json"


func _world() -> Dictionary:
	var w := make_world(["....", "...."])
	var c := make_creature({"name": "hero", "team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c]
	return w


func test_make() -> void:
	var w := _world()
	var c: Node = w["party"][0]
	assert_true(Alchemy.known(w).is_empty(), "재료를 본 적이 없으면 모른다")
	c.inventory["amber_petal"] = 1
	c.inventory["spore_cap"] = 3
	var k := Alchemy.known(w)
	assert_eq(str(k[0]["id"]), "potion_of_healing", "만들 수 있는 것이 먼저")
	assert_true(Alchemy.make(w, "potion_of_healing", c)["ok"])
	assert_eq(int(c.inventory.get("potion_of_healing", 0)), 1)
	assert_eq(int(c.inventory.get("spore_cap", 0)), 1, "쓴 만큼 준다")
	assert_eq(int(c.inventory.get("amber_petal", 0)), 0)
	assert_eq(Alchemy.make(w, "potion_of_healing", c)["reason"], "재료가 모자란다")
	assert_true(Alchemy.known(w).any(func(r: Dictionary) -> bool: return r["id"] == "potion_of_healing"), "한 번 알면 잊지 않는다")


func test_stash_only_at_camp() -> void:
	var w := _world()
	w["stash"] = {"amber_petal": 1, "spore_cap": 2}
	assert_eq(Alchemy.problem(w, "potion_of_healing"), "재료가 모자란다")
	w["at_camp"] = true
	assert_true(Alchemy.make(w, "potion_of_healing", w["party"][0])["ok"], "캠프에서는 보관함 재료도")
	assert_true(w["stash"].is_empty())


func test_not_in_combat() -> void:
	var w := _world()
	w["party"][0].inventory = {"amber_petal": 1, "spore_cap": 2}
	w["turns"].in_combat = true
	assert_eq(Alchemy.problem(w, "potion_of_healing"), "전투 중에는 만들 수 없다")


## 되팔아 벌 수 없다: 만든 것의 값 ≤ 재료 값의 합. 재료는 모두 전리품 표나 맵 위에 있다
func test_no_profit_and_obtainable() -> void:
	var tables := FileAccess.get_file_as_string(Tables)
	for md: Dictionary in RulesDB.entries_ro("map"):  # 맵 위에 놓인 것도 얻을 곳이다(별쇠 못)
		if str(md["id"]) != "sandbox":
			for o: Dictionary in md.get("objects", []):
				tables += JSON.stringify(o.get("loot", {}))
	for r: Dictionary in RulesDB.entries_ro("recipe"):
		var it := Shop.entry(str(r["id"]))
		assert_false(it.is_empty(), str(r["id"]))
		var cost := 0
		for m: String in r["needs"]:
			var e := RulesDB.get_entry("item", m)
			assert_eq(str(e.get("category", "")), "material", m)
			assert_true(tables.contains("\"%s\"" % m), "%s을(를) 얻을 곳" % m)
			cost += int(e["price_gp"]) * int(r["needs"][m])
		assert_true(int(it["price_gp"]) <= cost, "%s: %d > %d" % [r["id"], int(it["price_gp"]), cost])
