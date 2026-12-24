extends "res://tests/test_case.gd"
## 에필로그(2026-12-24 — docs/story/03_act3.md 7절): 위에서부터 처음 맞는 한 장·지역 최대 넷·영입한 동료만·초상.

const Epilogue := preload("res://scripts/rules/epilogue.gd")
const Land := preload("res://scenes/ui/epilogue_land.gd")


func _ids(flags: Array) -> Array:
	var f := {}
	for k: String in flags:
		f[k] = true
	return Epilogue.slides({"flags": f}).map(func(s: Dictionary) -> String: return str(s["id"]))


func test_only_after_the_ending() -> void:
	assert_false(Epilogue.due({"flags": {}}))
	assert_true(Epilogue.due({"flags": {"world_sun_set": true}}))
	assert_false(Epilogue.due({"flags": {"world_sun_set": true}, "pending_dialogue": {}}), "남은 대화가 먼저")


func test_narrow_conditions_win() -> void:
	assert_eq(_ids(["world_sun_set", "act3_sun_set_free"]), ["sunset", "scar"])
	assert_eq(_ids(["world_sun_set", "act3_sun_set_free", "act3_vesperon_yielded"])[0], "names_read")
	assert_eq(_ids(["world_endless", "act3_walked_away", "house_kept_freed"]), ["walked_freed", "walked"], "해가 지지 않으면 쉼터 장례는 없다")
	assert_eq(_ids(["world_endless", "act3_player_caught_sun", "player_erased_endings"]), ["player_endless", "full"])


func test_at_most_four_places() -> void:
	var base := ["world_sun_set", "act3_sun_set_free"]
	var many := base + ["seventh_anchor_cut", "house_kept_freed", "goblins_resettled", "ashcloak_allied", "act1_refugees_saved"]
	assert_eq(_ids(many).size(), 1 + 4 + 1)


func test_companions_who_joined_all_get_a_scene() -> void:
	var f := ["world_sun_set", "act3_rite_rewritten", "torvan_recruited", "tis_recruited", "isern_recruited", "bruna_recruited",
		"leonic_recruited", "sayra_recruited", "orso_recruited", "iren_recruited", "isern_holds_angle", "torvan_left"]
	var ids := _ids(f)
	assert_eq(ids.size(), 1 + 8 + 1)
	assert_true("torvan_1" in ids and "isern_3" in ids)
	assert_false(_ids(["world_sun_set", "act3_sun_set_free"]).any(func(i: String) -> bool: return i.begins_with("iren")))
	assert_true("iren_9" in _ids(["world_sun_set", "act3_sun_set_free", "iren_turned"]), "영입하지 않았어도 이렌이 돌아섰으면")


func test_every_scene_has_a_landscape_and_portrait() -> void:
	var seen := {}
	for st: Dictionary in RulesDB.get_entry("epilogue", "main")["stages"]:
		for s: Dictionary in st["slides"]:
			seen[s["land"]] = true
		var who := str(st.get("who", ""))
		if who != "" and who != "player":
			var p := Epilogue.person({}, who)
			assert_true(p.get("node") != null, "%s 초상" % who)
			own(p["node"])
	for k: String in seen:
		assert_eq(Land.paint(k, Vector2i(160, 90)).get_width(), 160, k)


func test_companion_left_dead_gets_the_fallen_scene() -> void:
	var c := make_creature({"team": "party"})
	c.name = "torvan"
	var w := {"flags": {"world_sun_set": true, "act3_sun_set_free": true, "torvan_recruited": true}, "party": [c]}
	var ids := func() -> Array: return Epilogue.slides(w).map(func(s: Dictionary) -> String: return str(s["id"]))
	assert_true("torvan_9" in ids.call(), "살아 있으면 평소대로")
	c.dead = true
	assert_true("torvan_fallen" in ids.call(), "되살리지 않고 결말을 맞으면 죽은 이의 글")
	assert_false("torvan_9" in ids.call(), "살아서 문지기가 되었다는 글은 없다")
	for st: Dictionary in RulesDB.get_entry("epilogue", "main")["stages"]:
		if str(st.get("who", "player")) != "player":
			assert_true(st.has("fallen"), "%s fallen" % st["who"])
