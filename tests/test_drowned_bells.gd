extends "res://tests/region_case.gd"
## 종골(월드 확장 R1, 2026-12-24): 물 빼기 두 단계, 손잡이 얻는 다섯 길, 조율종 차례, 종루 버티기, 하겐과 종의 앞날, 저장.

const MAP := "drowned_bells"


## 싸우지 않고 끝까지: 편지·장부 → 라스코의 누명 → 물 빼기 → 오다의 자백 → 하겐을 재움 → 종을 세움
func test_quiet_road_to_the_end() -> void:
	var w := built(MAP)
	assert_true(quest(w, "sq_bell_below").is_empty())
	talk(w, "db_arrive", "", ["bell", "."])
	assert_false(quest(w, "sq_bell_below").is_empty(), "종소리만 들어도 일지에 오른다")
	assert_true(who(w, "drowned_0") == null, "물이 차 있는 동안 아랫마을에는 아무도 없다")
	assert_true(w["grid"].blocks_movement(Vector2i(35, 41)), "아랫마을은 잠겨 있다")
	assert_false(Levers.why_not(w, cell(w, "sluice_winch"), w["party"][0]) == "", "손잡이 없이는 못 돌린다")
	w["dialogue_tags"]["db_ledger"] = true
	talk(w, "db_lasko", "lasko", ["father", "."])
	assert_true(flag(w, "db_lasko_cleared") and has(w, "salvagers_gaff"))
	assert_true(pull(w, "sluice_winch")["ok"])
	assert_false(w["grid"].blocks_movement(Vector2i(35, 41)), "아랫마을이 드러났다")
	assert_true(who(w, "drowned_0") != null)
	assert_true(w["grid"].blocks_movement(Vector2i(24, 61)), "종 구덩이는 아직 잠겨 있다")
	talk(w, "db_oda", "oda", ["truth", "confess", "."])
	assert_true(pull(w, "pit_valve")["ok"])
	assert_false(w["grid"].blocks_movement(Vector2i(24, 61)))
	assert_true(who(w, "hagen_rote") != null)
	talk(w, "db_hagen", "hagen_rote", ["peace", "."])
	assert_true(who(w, "hagen_rote") == null and who(w, "pit_drowned_a") == null, "구덩이가 조용해졌다")
	talk(w, "db_pim_bell", "pim_pit", ["right", "."])
	assert_true(has(w, "evening_bell_pendant"))
	for q: String in ["sq_bell_below", "sq_who_closed", "sq_salvage"]:
		assert_true(quest(w, q)["done"], q)
	assert_true(who(w, "pim_after") != null and who(w, "pim") == null, "핌은 물가로 돌아왔다")
	var w2 := reload(w)
	assert_true(flag(w2, "db_bell_right") and flag(w2, "db_oda_confessed"))
	assert_false(w2["grid"].blocks_movement(Vector2i(24, 61)), "불러와도 물은 빠진 채")
	assert_true(who(w2, "hagen_rote") == null)
	assert_true(quest(w2, "sq_bell_below")["done"])


## 손잡이: 나누기·사기·위협·싸움(시체)·훔치기, 그리고 맨손
func test_five_ways_to_the_crank() -> void:
	for path: Array in [["deal", "."], ["buy", "."], ["scared", "."]]:
		var w := built(MAP)
		w["party"][0].inventory["gold"] = 100
		talk(w, "db_lasko", "lasko", path)
		assert_true(flag(w, "db_handle"), str(path))
	var f := built(MAP)
	talk(f, "db_lasko", "lasko", ["fight"])
	assert_eq(str(who(f, "lasko").team), "enemy")
	assert_eq(str(who(f, "diver_0").team), "enemy")
	var s := built(MAP, {}, {"db_handle": true})
	assert_true(Levers.pull(s, cell(s, "sluice_winch"))["ok"], "훔친 손잡이도 맞는다")


func test_tuning_bells_open_the_vault() -> void:
	var w := built(MAP)
	assert_true(bool(w["grid"].object_at(cell(w, "vault_door"))["lock"]["locked"]))
	pull(w, "tune_small")
	pull(w, "tune_cracked")
	assert_false(flag(w, "db_vault_open"))
	for id: String in ["tune_small", "tune_great", "tune_cracked", "tune_mute"]:
		pull(w, id)
	assert_true(flag(w, "db_vault_open"))
	assert_false(bool(w["grid"].object_at(cell(w, "vault_door"))["lock"]["locked"]))


## 종루: 줄을 당기면 물속의 것들이 온다. 네 라운드를 버티면 물러난다
func test_belfry_holds_four_rounds() -> void:
	var w := built(MAP)
	assert_true(who(w, "tower_drowned_0") == null)
	pull(w, "belfry_rope")
	var foe := who(w, "tower_drowned_0")
	assert_true(foe != null)
	var g: Node = w["grid"]
	for i in 4:
		g.move_creature(w["party"][i], cell(w, "belfry_rope") + Vector2i(i - 1, 1))
	w["turns"].start_combat("belfry", [], [])
	assert_eq(w["turns"].mode, "combat")
	for n in 4:
		assert_true(w["turns"].in_combat, "%d라운드에는 아직 싸운다" % (n + 1))
		w["turns"]._end_round()
	assert_false(w["turns"].in_combat, "네 라운드가 지나면 끝난다")
	assert_true(flag(w, "db_tower_held"))
	assert_false(g.has_creature(foe))


## 종의 앞날 셋은 보상과 마을의 모습이 다르다
func test_three_fates_of_the_bell() -> void:
	for f: Array in [["right", "evening_bell_pendant", true], ["broken", "clapper_maul", true], ["sell", "bell_dust", false]]:
		var w := built(MAP, {"db_hagen_done": true, "db_lower_dry": true, "db_pit_dry": true, "db_handle": true, "db_salvage_deal": true})
		talk(w, "db_pim_bell", "pim_pit", [f[0], "."])
		assert_true(has(w, f[1]), str(f))
		assert_eq(who(w, "folk_0") != null, f[2], "%s: 마을 사람" % f[0])


func test_exposed_elder_leaves() -> void:
	var w := built(MAP, {}, {"db_ledger": true})
	talk(w, "db_oda", "oda", ["truth", "refuse", "expose", "."])
	assert_true(who(w, "oda") == null)
	assert_true(quest(w, "sq_who_closed")["done"])
