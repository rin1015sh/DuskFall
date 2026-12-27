extends "res://tests/test_case.gd"
## 놀던 중 저장(2026-12-27 저장 점검): 소환수·불려 온 적·긴 휴식까지 가는 것·내성 주문이 남긴 상태가 불러온 뒤에도 맞는지.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Summon := preload("res://scripts/rules/effects/summon.gd")
const Features := preload("res://scripts/rules/features.gd")


func _own_all(b: Dictionary) -> Dictionary:
	for n: Node in b["nodes"]:
		own(n)
	return b


func _start() -> Dictionary:
	return _own_all(WorldBuilder.build("ashbrook_vale"))


## JSON 글로 쓰고 읽어 새 세계로(파일과 같은 길). 게임을 껐다 켠 것처럼 주문 번호도 비운다.
func _again(w: Dictionary) -> Dictionary:
	var text := JSON.stringify(SaveGame.snapshot(w))
	for id: Variant in Spellcasting.instances.keys():
		Spellcasting.end_instance(id)
	return _own_all(SaveGame.rebuild(SaveGame.parse(text)))["world"]


func _find(w: Dictionary, n: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == n:
			return c
	return null


func _cast_script(w: Dictionary, c: Node, sid: String, slot: int) -> Dictionary:
	var spell := RulesDB.get_entry("spell", sid)
	var inst: Dictionary = Spellcasting.new_instance(w, c, spell, slot)
	return Features.run(spell["script"], {"self": c, "world": w, "instance": inst, "aim": w["grid"].cell_of(c), "spell": spell, "slot": slot, "opts": {}})


func test_summons_survive_load_until_long_rest() -> void:
	var w: Dictionary = _start()["world"]
	var c: Node = w["party"][0]
	var steed: Node = _cast_script(w, c, "find_steed", 4)["summon"]
	var owl: Node = _cast_script(w, c, "find_familiar", 1)["summon"]
	own(steed)
	own(owl)
	steed.hp -= 7
	var want := [steed.hp, steed.hp_max, steed.ac_base, w["grid"].cell_of(steed)]
	var dmg: String = steed.get_meta("monster")["actions"][0]["damage"][0]["dice"]
	var w2 := _again(w)
	var s2 := _find(w2, str(steed.name))
	var o2 := _find(w2, str(owl.name))
	assert_true(s2 != null and o2 != null, "소환수가 불러온 뒤에도 있다")
	if s2 == null or o2 == null:
		return
	assert_eq([s2.hp, s2.hp_max, s2.ac_base, w2["grid"].cell_of(s2)], want, "HP·AC·자리")
	assert_eq(s2.get_meta("monster")["actions"][0]["damage"][0]["dice"], dmg, "슬롯으로 고친 피해")
	assert_eq(s2.get_meta("summoner"), w2["party"][0], "부른 이는 새 세계의 그 사람")
	assert_eq(s2.team, "party")
	assert_eq(o2.altitude, 1, "올빼미는 떠 있다")
	var w3 := _again(w2)
	assert_true(_find(w3, str(steed.name)) != null, "두 번 저장해도 그대로")
	var o4: Node = own(_cast_script(w3, w3["party"][0], "find_familiar", 1)["summon"])
	var names: Array = w3["grid"].creatures().map(func(x: Node) -> String: return str(x.name))
	assert_eq(names.count(str(o4.name)), 1, "새로 부른 소환수의 이름이 겹치지 않는다")
	for f: Callable in w3["on_long_rest"]:
		f.call()
	assert_true(_find(w3, str(steed.name)) == null and _find(w3, str(owl.name)) == null, "긴 휴식에 사라진다")


func test_reinforcement_survives_load() -> void:
	# 싸움에 불려 온 적은 맵 데이터에 없다 — 도망쳐 저장하고 불러오면 사라졌다
	var w: Dictionary = _start()["world"]
	var m: Node = load("res://scripts/rules/monster_factory.gd").spawn("goblin_warrior")
	own(m)
	m.name = "wave_x"
	m.set_meta("home_zone", "somewhere")
	w["grid"].place(m, Summon._free_cell_near(w["grid"], w["grid"].cell_of(w["party"][0])), 1)
	w["summons"] = [m]
	m.hp = 3
	var w2 := _again(w)
	var m2 := _find(w2, "wave_x")
	assert_true(m2 != null and m2.hp == 3 and m2.team == "enemy" and str(m2.get_meta("home_zone")) == "somewhere")


func test_goodberry_does_not_multiply() -> void:
	var w: Dictionary = _start()["world"]
	var c: Node = w["party"][0]
	_cast_script(w, c, "goodberry", 1)
	assert_eq(int(c.inventory["goodberry"]), 10)
	var w2 := _again(_again(w))
	assert_eq(int(w2["party"][0].inventory["goodberry"]), 10, "불러올 때마다 늘지 않는다")


func test_until_long_rest_gifts_survive_load() -> void:
	var w: Dictionary = _start()["world"]
	var c: Node = w["party"][0]
	c.set_meta("temp_skills", ["arcana"])
	c.skill_bonuses["arcana"] = c.proficiency_bonus
	c.set_meta("temp_senses", ["see_invisible"])
	c.senses.append("see_invisible")
	c.set_meta("base_darkvision", c.darkvision_tiles)
	c.darkvision_tiles = 24
	c.active_set = "ranged"
	var c2: Node = _again(w)["party"][0]
	assert_true(c2.skill_bonuses.has("arcana") and c2.senses.has("see_invisible") and c2.darkvision_tiles == 24)
	assert_eq(c2.active_set, "ranged", "든 무기 묶음")


## 내성 주문이 남긴 상태: 옛 주문 번호를 떼고 긴 휴식까지. 번호가 남으면 새 주문이 끝날 때 같이 걷힌다.
func test_unlinked_effect_lasts_until_rest() -> void:
	var w: Dictionary = _start()["world"]
	var c: Node = w["party"][0]
	var foe: Node = w["party"][1]
	var spell := RulesDB.get_entry("spell", "bane")
	var inst: Dictionary = Spellcasting.new_instance(w, c, spell, 1)
	inst["targets"] = [foe]
	foe.apply_condition("frightened", -1, c, {"instance": inst["id"]})
	var f2: Node = _again(w)["party"][1]
	var x: Dictionary = f2.condition_instance("frightened")
	assert_false(x.get("params", {}).has("instance"), "옛 주문 번호가 없다")
	assert_true(x.get("until_long_rest", false))


func test_save_that_cannot_be_built_is_refused() -> void:
	var snap := SaveGame.snapshot(_start()["world"])
	var bad: Dictionary = snap.duplicate(true)
	bad["world"]["map_id"] = "no_such_map"
	assert_true(SaveGame.parse(JSON.stringify(bad)).is_empty(), "모르는 맵")
	bad = snap.duplicate(true)
	bad["party"] = []
	assert_true(SaveGame.parse(JSON.stringify(bad)).is_empty(), "파티가 없는 저장")
	assert_false(SaveGame.parse(JSON.stringify(snap)).is_empty())


## 게임 도중 불러온 뒤 저장한 파일은 이름이 "@Node@…"로 깨져 열리지 않았다 — 되살린다
func test_broken_names_are_repaired() -> void:
	var w: Dictionary = _start()["world"]
	var foes: Array = w["grid"].creatures().filter(func(c: Node) -> bool: return c.team == "enemy")
	foes[0].dead = true
	foes[0].hp = 0
	var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
	var order: Array = w["party"] + _foes_in_order("ashbrook_vale", w)
	var names := {}
	for i in order.size():
		names[str(order[i].name)] = "@Node@%d" % (990 + i * 7)
	var hurt: Dictionary = snap.duplicate(true)
	hurt["creatures"] = {}
	for n: String in snap["creatures"]:
		hurt["creatures"][names.get(n, n)] = snap["creatures"][n]
	hurt["party"] = snap["party"].map(func(n: String) -> String: return names[n])
	assert_true(str(hurt["party"][0]).begins_with("@Node@"))
	var r := _own_all(SaveGame.rebuild(SaveGame.parse(JSON.stringify(hurt))))
	assert_eq(r["party"].size(), w["party"].size(), "파티가 모두 돌아온다")
	var dead := _find(r["world"], str(foes[0].name))
	assert_true(dead != null and dead.dead, "쓰러뜨린 적은 쓰러진 채로")
	var a: Array = w["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	var b: Array = r["world"]["grid"].creatures().map(func(c: Node) -> String: return str(c.name))
	a.sort()
	b.sort()
	assert_eq(b, a, "이름이 모두 제자리")


## 동료는 명세의 이름으로 제 이름을 되찾는다
func test_broken_companion_name_is_repaired() -> void:
	var w: Dictionary = _start()["world"]
	var isern := _find(w, "isern")
	load("res://scripts/rules/progression.gd").recruit(w, isern)
	w.get_or_add("flags", {})["isern_recruited"] = true
	var snap: Dictionary = JSON.parse_string(JSON.stringify(SaveGame.snapshot(w)))
	snap["creatures"]["@Node@77"] = snap["creatures"]["isern"]
	snap["creatures"].erase("isern")
	for k: String in ["party", "roster"]:
		snap[k] = snap[k].map(func(n: String) -> String: return "@Node@77" if n == "isern" else n)
	var r := SaveGame.parse(JSON.stringify(snap))
	assert_true("isern" in r["party"] + r["roster"] and r["creatures"].has("isern"))


func _foes_in_order(map_id: String, w: Dictionary) -> Array:
	var b := _own_all(WorldBuilder.build(map_id))
	return b["foes"].map(func(c: Node) -> Node: return _find(w, str(c.name)))


## 전투 뒤 끌 때 죽던 것: 지속 주문이 남은 채 끝나도 정적 목록이 비워진다(event_bus._exit_tree)
func test_quit_clears_spell_instances() -> void:
	var w: Dictionary = _start()["world"]
	var kept: Dictionary = Spellcasting.instances
	Spellcasting.new_instance(w, w["party"][0], RulesDB.get_entry("spell", "bless"), 1)
	var bus: Node = load("res://scripts/rules/event_bus.gd").new()
	bus._exit_tree()
	bus.free()
	assert_true(Spellcasting.instances.is_empty())
	kept.clear()


## 맵이 고쳐져 저장된 자리가 허공·벽이 됐으면 가까운 땅에 선다(언덕길 자연 지형 길)
func test_party_saved_on_lost_ground_lands_nearby() -> void:
	var w: Dictionary = _own_all(WorldBuilder.build("ember_road"))["world"]
	var snap: Dictionary = SaveGame.parse(JSON.stringify(SaveGame.snapshot(w)))
	var who := str(w["party"][0].name)
	snap["creatures"][who]["cell"] = [48, 77]  # 옛 협곡 바닥 — 지금은 허공
	var w2: Dictionary = _own_all(SaveGame.rebuild(snap))["world"]
	var g: Node = w2["grid"]
	var c: Vector2i = g.cell_of(_find(w2, who))
	assert_true(w["grid"].has_flag(Vector2i(48, 77), "impassable"), "허공 칸")
	assert_false(g.has_flag(c, "impassable") or g.has_flag(c, "wall"), "설 수 있는 칸 %s" % c)
	assert_true(Vector2(c - Vector2i(48, 77)).length() < 6.0, "가까운 칸 %s" % c)
