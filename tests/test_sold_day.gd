extends "res://tests/test_case.gd"
## 팔아 버린 하루(lost_day.gd, tools/story/patches/w13_sold_day.py) — 2026-12-27

const LostDay := preload("res://scripts/rules/lost_day.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


## 판 하루는 잠이 아니다: 걸린 것은 끝나지만 HP·슬롯·보급품은 그대로
func test_a_sold_day_is_not_a_rest() -> void:
	var w := _world()
	var c: Node = w["party"][0]
	c.hp = 3
	c.resources["spell_slot_1"] = {"current": 0, "max": 4}
	c.apply_condition("poisoned", 10, c)
	c.inventory["camp_supplies"] = 5
	w["flags"]["wait_x"] = true
	LostDay.pass_day(w)
	assert_eq([c.hp, int(c.resources["spell_slot_1"]["current"]), int(c.inventory["camp_supplies"])], [3, 0, 5])
	assert_false(c.has_condition("poisoned"))
	assert_false(w["flags"].has("wait_x"))


func _world() -> Dictionary:
	var w := make_world(["....", "...."])
	var c := make_creature({"team": "party", "is_player_character": true, "hp_max": 20})
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c]
	w["flags"] = {}
	return w


## 병 셈: 세 사람 말을 다 들어야 말로 풀리고, 안 들어도 벽돌은 두드릴 수 있다. 병은 한 사람에게만 간다
func test_the_count_opens_only_with_all_three_words() -> void:
	var wall: Dictionary = RulesDB.get_entry("dialogue", "sd_wall")["nodes"][0]
	var w := {"flags": {"sd_sold": true, "sd_c_vello": true, "sd_c_harl": true}}
	assert_false(Dialogue.requires_met(w, wall["options"][0]["requires"]))
	assert_true(wall["options"][1].has("check"))
	w["flags"]["sd_c_ama"] = true
	assert_true(Dialogue.requires_met(w, wall["options"][0]["requires"]))
	w["flags"]["sd_bottle"] = true
	var givers := 0
	for d: String in ["lm_vello", "sd_harl", "sd_bomi"]:
		for n: Dictionary in RulesDB.get_entry("dialogue", d)["nodes"]:
			for e: Dictionary in n.get("effects", []):
				givers += 1 if str(e.get("flag", "")) == "sd_done" else 0
	assert_eq(givers, 3)
	w["flags"]["sd_done"] = true
	assert_false(Dialogue.requires_met(w, RulesDB.get_entry("dialogue", "sd_wall")["on_spot"]["requires"]))
