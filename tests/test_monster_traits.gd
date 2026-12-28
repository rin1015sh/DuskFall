extends "res://tests/test_case.gd"
## 몬스터가 지닌 것들(scripts/rules/monster_traits.gd · scripts/ai/monster_tricks.gd — 2026-12-28)

const MF := preload("res://scripts/rules/monster_factory.gd")
const Traits := preload("res://scripts/rules/monster_traits.gd")
const Tricks := preload("res://scripts/ai/monster_tricks.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")


func _fight(monster: String, foe_at := Vector2i(8, 6), heroes := 1) -> Dictionary:
	var rows: Array = []
	for i in 16:
		rows.append(".".repeat(24))
	var w := make_world(rows)
	w["options"] = {"difficulty": "normal"}
	var party: Array = []
	for i in heroes:
		var hero := make_creature({"team": "party", "hp_max": 300, "abilities": {"dex": 1, "con": 1, "str": 1, "wis": 0}})
		hero.name = "hero%d" % i
		hero.initiative_bonus = 99
		w["grid"].place(hero, Vector2i(3, 6 + i))
		party.append(hero)
	var m := MF.spawn(monster, "enemy")
	m.name = monster
	own(m)
	w["grid"].place(m, foe_at, int(m.get_meta("cells", 1)))
	w["turns"].start_combat("", [], party + [m])
	return {"w": w, "hero": party[0], "m": m, "t": w["turns"]}


func test_flyers_take_off_and_fall() -> void:
	var f := _fight("wyvern")
	var m: Node = f["m"]
	assert_true(m.has_condition("flying"), "싸움이 시작되면 뜬다")
	assert_eq(int(m.altitude), 1)
	assert_eq(m.speed(), 16, "비행 속도")
	m.apply_condition("prone", 1, f["hero"])
	assert_false(m.has_condition("flying"), "넘어지면 떨어진다")
	assert_eq(int(m.altitude), 0)
	assert_eq(m.speed(), int(m.speed_tiles))
	m.remove_condition("prone")
	Traits.turn_start(f["w"], m)
	assert_true(m.has_condition("flying"), "다시 뜬다")
	f["t"].end_combat("victory")
	assert_eq(int(m.altitude), 0, "끝나면 내려앉는다")


func test_turn_end_aura_burns_the_near() -> void:
	var f := _fight("remorhaz", Vector2i(4, 5))
	Traits.turn_end(f["w"], f["m"])
	assert_true(f["hero"].hp < 300, "열기에 덴다")
	var g := _fight("remorhaz", Vector2i(12, 5))
	Traits.turn_end(g["w"], g["m"])
	assert_eq(g["hero"].hp, 300, "멀면 닿지 않는다")


func test_fear_aura_is_braved_once() -> void:
	var f := _fight("pit_fiend", Vector2i(5, 6))
	f["hero"].abilities["wis"] = -5
	f["hero"].save_overrides = {"wis": -30}
	Traits.turn_start(f["w"], f["hero"])
	assert_true(f["hero"].has_condition("frightened"))
	f["hero"].remove_condition("frightened")
	f["hero"].save_overrides = {"wis": 40}
	Traits.turn_start(f["w"], f["hero"])
	assert_eq(f["hero"].get_meta("aura_braved", []).size(), 1)
	f["hero"].save_overrides = {"wis": -30}
	Traits.turn_start(f["w"], f["hero"])
	assert_false(f["hero"].has_condition("frightened"), "한 번 버티면 그 싸움에서는 끝")


func test_death_burst_and_release() -> void:
	var f := _fight("balor", Vector2i(5, 5))
	Resolver.apply_damage(f["m"], [{"amount": 999, "damage_type": "radiant"}], {"attacker": f["hero"]})
	assert_true(f["m"].dead)
	assert_true(f["hero"].hp < 300, "죽으며 터진다")
	var g := _fight("remorhaz", Vector2i(4, 5))
	g["hero"].apply_condition("swallowed", -1, g["m"], {"escape_dc": 19, "dice": "6d6"})
	assert_true(g["hero"].has_condition("swallowed"))
	Resolver.apply_damage(g["m"], [{"amount": 10, "damage_type": "slashing"}], {"attacker": g["hero"]})
	assert_true(g["hero"].has_condition("swallowed"), "살살 때려서는 안 뱉는다")
	Resolver.apply_damage(g["m"], [{"amount": 31, "damage_type": "slashing"}], {"attacker": g["hero"]})
	assert_false(g["hero"].has_condition("swallowed"), "크게 다치면 뱉는다")
	g["hero"].apply_condition("restrained", -1, g["m"], {"escape_dc": 17, "grapple": true})
	Resolver.apply_damage(g["m"], [{"amount": 999, "damage_type": "slashing"}], {"attacker": g["hero"]})
	assert_false(g["hero"].has_condition("restrained"), "죽으면 놓는다")


func test_swallow_needs_a_held_foe() -> void:
	var f := _fight("remorhaz", Vector2i(4, 5))
	assert_false(Tricks.holds(f["m"], f["hero"]))
	f["hero"].apply_condition("restrained", -1, f["m"], {"escape_dc": 17, "grapple": true})
	assert_true(Tricks.holds(f["m"], f["hero"]))
	f["hero"].save_overrides = {"str": -30}
	f["m"].reset_turn()
	SimpleAI.monster_turn(f["w"], f["m"])
	assert_true(f["hero"].has_condition("swallowed"), "붙든 것을 삼킨다")


func test_hurt_and_wet_hooks() -> void:
	var f := _fight("water_elemental")
	var before: int = f["m"].speed()
	Resolver.apply_damage(f["m"], [{"amount": 3, "damage_type": "cold"}], {})
	assert_eq(f["m"].speed(), maxi(0, before - 4), "냉기에 굳는다")
	var g := _fight("fire_elemental")
	g["m"].apply_condition("wet", 2, g["hero"])
	assert_true(g["m"].hp < g["m"].hp_max, "물에 젖으면 다친다")


func test_tricks() -> void:
	var f := _fight("frost_giant", Vector2i(10, 6))
	f["m"].reset_turn()
	assert_true(Tricks.use(f["w"], f["m"], "start", f["hero"]))
	assert_eq(int(f["m"].temp_hp), 16)
	assert_true(f["m"].has_condition("war_cry"))
	f["m"].reset_turn()
	assert_false(Tricks.use(f["w"], f["m"], "start", f["hero"]), "재충전 중")
	var g := _fight("earth_elemental", Vector2i(9, 6))
	g["m"].reset_turn()
	assert_true(Tricks.use(g["w"], g["m"], "start", g["hero"]))
	assert_eq(g["w"]["grid"].distance_between(g["m"], g["hero"]), 1, "땅속으로 곁에 솟는다")
	var h := _fight("gnoll_warrior", Vector2i(4, 6))
	h["hero"].hp = 100
	h["m"].set_meta("smells_blood", true)
	h["m"].reset_turn()
	assert_true(Tricks.use(h["w"], h["m"], "end", h["hero"]), "광폭")
	h["m"].reset_turn()
	h["m"].set_meta("smells_blood", true)
	assert_false(Tricks.use(h["w"], h["m"], "end", h["hero"]), "하루 한 번")
	var b := _fight("balor", Vector2i(14, 6))
	b["m"].reset_turn()
	b["m"].remove_condition("flying")
	b["m"].altitude = 0
	assert_true(Tricks.use(b["w"], b["m"], "start", b["hero"]), "순간 이동")


func test_legendary_moves() -> void:
	var f := _fight("adult_white_dragon", Vector2i(7, 5))
	var r: Dictionary = preload("res://scripts/rules/legendary.gd").after_turn(f["w"], f["hero"])
	assert_true(r.get("ok", false), "다른 이의 턴 끝에 한 수")
	assert_true(f["m"].cooldowns.has("leg_freezing_burst"))


## 모든 몬스터: 둘과 붙여 세 턴을 스스로 둔다 — 멈추거나 오류가 나지 않는다. 데이터가 가리키는 상태·행동이 있다.
func _hurts_someone(id: String) -> bool:
	var f := _fight(id, Vector2i(6, 6), 2)
	for i in 3:
		if f["m"].dead:
			break
		f["m"].reset_turn()
		Traits.turn_start(f["w"], f["m"])
		SimpleAI.take_turn(f["w"], f["m"])
		Traits.turn_end(f["w"], f["m"])
	return f["w"]["grid"].creatures().any(func(o: Node) -> bool: return o.team == "party" and (o.hp < 300 or not o.conditions.is_empty()))


func test_every_monster_can_fight() -> void:
	var idle: Array = []
	for id: String in RulesDB.ids("monster"):
		var d := RulesDB.get_entry("monster", id)
		for a: Dictionary in d["actions"] + d.get("legendary", {}).get("moves", []) + d.get("bonus_actions", []):
			for e: Dictionary in a.get("on_hit", []) + a.get("fail", []):
				if e["type"] == "apply_condition":
					assert_true(RulesDB.has_entry("condition", str(e["id"])), "%s 상태 %s" % [id, e["id"]])
			if a.has("rampage"):
				assert_true(d["actions"].any(func(x: Dictionary) -> bool: return x["id"] == a["rampage"]["attack"]), "%s 광폭 공격" % id)
		for au: Dictionary in d.get("auras", []):
			for c: Dictionary in au.get("conditions", []):
				assert_true(RulesDB.has_entry("condition", str(c["id"])), "%s 오라 상태" % id)
		var hurt := false
		for go in 4:  # 세 턴을 내리 빗나가는 운은 다시 싸워 거른다 — 정말 못 싸우는 몬스터만 남는다
			hurt = hurt or _hurts_someone(id)
		if not hurt and not d["actions"].is_empty() and str(d["xp_category"]) not in ["zero", "civilian"]:  # 공격 없는 이(거울)는 받은 만큼 돌려줄 뿐
			idle.append(id)
	assert_true(idle.is_empty(), "네 번 싸워도 아무도 건드리지 못한 몬스터: %s" % str(idle))
	print("   손을 못 댄 몬스터: ", idle)
