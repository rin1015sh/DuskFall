extends "res://tests/test_case.gd"
## 해시계탑(2026-12-24 — 황혼낙하 3막 3~6절): 닿는 자리·왕명 패·대사제가 된 브루나·예비 닻·계산의 방·마지막 계단·
## 거울 넷·결말로 이어지는 장면 차례(story_next.gd).

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Levers := preload("res://scripts/rules/levers.gd")
const MapCheck := preload("res://scripts/rules/map_check.gd")
const StoryNext := preload("res://scripts/rules/story_next.gd")
const Epilogue := preload("res://scripts/rules/epilogue.gd")
const ExplorationScript := preload("res://scripts/rules/exploration.gd")
const MAP := "gnomon"
const MIRRORS := ["mirror_a", "mirror_b", "mirror_c", "mirror_d"]
const WON := {"result": {"success": true}}


func _built(flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(MAP, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	var w: Dictionary = b["world"]
	w["flags"] = flags.duplicate()
	w["party"] = ["fighter", "rogue", "cleric", "wizard"].map(func(id: String) -> Node: return _by_id(w, id))
	own(ExplorationScript.new().setup(w, w["party"].duplicate()))
	Quests.apply_flags(w)
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _of(w: Dictionary, fac: String) -> Array:
	return w["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == fac)


func _talk(w: Dictionary, id: String, npc: Node, nodes: Array) -> RefCounted:
	var d: RefCounted = Dialogue.start(w, id, w["party"][0], npc)
	for n: String in nodes:
		d._enter(n)
	return d


func test_every_place_can_be_reached() -> void:
	var w := _built()
	assert_eq(MapCheck.run(w["grid"], RulesDB.get_entry("map", MAP))["unreached"], [])


func test_kings_order_keeps_the_golem_away() -> void:
	assert_true(_by_id(_built(), "king_golem") != null)
	var w := _built({"kings_order": true})
	assert_eq(_by_id(w, "king_golem"), null)
	assert_eq(_of(w, "gn_gallery").size(), 3, "궁정 마법사 셋은 그대로")


func test_bruna_the_high_priest_can_put_down_the_bell() -> void:
	assert_eq(_of(_built(), "gn_chapel").size(), 0, "목소리를 받아들였을 때만")
	var w := _built({"bruna_voice_embraced": true})
	var bruna := _by_id(w, "high_priest_bruna")
	assert_eq(_of(w, "gn_chapel").size(), 4)
	_talk(w, "bruna_high_priest", bruna, ["brewery"])
	assert_true(w["flags"].has("bruna_put_down_bell"))
	assert_true(_of(w, "gn_chapel").all(func(c: Node) -> bool: return c.team != "enemy"))


func test_the_last_stair_can_be_refused() -> void:
	var w := _built()
	_talk(w, "gnomon_threshold", null, ["up"])
	assert_false(Epilogue.due(w))
	w = _built()
	_talk(w, "gnomon_threshold", null, ["away"])
	assert_true(w["flags"].has("act3_walked_away"))
	assert_true(Epilogue.due(w), "돌아서면 그대로 결말")


func test_four_mirrors_bring_the_king_to_his_knees() -> void:
	var w := _built()
	var king := _by_id(w, "vesperon")
	var hero: Node = w["party"][1]
	assert_true(Levers.why_not(w, _obj_at(w, "mirror_a"), hero) != "", "싸움 전에는 돌리지 않는다")
	_talk(w, "vesperon_last", king, ["fight"])
	var tm: Node = w["turns"]
	if not tm.in_combat:
		tm.start_combat("gnomon_top")
	var before := _sun_dice(king)
	for i in MIRRORS.size():
		var at := _obj_at(w, MIRRORS[i])
		w["grid"].move_creature(hero, _beside(w, at))
		hero.turn["action"] = 1
		Levers.attempt(w, at, hero, WON)
		if i == 0:
			assert_eq(_sun_dice(king), before - 1, "거울 하나에 해의 칼 불 주사위 하나")
	assert_true(w["flags"].has("act3_vesperon_fell"))
	assert_false(king.dead)
	assert_true(king.team != "enemy", "무릎을 꿇는다")


func test_scenes_follow_one_by_one_to_the_last_bell() -> void:
	var w := _built({"act3_vesperon_yielded": true, "iren_in_party": true, "bruna_in_party": true})
	var order: Array = []
	for i in 4:
		if not StoryNext.check(w):
			break
		order.append(w["pending_dialogue"]["id"])
		assert_false(StoryNext.check(w), "열린 장면이 있으면 다음을 부르지 않는다")
		w.erase("pending_dialogue")
	assert_eq(order, ["iren_last", "bruna_bell", "last_bell"])
	w = _built({"act3_vesperon_yielded": true})
	w["turns"].start_combat("gnomon_top")
	if w["turns"].in_combat:
		assert_false(StoryNext.check(w), "싸우는 동안에는 열지 않는다")


func test_claiming_the_seat_calls_sayra() -> void:
	var w := _built({"act3_claimed_seat": true, "sayra_took_oath": true, "sayra_in_party": true})
	assert_true(StoryNext.check(w))
	assert_eq(w["pending_dialogue"]["id"], "sayra_last")


func test_every_ending_leads_to_the_epilogue() -> void:
	for node: String in ["free_fell", "free_yielded", "keep", "erase", "vesperon", "rewritten", "shatter"]:
		var w := _built({"act3_vesperon_yielded": true} if node == "free_yielded" else {})
		_talk(w, "last_bell", null, [node])
		assert_true(Epilogue.due(w), node)
		var s := Epilogue.slides(w)
		assert_true(s[0].has("sky"), "%s: 세계 장면이 먼저" % node)
		assert_eq(s[-1]["who"], "player", "%s: 주인공 장면이 끝" % node)


func _obj_at(w: Dictionary, id: String) -> Vector2i:
	for c: Vector2i in w["grid"].all_cells():
		if str(w["grid"].object_at(c).get("id", "")) == id:
			return c
	return Vector2i(-1, -1)


func _beside(w: Dictionary, at: Vector2i) -> Vector2i:
	for d: Vector2i in [Vector2i(0, 1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, -1)]:
		if w["grid"].in_bounds(at + d) and not w["grid"].has_flag(at + d, "wall") and w["grid"].object_at(at + d).is_empty() and w["grid"].creature_at(at + d) == null:
			return at + d
	return at


func _sun_dice(king: Node) -> int:
	for a: Dictionary in king.get_meta("monster").get("actions", []):
		if str(a.get("id", "")) == "sun_blade":
			return int(str(a["damage"][-1]["dice"]).split("d")[0])
	return -1
