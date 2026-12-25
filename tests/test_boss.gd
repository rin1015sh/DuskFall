extends "res://tests/test_case.gd"
## 우두머리 장치(scripts/rules/boss.gd — 2026-12-25): 단계 전환·수호막·예고 공격(떨어짐·끊김·비켜섬)·순간이동, 사거리 0 범위 행동, 데이터가 가리키는 이름.

const Boss := preload("res://scripts/rules/boss.gd")
const MF := preload("res://scripts/rules/monster_factory.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const Legendary := preload("res://scripts/rules/legendary.gd")

const Resolver := preload("res://scripts/rules/resolver.gd")


func _fight(monster: String, foe_at := Vector2i(8, 6), diff := "normal") -> Dictionary:
	var rows: Array = []
	for i in 14:
		rows.append(".".repeat(22))
	var w := make_world(rows)
	w["options"] = {"difficulty": diff}
	var hero := make_creature({"team": "party", "hp_max": 200, "abilities": {"dex": 1, "con": 1, "str": 1, "wis": 1}})
	hero.name = "hero"
	hero.initiative_bonus = 99  # 파티가 먼저(우두머리 턴은 시험이 직접 연다)
	w["grid"].place(hero, Vector2i(3, 6))
	var m := MF.spawn(monster, "enemy")
	m.name = monster
	own(m)
	w["grid"].place(m, foe_at, int(m.get_meta("cells", 1)))
	w["turns"].start_combat("", [], [hero, m])
	return {"w": w, "hero": hero, "m": m, "t": w["turns"]}


## 이 보스들은 모두 단계나 예고 공격이 있다. 데이터가 가리키는 몬스터·상태·표면이 있고 한영 글이 다 있다.
func test_every_boss_has_a_trick() -> void:
	var n := 0
	for id: String in RulesDB.ids("monster"):
		var d := RulesDB.get_entry("monster", id)
		var ids := {}
		for o: Dictionary in d.get("omens", []):
			assert_false(ids.has(o["id"]), "%s 겹친 예고 %s" % [id, o["id"]])
			ids[o["id"]] = true
			assert_true(int(o.get("phase", 0)) <= (d.get("phases", []) as Array).size(), "%s %s: 없는 단계" % [id, o["id"]])
			for c: Dictionary in o.get("conditions", []):
				assert_true(RulesDB.has_entry("condition", c["id"]), "%s 상태 %s" % [id, c["id"]])
			if o.has("surface"):
				assert_true(RulesDB.has_entry("surface", o["surface"]["id"]), "%s 표면 %s" % [id, o["surface"]["id"]])
		var last := 1.0
		for p: Dictionary in d.get("phases", []):
			assert_true(float(p["at_hp"]) < last, "%s 단계 차례" % id)
			last = float(p["at_hp"])
			for r: Dictionary in p.get("minions", []):
				assert_true(RulesDB.has_entry("monster", r["monster"]), "%s 부하 %s" % [id, r["monster"]])
			for c: Dictionary in p.get("conditions", []):
				assert_true(RulesDB.has_entry("condition", c["id"]), "%s 상태 %s" % [id, c["id"]])
			if p.has("cover"):
				assert_true(RulesDB.has_entry("surface", p["cover"]["id"]), "%s 덮개" % id)
		if d.has("phases"):
			n += 1
	assert_true(n >= 17, "단계 있는 우두머리 %d" % n)


func test_phase_wards_until_the_servants_fall() -> void:
	var f := _fight("bell_keeper")
	var m: Node = f["m"]
	Boss.update(f["w"])
	assert_eq(Boss.state(f["w"], m)["phase"], 0)
	m.hp = m.hp_max / 2
	m.apply_condition("prone", 0, f["hero"])
	Boss.update(f["w"])
	var st := Boss.state(f["w"], m)
	assert_eq(st["phase"], 1)
	assert_true(m.has_condition("boss_ward"), "수호막")
	assert_eq((st["ward"] as Array).size(), 1)
	var hp: int = m.hp
	Resolver.apply_damage(m, [{"amount": 20, "damage_type": "fire"}], {"source": f["hero"]})
	assert_eq(hp - m.hp, 10, "모든 피해 저항")
	Boss.update(f["w"])
	assert_eq(st["phase"], 1, "한 번만")
	for o: Node in f["w"]["grid"].creatures():
		if str(o.name) in st["ward"]:
			Resolver.apply_damage(o, [{"amount": 500, "damage_type": "fire"}], {"source": f["hero"]})
	Boss.update(f["w"])
	assert_false(m.has_condition("boss_ward"), "부하가 쓰러지면 걷힌다")


func test_story_difficulty_has_no_ward() -> void:
	var f := _fight("bell_keeper", Vector2i(8, 6), "story")
	f["m"].hp = 10
	Boss.update(f["w"])
	assert_eq(Boss.state(f["w"], f["m"])["phase"], 1)
	assert_false(f["m"].has_condition("boss_ward"))


## 한 번에 크게 깎이면 가운데 단계는 건너뛴다
func test_big_hit_skips_to_the_last_phase() -> void:
	var f := _fight("high_priest_bruna")
	f["m"].hp = 5
	Boss.update(f["w"])
	assert_eq(Boss.state(f["w"], f["m"])["phase"], 2)


func _until_omen(f: Dictionary) -> Dictionary:
	for i in 4:
		Boss.turn_start(f["w"], f["m"])
		if not (Boss.state(f["w"], f["m"])["omen"] as Dictionary).is_empty():
			break
	return Boss.state(f["w"], f["m"])["omen"]


func test_omen_warns_then_lands() -> void:
	var f := _fight("king_golem")
	var om := _until_omen(f)
	assert_eq(om["id"], "steward_leap")
	var cells := Boss.omen_cells(f["w"])
	assert_true(cells.has(Vector2i(3, 6)), "적 발밑")
	assert_true((f["w"]["grid"].get_meta("warned") as Dictionary).has(Vector2i(3, 6)), "AI도 안다")
	assert_eq(f["hero"].hp, 200, "예고할 때는 다치지 않는다")
	Boss.turn_start(f["w"], f["m"])
	assert_true(f["hero"].hp < 200, "그대로 서 있으면 맞는다")
	assert_true(f["w"]["grid"].distance_between(f["hero"], f["m"]) <= 2, "뛰어내렸다")


func test_stepping_out_is_safe_and_ai_does_it() -> void:
	var f := _fight("king_golem")
	_until_omen(f)
	var hero: Node = f["hero"]
	hero.reset_turn()
	hero.turn["movement"] = 6
	assert_true(Boss.step_out(f["w"], hero), "비킨다")
	assert_false(Boss.omen_cells(f["w"]).has(f["w"]["grid"].cell_of(hero)))
	var hp: int = hero.hp
	Boss.turn_start(f["w"], f["m"])
	assert_eq(hero.hp, hp, "비켜서면 안 맞는다")


func test_knocking_down_breaks_the_omen() -> void:
	var f := _fight("iren_foe")
	_until_omen(f)
	f["m"].apply_condition("prone", 0, f["hero"])
	Boss.update(f["w"])
	assert_true((Boss.state(f["w"], f["m"])["omen"] as Dictionary).is_empty(), "끊겼다")
	assert_eq(Boss.omen_cells(f["w"]).size(), 0)


## 고리 모양은 바짝 붙으면 안전하다
func test_ring_spares_the_close() -> void:
	var f := _fight("serei_dahm")
	f["w"]["grid"].move_creature(f["hero"], Vector2i(7, 6))
	_until_omen(f)
	assert_eq(Boss.state(f["w"], f["m"])["omen"]["id"], "candle_ring")
	assert_false(Boss.omen_cells(f["w"]).has(Vector2i(7, 6)))
	assert_true(Boss.omen_cells(f["w"]).has(Vector2i(4, 6)))


func test_state_survives_a_save() -> void:
	var f := _fight("king_golem")
	_until_omen(f)
	var n := Boss.omen_cells(f["w"]).size()
	f["w"]["boss"] = JSON.parse_string(JSON.stringify(f["w"]["boss"]))
	assert_eq(Boss.omen_cells(f["w"]).size(), n)
	Boss.turn_start(f["w"], f["m"])
	assert_true(f["hero"].hp < 200)


## 버그: 사거리 0 범위 행동(별 터짐·쏟아지는 모래)을 AI가 한 번도 안 썼다
func test_self_centred_burst_is_used() -> void:
	for id: String in ["heart_warden", "sand_golem"]:
		var f := _fight(id, Vector2i(4, 6))
		f["m"].reset_turn()
		f["m"].turn["movement"] = 5
		SimpleAI.monster_turn(f["w"], f["m"])
		var act := "nova" if id == "heart_warden" else "spilled_sand"
		assert_true(int(f["m"].cooldowns.get(act, 0)) > 0, "%s %s" % [id, act])


## 주문 쓰는 우두머리는 붙으면 안개 걸음으로 벗어난다
func test_caster_blinks_away() -> void:
	var f := _fight("osrel", Vector2i(4, 6))
	f["m"].reset_turn()
	assert_true(Boss.blink_spell(f["w"], f["m"], f["hero"]))
	assert_true(f["w"]["grid"].distance_between(f["m"], f["hero"]) >= 4)


func test_legendary_step() -> void:
	var f := _fight("iren_foe", Vector2i(16, 6))
	var d: int = f["w"]["grid"].distance_between(f["m"], f["hero"])
	assert_true(Legendary.after_turn(f["w"], f["hero"]).get("moved", false))
	assert_true(f["w"]["grid"].distance_between(f["m"], f["hero"]) < d)
	assert_eq(Legendary.left(f["w"], f["m"]), 0, "라운드에 한 번(보통)")
