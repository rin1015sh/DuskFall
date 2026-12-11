extends "res://tests/test_case.gd"
## 반응 정리(2026-12-05): 여러 반응 창은 이니셔티브 순, 반격(기법)도 반응 설정을 따르고, 수동 턴제에서는 반응이 발동한다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func test_reaction_windows_in_initiative_order() -> void:
	var w := make_world(["....."])
	var a := make_creature({"team": "party"})
	var b := make_creature({"team": "party"})
	var c := make_creature({"team": "enemy"})
	w["grid"].place(a, Vector2i(0, 0))
	w["grid"].place(b, Vector2i(1, 0))
	w["grid"].place(c, Vector2i(2, 0))
	a.initiative = 3
	b.initiative = 9
	c.initiative = 5
	assert_eq(w["reactions"]._by_initiative(w["grid"]), [b, c, a])


func test_riposte_respects_reaction_setting() -> void:
	var spec := Builder.default_spec("fighter", 3)
	spec.merge({"subclass": "battle_master", "manoeuvres": ["wa_m_rally", "wa_m_riposte", "wa_m_precision_attack"]}, true)
	var c: Node = own(Builder.build(spec)["creature"])
	assert_true(c.known_reactions.has("riposte"), "반격이 반응 목록에(설정 탭에서 켜고 끔)")
	var e := make_creature({"team": "enemy", "ac_base": 5, "hp_max": 100})
	var w := make_world(["....."])
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(e, Vector2i(1, 0))
	c.reset_turn()
	c.refresh_reaction()
	c.reaction_settings["riposte"] = "off"
	var atk := {"name": "몽둥이", "bonus": 0, "kind": "melee", "weapon": false, "damage": [{"dice": "5", "damage_type": "bludgeoning"}]}
	Dice.force([2, 15, 4, 4])
	Resolver.attack(e, c, atk, w["grid"].attack_context(e, c))
	assert_true(c.can_react(), "반응 설정 끔이면 반격하지 않는다")
	c.reaction_settings["riposte"] = "auto"
	Dice.force([2, 15, 4, 4])
	Resolver.attack(e, c, atk, w["grid"].attack_context(e, c))
	assert_false(c.can_react(), "자동이면 반격")


func test_manual_turn_mode_allows_reactions() -> void:
	var w := make_world(["..."])
	var a := make_creature({"team": "party"})
	w["grid"].place(a, Vector2i(0, 0))
	EventBus.realtime = true
	w["turns"].start_manual([a])
	assert_false(EventBus.realtime, "수동 턴제는 턴제 — 반응이 막히지 않는다")
	w["turns"].end_combat("victory")


func test_enemy_reactions_never_ask_player() -> void:
	# 감사 D-9: 적 반응(방패 등)을 플레이어에게 묻고 답을 적에 저장했다 — 적은 AI(auto_yes)가 정한다
	var w := make_world(["..."])
	var e := make_creature({"team": "enemy"})
	w["grid"].place(e, Vector2i(0, 0))
	e.known_reactions.append("shield")
	e.reaction_settings["shield"] = "ask"
	e.refresh_reaction()
	var rq: Node = w["reactions"]
	var asked := []
	rq.ask_callback = func(c: Node, id: String, _i: Dictionary) -> bool:
		asked.append(id)
		return false
	var used: bool = rq.offer(e, "shield", {}, func() -> void: pass, true)
	assert_true(used, "적은 AI 판단(auto_yes)대로")
	assert_eq(asked.size(), 0, "플레이어에게 묻지 않는다")
	var p := make_creature({"team": "party"})
	w["grid"].place(p, Vector2i(2, 0))
	p.known_reactions.append("shield")
	p.reaction_settings["shield"] = "ask"
	p.refresh_reaction()
	rq.offer(p, "shield", {}, func() -> void: pass, true)
	assert_eq(asked, ["shield"], "파티는 묻는다")


func test_shield_blocks_magic_missile() -> void:
	# 감사 P2: 방패가 마법 화살에 반응하지 않았다(BG3: 다트 피해 0)
	var w := make_world(["......"])
	var caster: Node = own(Builder.build(Builder.default_spec("wizard", 1))["creature"])
	var tgt: Node = own(Builder.build(Builder.default_spec("wizard", 1))["creature"])
	caster.team = "enemy"
	w["grid"].place(caster, Vector2i(0, 0))
	w["grid"].place(tgt, Vector2i(4, 0))
	for c: Node in [caster, tgt]:
		c.reset_turn()
		c.refresh_reaction()
	if not caster.spells.has("magic_missile"):
		caster.spells.append("magic_missile")
	if not tgt.spells.has("shield"):
		tgt.spells.append("shield")
	if not tgt.known_reactions.has("shield"):
		tgt.known_reactions.append("shield")
	tgt.reaction_settings["shield"] = "auto"
	var hp: int = tgt.hp
	var r: Dictionary = load("res://scripts/rules/spellcasting.gd").cast(w, caster, "magic_missile", Vector2i(4, 0))
	assert_true(r.get("ok", false), str(r))
	assert_eq(tgt.hp, hp, "방패로 다트가 모두 막힌다")
	assert_false(tgt.can_react(), "반응을 썼다")
