extends "res://tests/test_case.gd"
## 성장 곡선(pacing.gd — 2026-12-24): 맵마다 경험치 배율, 처음 들어설 때 최소 레벨

const Pacing := preload("res://scripts/rules/pacing.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Levels := preload("res://scripts/rules/levels.gd")


func test_award_uses_map_rate_but_not_for_debug() -> void:
	var w := {"map_id": "vartan_march", "xp": 0}
	var rate := Pacing.rate(w)
	assert_true(rate > 1.0)
	Progression.award(w, 100, "대화")
	assert_eq(int(w["xp"]), roundi(100 * rate))
	Progression.award(w, 100, "debug")
	assert_eq(int(w["xp"]), roundi(100 * rate) + 100)
	var other := {"map_id": "test_arena", "xp": 0}
	Progression.award(other, 100, "대화")
	assert_eq(int(other["xp"]), 100, "표에 없는 맵은 그대로")


func test_arrival_fills_only_what_is_missing_once() -> void:
	var floor_xp := Levels.xp_for(int(RulesDB.get_entry("pacing", "calledan")["floor"]))
	var w := {"map_id": "calledan", "xp": 500, "visited_maps": {}}
	assert_eq(Pacing.arrive(w), floor_xp - 500)
	assert_eq(int(w["xp"]), floor_xp)
	assert_eq(int(w["pending_xp_note"]), floor_xp - 500)
	var again := {"map_id": "calledan", "xp": 500, "visited_maps": {"calledan": true}}
	assert_eq(Pacing.arrive(again), 0, "다시 들어설 때는 없다")
	var strong := {"map_id": "calledan", "xp": floor_xp + 10, "visited_maps": {}}
	assert_eq(Pacing.arrive(strong), 0, "이미 넘었으면 없다")


func test_curve_only_rises_and_covers_story_maps() -> void:
	var last := 0
	for id: String in ["tithe_cells", "fallen_watch", "ashbrook_vale", "ember_road", "vartan_march", "amber_fields", "house_of_evening", "old_observatory",
			"seventh_gate", "olune_sanctum", "amber_garden", "calledan", "gnomon"]:
		var p := RulesDB.get_entry("pacing", id)
		assert_true(not p.is_empty(), id)
		assert_true(int(p["level"]) >= last and int(p["floor"]) <= int(p["level"]), id)
		last = int(p["level"])
