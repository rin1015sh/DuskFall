extends "res://tests/test_case.gd"
## 말 못 거는 사람이 없는지(2026-12-27 — tools/story/small_talk.py·figures.gd): 새 맵·새 인물도 저절로 걸린다.

const Figures := preload("res://scripts/rules/figures.gd")


func test_every_neutral_person_talks() -> void:
	var bad: Array = []
	for m: Dictionary in RulesDB.entries_ro("map"):
		for sp: Dictionary in m.get("spawns", []):
			if str(sp.get("team", "")) == "neutral" and str(sp.get("dialogue", "")) == "":
				var posts: Array = sp.get("posts", [])
				if not posts.any(func(p: Dictionary) -> bool: return p.has("dialogue")):
					bad.append("%s:%s" % [m["id"], sp["id"]])
	assert_eq(bad, [], "중립 인물에게 대화가 없다")


func test_every_figure_answers_a_click() -> void:
	var bad: Array = []
	for m: Dictionary in RulesDB.entries_ro("map"):
		for f: Dictionary in m.get("figures", []):
			if f.has("dialogue"):
				assert_true(RulesDB.has_entry("dialogue", str(f["dialogue"])), str(f["dialogue"]))
			elif Figures.look_of(str(m["id"]), f).is_empty() and bool(f.get("amber", true)):
				bad.append("%s:%s" % [m["id"], f["id"]])
	assert_eq(bad, [], "굳은 사람을 눌러도 아무 글이 없다")


func test_neighbours_do_not_say_the_same_line() -> void:
	var figs: Array = RulesDB.get_entry("map", "calledan")["figures"].filter(func(f: Dictionary) -> bool: return bool(f.get("amber", true)))
	var a := Figures.look_of("calledan", figs[0])
	assert_true(a.has("ko") and a.has("en"))
	assert_true(a != Figures.look_of("calledan", figs[1]), "옆 사람과 같은 글이 아니다")


func test_small_talk_never_replaces_a_fight() -> void:
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		if str(d["id"]).begins_with("st_"):
			assert_true(d.get("small", false), "%s: 잡담 표시(small)가 없으면 들켰을 때 전투 대신 열린다" % d["id"])


## 들어가지 못하는 집이 없다. 예외는 제 맵이 따로 있는 해시계탑뿐
func test_no_building_is_closed() -> void:
	var bad: Array = []
	for m: Dictionary in RulesDB.entries_ro("map"):
		for b: Dictionary in m.get("art", {}).get("buildings", []):
			if b.get("closed", false) and not (m["id"] == "calledan" and b["note_ko"] == "해시계탑"):
				bad.append("%s:%s" % [m["id"], b["note_ko"]])
	assert_eq(bad, [], "닫힌 집")
