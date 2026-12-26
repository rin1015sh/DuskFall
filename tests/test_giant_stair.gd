extends "res://tests/region_case.gd"
## 거인의 돌계단(2026-12-26): 꼭대기로 먼저 오르는 줄 · 골렘에게 하는 말 · 허락 없이는 다시 무너진다 · 세 머리의 표결 · 두 거인이 만난다.

const MAP := "giant_stair"
const GAP := Vector2i(30, 23)


func test_the_golem_lays_the_last_steps_only_with_leave() -> void:
	var w := built(MAP)
	assert_true(w["grid"].blocks_movement(GAP), "무너진 단은 못 지나간다")
	talk(w, "gs_borun", "borun", ["why", "whom", "wind", "belt"])
	assert_true(flag(w, "gs_rope"), "허리띠가 줄이 된다")
	w["dialogue_tags"]["gs_order"] = true
	talk(w, "gs_golem", "one_more", ["order", "right", "laid0"])
	assert_false(flag(w, "gs_laid"), "베스나가 도로 민다")
	talk(w, "gs_vesna", "vesna", ["down", "foryou", "yes"])
	talk(w, "gs_borun", "borun", ["truth", "truth2"])
	talk(w, "gs_golem", "one_more", ["order", "top", "order", "right", "laid"])
	assert_true(flag(w, "gs_laid") and not w["grid"].blocks_movement(GAP), "세 단이 놓였다")
	assert_true(who(w, "one_more") == null and who(w, "one_more_top") != null)
	talk(w, "gs_borun", "borun", ["up2", "up"])
	assert_true(flag(w, "gs_met") and who(w, "borun") == null and who(w, "borun_top") != null)
	assert_true(quest(w, "sq_last_step")["done"])
	talk(w, "gs_borun", "borun_top", ["hammer"])
	talk(w, "gs_vesna", "vesna", ["gift"])
	assert_true(has(w, "returning_stonehammer") and has(w, "stormcaller_trident"))
	assert_false(reload(w)["grid"].blocks_movement(GAP), "불러와도 단은 그대로")


func test_borun_can_stop_or_find_an_empty_top() -> void:
	var w := built(MAP, {"gs_borun_met": true})
	w["dialogue_tags"]["gs_needle"] = true
	talk(w, "gs_borun", "borun", ["needle", "stop", "stop2"])
	assert_true(quest(w, "sq_last_step")["done"] and has(w, "returning_stonehammer"))
	w = built(MAP, {"dead_gs_vesna": true, "gs_vesna_met": true, "gs_laid": true})
	talk(w, "gs_borun", "borun", [])
	assert_true(flag(w, "gs_met"))
	assert_eq(Dialogue.start(w, "gs_borun", w["party"][0], who(w, "borun_top")).node_id, "top_alone")


func test_two_heads_out_of_three() -> void:
	var w := built(MAP)
	w["party"][0].inventory["cabbage"] = 1
	w["party"][0].inventory["gold"] = 500
	var s := talk(w, "gs_chimera", "three_mouths", ["floor", "goat", "goat_y"])
	assert_false(_can(s, "pass"), "한 표로는 모자란다")
	s = talk(w, "gs_chimera", "three_mouths", ["dragon", "dragon_y", "pass"])
	assert_true(flag(w, "gs_nest_ok") and flag(w, "gs_rope"), "가결")
	assert_eq(int(w["party"][0].inventory["gold"]), 300)
	assert_false(has(w, "cabbage"))
	assert_true(quest(w, "sq_three_mouths")["done"], "일지")
	talk(w, "gs_wida", "wida", ["who"])
	talk(w, "gs_wida", "wida", ["got"])
	assert_true(has(w, "wyvern_toxin"), "독병")


func _can(s: RefCounted, to: String) -> bool:
	for o: Dictionary in s.options():
		if str(o.get("goto", "")) == to:
			return true
	return false
