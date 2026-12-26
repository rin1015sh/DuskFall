extends "res://tests/region_case.gd"
## 작은 퀘스트(2026-12-26): 집이 어느 쪽이야 · 왼짝 장화 · 열어 보지 마시오 · 받지 못한 품삯 · 마지막 손님

const Games := preload("res://scripts/rules/table_games.gd")
const Rest := preload("res://scripts/rules/rest.gd")


func test_winny_gets_home_and_her_mother_is_in_the_cellar() -> void:
	var w := built("ashbrook_vale")
	assert_true(who(w, "winny") != null)
	assert_true(who(w, "winny_door") == null)
	assert_true(who(w, "mariel_cellar") == null, "아이를 만나기 전에는 모른다")
	talk(w, "sq_bean", "bean", ["calm"])
	talk(w, "sq_winny", "winny", ["look", "dog"])
	assert_true(who(w, "winny") == null, "길가에서는 떠났다")
	talk(w, "sq_winny_home", "winny_door", ["inside", "find"])
	talk(w, "sq_mariel", "mariel_cellar", ["told"])
	talk(w, "sq_winny_home", "winny_door", ["soon"])
	assert_true(quest(w, "sq_red_door").get("done", false), str(quest(w, "sq_red_door")))
	assert_true(who(w, "mariel_home") != null)
	assert_eq(Dialogue.start(w, "sq_winny_home", w["party"][0], who(w, "winny_door")).node_id, "home")


func test_winny_other_ways_and_the_market_after() -> void:
	for way: Array in [["latch", "winny_in", "home_wait"], ["shrine", "winny_shrine", "home_wait"]]:
		var w := built("ashbrook_vale")
		talk(w, "sq_winny", "winny", ["look", "carry"])
		talk(w, "sq_winny_home", "winny_door", ["inside", way[0]])
		assert_eq(Dialogue.start(w, "sq_winny_home", w["party"][0], who(w, way[1])).node_id, way[2])
	var m := built("lent_market", {"wn_met": true, "wn_done": true, "wn_latched": true})
	talk(m, "sq_winny_market", "winny_market", ["shoes", "grandpa", "bye"])
	assert_true(flag(m, "wn_grandpa"))
	m = built("lent_market", {"wn_met": true, "wn_alone": true})
	assert_true(who(m, "winny_market") == null, "혼자 보낸 아이는 없다")
	talk(m, "sq_winny_market", "mariel_market", ["truth"])
	assert_true(who(m, "mariel_market") == null, "찾으러 갔다")


func test_boot_has_many_ways() -> void:
	for way: Array in [["chick", "ankle"], ["owner", "hat"], ["owner", "coin"], ["scare"]]:
		var w := built("ashbrook_vale")
		w["party"][0].inventory["gold"] = 20
		talk(w, "sq_midge", "midge", way)
		assert_true(has(w, "left_boot"), str(way))
	var w := built("ashbrook_vale")
	talk(w, "sq_felik", "felik", ["see", "ok"])
	talk(w, "sq_midge", "midge", ["chick", "nest"])
	assert_true(has(w, "magpie_chick"))
	talk(w, "sq_magpie", "magpie_mother", ["home"])
	assert_false(has(w, "magpie_chick"))
	talk(w, "sq_midge", "midge", ["trade"])
	talk(w, "sq_felik", "felik", ["know", "lie2", "names"])
	assert_true(quest(w, "sq_left_boot").get("done", false))
	assert_true(who(w, "felik") == null)
	assert_false(has(w, "left_boot"))
	var m := built("lent_market", {"bt_met": true, "bt_buried": true})
	assert_eq(Dialogue.start(m, "sq_felik_market", m["party"][0], who(m, "felik_market")).node_id, "buried")


func test_boot_can_be_worn() -> void:
	var w := built("ashbrook_vale")
	var c: Node = w["party"][0]
	var before: int = c.skill_bonuses.get("stealth", 0)
	c.inventory["left_boot"] = 1
	var r: Dictionary = load("res://scripts/rules/equipment.gd").equip(w, c, "left_boot")
	assert_true(r.get("ok", false), str(r))
	assert_eq(int(c.skill_bonuses.get("stealth", 0)), before - 1, "절뚝인다")


func _box(flags := {}) -> Dictionary:
	var w := built("lent_market", flags)
	w["party"][0].inventory["sealed_box"] = 1
	return w


func test_box_from_the_road_to_the_last_cup() -> void:
	var w := built("ember_road")
	talk(w, "sq_rund", "rund", ["leg", "take"])
	assert_true(has(w, "sealed_box"))
	assert_eq(Rest.rest_dialogue(w), "sq_box_night")
	w = _box({"bx_taken": true})
	talk(w, "sq_odette", "odette", ["sealed", "story", "why", "ask", "yes"])
	assert_true(has(w, "sealed_box"), "칼레단까지 다시 든다")
	var c := built("calledan", {"rw_sent": true, "rw_met": true})
	c["party"][0].inventory["sealed_box"] = 1
	talk(c, "sq_feren", "lc_feren", ["box"])
	assert_true(flag(c, "lc_b_morning"))


func test_box_opened_sold_or_given_away() -> void:
	var w := _box({"bx_taken": true})
	talk(w, "sq_box_night", "", ["open"])
	assert_true(has(w, "empty_box"))
	talk(w, "sq_odette", "odette", ["confess", "told"])
	assert_true(has(w, "odette_ring"))
	w = _box({"bx_taken": true})
	talk(w, "lm_stall", "stall_guild", ["morning", "morning_sold"])
	assert_false(has(w, "sealed_box"))
	talk(w, "sq_odette", "odette", ["sold"])
	assert_true(has(w, "odette_ring"))
	w = _box({"bx_taken": true})
	talk(w, "sq_duncan", "duncan", ["what", "who", "ok"])
	talk(w, "sq_odette", "odette", ["sealed", "story", "ask", "whose", "duncan"])
	talk(w, "sq_duncan", "duncan", ["morning"])
	talk(w, "sq_odette", "odette", ["gave"])
	assert_true(flag(w, "dn_done"))
	assert_true(has(w, "odette_ring"))


func test_wages_by_word_ledger_and_dice() -> void:
	for way: Array in [["dun", "give"], ["dun", "caught", "all"]]:
		var w := built("lent_market")
		talk(w, "sq_duncan", "duncan", ["what", "who", "ok"])
		w["party"][0].inventory["foreman_ledger"] = 1
		talk(w, "sq_vasco", "vasco", way)
		talk(w, "sq_duncan", "duncan", ["paid"])
		assert_true(quest(w, "sq_wages").get("done", false), str(way))
	var w := built("lent_market", {"dn_met": true, "dn_asked": true})
	talk(w, "sq_vasco", "vasco", ["dice"])
	assert_eq(w["pending_ui"], {"table": "vasco_eye"})
	var c: Node = w["party"][0]
	var g := Games.begin(w, "vasco_eye", 0, c)
	g["over"] = "won"
	Games.settle(w, g, c)
	talk(w, "sq_duncan", "duncan", ["paid"])
	assert_false(has(w, "wage_day"))
	assert_true(Games.stakes(w, "vasco_eye", c).all(func(s: Dictionary) -> bool: return not s.has("prize")), "하루는 한 번만 건다")


func test_last_cup_fills_with_or_without_the_other_stories() -> void:
	# 앞의 이야기를 하나도 모르고 와도 채울 수 있다
	var w := built("calledan")
	talk(w, "sq_selma", "lc_selma", ["guests", "ok"])
	talk(w, "sq_haslow", "lc_haslow", ["red", "soft"])
	talk(w, "sq_feren", "lc_feren", ["who", "years", "watch"])
	talk(w, "sq_corbin", "lc_corbin", ["song", "sing"])
	talk(w, "sq_gatekeeper", "lc_gatekeeper", ["closed", "lived"])
	talk(w, "sq_selma", "lc_selma", ["selma", "toast"])
	assert_true(quest(w, "sq_last_cup").get("done", false))
	assert_true(has(w, "elixir_of_universal_resistance"))
	# 알고 오면 다른 말을 한다
	w = built("calledan", {"wn_grandpa": true, "wn_done": true, "dn_bro": true, "dn_done": true}, {"lc_book": true})
	talk(w, "sq_haslow", "lc_haslow", ["door"])
	talk(w, "sq_corbin", "lc_corbin", ["duncan", "free"])
	talk(w, "sq_gatekeeper", "lc_gatekeeper", ["name", "book"])
	assert_true(flag(w, "lc_a_true") and flag(w, "lc_c_true") and flag(w, "lc_d_true"))


func test_gaoler_plays_for_his_keys() -> void:
	var w := built("tithe_cells")
	talk(w, "tc_gaoler", "gaoler", ["dice"])
	assert_eq(w.get("pending_ui", {}), {"table": "tc_gaoler_eye"})


func test_camp_companions_offer_a_game() -> void:
	var w := built("ashbrook_vale")
	w["at_camp"] = true
	var id := ""
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		if d.has("companion_talk") and str(d["companion_talk"]).contains("bruna"):
			id = str(d["id"])
	assert_true(id != "")
	var npc: Node = who(w, "bruna")
	var d: RefCounted = Dialogue.start(w, id, w["party"][0], npc)
	var rows: Array = d.options().filter(func(r: Dictionary) -> bool: return int(r["index"]) == Dialogue.TABLE_INDEX)
	assert_eq(rows.size(), 1)
	d.choose(Dialogue.TABLE_INDEX, {})
	assert_eq(w["pending_ui"], {"table": "camp_bruna"})
