extends "res://tests/test_case.gd"
## 일지에서 따라가기(quest_track.gd)와 일지 묶음(2026-12-25, 기획서 6-7 — C14)

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Track := preload("res://scripts/rules/quest_track.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Journal := preload("res://scenes/ui/journal_window.gd")


func _world(map: String, flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map, {})
	for n: Node in b["nodes"]:
		own(n)
	b["world"]["flags"] = flags
	return b["world"]


func test_most_quests_know_where_to_go() -> void:
	var w := _world("ashbrook_vale")
	var lost: Array = []
	for q: Dictionary in RulesDB.entries("quest"):
		if Track.target(w, q["id"]).is_empty():
			lost.append(q["id"])
	assert_true(lost.size() <= 3, "갈 곳을 모르는 퀘스트: %s" % str(lost))


func test_following_marks_the_map() -> void:
	var w := _world("calledan", {"act3_reached": true})
	var on := ""
	for q: Dictionary in RulesDB.entries("quest"):
		if Track.target(w, q["id"]).get("map", "") == "calledan" and Track.target(w, q["id"])["kind"] != "map":
			on = q["id"]
			break
	assert_true(on != "", "칼레단에 다음 일이 있는 퀘스트")
	Track.follow(w, on)
	assert_eq(w["tracked"], on)
	assert_true(w["markers"].has("tracked"))
	assert_true(Quests.marker_cell(w, w["markers"]["tracked"]) != null, "표시가 실제 칸을 가리킨다")
	Track.follow(w, on)
	assert_false(w["markers"].has("tracked") or w.has("tracked"), "다시 누르면 그만둔다")


func test_done_quest_drops_its_mark() -> void:
	var w := _world("ashbrook_vale")
	var q: Dictionary = RulesDB.entries("quest").filter(func(x: Dictionary) -> bool:
		return x["steps"].any(func(s: Dictionary) -> bool: return s.get("completes", false) and s["when"].has("flag")))[0]
	w["tracked"] = q["id"]
	for s: Dictionary in q["steps"]:
		if s.get("completes", false) and s["when"].has("flag"):
			w["flags"][s["when"]["flag"]] = true
	assert_eq(Track.target(w, q["id"]), {})
	Quests.apply_flags(w)
	assert_false(w["markers"].has("tracked"))


func test_groups() -> void:
	assert_eq(Journal.group_of({"id": "mq_gnomon", "done": false, "failed": false}), "main")
	assert_eq(Journal.group_of({"id": "cq_tis", "done": false, "failed": false}), "companion")
	assert_eq(Journal.group_of({"id": "sq_vault", "done": false, "failed": false}), "place")
	assert_eq(Journal.group_of({"id": "mq_gnomon", "done": false, "failed": true}), "over")


func test_window_fits_and_fingers_fit() -> void:
	var w := _world("calledan", {"dead_halda": true})
	w["news"] = [{"bell": 1, "text": {"ko": "소식", "en": "News"}}]
	w["party"] = w["grid"].creatures().filter(func(c: Node) -> bool: return c.team == "party")
	var j: Control = own(Journal.new())
	Engine.get_main_loop().root.add_child(j)
	for page: String in ["", "news", "names", "people"]:
		j.picked = page
		j.show_for(w)
		assert_true(j.body.get_child_count() > 0, page)
	for b: Node in j.side.get_children():
		if b is Button:
			assert_true(b.custom_minimum_size.y >= 44.0)


## 모든 퀘스트 단계가 기다리는 깃발에는 켜지는 자리가 하나는 있다(2026-12-28 — 목록형 on_enter·깃발 대화·캠프·컷신·물러남까지 찾는다)
func test_every_step_has_a_place() -> void:
	Track._build()
	var lost: Array = []
	for q: Dictionary in RulesDB.entries_ro("quest"):
		for st: Dictionary in q["steps"]:
			var waits := {}
			_waits(st["when"], waits)
			for f: String in waits:
				if not Track._index.has(f):
					lost.append("%s/%s: %s" % [q["id"], st["id"], f])
	assert_eq(lost, [], "목적지를 모르는 단계")


func _waits(cond: Dictionary, out: Dictionary) -> void:
	for k: String in ["flag", "tag"]:
		if cond.has(k):
			out[str(cond[k])] = true
	for k: String in ["all", "any"]:
		for c: Dictionary in cond.get(k, []):
			_waits(c, out)


func test_camp_story_points_to_camp() -> void:
	var w := _world("ashbrook_vale")
	var out: Array = []
	Track._build()
	for f: String in Track._index:
		for p: Dictionary in Track._index[f]:
			if p["kind"] == "camp":
				out.append(f)
	assert_true("dream1_seen" in out, "꿈은 캠프에서")
	assert_eq(w["map_id"], "ashbrook_vale")
