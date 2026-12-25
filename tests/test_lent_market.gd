extends "res://tests/region_case.gd"
## 하루장터(월드 확장 R4, 2026-12-24): 빚을 푸는 다섯 길, 금고의 차례와 골렘, 모래의 앞날 셋, 투기장 세 판, 3막의 다리야, 저장.

const MAP := "lent_market"
const Allies := preload("res://scripts/rules/allies.gd")
const StoryNext := preload("res://scripts/rules/story_next.gd")
const Rich := 1000


func rich(flags: Dictionary = {}, tags: Dictionary = {}) -> Dictionary:
	var w := built(MAP, flags, tags)
	w["party"][0].inventory["gold"] = Rich
	return w


## 저절로 열리는 장면(on_flags)이 열리는지 보고 그 대화를 걷는다
func scene(w: Dictionary, id: String, path: Array) -> void:
	w.erase("pending_dialogue")
	assert_true(StoryNext.check(w), "%s가 열린다" % id)
	assert_eq(str(w.get("pending_dialogue", {}).get("id", "")), id)
	w.erase("pending_dialogue")
	talk(w, id, "", path)


## 싸우지 않고 끝까지: 다리야 → 계약의 구멍 → 베른의 증언 → 장종 → 살로메가 떠남
func test_quiet_road_to_the_end() -> void:
	var w := rich({}, {"lm_loophole": true, "lm_nail": true})
	talk(w, "lm_dariya", "dariya", ["debt", "ways", "bye"])
	assert_false(quest(w, "sq_borrowed_day")["done"])
	talk(w, "lm_salome", "salome", ["debt", "loophole", "."])
	assert_true(quest(w, "sq_borrowed_day")["done"])
	assert_true(who(w, "yus_well") != null, "유스가 제 빠르기로 돌아왔다")
	talk(w, "lm_dariya", "dariya", ["."])
	assert_true(has(w, "lent_day"))
	assert_true(bool(w["grid"].object_at(cell(w, "sift_yard_door"))["lock"]["locked"]))
	talk(w, "lm_bern", "bern", ["told", "witness", "."])
	assert_false(bool(w["grid"].object_at(cell(w, "sift_yard_door"))["lock"]["locked"]), "베른이 야적장 문을 열어 두었다")
	assert_true(pull(w, "market_bell")["ok"])
	scene(w, "lm_rally_talk", ["witness", "crowd", "peace", "."])
	assert_true(flag(w, "lm_market_freed") and not flag(w, "lm_uprising"))
	assert_true(who(w, "salome") == null and who(w, "gate_guard_0") == null and who(w, "hall_guard_0") == null, "조합이 떠났다")
	assert_true(who(w, "stall_folk") != null and who(w, "stall_guild") == null)
	scene(w, "lm_after", ["."])
	talk(w, "lm_bern", "bern", ["."])
	assert_true(has(w, "sifters_gloves"))
	assert_true(quest(w, "sq_sand_source")["done"])
	var w2 := reload(w)
	assert_true(flag(w2, "lm_market_freed") and flag(w2, "lm_dariya_loophole"))
	assert_true(who(w2, "salome") == null and who(w2, "yus_well") != null and who(w2, "stall_folk") != null)
	assert_true(quest(w2, "sq_sand_source")["done"])


## 다리야의 빚: 돈·절반 값·장부·투기장·조합이 사라짐, 그리고 넘겨주기
func test_ways_to_settle_the_debt() -> void:
	var met := {"lm_dariya_met": true}
	var w := rich(met)
	talk(w, "lm_salome", "salome", ["debt", "paid", "."])
	assert_true(flag(w, "lm_dariya_paid"))
	assert_eq(int(w["party"][0].inventory["gold"]), Rich - 300)
	w = rich(met)
	talk(w, "lm_salome", "salome", ["debt", "half", "paid", "."])
	assert_eq(int(w["party"][0].inventory["gold"]), Rich - 150)
	w = rich(met, {"lm_ledger": true})
	talk(w, "lm_dariya", "dariya", ["burn", "thanks", "."])
	assert_true(flag(w, "lm_dariya_stolen") and has(w, "lent_day"))
	w = rich({"lm_dariya_met": true, "lm_market_freed": true})
	talk(w, "lm_dariya", "dariya", ["thanks", "."])
	assert_true(flag(w, "lm_dariya_voided"))
	w = rich(met)
	talk(w, "lm_salome", "salome", ["debt", "sold", "."])
	assert_true(who(w, "dariya") == null, "다리야는 끌려갔다")
	assert_true(quest(w, "sq_borrowed_day")["done"] and not flag(w, "lm_dariya_free"))


## 금고: 신조의 차례대로 뒤집으면 문이 열리고, 틀리면 골렘이 선다
func test_vault_order_and_the_golem() -> void:
	var w := rich()
	assert_true(bool(w["grid"].object_at(cell(w, "hours_door"))["lock"]["locked"]))
	for id: String in ["glass_white", "glass_black", "glass_red"]:
		pull(w, id)
	assert_false(bool(w["grid"].object_at(cell(w, "hours_door"))["lock"]["locked"]))
	assert_true(who(w, "vault_golem") == null, "차례를 맞추면 조용하다")
	pull(w, "first_hour_stand")
	scene(w, "lm_ring_talk", ["."])
	assert_true(has(w, "first_hour"))
	var x := rich()
	pull(x, "glass_red")
	assert_true(flag(x, "lm_alarm") and who(x, "vault_golem") != null, "차례를 틀리면 골렘이 일어난다")


## 반지의 앞날: 건넴·선물·가짐·싸움·조합에 돌려줌 — 저마다 다른 결과
func test_fates_of_the_first_hour() -> void:
	var got := {"lm_heist_known": true, "lm_first_hour": true, "lm_vault_open": true}
	for row: Array in [[["given", "."], "lm_heist_returned", false], [["true", "gift", "."], "lm_heist_gift", false], [["keep", "backed", "."], "lm_heist_kept", true], [["keep", "fight"], "lm_heist_kept", true]]:
		var w := rich(got.duplicate())
		w["party"][0].inventory["first_hour"] = 1
		talk(w, "lm_trick", "trick", row[0])
		assert_true(flag(w, row[1]), str(row[0]))
		assert_eq(has(w, "first_hour"), row[2], str(row[0]))
		assert_true(quest(w, "sq_vault")["done"], str(row[0]))
		if row[0][-1] == "fight":
			assert_eq(str(who(w, "trick_knife_0").team), "enemy")
	var s := rich(got.duplicate())
	s["party"][0].inventory["first_hour"] = 1
	talk(s, "lm_salome", "salome", ["giveback", "."])
	assert_true(flag(s, "lm_heist_sold") and flag(s, "lm_hall_pass") and not has(s, "first_hour"))
	assert_true(who(s, "trick") == null)


## 모래의 앞날: 지분을 받으면 조합이 남고, 태우면 등이 꺼지고 느린 자리가 생긴다
func test_share_or_burn() -> void:
	var w := rich({}, {"lm_sift_seen": true})
	talk(w, "lm_salome", "salome", ["truth", "share", "."])
	assert_true(has(w, "guild_seal") and quest(w, "sq_sand_source")["done"])
	assert_true(who(w, "salome") != null and who(w, "gate_guard_0") != null, "조합은 그대로")
	assert_false(Levers.why_not(w, cell(w, "market_bell"), w["party"][0]) == "", "서명한 뒤에는 종을 칠 수 없다")
	var b := rich({"lm_dariya_free": true, "lm_day_repaid": true})
	assert_true(who(b, "yus_well") != null)
	assert_false(b["grid"].is_difficult(Vector2i(33, 38)))
	assert_true(pull(b, "sift_furnace")["ok"])
	assert_true(b["grid"].is_difficult(Vector2i(33, 38)), "등이 꺼진 장마당은 느리다")
	assert_true(who(b, "yus_well") == null and who(b, "salome_sift") != null and who(b, "salome") == null)
	var c := reload(b)
	assert_true(c["grid"].is_difficult(Vector2i(33, 38)), "불러와도 느린 자리는 그대로")
	assert_true(who(c, "yus_well") == null)


## 설득에 실패해도 물러날 수 있다(2026-12-25): 종은 다시 못 치지만 모래를 태우는 길은 남는다
func test_back_off_from_the_bell() -> void:
	var w := rich({}, {"lm_sift_seen": true})
	pull(w, "market_bell")
	scene(w, "lm_rally_talk", ["doubt", "back_off"])
	assert_true(flag(w, "lm_rally_lost") and not flag(w, "lm_uprising"))
	assert_true(who(w, "salome_plaza") == null, "싸움이 나지 않는다")
	assert_true(pull(w, "sift_furnace")["ok"], "모래를 태우는 길은 열려 있다")


## 설득하지 못하면 싸운다. 군중을 얻었으면 빚꾼 셋이 우리 편에서 싸운다
func test_uprising_with_and_without_the_crowd() -> void:
	for crowd: bool in [true, false]:
		var w := rich({}, {"lm_sift_seen": true})
		pull(w, "market_bell")
		scene(w, "lm_rally_talk", ["crowd", "fight"] if crowd else ["doubt", "fight"])
		assert_true(who(w, "salome_plaza") != null and str(who(w, "salome_plaza").team) == "enemy")
		assert_eq(who(w, "riser_0") != null, crowd)
		w["turns"].start_combat("plaza", [], [])
		if crowd:
			assert_eq(str(who(w, "riser_0").team), "party", "빚꾼이 함께 싸운다")


## 회관 위층을 돌아다니다 들키면 경고 뒤 싸움이 된다. 통행패가 있으면 아니다
func test_caught_in_the_upper_hall() -> void:
	const Trespass := preload("res://scripts/rules/trespass.gd")
	for pass_held: bool in [false, true]:
		var w := rich({"lm_hall_pass": true} if pass_held else {})
		var hero: Node = w["party"][0]
		var guard: Node = who(w, "hall_guard_0")
		w["grid"].remove(hero)
		w["grid"].place(hero, w["grid"].cell_of(guard) + guard.facing * 2)
		var seen := Trespass.check(w, hero)
		assert_eq(seen.has("warned"), not pass_held)
		for _i in 3:
			Trespass.check(w, hero, true)
		assert_eq(str(guard.team), "neutral" if pass_held else "enemy")
		if pass_held:
			continue
		w["turns"].start_combat("hall_upper", [], [])
		assert_true(w["turns"].in_combat and w["turns"].order.has(who(w, "hall_guard_1")), "위층 경비가 함께 싸운다")
		assert_eq(str(who(w, "salome").team), "neutral", "장마당 사람들은 아직 모른다")


## 모래 투기장: 징을 칠 때마다 그 판의 규칙. 상품 셋 중 하나, 또는 다리야의 빚
func test_three_bouts() -> void:
	var w := rich({"lm_dariya_met": true})
	assert_false(Levers.why_not(w, cell(w, "gong_one"), w["party"][0]) == "", "신청 전에는 징을 못 친다")
	talk(w, "lm_berge", "berge", ["one"])
	assert_true(pull(w, "gong_one")["ok"])
	assert_true(who(w, "houndmaster") != null and who(w, "bout_golem") == null)
	w["flags"]["lm_bout1_won"] = true
	Quests.apply_flags(w)
	assert_true(who(w, "houndmaster") == null)
	talk(w, "lm_berge", "berge", ["."])
	assert_true(pull(w, "gong_two")["ok"])
	var g: Node = w["grid"]
	for i in 4:
		g.move_creature(w["party"][i], Vector2i(24 + i, 60))
	w["turns"].start_combat("arena", [], [])
	for n in 4:
		assert_true(w["turns"].in_combat, "%d라운드에는 아직 싸운다" % (n + 1))
		w["turns"]._end_round()
	assert_false(w["turns"].in_combat)
	assert_true(flag(w, "lm_bout2_won"), "네 라운드를 버티면 이긴다")
	talk(w, "lm_berge", "berge", ["."])
	assert_false(g.is_difficult(Vector2i(22, 62)))
	assert_true(pull(w, "gong_three")["ok"])
	assert_true(g.is_difficult(Vector2i(22, 62)), "등이 꺼지면 모래가 발을 잡는다")
	assert_true(who(w, "hadan").has_cap("ignore_difficult_terrain"), "하단은 느려지지 않는다")
	w["flags"]["lm_bout3_won"] = true
	Quests.apply_flags(w)
	var saved := reload(w)
	talk(w, "lm_berge", "berge", ["."])
	assert_true(has(w, "pit_glass_scimitar") and flag(w, "lm_pit_champion"))
	talk(saved, "lm_berge", "berge", ["debt", "."])
	assert_true(flag(saved, "lm_dariya_won") and not has(saved, "pit_glass_scimitar"), "빚을 고르면 상품은 없다")


## 깨진 모래등 둘레는 느린 자리가 된다
func test_broken_lamp_slows_the_ground() -> void:
	var w := rich()
	var at := cell(w, "lamp_plaza_a")
	assert_false(w["grid"].is_difficult(at + Vector2i(1, 1)))
	w["surfaces"].break_object(at)
	assert_true(w["grid"].is_difficult(at + Vector2i(1, 1)))


## 핌은 종골에서 떠났을 때만 있다. 앞마당부터 끝까지 길이 이어진다
func test_pim_and_paths() -> void:
	assert_true(who(built(MAP), "pim_runner") == null)
	var w := built(MAP, {"db_pim_leaves": true})
	talk(w, "lm_pim", "pim_runner", ["cart", "."])
	assert_false(quest(w, "sq_sand_source").is_empty())
	assert_eq(unreached(MAP, ["lm_sift_known", "lm_vault_open"]), [])


## 3막: 도왔으면 칼레단에 다리야가 와서 함께 싸운다. 안 도왔으면 아무도 없다
func test_dariya_returns_in_act_three() -> void:
	var none := built("calledan", {"act3_alone": true})
	assert_true(who(none, "dariya_gate") == null and who(none, "dariya_square") == null)
	var w := built("calledan", {"act3_alone": true, "lm_dariya_free": true})
	assert_true(who(w, "dariya_gate") != null)
	talk(w, "lm_dariya_calledan", "dariya_gate", ["yus", "stand", "."])
	w["turns"].start_combat("gate_square", [], [])
	assert_eq(str(who(w, "dariya_gate").team), "party", "정문 광장에서 우리 편")
	var s := built("calledan", {"square_blocked": true, "lm_dariya_free": true})
	assert_true(who(s, "dariya_square") != null and who(s, "dariya_gate") == null)
