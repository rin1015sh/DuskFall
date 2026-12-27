extends "res://tests/test_case.gd"
## 빼앗긴 이름(scripts/rules/name_theft.gd — 2026-12-27): 이름이 지워짐·불러서 되찾기·틀린 말·호감도·한 사람만·부를 사람 없음·3턴, 데이터.

const NameTheft := preload("res://scripts/rules/name_theft.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")


func _fight(names: Array) -> Dictionary:
	var rows: Array = []
	for i in 14:
		rows.append(".".repeat(22))
	var w := make_world(rows)
	var party: Array = []
	for i in names.size():
		var c := make_creature({"team": "party", "hp_max": 200})
		c.name = names[i]
		c.display_name = {"ko": "가나다라"[i], "en": "ABCD"[i]}
		c.initiative_bonus = 99
		w["grid"].place(c, Vector2i(3, 4 + i))
		party.append(c)
	w["party"] = party
	var m := MF.spawn("vesperon", "enemy")
	m.name = "vesperon"
	own(m)
	w["grid"].place(m, Vector2i(9, 6))
	w["turns"].start_combat("", [], party + [m])
	return {"w": w, "p": party, "m": m}


func _right(w: Dictionary) -> int:
	var o: Array = w["stolen_names"].values()[0]["options"]
	for i in o.size():
		if o[i]["right"]:
			return i
	return -1


func test_the_king_calls_without_spending_his_turn() -> void:
	var f := _fight(["hero", "torvan"])
	var m: Node = f["m"]
	m.reset_turn()
	Dice.force([1, 1])
	NameTheft.turn_start(f["w"], m)
	Dice._forced.clear()
	assert_eq(int(m.turn["action"]), 1)
	assert_true(int(m.cooldowns["call_name"]) > 0)
	assert_true(f["p"][1].hp < 200 and f["p"][0].hp == 200, "이야기를 아는 동료부터")


func test_the_name_is_gone_until_someone_calls() -> void:
	var f := _fight(["hero", "torvan"])
	var w: Dictionary = f["w"]
	var hero: Node = f["p"][0]
	var pal: Node = f["p"][1]
	assert_false("speak_name" in Actions.list_for(w, hero)["common"])
	NameTheft.steal(w, f["m"], pal)
	assert_eq(pal.label(), "———")
	assert_true(pal.is_incapacitated())
	assert_true("speak_name" in Actions.list_for(w, hero)["common"])
	assert_false("speak_name" in Actions.list_for(w, pal)["common"])
	assert_eq(Actions.unavailable(w, hero, "speak_name"), "")
	var r := NameTheft.call_out(w, hero, _right(w))
	assert_true(r["ok"] and r["right"])
	assert_eq([pal.label(), int(hero.turn["bonus"])], ["나", 0])
	assert_true(int(pal.turn["action"]) == 1 and int(pal.turn["movement"]) > 0, "제 차례면 바로 움직인다")
	NameTheft.steal(w, f["m"], pal)
	assert_eq(pal.label(), "나", "되찾은 이름은 다시 빼앗기지 않는다")
	assert_true(pal.has_condition("stunned"))


## 막대는 고른 사람이 그대로면 다시 안 재므로, 남이 이름을 잃은 것도 빠른 열쇠에 들어 있어야 한다
func test_the_bar_notices() -> void:
	var f := _fight(["hero", "torvan"])
	var bar: Control = own(load("res://scenes/ui/hotbar.gd").new())
	var was: int = bar._quick_key(f["w"], f["p"][0], false)
	assert_eq(bar._quick_key(f["w"], f["p"][0], false), was)
	NameTheft.steal(f["w"], f["m"], f["p"][1])
	assert_true(bar._quick_key(f["w"], f["p"][0], false) != was)


func test_a_wrong_story_is_crossed_out() -> void:
	var f := _fight(["hero", "bruna"])
	var w: Dictionary = f["w"]
	NameTheft.steal(w, f["m"], f["p"][1])
	var bad := (_right(w) + 1) % 4
	assert_false(NameTheft.call_out(w, f["p"][0], bad)["right"])
	assert_eq(f["p"][1].label(), "———")
	assert_true(NameTheft.ask(w, f["p"][0])["options"][bad]["out"])
	assert_false(NameTheft.call_out(w, f["p"][0], _right(w))["ok"], "보너스 행동은 하나")


func test_closeness_clears_the_fog() -> void:
	for row: Array in [[0, 0, 0], [25, 1, 10], [60, 2, 20]]:
		var f := _fight(["hero", "tis"])
		var w: Dictionary = f["w"]
		w["favor"] = {"tis": row[0]}
		NameTheft.steal(w, f["m"], f["p"][1])
		var opts: Array = NameTheft.ask(w, f["p"][0])["options"]
		assert_eq(opts.filter(func(o: Dictionary) -> bool: return o["out"]).size(), row[1])
		assert_false(opts[_right(w)]["out"])
		NameTheft.call_out(w, f["p"][0], _right(w))
		assert_eq(int(f["p"][1].temp_hp), row[2])


## 이야기가 없는 사람(주인공)은 이름을 고른다. 부르는 동료의 호감도로 잰다
func test_your_own_name() -> void:
	var f := _fight(["hero", "iren"])
	var w: Dictionary = f["w"]
	w["favor"] = {"iren": 45}
	NameTheft.steal(w, f["m"], f["p"][0])
	var q := NameTheft.ask(w, f["p"][1])
	assert_eq(q["options"].size(), 4)
	assert_eq(q["options"][_right(w)]["text"]["ko"], "가")
	assert_eq(q["options"].filter(func(o: Dictionary) -> bool: return o["out"]).size(), 2)


func test_one_at_a_time_and_never_the_last() -> void:
	var f := _fight(["hero", "orso", "sayra"])
	var w: Dictionary = f["w"]
	NameTheft.steal(w, f["m"], f["p"][1])
	NameTheft.steal(w, f["m"], f["p"][2])
	assert_true(f["p"][2].has_condition("stunned") and not f["p"][2].has_condition("name_taken"))
	var lone := _fight(["hero"])
	NameTheft.steal(lone["w"], lone["m"], lone["p"][0])
	assert_true(lone["p"][0].has_condition("stunned") and not lone["p"][0].has_condition("name_taken"))


func test_it_wears_off_and_ends_with_the_fight() -> void:
	var f := _fight(["hero", "leonic"])
	var w: Dictionary = f["w"]
	NameTheft.steal(w, f["m"], f["p"][1])
	for i in 3:
		assert_eq(f["p"][1].label(), "———")
		f["p"][1].tick_conditions()
	assert_eq(f["p"][1].label(), "나")
	NameTheft.steal(w, f["m"], f["p"][1])
	w["turns"].end_combat("victory")
	assert_eq(f["p"][1].label(), "나")
	assert_false(w.has("stolen_names"))


func test_ai_friends_call() -> void:
	var f := _fight(["hero", "isern"])
	NameTheft.steal(f["w"], f["m"], f["p"][1])
	SimpleAI.take_turn(f["w"], f["p"][0])
	assert_eq(f["p"][1].label(), "나")


## 영입할 수 있는 동료마다 이야기가 있고, 답 넷이 서로 다르다
func test_every_companion_has_stories() -> void:
	for id: String in RulesDB.ids("regard"):
		assert_true(RulesDB.has_entry("true_name", id), id)
	for id: String in RulesDB.ids("true_name"):
		assert_true(RulesDB.has_entry("regard", id), id)
		for a: Dictionary in RulesDB.get_entry("true_name", id)["ask"]:
			for lang: String in ["ko", "en"]:
				var seen := {a["right"][lang]: true}
				for x: Dictionary in a["wrong"]:
					seen[x[lang]] = true
				assert_eq(seen.size(), 4, "%s %s" % [id, lang])
