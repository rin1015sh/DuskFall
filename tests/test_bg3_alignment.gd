extends "res://tests/test_case.gd"
## BG3 맞춤 점검(2026-11-30, 사용자 결정 "전부 BG3식으로"): 클래스 숙련·기능, 주문, 아이템, 쓰러짐 치명타.
## 수치 근거는 bg3.wiki(Divine Strike·Relentless Rage·Lay on Hands·Counterspell·Chromatic Orb·Contagion·Chill Touch·Armour·Grenades·Carrying capacity).

const Builder := preload("res://scripts/rules/character_builder.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Features := preload("res://scripts/rules/features.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


func _pc(cid: String, lv: int, extra: Dictionary = {}) -> Node:
	var spec := Builder.default_spec(cid, lv)
	spec.merge(extra, true)
	var r := Builder.build(spec)
	assert_eq(r["errors"].size(), 0, str(r["errors"]))
	return own(r["creature"])


func _foe(values: Dictionary = {}) -> Node:
	var v := {"team": "enemy", "ac_base": 1, "hp_max": 100, "abilities": {"str": 10, "dex": 1, "con": 1, "wis": 10}}
	v.merge(values, true)
	return make_creature(v)


func _cast(w: Dictionary, c: Node, sid: String, aim: Vector2i, opts: Dictionary = {}) -> Dictionary:
	if not c.spells.has(sid):
		c.spells.append(sid)
	c.reset_turn()
	return Spellcasting.cast(w, c, sid, aim, opts)


# ---------- 클래스 숙련 ----------

func test_class_weapon_proficiencies_bg3() -> void:
	var monk := _pc("monk", 1)
	assert_true("shortsword" in monk.weapon_proficiencies, "BG3 몽크: 숏소드")
	assert_false("hand_crossbow" in monk.weapon_proficiencies or "scimitar" in monk.weapon_proficiencies, "BG3 몽크: 손 석궁·시미터 숙련 없음")
	assert_true(Combat.is_monk_weapon(Combat.weapon_data("shortsword")), "숏소드는 몽크 무기")
	assert_false(Combat.is_monk_weapon(Combat.weapon_data("scimitar")), "시미터는 몽크 무기가 아니다(BG3)")
	assert_false(Combat.is_monk_weapon(Combat.weapon_data("greatclub")), "두손 무기는 몽크 무기가 아니다")
	assert_true(Combat.is_monk_weapon(Combat.weapon_data("quarterstaff")))
	var cls := func(id: String) -> Dictionary: return RulesDB.get_entry("class", id)
	assert_true("hand_crossbow" in cls.call("bard")["weapon_training"] and "longsword" in cls.call("bard")["weapon_training"], "바드 BG3 무기")
	assert_true("flail" in cls.call("cleric")["weapon_training"] and "morningstar" in cls.call("cleric")["weapon_training"], "클레릭 도리깨·모닝스타")
	assert_true("medium" in cls.call("druid")["armor_training"], "드루이드 평갑")
	assert_true("scimitar" in cls.call("druid")["weapon_training"] and not "simple" in cls.call("druid")["weapon_training"], "드루이드 BG3 무기 목록")
	assert_true("longsword" in cls.call("rogue")["weapon_training"] and "performance" in cls.call("rogue")["skills"]["from"], "로그 롱소드·공연")
	assert_false("nature" in cls.call("wizard")["skills"]["from"], "위저드 자연 없음")
	assert_false("persuasion" in cls.call("fighter")["skills"]["from"], "전사 설득 없음")


# ---------- 클래스 기능 ----------

func test_cleric_level8_divine_strike_and_potent_spellcasting() -> void:
	var war := _pc("cleric", 8, {"subclass": "war"})
	var light := _pc("cleric", 8, {"subclass": "light"})
	assert_true(light.has_cap("cantrip_add_mod"), "빛 영역 8레벨: 강력한 주문 시전")
	assert_false(war.has_cap("cantrip_add_mod"))
	var foe := _foe()
	var w := make_world(["....."])
	w["grid"].place(war, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(1, 0))
	war.reset_turn()
	Dice.force([19])
	var res := Resolver.attack(war, foe, Combat.build_weapon_attack(war, war.weapon("main")), w["grid"].attack_context(war, foe))
	var wtype := str(Combat.weapon_data(war.weapon("main"))["damage_type"])
	assert_true(res["extra_damage"].any(func(e: Dictionary) -> bool: return e["dice"] == "1d8" and e["damage_type"] == wtype), "전장 영역: 무기 피해 종류 1d8")
	Dice.force([19])
	var res2 := Resolver.attack(war, foe, Combat.build_weapon_attack(war, war.weapon("main")), w["grid"].attack_context(war, foe))
	assert_false(res2["extra_damage"].any(func(e: Dictionary) -> bool: return e["dice"] == "1d8"), "턴당 1회")


func test_relentless_rage_bg3() -> void:
	var b := _pc("barbarian", 11)
	var w := make_world(["...."])
	w["grid"].place(b, Vector2i(0, 0))
	b.reset_turn()
	assert_true(Features.use(w, b, "rage")["ok"])
	assert_eq(b.resource("relentless_rage"), 1, "짧은 휴식 1회")
	Resolver.apply_damage(b, [{"amount": b.hp + b.temp_hp + 5, "damage_type": "fire"}])  # 분노 저항(물리)을 피해 화염으로
	assert_eq(b.hp, 1, "내성 없이 HP 1")
	assert_eq(b.resource("relentless_rage"), 0)


func test_wild_shape_two_charges_at_any_level() -> void:
	assert_eq(_pc("druid", 12).resource("wild_shape"), 2, "BG3: 레벨로 늘지 않는다")


# ---------- 주문 ----------

func test_poison_spray_is_con_save() -> void:
	var sp := RulesDB.get_entry("spell", "poison_spray")
	assert_eq(str(sp["effects"]["check"]["type"]), "save")
	assert_eq(str(sp["effects"]["check"]["ability"]), "con")
	assert_eq(sp["effects"]["success"].size(), 0, "성공하면 피해 없음")


func test_chill_touch_blocks_healing() -> void:
	var wz := _pc("wizard", 1)
	var foe := _foe({"creature_type": "undead"})
	var w := make_world(["......"])
	w["grid"].place(wz, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	Dice.force([19, 4])
	assert_true(_cast(w, wz, "chill_touch", Vector2i(3, 0))["ok"])
	assert_true(foe.has_condition("bone_chilled"), "뼈 시림")
	var hp: int = foe.hp
	assert_eq(Resolver.heal(foe, 10), 0, "회복할 수 없다")
	assert_eq(foe.hp, hp)
	var mods: Array = foe.modifier_entries().filter(func(m: Dictionary) -> bool: return m["condition"] == "bone_chilled")
	assert_eq(mods.size(), 1, "언데드면 공격 불리 수정치")
	var living := _foe()
	living.apply_condition("bone_chilled", 1, wz)
	assert_eq(living.modifier_entries().filter(func(m: Dictionary) -> bool: return m["condition"] == "bone_chilled").size(), 0, "언데드가 아니면 불리 없음")


func test_chromatic_orb_dice_by_type() -> void:
	var wz := _pc("wizard", 1)
	var foe := _foe()
	var w := make_world(["......"])
	w["grid"].place(wz, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(3, 0))
	Dice.force([19, 8, 8])
	_cast(w, wz, "chromatic_orb", Vector2i(3, 0), {"choice": "cold"})
	assert_eq(foe.hp, 100 - 16, "냉기 2d8(BG3)")
	assert_eq(w["grid"].surface_id(Vector2i(3, 0)), "ice", "맞으면 얼음 표면")
	foe.hp = 100
	for k: String in wz.resources.keys():
		if k.begins_with("spell_slot_"):
			wz.resources[k]["current"] = int(wz.resources[k]["max"])
	Dice.force([19, 8, 8, 8])
	_cast(w, wz, "chromatic_orb", Vector2i(3, 0), {"choice": "thunder"})
	assert_eq(foe.hp, 100 - 24, "천둥 3d8")


func test_counterspell_auto_vs_check() -> void:
	var w := make_world(["....................", "....................", "....................", "....................", "...................."])
	var wiz := _pc("wizard", 7)
	var enemy := _pc("wizard", 7, {"team": "enemy"})
	w["grid"].place(wiz, Vector2i(0, 0))
	w["grid"].place(enemy, Vector2i(6, 0))
	wiz.reaction_settings["counterspell"] = "auto"
	Dice.force([1])  # 판정을 굴리면 실패
	var r := _cast(w, enemy, "ice_storm", Vector2i(0, 4))
	assert_false(r.get("countered", false), "4레벨 주문은 3레벨 주문 방해로 판정(DC 14) — 1이면 실패")


func test_hunters_mark_weapon_only() -> void:
	var cond := RulesDB.get_entry("condition", "hunters_marked")
	var e: Dictionary = cond["hooks"]["on_hit_by_source"][0]
	assert_eq(str(e["damage_type"]), "weapon")
	assert_eq(str(e["requires"]), "weapon_attack")


func test_contagion_three_failures_disease() -> void:
	var cl := _pc("cleric", 9)
	var foe := _foe()
	var w := make_world(["...."])
	w["grid"].place(cl, Vector2i(0, 0))
	w["grid"].place(foe, Vector2i(1, 0))
	Dice.force([19])
	assert_true(_cast(w, cl, "contagion", Vector2i(1, 0), {"choice": "flesh_rot"})["ok"])
	assert_true(foe.has_condition("contagion_poisoned"), "전염 중독")
	assert_eq(foe.hp, 100, "피해 없음(BG3)")
	for i in 3:
		Dice.force([1])
		Spellcasting.on_turn_end(w, foe)
	assert_false(foe.has_condition("contagion_poisoned"))
	assert_true(foe.has_condition("disease_flesh_rot"), "3번 실패하면 질병")
	assert_true(foe.vulnerable_to("fire"), "살 썩음: 모든 피해 취약")


func test_slow_has_no_area_and_fly_ten_turns() -> void:
	assert_eq(RulesDB.get_entry("spell", "slow")["area"], null)
	assert_eq(int(RulesDB.get_entry("spell", "slow")["targets_max"]), 6)
	assert_eq(int(RulesDB.get_entry("spell", "fly")["duration"]["turns"]), 10)
	var tw: Array = RulesDB.get_entry("spell", "thunderwave")["effects"]["fail"]
	assert_true(tw.any(func(e: Dictionary) -> bool: return e["type"] == "push" and int(e["tiles"]) == 5), "천둥파 5칸(8m)")


# ---------- 아이템 ----------

func test_weapons_armor_bg3() -> void:
	var tri := RulesDB.get_entry("weapon", "trident")
	assert_eq(str(tri["damage"]), "1d6")
	assert_eq(str(tri["versatile_damage"]), "1d8")
	assert_false("versatile" in RulesDB.get_entry("weapon", "war_pick")["properties"])
	assert_false(bool(RulesDB.get_entry("armor", "padded_armor")["stealth_disadvantage"]), "누빔 갑옷 은신 불리 없음")
	assert_near(float(RulesDB.get_entry("armor", "plate_armor")["weight_kg"]), 20.0)
	assert_near(float(RulesDB.get_entry("armor", "scale_mail")["weight_kg"]), 12.0)
	assert_eq(int(RulesDB.get_entry("armor", "plate_armor")["str_required"]), 0, "BG3: 갑옷 근력 요구치 없음")


func test_acid_vial_area_and_fixed_dc() -> void:
	var r := _pc("rogue", 1)
	var a := _foe()
	var b := _foe()
	var w := make_world([".......", "......."])
	w["grid"].place(r, Vector2i(0, 0))
	w["grid"].place(a, Vector2i(4, 0))
	w["grid"].place(b, Vector2i(5, 1))
	r.inventory = {"acid_vial": 1}
	r.reset_turn()
	Dice.force([1, 3, 3, 1])
	assert_true(Combat.throw_gear(w, r, "acid_vial", Vector2i(4, 0))["ok"])
	assert_true(a.hp < 100 and b.hp < 100, "반경 1칸 둘 다")
	assert_eq(w["grid"].surface_id(Vector2i(4, 0)), "acid", "산 표면")


# ---------- 쓰러짐 ----------

func test_downed_melee_crit_with_reach() -> void:
	var t := _foe()
	t.apply_condition("unconscious", -1, "hp_zero")
	assert_true(t.auto_crit_against_within(2, true), "리치 무기(2칸) 근접도 자동 치명타")
	assert_false(t.auto_crit_against_within(5, false), "원거리는 아니다")
