extends "res://tests/test_case.gd"
## 세계 플래그 읽기·퀘스트 일지(2026-12-05, B17): 맵 flag_effects(표시·자물쇠)와 data/content/quests.json 일지.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


func _vale() -> Dictionary:
	var b := WorldBuilder.build("ashbrook_vale")
	for n: Node in b["nodes"] + b["party"] + b["foes"]:
		own(n)
	return b["world"]


func test_flag_marks_chest_and_follows_ledge_goblin() -> void:
	var w := _vale()
	assert_eq(Quests.apply_flags(w), 0, "플래그 없으면 아무것도 없음")
	w["flags"] = {"knows_wagon_chest": true}
	assert_eq(Quests.apply_flags(w), 1)
	assert_eq(Quests.apply_flags(w), 0, "다시 불러도 같다")
	var m: Dictionary = w["markers"].values()[0]
	assert_eq(Quests.marker_cell(w, m), Vector2i(84, 125), "상자 자리")
	w["flags"]["knows_brush_goblin"] = true
	Quests.apply_flags(w)
	var gob: Node = null
	for c: Node in w["grid"].creatures():
		if str(c.name) == "road_gob_c":
			gob = c
	var lm: Dictionary = {}
	for k: String in w["markers"]:
		if w["markers"][k].has("spawn"):
			lm = w["markers"][k]
	assert_eq(Quests.marker_cell(w, lm), w["grid"].cell_of(gob), "숨은 고블린을 따라간다")
	gob.dead = true
	assert_eq(Quests.marker_cell(w, lm), null, "죽으면 표시 없음")


func test_unlock_effect() -> void:
	var w := make_world(["...."])
	w["grid"].place_object(Vector2i(2, 0), {"id": "box", "lock": {"dc": 15, "locked": true}})
	w["flags"] = {"f": true}
	w["flag_effects"] = [{"flag": "f", "effects": [{"type": "unlock", "object": "box"}]}]
	assert_eq(Quests.apply_flags(w), 1)
	assert_false(w["grid"].objects[Vector2i(2, 0)]["lock"]["locked"])


func test_journal_from_world_state() -> void:
	var w := _vale()
	var q := func(j: Array, id: String) -> Dictionary:
		for x: Dictionary in j:
			if x["id"] == id:
				return x
		return {}
	var j := Quests.journal(w)
	var ids: Array = j.map(func(x: Dictionary) -> String: return x["id"])
	assert_false("road_goblins" in ids, "그루샥을 만나기 전에는 없다")
	assert_true("mq_halfsun" in ids, "메인(반해 낙인)은 골짜기에서 시작")
	assert_false("sq_swallowed_vartan" in ids, "가 보지 않은 맵의 퀘스트는 없음")
	w["flags"] = {"knows_wagon_chest": true}
	j = Quests.journal(w)
	assert_eq(q.call(j, "road_goblins")["steps"][0]["id"], "chest")
	assert_false(q.call(j, "road_goblins")["done"])
	w["quest_zones"] = {"south_road": true}
	j = Quests.journal(w)
	assert_true(q.call(j, "road_goblins")["done"], "끝 단계")
	# 다른 맵의 플래그만 있어도 시작
	w["flags"]["tower_bluff"] = true
	w["flags"]["bandit_toll_passed"] = true
	j = Quests.journal(w)
	assert_false(j[0]["done"], "진행 중 먼저")
	assert_eq(q.call(j, "ashbrook_toll")["steps"].size(), 2, "통과 + 둘러댐")


func test_markers_saved() -> void:
	var w := _vale()
	w["flags"] = {"knows_wagon_chest": true}
	Quests.apply_flags(w)
	var snap := SaveGame.snapshot(w)
	assert_true(snap["world"].has("markers"))
	var w2 := _vale()
	assert_true(SaveGame.restore(w2, snap))
	assert_eq(w2["markers"].size(), 1, "불러와도 표시")


func test_all_condition_and_companion_quests() -> void:
	var w := {"map_id": "ashbrook_vale"}
	assert_false(Quests.cond_met(w, {"all": [{"zone_cleared": "farm"}, {"zone_cleared": "grove"}]}))
	w["zones_cleared"] = {"farm": true}
	assert_false(Quests.cond_met(w, {"all": [{"zone_cleared": "farm"}, {"zone_cleared": "grove"}]}), "하나만으로는 아님")
	w["quest_zones"] = {"grove": true}
	assert_true(Quests.cond_met(w, {"all": [{"zone_cleared": "farm"}, {"zone_cleared": "grove"}]}), "둘 다")
	var beasts: Array = Quests.journal(w).filter(func(q: Dictionary) -> bool: return q["id"] == "ashbrook_beasts")
	assert_eq(beasts.size(), 1)
	assert_true(beasts[0]["done"], "농가 + 거미 숲 → 끝")
	assert_eq(beasts[0]["steps"].size(), 2, "농가 + 거미 숲(늑대 시체 조사는 따로)")
	# 국경 표석: 이세른을 만나면 시작, 석 줄을 모으거나 이세른이 합류하면 끝(2026-12-26)
	var w2 := {"map_id": "ashbrook_vale"}
	var stone := func() -> Array: return Quests.journal(w2).filter(func(q: Dictionary) -> bool: return q["id"] == "watch_inscription")
	assert_eq(stone.call().size(), 0)
	w2["flags"] = {"isern_met": true}
	w2["dialogue_tags"] = {"inscription_dusk_rune": true, "isern_line_shrine": true}
	assert_eq(stone.call()[0]["steps"].map(func(s: Dictionary) -> String: return s["id"]), ["rune", "line_shrine"])
	assert_false(stone.call()[0]["done"])
	w2["flags"]["isern_recruited"] = true
	assert_true(stone.call()[0]["done"], "돌을 못 채워도 이세른이 합류하면 끝")
