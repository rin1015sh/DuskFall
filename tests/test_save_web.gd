extends "res://tests/test_case.gd"
## 저장 v2(2026-12-11): 세계 전체 저장·다른 맵 불러오기·캠프에서 쉬는 동료·표면·JSON 왕복(웹 IndexedDB와 같은 글).

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")


func _own_all(b: Dictionary) -> void:
	for n: Node in b["nodes"]:
		own(n)


## JSON으로 쓰고 다시 읽은 저장(파일·브라우저 저장소와 같은 경로)
func _roundtrip(snap: Dictionary) -> Dictionary:
	return SaveGame.parse(JSON.stringify(snap))


func test_world_keys_cover_travel_carry() -> void:
	for k: String in Travel.CARRY:
		if k == "roster":
			continue  # 동료는 생물로 따로 저장
		assert_true(k in SaveGame.WORLD_KEYS, "맵 이동이 들고 가는 '%s'도 저장해야 한다" % k)


func test_rebuild_other_map_keeps_world() -> void:
	var b := WorldBuilder.build("fallen_watch")
	_own_all(b)
	var w: Dictionary = b["world"]
	var party: Array = b["party"]
	party[0].inventory["gold"] = 321
	party[1].hp = 3
	Shop.stock(w, "camp_quartermaster")
	w["shop_stock"]["camp_quartermaster"]["honeyed_ham"] = 0  # 다 사 감
	var gob: Node = b["foes"].filter(func(c: Node) -> bool: return c.name == "cave_gob_a")[0]
	gob.dead = true
	# 캠프에 갔다가(맵 상태 맡김) 캠프에서 저장
	w["return_to"] = {"map": "fallen_watch", "cell": [6, 6]}
	var carry := Travel.leave(w)
	for c: Node in party:
		w["grid"].remove(c)
	var camp := Travel.enter("camp", party, carry, "camp_entry")
	_own_all(camp)
	var snap := _roundtrip(SaveGame.snapshot(camp["world"]))
	assert_false(snap.is_empty(), "JSON 왕복")
	assert_true(snap["world"]["map_states"].has("fallen_watch"), "다른 맵 상태도 저장")
	assert_false(snap["world"]["map_states"]["fallen_watch"]["world"].has("map_states"), "맵 상태가 겹겹이 커지지 않는다")
	# 새로 짓기(시작 화면 '이어하기'와 같은 경로)
	var r := SaveGame.rebuild(snap)
	_own_all(r)
	var w2: Dictionary = r["world"]
	assert_eq(w2["map_id"], "camp")
	assert_eq(r["party"].size(), party.size(), "파티 수")
	assert_eq(str(r["party"][0].name), str(party[0].name))
	assert_eq(int(r["party"][0].inventory["gold"]), 321, "소지품")
	assert_eq(r["party"][1].hp, 3, "HP")
	assert_eq(int(w2["shop_stock"]["camp_quartermaster"]["honeyed_ham"]), 0, "상점 재고(불러와도 다시 차지 않는다)")
	assert_eq(w2["return_to"]["map"], "fallen_watch", "캠프에서 돌아갈 자리")
	# 돌아가면 쓰러뜨린 적은 그대로
	var carry2 := Travel.leave(w2)
	for c: Node in r["party"]:
		w2["grid"].remove(c)
	var back := Travel.enter("fallen_watch", r["party"], carry2, "return")
	_own_all(back)
	var gob2: Node = back["foes"].filter(func(c: Node) -> bool: return c.name == "cave_gob_a")[0]
	assert_true(gob2.dead, "맵 상태가 불러오기를 거쳐도 남는다")
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_resting_companion_and_surfaces_saved() -> void:
	var b := WorldBuilder.build("fallen_watch")
	_own_all(b)
	var w: Dictionary = b["world"]
	var comp: Node = Builder.build(Builder.default_spec("wizard", 1))["creature"]
	own(comp)
	comp.name = "resting_wizard"
	comp.team = "party"
	comp.inventory["gold"] = 77
	w["roster"].append(comp)  # 캠프에서 쉬는 동료(맵에 없음)
	var g: Node = w["grid"]
	var cell: Vector2i = g.cell_of(b["party"][0]) + Vector2i(1, 0)
	g.set_surface(cell, {"id": "grease", "turns_left": 4, "source": b["party"][0], "dc": 13})
	var snap := _roundtrip(SaveGame.snapshot(w))
	var r := SaveGame.rebuild(snap)
	_own_all(r)
	var w2: Dictionary = r["world"]
	assert_eq(w2["roster"].size(), 1, "쉬는 동료도 저장")
	assert_eq(str(w2["roster"][0].name), "resting_wizard")
	assert_eq(int(w2["roster"][0].inventory["gold"]), 77)
	assert_eq(w2["grid"].surface_id(cell), "grease", "표면")
	assert_eq(int(w2["grid"].surface(cell)["turns_left"]), 4)
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_carried_torch_survives_load() -> void:
	# 맵 자리의 횃불(fallen_watch 전사)은 파티를 저장 명세로 다시 만들 때 사라졌었다
	var b := WorldBuilder.build("fallen_watch")
	_own_all(b)
	var w: Dictionary = b["world"]
	var fighter: Node = null
	for src: Dictionary in w["grid"].light_sources:
		if src.get("creature") != null:
			fighter = src["creature"]
	assert_true(fighter != null, "fallen_watch 전사는 횃불을 든다")
	var r := SaveGame.rebuild(_roundtrip(SaveGame.snapshot(w)))
	_own_all(r)
	var held := false
	for src: Dictionary in r["world"]["grid"].light_sources:
		if src.get("creature") is Node and str(src["creature"].name) == str(fighter.name):
			held = src["creature"] in r["world"]["party"] and int(src["bright"]) == 4
	assert_true(held, "불러온 뒤에도 같은 사람이 횃불을 든다")
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_old_v1_save_still_reads() -> void:
	var b := WorldBuilder.build("fallen_watch")
	_own_all(b)
	var snap := _roundtrip(SaveGame.snapshot(b["world"]))
	snap["version"] = 1
	snap.erase("surfaces")
	var r := SaveGame.rebuild(_roundtrip(snap))
	_own_all(r)
	assert_eq(r["world"]["map_id"], "fallen_watch")
	assert_eq(r["party"].size(), b["party"].size())
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_parse_rejects_non_save() -> void:
	assert_true(SaveGame.parse("").is_empty())
	assert_true(SaveGame.parse("{\"a\": 1}").is_empty())
	assert_true(SaveGame.parse("not json").is_empty())


func test_write_read_file_atomic() -> void:
	var b := WorldBuilder.build("fallen_watch")
	_own_all(b)
	var snap := SaveGame.snapshot(b["world"])
	snap["meta"] = SaveGame.header(b["world"])
	assert_eq(SaveGame.write_snap("zz_test", snap), OK)
	assert_false(FileAccess.file_exists(SaveGame.path_of("zz_test") + ".tmp"), "임시 파일이 남지 않는다")
	var back := SaveGame.read("zz_test")
	assert_eq(back["meta"]["map_id"], "fallen_watch")
	SaveGame.delete("zz_test")
	assert_false(FileAccess.file_exists(SaveGame.path_of("zz_test")))
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_shop_prices_weapons_and_armor() -> void:
	# 전에는 item 표만 봐서 무기·갑옷이 1gp였다(감사 2026-12-09 D-4)
	assert_true(Shop.sell_price("camp_quartermaster", "longsword") > 1, "장검")
	assert_true(Shop.sell_price("camp_quartermaster", "plate_armor") > 100, "판금")
	assert_true(Shop.sellable("longsword"))
	assert_false(Shop.sellable("gold"))
