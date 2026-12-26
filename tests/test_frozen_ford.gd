extends "res://tests/region_case.gd"
## 얼어붙은 여울(2026-12-26): 화로 셋의 차례 · 거인의 허락 · 강이 풀리면 물이 차고 아무도 갇히지 않는다 · 용과 아이 · 숯굽는 숲에서 이어지는 것.

const MAP := "frozen_ford"


func test_braziers_open_the_river_from_downstream() -> void:
	var w := built(MAP)
	talk(w, "ff_elke", "elke", ["man", "how", "fuel", "bed"])
	assert_true(flag(w, "ff_fuel"))
	assert_false(pull(w, "brazier_low")["ok"], "거인이 허락하기 전에는 켤 수 없다")
	w["dialogue_tags"]["ff_worm_seen"] = true
	talk(w, "ff_hruna", "ff_hruna", ["family", "worm"])
	w["flags"]["ff_worm_dead"] = true
	talk(w, "ff_hruna", "ff_hruna", [])
	assert_true(flag(w, "ff_hruna_yes"))
	assert_true(pull(w, "brazier_up")["ok"])
	assert_true(flag(w, "ff_jammed") and not flag(w, "ff_lit"), "위부터 켜면 얼음이 화로를 덮는다")
	for id: String in ["brazier_low", "brazier_mid", "brazier_up"]:
		assert_true(pull(w, id)["ok"], id)
	assert_true(flag(w, "ff_lit"))
	# 강 한가운데 서 있어도 물에 갇히지 않는다
	var c: Node = w["party"][2]
	w["grid"].move_creature(c, Vector2i(46, 32))
	talk(w, "ff_elke", "elke", ["go2"])
	assert_true(flag(w, "ff_thaw"))
	assert_eq(w["grid"].surface_id(Vector2i(46, 32)), "deep_water")
	var at: Vector2i = w["grid"].cell_of(c)
	assert_false(w["grid"].blocks_movement(at), "마른 칸으로 옮겨졌다")
	assert_eq(w["grid"].surface_id(Vector2i(22, 30)), "", "여울목은 남는다")
	assert_true(quest(w, "sq_frozen_hour")["done"])
	assert_true(who(w, "jost") != null and who(w, "ff_orm") != null and who(w, "ff_shade_0") == null)
	talk(w, "ff_hruna", "ff_hruna", ["sword"])
	talk(w, "ff_jost", "jost", ["ok", "gift"])
	assert_true(has(w, "titanfeller_greatsword") and has(w, "ring_of_protection"))
	var w2 := reload(w)
	assert_eq(w2["grid"].surface_id(Vector2i(46, 32)), "deep_water", "불러와도 강은 흐른다")


func test_knowing_the_order_persuades_the_giant() -> void:
	var w := built(MAP)
	w["dialogue_tags"]["ff_order"] = true
	talk(w, "ff_hruna", "ff_hruna", ["family", "doubt", "yes2"])
	assert_true(flag(w, "ff_hruna_yes"))
	w = built(MAP, {"ff_thaw": true, "dead_ff_hruna": true})
	assert_eq(Dialogue.start(w, "ff_orm", w["party"][0], who(w, "ff_orm")).node_id, "lone")
	talk(w, "ff_orm", "ff_orm", ["told"])
	assert_eq(Dialogue.start(w, "ff_orm", w["party"][0], who(w, "ff_orm")).node_id, "lone2")


func test_the_dragon_gives_back_the_child() -> void:
	var w := built(MAP)
	talk(w, "ff_mup", "mup", ["missing"])
	w["dialogue_tags"]["ff_tally"] = true
	talk(w, "ff_iskil", "iskil", ["wait", "why", "grow", "mother", "thaw", "gift"])
	assert_true(who(w, "mog_rock") == null and who(w, "mog_tent") != null and has(w, "grieving_frost_staff"))
	talk(w, "ff_mup", "mup", ["go"])
	assert_true(quest(w, "sq_forty_one")["done"] and has(w, "frostknuckle_wraps"))
	# 용을 쓰러뜨리면 아이가 남는다
	w = built(MAP, {"ff_mog_met": true, "dead_iskil": true})
	talk(w, "ff_mog", "mog_rock", ["home"])
	assert_eq(Dialogue.start(w, "ff_mog", w["party"][0], who(w, "mog_tent")).node_id, "tent2")


func test_charcoal_wood_reaches_the_ford() -> void:
	for f: String in ["cw_deal", "cw_drove", "cw_sent_half"]:
		var w := built(MAP, {f: true})
		talk(w, "ff_mup", "mup", ["coal_yes"])
		assert_true(flag(w, "ff_fuel"), f)
		assert_eq(who(w, "karak_ford") != null, f != "cw_sent_half", f)
	var w := built(MAP, {"dead_cw_captain": true})
	assert_true(who(w, "karak_ford") == null)
	talk(w, "ff_mup", "mup", ["coal_no", "told", "truth"])
	w["party"][0].inventory["lump_of_coal"] = 1
	talk(w, "ff_mup", "mup", ["coal_no", "gave"])
	assert_true(flag(w, "ff_gave_coal") and not has(w, "lump_of_coal"))
