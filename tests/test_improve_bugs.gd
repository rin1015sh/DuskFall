extends "res://tests/test_case.gd"
## 기획서(DuskFall_BG3_종합비교_및_개선기획.md) 4-A 버그의 회귀 시험(2026-12-25).

const Builder := preload("res://scripts/rules/character_builder.gd")
const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Tactics := preload("res://scripts/ai/tactics.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")


func _field() -> Array:
	var w := make_world(["............", "............", "............"])
	var g: Node = w["grid"]
	for c in g.all_cells():
		g.add_zone(c, "room")
	var hero: Node = own(Builder.build(legacy_spec("fighter", 5))["creature"])
	var e := make_creature({"team": "enemy", "hp_max": 60})
	g.place(hero, Vector2i(0, 1))
	g.place(e, Vector2i(5, 1))
	own(ExplorationScript.new().setup(w, [hero]))
	hero.reset_turn()
	return [w, hero, e]


func _build(map: String, flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map, {"story": {"flags": flags, "dialogue_tags": {}, "party": [], "gone": {}}})
	for n: Node in b["nodes"] + b["party"] + b["foes"]:
		own(n)
	return b["world"]


func _who(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


# ---------- A1: 탐험 중 던지기 ----------

func test_throwing_fire_or_acid_starts_combat() -> void:
	for item: String in ["alchemists_fire", "acid_vial"]:
		for cell: Vector2i in [Vector2i(5, 1), Vector2i(5, 0)]:  # 적 칸과 옆 빈칸
			Dice.set_seed(3)
			var s := _field()
			s[2].facing = Vector2i(-1, 0)  # 이쪽을 본다 — 등을 돌렸으면 은신 대 지각으로 갈린다(test_witness.gd)
			Interact.give(s[0], item, 3, s[1])
			for _i in 3:
				if not s[0]["turns"].in_combat:
					Actions.execute(s[0], s[1], "throw_item:" + item, cell, true)
			assert_true(s[0]["turns"].in_combat, "%s %s: 맞은 적은 싸움을 연다" % [item, cell])
			assert_true(s[2] in s[0]["turns"].order)


func test_throwing_far_from_foes_is_not_hostile() -> void:
	var s := _field()
	s[0]["grid"].remove(s[2])
	s[0]["grid"].place(s[2], Vector2i(11, 2))
	Interact.give(s[0], "acid_vial", 1, s[1])
	Actions.execute(s[0], s[1], "throw_item:acid_vial", Vector2i(3, 1), true)
	assert_false(s[0]["turns"].in_combat, "적이 다치지 않았으면 싸움이 아니다")


func test_failed_action_does_not_start_combat() -> void:
	var s := _field()
	s[0]["grid"].remove(s[2])
	s[0]["grid"].place(s[2], Vector2i(9, 1))
	var r: Dictionary = Actions.execute(s[0], s[1], "attack", Vector2i(9, 1), true)
	if not r.get("ok", true):
		assert_false(s[0]["turns"].in_combat, "닿지 않는 공격은 싸움을 걸지 않는다")


## E3: 산 약병은 내성에 실패한 이를 실제로 태운다
func test_acid_vial_hurts() -> void:
	var hurt := 0
	for i in 12:
		Dice.set_seed(100 + i)
		var s := _field()
		Interact.give(s[0], "acid_vial", 1, s[1])
		Actions.execute(s[0], s[1], "throw_item:acid_vial", Vector2i(5, 1), true)
		hurt += 1 if s[2].hp < 60 else 0
		cleanup()
	assert_true(hurt >= 3, "12번 가운데 %d번 피해" % hurt)


# ---------- A2: 다음 라운드를 기다리는 적 ----------

func test_combat_does_not_end_while_foes_wait_to_join() -> void:
	var s := _field()
	var tm: Node = s[0]["turns"]
	tm.start_combat("room")
	var late := make_creature({"team": "enemy", "hp_max": 20})
	s[0]["grid"].place(late, Vector2i(10, 2))
	tm.add_participant(late)
	s[2].hp = 0
	s[2].dead = true
	assert_false(tm.check_end(), "불러낸 부하가 다음 차례를 기다린다")
	assert_true(tm.in_combat)
	late.dead = true
	assert_true(tm.check_end(), "모두 쓰러지면 끝난다")


# ---------- A3: 결말 함정 ----------

func test_claiming_the_sun_needs_the_full_mark() -> void:
	var claim: Dictionary = {}
	for n: Dictionary in RulesDB.get_entry("dialogue", "vesperon_last")["nodes"]:
		for o: Dictionary in n.get("options", []):
			if str(o.get("goto", "")) == "claim":
				claim = o
	assert_true("mark_spread_3" in claim["requires"])
	# 옛 저장에서 이미 '해는 내가 잡겠다'고 한 이도 바늘을 부수는 것 말고 길이 있다
	for flags: Dictionary in [{"act3_claimed_seat": true}, {"act3_claimed_seat": true, "mark_spread_3": true}, {"act3_vesperon_fell": true}, {"act3_vesperon_yielded": true}, {"act3_sided_with_vesperon": true}]:
		var open: Array = RulesDB.get_entry("dialogue", "last_bell")["nodes"][0]["options"].filter(func(o: Dictionary) -> bool:
			return Dialogue.requires_met({"flags": flags}, o.get("requires", [])))
		assert_true(open.size() >= 2, "%s: 부수는 길 하나뿐이면 안 된다" % str(flags))


# ---------- A5: 정해진 보상은 상점에 없다 ----------

func test_shops_never_roll_unique_rewards() -> void:
	var hero := make_creature({"team": "party"})
	for shop: Dictionary in RulesDB.entries("shop"):
		if not shop.has("magic"):
			continue
		for roll in 25:
			var w := {"xp": 100000, "bell": roll + 1}
			for row: Dictionary in Shop.stock(w, shop["id"], hero):
				if row.get("special", false):
					continue  # 그 상점의 고유 물건은 그곳에서만 산다
				assert_false(RulesDB.get_entry("item", row["item"]).get("unique", false), "%s가 %s를 판다" % [shop["id"], row["item"]])


# ---------- A6: 변장한 도둑 ----------

func test_disguised_thief_is_not_recognised() -> void:
	for disguised: bool in [false, true]:
		var w := make_world(["......"])
		var g: Node = w["grid"]
		var thief := make_creature({"team": "party"})
		var guard := make_creature({"team": "neutral", "faction": "greyears"})
		guard.facing = Vector2i(-1, 0)
		g.place(thief, Vector2i(1, 0))
		g.place(guard, Vector2i(4, 0))
		g.place_object(Vector2i(0, 0), {"id": "jar", "material": "wood", "loot": {"gold": 5}, "owner": "greyears"})  # 벌금을 모르는 무리 — 바로 덤빈다
		if disguised:
			thief.set_meta("disguised", true)
		var r: Dictionary = Interact.take_loot(w, thief, Vector2i(0, 0))
		assert_true(r["stolen"] and r["witness"] == guard)
		assert_eq(guard.team, "neutral" if disguised else "enemy", "변장 %s" % disguised)


# ---------- A9: 첫 퀘스트의 평화 ----------

func test_feeding_the_goblins_settles_the_whole_road() -> void:
	var w := _build("ashbrook_vale")
	var boss := _who(w, "grushak")
	var hero := own(Builder.build(legacy_spec("fighter", 1))["creature"]) as Node
	w["party"] = [hero]
	var d: RefCounted = Dialogue.start(w, "goblin_toll", hero, boss)
	d._enter("fed")
	for id: String in ["grushak", "road_gob_a", "road_gob_b", "road_gob_c"]:
		assert_eq(_who(w, id).team, "neutral", id + " — 약속한 부족은 덤불 속까지 창을 내린다")
	var q: Dictionary = Quests.journal(w).filter(func(x: Dictionary) -> bool: return x["id"] == "road_goblins")[0]
	assert_true(q["done"], "나눠 주기로 끝난다")


# ---------- A10: 죽은 이는 다른 자리에 나오지 않는다 ----------

func test_the_dead_stay_dead_everywhere() -> void:
	var cases := {"amber_fields": ["halda", "act1_refugees_saved", "dead_halda"], "calledan": ["inn_halda", "act1_refugees_saved", "dead_halda"],
		"drowned_bells": ["pim_after", "db_bell_right", "dead_pim"], "vartan_march": ["bors", "", "dead_bors"]}
	for map: String in cases:
		var c: Array = cases[map]
		var f := {} if c[1] == "" else {c[1]: true}
		assert_true(_who(_build(map, f), c[0]) != null, "%s에 %s가 있다" % [map, c[0]])
		var f2 := f.duplicate()
		f2[c[2]] = true
		assert_true(_who(_build(map, f2), c[0]) == null, "%s: 죽은 %s는 다시 나오지 않는다" % [map, c[0]])


## 이름이 같은 사람이 여러 자리에 있으면 이야기 이름(story_id)이 있어야 한다 — 없으면 죽여도 다른 자리에 나온다
func test_named_people_in_many_places_have_a_story_id() -> void:
	var seen := {}
	for m: Dictionary in RulesDB.entries("map"):
		for s: Dictionary in m.get("spawns", []):
			if s.has("name") and s.has("dialogue") and s.has("monster") and s.has("when") and not RulesDB.get_entry("dialogue", str(s["dialogue"])).get("small", false):  # 잡담만 하는 이는 같은 이름표를 단 무리다
				var k := str(s["name"]["ko"])
				seen[k] = seen.get(k, []) + [[m["id"], s["id"], str(s.get("story_id", ""))]]
	for k: String in seen:
		var ids := {}
		for row: Array in seen[k]:
			ids[row[2]] = true
		var dialogued: bool = (seen[k] as Array).size() > 1 and " " in k  # 이름 + 직업을 가진 이(무리 이름은 뺀다)
		if dialogued and not ("기사" in k or "수사" in k or "마법사" in k or "빚꾼" in k or "칼잡이" in k or "정찰대" in k or "복수조" in k or "사람" in k or "이" == k.right(1)):
			assert_eq(ids.size(), 1, "%s: %s" % [k, str(seen[k])])
			assert_false(ids.has(""), "%s: story_id 없음 %s" % [k, str(seen[k])])


# ---------- A11: 실패한 퀘스트 ----------

func test_quests_can_fail() -> void:
	var cases := {"sq_who_closed": ["db_oda_suspect", "dead_oda_belm", "db_oda_covered"], "sq_pilgrims": ["nh_hesta_met", "dead_hesta_harn", "nh_hesta_truth"],
		"sq_borrowed_day": ["lm_dariya_met", "dead_dariya", "lm_dariya_paid"], "sq_navigator": ["sw_loop_broken", "dead_ain", "sw_line_lit"]}
	for id: String in cases:
		var c: Array = cases[id]
		var w := {"flags": {c[0]: true}, "dialogue_tags": {}}
		assert_false(_quest(w, id)["failed"], id)
		w["flags"][c[1]] = true
		assert_true(_quest(w, id)["failed"], id + ": 부탁한 사람이 죽으면 끝내 못 한 일")
		w["flags"][c[2]] = true
		var q := _quest(w, id)
		assert_true(q["done"] and not q["failed"], id + ": 이미 끝낸 일은 실패로 바뀌지 않는다")


func _quest(w: Dictionary, id: String) -> Dictionary:
	return Quests.journal(w).filter(func(x: Dictionary) -> bool: return x["id"] == id)[0]


# ---------- A12: 말할 이가 없는 한마디 ----------

func test_after_lines_belong_to_real_companions() -> void:
	var real := {}
	for m: Dictionary in RulesDB.entries("map"):
		for s: Dictionary in m.get("spawns", []):
			if s.has("companion"):
				real[str(s["id"])] = true
	for d: Dictionary in RulesDB.entries("dialogue"):
		for a: Dictionary in d.get("after", []):
			assert_true(real.has(str(a["who"])), "%s: 동료 %s가 없다" % [d["id"], a["who"]])


# ---------- A13: 가망 없는 몸부림 ----------

func test_hopeless_restrained_creature_fights_instead() -> void:
	var s := _field()
	var m: Node = s[2]
	m.apply_condition("restrained", 10, "web", {"escape_dc": 25})
	assert_true(Tactics.should_escape(s[0], m), "닿는 적이 없으면 몸부림이라도 친다")
	s[0]["grid"].remove(s[1])
	s[0]["grid"].place(s[1], Vector2i(4, 1))
	assert_false(Tactics.should_escape(s[0], m), "가망이 없고 적이 닿으면 친다")
	m.condition_instance("restrained")["params"]["escape_dc"] = 5
	assert_true(Tactics.should_escape(s[0], m), "풀 만하면 푼다")


# ---------- B9: 적의 물약 ----------

func test_foes_drink_their_own_potions() -> void:
	var s := _field()
	var m: Node = s[2]
	s[0]["turns"].start_combat("room")
	m.inventory["potion_of_healing"] = 1
	m.hp = 10
	m.reset_turn()
	Tactics.pre_turn(s[0], m)
	assert_true(m.hp > 10, "마셨다")
	assert_eq(int(m.inventory.get("potion_of_healing", 0)), 0)


# ---------- E2: 물건 든 상자 던지기 ----------

func test_thrown_crate_keeps_its_contents() -> void:
	var s := _field()
	var g: Node = s[0]["grid"]
	s[0]["turns"].start_combat("room")
	s[1].reset_turn()
	g.place_object(Vector2i(1, 1), {"id": "crate", "material": "wood", "hp": 4, "weight_kg": 8, "loot": {"gold": 3, "red_apple": 1}})
	g.remove(s[2])
	g.place(s[2], Vector2i(3, 1))
	var r: Dictionary = Actions.execute(s[0], s[1], "throw", Vector2i(3, 1))
	assert_true(r.get("ok", false), str(r))
	var left := {}
	for cell: Vector2i in g.objects:
		for it: String in g.objects[cell].get("loot", {}):
			left[it] = int(left.get(it, 0)) + int(g.objects[cell]["loot"][it])
	assert_eq(int(left.get("gold", 0)), 3, "금화가 남는다")
	assert_eq(int(left.get("red_apple", 0)), 1)
