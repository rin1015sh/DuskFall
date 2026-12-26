extends "res://tests/region_case.gd"
## 내기 놀이(2026-12-26): 규칙·상대·판돈 상한·손장난·훈수

const Games := preload("res://scripts/rules/table_games.gd")
const CB := preload("res://scripts/rules/character_builder.gd")


func _w(gold := 100) -> Dictionary:
	var w := make_world(["....", "....", "....", "...."])
	var c: Node = own(CB.build(CB.default_spec("rogue", 5))["creature"])
	c.team = "party"
	w["grid"].place(c, Vector2i(1, 1))
	c.inventory["gold"] = gold
	w["party"] = [c]
	return w


func test_stones_rules() -> void:
	var g := {"id": "market_stones", "game": "stones", "stake": 0, "gold": 0, "over": "", "board": [0, 0, 0, 0, 0, 0, 0, 0, 0], "hand": [0, 3, 3], "turn": 1, "moves": 0}
	assert_false(Games.play(g, [-1, 4]), "첫 돌은 가운데에 못 놓는다")
	for m: Array in [[-1, 0], [-1, 4], [-1, 0]]:
		Games.play(g, m)
	assert_eq(g["board"][4], 0, "상대도 첫 돌은 가운데가 아니다")
	assert_eq(int(g["turn"]), 2)
	for m: Array in [[-1, 8], [-1, 1], [-1, 2], [-1, 5], [-1, 6]]:
		assert_true(Games.play(g, m), str(m))
	assert_true(Games.moves(g, 1).all(func(m: Array) -> bool: return int(m[0]) >= 0), "다 놓으면 민다")
	assert_false(Games.play(g, [0, 8]), "이웃 칸만")
	g["board"] = [1, 1, 0, 0, 2, 1, 2, 0, 0]
	g["hand"] = [0, 0, 1]
	g["turn"] = 1
	assert_true(Games.play(g, [5, 2]))
	assert_eq(g["over"], "won")


func test_high_eye_rules() -> void:
	assert_eq(Games.score([20, 5, 1], 0), 6)
	assert_eq(Games.score([20, 5, 1], 1), 21)
	assert_eq(Games.score([20, 5, 1], 2), 0, "넘치면 0")
	assert_eq(Games.best_keep([20, 5, 1]), [1, 21])
	var g := {"id": "camp_bruna", "game": "high_eye", "stake": 0, "gold": 0, "over": "", "mine": [10, 9, 3], "theirs": [9, 9, 9], "rerolled": false, "raised": false, "kept": []}
	Games.reveal(g, 2)
	assert_eq(g["over"], "won")


## 실력이 오르면 더 이긴다. 사람 몫은 세 수를 보는 손
func test_opponents_grow_with_skill() -> void:
	var win := {}
	for id: String in ["camp_torvan", "camp_isern"]:
		var n := 0
		for k in 24:
			Dice.set_seed(100 + k)
			var g := {"id": id, "game": "stones", "stake": 0, "gold": 0, "over": "", "board": [0, 0, 0, 0, 0, 0, 0, 0, 0], "hand": [0, 3, 3], "turn": 1 + k % 2, "moves": 0}
			while g["over"] == "":
				if int(g["turn"]) == 1:
					Games.play(g, Games.best_move(g, 1, 3))
				else:
					Games.foe_move(g)
			n += int(g["over"] == "won")
		win[id] = n
	assert_true(win["camp_torvan"] > win["camp_isern"], str(win))
	assert_true(win["camp_torvan"] >= 12, "서툰 상대는 이길 만하다 %s" % win)


func test_stakes_pay_and_stop_at_the_cap() -> void:
	var w := _w()
	var c: Node = w["party"][0]
	var g := Games.begin(w, "market_stones", 2, c)
	assert_eq(int(c.inventory["gold"]), 70)
	g["over"] = "won"
	Games.settle(w, g, c)
	assert_eq(int(c.inventory["gold"]), 130)
	g = Games.begin(w, "market_stones", 2, c)
	g["over"] = "won"
	Games.settle(w, g, c)
	assert_true(Games.stakes(w, "market_stones", c).is_empty(), "하루 상한")
	Games.new_day(w)
	assert_eq(Games.stakes(w, "market_stones", c).size(), 3)
	g = Games.begin(w, "market_stones", 0, c)
	g["over"] = "draw"
	Games.settle(w, g, c)
	assert_eq(int(c.inventory["gold"]), 160, "비기면 돌려받는다")


func test_the_gaoler_bets_his_keys_once() -> void:
	var w := _w(0)
	var c: Node = w["party"][0]
	assert_eq(Games.stakes(w, "tc_gaoler_eye", c).size(), 1)
	var g := Games.begin(w, "tc_gaoler_eye", 0, c)
	g["over"] = "won"
	assert_eq(str(Games.settle(w, g, c)["prize"]), "tc_ring")
	assert_eq(int(c.inventory["tc_ring"]), 1)
	assert_true(w["flags"]["tc_gaoler_ring"])
	assert_true(Games.stakes(w, "tc_gaoler_eye", c).is_empty())


func test_cheating_works_once_and_getting_caught_shuts_the_table() -> void:
	var w := _w()
	var c: Node = w["party"][0]
	Dice.force([1, 10, 10, 10, 3, 3, 3, 20])
	var g := Games.begin(w, "tavern_eye", 0, c)
	Dice.clear_forced()
	g["mine"] = [10, 9, 3]
	Dice.force([20])
	assert_true(Games.cheat(w, g, c)["success"])
	assert_eq(Games.best_keep(g["mine"])[1], 21, "가장 좋은 눈으로")
	assert_eq(Games.cheat(w, g, c), {}, "판마다 한 번")
	g = Games.begin(w, "tavern_eye", 0, c)
	Dice.clear_forced()
	Dice.force([1])
	Games.cheat(w, g, c)
	Dice.clear_forced()
	assert_eq(g["over"], "caught")
	Games.settle(w, g, c)
	assert_true(Games.stakes(w, "tavern_eye", c).is_empty(), "끼워 주지 않는다")


func test_friends_can_see_the_winning_move() -> void:
	var g := {"id": "market_stones", "game": "stones", "stake": 0, "gold": 0, "over": "", "hinted": false, "board": [1, 1, 0, 2, 0, 0, 2, 0, 0], "hand": [0, 1, 1], "turn": 1, "moves": 4}
	assert_eq(Games.hint(g)["move"], [-1, 2])
	assert_eq(Games.hint(g), {}, "한 번만")


func test_every_companion_has_a_table() -> void:
	for r: Dictionary in RulesDB.entries_ro("regard"):
		var id := Games.of_companion(str(r["id"]))
		assert_true(id != "", str(r["id"]))
		assert_true(RulesDB.get_entry("table", id)["lines"].has("hint"))


## 창이 열리고, 판돈 → 판 → 일어나기까지 눌러서 간다
func test_window_plays_through() -> void:
	const Win := preload("res://scenes/ui/table_window.gd")
	var w := _w()
	for id: String in ["market_stones", "tavern_eye"]:
		var win: Control = Win.new()
		win.world = w
		win.id = id
		win.player = w["party"][0]
		own(win)
		Engine.get_main_loop().root.add_child(win)
		win._begin(0)
		if id == "market_stones":
			var steps := 0
			while win.g["over"] == "" and steps < 60:
				steps += 1
				if int(win.g["turn"]) == 1:
					var m: Array = Games.moves(win.g, 1)[0]
					win._press_cell(m[1], m)
				else:
					win._process(1.0)
		else:
			win.picked = 0
			Games.reveal(win.g, 0)
			win._after()
		assert_true(win.g["over"] != "", id)
		assert_false(win.paid.is_empty(), id)
		Engine.get_main_loop().root.remove_child(win)
