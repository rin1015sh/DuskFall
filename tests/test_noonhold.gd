extends "res://tests/region_case.gd"
## 한낮 수도원(월드 확장 R6, 2026-12-24): 싸우지 않고 끝까지, 욜·와이번·두 원장의 갈래, 일곱 거울 차례, 미끼 바위, 2막의 유니, 저장.

const MAP := "noonhold"
const DAY := ["mirror_rooster", "mirror_dew", "mirror_plough", "mirror_well", "mirror_roof", "mirror_shade", "mirror_bell"]


func _locked(w: Dictionary, id: String) -> bool:
	return bool(w["grid"].object_at(cell(w, id))["lock"]["locked"])


## 도면 안 물체는 지은 뒤에야 자리가 정해진다 — 판에서 찾는다
func cell(w: Dictionary, id: String) -> Vector2i:
	for c: Vector2i in w["grid"].objects:
		if str(w["grid"].objects[c].get("id", "")) == id:
			return c
	return super(w, id)


## 표식을 보이고 들어가 → 명부·재로 수사들을 깨우고 → 유니·욜을 내보내고 → 에드빈을 풀고 → 하룬을 멈추고 → 거울을 덮는다
func test_quiet_road_to_the_end() -> void:
	var w := built(MAP)
	talk(w, "nh_hesta", "hesta", ["mark", "bye"])
	assert_false(quest(w, "sq_pilgrims").is_empty())
	talk(w, "nh_gav", "gav", ["mark", "."])
	assert_true(flag(w, "nh_admitted") and flag(w, "nh_gate_open"))
	assert_true(_locked(w, "penance_door") and _locked(w, "edwin_door"))
	w["dialogue_tags"]["nh_register"] = true
	w["dialogue_tags"]["nh_ash_seen"] = true
	talk(w, "nh_monk", "nave_monk_0", ["told", "."])
	assert_false(_locked(w, "penance_door"), "수사들이 참회방을 연다")
	assert_false(_locked(w, "edwin_door"), "옛 원장의 방도 연다")
	assert_true(who(w, "abbot_guard_0") == null and who(w, "dorm_monk") == null, "호위가 창을 내려놓았다")
	talk(w, "nh_yuni", "yuni_cell", ["noon", "free", "."])
	assert_true(flag(w, "nh_brand_truth"))
	assert_true(who(w, "yuni_cell") == null and who(w, "yuni_eaves") != null)
	talk(w, "nh_yol", "yol_cell", ["hesta", "."])
	talk(w, "nh_hesta", "hesta", ["."])
	assert_true(quest(w, "sq_pilgrims")["done"] and has(w, "thousand_step_sandals"))
	talk(w, "nh_edwin", "edwin", ["harun", "free", "."])
	assert_true(who(w, "edwin_noon") == null, "하룬이 있는 동안에는 올라오지 않는다")
	talk(w, "nh_harun", "abbot_harun", ["count", "supper", "yield", "."])
	assert_true(who(w, "abbot_harun") == null)
	assert_false(quest(w, "sq_two_abbots")["done"], "거울이 남았다")
	talk(w, "nh_edwin_noon", "edwin_noon", ["cover", "."])
	assert_true(quest(w, "sq_two_abbots")["done"] and has(w, "supper_mace"))
	var w2 := reload(w)
	assert_true(flag(w2, "nh_mirrors_dark") and quest(w2, "sq_two_abbots")["done"])
	assert_true(who(w2, "edwin_court") != null and who(w2, "abbot_harun") == null and who(w2, "gav") == null)
	assert_true(who(w2, "dusk_monk_0") != null, "저녁을 보러 나왔다")
	assert_false(_locked(w2, "penance_door"), "불러와도 문은 열린 채")


## 두 원장의 끝 셋: 보상과 뜰·처마의 모습이 다르다
func test_three_fates_of_the_mirror() -> void:
	var base := {"nh_edwin_free": true, "nh_harun_down": true}
	for f: Array in [["cover", "supper_mace", true], ["smash", "shard_of_noon", false]]:
		var w := built(MAP, base)
		talk(w, "nh_edwin_noon", "edwin_noon", [f[0], "."])
		assert_true(has(w, f[1]), str(f))
		assert_eq(who(w, "nave_monk_0") != null, f[2], "%s: 본당의 수사" % f[0])
		assert_true(who(w, "nona") != null)
	var k := built(MAP, {"nh_yol_met": true})
	talk(k, "nh_harun", "abbot_harun", ["deal_yol", "."])
	assert_true(has(k, "abbots_sun_gloves") and quest(k, "sq_two_abbots")["done"])
	assert_true(who(k, "nona") == null and who(k, "gert") == null, "샘이 말라 처마가 비었다")
	assert_true(who(k, "yol_cell") == null and who(k, "hesta") != null, "헤스타는 아직 기다린다")


## 욜이 타 버린 뒤: 사실을 말하거나, 거짓말이 통하거나, 들킨다
func test_what_hesta_is_told() -> void:
	for f: Array in [[["truth", "."], "nh_hesta_truth", true], [["lie", "."], "nh_hesta_lie", false], [["seen", "truth", "."], "nh_hesta_truth", true]]:
		var w := built(MAP, {"nh_hesta_met": true, "nh_yol_burned": true, "nh_mirrors_bright": true, "nh_harun_kept": true})
		talk(w, "nh_hesta", "hesta", f[0])
		assert_true(flag(w, f[1]) and quest(w, "sq_pilgrims")["done"], str(f))
		assert_eq(who(w, "hesta") != null, f[2])


## 정문 넷: 표식·설득·신발 이야기·싸움
func test_ways_past_the_gate() -> void:
	for path: Array in [["mark", "."], ["pass", "."], ["shoes", "pass", "."]]:
		var w := built(MAP, {}, {"nh_shoes_stair": true})
		talk(w, "nh_gav", "gav", path)
		assert_true(flag(w, "nh_gate_open"), str(path))
	var f := built(MAP)
	talk(f, "nh_gav", "gav", ["fight"])
	assert_eq(str(who(f, "gav").team), "enemy")
	assert_eq(str(who(f, "gate_warden_0").team), "enemy")
	assert_eq(str(who(f, "nave_monk_0").team), "neutral", "본당 수사는 싸우지 않는다")


## 와이번: 알을 돌려주면 떠나고, 미끼를 놓으면 미끼 터로 내려온다
func test_wyvern_leaves_or_is_lured() -> void:
	var w := built(MAP, {}, {"nh_egg_stolen": true})
	talk(w, "nh_gert", "gert", ["before", "egg", "bye"])
	assert_true(pull(w, "egg_cradle")["ok"])
	talk(w, "nh_wyvern", "wyvern_mother", ["calm", "."])
	assert_true(who(w, "wyvern_mother") == null and has(w, "wing_charm"))
	assert_true(quest(w, "sq_wyvern")["done"])
	talk(w, "nh_gert", "gert", ["."])
	assert_true(flag(w, "nh_gert_paid"))
	var b := built(MAP)
	assert_false(Levers.why_not(b, cell(b, "bait_stake"), b["party"][0]) == "", "방법을 들어야 놓는다")
	talk(b, "nh_gert", "gert", ["how", "bye"])
	assert_true(pull(b, "bait_stake")["ok"])
	assert_true(who(b, "wyvern_mother") == null and who(b, "wyvern_baited") != null)
	assert_true(who(reload(b), "wyvern_baited") != null)
	var mother := who(b, "wyvern_baited")
	var hp: int = mother.hp
	preload("res://scripts/rules/contraptions.gd").roll(b, "bait_boulder_b")
	assert_true(mother.hp < hp, "괴어 둔 바위가 어미 위로 구른다")
	b["flags"]["nh_wyvern_slain"] = true
	Quests.apply_flags(b)
	assert_true(quest(b, "sq_wyvern")["done"])
	talk(b, "nh_gert", "gert", ["."])
	assert_true(has(b, "blue_scale_cloak"))


## 일곱 거울: 하루의 차례대로. 틀리면 뜰에 불이 붙고 처음부터
func test_seven_mirrors_follow_the_day() -> void:
	var w := built(MAP)
	assert_true(_locked(w, "noon_vault_door"))
	pull(w, "mirror_rooster")
	pull(w, "mirror_bell")
	assert_eq(w["grid"].surface_id(Vector2i(40, 39)), "fire")
	assert_false(flag(w, "nh_mirrors_aligned"))
	for id: String in DAY:
		pull(w, id)
	assert_true(flag(w, "nh_mirrors_aligned"))
	assert_false(_locked(w, "noon_vault_door"))
	assert_false(_locked(reload(w), "noon_vault_door"))


## 정오의 방 거울 둘을 돌리면 철퇴와 달군 빛의 광휘 주사위가 하나씩 준다. 재 창고의 거울은 재를 가라앉힌다
func test_mirrors_change_the_fights() -> void:
	var w := built(MAP)
	var ray := func() -> String: return JSON.stringify(who(w, "abbot_harun").get_meta("monster")["actions"].filter(func(a: Dictionary) -> bool: return a["id"] in ["noon_mace", "noon_brand"]))
	var before: String = ray.call()
	Levers.pull(w, cell(w, "noon_glass_a"))
	var once: String = ray.call()
	assert_true(before != once, "첫 거울")
	Levers.pull(w, cell(w, "noon_glass_b"))
	assert_true(once != ray.call(), "둘째 거울")
	var line: Dictionary = who(w, "abbot_harun").get_meta("monster")["actions"].filter(func(a: Dictionary) -> bool: return a["id"] == "noon_ray")[0]
	assert_eq(str(line["fail"][0]["dice"]), "2d6", "거울 둘에 직선 빛줄기도 4d6 → 2d6")
	assert_eq(str(line["success"][0]["dice"]), "2d6")
	assert_eq(str(who(built(MAP), "abbot_harun").get_meta("monster")["actions"].filter(func(a: Dictionary) -> bool: return a["id"] == "noon_ray")[0]["fail"][0]["dice"]), "4d6", "원본은 그대로")
	var ash := func() -> int: return range(4).filter(func(i: int) -> bool: return who(w, "cellar_ash_%d" % i) != null).size()
	assert_eq(ash.call(), 4)
	Levers.pull(w, cell(w, "cellar_mirror"))
	assert_true(ash.call() < 4)


## 하룬과 손잡으면 처마의 두 사람이 떠나고, 뒤에 거울이 꺼지거나 깨지면 돌아온다
func test_the_eaves_folk_come_back() -> void:
	var there := func(w: Dictionary) -> int: return ["nona", "gert", "nona_back", "gert_back"].filter(func(i: String) -> bool: return who(w, i) != null).size()
	assert_eq(there.call(built(MAP)), 2)
	var w := built(MAP, {"nh_harun_kept": true, "nh_mirrors_bright": true})
	assert_eq(there.call(w), 0, "늘 낮인 곳에서는 장사를 접는다")
	for f: String in ["nh_mirrors_dark", "nh_mirror_broken"]:
		w = built(MAP, {"nh_harun_kept": true, "nh_mirrors_bright": true, f: true})
		assert_eq(there.call(w), 2, f)
		assert_eq(there.call(reload(w)), 2, "불러와도 그대로")
	assert_eq(there.call(built(MAP, {"nh_mirrors_dark": true})), 2, "손잡은 적이 없으면 겹쳐 나오지 않는다")


## 2막: 풀어 준 유니만 물방앗간에 있다
func test_yuni_heals_at_the_mill() -> void:
	assert_true(who(built("amber_fields"), "yuni_mill") == null)
	var w := built("amber_fields", {"nh_yuni_free": true})
	talk(w, "nh_yuni_mill", "yuni_mill", ["salve", "."])
	assert_true(has(w, "noon_salve") and flag(w, "nh_yuni_mill_gift"))
