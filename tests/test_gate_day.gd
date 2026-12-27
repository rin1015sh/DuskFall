extends "res://tests/test_case.gd"
## 문을 닫은 날(gate_day.gd) — 2026-12-27

const GateDay := preload("res://scripts/rules/gate_day.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func test_last_turn_is_never_yours() -> void:
	var g := GateDay.start("seventh_gate")
	assert_true(GateDay.pick(g, "mira") and GateDay.pick(g, "osk"))
	assert_eq(int(g["left"]), 2)
	assert_false(GateDay.pick(g, "ruo"), "두 턴 드는 사람은 이제 늦었다")
	assert_true(GateDay.pick(g, "teo"))
	assert_true(GateDay.closing(g))
	assert_false(GateDay.pick(g, "jon") or GateDay.pick(g, "child"))
	assert_eq(g["out"], ["mira", "osk", "teo"])


func test_running_to_the_child_costs_a_turn_and_saves_nobody() -> void:
	var g := GateDay.start("seventh_gate")
	assert_false(GateDay.can_try(g), "아직 보이지 않는다")
	GateDay.pick(g, "ruo")
	assert_true(GateDay.pick(g, "child"))
	assert_false(GateDay.pick(g, "child"), "한 번뿐")
	assert_eq([int(g["left"]), g["out"]], [3, ["ruo"]])
	var w := {"flags": {}, "party": []}
	GateDay.finish(w, g)
	assert_eq(w["flags"], {"gate_day_done": true, "gd_out_ruo": true, "gate_day_tried": true})


## 누구든 나가면 지금 어딘가에 서 있고, 남으면 광장에 굳어 있다 — 둘 다이거나 둘 다 아닌 사람은 없다
func test_everyone_is_either_out_or_still_there() -> void:
	var spawns := {}
	for m: Dictionary in RulesDB.entries_ro("map"):
		for sp: Dictionary in m.get("spawns", []):
			if str(sp["id"]).begins_with("gd_"):
				spawns[str(sp["id"]).trim_prefix("gd_")] = sp
	var gate := RulesDB.get_entry("map", "seventh_gate")
	for p: Dictionary in GateDay.entry("seventh_gate")["people"]:
		var id := str(p["id"])
		var fig: Dictionary = gate["figures"].filter(func(f: Dictionary) -> bool: return str(f["id"]) == "gd_still_" + id)[0]
		assert_true(spawns.has(id) and RulesDB.has_entry("dialogue", "gd_" + id), id)
		for out: bool in [true, false]:
			var w := {"flags": {"gate_day_done": true}}
			if out:
				w["flags"]["gd_out_" + id] = true
			assert_eq([Dialogue.requires_met(w, spawns[id]["when"]), Dialogue.requires_met(w, fig["when"])], [out, not out], id)
