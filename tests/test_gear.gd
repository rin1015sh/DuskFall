extends "res://tests/test_case.gd"
## 모험 장비(SRD): 산·연금술사의 불·성수는 공격 하나 대신 던져 민첩 내성(8 + 민첩 + 숙련), 기름은 기름 표면,
## 마름쇠·쇠구슬은 행동으로 뿌려 표면(들어가면 내성).

const Builder := preload("res://scripts/rules/character_builder.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Combat := preload("res://scripts/rules/combat.gd")


func _rogue() -> Node:
	return own(Builder.build(Builder.default_spec("rogue", 5))["creature"])


func test_throw_replaces_attack() -> void:
	var w := make_world([".......", "......."])
	var r := _rogue()
	var foe := make_creature({"team": "enemy", "hp_max": 40, "abilities": {"dex": 1}})
	var zombie := make_creature({"team": "enemy", "hp_max": 40, "abilities": {"dex": 1}, "creature_type": "undead"})
	w["grid"].place(r, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	w["grid"].place(zombie, Vector2i(3, 1))
	r.inventory = {"alchemists_fire": 1, "holy_water": 2}
	r.reset_turn()
	assert_true("throw_item:alchemists_fire" in Actions.list_for(w, r)["items"])
	var res: Dictionary = Actions.execute(w, r, "throw_item:alchemists_fire", Vector2i(3, 0))
	assert_true(res.get("ok", false), str(res))
	assert_true(foe.has_condition("burning") and zombie.has_condition("burning"), "BG3: 반경 2칸 안 모두 연소(내성 없음)")
	assert_eq(w["grid"].surface_id(Vector2i(3, 0)), "fire", "불 표면")
	assert_false(r.inventory.has("alchemists_fire"), "하나 썼다")
	assert_eq(int(r.turn["attacks_left"]), r.attacks_per_action - 1, "공격 하나를 썼다(남은 공격으로 계속)")
	r.reset_turn()
	Actions.execute(w, r, "throw_item:holy_water", Vector2i(6, 1))  # 반경 밖
	assert_true(foe.hp == 40 and zombie.hp == 40 and r.inventory["holy_water"] == 1, "반경 밖이면 아무도 안 맞음(던지면 사라짐)")
	r.reset_turn()
	Dice.force([1, 6, 6, 6])
	Actions.execute(w, r, "throw_item:holy_water", Vector2i(3, 1))
	assert_eq(zombie.hp, 40 - 18, "언데드 3d6 광휘(BG3, DC 13)")
	assert_eq(foe.hp, 40, "악마·언데드가 아니면 그대로")
	assert_eq(Combat.throw_gear(w, r, "acid_vial", Vector2i(3, 0))["ok"], false, "없는 것은 못 던진다")


func test_spread_and_oil() -> void:
	var w := make_world([".......", ".......", "......."])
	var r := _rogue()
	var foe := make_creature({"team": "enemy", "hp_max": 40, "abilities": {"dex": 1}})
	w["grid"].place(r, Vector2i(0, 0))
	# 뿌리는 물건(use.spread) 장치 시험 — 마름쇠·쇠구슬은 BG3에 없어 데이터에서 뺐다(2026-12-13), 시험용으로만 넣는다
	var db: Node = RulesDB
	db._entries["item"]["caltrops"] = {"id": "caltrops", "name": {"ko": "마름쇠", "en": "Caltrops"}, "use": {"spread": {"range_tiles": 1, "size": 1, "surface": "caltrops", "dc": 15}}}
	db._entries["item"]["ball_bearings"] = {"id": "ball_bearings", "name": {"ko": "쇠구슬", "en": "Ball Bearings"}, "use": {"spread": {"range_tiles": 2, "size": 2, "surface": "ball_bearings", "dc": 10}}}
	r.inventory = {"caltrops": 1, "ball_bearings": 1, "oil_flask": 1}
	r.reset_turn()
	assert_true(Actions.execute(w, r, "spread_item:caltrops", Vector2i(1, 0)).get("ok", false))
	assert_eq(w["grid"].surface_id(Vector2i(1, 0)), "caltrops")
	r.reset_turn()
	assert_true(Actions.execute(w, r, "spread_item:ball_bearings", Vector2i(1, 1)).get("ok", false))
	assert_eq(w["grid"].surface_id(Vector2i(2, 2)), "ball_bearings", "2×2칸")
	r.reset_turn()
	assert_true(Actions.execute(w, r, "throw_item:oil_flask", Vector2i(4, 2)).get("ok", false))
	assert_eq(w["grid"].surface_id(Vector2i(4, 2)), "oil", "기름 표면")
	assert_eq(w["grid"].surface_id(Vector2i(4, 0)), "oil", "BG3: 반경 2칸 기름")
	w["grid"].place(foe, Vector2i(1, 0))
	Dice.force([1])
	w["surfaces"].creature_entered(foe, Vector2i(1, 0))
	assert_eq(foe.hp, 39, "마름쇠: 관통 1")
	assert_true(foe.has_condition("hobbled") and foe.speed() == 0, "속도 0")
	db._entries["item"].erase("caltrops")
	db._entries["item"].erase("ball_bearings")
