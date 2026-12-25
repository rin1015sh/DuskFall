extends "res://tests/test_case.gd"
## 일곱째 관문(2026-12-23 — 황혼낙하 2막 [2-11]~[2-13]): 굳은 사람 칸·새벽 조각 소모·닻을 끊으면 깨어나는 마을·떠난 토르방·사이라의 고백·등잔과 덧문의 빛.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const Shadow := preload("res://scripts/rules/shadow.gd")
const Figures := preload("res://scripts/rules/figures.gd")
const RINE := Vector2i(40, 59)
const ACT2 := {"act2_started": true}


func _built(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("seventh_gate", {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = [_by_id(w, "fighter")]
	Quests.apply_flags(w)
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _with(who: Array, flags: Dictionary = {}) -> Dictionary:
	var w := _built(flags)
	for k in who.size():
		var i := make_creature({"team": "party"})
		i.name = who[k]
		w["grid"].place(i, Vector2i(39 + k, 6))
		w["party"].append(i)
	return w


func _cell_in(w: Dictionary, zone: String) -> Vector2i:
	for c: Vector2i in w["grid"].all_cells():
		if zone in w["grid"].zones(c) and not w["grid"].blocks_movement(c) and w["grid"].creature_at(c) == null:
			return c
	return Vector2i(-1, -1)


## 바깥에 서 있다가 구역에 들어선다 → 열린 대화 id
func _enter(w: Dictionary, zone: String) -> String:
	w.erase("pending_dialogue")
	w["zone_talk_inside"] = {}
	var hero: Node = w["party"][0]
	var c := _cell_in(w, zone)
	w["grid"].move_creature(hero, c)
	ZoneTalk.on_party_enter(w, hero, c)
	return str(w.get("pending_dialogue", {}).get("id", ""))


func _pick(d: RefCounted, target: String) -> void:
	for o: Dictionary in d.options():
		if str(d.node()["options"][o["index"]].get("goto", "")) == target:
			d.choose(o["index"])
			return
	assert_true(false, "선택지 없음: " + target)


func test_frozen_people_are_not_creatures() -> void:
	var w := _built()
	var g: Node = w["grid"]
	assert_true(g.blocks_movement(RINE), "굳은 리네가 칸을 막는다")
	assert_true(g.creature_at(RINE) == null, "때리거나 대상으로 삼을 수 없다")
	w["flags"]["torvan_daughter_woken"] = true
	Quests.apply_flags(w)
	assert_false(g.blocks_movement(RINE), "깨어나면 자리가 빈다")
	var fresh: Dictionary = WorldBuilder.build("seventh_gate", {})
	for n: Node in fresh["nodes"]:
		own(n)
	assert_true(fresh["world"]["grid"].blocks_movement(RINE), "맵을 처음 지을 때부터")


func test_dawn_shard_is_spent_on_rine() -> void:
	var w := _with(["torvan"], {"act2_started": true, "has_dawn_shard": true})
	var hero: Node = w["party"][0]
	hero.inventory["dawn_shard"] = 1
	assert_eq(_enter(w, "square"), "torvan_rine")
	var d: RefCounted = Dialogue.start(w, "torvan_rine", hero, _by_id(w, "torvan"))
	_pick(d, "shard")
	assert_eq(int(hero.inventory.get("dawn_shard", 0)), 0, "조각은 사라진다")
	_pick(d, "woken")
	assert_true(w["flags"].has("torvan_daughter_woken"))
	assert_eq(_enter(w, "square"), "", "다시 열리지 않는다")


func test_take_item_reaches_the_stash() -> void:
	var w := _with([], {"has_dawn_shard": true})
	w["stash"] = {"dawn_shard": 1}
	var d: RefCounted = Dialogue.start(w, "torvan_rine", w["party"][0], null)
	_pick(d, "shard")
	assert_eq(int(w["stash"].get("dawn_shard", 0)), 0, "보관함에 두었어도")


func test_waiting_then_cutting_wakes_her_anyway() -> void:
	var w := _with(["torvan"], ACT2)
	assert_eq(_enter(w, "square"), "torvan_rine")
	_pick(Dialogue.start(w, "torvan_rine", w["party"][0], null), "left")
	assert_eq(_enter(w, "square"), "", "기다리기로 했다")
	w["flags"]["seventh_anchor_cut"] = true
	Quests.apply_flags(w)
	assert_eq(_enter(w, "tower_foot"), "sky_sinks", "탑을 내려올 때")
	assert_eq(_enter(w, "square"), "torvan_rine", "닻을 끊었으면 한 번 더")
	var d: RefCounted = Dialogue.start(w, "torvan_rine", w["party"][0], null)
	assert_eq(d.node_id, "greet_cut")
	_pick(d, "woken")
	assert_eq(_enter(w, "square"), "")


func test_cutting_wakes_the_village() -> void:
	var w := _built()
	assert_true(_by_id(w, "kas") != null and _by_id(w, "square_wraith_0") != null and _by_id(w, "awake_0") == null)
	var kas := _by_id(w, "kas")
	assert_eq(kas.team, "neutral")
	assert_true("anchor_top" in w["grid"].zones(w["grid"].cell_of(kas)))
	_pick(Dialogue.start(w, "seventh_anchor", w["party"][0], kas), "cut")
	assert_true(_by_id(w, "kas") == null and _by_id(w, "square_wraith_0") == null, "카스는 눈을 감고 망령은 사람으로 돌아온다")
	assert_true(_by_id(w, "awake_0") != null)
	var shown: Array = Figures.list(w).filter(func(f: Dictionary) -> bool: return Figures.present(w, f)).map(func(f: Dictionary) -> String: return f["id"])
	assert_true("kas_rest" in shown and "sleeper_0" in shown and "rine_awake" in shown and not "kas_beam" in shown and not "rine" in shown)


func test_torvan_who_left_waits_here() -> void:
	assert_true(_by_id(_built(), "torvan_waiting") == null)
	var w := _built({"torvan_left": true, "has_dawn_shard": true})
	assert_true(_by_id(w, "torvan_waiting") != null)
	w["party"][0].inventory["dawn_shard"] = 1
	var d: RefCounted = Dialogue.start(w, "torvan_rine_alone", w["party"][0], _by_id(w, "torvan_waiting"))
	_pick(d, "shard")
	_pick(d, "woken")
	assert_true(_by_id(w, "torvan_waiting") == null, "리네를 데리고 떠난다")


func test_sayra_speaks_before_or_after() -> void:
	var w := _with(["sayra"], ACT2)
	assert_eq(_enter(w, "rine_spot"), "sayra_gate")
	assert_eq(Dialogue.start_node(w, RulesDB.get_entry("dialogue", "sayra_gate")), "greet")
	w["flags"]["torvan_daughter_woken"] = true
	assert_eq(Dialogue.start_node(w, RulesDB.get_entry("dialogue", "sayra_gate")), "greet_empty", "아이가 없으면 빈자리 앞에서")


func test_lamps_and_shutters_clear_the_shadow() -> void:
	var w := _built()
	var g: Node = w["grid"]
	var hero: Node = w["party"][0]
	for pair: Array in [["square_lamp_e", "square_wraith_0"], ["shutter_a", "stair_shade_0"]]:
		var c := g.cell_of(_by_id(w, pair[1])) as Vector2i
		assert_true(g.has_flag(c, "shadow"), pair[1] + " 그늘")
		assert_false(Shadow.frozen_at(g, c), pair[1] + " 처음엔 움직인다")
		var at: Vector2i = Quests.object_cell(w, pair[0])
		g.move_creature(hero, at + Vector2i(0, 1))
		assert_true(Levers.attempt(w, at, hero, {"result": {"success": true}})["success"])
		assert_true(Shadow.frozen_at(g, c), pair[1] + " 빛이 닿으면")


func test_rine_at_camp() -> void:
	var b := WorldBuilder.build("camp", {"story": StorySpawns.story_of({"torvan_daughter_woken": true}, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	assert_true(_by_id(b["world"], "rine") != null)
	assert_eq(Dialogue.start_node({"flags": {"rine_knows_father": true}}, RulesDB.get_entry("dialogue", "rine_camp")), "greet_knows")


## 위 마을(높이 8)에서 광장(높이 2)으로 가는 길 넷: 큰 계단·매달린 집·벽 속 통로·탑으로 가는 쇠사슬
func test_wall_town_levels_and_chain() -> void:
	var w := _built()
	var g: Node = w["grid"]
	assert_eq(g.height(Vector2i(40, 25)), 8)
	assert_eq(g.height(Vector2i(40, 45)), 2)
	for y in range(30, 45):
		assert_true(absi(g.height(Vector2i(41, y)) - g.height(Vector2i(41, y + 1))) <= 1, "큰 계단은 걸어서 오르내린다 %d" % y)
	var brake := Vector2i(-1, -1)
	for c: Vector2i in g.objects:
		if str(g.objects[c].get("id", "")) == "chain_brake":
			brake = c
	assert_true(brake.x >= 0)
	assert_false(w["flags"].has("sg_chain_down"))
	w["surfaces"].world_ref = w
	g.move_creature(w["party"][0], brake + Vector2i(0, 1))
	Levers.pull(w, brake, w["party"][0])
	assert_true(w["flags"].has("sg_chain_down"), "사슬이 늘어지면 탑 권양기 방으로 건널 수 있다")


## 카스에게 "마로크가 보냈다"는 마로크의 부탁을 받았을 때만(2026-12-25). 만난 적이 없으면 다른 말로 같은 것을 듣는다
func test_kas_only_hears_what_you_know() -> void:
	for asked: bool in [false, true]:
		var w := _built({"marok_asked_cut": true} if asked else {})
		var d: RefCounted = Dialogue.start(w, "seventh_anchor", w["party"][0], _by_id(w, "kas"))
		var rows: Array = d.options().map(func(o: Dictionary) -> String: return str(o["text"]))
		assert_eq(rows.any(func(t: String) -> bool: return "마로크가 보냈" in t), asked)
		assert_eq(rows.any(func(t: String) -> bool: return "만난 적이 없" in t), not asked)
		_pick(d, "father")
		assert_true(w["flags"].has("knows_cut_hastens"), "닻을 끊으면 해가 빨리 진다는 것은 어느 쪽으로도 안다")
