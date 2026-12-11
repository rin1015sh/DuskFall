extends "res://tests/test_case.gd"
## 멀티클래스(SRD 5.2.1 + BG3식 선행 조건 없음): 클래스 레벨별 기능·자원, HP(1레벨만 최대), 숙련 보너스(총 레벨),
## 멀티클래스 숙련(일부), 다중 시전 슬롯표, 계약 마법 슬롯 따로, 클래스마다 준비·시전 능력, 맨몸 방어 하나, 레벨 업으로 새 클래스.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Actions := preload("res://scripts/rules/actions.gd")


func _multi(primary: String, classes: Array, extra: Dictionary = {}) -> Node:
	var spec := Builder.default_spec(primary, 1)
	spec["classes"] = classes
	spec.merge(extra, true)
	var r := Builder.build(spec)
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	return own(r["creature"]) if r["creature"] != null else null


func test_fighter_rogue() -> void:
	var c := _multi("fighter", [{"class": "fighter", "level": 3, "subclass": "champion"}, {"class": "rogue", "level": 2, "skills": ["stealth"]}])
	assert_eq(c.level, 5)
	assert_eq(c.proficiency_bonus, 3, "숙련 보너스는 총 레벨")
	assert_eq(c.class_level("rogue"), 2)
	var con: int = c.ability_mod("con")
	assert_eq(c.hp_max, 10 + con + 2 * (6 + con) + 2 * (5 + con), "1레벨만 최대, 나머지 평균")
	assert_true(c.resources.has("action_surge"), "전사 2레벨 행동 연쇄")
	assert_true(c.feature_data.has("cunning_action"), "로그 2레벨 교활한 행동")
	assert_eq(c.save_proficiencies, ["str", "con"], "내성은 주 클래스만")
	assert_true(c.skill_bonuses.has("stealth"), "로그 멀티클래스 기능 1")
	assert_eq(Actions.sneak_dice(c), 1, "급소 공격은 로그 레벨(2) 기준 1d6")
	assert_eq(c.attacks_per_action, 1, "추가 공격은 전사 5레벨부터")


func test_wizard_cleric_slots_and_ability() -> void:
	var c := _multi("wizard", [{"class": "wizard", "level": 3, "subclass": "evoker"},
		{"class": "cleric", "level": 2, "subclass": "life", "cantrips": ["sacred_flame"], "spells": ["healing_word", "bless", "spiritual_weapon"]}])
	assert_eq(c.resource("spell_slot_3"), 2, "시전 레벨 5: 4/3/2")
	assert_eq(c.resource("spell_slot_1"), 4)
	assert_eq(SpellPrep.max_slot_level(c, "wizard"), 2, "위저드 3레벨 표: 2레벨 주문까지")
	assert_eq(SpellPrep.max_slot_level(c, "cleric"), 1, "클레릭 2레벨 표: 1레벨 주문까지")
	assert_false(c.spells.has("spiritual_weapon"), "클레릭 2레벨은 2레벨 주문을 준비 못 한다")
	assert_true(c.spells.has("healing_word") and c.spells.has("sacred_flame"))
	assert_eq(Spellcasting.ability_for(c, "healing_word"), "wis", "클레릭 주문은 지혜")
	assert_eq(Spellcasting.ability_for(c, "magic_missile"), "int")
	assert_true("healing_word" in SpellPrep.prepared_of(c, "cleric"))
	var w := {}
	var r := SpellPrep.toggle(w, c, "healing_word")
	assert_true(r["ok"], str(r))
	assert_false("healing_word" in SpellPrep.prepared_of(c, "cleric"), "클래스별 준비 해제")


func test_warlock_sorcerer_pact_slots() -> void:
	var c := _multi("sorcerer", [{"class": "sorcerer", "level": 3, "subclass": "draconic"},
		{"class": "warlock", "level": 2, "subclass": "fiend", "cantrips": ["eldritch_blast", "minor_illusion"], "spells": ["hex", "charm_person"]}])
	assert_eq(c.resource("pact_slot_1"), 2, "계약 마법 슬롯은 따로")
	assert_eq(c.resources["pact_slot_1"]["recharge"], "short")
	assert_eq(c.resource("spell_slot_2"), 2, "소서러 3레벨 자기 표(시전 클래스가 하나)")
	for k: String in c.resources.keys():
		if k.begins_with("spell_slot_"):
			c.resources[k]["current"] = 0
	var w := make_world(["......"])
	var foe := make_creature({"team": "enemy", "hp_max": 30})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	c.reset_turn()
	assert_true(Spellcasting.cast(w, c, "hex", Vector2i(3, 0)).get("ok", false), "계약 슬롯으로 시전")
	assert_eq(c.resource("pact_slot_1"), 1)
	assert_eq(Spellcasting.ability_for(c, "hex"), "cha")


func test_unarmored_defense_one_formula() -> void:
	var c := _multi("barbarian", [{"class": "barbarian", "level": 2}, {"class": "monk", "level": 1}])
	var dex: int = c.ability_mod("dex")
	var best := maxi(c.ability_mod("con"), c.ability_mod("wis"))
	assert_eq(c.ac(), 10 + dex + best, "맨몸 방어는 가장 좋은 공식 하나")
	assert_true(c.weapon_proficiencies.has("martial") or c.weapon_proficiencies.has("greataxe") or "martial" in c.weapon_proficiencies, "바바리안 무기 숙련")


func test_level_up_into_new_class() -> void:
	var w := {"xp": 6500}
	var r := Builder.build(Builder.default_spec("fighter", 4))
	var c: Node = own(r["creature"])
	assert_true(Progression.level_up(w, c, "wizard", {"cantrips": ["fire_bolt", "light", "mage_hand"], "spells": ["magic_missile", "shield"]}))
	assert_eq(c.level, 5)
	assert_eq(c.class_level("fighter"), 4)
	assert_eq(c.class_level("wizard"), 1)
	assert_true(c.spells.has("magic_missile") and c.resource("spell_slot_1") == 2, "위저드 1레벨 주문·슬롯")
	assert_eq(c.attacks_per_action, 1, "전사 4레벨: 추가 공격 없음")
	assert_true(c.has_meta("spec") and c.get_meta("spec")["classes"].size() == 2, "명세에 클래스 목록")


func test_bg3_effective_spellcaster_level_rounds_down_after_sum() -> void:
	# BG3: 팔라딘 3(1.5) + 위저드 2(2) = 3.5 → 내림 3 — 1레벨 4·2레벨 2 (SRD식 절반 올림이면 4 → 3레벨 슬롯이 생긴다)
	var c := _multi("wizard", [{"class": "wizard", "level": 2, "subclass": "evoker"},
		{"class": "paladin", "level": 3, "subclass": "devotion", "spells": ["bless", "cure_wounds"]}])
	assert_eq(c.resource("spell_slot_1"), 4)
	assert_eq(c.resource("spell_slot_2"), 2)
	assert_eq(c.resource("spell_slot_3"), 0, "시전 레벨 3 — 3레벨 슬롯 없음")


## 엘드리치 나이트 + 워락(2026-12-05): 계약 슬롯이 하위 클래스 시전자의 slot을 덮어쓰지 않는다.
func test_eldritch_knight_warlock_pact_separate() -> void:
	var c := _multi("fighter", [{"class": "fighter", "level": 3, "subclass": "eldritch_knight"},
		{"class": "warlock", "level": 3, "subclass": "fiend", "cantrips": ["eldritch_blast", "minor_illusion"], "spells": ["hex", "charm_person"]}])
	assert_eq(c.resource("spell_slot_1"), 2, "엘드리치 나이트 3레벨 슬롯 2개 그대로")
	assert_eq(c.resources["spell_slot_1"]["recharge"], "long")
	assert_eq(c.resource("pact_slot_2"), 2, "계약 슬롯은 따로(2레벨 2개)")
	assert_eq(c.resources["pact_slot_2"]["recharge"], "short")


## 마법 갑옷은 맨몸 방어와 겹치지 않는다(SRD·BG3 — AC 공식은 하나만, 높은 쪽).
func test_mage_armor_does_not_stack_with_unarmored_defense() -> void:
	var c := _multi("barbarian", [{"class": "barbarian", "level": 2}, {"class": "wizard", "level": 1, "subclass": "evoker"}])
	c.set_meta("armor", "")
	c.equipment["armor"] = ""
	var before: int = c.ac()
	var unarmored: int = 10 + c.ability_mod("dex") + c.ability_mod("con")
	c.extra_modifiers.append({"effect": {"type": "modify", "stat": "ac_base", "set": "13+dex", "requires": "no_armor"}, "source": "mage_armor"})
	assert_eq(c.ac(), maxi(before, 13 + c.ability_mod("dex")), "맨몸 방어 %d와 마법 갑옷 13+민첩 중 높은 쪽(전: %d)" % [unarmored, before])


## 시전이 끝난 뒤의 주문 효과(영체 무기 다음 턴 공격 등)도 그 주문을 준비한 클래스 능력을 쓴다(2026-12-05).
func test_followup_uses_spell_class_ability() -> void:
	var c := _multi("wizard", [{"class": "wizard", "level": 3, "subclass": "evoker"},
		{"class": "cleric", "level": 3, "subclass": "life", "cantrips": ["sacred_flame"], "spells": ["healing_word", "bless", "spiritual_weapon"]}])
	c.abilities["int"] = 10
	c.abilities["wis"] = 18
	assert_true(c.spells.has("spiritual_weapon"), "클레릭 3레벨: 영체 무기")
	assert_eq(Spellcasting.spell_mod(c), 0, "시전 밖 기본은 주 클래스(위저드 지능 10)")
	var pushed: Variant = Spellcasting.push_ability(c, "spiritual_weapon")
	assert_eq(Spellcasting.spell_mod(c), 4, "영체 무기 효과는 지혜 18")
	Spellcasting.pop_ability(c, pushed)
	assert_false(c.has_meta("casting_ability"), "되돌림")
	# 영체 무기 공격 명중 보너스 = 숙련 + 지혜
	var w := make_world([".....", "....."])
	var foe := make_creature({"team": "enemy", "hp_max": 99, "ac_base": 30})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	var r: Dictionary = load("res://scripts/rules/effects/summon.gd").strike(w, c, {"spell": "spiritual_weapon", "slot": 2}, Vector2i(2, 0), foe)
	assert_eq(int(r.get("bonus", r.get("attack_bonus", -99))), c.proficiency_bonus + 4, "명중 보너스 %s" % str(r.keys()))


## 두 클래스가 같은 주문을 준비했으면 한쪽에서 빼도 시전할 수 있다(2026-12-05).
func test_same_spell_prepared_by_two_classes() -> void:
	var c := _multi("cleric", [{"class": "cleric", "level": 3, "subclass": "life", "cantrips": ["sacred_flame"], "spells": ["cure_wounds", "bless"]},
		{"class": "druid", "level": 2, "subclass": "land", "cantrips": ["druidcraft"], "spells": ["cure_wounds", "thunderwave"]}],
		{"spells": ["cure_wounds", "guiding_bolt"]})  # 주 클래스 준비는 명세 맨 위 spells
	assert_true("cure_wounds" in SpellPrep.prepared_of(c, "cleric") and "cure_wounds" in SpellPrep.prepared_of(c, "druid"), "양쪽 준비")
	var druid_list: Array = SpellPrep.prepared_of(c, "druid").filter(func(s: String) -> bool: return s != "cure_wounds")
	var r := SpellPrep.set_prepared({}, c, druid_list, "druid")
	assert_true(r["ok"], str(r))
	assert_true(c.spells.has("cure_wounds"), "클레릭 준비가 남아 시전 가능")
	assert_eq(str(c.spell_class.get("cure_wounds", "")), "cleric", "남은 클래스의 능력")
	assert_eq(c.spells.count("cure_wounds"), 1, "중복 없음")


## 전투 방식은 클래스마다 하나(BG3): 전사 궁술 + 팔라딘 방어. 나중 클래스가 앞 클래스 선택을 덮어쓰지 않는다(2026-12-05).
func test_fighting_style_per_class() -> void:
	var c := _multi("fighter", [{"class": "fighter", "level": 1}, {"class": "paladin", "level": 2, "subclass": "devotion", "fighting_style": "defense"}],
		{"fighting_style": "archery"})
	assert_true(c.features.has("archery"), "전사 궁술 유지 %s" % str(c.features))
	assert_true(c.features.has("defense"), "팔라딘 방어")
	var solo := _multi("fighter", [{"class": "fighter", "level": 1}, {"class": "paladin", "level": 2, "subclass": "devotion"}], {"fighting_style": "archery"})
	assert_true(solo.features.has("archery"), "둘째 선택이 없어도 첫 선택은 그대로")


func test_multiclass_weapon_training_bg3() -> void:
	# 감사 P3: 멀티클래스 무기 숙련(BG3 표) — 몽크는 단순 + 숏소드
	var c := _multi("wizard", [{"class": "wizard", "level": 1}, {"class": "monk", "level": 1}])
	assert_true("shortsword" in c.weapon_proficiencies, "몽크 멀티클래스: 숏소드")
	assert_false("martial" in c.weapon_proficiencies)
	var b := _multi("wizard", [{"class": "wizard", "level": 1}, {"class": "barbarian", "level": 1}])
	assert_true("martial" in b.weapon_proficiencies and "simple" in b.weapon_proficiencies)
