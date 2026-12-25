extends "res://tests/test_case.gd"
## 동료의 잡담(banter.gd)과 마지막 밤의 약속(vows.gd) — 2026-12-25, 기획서 6-12

const Banter := preload("res://scripts/rules/banter.gd")
const Vows := preload("res://scripts/rules/vows.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const PALS := ["torvan", "tis", "isern", "bruna", "leonic", "iren", "sayra", "orso"]


func _party(names: Array) -> Dictionary:
	var w := make_world(["..........", "..........", ".........."])
	w["map_id"] = "ashbrook_vale"
	w["flags"] = {}
	w["party"] = []
	var x := 1
	for n: String in names:
		var c := make_creature({"name": n, "team": "party"})
		c.name = n
		w["grid"].place(c, Vector2i(x, 1))
		w["party"].append(c)
		x += 1
	return w


func test_banter_needs_both() -> void:
	var w := _party(["torvan"])
	assert_true(Banter.pick(w).is_empty(), "혼자서는 말하지 않는다")
	w = _party(["torvan", "tis"])
	var g := Banter.pick(w)
	assert_false(g.is_empty(), "둘이면 말한다")
	assert_true("torvan" in g["who"] and "tis" in g["who"])
	w["party"][1].dead = true
	assert_true(Banter.pick(w).is_empty(), "쓰러진 사람은 말하지 않는다")


func test_banter_once_and_when() -> void:
	var w := _party(["torvan", "leonic"])
	var ids := {}
	while Banter.start(w):
		ids[w["heard"].keys().back()] = true
	assert_true(ids.size() >= 2, "여러 번 말한다")
	assert_eq(ids.size(), w["heard"].size(), "같은 말은 한 번")
	assert_false(ids.has("banter_hat_off"), "일이 있기 전에는 하지 않는다")
	w["flags"]["leonic_defied_father"] = true
	assert_eq(Banter.pick(w).get("id", ""), "banter_hat_off", "사연에 딸린 말")


func test_every_banter_is_well_formed() -> void:
	assert_true(RulesDB.entries_ro("banter").size() >= 40, "마흔 묶음")
	var pairs := {}
	for g: Dictionary in RulesDB.entries_ro("banter"):
		for n: String in g["who"]:
			assert_true(n in PALS, "%s: %s" % [g["id"], n])
			pairs[n] = true
		for l: Dictionary in g["lines"]:
			assert_true(int(l["by"]) in [0, 1], g["id"])
	assert_eq(pairs.size(), 8, "여덟 모두 말한다")


func test_last_night_first_words() -> void:
	var w := _party(["hero", "torvan"])
	w["flags"] = {"torvan_in_party": true}
	var d := Dialogue.start(w, "camp_last_night", w["party"][0], null)
	assert_true(d.options().any(func(o: Dictionary) -> bool: return str(o["text"]["ko"]) == "(토르방)"))
	d.node_id = "torvan"
	var plain := str(d.text()["ko"])
	w["regard"] = {"torvan": {"mercy": 4, "honesty": 3}}
	assert_true(str(d.text()["ko"]) != plain, "많이 본 일이 첫 말을 고른다")
	d.choose(0)
	assert_true(w["flags"].has("vow_torvan") and w["flags"].has("night_torvan"), "약속")
	d.choose(0)
	assert_false(d.options().any(func(o: Dictionary) -> bool: return str(o["text"]["ko"]) == "(토르방)"), "한 번 이야기한 사람은 다시 묻지 않는다")


func test_every_companion_has_a_vow_and_a_night() -> void:
	var nodes := {}
	for n: Dictionary in RulesDB.get_entry("dialogue", "camp_last_night")["nodes"]:
		nodes[n["id"]] = n
	for p: String in PALS:
		assert_eq(nodes[p]["says"].size(), 3, p)
		assert_eq(nodes[p]["options"].size(), 3, p)
		var v := RulesDB.get_entry("vow", p)
		assert_true(RulesDB.has_entry("condition", str(v.get("condition", ""))), p)
		var given := 0
		for i in 3:
			given += int(nodes["%s_%d" % [p, i + 1]]["effects"].any(func(e: Dictionary) -> bool: return str(e.get("flag", "")) == "vow_" + p))
		assert_eq(given, 1, "약속은 하나: " + p)


func test_vow_comes_back_once() -> void:
	var w := _party(["hero", "bruna"])
	w["flags"] = {"vow_bruna": true}
	var foe := make_creature({"name": "vesperon", "team": "enemy"})
	foe.name = "vesperon"
	var other := make_creature({"name": "wolf", "team": "enemy"})
	other.name = "wolf"
	var pal: Node = w["party"][1]
	Vows.combat_start(w, w["party"] + [other])
	assert_false(pal.has_condition("vow_rise"), "그 싸움에서만")
	Vows.combat_start(w, w["party"] + [foe])
	assert_true(pal.has_condition("vow_rise"), "약속이 돌아온다")
	Resolver.apply_damage(pal, [{"amount": pal.hp + 1, "damage_type": "slashing"}])
	assert_eq(pal.hp, 1, "한 번 더 일어선다")
	assert_false(pal.has_condition("vow_rise"))
	Vows.combat_start(w, w["party"] + [foe])
	assert_false(pal.has_condition("vow_rise"), "한 번뿐")


const Rest := preload("res://scripts/rules/rest.gd")
const CompanionTalk := preload("res://scripts/rules/companion_talk.gd")


## 갈등: 경고 두 번 뒤에야 떠난다. 걸음마다 하룻밤
func test_clash_warns_twice_before_leaving() -> void:
	var w := _party(["hero", "torvan", "tis"])
	var pal: Node = w["party"][1]
	w["flags"] = {"torvan_in_party": true, "tis_in_party": true}
	assert_false(CompanionTalk.dialogue_for(w, pal) == "clash_torvan_tis", "본 것이 없으면 다투지 않는다")
	w["regard"] = {"torvan": {"deceit": 3}}
	assert_eq(CompanionTalk.dialogue_for(w, pal), "clash_torvan_tis")
	var d := Dialogue.start(w, "clash_torvan_tis", w["party"][0], pal)
	d.choose(1)
	assert_eq(d.node_id, "with_other")
	assert_false(CompanionTalk.dialogue_for(w, pal) == "clash_torvan_tis", "그날 밤은 더 말하지 않는다")
	w["flags"].erase("wait_clash_torvan_tis")
	d = Dialogue.start(w, "clash_torvan_tis", w["party"][0], pal)
	assert_eq(d.node_id, "again", "두 번째 경고")
	d.choose(1)
	w["flags"].erase("wait_clash_torvan_tis")
	assert_true(CompanionTalk.dialogue_for(w, pal) == "clash_torvan_tis", "셋째 걸음")
	d = Dialogue.start(w, "clash_torvan_tis", w["party"][0], pal)
	assert_eq(d.node_id, "last")
	assert_eq(d.options().size(), 2, "붙잡거나 보내거나")
	d.choose(d.options()[1]["index"] if d.options()[1].has("index") else 1)
	assert_true(w["flags"].has("torvan_walked_out"))
	assert_false(pal in w["party"], "떠났다")


func test_wait_flags_last_one_night() -> void:
	var w := _party(["hero"])
	w["flags"] = {"wait_clash_torvan_tis": true, "clash_torvan_tis_1": true}
	w["party"][0].inventory["camp_supplies"] = 40
	assert_true(Rest.long_rest(w, w["party"])["ok"])
	assert_false(w["flags"].has("wait_clash_torvan_tis"))
	assert_true(w["flags"].has("clash_torvan_tis_1"))
