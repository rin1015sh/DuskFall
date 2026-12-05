extends "res://tests/test_case.gd"
## 세계 플래그 읽기·퀘스트 일지(2026-12-05, B17): 맵 flag_effects(표시·자물쇠)와 data/content/quests.json 일지.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")


func _fallen_watch() -> Dictionary:
	var b := WorldBuilder.build("fallen_watch")
	for n: Node in b["nodes"] + b["party"] + b["foes"]:
		own(n)
	return b["world"]


func test_flag_marks_chest_and_follows_ledge_goblin() -> void:
	var w := _fallen_watch()
	assert_eq(Quests.apply_flags(w), 0, "플래그 없으면 아무것도 없음")
	w["flags"] = {"knows_cave_chest": true}
	assert_eq(Quests.apply_flags(w), 1)
	assert_eq(Quests.apply_flags(w), 0, "다시 불러도 같다")
	var m: Dictionary = w["markers"].values()[0]
	assert_eq(Quests.marker_cell(w, m), Vector2i(28, 10), "상자 자리")
	w["flags"]["knows_cave_ledge"] = true
	Quests.apply_flags(w)
	var gob: Node = null
	for c: Node in w["grid"].creatures():
		if str(c.name) == "cave_gob_a":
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
	var w := _fallen_watch()
	var j := Quests.journal(w)
	var ids: Array = j.map(func(q: Dictionary) -> String: return q["id"])
	assert_true("fallen_watch_goblins" in ids, "이 맵의 퀘스트")
	assert_false("ashbrook_toll" in ids, "가 보지 않은 맵의 퀘스트는 없음")
	assert_eq(j[0]["steps"].size(), 0)
	w["flags"] = {"knows_cave_chest": true}
	j = Quests.journal(w)
	assert_eq(j[0]["steps"][0]["id"], "chest")
	assert_false(j[0]["done"])
	w["quest_zones"] = {"cave": true}
	j = Quests.journal(w)
	assert_true(j[0]["done"], "끝 단계")
	# 다른 맵의 플래그만 있어도 시작
	w["flags"]["tower_bluff"] = true
	w["flags"]["bandit_toll_passed"] = true
	j = Quests.journal(w)
	assert_eq(j[0]["id"], "ashbrook_toll", "진행 중 먼저")
	assert_eq(j[0]["steps"].size(), 2, "통과 + 둘러댐")


func test_markers_saved() -> void:
	var w := _fallen_watch()
	w["flags"] = {"knows_cave_chest": true}
	Quests.apply_flags(w)
	var snap := SaveGame.snapshot(w)
	assert_true(snap["world"].has("markers"))
	var w2 := _fallen_watch()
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
	assert_eq(beasts[0]["steps"].size(), 3)
	# 동료 이야기: 대화 판정 태그로 시작
	var w2 := {"map_id": "fallen_watch"}
	var ids: Array = Quests.journal(w2).map(func(q: Dictionary) -> String: return q["id"])
	assert_false("brien_shrine" in ids, "통찰 판정 전에는 없음")
	w2["dialogue_tags"] = {"brien_guilt": true, "watch_history": true}
	w2["quest_zones"] = {"cave": true}
	var j := Quests.journal(w2)
	ids = j.map(func(q: Dictionary) -> String: return q["id"])
	assert_true("brien_shrine" in ids and "watch_inscription" in ids)
	for q: Dictionary in j:
		if q["id"] in ["brien_shrine", "watch_inscription"]:
			assert_true(q["done"], q["id"] + " 동굴 정리로 끝")
