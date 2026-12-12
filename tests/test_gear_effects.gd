extends "res://tests/test_case.gd"
## 장비 착용 효과 장치(BG3 아이템 3단계 — equipment.gd·character_builder·item_riders.gd):
## 능력치 +N, 수정치(modifiers), 부여(grants — 저항·암시야·기술), 주는 주문(짧은 휴식 회복), 무기 명중 효과(on_hit · 턴당 1회).

const Builder := preload("res://scripts/rules/character_builder.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")

const TEST_ITEMS := {
	"test_gear_ring": {"id": "test_gear_ring", "name": {"ko": "시험 반지", "en": "Test Ring"}, "category": "magic", "slot": "ring",
		"equip": {"ability_bonus": {"dex": 2}, "modifiers": [{"type": "modify", "stat": "speed_tiles", "add": 2}],
			"grants": {"resistances": ["fire"], "darkvision_tiles": 8, "skills": ["perception"]},
			"spells": [{"id": "misty_step", "recharge": "short", "uses": 1}]}},
	"test_gear_sword": {"id": "test_gear_sword", "name": {"ko": "시험 검", "en": "Test Sword"}, "category": "magic", "slot": "weapon",
		"base": "longsword", "bonus": 1, "equip": {"on_hit": [{"type": "damage", "dice": "1d4", "damage_type": "fire"},
			{"type": "apply_condition", "id": "burning", "turns": 2}], "once_per_turn": true}},
	"test_gear_amulet": {"id": "test_gear_amulet", "name": {"ko": "시험 목걸이", "en": "Test Amulet"}, "category": "magic", "slot": "amulet",
		"equip": {"skill_bonus": {"stealth": 2}, "modifiers": [{"type": "modify", "stat": "saving_throw_flat", "ability": "wis", "add": 1},
			{"type": "modify", "stat": "spell_attack", "add": 1}],
			"grants": {"caps": ["no_crits_against"], "save_advantage_vs": ["frightened"]}}},
	"test_gear_gloves": {"id": "test_gear_gloves", "name": {"ko": "시험 장갑", "en": "Test Gloves"}, "category": "magic", "slot": "hands",
		"equip": {"on_weapon_hit": [{"type": "damage", "dice": "1d4", "damage_type": "cold", "only": "ranged"}]}},
	"test_gear_fist": {"id": "test_gear_fist", "name": {"ko": "시험 손싸개", "en": "Test Wraps"}, "category": "magic", "slot": "hands",
		"equip": {"on_weapon_hit": [{"type": "damage", "dice": "1d4", "damage_type": "radiant", "only": "unarmed"}]}},
	"test_gear_fist_once": {"id": "test_gear_fist_once", "name": {"ko": "시험 손싸개 2", "en": "Test Wraps 2"}, "category": "magic", "slot": "hands",
		"equip": {"on_weapon_hit": [{"type": "damage", "dice": "1d4", "damage_type": "radiant", "only": "unarmed"}], "once_per_turn": true}},
}


func _pc() -> Node:
	var r := Builder.build(legacy_spec("fighter", 3))
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	return own(r["creature"])


func before_each() -> void:
	super.before_each()
	for id: String in TEST_ITEMS:
		RulesDB._entries["item"][id] = TEST_ITEMS[id]


func cleanup() -> void:
	for id: String in TEST_ITEMS:
		RulesDB._entries["item"].erase(id)  # 다른 테스트(모든 마법 물품 장착)에 섞이지 않게
	super.cleanup()


func test_ring_bonus_grants_and_spell() -> void:
	var f := _pc()
	var dex0: int = int(f.abilities["dex"])
	var speed0: int = f.speed()
	f.inventory = {"test_gear_ring": 1}
	assert_true(Equipment.equip({}, f, "test_gear_ring")["ok"])
	assert_eq(int(f.abilities["dex"]), dex0 + 2, "민첩 +2")
	assert_eq(f.speed(), speed0 + 2, "속도 +2칸")
	assert_true("fire" in f.damage_resistances, "화염 저항")
	assert_eq(f.darkvision_tiles, 8, "암시야")
	assert_true("misty_step" in f.spells, "주는 주문")
	assert_eq(int(f.resources["innate_misty_step"]["max"]), 1)
	f.resources["innate_misty_step"]["current"] = 0
	var w := make_world(["..."])
	w["grid"].place(f, Vector2i(0, 0))
	Rest.short_rest(w, [f])
	assert_eq(int(f.resources["innate_misty_step"]["current"]), 1, "짧은 휴식에 돌아온다")
	Equipment.unequip({}, f, "ring1")
	assert_false("fire" in f.damage_resistances, "벗으면 저항이 사라진다")
	assert_false(f.spells.has("misty_step") and f.resources.has("innate_misty_step"), "벗으면 주문도")


func test_weapon_on_hit_once_per_turn() -> void:
	var f := _pc()
	f.inventory = {"test_gear_sword": 1}
	assert_true(Equipment.equip({}, f, "test_gear_sword")["ok"])
	var w := make_world(["..."])
	w["grid"].place(f, Vector2i(0, 0))
	var g := make_creature({"team": "enemy", "hp_max": 80})
	w["grid"].place(g, Vector2i(1, 0))
	Dice.force([19])
	var r := Combat.attack(w, f, g)
	assert_true(r.get("hit", false))
	assert_true(g.has_condition("burning"), "명중 → 연소")
	assert_true(r.get("extra_damage", []).any(func(e: Dictionary) -> bool: return e["damage_type"] == "fire"), "추가 화염 피해")
	g.remove_condition("burning")
	f.turn["attacks_left"] = 1  # 같은 턴 추가 공격
	Dice.force([19])
	var r2 := Combat.attack(w, f, g)
	assert_true(r2.get("hit", false))
	assert_false(g.has_condition("burning"), "턴당 1회")


func test_once_per_turn_not_spent_on_unmatched_attack() -> void:
	const ItemRiders := preload("res://scripts/rules/item_riders.gd")
	var f := _pc()
	f.equipment = {"hands": "test_gear_fist_once"}
	var g := make_creature({"team": "enemy"})
	var melee := ItemRiders.extra(f, g, {"weapon": true, "kind": "melee", "weapon_id": "longsword"})
	assert_eq(melee.size(), 0, "무기 근접에는 맨손 전용 효과가 없다")
	var fist := ItemRiders.extra(f, g, {"weapon": true, "kind": "melee", "weapon_id": "unarmed"})
	assert_eq(fist.size(), 1, "앞선 무기 명중이 턴당 1회를 쓰지 않아 맨손에 나간다")
	assert_eq(ItemRiders.extra(f, g, {"weapon": true, "kind": "melee", "weapon_id": "unarmed"}).size(), 0, "그다음은 턴당 1회")


func test_amulet_skill_save_spell_attack_crit_immunity() -> void:
	var f := _pc()
	var st0: int = int(f.skill_bonuses.get("stealth", 0))
	var wis0: int = f.save_bonus("wis")
	var dex0: int = f.save_bonus("dex")
	var sa0: int = Spellcasting.spell_attack_bonus(f)
	f.inventory = {"test_gear_amulet": 1}
	assert_true(Equipment.equip({}, f, "test_gear_amulet")["ok"])
	assert_eq(int(f.skill_bonuses.get("stealth", 0)), st0 + 2, "은신 +2")
	assert_eq(f.save_bonus("wis"), wis0 + 1, "지혜 내성 +1")
	assert_eq(f.save_bonus("dex"), dex0, "다른 내성은 그대로")
	assert_eq(Spellcasting.spell_attack_bonus(f), sa0 + 1, "주문 명중 +1")
	assert_true("frightened" in f.save_advantage_vs, "공포 내성 유리")
	var w := make_world(["..."])
	w["grid"].place(f, Vector2i(0, 0))
	var g := make_creature({"team": "enemy"})
	w["grid"].place(g, Vector2i(1, 0))
	Dice.force([20])
	var r := Combat.attack(w, g, f)
	assert_true(r.get("hit", false), "20은 맞는다")
	assert_false(r.get("crit", false), "치명타는 되지 않는다")


func test_only_ranged_rider() -> void:
	var f := _pc()
	f.inventory = {"test_gear_gloves": 1}
	assert_true(Equipment.equip({}, f, "test_gear_gloves")["ok"])
	var w := make_world(["..."])
	w["grid"].place(f, Vector2i(0, 0))
	var g := make_creature({"team": "enemy", "hp_max": 80})
	w["grid"].place(g, Vector2i(1, 0))
	Dice.force([19])
	var r := Combat.attack(w, f, g)
	assert_true(r.get("hit", false))
	assert_false(r.get("extra_damage", []).any(func(e: Dictionary) -> bool: return e["damage_type"] == "cold"), "근접에는 붙지 않는다")


func test_only_unarmed_rider() -> void:
	var f := _pc()
	f.inventory = {"test_gear_fist": 1}
	assert_true(Equipment.equip({}, f, "test_gear_fist")["ok"])
	f.weapon_sets["melee"]["main"] = ""  # 맨손
	var w := make_world(["..."])
	w["grid"].place(f, Vector2i(0, 0))
	var g := make_creature({"team": "enemy", "hp_max": 80})
	w["grid"].place(g, Vector2i(1, 0))
	Dice.force([19])
	var r := Combat.attack(w, f, g)
	assert_true(r.get("hit", false))
	assert_true(r.get("extra_damage", []).any(func(e: Dictionary) -> bool: return e["damage_type"] == "radiant"), "맨손 명중에 붙는다")
