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
	var q := func(j: Array, id: String) -> Dictionary:
		for x: Dictionary in j:
			if x["id"] == id:
				return x
		return {}
	var j := Quests.journal(w)
	var ids: Array = j.map(func(x: Dictionary) -> String: return x["id"])
	assert_true("fallen_watch_goblins" in ids, "이 맵의 퀘스트")
	assert_true("mq_halfsun" in ids, "메인(반해 낙인)은 감시탑에서 시작")
	assert_false("ashbrook_toll" in ids, "가 보지 않은 맵의 퀘스트는 없음")
	assert_eq(q.call(j, "fallen_watch_goblins")["steps"].size(), 0)
	w["flags"] = {"knows_cave_chest": true}
	j = Quests.journal(w)
	assert_eq(q.call(j, "fallen_watch_goblins")["steps"][0]["id"], "chest")
	assert_false(q.call(j, "fallen_watch_goblins")["done"])
	w["quest_zones"] = {"cave": true}
	j = Quests.journal(w)
	assert_true(q.call(j, "fallen_watch_goblins")["done"], "끝 단계")
	# 다른 맵의 플래그만 있어도 시작
	w["flags"]["tower_bluff"] = true
	w["flags"]["bandit_toll_passed"] = true
	j = Quests.journal(w)
	assert_false(j[0]["done"], "진행 중 먼저")
	assert_eq(q.call(j, "ashbrook_toll")["steps"].size(), 2, "통과 + 둘러댐")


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
	assert_eq(beasts[0]["steps"].size(), 2, "농가 + 거미 숲(늑대 시체 조사는 따로)")
	# 감시탑 비문: 감시탑에서 시작, 동굴 정리로 끝(2026-12-15 황혼낙하 1막 — 브리엔 사당 퀘스트는 없어짐)
	var w2 := {"map_id": "fallen_watch"}
	var ids: Array = Quests.journal(w2).map(func(q: Dictionary) -> String: return q["id"])
	assert_false("brien_shrine" in ids, "옛 동료 퀘스트는 없다")
	w2["dialogue_tags"] = {"inscription_dusk_rune": true}
	w2["quest_zones"] = {"cave": true}
	var j := Quests.journal(w2)
	for q: Dictionary in j:
		if q["id"] == "watch_inscription":
			assert_true(q["done"], "동굴 정리로 끝")
			assert_eq(q["steps"][0]["id"], "rune", "비문의 반원(비전 판정 태그)")
