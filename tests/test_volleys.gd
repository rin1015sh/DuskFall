extends "res://tests/test_case.gd"
## 멈춘 전장(volleys.gd) — 2026-12-27

const Volleys := preload("res://scripts/rules/volleys.gd")
const Levers := preload("res://scripts/rules/levers.gd")


func _world() -> Dictionary:
	var b: Dictionary = preload("res://scripts/rules/world_builder.gd").build("amber_fields", {"story": {"flags": {}, "dialogue_tags": {}, "party": []}})
	for n: Node in b["nodes"]:
		own(n)
	return b["world"]


func test_lamp_lets_only_its_own_row_go_once() -> void:
	var w := _world()
	var g: Node = w["grid"]
	var who: Array = w["party"]
	g.move_creature(who[0], Vector2i(130, 103))
	g.move_creature(who[1], Vector2i(133, 105))  # 첫째 줄 위 — 아군도 맞는다
	g.move_creature(who[2], Vector2i(133, 112))  # 다른 줄
	assert_eq(Volleys.warned_cells(w, g.cell_of(who[0])).size(), 48, "등 옆에 서면 그 줄이 보인다")
	assert_true(Volleys.warned_cells(w, Vector2i(140, 108)).is_empty())
	var hp: Array = who.map(func(c: Node) -> int: return c.hp)
	Levers.pull(w, Vector2i(129, 103), who[0])
	assert_true(who[1].hp < hp[1])
	assert_eq([who[0].hp, who[2].hp], [hp[0], hp[2]])
	assert_true(Volleys.spent(w, "field_volley_a") and not Volleys.spent(w, "field_volley_b"))
	assert_true(Volleys.warned_cells(w, g.cell_of(who[0])).is_empty())
	var left: int = who[1].hp
	Volleys.loose(w, "field_volley_a")
	assert_eq(who[1].hp, left, "한 줄은 한 번뿐")


func test_frozen_flame_burns_the_ground() -> void:
	var w := _world()
	var foe: Node = w["grid"].creature_at(Vector2i(134, 117))
	var hp: int = foe.hp
	w["grid"].move_creature(w["party"][0], Vector2i(125, 114))
	Levers.pull(w, Vector2i(125, 115), w["party"][0])
	assert_true(foe.hp < hp)
	assert_eq(w["grid"].surface_id(Vector2i(130, 118)), "fire")


## 줄을 켜는 등은 줄 밖에 서 있다(켜는 사람이 맞지 않게)
func test_every_volley_has_a_lamp_beside_it() -> void:
	for id: String in RulesDB.ids("map"):
		var m: Dictionary = RulesDB.get_entry("map", id)
		for e: Dictionary in m.get("volleys", []):
			var lamps: Array = m["objects"].filter(func(o: Dictionary) -> bool: return o.get("lever", {}).get("links", []).any(func(l: Dictionary) -> bool: return str(l.get("volley", "")) == str(e["id"])))
			assert_eq(lamps.size(), 1, str(e["id"]))
			assert_false(Vector2i(int(lamps[0]["cell"][0]), int(lamps[0]["cell"][1])) in Volleys.cells(e))
