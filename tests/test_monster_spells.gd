extends "res://tests/test_case.gd"
## 주문 쓰는 몬스터(2026-12-05 — SRD 5.2.1 Spellcasting): 슬롯 없이 하루 횟수(uses), 여러 주문이 한 묶음을 나눠 씀(Divine Aid),
## 보너스 행동 시전, 원문 DC. AI: 지원형은 다친 아군 회복·축복, 시전형은 괴물 속박 같은 제압부터.

const AI := preload("res://scripts/ai/simple_ai.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")


func _spawn(id: String, team: String = "enemy") -> Node:
	var m: Node = own(MF.spawn(id, team))
	m.reset_turn()
	return m


func _foe(values: Dictionary = {}) -> Node:
	var v := {"team": "party", "hp_max": 60, "ac_base": 10}
	v.merge(values, true)
	var c := make_creature(v)
	c.reset_turn()
	return c


func test_spellcasting_data_to_creature() -> void:
	var f := _spawn("cultist_fanatic")
	for sid: String in ["light", "thaumaturgy", "hold_person", "command", "spiritual_weapon"]:
		assert_true(f.spells.has(sid), "주문 " + sid)
	assert_eq(f.resource("innate_hold_person"), 1, "괴물 속박 하루 1번")
	assert_eq(f.resource("innate_command"), 2, "명령 하루 2번")
	assert_eq(Spellcasting.spell_dc(f), 12, "원문 DC 12")
	assert_eq(Spellcasting.spell_attack_bonus(f), 4, "원문 주문 공격 +4")
	assert_true("light" in f.get_meta("at_will", []), "빛은 횟수 없이")
	var pr := _spawn("priest")
	assert_eq(Spellcasting.spell_dc(pr), 13, "공식 8 + 숙련 2 + 지혜 3")
	assert_true("bless" in pr.get_meta("bonus_action_spells", []), "신성한 도움 = 보너스 행동")


func test_shared_pool_and_no_slots() -> void:
	var w := make_world(["......"])
	var pr := _spawn("priest_acolyte")
	var ally := _spawn("cultist")
	w["grid"].place(pr, Vector2i(0, 0))
	w["grid"].place(ally, Vector2i(1, 0))
	ally.hp = 2
	assert_eq(pr.resource("innate_divine_aid"), 1)
	assert_eq(Spellcasting.can_cast(w, pr, "healing_word", Vector2i(1, 0)), "")
	assert_true(Spellcasting.cast(w, pr, "healing_word", Vector2i(1, 0), {"targets": [ally]}).get("ok", false))
	assert_eq(pr.resource("innate_divine_aid"), 0, "한 묶음에서 씀")
	pr.reset_turn()
	assert_true(Spellcasting.can_cast(w, pr, "bless", Vector2i(0, 0)) != "", "같은 묶음의 축복도 못 씀(슬롯 없음)")
	assert_eq(Spellcasting.can_cast(w, pr, "light", Vector2i(0, 0)), "", "소마법은 그대로")


func test_support_heals_hurt_ally() -> void:
	var w := make_world(["........"])
	var pr := _spawn("priest")
	var ally := _spawn("cultist_fanatic")
	var p := _foe()
	w["grid"].place(pr, Vector2i(0, 0))
	w["grid"].place(ally, Vector2i(1, 0))
	w["grid"].place(p, Vector2i(6, 0))
	ally.hp = 5
	AI.monster_turn(w, pr)
	assert_true(ally.hp > 5, "다친 아군 회복(%d)" % ally.hp)
	assert_eq(pr.resource("innate_divine_aid"), 2, "신성한 도움 한 번")


func test_caster_controls_first() -> void:
	var w := make_world(["........"])
	var f := _spawn("cultist_fanatic")
	var p := _foe()
	w["grid"].place(f, Vector2i(0, 0))
	w["grid"].place(p, Vector2i(5, 0))
	AI.monster_turn(w, f)
	assert_eq(f.resource("innate_hold_person"), 0, "괴물 속박부터")
	assert_true(f.resource("innate_spiritual_weapon") <= 1, "보너스 행동으로 영체 무기")
	f.reset_turn()
	AI.monster_turn(w, f)
	assert_eq(f.resource("innate_command"), 1, "다음 턴엔 명령(집중 없는 제압)")
	assert_eq(f.resource("innate_hold_person"), 0, "하루 횟수는 그대로")


func test_ai_area_spell_avoids_hitting_self() -> void:
	# 감사 D-10: 적 시전자가 붙어 있는 적들에게 화구를 쏴서 자기도 맞았다 — 시전자도 '아군'으로 센다
	var Builder := load("res://scripts/rules/character_builder.gd")
	var c: Node = own(Builder.build(Builder.default_spec("sorcerer", 5))["creature"])  # 위저드 기본은 방출학파(주문 조각 — 자기 보호)
	c.team = "enemy"
	if not c.spells.has("fireball"):
		c.spells.append("fireball")
	var w := make_world(["..........", "..........", "..........", ".........."])
	w["grid"].place(c, Vector2i(1, 1))
	var a := make_creature({"team": "party", "hp_max": 60})
	var b := make_creature({"team": "party", "hp_max": 60})
	w["grid"].place(a, Vector2i(2, 1))
	w["grid"].place(b, Vector2i(2, 2))
	c.reset_turn()
	var hp: int = c.hp
	AI._cast_best_area(w, c)
	assert_eq(c.hp, hp, "자기를 범위에 넣지 않는다")
	Spellcasting.instances.clear()
