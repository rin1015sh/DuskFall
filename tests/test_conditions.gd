extends "res://tests/test_case.gd"
## 상태이상과 중첩 규칙(룰북 4단계 '상태이상', '중첩 규칙').
const Resolver := preload("res://scripts/rules/resolver.gd")


func test_same_condition_keeps_longest() -> void:
	var c := make_creature()
	c.apply_condition("poisoned", 3)
	c.apply_condition("poisoned", 1)
	assert_eq(c.conditions.size(), 1, "겹치지 않는다")
	assert_eq(c.condition_instance("poisoned")["turns_left"], 3, "짧은 쪽은 무시")
	c.apply_condition("poisoned", 5)
	assert_eq(c.condition_instance("poisoned")["turns_left"], 5, "긴 쪽으로 바뀜")
	c.apply_condition("poisoned", -1)
	assert_eq(c.condition_instance("poisoned")["turns_left"], -1, "풀릴 때까지가 가장 길다")


func test_tick_removes_expired() -> void:
	var c := make_creature()
	c.apply_condition("poisoned", 1)
	c.apply_condition("blinded", 2)
	c.tick_conditions()
	assert_false(c.has_condition("poisoned"))
	assert_true(c.has_condition("blinded"))


func test_includes_incapacitated() -> void:
	var c := make_creature()
	for id in ["paralyzed", "petrified", "stunned", "unconscious"]:
		c.conditions.clear()
		c.apply_condition(id, -1)
		assert_true(c.is_incapacitated(), "%s → 무력화" % id)
	c.conditions.clear()
	c.apply_condition("prone", -1)
	assert_false(c.is_incapacitated(), "넘어짐은 무력화가 아님")


func test_unconscious_leaves_prone() -> void:
	var c := make_creature()
	c.apply_condition("unconscious", -1)
	assert_true(c.has_condition("prone"), "무의식이면 넘어짐도 걸린다")
	c.remove_condition("unconscious")
	assert_true(c.has_condition("prone"), "무의식이 풀려도 넘어짐은 남는다(원문)")


func test_speed_zero_and_auto_fail_saves() -> void:
	var c := make_creature({"speed_tiles": 6})
	assert_eq(c.speed(), 6)
	c.apply_condition("restrained", -1)
	assert_eq(c.speed(), 0, "속박 → 속도 0")
	assert_false(c.auto_fails_save("dex"), "속박은 민첩 내성 불리일 뿐")
	c.apply_condition("stunned", -1)
	assert_true(c.auto_fails_save("str") and c.auto_fails_save("dex"))
	assert_false(c.auto_fails_save("con"))


func test_petrified_resists_all_and_immune_to_poison() -> void:
	var c := make_creature()
	c.apply_condition("petrified", -1)
	assert_true(c.resists("fire") and c.resists("slashing"), "모든 피해 저항")
	assert_false(c.apply_condition("poisoned", 3), "중독 면역")


func test_wet_and_burning_exclusive() -> void:
	var c := make_creature()
	c.apply_condition("burning")
	assert_eq(c.condition_instance("burning")["turns_left"], 2, "연소 기본 2턴")
	c.apply_condition("wet")
	assert_false(c.has_condition("burning"), "젖으면 연소가 풀린다")
	assert_false(c.apply_condition("burning"), "젖은 동안 연소 면역")
	assert_true(c.resists("fire"), "젖음: 화염 저항")
	assert_true(c.vulnerable_to("cold") and c.vulnerable_to("lightning"), "젖음: 냉기·번개 취약")


func test_wet_removes_invisible_and_coating() -> void:
	var c := make_creature()
	c.apply_condition("invisible", -1, "hide")
	c.apply_condition("coated_weapon", 0, null, {"damage_type": "poison"})
	c.apply_condition("wet")
	assert_false(c.has_condition("invisible"), "젖으면 투명 해제")
	assert_false(c.has_condition("coated_weapon"), "젖으면 무기 담금 제거")


func test_acid_lowers_ac() -> void:
	var c := make_creature({"ac_base": 15})
	c.apply_condition("acid")
	assert_eq(c.ac(), 13, "산: AC −2")


func test_incapacitated_breaks_concentration() -> void:
	var c := make_creature()
	c.start_concentration("bless")
	c.apply_condition("prone", -1)
	assert_true(c.concentration.is_empty(), "BG3: 넘어지면 집중이 끊긴다")
	c.apply_condition("stunned", 1)
	assert_true(c.concentration.is_empty(), "무력화 → 집중 깨짐")


func test_outlined_suppresses_invisible() -> void:
	var c := make_creature()
	c.apply_condition("invisible", -1)
	assert_true(c.has_condition("invisible"))
	c.apply_condition("outlined", 10)
	assert_false(c.has_condition("invisible"), "윤곽이 있으면 투명 효과 없음")


func test_condition_signals() -> void:
	var c := make_creature()
	var seen: Array = []
	var on_apply := func(_cr: Object, id: String) -> void: seen.append("+" + id)
	var on_remove := func(_cr: Object, id: String) -> void: seen.append("-" + id)
	EventBus.on_condition_applied.connect(on_apply)
	EventBus.on_condition_removed.connect(on_remove)
	c.apply_condition("prone", -1)
	c.remove_condition("prone")
	EventBus.on_condition_applied.disconnect(on_apply)
	EventBus.on_condition_removed.disconnect(on_remove)
	assert_eq(seen, ["+prone", "-prone"])


func test_also_applies_ends_with_parent() -> void:
	# 감사 D-7: 최면이 끝나면 딸려 온 매혹도 끝난다. 원래 걸려 있던 매혹·기절 뒤 넘어짐은 남는다.
	var c := make_creature()
	c.apply_condition("hypnotized", 2)
	assert_true(c.has_condition("charmed"), "최면은 매혹을 함께 건다")
	c.tick_conditions()
	c.tick_conditions()
	assert_false(c.has_condition("hypnotized"))
	assert_false(c.has_condition("charmed"), "최면이 끝나면 매혹도 끝난다")
	c.apply_condition("charmed", 5)
	c.apply_condition("hypnotized", 1)
	c.remove_condition("hypnotized")
	assert_true(c.has_condition("charmed"), "따로 걸린 매혹은 남는다")
	var d := make_creature()
	d.apply_condition("unconscious")
	d.remove_condition("unconscious")
	assert_true(d.has_condition("prone"), "깨어나도 누워 있다(also_applies_stays)")


func test_charmed_cannot_target_charmer_with_harmful_spell() -> void:
	# 감사 P2: 매혹은 무기 공격만 막고 주문(화염탄 등)은 매혹한 자에게 쓸 수 있었다
	var Builder := load("res://scripts/rules/character_builder.gd")
	var SC := load("res://scripts/rules/spellcasting.gd")
	var wiz: Node = own(Builder.build(Builder.default_spec("wizard", 1))["creature"])
	var w := make_world([".....", "....."])
	var charmer := make_creature({"team": "enemy"})
	var other := make_creature({"team": "enemy"})
	w["grid"].place(wiz, Vector2i(0, 0))
	w["grid"].place(charmer, Vector2i(3, 0))
	w["grid"].place(other, Vector2i(3, 1))
	wiz.reset_turn()
	if not wiz.spells.has("fire_bolt"):
		wiz.spells.append("fire_bolt")
	wiz.apply_condition("charmed", 3, charmer)
	assert_true(SC.can_cast(w, wiz, "fire_bolt", Vector2i(3, 0)) != "", "매혹한 자에게 화염탄 불가")
	assert_eq(SC.can_cast(w, wiz, "fire_bolt", Vector2i(3, 1)), "", "다른 적에게는 된다")


func test_same_condition_two_casters_survives_first_ending() -> void:
	# 감사 P2: 두 시전자가 같은 상태를 걸면 첫 시전자 주문이 끝날 때 두 번째 것까지 풀렸다
	var SC := load("res://scripts/rules/spellcasting.gd")
	var w := make_world(["..."])
	var t := make_creature()
	w["grid"].place(t, Vector2i(1, 0))
	SC.instances[9001] = {"world": w, "targets": [t], "reverts": [], "spell": "hold_person", "concentration": true}
	SC.instances[9002] = {"world": w, "targets": [t], "reverts": [], "spell": "hold_person", "concentration": true}
	t.apply_condition("frightened", -1, null, {"instance": 9001})
	t.apply_condition("frightened", -1, null, {"instance": 9002})
	SC.end_instance(9001)
	assert_true(t.has_condition("frightened"), "두 번째 시전자가 붙잡고 있다")
	SC.end_instance(9002)
	assert_false(t.has_condition("frightened"), "둘 다 끝나면 풀린다")


# ---------- BG3 냉기·빙결·감전과 지속 시점(감사 D-6, changes/4 2026-12-11) ----------

func test_chilled_plus_wet_freezes() -> void:
	var c := make_creature({"hp_max": 40})
	c.apply_condition("chilled")
	assert_true(c.vulnerable_to("cold") and c.resists("fire"), "냉기: 냉기 취약·화염 저항")
	c.apply_condition("wet")
	assert_true(c.has_condition("frozen"), "냉기 + 젖음 → 빙결")
	assert_false(c.has_condition("chilled") or c.has_condition("wet"), "둘 다 없어진다")
	assert_true(c.is_incapacitated(), "빙결은 무력화")
	assert_false(c.apply_condition("burning"), "빙결은 연소 면역")
	var d := make_creature()
	d.apply_condition("wet")
	d.apply_condition("chilled")
	assert_true(d.has_condition("frozen"), "순서가 바뀌어도 빙결")


func test_frozen_shatters_on_bludgeoning_only() -> void:
	var c := make_creature({"hp_max": 40})
	c.apply_condition("frozen")
	Resolver.apply_damage(c, [{"amount": 3, "damage_type": "piercing"}])
	assert_true(c.has_condition("frozen"), "관통은 깨지 못한다")
	Resolver.apply_damage(c, [{"amount": 3, "damage_type": "bludgeoning"}])
	assert_false(c.has_condition("frozen"), "타격에 깨진다")
	assert_eq(c.hp, 40 - 3 - 6, "깨는 타격은 취약(×2)")


func test_tick_phase_start_vs_end() -> void:
	var w := make_world(["..."])
	var c := make_creature({"hp_max": 40})
	w["grid"].place(c, Vector2i(0, 0))
	c.apply_condition("chilled", 1)
	c.apply_condition("stunned", 1)
	w["turns"].begin_turn(c)
	assert_false(c.has_condition("chilled"), "냉기(tick start_turn)는 턴 시작에 줄어 풀린다")
	assert_true(c.has_condition("stunned"), "기절(기본 end_turn)은 그 턴을 잃게 한다")
	w["turns"].end_turn(c)
	assert_false(c.has_condition("stunned"))


func test_electrified_water_electrocutes() -> void:
	var w := make_world(["..."])
	w["surfaces"].place_surface([Vector2i(1, 0)], "electrified_water")
	var c := make_creature({"hp_max": 40})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].move_creature(c, Vector2i(1, 0))
	assert_true(c.has_condition("wet") and c.has_condition("electrocuted"), "들어가면 젖음·감전")
	assert_eq(c.hp, 40, "피해는 턴 시작에")
	w["grid"].move_creature(c, Vector2i(2, 0))
	Dice.force([3])
	w["turns"].begin_turn(c)
	assert_eq(c.hp, 34, "감전 1d4 = 3, 젖음 취약 ×2")
	assert_eq(c.condition_instance("electrocuted")["turns_left"], 1, "지속은 턴 시작에 −1")
