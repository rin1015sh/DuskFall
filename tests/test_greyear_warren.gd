extends "res://tests/region_case.gd"
## 회색귀 옛 굴(월드 확장 R2, 2026-12-24): 1막 결과 셋(정착·쫓음·팔림), 지름길, 새끼 옮기기, 어미버섯의 세 끝, 하수로 지도, 저장.

const MAP := "greyear_warren"


func _cut_roots(w: Dictionary) -> void:
	for id: String in ["root_knot_a", "root_knot_b", "root_knot_c"]:
		assert_true(pull(w, id)["ok"])
	assert_true(flag(w, "gw_roots_cut"))


## 정착: 그루샥이 바위를 밀고, 우물방에서 말을 전하고, 새끼들을 업고, 하수로 지도를 준다. 어미버섯은 달래서 재운다
func test_settled_greyears_come_home() -> void:
	var w := built(MAP, {"goblins_resettled": true})
	var rock := cell(w, "shortcut_boulder")
	assert_true(w["grid"].blocks_movement(rock))
	talk(w, "gw_grushak", "grushak", ["home", "way", "."])
	assert_false(w["grid"].blocks_movement(rock), "지름길이 열린다")
	assert_true(who(w, "grushak") == null and who(w, "grushak_well") != null)
	assert_true(who(w, "shade_0") == null, "망령은 없다")
	talk(w, "gw_grushak_well", "grushak_well", ["words", "map", "greet2", "."])
	assert_true(flag(w, "greyear_tunnel_map") and quest(w, "sq_greyear_warren")["done"])
	_cut_roots(w)
	talk(w, "gw_grushak_well", "grushak_well", ["carry", "moved", "."])
	assert_true(flag(w, "gw_kids_moved") and has(w, "grushaks_grip"))
	assert_true(who(w, "pib") == null and who(w, "pib_well") != null)
	talk(w, "gw_mother", "mother_cap", ["gone", "sleep", "."])
	assert_true(who(w, "mother_cap") == null and has(w, "spore_staff"))
	assert_true(quest(w, "sq_mother_cap")["done"])
	var w2 := reload(w)
	assert_true(who(w2, "mother_cap") == null and who(w2, "pib_well") != null, "불러와도 그대로")
	assert_false(w2["grid"].blocks_movement(rock))


func test_driven_out_greyears_haunt_the_terraces() -> void:
	for f: String in ["goblins_slain", "goblins_scattered"]:
		var w := built(MAP, {f: true})
		assert_true(who(w, "shade_0") != null and who(w, "grushak") == null, f)
	assert_true(who(built(MAP, {"goblins_sold": true}), "shade_0") == null)


## 그루샥 없이도: 지렛대, 핍과 함께 옮기기, 벽의 물길 그림
func test_without_grushak_every_door_still_opens() -> void:
	var w := built(MAP, {"goblins_sold": true})
	assert_true(pull(w, "shortcut_lever")["ok"])
	assert_false(w["grid"].blocks_movement(cell(w, "shortcut_boulder")))
	_cut_roots(w)
	talk(w, "gw_pib", "pib", ["carry", "."])
	assert_true(flag(w, "gw_kids_moved"))
	w["dialogue_tags"]["greyear_tunnel_map"] = true
	var road: Array = RulesDB.get_entry("map", "calledan")["transitions"].filter(func(t: Dictionary) -> bool: return str(t["to"]) == "gnomon" and "greyear_tunnel_map|sewer_way_found" in t.get("when", []))
	assert_true(road.size() > 0 and Dialogue.requires_met(w, road[0]["when"]), "3막 하수로가 열린다")


func test_mother_cap_ends_three_ways() -> void:
	var spare := built(MAP)
	talk(spare, "gw_mother", "mother_cap", ["why", "spare", "."])
	assert_true(has(spare, "dreaming_cap") and who(spare, "mother_cap") != null, "살아서 지킨다")
	assert_true(str(who(spare, "mother_cap").team) != "enemy")
	var three := built(MAP)
	talk(three, "gw_pib", "pib", ["mama", "gone", "."])
	talk(three, "gw_mother", "mother_cap", ["why", "three", "sleep", "."])
	assert_true(has(three, "spore_staff"))
	var burn := built(MAP)
	talk(burn, "gw_mother", "mother_cap", ["fight"])
	assert_eq(str(who(burn, "mother_cap").team), "enemy")
	burn["flags"]["gw_mother_burned"] = true
	var texts: Array = quest(burn, "sq_mother_cap")["steps"].map(func(s: Dictionary) -> String: return str(s["id"]))
	assert_true("burned_lost" in texts and not "burned_safe" in texts, "새끼들을 두고 태우면 닳는다")
