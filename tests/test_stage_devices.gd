extends "res://tests/test_case.gd"
## 스테이지 개별화 장치(2026-12-24): 컷신(언제·한 번만·결과), 한쪽에서만 여는 지름길, 보스 싸움터(도는 그림자·무너지는 고리), 둥근 층 도면.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Cutscenes := preload("res://scripts/rules/cutscenes.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const Arena := preload("res://scripts/rules/arena.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")


func _built(map: String, flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	return w


func _id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _link(w: Dictionary, kind: String, end: String) -> Vector2i:
	for c: Vector2i in w["grid"].objects:
		var st: Dictionary = w["grid"].objects[c].get("stair", {})
		if st.has("bar") and str(st["kind"]) == kind and str(st["end"]) == end:
			return c
	return Vector2i(-1, -1)


func _free_beside(w: Dictionary, at: Vector2i) -> Vector2i:
	var g: Node = w["grid"]
	for d: Vector2i in g.DIRS_8:
		if not g.blocks_movement(at + d) and g.creature_at(at + d) == null:
			return at + d
	return at


## 모든 컷신: 맵·이름이 맞고, 조건이 맞으면 한 번만 튼다
func test_cutscenes_play_once() -> void:
	for d: Dictionary in RulesDB.entries("cutscene"):
		assert_true(RulesDB.has_entry("map", str(d["map"])), "%s: 맵" % d["id"])
		for st: Dictionary in d["steps"]:
			if st.has("sfx"):
				assert_true(Sfx.table["sounds"].has(st["sfx"]), "%s: 소리 %s" % [d["id"], st["sfx"]])
	var w := _built("gnomon")
	var d := Cutscenes.due(w)
	assert_eq(str(d.get("id", "")), "gnomon_arrive")
	Cutscenes.finish(w, d)
	assert_true(w["flags"].has("cut_gnomon_arrive"))
	assert_true(Cutscenes.due(w).is_empty(), "앞뜰에서는 더 없다")
	var king := _id(w, "vesperon")
	w["grid"].move_creature(w["party"][0], w["grid"].cell_of(king) + Vector2i(0, 9))
	assert_eq(str(Cutscenes.due(w).get("id", "")), "gnomon_king")
	w["flags"]["act3_vesperon_yielded"] = true
	assert_true(str(Cutscenes.due(w).get("id", "")) != "gnomon_king", "왕과의 일이 끝났으면 등장 장면은 없다")


func test_barred_shortcut_opens_from_one_side_only() -> void:
	var w := _built("gnomon")
	var hero: Node = w["party"][0]
	var low := _link(w, "lift", "a")
	var high := _link(w, "lift", "b")
	assert_true(low.x >= 0 and high.x >= 0)
	w["grid"].move_creature(hero, _free_beside(w, low))
	assert_false(FloorLinks.use(w, low, hero)["ok"], "아래에서는 묶여 있다")
	w["grid"].move_creature(hero, _free_beside(w, high))
	assert_true(FloorLinks.use(w, high, hero)["ok"], "위에서 푼다")
	assert_true(w["flags"].has("gnomon_lift_free"))
	assert_true(FloorLinks.use(w, low, hero)["ok"], "그 뒤로는 아래에서도 탄다")


func _king_fight() -> Dictionary:
	var w := _built("gnomon", {"vesperon_fight": true})
	var king := _id(w, "vesperon")
	king.team = "enemy"
	var i := 0
	for p: Node in w["party"]:
		w["grid"].move_creature(p, w["grid"].cell_of(king) + Vector2i(-2 + i, 9))
		i += 1
	w["turns"].start_combat("gnomon_top")
	return w


func test_needle_shadow_stops_the_sun_ray() -> void:
	var w := _king_fight()
	var a: Dictionary = Arena.active(w)[0]
	var king := _id(w, "vesperon")
	var hero: Node = w["party"][0]
	var c := Vector2i(int(a["shade"]["at"][0]), int(a["shade"]["at"][1]))
	var ray := MF.to_attack(MF.action(king, "sun_ray"), "ranged")
	w["grid"].move_creature(hero, c + Vector2i(0, 5))
	assert_true(Arena.shaded(w, a, c + Vector2i(0, 5)), "첫 라운드 그림자는 남쪽")
	assert_true(Combat.attack_context(w, king, hero, ray).has("invalid"), "그림자 안은 해의 살이 닿지 않는다")
	w["turns"].round_number = 2
	assert_false(Arena.shaded(w, a, c + Vector2i(0, 5)), "라운드마다 돈다")
	assert_true(Arena.shaded(w, a, c + Vector2i(-4, 4)), "시계 방향 45도")
	assert_true(not str(Combat.attack_context(w, king, hero, ray).get("invalid", "")).contains("그림자"))


func test_outer_ring_warns_then_falls_one_floor() -> void:
	var w := _king_fight()
	var g: Node = w["grid"]
	var king := _id(w, "vesperon")
	var a: Dictionary = Arena.active(w)[0]
	var ring: Array = w["collapses"].filter(func(e: Dictionary) -> bool: return e["id"] == "top_ring")[0]["cells"]
	var hero: Node = w["party"][0]
	var spot := Vector2i(-1, -1)
	for q: Array in ring:
		var c := Vector2i(int(q[0]), int(q[1]))
		if spot.x < 0 and g.creature_at(c) == null and not g.blocks_movement(c):
			spot = c
	g.move_creature(hero, spot)
	hero.hp_max = 100
	hero.hp = 100
	var rn: int = w["turns"].round_number
	king.hp = king.hp_max / 2
	Arena.update(w)
	assert_true(w["flags"].has("top_shaking"), "HP 절반에서 예고")
	w["turns"].round_number = rn + 1
	Arena.round_start(w)
	assert_eq(g.cell_of(hero), spot, "예고 뒤 한 라운드는 버틴다")
	w["turns"].round_number = rn + 2
	Arena.round_start(w)
	assert_true(g.has_flag(spot, "impassable"), "고리가 뚫렸다")
	var f := FloorLinks.floor_of(w, g.cell_of(hero))
	assert_eq(str(f.get("id", "")), "gnomon_tower_f6", "한 층 아래로 떨어진다")
	assert_true(hero.hp < 100, "낙하 피해")
	assert_eq(str(a["id"]), "gnomon_top")
	assert_true(FloorLinks.floor_of(w, g.cell_of(king)).get("id", "") == "gnomon_tower_f7", "안쪽 판은 남는다")
