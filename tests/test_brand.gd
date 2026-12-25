extends "res://tests/test_case.gd"
## 낙인의 힘·점등인의 거래·왕의 세 물음·이름의 책(2026-12-25, 기획서 6-6·6-9 ②)

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Brand := preload("res://scripts/rules/brand.gd")
const Names := preload("res://scripts/rules/names_book.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Features := preload("res://scripts/rules/features.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Rest := preload("res://scripts/rules/rest.gd")


func _world(map: String, flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = w["grid"].creatures().filter(func(c: Node) -> bool: return c.team == "party")
	Quests.apply_flags(w)
	return w


func _flag(w: Dictionary, f: String) -> void:
	w["flags"][f] = true
	Quests.apply_flags(w)


func test_powers_follow_the_garden() -> void:
	var w := _world("gnomon")
	var me := Brand.holder(w)
	assert_true(me != null)
	assert_false(me.has_feature("held_breath"))
	_flag(w, "mark_refused_1")
	assert_true(me.has_feature("clear_eyes") and "charmed" in me.save_advantage_vs, "뿌리치면 맑은 눈")
	_flag(w, "mark_spread_2")
	assert_true(me.has_feature("evening_walk") and not me.has_feature("clear_eyes"), "손을 잡으면 흐려진다")
	assert_false("charmed" in me.save_advantage_vs)
	assert_eq(me.resource("evening_walk"), 1)
	for c: Node in w["party"]:
		assert_true(c == me or not c.has_feature("evening_walk"), "플레이어에게만")


func test_held_breath_once_a_long_rest() -> void:
	var w := _world("gnomon", {"mark_spread_1": true})
	var me := Brand.holder(w)
	Resolver.apply_damage(me, [{"amount": me.hp + 1, "damage_type": "slashing"}])
	assert_eq(me.hp, 1)
	assert_eq(me.resource("held_breath"), 0)
	Quests.apply_flags(w)
	assert_true(w["flags"].has("brand_used"), "쓴 것이 남는다")
	Resolver.apply_damage(me, [{"amount": 5, "damage_type": "slashing"}])
	assert_true(me.hp <= 0, "두 번은 안 된다")


func test_evening_walk_needs_shade() -> void:
	var w := _world("gnomon", {"mark_spread_2": true})
	var me := Brand.holder(w)
	var g: Node = w["grid"]
	var at: Vector2i = g.cell_of(me)
	var dark := Vector2i(-1, -1)
	var lit := Vector2i(-1, -1)
	for y in range(-5, 6):
		for x in range(-5, 6):
			var c := at + Vector2i(x, y)
			if not g.in_bounds(c) or g.blocks_movement(c) or g.creature_at(c) != null or not g.has_line_of_sight(at, c):
				continue
			if g.light_at(c) == g.Light.BRIGHT:
				lit = c
			else:
				dark = c
	me.reset_turn()
	if lit.x >= 0:
		assert_false(Features.use(w, me, "evening_walk", lit)["ok"], "밝은 칸으로는 못 간다")
	if dark.x >= 0:
		assert_true(Features.use(w, me, "evening_walk", dark)["ok"])
		assert_eq(g.cell_of(me), dark)
		assert_eq(int(w["brand_uses"]), 1)
	assert_true(lit.x >= 0 or dark.x >= 0)


func test_amber_gaze_takes_a_turn() -> void:
	var w := _world("gnomon", {"mark_spread_3": true})
	var me := Brand.holder(w)
	var foe := make_creature({"name": "foe", "team": "enemy"})
	var g: Node = w["grid"]
	var at: Vector2i = g.cell_of(me)
	for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, -1)]:
		if not g.blocks_movement(at + d) and g.creature_at(at + d) == null:
			g.place(foe, at + d)
			break
	me.reset_turn()
	Dice.force([1])
	var r := Features.use(w, me, "amber_gaze", foe)
	Dice.clear_forced()
	assert_true(r["ok"], str(r))
	assert_true(foe.has_condition("stunned"))


func test_lent_eye_comes_home() -> void:
	var w := _world("amber_fields")
	var me := Brand.holder(w)
	var seen: int = w["party"].map(func(c: Node) -> int: return c.darkvision_tiles).max()
	Brand.deal(w, "lend_ally")
	var who := Brand.lender(w)
	assert_true(who != null and who != me, "동료의 눈")
	assert_eq(who.darkvision_tiles, 0)
	assert_true(w["flags"].has("eye_lent"))
	Quests.apply_flags(w)
	assert_true(Brand.lender(w) != null, "깃발이 바뀌어도 그대로")
	_flag(w, "lamplighter_remembers")
	assert_true(Brand.lender(w) == null, "점등인이 자기를 떠올리면 돌아온다")
	assert_eq(w["party"].map(func(c: Node) -> int: return c.darkvision_tiles).max(), seen)


func test_owed_night_is_half() -> void:
	var w := _world("ember_road")
	Brand.deal(w, "owe_rest")
	assert_eq(int(w.get("short_rests_left", 2)), 0, "짧은 쉼은 지금 내준다")
	w["party"][0].inventory["supply_pack"] = 9
	var r := Rest.long_rest(w, w["party"], {"caller": w["party"][0]})
	if r["ok"]:
		assert_false(w.has("rest_owed"))
		assert_false(bool(r.get("full", false)))


# ---------- 왕의 세 물음 ----------

func _answer(w: Dictionary, picks: Dictionary) -> RefCounted:
	var king: Node = null
	for c: Node in w["grid"].creatures():
		if str(c.name) == "vesperon":
			king = c
	var d: RefCounted = Dialogue.start(w, "vesperon_last", w["party"][0], king)
	var guard := 0
	while not d.finished and guard < 30:
		guard += 1
		var pick := -1
		for row: Dictionary in d.options():
			var o: Dictionary = d.node()["options"][row["index"]]
			var g := str(o.get("goto", ""))
			if g == str(picks.get(d.node_id, "")) or (d.node_id in ["greet"] and g == "talk") or (d.node_id == "talk" and g == "q1"):
				pick = row["index"]
				break
			if d.node_id not in ["greet", "talk", "q1", "q2", "q3"]:
				pick = row["index"]
				break
		assert_true(pick >= 0, "고를 말이 있다: " + d.node_id)
		if pick < 0:
			break
		d.choose(pick)
	return d


func test_two_answers_win_without_a_roll() -> void:
	var w := _world("gnomon", {"torvan_daughter_woken": true, "house_kept_freed": true})
	_answer(w, {"q1": "q1_yes", "q2": "q2_yes", "q3": "q3_no"})
	assert_true(w["flags"].has("act3_vesperon_yielded"))


func test_one_answer_loosens_a_hand() -> void:
	var w := _world("gnomon", {"torvan_daughter_woken": true})
	var d := _answer(w, {"q1": "q1_yes", "q2": "q2_no", "q3": "q3_no"})
	assert_true(w["flags"].has("vesperon_fight") and not w["flags"].has("act3_vesperon_yielded"))
	assert_true(d.npc.hp < d.npc.hp_max, "왕이 약해져 시작한다")


func test_refusing_thrice_answers_only_one() -> void:
	var w := _world("gnomon", {"mark_refused_1": true, "mark_refused_2": true, "mark_refused_3": true})
	_answer(w, {"q1": "q1_no", "q2": "q2_no", "q3": "q3_ash"})
	assert_true(w["flags"].has("mark_ash_fallen") and w["flags"].has("vesperon_fight"), "뿌리친 것만으로는 이기지 못한다")


# ---------- 이름의 책 ----------

func test_names_are_written_and_read() -> void:
	var w := {"flags": {}, "party": []}
	assert_true(Names.met(w, "none"))
	w["flags"] = {"dead_halda": true, "dead_kas": true, "spared_kas": true}
	assert_eq(Names.written(w).map(func(n: Dictionary) -> String: return n["id"]), ["halda"], "살려 둔 이는 적지 않는다")
	assert_true(Names.met(w, "unread"))
	assert_eq(Names.rite(w), 1)
	assert_true(Names.met(w, "read") and not Names.met(w, "none"))
	w["flags"]["dead_ose"] = true
	assert_true(Names.met(w, "unread"), "새 이름은 다시 읽어야 한다")


func test_every_name_line_is_someone() -> void:
	var ids := {}
	for m: Dictionary in RulesDB.entries("map"):
		_collect(m, ids)
	for n: Dictionary in RulesDB.entries("name_line"):
		assert_true(ids.has(n["id"]), "이름의 책 '%s'에 맞는 사람이 없다" % n["id"])


func _collect(o: Variant, ids: Dictionary) -> void:
	if o is Array:
		for v: Variant in o:
			_collect(v, ids)
	elif o is Dictionary:
		if o.has("story_id"):
			ids[str(o["story_id"])] = true
		for v: Variant in o.values():
			if v is Array or v is Dictionary:
				_collect(v, ids)
