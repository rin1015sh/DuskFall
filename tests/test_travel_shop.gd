extends "res://tests/test_case.gd"
## 맵 이동·캠프·상점(구현 어려운 것 묶음 3).

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _own_all(b: Dictionary) -> void:
	for n: Node in b["nodes"]:
		own(n)


func test_travel_to_camp_and_back_keeps_state() -> void:
	var b := WorldBuilder.build("ashbrook_vale")
	_own_all(b)
	var w: Dictionary = b["world"]
	var party: Array = b["party"]
	var gob: Node = b["foes"].filter(func(c: Node) -> bool: return c.name == "road_gob_a")[0]
	gob.dead = true
	party[0].inventory["gold"] = 123
	w["stash"] = {"honeyed_ham": 7}
	w["return_to"] = {"map": "ashbrook_vale", "cell": [79, 133]}
	var carry := Travel.leave(w)
	for c: Node in party:
		w["grid"].remove(c)
	var camp := Travel.enter("camp", party, carry, "camp_entry")
	_own_all(camp)
	assert_eq(camp["world"]["map_id"], "camp")
	assert_eq(int(party[0].inventory["gold"]), 123, "캐릭터가 소지품을 들고 간다")
	assert_eq(int(camp["world"]["stash"]["honeyed_ham"]), 7, "캠프 보관함도 따라온다")
	assert_true(camp["world"]["grid"].has_creature(party[0]))
	assert_eq(camp["foes"].size(), 1, "캠프지기")
	var back_carry := Travel.leave(camp["world"])
	for c: Node in party:
		camp["world"]["grid"].remove(c)
	var back := Travel.enter("ashbrook_vale", party, back_carry, "return")
	_own_all(back)
	var g2: Node = back["world"]["grid"]
	assert_eq(g2.cell_of(party[0]), Vector2i(79, 133), "떠난 자리로 돌아온다")
	var gob2: Node = back["foes"].filter(func(c: Node) -> bool: return c.name == "road_gob_a")[0]
	assert_true(gob2.dead, "쓰러뜨린 적은 그대로")
	load("res://scripts/rules/spellcasting.gd").instances.clear()


func test_shop_buy_sell_stock_limit() -> void:
	var buyer := make_creature({"team": "party"})
	buyer.inventory = {"gold": 200}
	var w := {"party": [buyer]}
	var rows: Array = Shop.stock(w, "camp_quartermaster")
	assert_true(rows.size() >= 4)
	assert_eq(Shop.buy_price("camp_quartermaster", "honeyed_ham"), 25, "꿀 햄 10gp × 2.5")
	assert_true(Shop.buy(w, "camp_quartermaster", "potion_of_healing")["ok"])
	assert_eq(int(buyer.inventory["gold"]), 175, "사는 캐릭터의 금화(BG3 값 10 × 2.5)")
	assert_eq(int(buyer.inventory["potion_of_healing"]), 1)
	var got: Array = []
	var on_gain := func(_c: Object, item: String, n: int) -> void: got.append([item, n])
	EventBus.on_item_gained.connect(on_gain)
	assert_true(Shop.sell(w, "camp_quartermaster", "potion_of_healing")["ok"])
	EventBus.on_item_gained.disconnect(on_gain)
	assert_eq(int(buyer.inventory["gold"]), 179, "되팔기 10 ÷ 2.5 = 4")
	assert_true(got.has(["gold", 4]), "판 금화 알림(감사 P3)")
	for i in 4:
		Shop.buy(w, "camp_quartermaster", "honeyed_ham")
	assert_false(Shop.buy(w, "camp_quartermaster", "honeyed_ham")["ok"], "재고 제한")


func test_shop_price_bg3_formula() -> void:
	# 2026-12-13 거래 배율 BG3: P = max(1, 2.5 − 설득 × 0.1 − 난이도 − 태도 × 0.005), 사기 × P, 팔기 ÷ P
	var c := make_creature({"team": "party", "abilities": {"str": 10, "dex": 10, "con": 10, "int": 10, "wis": 10, "cha": 18}})
	c.name = "talker"
	var w := {"party": [c], "options": {"difficulty": "normal"}}
	c.skill_bonuses = {}
	assert_near(Shop.price_mod(w, "camp_quartermaster"), 2.5, 0.001, "설득 0")
	assert_near(Shop.price_mod(w, "camp_quartermaster", c), 2.1, 0.001, "매력 +4")
	c.skill_bonuses = {"persuasion": 4}
	assert_near(Shop.price_mod(w, "camp_quartermaster", c), 1.7, 0.001, "설득 +8")
	assert_eq(Shop.buy_price("camp_quartermaster", "potion_of_healing", w, c), 17, "10 × 1.7")
	assert_eq(Shop.sell_price("camp_quartermaster", "potion_of_healing", w, c), 5, "10 ÷ 1.7 = 5.9 → 5")
	w["options"]["difficulty"] = "hard"
	assert_near(Shop.price_mod(w, "camp_quartermaster", c), 2.2, 0.001, "어려움 +0.5")
	w["shop_attitude"] = {"camp_quartermaster": {"talker": 100}}
	assert_near(Shop.price_mod(w, "camp_quartermaster", c), 1.7, 0.001, "태도 100 = −0.5")
	w["options"]["difficulty"] = "normal"
	c.skill_bonuses = {"persuasion": 20}
	assert_near(Shop.price_mod(w, "camp_quartermaster", c), 1.0, 0.001, "하한 1")
	assert_eq(Shop.buy_price("camp_quartermaster", "potion_of_healing", w, c), Shop.sell_price("camp_quartermaster", "potion_of_healing", w, c), "P = 1이면 판 값에 되산다")


func test_camp_keeper_dialogue_revive_and_shop() -> void:
	var w := make_world(["....."])
	var c := make_creature({"team": "party", "is_player_character": true, "hp_max": 10})
	var dead := make_creature({"team": "party", "is_player_character": true, "hp_max": 10})
	dead.dead = true
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c, dead]
	c.inventory = {"gold": 250}
	var d: RefCounted = Dialogue.start(w, "camp_keeper", c)
	d.choose(0)
	assert_false(dead.dead, "부활(200gp)")
	assert_eq(int(c.inventory["gold"]), 50)
	d.choose(0)
	assert_false(d.choose(1)["ok"], "금화 100이 없으면 재분배를 못 고른다")
	d.choose(2)
	assert_eq(w["pending_ui"], {"shop": "camp_quartermaster"})
	c.inventory["gold"] = 150
	var d2: RefCounted = Dialogue.start(w, "camp_keeper", c)
	d2.choose(1)
	assert_eq(w["pending_ui"], {"respec": c}, "재분배는 말하는 사람이 — 값은 화면에서 고른 뒤 Rest.respec이 받는다")
	assert_eq(int(c.inventory["gold"]), 150)
	var cc: Control = own(load("res://scenes/ui/character_creation.tscn").instantiate())
	(Engine.get_main_loop() as SceneTree).root.add_child(cc)
	cc.start_respec({"class": "wizard", "species": "elf", "background": "sage", "name": {"ko": "옛 이름", "en": "Old"}})
	assert_eq(cc.model.spec["name"]["ko"], "옛 이름", "재분배 화면은 옛 이름·종족·배경을 채운다")
	assert_eq(cc.model.spec["species"], "elf")
	assert_eq(cc.model.spec["class"], "wizard")


func test_merchant_gold_limits_selling_and_refills_on_long_rest() -> void:
	# BG3 상인 금화(감사 D-5): 팔면 상인 금화가 줄고, 모자라면 못 판다. 사면 늘고, 긴 휴식에 처음 값으로.
	var b := WorldBuilder.build("ashbrook_vale")
	_own_all(b)
	var w: Dictionary = b["world"]
	var c: Node = b["party"][0]
	var base := Shop.merchant_gold(w, "camp_quartermaster")
	assert_true(base > 0, "보급관은 금화가 정해져 있다")
	c.inventory["plate_armor"] = 20
	var got := 0
	var refused := false
	for i in 20:
		var r: Dictionary = Shop.sell(w, "camp_quartermaster", "plate_armor", c)
		if not r["ok"]:
			refused = true
			assert_eq(int(c.inventory.get("plate_armor", 0)), 20 - i, "못 팔면 물건이 그대로")
			break
		got += int(r["price"])
	assert_true(refused, "상인 금화가 떨어지면 못 판다")
	assert_true(got <= base, "상인 금화보다 많이 받지 못한다")
	assert_eq(Shop.merchant_gold(w, "camp_quartermaster"), base - got)
	c.inventory["gold"] = 200
	var p: int = Shop.buy(w, "camp_quartermaster", "potion_of_healing", c)["price"]
	assert_eq(Shop.merchant_gold(w, "camp_quartermaster"), base - got + p, "사면 상인 금화가 는다")
	Shop.restock(w)
	assert_eq(Shop.merchant_gold(w, "camp_quartermaster"), base, "긴 휴식에 다시 찬다")


func test_party_wiped_outside_combat() -> void:
	# 감사 D-17: 탐험 중 함정·낙하로 전원이 쓰러져도 게임 오버가 없었다
	var Rest := load("res://scripts/rules/rest.gd")
	var a := make_creature({"team": "party", "hp_max": 10})
	var b := make_creature({"team": "party", "hp_max": 10})
	assert_false(Rest.party_wiped([a, b]))
	a.hp = 0
	assert_false(Rest.party_wiped([a, b]), "한 명이라도 서 있으면 아님")
	b.dead = true
	assert_true(Rest.party_wiped([a, b]), "쓰러짐 + 죽음 = 전멸")
	assert_false(Rest.party_wiped([]), "빈 파티(시작 화면)는 아님")


func test_sold_item_can_be_bought_back() -> void:
	# 감사 E4: 원래 재고에 없던 물건을 팔면 상점 목록에 안 보여 되살 수 없었다
	var buyer := make_creature({"team": "party"})
	buyer.inventory = {"gold": 100, "greatclub": 1}
	var w := {"party": [buyer]}
	assert_true(Shop.sell(w, "camp_quartermaster", "greatclub")["ok"])
	var rows: Array = Shop.stock(w, "camp_quartermaster").filter(func(r: Dictionary) -> bool: return r["item"] == "greatclub")
	assert_eq(rows.size(), 1, "판 곤봉이 목록에 보인다")
	assert_eq(int(rows[0]["count"]), 1)
	buyer.inventory["gold"] = 100
	assert_true(Shop.buy(w, "camp_quartermaster", "greatclub")["ok"], "되산다")
	assert_eq(int(buyer.inventory.get("greatclub", 0)), 1)


## 2026-12-13 사용자 결정: 상점 마법 물품은 진행(파티 레벨)에 따라 높은 등급이 열린다 — 1~4 일반·고급, 5 희귀, 9 매우 희귀, 전설 없음
func test_shop_magic_by_progress() -> void:
	var Prog := load("res://scripts/rules/progression.gd")
	var w := {"party": [make_creature({"team": "party"})], "xp": 0}
	var rar := func(rows: Array) -> Array:
		var out: Array = []
		for r: Dictionary in rows:
			var e := Shop.entry(str(r["item"]))
			if str(e.get("category", "")) == "magic" and not out.has(str(e["rarity"])):
				out.append(str(e["rarity"]))
		return out
	var rows: Array = Shop.stock(w, "camp_quartermaster")
	var magic: Array = w["shop_magic"]["camp_quartermaster"]["items"]
	assert_eq(magic.filter(func(i: String) -> bool: return str(Shop.entry(i).get("category", "")) == "magic").size(), 3, "보급관은 마법 물품 3칸")
	for r: String in rar.call(rows):
		assert_true(r in ["common", "uncommon"], "1레벨은 일반·고급만: " + r)
	assert_false(rows.any(func(r: Dictionary) -> bool: return r.get("sold_back", false)), "진열품은 되사기 표시가 아니다")
	Shop.stock(w, "camp_quartermaster")
	assert_eq(w["shop_magic"]["camp_quartermaster"]["items"], magic, "같은 단계·휴식이면 그대로")
	w["xp"] = 0
	while Prog.level_for(int(w["xp"])) < 5:
		w["xp"] = int(w["xp"]) + 100
	rows = Shop.stock(w, "camp_quartermaster")
	assert_true("rare" in rar.call(rows), "5레벨: 희귀가 나온다")
	assert_false("very_rare" in rar.call(rows) or "legendary" in rar.call(rows))
	for old: String in magic:
		if not old in w["shop_magic"]["camp_quartermaster"]["items"]:
			assert_eq(int(w["shop_stock"]["camp_quartermaster"].get(old, 0)), 0, "지난 진열은 빠진다: " + old)
	var before: Array = w["shop_magic"]["camp_quartermaster"]["items"].duplicate()
	Shop.restock(w)
	Shop.stock(w, "camp_quartermaster")
	assert_eq(w["shop_magic"]["camp_quartermaster"]["items"], before, "긴 휴식으로는 바뀌지 않는다")
	w["bell"] = 2
	Shop.stock(w, "camp_quartermaster")
	assert_true(w["shop_magic"]["camp_quartermaster"]["items"] != before, "종이 울리면 새로 고른다")
	while Prog.level_for(int(w["xp"])) < 9:
		w["xp"] = int(w["xp"]) + 500
	assert_true("very_rare" in rar.call(Shop.stock(w, "camp_quartermaster")), "9레벨: 매우 희귀")
