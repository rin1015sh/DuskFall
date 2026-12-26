extends "res://tests/test_case.gd"
## 난이도(difficulty.gd)·증원과 전리품(encounters.gd) — 2026-12-24

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")
const Encounters := preload("res://scripts/rules/encounters.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")
const Rest := preload("res://scripts/rules/rest.gd")

var _nodes: Array = []


func _world(map_id: String, diff: String, level: int = 3) -> Dictionary:
	var b := WorldBuilder.build(map_id, {"level": level, "monster_for": func(_sid: String, mid: String) -> String: return "goblin_warrior" if _sid.begins_with("goblin") else mid})
	_nodes = b["nodes"]
	b["world"]["options"] = {"difficulty": diff}
	return b


func _free() -> void:
	for n: Variant in _nodes:
		if is_instance_valid(n):
			n.free()
	_nodes = []


func _by(b: Dictionary, id: String) -> Node:
	for c: Node in b["world"]["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


## 난이도 수치만 볼 때: 이 조우의 정예 배율을 잠깐 뺀다(돌려줄 값)
func _take_elite(id: String) -> Variant:
	var e := RulesDB.get_entry("encounter", id)
	var had: Variant = e.get("elite")
	e.erase("elite")
	return had


func _give_elite(id: String, had: Variant) -> void:
	if had != null:
		RulesDB.get_entry("encounter", id)["elite"] = had


func test_hard_scales_foes_once() -> void:
	var had: Variant = _take_elite("er_den")
	var b := _world("ember_road", "hard")
	var foe := _by(b, "den_alpha")
	var base: Dictionary = RulesDB.get_entry("monster", "dire_wolf")
	Difficulty.apply(b["world"])
	Difficulty.apply(b["world"])
	assert_eq(foe.hp_max, roundi(int(base["hp"]) * 1.2))
	assert_eq(foe.hp, foe.hp_max)
	assert_eq(int(foe.get_meta("monster")["actions"][0]["bonus"]), int(base["actions"][0]["bonus"]) + 2)
	assert_eq(int(RulesDB.get_entry("monster", "dire_wolf")["actions"][0]["bonus"]), int(base["actions"][0]["bonus"]), "원본 데이터는 그대로")
	for p: Node in b["party"]:
		assert_true(not p.has_meta("monster"))
	_give_elite("er_den", had)
	_free()


func test_normal_keeps_numbers_story_softens() -> void:
	var had: Variant = _take_elite("er_den")
	var b := _world("ember_road", "normal")
	Difficulty.apply(b["world"])
	assert_eq(_by(b, "den_alpha").hp_max, int(RulesDB.get_entry("monster", "dire_wolf")["hp"]))
	b["world"]["options"]["difficulty"] = "story"
	Difficulty.apply(b["world"])
	assert_eq(_by(b, "den_alpha").hp_max, roundi(int(RulesDB.get_entry("monster", "dire_wolf")["hp"]) * 0.7))
	_give_elite("er_den", had)
	_free()


func _fight(b: Dictionary, zone: String) -> Node:
	var tm: Node = b["world"]["turns"]
	tm.start_combat(zone)
	return tm


func _to_round(tm: Node, r: int) -> void:
	var guard := 0
	while tm.in_combat and tm.round_number < r and guard < 200:
		guard += 1
		var g: Array = tm.current_group()
		if g.is_empty():
			break
		tm.end_turn(g[0])


func test_wave_comes_and_joins() -> void:
	var b := _world("ember_road", "normal")
	var tm := _fight(b, "wolf_den")
	var before: int = tm.order.size()
	_to_round(tm, 2)
	assert_eq(tm.order.size(), before + 2, "늑대 둘이 이 라운드부터")
	assert_true(tm.world["waves_done"].has("er_den:0"))
	_to_round(tm, 4)
	assert_eq(tm.order.size(), before + 2, "어려움 증원은 오지 않는다")
	_nodes.append_array(tm.world.get("summons", []))
	_free()


func test_no_wave_in_story_or_when_caller_dead() -> void:
	var b := _world("ember_road", "story")
	var tm := _fight(b, "wolf_den")
	assert_eq(Encounters.pending(tm.world).size(), 0)
	_free()
	b = _world("ashbrook_vale", "normal", 2)
	tm = _fight(b, "hollow")
	assert_eq(Encounters.pending(tm.world).size(), 1)
	_by(b, "hollow_boss").dead = true
	assert_eq(Encounters.pending(tm.world).size(), 0, "부르는 이가 쓰러지면 오지 않는다")
	_free()


## 예고는 누구를 막아야 하는지 같이 알려 준다(화면이 그 머리 위에 표시)
func test_sign_points_at_the_caller() -> void:
	var b := _world("ashbrook_vale", "normal", 2)
	var tm := _fight(b, "hollow")
	var got: Array = []
	var hear := func(ctx: Dictionary) -> void: got.append(ctx)
	EventBus.on_wave.connect(hear)
	Encounters.combat_start(tm.world)
	EventBus.on_wave.disconnect(hear)
	assert_eq(got.size(), 1)
	assert_eq(got[0].get("caller"), _by(b, "hollow_boss"))
	_free()


func test_spoils_are_carried() -> void:
	var b := _world("ashbrook_vale", "story", 2)
	assert_eq(int(_by(b, "hollow_boss").inventory.get("gloves_of_the_bramble_archer", 0)), 1)
	_free()


func test_supplies_by_difficulty() -> void:
	assert_eq(Difficulty.supplies({"options": {"difficulty": "hard"}}), 80)
	assert_eq(Difficulty.supplies({"options": {"difficulty": "normal"}}), 40)
	assert_eq(Difficulty.supplies({}), 40)


func test_only_hard_finishes_the_downed() -> void:
	var b := _world("test_arena", "hard")
	var foe: Node = b["foes"][0]
	var pc: Node = b["party"][0]
	var grid: Node = b["world"]["grid"]
	for other: Node in b["party"].slice(1):
		grid.remove(other)
	for d: Vector2i in grid.DIRS_8:
		var n: Vector2i = grid.cell_of(foe) + d
		if not grid.blocks_movement(n) and grid.creature_at(n) == null:
			grid.move_creature(pc, n)
			break
	pc.hp = 0
	pc.apply_condition("unconscious", -1, "test")
	assert_true(pc.is_down())
	assert_eq(Tactics.pick_target(b["world"], foe), pc)
	b["world"]["options"]["difficulty"] = "normal"
	assert_eq(Tactics.pick_target(b["world"], foe), null)
	_free()


## 데이터: 부르는 이·전리품 임자·자리·구역이 맵에 실제로 있다
func test_encounter_data_points_at_real_things() -> void:
	for e: Dictionary in RulesDB.entries("encounter"):
		var map := RulesDB.get_entry("map", str(e["map"]))
		assert_true(not map.is_empty(), str(e["id"]))
		var ids: Array = map.get("spawns", []).map(func(s: Dictionary) -> String: return str(s["id"]))
		for w: Dictionary in e.get("waves", []):
			for k: String in ["caller", "present"]:
				if w.has(k):
					assert_true(w[k] in ids, "%s: %s" % [e["id"], w[k]])
			for f: Dictionary in w["foes"]:
				assert_true(RulesDB.has_entry("monster", str(f["monster"])), str(f["monster"]))
		for s: Dictionary in e.get("spoils", []):
			assert_true(s["on"] in ids, "%s: %s" % [e["id"], s["on"]])
			assert_true(RulesDB.has_entry("item", str(s["item"])), str(s["item"]))


## 물에 잠긴 곳(floods.gd)의 물 칸에 지속 시간이 없어 라운드마다 오류가 나던 것
func test_every_map_surface_has_turns() -> void:
	for m: String in ["olune_sanctum", "ashbrook_vale"]:
		var b := WorldBuilder.build(m, {"level": 1})
		var grid: Node = b["world"]["grid"]
		for c: Vector2i in grid.layer_cells():
			var inst: Variant = grid.surface(c)
			if inst != null and not inst.has("turns_left"):
				assert_true(false, "%s %s" % [m, c])
				break
		for n: Node in b["nodes"]:
			n.free()


## 정예 배율: 보통 이상에서 HP·피해·명중이 오르고, 이야기 난이도에는 걸리지 않는다
func test_elite_scales_by_zone() -> void:
	var entry := RulesDB.get_entry("encounter", "er_den")
	var had: Variant = entry.get("elite")
	entry["elite"] = {"hp": 1.5, "dmg": 1.4, "hit": 1}
	var base: Dictionary = RulesDB.get_entry("monster", "dire_wolf")
	var b := _world("ember_road", "normal")
	Difficulty.apply(b["world"])
	var foe := _by(b, "den_alpha")
	assert_eq(foe.hp_max, roundi(int(base["hp"]) * 1.5))
	var a: Dictionary = foe.get_meta("monster")["actions"][0]
	assert_eq(int(a["bonus"]), int(base["actions"][0]["bonus"]) + 1)
	assert_true(str(a["damage"][0]["dice"]) != str(base["actions"][0]["damage"][0]["dice"]))
	_free()
	b = _world("ember_road", "story")
	Difficulty.apply(b["world"])
	assert_eq(_by(b, "den_alpha").hp_max, roundi(int(base["hp"]) * 0.7))
	_free()
	if had == null:
		entry.erase("elite")
	else:
		entry["elite"] = had


## 전설적 행동: 다른 이의 턴이 끝나면 한 수, 난이도만큼만, 이야기에서는 없음
func test_legendary_action_after_a_party_turn() -> void:
	const Legendary := preload("res://scripts/rules/legendary.gd")
	for diff: String in ["story", "normal", "hard"]:
		var b := _world("test_arena", diff, 5)
		var w: Dictionary = b["world"]
		var grid: Node = w["grid"]
		var boss: Node = preload("res://scripts/rules/monster_factory.gd").spawn("vesperon")
		_nodes.append(boss)
		var pc: Node = b["party"][0]
		for d: Vector2i in grid.DIRS_8:
			var n: Vector2i = grid.cell_of(pc) + d
			if not grid.blocks_movement(n) and grid.creature_at(n) == null:
				grid.place(boss, n)
				break
		w["turns"].start_combat("arena", [], [boss])
		w["turns"].order = b["party"] + [boss]
		pc.hp = 200
		pc.hp_max = 200
		var want: int = {"story": 0, "normal": 1, "hard": 2}[diff]
		assert_eq(Legendary.left(w, boss), want, diff)
		var done := 0
		for i in 5:
			if not Legendary.after_turn(w, pc).is_empty():
				done += 1
		assert_eq(done, want, diff)
		assert_true(Legendary.after_turn(w, boss).is_empty(), "자기 턴 뒤에는 쓰지 않는다")
		_free()


## 걸어서 닿지 않는 상대라도 활이 있으면 쏠 자리로 옮긴다(전에는 서 있기만 했다)
func test_archer_moves_to_a_shooting_spot_when_no_path() -> void:
	const ShootSpot := preload("res://scripts/ai/shoot_spot.gd")
	var g: Node = preload("res://scripts/rules/grid_world.gd").new()
	g.setup(24, 7)
	_nodes = [g]
	for y in 7:
		g.set_height(Vector2i(16, y), 9)  # 넘을 수 없는 벼랑 띠
	var MF := preload("res://scripts/rules/monster_factory.gd")
	var foe: Node = MF.spawn("ashcloak_veteran", "enemy")
	var melee: Node = MF.spawn("dire_wolf", "enemy")
	var pc: Node = MF.spawn("vartan_guard", "party")
	_nodes.append_array([foe, melee, pc])
	g.place(foe, Vector2i(2, 3), 1)
	g.place(pc, Vector2i(18, 3), 1)
	for y in 7:
		g.set_height(Vector2i(16, y), 9)
	var spots := ShootSpot.goals({"grid": g}, foe, pc, g.reachable_from(foe))
	assert_true(not spots.is_empty())
	for c: Vector2i in spots:
		assert_true(g.distance(c, Vector2i(18, 3)) < 16, str(c))
	assert_eq(ShootSpot.reach_of(melee), 0)
	_free()


## 동료가 먼저 거절해 혼자·둘인 골짜기(2026-12-26): 증원의 party 인원보다 적게 서 있으면 오지 않는다
func test_wave_waits_for_party_size() -> void:
	for n: int in [1, 2, 4]:
		var b := _world("ashbrook_vale", "normal", 2)
		while b["party"].size() > n:  # 월드의 파티와 같은 배열일 수도, 아닐 수도 있다
			var c: Node = b["party"].pop_back()
			b["world"]["party"].erase(c)
			b["world"]["grid"].remove(c)
		var tm := _fight(b, "toll")
		var keys: Array = Encounters.pending(b["world"]).map(func(p: Dictionary) -> String: return p["key"])
		assert_eq(keys, {1: [], 2: ["av_toll:0"], 4: ["av_toll:0", "av_toll:1"]}[n], "%d명" % n)
		tm.end_combat()
		_free()
