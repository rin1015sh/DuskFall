extends "res://tests/test_case.gd"
## BG3 감사 P3 세부(2026-12-11): 담그기 거리, 벽 너머 던지기, 두루마리 비용, 경험치 상한.

const Combat := preload("res://scripts/rules/combat.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Levels := preload("res://scripts/rules/levels.gd")


func test_dip_available_within_two_tiles() -> void:
	var w := make_world(["......"])
	var c := make_creature({"team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	w["surfaces"].place_surface([Vector2i(2, 0)], "fire")
	c.reset_turn()
	assert_eq(Actions.unavailable(w, c, "dip"), "", "2칸(3m) 안 표면이면 담그기 단추가 켜진다(실행과 같게)")
	assert_true(Combat.dip(w, c)["ok"])


func test_throw_object_needs_line_of_sight() -> void:
	var w := make_world(["..#..."])
	var c := make_creature({"team": "party", "abilities": {"str": 16}})
	var e := make_creature({"team": "enemy", "hp_max": 20})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(4, 0))
	c.reset_turn()
	var r := Combat.throw_object(w, c, e, 2.0)
	assert_false(r["ok"], "벽 너머로는 못 던진다")
	assert_eq(int(c.turn["action"]), 1, "비용을 쓰지 않는다")


func test_scroll_of_bonus_spell_costs_action() -> void:
	var w := make_world(["......"])
	var r := Builder.build(legacy_spec("fighter", 3))
	var f: Node = own(r["creature"])
	w["grid"].place(f, Vector2i(0, 0))
	w["party"] = [f]
	f.inventory["spell_scroll_healing_word"] = 1
	f.reset_turn()
	if RulesDB.get_entry("item", "spell_scroll_healing_word").is_empty():
		return  # 데이터에 없으면 건너뜀
	var res := Actions.read_scroll(w, f, "spell_scroll_healing_word", Vector2i(0, 0))
	assert_true(res.get("ok", false), str(res))
	assert_eq(int(f.turn["action"]), 0, "두루마리는 행동(룰북 3단계)")
	assert_eq(int(f.turn["bonus"]), 1, "보너스 행동은 남는다")


func test_xp_stops_at_level_cap() -> void:
	var w := {"xp": 0}
	var top := Levels.xp_for(Levels.level_cap())
	Progression.award(w, top + 5000, "시험")
	assert_eq(int(w["xp"]), top, "상한 레벨 경험치에서 멈춘다")
