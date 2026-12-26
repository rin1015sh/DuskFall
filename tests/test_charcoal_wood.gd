extends "res://tests/region_case.gd"
## 숯굽는 숲(2026-12-26): 몰래 빼내기 · 흥정 · 위협 · 싸움 — 네 끝이 모두 마고에게 돌아온다. 가마 연기, 오우거 뭉치, 숨은 토비.

const MAP := "charcoal_wood"


func test_quiet_rescue_then_a_fair_price() -> void:
	var w := built(MAP)
	talk(w, "cw_mago", "mago", ["play", "what", "ditch", "go"])
	assert_false(quest(w, "sq_charcoal").is_empty())
	talk(w, "cw_jailer", "cw_jailer", ["sleep"])
	assert_true(who(w, "cw_jailer") != null, "자는 간수는 남아 있다")
	talk(w, "cw_rud", "rud", ["how", "out"])
	assert_true(who(w, "rud") == null and who(w, "rud_yard") != null and who(w, "cw_jailer") == null)
	talk(w, "cw_benno", "benno", ["tobi", "bye2"])
	assert_true(who(w, "tobi") == null, "가마를 들여다보기 전")
	w["flags"]["cw_kiln_cold"] = true
	Quests.apply_flags(w)
	talk(w, "cw_tobi", "tobi", ["out"])
	assert_true(who(w, "tobi_home") != null)
	talk(w, "cw_gate", "cw_gate", ["pw"])
	talk(w, "cw_captain", "cw_captain", ["empty", "truth", "bargain", "deal"])
	assert_true(who(w, "cw_captain") != null and who(w, "cw_yard_guard") == null)
	talk(w, "cw_mago", "mago", ["forgive", "end_deal"])
	assert_true(quest(w, "sq_charcoal")["done"])
	var w2 := reload(w)
	assert_eq(Dialogue.start(w2, "cw_mago", w2["party"][0], who(w2, "mago")).node_id, "after")


func test_ogre_changes_the_scales() -> void:
	for way: Array in [["gone", "cw_ogre_gone"], ["ally", "cw_ogre_ally"], ["rage", "cw_ogre_rampage"]]:
		var w := built(MAP)
		w["party"][0].inventory["supply_pack"] = 1
		talk(w, "cw_ogre", "cw_ogre", ["eat", "free", way[0]])
		assert_true(flag(w, way[1]) and not has(w, "supply_pack") and who(w, "cw_ogre") == null)
		assert_eq(who(w, "cw_ogre_friend") != null, way[0] == "ally")
		assert_eq(who(w, "cw_guard_b") == null, way[0] == "rage")
		talk(w, "cw_captain", "cw_captain", ["threat", "drove"])
		assert_true(who(w, "cw_captain") == null and who(w, "cw_gate") == null and who(w, "rud_yard") != null)
		talk(w, "cw_mago", "mago", ["end_slain"])
		assert_true(quest(w, "sq_charcoal")["done"])


func test_a_wrong_word_starts_the_fight() -> void:
	var w := built(MAP)
	var d := talk(w, "cw_captain", "cw_captain", ["threat", "war"])
	assert_eq(d.outcome, "hostile")
	w = built(MAP)
	talk(w, "cw_rud", "rud", ["how", "wake"])
	assert_eq(str(who(w, "cw_jailer").team), "enemy", "깬 간수가 덤빈다")
	w = built(MAP, {"cw_met": true, "dead_cw_captain": true, "cw_mittens": true})
	talk(w, "cw_mago", "mago", ["kids", "end_slain"])
	assert_true(quest(w, "sq_charcoal")["done"] and flag(w, "cw_sent_half"))


func test_kilns_answer_to_their_smoke() -> void:
	var w := built(MAP)
	var c: Node = w["party"][0]
	var at := cell(w, "kiln_a")
	w["grid"].move_creature(c, at + Vector2i(0, 2))
	assert_eq(w["grid"].surface_id(at + Vector2i(0, 1)), "")
	w["grid"].move_creature(c, at + Vector2i(1, 0))
	assert_true(Levers.pull(w, at, c)["ok"])
	assert_eq(w["grid"].surface_id(at + Vector2i(0, 1)), "fire", "흰 연기 가마를 헐면 불길")
	assert_eq(int(w["grid"].object_at(cell(w, "kiln_b"))["loot"]["lump_of_coal"]), 2, "푸른 연기 가마에는 다 익은 숯")
