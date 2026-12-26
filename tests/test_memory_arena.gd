extends "res://tests/region_case.gd"
## 기억의 투기장(2026-12-26): 한 번에 한 장 · 장마다 바뀌는 바닥 · 셋/다섯/여덟 장 · 빈 마지막 장.

const MAP := "memory_arena"
const PAGES := {"fire": ["ma_fire_a", "ma_fire_b"], "white": ["ma_white"], "black": ["ma_black"], "green": ["ma_green"],
	"blue": ["ma_blue"], "red": ["ma_red"], "balor": ["ma_balor"], "pit": ["ma_pit"]}


func test_a_page_calls_one_fight_and_changes_the_ground() -> void:
	var w := built(MAP)
	var g: Node = w["grid"]
	for sid: String in ["ma_fire_a", "ma_white", "ma_pit"]:
		assert_true(who(w, sid) == null, sid + "는 부르기 전에 없다")
	talk(w, "ma_eben", "ma_eben", ["where", "pick", "read_white"])
	assert_true(who(w, "ma_white") != null and who(w, "ma_white").team == "enemy")
	assert_true(who(w, "ma_eben") == null, "싸우는 동안 기록관은 없다")
	assert_eq(g.surface_id(Vector2i(20, 22)), "ice")
	assert_false(g.blocks_movement(Vector2i(20, 22)), "얼음은 밟을 수 있다")
	_win(w, ["ma_white"])
	assert_true(who(w, "ma_eben") != null, "이기면 돌아온다")
	assert_eq(g.surface_id(Vector2i(20, 22)), "", "얼음이 걷힌다")
	talk(w, "ma_eben", "ma_eben", ["pick", "read_black"])
	assert_true(g.blocks_movement(Vector2i(19, 24)), "늪은 못 건넌다")


func test_eight_pages_open_in_three_steps_and_the_last_is_blank() -> void:
	var w := built(MAP, {"ma_eben_met": true})
	assert_false(_can(talk(w, "ma_eben", "ma_eben", ["pick"]), "read_red"), "셋을 이겨야 다음 묶음")
	for k: String in PAGES:
		talk(w, "ma_eben", "ma_eben", ["pick", "read_" + k])
		_win(w, PAGES[k])
		assert_true(who(w, "ma_eben") != null, k)
		talk(w, "ma_eben", "ma_eben", ["true_" + k, "again2"])
		if k == "green":
			assert_true(flag(w, "ma_won_3"))
			assert_false(_can(talk(w, "ma_eben", "ma_eben", ["pick"]), "read_balor"))
	assert_true(flag(w, "ma_won_8"), "여덟 장")
	w = reload(w)
	assert_true(who(w, "ma_pit") == null, "이긴 상대는 다시 안 나온다")
	talk(w, "ma_eben", "ma_eben", ["last", "wrote"])
	assert_true(quest(w, "sq_kings_victories")["done"] and who(w, "ma_eben") == null, "책이 끝났다")


func test_the_last_page_can_stay_blank() -> void:
	var w := built(MAP, {"ma_eben_met": true, "ma_won_8": true, "ma_told_pit": true})
	talk(w, "ma_eben", "ma_eben", ["last", "blank"])
	assert_true(quest(w, "sq_kings_victories")["done"])
	assert_eq(Dialogue.start(w, "ma_eben", w["party"][0], who(w, "ma_eben")).node_id, "writing")


func _win(w: Dictionary, ids: Array) -> void:
	for sid: String in ids:
		var c := who(w, sid)
		c.dead = true
		c.hp = 0
		w["grid"].remove(c)
		w["flags"]["dead_" + sid] = true
		Quests.apply_flags(w)
	Quests.apply_flags(w)


func _can(s: RefCounted, to: String) -> bool:
	return s.options().any(func(o: Dictionary) -> bool: return str(o.get("goto", "")) == to)
