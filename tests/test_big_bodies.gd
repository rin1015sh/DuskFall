extends "res://tests/test_case.gd"
## 용의 큰 몸(2026-12-28): 맵에 놓인 3칸 이상의 몸이 제자리에 서고, 싸우며 걸을 자리가 넉넉하다.

const MF := preload("res://scripts/rules/monster_factory.gd")
const Boss := preload("res://scripts/rules/boss.gd")
const ML := preload("res://scripts/rules/map_loader.gd")
const HousePlans := preload("res://scripts/rules/house_plans.gd")


func test_big_bodies_fit_their_maps() -> void:
	var bad: Array = []
	for id: String in RulesDB.ids("map"):
		var src := RulesDB.get_entry("map", id)
		var m: Dictionary = HousePlans.expand(src)
		var big: Array = (m.get("spawns", []) as Array).filter(func(s: Dictionary) -> bool: return s.has("monster") and _span(str(s["monster"])) > 2)
		if big.is_empty():
			continue
		var g := make_grid([".".repeat(2)])
		ML.load_into(g, make_surfaces(g), m)
		for s: Dictionary in big:
			var c := MF.spawn(str(s["monster"]), "enemy")
			own(c)
			var at := Vector2i(int(s["cell"][0]), int(s["cell"][1]))
			var n := _span(str(s["monster"]))
			if not Boss.can_stand(g, c, at, n):
				bad.append("%s %s %s: %d칸 몸이 설 수 없다" % [id, s["monster"], at, n])
				continue
			g.place(c, at, n)
			var walk: int = (g.path_costs(c, [], {}, 12)["g"] as Dictionary).size()
			g.remove(c)
			if walk < 12:
				bad.append("%s %s %s: %d칸 몸이 갈 자리 %d곳뿐" % [id, s["monster"], s["cell"], n, walk])
	assert_eq(bad.size(), 0, "\n".join(bad))


func _span(id: String) -> int:
	return maxi(1, int(MF.SIZE_CELLS.get(str(RulesDB.get_entry("monster", id)["size"]), 1)))
