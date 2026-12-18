extends "res://tests/test_case.gd"
## 바르탄 영지 장치(2026-12-18): 무단 침입·빛에 묶임·장치 광원 연결·조사 조건·스폰 이름.

const Trespass := preload("res://scripts/rules/trespass.gd")
const Devices := preload("res://scripts/rules/devices.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")


func _manor() -> Dictionary:
	var w := make_world([".....", ".....", ".....", ".....", "....."])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.set_base_light(c, GridWorldScript.Light.BRIGHT)
		if c.y >= 2:
			g.add_zone(c, "manor")
	var guard := make_creature({"team": "neutral"})
	guard.faction = "vartan"
	guard.facing = Vector2i(0, 1)
	g.place(guard, Vector2i(2, 0))
	var hero := make_creature({"team": "party"})
	hero.name = "hero"
	g.place(hero, Vector2i(2, 3))
	w["party"] = [hero]
	w["private_zones"] = [{"zone": "manor", "faction": "vartan", "allow": ["leonic_in_party"]}]
	w["guard"] = guard
	w["hero"] = hero
	return w


func test_trespass_warn_then_hostile() -> void:
	var w := _manor()
	var r := Trespass.check(w, w["hero"])
	assert_true(r.has("warned"), "처음 보이면 경고")
	assert_eq(w["guard"].team, "neutral", "경고만으로는 적대가 아니다")
	assert_true(Trespass.check(w, w["hero"], true).is_empty(), "유예 1틱 남음")
	r = Trespass.check(w, w["hero"], true)
	assert_true(r.has("hostile"), "유예가 끝나도 보이면 적대")
	assert_eq(w["guard"].team, "enemy")


func test_trespass_outside_zone_or_allowed() -> void:
	var w := _manor()
	w["grid"].move_creature(w["hero"], Vector2i(2, 1))
	assert_true(Trespass.check(w, w["hero"]).is_empty(), "구역 밖은 침입이 아니다")
	w["grid"].move_creature(w["hero"], Vector2i(2, 3))
	w["flags"] = {"leonic_in_party": true}
	assert_true(Trespass.check(w, w["hero"]).is_empty(), "허락 조건이 맞으면 침입이 아니다")


func test_trespass_unseen_behind_back() -> void:
	var w := _manor()
	w["guard"].facing = Vector2i(0, -1)
	assert_true(Trespass.check(w, w["hero"]).is_empty(), "등 뒤는 못 본다")


func test_light_bound_frozen_in_bright() -> void:
	var w := make_world(["....."])
	own(TurnManagerScript.new().setup(w))
	var g: Node = w["grid"]
	var m: Node = own(MonsterFactory.spawn("amber_wraith"))
	g.place(m, Vector2i(1, 0))
	assert_true(m.has_cap("light_bound"))
	g.set_base_light(Vector2i(1, 0), GridWorldScript.Light.BRIGHT)
	w["turns"].begin_turn(m)
	assert_eq(int(m.turn["action"]), 0, "밝으면 행동 없음")
	assert_eq(int(m.turn["movement"]), 0, "밝으면 이동 없음")
	g.set_base_light(Vector2i(1, 0), GridWorldScript.Light.DIM)
	w["turns"].begin_turn(m)
	assert_eq(int(m.turn["action"]), 1, "어스름이면 평소대로")


func test_device_light_link_toggles_source() -> void:
	var w := make_world(["....."])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.set_base_light(c, GridWorldScript.Light.DARK)
	g.light_sources.append({"id": "lamp", "cell": Vector2i(0, 0), "bright": 2, "dim": 0, "off": true})
	assert_eq(g.light_at(Vector2i(1, 0)), GridWorldScript.Light.DARK, "꺼진 광원은 비추지 않는다")
	Devices.apply_link(w, {"light": "lamp"}, true)
	assert_eq(g.light_at(Vector2i(1, 0)), GridWorldScript.Light.BRIGHT, "장치로 켜면 밝다")
	Devices.apply_link(w, {"light": "lamp"}, false)
	assert_eq(g.light_at(Vector2i(1, 0)), GridWorldScript.Light.DARK)


func test_examine_requires() -> void:
	var w := make_world(["..."])
	var c := make_creature({"team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	var ex := {"dc": 5, "requires": ["leonic_in_party"], "success": {"unlock": ["ledger"]}}
	assert_false(Interact.examine_open(w, ex), "조건이 안 맞으면 살펴볼 수 없다")
	assert_false(Interact.examine(w, c, ex).get("ok", true))
	w["flags"] = {"leonic_in_party": true}
	assert_true(Interact.examine_open(w, ex))
