extends "res://tests/test_case.gd"
## 바르탄, 먹힌 뒤(기획서 7-2 ⑤): 1막의 선택마다 남은 사람·읽는 글·등을 받는 길이 다르다

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const PATHS := ["act1_refugees_saved", "act1_refugees_given", "act1_odric_blackmailed"]


func _build(map_id: String, flags: Dictionary) -> Dictionary:
	var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(map_id, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	b["world"]["flags"] = flags.duplicate()
	return b["world"]


func _party_world(flags: Dictionary) -> Dictionary:
	return {"flags": flags, "party": [make_creature({"team": "party"})], "map_id": "vartan_swallowed"}


func _pick(d: RefCounted, goto: String) -> void:
	for o: Dictionary in d.options():
		var raw: Dictionary = d.node()["options"][int(o["index"])]
		if str(raw.get("goto", "")) == goto and not raw.has("check"):
			d.choose(int(o["index"]))
			return
	assert_true(false, "%s에 %s로 가는 선택지가 없다" % [d.node_id, goto])


func test_way_in_opens_at_the_fifth_bell() -> void:
	var n := 0
	for t: Dictionary in RulesDB.get_entry("map", "amber_fields")["transitions"]:
		if t["to"] == "vartan_swallowed":
			n += 1
			assert_true(t["when"] == ["bell_5"])
	assert_eq(n, 3)
	for id: String in ["vartan_after_entry"]:
		assert_true(RulesDB.get_entry("map", "amber_fields")["spawns"].any(func(s: Dictionary) -> bool: return s["id"] == id))


func test_each_choice_leaves_different_people() -> void:
	for p: String in PATHS:
		var w := _build("vartan_swallowed", {"bell_5": true, p: true})
		var home: Array = Figures.list(w).filter(func(f: Dictionary) -> bool: return str(f["id"]).begins_with("vs_home") and Figures.present(w, f))
		assert_eq(home.size(), 8 if p == "act1_odric_blackmailed" else 0, p)
		var pages: Array = RulesDB.get_entry("map", "vartan_swallowed")["examines"].filter(func(e: Dictionary) -> bool: return str(e["id"]).begins_with("vs_page") and Dialogue.requires_met(w, e["requires"]))
		assert_eq(pages.size(), 1, "마지막 장은 늘 한 가지 — %s" % p)
	var none := _party_world({})
	assert_eq(RulesDB.get_entry("map", "vartan_swallowed")["examines"].filter(func(e: Dictionary) -> bool: return str(e["id"]).begins_with("vs_page") and Dialogue.requires_met(none, e["requires"])).size(), 1, "1막을 건너뛰어도 장은 있다")


func test_lamp_can_be_carried_from_every_path() -> void:
	for p: String in PATHS:
		var w := _party_world({p: true})
		var d := Dialogue.start(w, "vartan_steward", w["party"][0], null)
		if p == "act1_refugees_saved":
			_pick(d, "saved")
		elif p == "act1_odric_blackmailed":
			_pick(d, "home")
			_pick(d, "home_lamp")
		else:
			Dice.force([20])
			for o: Dictionary in d.options():
				if o["kind"] == "check":
					d.choose(int(o["index"]))
					break
			Dice.clear_forced()
		_pick(d, "lamp")
		assert_true(w["flags"].has("vs_lamp_carried"), p)


func test_carried_lamp_ends_the_fight() -> void:
	var w := _build("vartan_swallowed", {"bell_5": true})
	var wraiths := func() -> int: return w["grid"].creatures().filter(func(o: Node) -> bool: return str(o.name).begins_with("vs_wraith")).size()
	assert_eq(wraiths.call(), 5)
	w["flags"]["vs_lamp_carried"] = true
	Figures.sync(w)
	StorySpawns.sync(w)
	assert_eq(wraiths.call(), 0, "빛 아래에서 도로 사람이다")
	assert_eq(Figures.list(w).filter(func(f: Dictionary) -> bool: return str(f["id"]).begins_with("vs_wraith") and Figures.present(w, f)).size(), 5)


func test_last_page_frees_the_ten() -> void:
	var w := _party_world({"vartan_last_page": true, "vs_lamp_carried": true, "vartan_mother_letter": true})
	w["map_id"] = "calledan"
	var d := Dialogue.start(w, "calledan_odric", w["party"][0], null)
	d.node_id = "greet"
	for step: String in ["page", "page_rest", "page_wife", "page_ten"]:
		_pick(d, step)
	assert_true(w["flags"].has("odric_wrote_names") and w["flags"].has("odric_waits"))
	var g := Dialogue.start(w, "gnomon_gate", w["party"][0], null)
	_pick(g, "names_alone")
	assert_true(w["flags"].has("odric_freed_ten"), "레오닉이 없어도 열 사람이 풀린다")
