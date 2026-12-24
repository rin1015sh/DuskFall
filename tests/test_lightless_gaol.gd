extends "res://tests/region_case.gd"
## 빛 없는 옥(월드 확장 R5, 2026-12-24): 어둠·교대, 여섯 구하기(셋의 단계), 큰 빗장, 판결문 셋의 길, 형리, 아홉 자물쇠, 배수로 버티기·달아나기, 광장의 얼굴, 왕 앞의 새 말, 저장.

const MAP := "lightless_gaol"
const SIX := ["havel", "siena", "pavel", "miro", "dorna", "vera"]
const PURSUERS := ["chase_0", "chase_1", "chase_2", "chase_3"]


func _meet(w: Dictionary, who_id: String) -> void:
	var road: Array = {"havel": ["fight", "."], "siena": ["walk", "."], "pavel": ["go", "."], "miro": ["heard", "way", "."], "dorna": ["free", "mold", "."], "vera": ["go", "."]}[who_id]
	talk(w, "lg_" + who_id, who_id, road)


func _free(w: Dictionary, ids: Array) -> void:
	for id: String in ids:
		if id == "vera":
			pull(w, "water_valve")
		_meet(w, id)
		assert_eq(Levers.why_not(w, cell(w, "shackle_" + id), w["party"][0]), "너무 멀다", "%s: 이야기한 뒤에는 멀어서만 못 푼다" % id)
		assert_true(pull(w, "shackle_" + id)["ok"], id)


## 우물의 두드림 → 교대인 척 → 여섯 모두 → 판결문 완성 → 형리의 맹세 → 간수장 돌려세움 → 싸우지 않고 수문 밖으로
func test_no_blood_road() -> void:
	var w := built(MAP)
	talk(w, "lg_descend", "", ["watch", "."])
	assert_false(quest(w, "sq_gaolbreak").is_empty(), "우물에 들어서면 일지에 오른다")
	talk(w, "lg_turnkey", "yard_a", ["relief", "."])
	assert_true(flag(w, "lg_pass"))
	assert_false(Levers.why_not(w, cell(w, "shackle_havel"), w["party"][0]) in ["", "너무 멀다"], "누군지 모르면 풀지 않는다")
	assert_true(who(w, "vera") == null, "물이 빠지기 전에는 베라를 못 만난다")
	w["dialogue_tags"]["lg_pavel_ink"] = true
	talk(w, "lg_pavel", "pavel", ["bowl", "turned", "."])
	pull(w, "shackle_pavel")
	_free(w, ["havel", "siena", "miro", "dorna", "vera"])
	assert_true(flag(w, "lg_saved_1") and flag(w, "lg_saved_3") and flag(w, "lg_saved_6"))
	for id: String in SIX:
		assert_true(who(w, id) == null and who(w, id + "_wait") != null, "%s: 배수로에 모였다" % id)
	w["dialogue_tags"]["lg_half"] = true
	talk(w, "lg_roen", "roen", ["trial", "rest", "write", "stays", "."])
	assert_true(flag(w, "lg_verdict") and has(w, "roens_verdict"))
	talk(w, "lg_taul", "taul", ["why", "oath", "."])
	assert_true(flag(w, "lg_taul_oath") and has(w, "condemned_hood"))
	assert_true(who(w, "taul") == null and who(w, "taul_ally") != null)
	w["dialogue_tags"]["lg_royal_order"] = true
	talk(w, "lg_bask", "bask", ["page", "turn", "."])
	assert_true(flag(w, "lg_dealt") and not flag(w, "lg_sold"))
	assert_true(pull(w, "storm_winch")["ok"])
	for id: String in PURSUERS + ["bask_chase", "betray_0"]:
		assert_true(who(w, id) == null, "%s: 쫓는 이가 없다" % id)
	assert_false(w["grid"].blocks_movement(Vector2i(53, 7)), "수문이 열렸다")
	var c := built("calledan", w["flags"], w["dialogue_tags"])
	talk(c, "lg_after", "", ["six2", "."])
	assert_true(has(c, "patched_cloak") and has(c, "gaolers_ring"))
	for id: String in SIX:
		assert_true(who(c, "lg_face_" + id) != null, "%s: 광장에 섰다" % id)
	for q: String in ["sq_gaolbreak", "sq_judge", "sq_last_sentence"]:
		assert_true(quest(c, q)["done"], q)
	var c2 := reload(c)
	assert_true(who(c2, "lg_face_miro") != null and flag(c2, "lg_home_six"))
	assert_true(quest(c2, "sq_gaolbreak")["done"])


## 어둠의 규칙: 등불 밑에 선 이는 들키고, 등을 끄면 같은 자리에서도 보이지 않는다
func test_dark_hides_and_lamps_betray() -> void:
	const Trespass := preload("res://scripts/rules/trespass.gd")
	var w := built(MAP)
	var g: Node = w["grid"]
	var p: Node = w["party"][0]
	g.move_creature(who(w, "yard_b"), Vector2i(20, 40))  # 들고 다니는 등이 섞이지 않게
	var guard := who(w, "yard_c")
	g.move_creature(guard, Vector2i(39, 28))
	guard.facing = Vector2i(0, 1)
	g.move_creature(p, Vector2i(39, 33))
	assert_true(int(g.light_at(Vector2i(39, 33))) > 0, "등불 밑")
	Trespass.check(w, p)  # 걸어 들어서며 이미 보였으면 그 경고가 남아 있다
	assert_true(bool(w.get("trespass", {}).get("gaol_yard", {}).get("warned", false)), "등불 밑에 서면 본다")
	pull(w, "snuff_lamp_yard_e")
	assert_eq(int(g.light_at(Vector2i(39, 33))), 0, "등을 끄면 어둠")
	for i in 4:
		assert_true(Trespass.check(w, p, true).is_empty(), "어둠 속은 못 본다")
	assert_eq(str(guard.team), "neutral")


## 큰 빗장: 문이 한꺼번에 열리지만 둘은 못 나온다 — 여섯은 될 수 없다
func test_riot_costs_two() -> void:
	var w := built(MAP)
	assert_true(bool(w["grid"].object_at(cell(w, "cell_havel"))["lock"]["locked"]))
	pull(w, "master_bar")
	assert_false(bool(w["grid"].object_at(cell(w, "cell_havel"))["lock"]["locked"]), "문이 열렸다")
	assert_true(who(w, "siena") == null and who(w, "pavel") == null and who(w, "havel") != null)
	assert_true(who(w, "riot_0") != null and str(who(w, "riot_0").team) == "enemy" and who(w, "block_a") == null)
	_free(w, ["havel", "miro", "dorna", "vera"])
	assert_true(flag(w, "lg_saved_3") and not flag(w, "lg_saved_6"))
	pull(w, "storm_winch")
	var c := built("calledan", w["flags"], w["dialogue_tags"])
	talk(c, "lg_after", "", ["."])
	assert_true(has(c, "gaolers_ring") and not has(c, "patched_cloak"))
	assert_true(who(c, "lg_face_siena") == null and who(c, "lg_face_havel") != null)


## 배수로: 수문을 올리면 쫓아온다. 네 라운드를 버티면 물러난다. 하벨과 타울이 함께 선다
func test_drain_holds_four_rounds_with_friends() -> void:
	var w := built(MAP, {"lg_free_havel": true, "lg_saved_1": true, "lg_taul_oath": true, "lg_met_taul": true})
	assert_true(who(w, "bask_chase") == null)
	pull(w, "storm_winch")
	for id: String in PURSUERS + ["bask_chase"]:
		assert_true(who(w, id) != null, id)
	for i in 4:
		w["grid"].move_creature(w["party"][i], Vector2i(51 + i, 20))
	w["turns"].start_combat("storm_drain", [], [])
	assert_eq(w["turns"].mode, "combat")
	for id: String in ["havel_wait", "taul_ally"]:
		assert_eq(str(who(w, id).team), "party", "%s: 함께 싸운다" % id)
	for n in 4:
		assert_true(w["turns"].in_combat, "%d라운드에는 아직 싸운다" % (n + 1))
		w["turns"]._end_round()
	assert_false(w["turns"].in_combat)
	assert_true(flag(w, "lg_held") and not flag(w, "lg_fled"))
	assert_true(who(w, "bask_chase") == null)


## 달아나기: 모두 수문 밖으로 나가면 싸움이 끝나고, 베라가 남는다
func test_running_leaves_vera() -> void:
	var w := built(MAP, {"lg_free_vera": true, "lg_free_havel": true, "lg_free_miro": true, "lg_saved_1": true, "lg_saved_3": true})
	pull(w, "storm_winch")
	for i in 4:
		w["grid"].move_creature(w["party"][i], Vector2i(51 + i, 20))
	w["turns"].start_combat("storm_drain", [], [])
	for i in 4:
		w["grid"].move_creature(w["party"][i], Vector2i(51 + i, 4))
	assert_false(w["turns"].in_combat, "모두 나가면 끝난다")
	assert_true(flag(w, "lg_fled") and not flag(w, "lg_held"))
	assert_true(who(w, "chase_0") == null)
	var c := built("calledan", w["flags"])
	talk(c, "lg_after", "", ["."])
	assert_true(flag(c, "lg_vera_stayed") and has(c, "gaolers_ring"))
	assert_true(who(c, "lg_face_vera") == null and who(c, "lg_face_havel") != null)
	assert_true(quest(c, "sq_gaolbreak")["done"])


## 밀고자를 모르고 풀면 앞이 막힌다. 형리를 그냥 풀면 뒤를 친다. 형리의 네 끝은 서로 다르다
func test_careless_mercy_bites() -> void:
	var w := built(MAP)
	_free(w, ["pavel"])
	talk(w, "lg_taul", "taul", ["why", "wild", "."])
	assert_true(who(w, "taul_wild") == null)
	pull(w, "storm_winch")
	assert_true(who(w, "betray_0") != null and who(w, "taul_wild") != null)
	assert_eq(str(who(w, "taul_wild").team), "enemy")
	assert_true(who(built("calledan", {"lg_home": true, "lg_free_pavel": true}), "lg_face_pavel") == null, "밀고자는 광장에 못 선다")
	var e := built(MAP)
	talk(e, "lg_taul", "taul", ["why", "want", "ended", "."])
	assert_true(has(e, "condemned_hood") and quest(e, "sq_last_sentence")["done"])
	var l := built(MAP)
	talk(l, "lg_taul", "taul", ["why", "left", "."])
	assert_false(has(l, "condemned_hood"))
	assert_true(flag(l, "lg_taul_wire") and who(l, "taul") != null)


## 판결의 세 끝: 완성(왕 앞의 말 14·인장이 있으면 12) / 판사를 데려감(12) / 팔아넘김(새 말 없음, 추격 없음)
func test_three_fates_of_the_verdict_reach_the_king() -> void:
	var w := built(MAP, {"lg_met_dorna": true})
	talk(w, "lg_roen", "roen", ["trial", "rest", "ask", "come", "."])
	assert_true(flag(w, "lg_judge_free") and has(w, "judges_gavel") and who(w, "roen") == null and who(w, "roen_wait") != null)
	var s := built(MAP, {}, {"lg_half": true})
	var gold := int(s["party"][0].inventory.get("gold", 0))
	talk(s, "lg_bask", "bask", ["terms", "sell", "."])
	assert_true(flag(s, "lg_sold") and int(s["party"][0].inventory.get("gold", 0)) == gold + 500)
	assert_true(quest(s, "sq_judge")["done"])
	talk(s, "lg_roen", "roen", ["sold2"])
	pull(s, "shackle_miro")
	s["flags"]["lg_drain_known"] = true
	pull(s, "storm_winch")
	assert_true(who(s, "chase_0") == null)
	assert_eq(_king({}), [], "판결문이 없으면 새 말도 없다")
	assert_eq(_king({"lg_verdict": true}), [14])
	assert_eq(_king({"lg_verdict": true, "lg_verdict_sealed": true}), [12])
	assert_eq(_king({"lg_judge_free": true, "lg_home": true}), [12])
	assert_eq(_king({"lg_verdict": true, "lg_sold": true}), [])
	assert_true(who(built("calledan", {"lg_home": true, "lg_judge_free": true}), "lg_face_roen") != null)


## 왕 앞(vesperon_last talk)에서 이 지역 깃발로 열리는 선택지의 난이도들. 원래 말은 그대로 있어야 한다.
func _king(flags: Dictionary) -> Array:
	var w := built("gnomon", flags)
	var d: RefCounted = Dialogue.start(w, "vesperon_last", w["party"][0], null)
	d.node_id = "talk"
	var out: Array = []
	var plain := 0
	for row: Dictionary in d.options():
		var o: Dictionary = d.node()["options"][row["index"]]
		if o.get("requires", []).any(func(t: String) -> bool: return t.trim_prefix("!").begins_with("lg_")):
			assert_eq([o["success"], o["fail"]], ["yield", "fight"])
			out.append(int(o["check"]["dc"]))
		else:
			plain += 1
	assert_true(plain >= 3, "원래 있던 말")
	return out


## 아홉 자물쇠: 아홉을 다 풀어야 열린다. 셋은 찾아온 열쇠가 있어야 하고, 숨은 문은 돌아서 들어간다
func test_nine_locks() -> void:
	var w := built(MAP)
	var door := cell(w, "vault_door")
	for f: Array in [[7, "lg_key_seven"], [8, "lg_wax_mold"], [9, "lg_taul_wire"]]:
		assert_true(Levers.why_not(w, cell(w, "nine_%d" % f[0]), w["party"][0]) != "너무 멀다", "열쇠 없이는 못 푼다")
		w["dialogue_tags"][f[1]] = true
		assert_eq(Levers.why_not(w, cell(w, "nine_%d" % f[0]), w["party"][0]), "너무 멀다")
	for n in range(1, 9):
		pull(w, "nine_%d" % n)
	assert_false(flag(w, "lg_vault_open"))
	pull(w, "nine_9")
	assert_true(flag(w, "lg_vault_open"))
	assert_false(bool(w["grid"].object_at(door)["lock"]["locked"]))
	assert_true(w["secrets"].any(func(s: Dictionary) -> bool: return str(s["id"]) == "vault_backdoor"))


## 옥 어디서도 긴 휴식을 못 한다
func test_no_camp_anywhere() -> void:
	var w := built(MAP)
	for s: Dictionary in RulesDB.get_entry("map", MAP)["spawns"]:
		assert_true(w["grid"].has_flag(Vector2i(int(s["cell"][0]), int(s["cell"][1])), "no_camp"), str(s["id"]))
