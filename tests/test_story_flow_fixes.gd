extends "res://tests/test_case.gd"
## 이야기 통주행(tools/sim_story.gd, 2026-12-24)에서 찾은 버그의 회귀 테스트:
##   되풀이 보상, 캠프 출구 막힘, 중립 인물을 뚫고 가는 길, 열쇠 없이 풀린 문, 숨은 문, 시체·남은 동료의 저장,
##   대화 없이 시작한 싸움으로 이겨도 이야기가 이어짐, 죽은 인물이 다음 맵에서 되살아남.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Exploration := preload("res://scripts/rules/exploration.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const PartyLeave := preload("res://scripts/rules/party_leave.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Secrets := preload("res://scripts/rules/secrets.gd")
const Quests := preload("res://scripts/rules/quests.gd")


func _built(map: String, flags: Dictionary = {}) -> Dictionary:
	return _own(WorldBuilder.build(map, {"story": {"flags": flags, "dialogue_tags": {}, "party": [], "gone": {}}}), flags)


func _own(b: Dictionary, flags: Dictionary = {}) -> Dictionary:
	for n: Node in b["nodes"]:
		own(n)
	own(b["world"]["grid"])
	var w: Dictionary = b["world"]
	if not w.has("flags"):
		w["flags"] = flags.duplicate()
	own(Exploration.new().setup(w, w["party"]))
	return w


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func _mate(id: String) -> Node:
	var c: Node = own(Builder.build(Builder.default_spec("fighter", 1))["creature"])
	c.name = id
	c.team = "party"
	return c


## 노드 하나로 바로 들어간다(대화 효과만 볼 때)
func _enter(w: Dictionary, id: String, npc: Node, node: String) -> void:
	var d: RefCounted = Dialogue.start(w, id, w["party"][0], npc)
	d.finished = false
	d._enter(node)


func test_dialogue_reward_is_given_once() -> void:
	var w := _built("vartan_march")
	var m := _by_id(w, "mio_mother")
	_enter(w, "bruna_mio", m, "refused_ok")
	var xp := int(w["xp"])
	assert_true(xp > 0, "첫 번은 경험치")
	_enter(w, "bruna_mio", m, "refused_ok")
	assert_eq(int(w["xp"]), xp, "다시 말을 걸어도 또 받지 않는다")


func test_settled_talk_does_not_reopen_the_choice() -> void:
	# [대화, 끝난 뒤의 플래그] — 정해진 일의 갈래를 다시 고르게 하지 않는다(모순된 플래그·되풀이 보상)
	for row: Array in [["bruna_mio", "bruna_voice_answered"], ["bruna_mio", "bruna_voice_refused"], ["tis_ida", "tis_widow_told"], ["tis_ida", "tis_widow_voiced"],
			["torvan_bors", "torvan_captain_spared"], ["torvan_bors", "torvan_captain_given"], ["tis_rowena", "tis_mother_let_go"], ["tis_rowena", "tis_mother_tricked"],
			["ashcloak_ambush", "ashcloak_truce"], ["goblin_toll", "goblin_toll_passed"], ["greyear_hollow", "goblins_resettled"], ["greyear_hollow", "goblins_sold"],
			["bandit_toll", "bandit_toll_passed"], ["gnomon_gate", "gate_open"], ["debt_collector", "debt_forged"], ["orso_toll", "orso_lied"],
			["iren_hospice", "iren_faith_kept"], ["iren_hospice", "iren_turned"], ["isern_maren", "isern_took_heir"]]:
		var data: Dictionary = RulesDB.get_entry("dialogue", row[0])
		var at := Dialogue.start_node({"flags": {row[1]: true}}, data)
		assert_true(at != str(data["start"]), "%s: %s 뒤에도 처음부터" % row)
		for n: Dictionary in data["nodes"]:
			if n["id"] == at:
				assert_true(n.get("effects", []).is_empty() and n.get("end", false), "%s/%s는 끝나는 한마디" % [row[0], at])


func test_marok_gives_one_shard() -> void:
	var w := _built("amber_fields", {"ashcloak_truce": true})
	var marok := _by_id(w, "marok")
	var d: RefCounted = Dialogue.start(w, "marok_camp", w["party"][0], marok)
	var before: int = d.options().size()
	d._enter("truce")
	d._enter("greet")
	assert_eq(d.options().size(), before - 1, "받은 뒤에는 새벽 조각 선택지가 없다")
	assert_eq(Interact.count(w, "dawn_shard"), 1)


func test_camp_exit_is_not_blocked_by_resting_companions() -> void:
	var party: Array = [_mate("p0"), _mate("p1"), _mate("p2"), _mate("p3")]
	var roster: Array = [_mate("r0"), _mate("r1"), _mate("r2"), _mate("r3")]
	var w := _own(Travel.enter("camp", party, {"roster": roster, "flags": {}}, "camp_entry"))
	var exits: Array = w["transitions"].map(func(t: Dictionary) -> Vector2i: return Vector2i(int(t["cell"][0]), int(t["cell"][1])))
	for c: Node in party + roster:
		assert_false(w["grid"].cell_of(c) in exits, "%s가 떠나는 칸에 선다" % c.name)
	w["explore"].move_to(party[0], exits[0])
	assert_true(w.has("pending_travel"), "캠프를 떠날 수 있다")


func test_walk_swaps_with_resting_companion_but_goes_around_neutrals() -> void:
	var w := make_world(["#.#", "#.#", "#.#", "..."])
	var a := _mate("a")
	var r := _mate("r")
	w["party"] = [a]
	w["roster"] = [r]
	w["grid"].place(a, Vector2i(1, 0))
	w["grid"].place(r, Vector2i(1, 1))
	var ex: Node = own(Exploration.new().setup(w, w["party"]))
	ex.move_to(a, Vector2i(1, 3))
	assert_eq(w["grid"].cell_of(a), Vector2i(1, 3), "좁은 길의 쉬는 동료와 자리를 바꾼다")
	var w2 := make_world([".....", ".....", "....."])
	var b := _mate("b")
	var npc: Node = make_creature()
	npc.team = "neutral"
	w2["party"] = [b]
	w2["grid"].place(b, Vector2i(0, 1))
	w2["grid"].place(npc, Vector2i(2, 1))
	var ex2: Node = own(Exploration.new().setup(w2, w2["party"]))
	ex2.move_to(b, Vector2i(4, 1))
	assert_eq(w2["grid"].cell_of(b), Vector2i(4, 1), "길 위의 중립 인물을 돌아간다")


func test_flag_unlock_opens_the_door_way() -> void:
	var w := make_world(["...", "...", "..."])
	w["grid"].place_object(Vector2i(1, 1), {"id": "gate", "art": "locked_door.wood_chained", "blocks_movement": true, "door": {"open": false},
		"lock": {"locked": true, "dc": 10, "locked_art": "locked_door.wood_chained", "unlocked_art": "locked_door.wood_unlocked"}})
	w["flags"] = {"f": true}
	w["markers"] = {}
	Quests._apply(w, "f", {"type": "unlock", "object": "gate"})
	var obj: Dictionary = w["grid"].object_at(Vector2i(1, 1))
	assert_false(obj["lock"]["locked"])
	var twin: Dictionary = obj.duplicate(true)
	load("res://scripts/rules/doors.gd").sync(w["grid"], Vector2i(1, 1))
	assert_eq(w["grid"].object_at(Vector2i(1, 1)), twin, "저장을 불러와 다시 맞춰도 같은 문이다")


func test_secret_with_plain_door_reveals() -> void:
	var w := make_world(["...", "...", "..."])
	var s := {"id": "d", "cell": [1, 1], "dc_find": 5, "door": true}
	w["secrets"] = [s]
	Secrets.hide_all(w["grid"], w["secrets"])
	Secrets.reveal(w, s)
	assert_true(load("res://scripts/rules/doors.gd").is_door(w["grid"].object_at(Vector2i(1, 1))), "door: true = 기본 문")


func test_corpse_stays_when_death_flag_hides_the_person() -> void:
	var w := _built("house_of_evening")
	var serei := _by_id(w, "serei")
	serei.dead = true
	serei.hp = 0
	w["explore"].record_story_deaths()
	assert_true(w["flags"].has("dead_serei"))
	assert_true(w["grid"].has_creature(serei), "죽는 순간 시체가 사라지지 않는다")
	var w2 := _own(SaveGame.rebuild(SaveGame.parse(JSON.stringify(SaveGame.snapshot(w)))))
	var s2 := _by_id(w2, "serei")
	assert_true(s2 != null and s2.dead, "불러와도 시체가 있다")


func test_picked_up_corpse_does_not_come_back_alive() -> void:
	var w := _built("ashbrook_vale")
	var gob := _by_id(w, "road_gob_a")
	gob.dead = true
	gob.hp = 0
	w["party"][0].abilities["str"] = 30
	assert_true(Interact.pick_up_corpse(w, w["party"][0], gob)["ok"])
	var w2 := _own(SaveGame.rebuild(SaveGame.parse(JSON.stringify(SaveGame.snapshot(w)))))
	assert_true(_by_id(w2, "road_gob_a") == null, "챙긴 시체가 산 채로 돌아오지 않는다")


func test_companion_who_stays_is_still_there_after_load() -> void:
	var w := _built("ashbrook_vale")
	var m: Node = w["party"][1]
	var who := str(m.name)
	var at: Vector2i = w["grid"].cell_of(m)
	assert_true(PartyLeave.leave(w, m, true))
	var w2 := _own(SaveGame.rebuild(SaveGame.parse(JSON.stringify(SaveGame.snapshot(w)))))
	for d: Node in w2.get("departed", []):
		own(d)
	var m2 := _by_id(w2, who)
	assert_true(m2 != null, "남은 동료가 사라지지 않는다")
	if m2 != null:
		assert_eq(m2.team, "neutral")
		assert_eq(w2["grid"].cell_of(m2), at)


func test_beating_odric_without_talk_saves_the_refugees() -> void:
	# 대화 없이 활로 시작한 싸움에서도 오드릭이 물러나면 국경이 열려야 한다(1막 진행 불가)
	var w := _built("vartan_march")
	load("res://scripts/rules/retreat.gd").retreat(w, _by_id(w, "odric"))
	assert_true(Dialogue.requires_met(w, RulesDB.get_entry("dialogue", "border_threshold")["on_enter"]["requires"]), "국경 대화가 열린다")


func test_killing_vesperon_without_talk_opens_the_last_bell() -> void:
	var w := _built("gnomon")
	var v := _by_id(w, "vesperon")
	v.dead = true
	v.hp = 0
	w["explore"].record_story_deaths()
	assert_true(Dialogue.requires_met(w, RulesDB.get_entry("dialogue", "last_bell")["on_flags"]["requires"]))


func test_attack_outside_combat_zones_still_starts_combat() -> void:
	var w := _built("vartan_march")
	var g := _by_id(w, "manor_guard_0")
	assert_true(w["grid"].zones(w["grid"].cell_of(g)).is_empty(), "구역 밖 경비")
	for o: Node in w["grid"].creatures():
		if o.faction == g.faction:
			o.team = "enemy"
	w["explore"].hostile_action(w["party"][0], g)
	assert_true(w["turns"].in_combat, "구역 밖의 적도 맞으면 싸운다")
	assert_true(g in w["turns"].order and w["party"][0] in w["turns"].order)
	assert_true(_by_id(w, "manor_guard_1") in w["turns"].order, "곁의 동료 경비도")


func test_every_enemy_stands_in_a_combat_zone() -> void:
	for m: Dictionary in RulesDB.entries("map"):
		if m["id"] in ["sandbox", "test_arena"]:
			continue
		# 정원 석상은 잠든 동안 같은 칸의 그림(figures)이 길을 막는다 — 깨어난 뒤로 본다
		var w := _built(str(m["id"]), {"garden_awake": true} if m["id"] == "amber_garden" else {})
		var g: Node = w["grid"]
		preload("res://scripts/rules/floods.gd").open_all(g, true)  # 물이 빠진 뒤에 나타나는 적(종골)
		var at := {}
		for c: Node in g.creatures():
			at[c] = g.cell_of(c)
		for sid: String in w.get("held_spawns", {}):
			at[w["held_spawns"][sid]["c"]] = w["held_spawns"][sid]["cell"]
		for c: Node in at:
			if c.team == "enemy" and c.has_meta("monster"):
				assert_false(g.zones(at[c]).is_empty(), "%s의 적 %s가 전투 구역 밖에 있다" % [m["id"], c.name])
				assert_false(g.blocks_movement(at[c]), "%s의 적 %s가 막힌 칸에 있다" % [m["id"], c.name])


func test_the_dead_do_not_reappear_on_the_next_map() -> void:
	assert_true(_by_id(_built("amber_fields", {"act1_refugees_given": true, "dead_orel": true}), "orel") == null, "바르탄에서 죽은 오렐")
	assert_true(_by_id(_built("vartan_march", {"dead_torvan": true, "dead_bruna": true}), "torvan") == null, "영입 전에 죽은 토르방")
	assert_true(_by_id(_built("ember_road", {"dead_isern": true}), "isern") == null)
	assert_true(_by_id(_built("vartan_march", {"torvan_captain_killed": true}), "bors") == null, "토르방이 갚은 보르스")
	var w := _built("ashbrook_vale")
	var t := _by_id(w, "torvan")
	t.dead = true
	w["explore"].record_story_deaths()
	assert_true(w["flags"].has("dead_torvan"), "영입 전 동료의 죽음을 적는다")


## 실패한 설득은 그 상대에게 다시 할 수 없다(2026-12-24 — BG3처럼 한 번뿐)
func test_failed_check_is_gone_for_that_npc() -> void:
	var w := make_world(["...."])
	var p := make_creature({"team": "party", "abilities": {"cha": 1}})
	var npc := make_creature({"team": "neutral"})
	npc.name = "sayra"
	w["grid"].place(p, Vector2i(0, 0))
	w["grid"].place(npc, Vector2i(1, 0))
	w["party"] = [p]
	var D := preload("res://scripts/rules/dialogue.gd")
	var d: RefCounted = D.start(w, "ashcloak_ambush", p, npc)
	var pick := func(x: RefCounted) -> Array: return x.options().filter(func(o: Dictionary) -> bool: return o["kind"] == "check")
	assert_eq(pick.call(d).size(), 1, "위협 하나")
	d.choose(pick.call(d)[0]["index"], {"result": {"success": false, "total": 1}})
	npc.team = "neutral"
	var again: RefCounted = D.start(w, "ashcloak_ambush", p, npc)
	assert_eq(pick.call(again).size(), 0, "실패한 위협은 사라진다")
	npc.name = "other"
	assert_eq(pick.call(D.start(w, "ashcloak_ambush", p, npc)).size(), 1, "다른 상대에게는 할 수 있다")
