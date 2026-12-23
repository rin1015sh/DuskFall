extends "res://tests/test_case.gd"
## 저녁의 집 본원(2026-12-19): 대화 조건부 시작 노드(starts), 맵 flag_effects break, 원장이 쉼터로 내려감·등불 깨기.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _build(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("house_of_evening", {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	return w


func _alive(w: Dictionary, id: String) -> bool:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id and not c.dead:
			return true
	return false


func test_break_flag_effect_runs_on_break_links() -> void:
	var w := make_world(["....."])
	w["grid"].light_sources.append({"id": "lamp", "cell": Vector2i(2, 0), "bright": 2, "dim": 2})
	w["surfaces"].world_ref = w
	w["grid"].place_object(Vector2i(2, 0), {"id": "lamp_obj", "hp": 10, "on_break": [{"light": "lamp", "do": "off"}, {"flag": "lamp_gone", "do": "on"}]})
	w["flags"] = {"smash": true}
	w["flag_effects"] = [{"flag": "smash", "effects": [{"type": "break", "object": "lamp_obj"}]}]
	assert_eq(Quests.apply_flags(w), 1)
	assert_true(w["grid"].object_at(Vector2i(2, 0)).is_empty(), "물체가 부서졌다")
	assert_true(bool(w["grid"].light_sources[0].get("off", false)), "부서짐 연결 — 불이 꺼진다")
	assert_true(w["flags"].has("lamp_gone"), "부서짐 연결 — 플래그")
	assert_eq(Quests.apply_flags(w), 0, "다시 불러도 같다(이미 없음)")


func test_dialogue_starts_pick_first_matching_node() -> void:
	var d := {"start": "greet", "starts": [{"requires": ["a|b"], "node": "after"}, {"requires": ["c"], "node": "below"}]}
	assert_eq(Dialogue.start_node({}, d), "greet")
	assert_eq(Dialogue.start_node({"flags": {"c": true}}, d), "below")
	assert_eq(Dialogue.start_node({"flags": {"b": true, "c": true}}, d), "after", "앞 항목이 먼저")
	assert_eq(Dialogue.start_node({}, {"start": "x"}), "x", "starts 없으면 start")


## 정문(2026-12-23 사용자 결정): 문 양옆은 담 — 잠긴 문을 돌아 들어갈 수 없다
func test_main_gate_has_no_gap() -> void:
	var w := _build()
	for x: int in [79, 80, 81, 83, 84]:
		assert_true(w["grid"].has_flag(Vector2i(x, 118), "wall"), "정문 옆 (%d, 118)" % x)
	assert_eq(Quests.object_cell(w, "main_gate"), Vector2i(82, 118), "문은 가운데")


func test_abbess_starts_in_office_then_below() -> void:
	var w := _build()
	assert_true(_alive(w, "serei"), "원장실의 세레이")
	assert_false(_alive(w, "serei_below"), "쉼터에는 아직 없다")
	var d := RulesDB.get_entry("dialogue", "abbess_serei")
	assert_eq(Dialogue.start_node(w, d), "greet")
	w["flags"]["serei_went_down"] = true
	Quests.apply_flags(w)
	assert_false(_alive(w, "serei"), "원장실에서 사라짐")
	assert_true(_alive(w, "serei_below"), "쉼터 등불 아래")
	assert_eq(Dialogue.start_node(w, d), "shelter", "다음 대화는 쉼터에서")
	w["flags"]["house_protected"] = true
	assert_eq(Dialogue.start_node(w, d), "after", "결정 뒤")


func test_breaking_evening_lamp_removes_shadows_out_of_combat() -> void:
	var w := _build()
	assert_true(_alive(w, "long_shadow_0"))
	var cell: Variant = Quests.object_cell(w, "evening_lamp")
	assert_true(cell != null, "등불 물체")
	w["surfaces"].break_object(cell)
	assert_true(w["flags"].has("evening_lamp_broken"), "깨면 플래그(부서짐 연결)")
	Quests.apply_flags(w)
	for i in 3:
		assert_false(_alive(w, "long_shadow_%d" % i), "그림자 사라짐")
	for ls: Dictionary in w["grid"].light_sources:
		if str(ls["id"]) == "evening_lamp":
			assert_true(bool(ls.get("off", false)), "등불 빛 꺼짐")


func test_dialogue_lamp_choice_breaks_lamp_object() -> void:
	var w := _build({"serei_went_down": true})
	w["flags"]["evening_lamp_broken"] = true  # freed_fight 노드의 set_flag
	Quests.apply_flags(w)
	assert_eq(Quests.object_cell(w, "evening_lamp"), null, "flag_effects break — 등불 물체가 부서진다")
	assert_false(_alive(w, "long_shadow_1"))


func test_iren_variants() -> void:
	var w := _build()
	assert_true(_alive(w, "iren_guard"), "데려오지도 물러나게 하지도 않았으면 계단 아래를 지킨다")
	assert_false(_alive(w, "iren"))
	var w2 := _build({"iren_withdrew": true})
	assert_false(_alive(w2, "iren_guard"))
	assert_true(_alive(w2, "iren"), "물러났으면 첫 줄 앞 NPC")


func test_older_rows_are_more_translucent() -> void:
	var m := RulesDB.get_entry("map", "house_of_evening")
	var a1 := 0.0
	var n1 := 0
	var solid := 0
	for p: Dictionary in m["art"]["props"]:
		if String(p["id"]).begins_with("statue") and int(p["at"][1]) <= 23 and int(p["at"][0]) <= 75:
			a1 += float(p.get("alpha", 1.0))
			n1 += 1
		if String(p["id"]).begins_with("statue") and int(p["at"][1]) >= 39 and int(p["at"][0]) >= 89 and not p.has("alpha"):
			solid += 1
	assert_true(n1 > 10, "첫 줄(북서 홀) 사람들")
	assert_true(a1 / n1 < 0.6, "첫 줄은 많이 비친다")
	assert_true(solid > 10, "여섯째 줄(올해)은 비치지 않는다")
