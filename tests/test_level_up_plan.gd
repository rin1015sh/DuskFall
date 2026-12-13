extends "res://tests/test_case.gd"
## BG3식 레벨 업 창의 규칙 쪽(scripts/rules/level_up_plan.gd, 2026-12-06): 모든 클래스가 1 → 상한까지 창의 기본 선택으로 오르고,
## 모든 클래스를 두 번째 클래스로 넣을 수 있다(멀티클래스). 하위 클래스·고르는 기능·새 주문을 고르면 그대로 들어간다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Plan := preload("res://scripts/rules/level_up_plan.gd")

const W := {"xp": 9999999}


func _make(cid: String, lv := 1) -> Node:
	return own(Builder.build(Builder.default_spec(cid, lv))["creature"])


func test_every_class_levels_to_cap_with_defaults() -> void:
	var cap := Progression.level_cap()
	for cid: String in RulesDB.ids("class"):
		var c := _make(cid)
		while c.level < cap:
			var picks := Plan.default_picks(c, cid)
			if Plan.preview_spec(c, picks).is_empty():
				_fail("미리보기 실패", "%s %d → %d: %s" % [cid, c.level, c.level + 1, str(Builder.validate(Progression.next_spec(c, cid, Plan.extra_of(c, picks))))])
				break
			if not Plan.apply(W, c, picks):
				_fail("레벨 업 실패", "%s %d" % [cid, c.level])
				break
		assert_eq(c.level, cap, cid)


func test_every_class_can_multiclass_into_every_other() -> void:
	for a: String in ["fighter", "wizard", "cleric"]:
		for b: String in RulesDB.ids("class"):
			if a == b:
				continue
			var c := _make(a, 2)
			var picks := Plan.default_picks(c, b)
			assert_true(Plan.apply(W, c, picks), "%s 2 + %s 1" % [a, b])
			assert_eq(c.class_level(b), 1, "%s → %s" % [a, b])
			assert_eq(c.class_level(a), 2)
			# 두 번째 클래스로 몇 레벨 더(하위 클래스 레벨까지)
			for i in 3:
				assert_true(Plan.apply(W, c, Plan.default_picks(c, b)), "%s %d레벨" % [b, c.class_level(b) + 1])
			assert_eq(c.class_level(b), 4, b)
			var sub := str(c.subclass_ids.get(b, ""))
			assert_true(sub != "", "%s 하위 클래스 생김" % b)
			assert_true(Plan.apply(W, c, Plan.default_picks(c, a)), "멀티클래스 뒤 주 클래스 %s 다시" % a)
			assert_eq(c.class_level(a), 3, a)


func test_subclass_step_and_pick() -> void:
	var c := _make("fighter", 2)
	var p := Plan.plan(c, "fighter")
	assert_eq((p["subclass_options"] as Array).size(), 4, "파이터 3레벨 — 하위 클래스 고르기")
	var picks := Plan.default_picks(c, "fighter")
	picks["subclass"] = "battle_master"
	for ch: Dictionary in Plan.choices(c, "fighter", "battle_master"):
		picks["choices"][ch["id"]] = ch["default"]
	assert_true(Plan.apply(W, c, picks))
	assert_eq(str(c.subclass_ids.get("fighter", c.subclass_id)), "battle_master")
	assert_eq((Plan.plan(c, "fighter")["subclass_options"] as Array).size(), 0, "4레벨엔 하위 클래스 단계 없음")


func test_new_class_subclass_at_level_one() -> void:
	var c := _make("fighter", 2)
	var p := Plan.plan(c, "warlock")
	assert_true((p["subclass_options"] as Array).size() >= 4, "워락은 1레벨 하위 클래스 — 새 클래스로 넣을 때 고른다")
	var picks := Plan.default_picks(c, "warlock")
	picks["subclass"] = "great_old_one"
	assert_true(Plan.apply(W, c, picks))
	assert_eq(str(c.subclass_ids.get("warlock", "")), "great_old_one")


func test_choice_feature_pick() -> void:
	var c := _make("ranger", 1)
	var ch: Array = Plan.choices(c, "ranger", "")
	var fs: Array = ch.filter(func(x: Dictionary) -> bool: return x["id"] == "fighting_style")
	assert_eq(fs.size(), 1, "레인저 2레벨 전투 방식")
	var opts: Array = fs[0]["options"]
	var picks := Plan.default_picks(c, "ranger")
	picks["choices"]["fighting_style"] = opts[opts.size() - 1]
	assert_true(Plan.apply(W, c, picks))
	assert_true(str(opts[opts.size() - 1]) in c.features, "고른 전투 방식: " + str(opts[opts.size() - 1]))


func test_wizard_learns_picked_spells() -> void:
	var c := _make("wizard", 2)
	var p := Plan.plan(c, "wizard")
	assert_eq(int(p["spells_n"]), 2, "위저드는 레벨마다 주문서에 2개")
	var pool: Array = p["spell_pool"]
	var want: Array = [pool[pool.size() - 1], pool[pool.size() - 2]]
	var picks := Plan.default_picks(c, "wizard")
	picks["learn_spells"] = want
	var book_before: int = c.spellbook.size()
	assert_true(Plan.apply(W, c, picks))
	for sid: String in want:
		assert_true(sid in c.spellbook, "주문서에 " + sid)
	assert_true(c.spellbook.size() >= book_before + 2, "주문서가 2개 이상 늘었다")


func test_known_caster_learns_and_cantrip() -> void:
	var c := _make("sorcerer", 3)
	var p := Plan.plan(c, "sorcerer")
	assert_true(int(p["spells_n"]) >= 1, "소서러 4레벨 새 주문")
	assert_eq(int(p["cantrips_n"]), 1, "소서러 4레벨 소마법 +1")
	var picks := Plan.default_picks(c, "sorcerer")
	var cp: Array = p["cantrip_pool"]
	var sp: Array = p["spell_pool"]
	picks["learn_cantrips"] = [cp[cp.size() - 1]]
	picks["learn_spells"] = [sp[sp.size() - 1]]
	picks["asi_pick"] = {"cha": 2}
	assert_true(Plan.apply(W, c, picks))
	assert_true(str(cp[cp.size() - 1]) in c.spells, "고른 소마법")
	assert_true(str(sp[sp.size() - 1]) in c.spells, "고른 주문")


func test_prepared_caster_learns_nothing() -> void:
	var c := _make("cleric", 1)
	assert_eq(int(Plan.plan(c, "cleric")["spells_n"]), 0, "준비형은 주문서 창에서 준비")


func test_window_confirms_level_up() -> void:
	var c := _make("fighter", 2)
	var Win := load("res://scenes/ui/level_up_window.gd")
	var win: Control = own(Win.new())
	tree.root.add_child(win)
	var got: Array = []
	win.closed.connect(func(applied: bool) -> void: got.append(applied))
	win.open(W, c)
	assert_true("subclass" in win.steps(), "파이터 3레벨 — 하위 직업 단계")
	win._goto("subclass")
	win.picks["subclass"] = "eldritch_knight"
	assert_true(win.confirm(), "확정")
	assert_eq(got, [true])
	assert_eq(c.level, 3)
	assert_eq(str(c.subclass_ids.get("fighter", c.subclass_id)), "eldritch_knight")
	win.open(W, c)
	win._set_class("wizard")
	assert_true("spells" in win.steps(), "멀티클래스 위저드 — 주문 단계")
	assert_true(win.confirm())
	assert_eq(c.class_level("wizard"), 1, "멀티클래스 확정")
	tree.root.remove_child(win)


## 기본은 지금 직업 바로 올리기, 멀티클래스는 왼쪽 위 버튼으로 연 고르기 창에서(2026-12-06 BG3식)
func test_window_defaults_to_current_class_and_multiclass_button() -> void:
	var c := _make("fighter", 2)
	var Win := load("res://scenes/ui/level_up_window.gd")
	var win: Control = own(Win.new())
	tree.root.add_child(win)
	win.open(W, c)
	assert_eq(str(win.picks["class"]), "fighter", "처음엔 지금 직업")
	assert_true(not win.mc_open, "멀티클래스 창은 닫힌 채")
	assert_true(win._mc_btn.visible, "직업 단계 왼쪽 위 멀티클래스 버튼")
	assert_true(not (win._info.get("feature_ids", []) as Array).is_empty(), "얻는 특성 미리보기")
	win.toggle_multiclass()
	assert_true(win.mc_open and win.step == "class", "버튼 → 고르기 창")
	win._pick_class("rogue")
	assert_true(not win.mc_open, "고르면 레벨 업 창으로 돌아감")
	assert_eq(str(win.picks["class"]), "rogue")
	win._pick_class("fighter")
	assert_eq(str(win.picks["class"]), "fighter", "되돌리기")
	win._goto("summary")
	assert_true(not win._mc_btn.visible, "다른 단계엔 버튼 없음")
	tree.root.remove_child(win)


## 뒷레벨 추가분(2026-12-12, ROADMAP 레벨 업 창 남은 것): 이미 가진 고르는 기능이 레벨표(count_by_level)로 늘어나면
## 늘어난 수만 묻고, 앞서 고른 것은 그대로 두며 선택지에서 뺀다. 배틀 마스터 기법 3 → 7레벨 5.
func test_count_by_level_asks_added_picks() -> void:
	var c := _make("fighter", 2)
	var picks := Plan.default_picks(c, "fighter")
	picks["subclass"] = "battle_master"
	picks["choices"]["manoeuvres"] = ["wa_m_riposte", "wa_m_rally", "wa_m_trip_attack"]
	assert_true(Plan.apply(W, c, picks))
	while c.level < 6:
		assert_true(Plan.apply(W, c, Plan.default_picks(c, "fighter")))
	var asked: Dictionary = {}
	for ch: Dictionary in Plan.choices(c, "fighter", "battle_master"):
		if ch["id"] == "manoeuvres":
			asked = ch
	assert_false(asked.is_empty(), "7레벨에 기법 추가분을 묻는다")
	assert_eq(int(asked["n"]), 2, "3 → 5: 둘")
	assert_eq(asked["keep"], ["wa_m_riposte", "wa_m_rally", "wa_m_trip_attack"])
	assert_false("wa_m_riposte" in asked["options"], "이미 배운 것은 선택지에 없음")
	var p7 := Plan.default_picks(c, "fighter")
	p7["choices"]["manoeuvres"] = ["wa_m_pushing_attack", "wa_m_menacing_attack"]
	assert_true(Plan.apply(W, c, p7))
	var learned: Array = c.get_meta("special_attacks", [])
	for m: String in ["wa_m_riposte", "wa_m_rally", "wa_m_trip_attack", "wa_m_pushing_attack", "wa_m_menacing_attack"]:
		assert_true(m in learned, m)
	assert_eq(learned.size(), 5)
	var none := true
	for ch: Dictionary in Plan.choices(c, "fighter", "battle_master"):
		none = none and ch["id"] != "manoeuvres"
	assert_true(none, "8레벨엔 기법 추가 없음")


## BG3: 아는 주문형은 레벨 업 창 안에서 아는 주문 하나를 바꾼다(2026-12-13 — 전엔 레벨 업 뒤 주문서 교체 창)
func test_known_caster_swaps_spell_in_level_up() -> void:
	var c := _make("sorcerer", 2)
	var p := Plan.plan(c, "sorcerer")
	assert_eq(int(p["swap_n"]), 1, "소서러는 레벨마다 1개")
	var out_id := str((p["swap_out_pool"] as Array)[0])
	var picks := Plan.default_picks(c, "sorcerer")
	var pool: Array = (p["spell_pool"] as Array).filter(func(s: String) -> bool: return not s in picks["learn_spells"])
	var in_id := str(pool[pool.size() - 1])
	picks["swap_out"] = out_id
	picks["swap_in"] = in_id
	var before := (c.prepared_by_class.get("sorcerer", []) as Array).size()
	assert_true(Plan.apply(W, c, picks))
	assert_false(out_id in c.spells, "뺀 주문")
	assert_true(in_id in c.spells, "넣은 주문")
	for s: String in picks["learn_spells"]:
		assert_true(s in c.spells, "새로 배운 주문도 그대로")
	assert_eq((c.prepared_by_class.get("sorcerer", []) as Array).size(), before + int(p["spells_n"]), "아는 주문 수")
	assert_eq(c.prep_swaps, 0, "레벨 업 뒤 교체 창을 따로 열지 않는다")


func test_swap_optional_and_not_for_prepared() -> void:
	var c := _make("warlock", 2)
	var picks := Plan.default_picks(c, "warlock")
	var known := (c.prepared_by_class.get("warlock", []) as Array).duplicate()
	assert_true(Plan.apply(W, c, picks), "안 바꿔도 된다")
	for s: String in known:
		assert_true(s in c.spells, "그대로: " + s)
	assert_eq(int(Plan.plan(_make("cleric", 2), "cleric")["swap_n"]), 0, "준비형은 없음")


## BG3 레벨 업 '주문 준비' 탭(2026-12-13): 준비형·주문서형은 새 레벨의 준비 수만큼 레벨 업 창에서 고른다
func test_prepare_step_cleric_and_wizard() -> void:
	var cl := _make("cleric", 2)
	var p := Plan.plan(cl, "cleric")
	assert_true(int(p["prepare_n"]) > 0, "클레릭은 준비 단계")
	var picks := Plan.default_picks(cl, "cleric")
	assert_eq((picks["prepare"] as Array).size(), mini(int(p["prepare_n"]), (p["prepare_pool"] as Array).size()), "기본값은 가득")
	var pool: Array = (p["prepare_pool"] as Array).filter(func(s: String) -> bool: return not s in picks["prepare"])
	var newone := str(pool[pool.size() - 1])
	var dropped := str(picks["prepare"][0])
	picks["prepare"] = (picks["prepare"] as Array).slice(1) + [newone]
	assert_true(Plan.apply(W, cl, picks))
	assert_true(newone in cl.spells, "고른 주문을 준비")
	assert_false(dropped in cl.prepared_by_class.get("cleric", []), "뺀 주문은 준비 안 됨")
	var wz := _make("wizard", 2)
	var wp := Plan.plan(wz, "wizard")
	var wpk := Plan.default_picks(wz, "wizard")
	var learn: Array = wpk["learn_spells"]
	assert_true(int(wp["prepare_n"]) > 0)
	for s: String in learn:
		assert_true(s in wpk["prepare"] or (wpk["prepare"] as Array).size() == int(wp["prepare_n"]), "배운 주문도 준비 후보")
	assert_true(Plan.apply(W, wz, wpk))
	for s: String in wpk["prepare"]:
		assert_true(s in wz.spells, "위저드 준비: " + s)
	assert_eq(int(Plan.plan(_make("sorcerer", 2), "sorcerer")["prepare_n"]), 0, "아는 주문형은 준비 단계 없음")
