extends "res://tests/region_case.gd"
## 작은 퀘스트 둘째 묶음(2026-12-26): 할머니의 간장독 · 우는 우물 · 고양이 회의 · 별 줍는 사람 · 조용한 종

const Interact := preload("res://scripts/rules/interact.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Talk := preload("res://scripts/rules/talk_tokens.gd")


func _bag(w: Dictionary) -> Dictionary:
	return w["party"][0].inventory


func test_crock_walks_but_does_not_jump() -> void:
	var w := built("vartan_march")
	talk(w, "sq_denna", "denna", ["what", "ask"])
	var c: Node = w["party"][0]
	c.inventory["soy_crock"] = 1
	talk(w, "sq_denna", "denna", ["whole"])
	assert_true(flag(w, "cr_whole") and has(w, "soy_bottle"))
	assert_true(quest(w, "sq_soy_crock").get("done", false))
	# 뛰면 깨지고 한 국자가 남는다
	w = built("vartan_march", {"cr_asked": true})
	c = w["party"][0]
	c.inventory["soy_crock"] = 1
	var ex: Node = own(ExplorationScript.new())
	ex.setup(w, w["party"])
	var g: Node = w["grid"]
	var from: Vector2i = g.cell_of(c)
	var hopped := false
	for d: Vector2i in [Vector2i(2, 0), Vector2i(0, -2), Vector2i(-2, 0), Vector2i(2, -2)]:
		if not hopped and ex.jump(c, from + d):
			hopped = true
	assert_true(hopped, "뛸 자리가 있다")
	assert_false(c.inventory.has("soy_crock"))
	assert_eq(int(c.inventory.get("soy_dregs", 0)), 1)
	assert_true(c.inventory.size() > 0)
	c.inventory["plain_crock"] = 1
	talk(w, "sq_denna", "denna", ["honest", "seed"])
	assert_true(flag(w, "cr_seed") and not has(w, "soy_dregs") and not has(w, "plain_crock"))


func test_crock_swap_is_known_in_the_end() -> void:
	var w := built("vartan_march", {"cr_asked": true})
	_bag(w)["plain_crock"] = 1
	talk(w, "sq_denna", "denna", ["swap_ok"])
	assert_true(flag(w, "cr_lie"))
	talk(w, "sq_denna", "denna", ["late"])
	assert_true(flag(w, "cr_late"))
	assert_eq(Dialogue.start(w, "sq_denna", w["party"][0], who(w, "denna")).node_id, "after")


func test_well_boy_can_be_brought_to_the_grandmother() -> void:
	var w := built("vartan_march", {"cr_done": true, "cr_whole": true})
	talk(w, "sq_well", "", ["ask", "trust", "down", "out"])
	assert_true(flag(w, "wl_out") and not flag(w, "wl_done"))
	assert_true(who(w, "rowan_boy") != null)
	assert_eq(Rest.rest_dialogue(w) == "night_well", false, "데려온 뒤에는 노래가 멎지 않는다")
	talk(w, "sq_denna", "denna", ["boy"])
	assert_true(quest(w, "sq_weeping_well").get("done", false))
	var m := built("amber_fields", {"act2_started": true, "act1_refugees_saved": true, "wl_out": true, "wl_saved": true, "wl_done": true})
	assert_true(who(m, "lis_mill") != null)
	talk(m, "sq_rowan", "rowan_mill", ["both", "keep"])
	assert_true(has(m, "heavy_supply_pack"))


func test_well_goes_silent_after_a_long_rest() -> void:
	var w := built("vartan_march")
	talk(w, "sq_well", "", ["leave"])
	assert_true(flag(w, "wl_heard"))
	assert_eq(Rest.rest_dialogue(w), "night_well")
	talk(w, "night_well", "", ["up"])
	talk(w, "sq_well", "", ["empty", "tracks"])
	assert_true(flag(w, "wl_taken"))
	var m := built("amber_fields", {"act2_started": true, "act1_refugees_saved": true, "wl_gone": true, "wl_taken": true, "wl_done": true})
	assert_true(who(m, "lis_mill") == null, "누이는 돌아오지 못했다")
	assert_eq(Dialogue.start(m, "sq_rowan", m["party"][0], who(m, "rowan_mill")).node_id, "taken")
	assert_true(who(built("amber_fields", {"act2_started": true, "wl_gone": true}), "rowan_mill") == null, "행렬을 구하지 않았으면 아무도 없다")


func test_cats_with_and_without_beast_speech() -> void:
	var w := built("lent_market")
	w["party"][0].spells.append("speak_with_animals")
	talk(w, "sq_pepper", "cat_pepper", ["talk", "debt", "terms", "go"])
	assert_true(flag(w, "ct_truth"))
	_bag(w)["gold"] = 50
	var before := int(_bag(w)["gold"])
	talk(w, "sq_mila", "mila", ["caught", "buy"])
	assert_true(flag(w, "ct_paid"))
	assert_eq(int(_bag(w)["gold"]), before - 35)
	assert_eq(Dialogue.start(w, "sq_cat_dozy", w["party"][0], who(w, "cat_dozy")).node_id, "home")
	# 말을 몰라도: 여섯 마리와 친해지면 회의에 끼워 준다
	w = built("lent_market")
	talk(w, "sq_mila", "mila", ["ask"])
	for i: String in ["soot", "butter", "mittens", "patch", "dozy", "granny"]:
		assert_true(who(w, "cat_" + i) != null, i)
		_bag(w)["fish"] = 1
		talk(w, "sq_cat_" + i, "cat_" + i, ["fish"])
		assert_false(has(w, "fish"))
	talk(w, "sq_pepper", "cat_pepper", ["circle", "go"])
	talk(w, "sq_mila", "mila", ["caught", "sorry"])
	assert_true(flag(w, "ct_roofhome") and has(w, "boiled_eyestalks"))
	assert_true(quest(w, "sq_cat_council").get("done", false))


func test_five_rivets_and_the_one_that_came_out() -> void:
	var w := built("starwreck")
	var g: Node = w["grid"]
	var found := 0
	for c: Vector2i in g.objects:
		found += int(g.objects[c].get("loot", {}).get("star_rivet", 0))
	assert_eq(found, 5, "못은 꼭 다섯")
	talk(w, "sq_osk", "osk", ["what", "whyfor", "ask"])
	_bag(w)["star_rivet"] = 4
	assert_false(Talk.met(w, w["party"][0], "item:star_rivet*5"))
	_bag(w)["star_rivet"] = 5
	talk(w, "sq_osk", "osk", ["count", "proof"])
	assert_true(flag(w, "st_proof") and not has(w, "star_rivet") and has(w, "elixir_of_cloud_giant_strength"))
	w = built("starwreck", {"st_asked": true})
	_bag(w)["star_rivet"] = 5
	talk(w, "sq_osk", "osk", ["count", "keep"])
	talk(w, "sq_osk", "osk", ["count", "truth"])
	assert_true(flag(w, "st_truth"), "마음을 바꿔 돌려줄 수 있다")


func test_quiet_bells_by_ripples() -> void:
	var w := built("drowned_bells")
	talk(w, "sq_gren", "gren", ["what", "bowl"])
	var c: Node = w["party"][0]
	var ring := func(id: String) -> void:
		for cell: Vector2i in w["grid"].objects.keys():
			if str(w["grid"].object_at(cell).get("id", "")) == "supper_bell_" + id:
				w["grid"].move_creature(c, cell + Vector2i(0, 1))
				assert_true(Levers.pull(w, cell, c)["ok"], id)
	for i: String in ["a", "b", "c", "d"]:
		ring.call(i)
	assert_false(flag(w, "qb_right"), "왼쪽부터 치면 틀린다")
	for i: String in ["b", "d", "a", "c"]:
		ring.call(i)
	assert_true(flag(w, "qb_right"))
	talk(w, "sq_gren", "gren", ["told", "gift"])
	assert_true(has(w, "concussion_grenade"))


## 값을 부르는 선택지는 정말 값을 낸다(cost_gold는 가진 돈만 본다). 되살리기·다시 배우기는 창에서 낸다.
func test_every_price_is_paid() -> void:
	var pays := func(fx: Array) -> bool: return fx.any(func(e: Dictionary) -> bool: return str(e["type"]) == "gold" and int(e["add"]) < 0)
	for d: Dictionary in RulesDB.entries("dialogue"):
		var nodes := {}
		for n: Dictionary in d["nodes"]:
			nodes[str(n["id"])] = n
		for n: Dictionary in d["nodes"]:
			for o: Dictionary in n.get("options", []):
				if not o.has("cost_gold") or int(o["cost_gold"]) >= 100 and str(d["id"]) in ["calledan_inn_orel", "camp_keeper", "orel_house_shop", "ose_healer"]:
					continue
				var next: Dictionary = nodes.get(str(o.get("goto", o.get("success", ""))), {})
				assert_true(pays.call(o.get("effects", [])) or pays.call(next.get("effects", [])), "%s %s: 값 %d" % [d["id"], n["id"], o["cost_gold"]])
