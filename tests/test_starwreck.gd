extends "res://tests/region_case.gd"
## 별배 무덤(월드 확장 R3, 2026-12-24): 되풀이를 푸는 세 길, 선장·파수를 싸우지 않고 지나기, 아인의 세 끝, 3막 도움, 저장.

const MAP := "starwreck"
const Encounters := preload("res://scripts/rules/encounters.gd")


func _land(w: Dictionary) -> void:
	for id: String in ["hour_table", "hour_bell", "hour_sail", "hour_heart"]:
		assert_true(pull(w, id)["ok"], id)


func test_right_order_ends_the_loop() -> void:
	var w := built(MAP)
	assert_true(who(w, "echo_0") != null and who(w, "ain") == null)
	pull(w, "hour_table")
	pull(w, "hour_sail")  # 종을 빼먹으면 처음부터(그날의 실수)
	pull(w, "hour_heart")
	assert_false(flag(w, "sw_loop_broken"))
	_land(w)
	assert_true(flag(w, "sw_loop_broken"))
	assert_true(who(w, "echo_0") == null and who(w, "ain") != null, "선원들은 쉬고 아인이 깨어난다")
	assert_true(quest(w, "sq_long_fall")["done"])


func test_math_and_hammer_also_end_it() -> void:
	var w := built(MAP)
	assert_false(pull(w, "loop_cut")["ok"], "식을 모르면 못 고친다")
	w["dialogue_tags"]["sw_loop_math"] = true
	assert_true(pull(w, "loop_cut")["ok"] and flag(w, "sw_loop_broken"))
	var h := built(MAP)
	h["surfaces"].break_object(cell(h, "starheart"))
	assert_true(flag(h, "sw_heart_broken") and flag(h, "sw_loop_broken"))
	assert_true(quest(h, "sq_long_fall")["done"])


## 당직 수칙을 읽었으면 선장이, 암호를 들었으면 파수가 싸움 없이 비켜선다
func test_words_open_the_ship() -> void:
	var w := built(MAP)
	w["dialogue_tags"]["sw_order_known"] = true
	talk(w, "sw_captain", "echo_0", ["watch", "."])
	assert_true(flag(w, "sw_aboard") and str(who(w, "echo_3").team) != "enemy")
	_land(w)
	talk(w, "sw_ain", "ain", ["safe", "crew", "choice", "word", "choice"])
	talk(w, "sw_warden", "heart_warden", ["stand", "."])
	assert_true(has(w, "star_iron_blade") and str(who(w, "heart_warden").team) != "enemy")


func test_navigator_ends() -> void:
	var line := built(MAP)
	_land(line)
	talk(line, "sw_ain", "ain", ["years", "crew", "choice", "signal", "."])
	assert_true(flag(line, "sw_line_lit") and has(line, "navigators_coat") and has(line, "star_compass"))
	assert_true(quest(line, "sq_navigator")["done"] and who(reload(line), "ain") != null, "키를 잡고 있다")
	var down := built(MAP)
	_land(down)
	talk(down, "sw_ain", "ain", ["safe", "crew", "choice", "ashore", "."])
	assert_true(who(down, "ain") == null and who(down, "ain_camp") != null, "야영지로 내려온다")
	assert_true(who(reload(down), "ain_camp") != null)
	down["dialogue_tags"]["sw_survivors"] = true
	down["party"][0].inventory["kols_letter"] = 1
	talk(down, "sw_ain_camp", "ain_camp", ["note", "."])
	assert_true(has(down, "navigators_coat"))


## 3막 꼭대기: 종골의 종·별빛 닻줄이 해의 칼을 무디게 한다(깃발이 있을 때만, 쉬움에서도)
func test_echoes_reach_the_gnomon() -> void:
	for f: Array in [[{}, 0], [{"db_bell_right": true}, 1], [{"db_bell_right": true, "sw_line_lit": true}, 2]]:
		var w := built("gnomon", f[0])
		var v: Node = who(w, "vesperon")
		var dice := func() -> int:
			for a: Dictionary in v.get_meta("monster")["actions"]:
				if str(a["id"]) == "sun_blade":
					return int(str(a["damage"][-1]["dice"]).split("d")[0])
			return -1
		var before: int = dice.call()
		v.team = "enemy"
		w["difficulty"] = "easy"
		var tm: Node = w["turns"]
		tm.start_combat("gnomon_top", [], [v])
		tm.round_number = 3
		assert_eq(Encounters.pending(w).size(), f[1])
		assert_eq(Encounters.round_start(w), [])
		assert_eq(before - int(dice.call()), f[1])
		assert_eq(Encounters.pending(w).size(), 0, "한 번만")
