extends "res://tests/test_case.gd"
## 레벨 업 재주 고르기(BG3식, changes.md 2026-11-24): 능력치 향상 레벨에서 능력치 +2 또는 일반 재주를 고른다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Progression := preload("res://scripts/rules/progression.gd")


func test_feat_pick_on_asi_level() -> void:
	var r := Builder.build(Builder.default_spec("fighter", 3))
	var c: Node = own(r["creature"])
	var w := {"xp": 999999}
	assert_eq(Progression.asi_level_for(c, "fighter"), 4)
	var picks: Array = Progression.feat_choices(c, "fighter")
	assert_true(picks.size() > 6, "능력치 +2와 재주들")
	var gwm: Array = picks.filter(func(p: Dictionary) -> bool: return str(p["pick"].get("feat", "")) == "great_weapon_master")
	assert_eq(gwm.size(), 1)
	assert_true(Progression.level_up(w, c, "fighter", {"asi_pick": gwm[0]["pick"]}))
	assert_eq(c.level, 4)
	assert_true(c.feature_data.has("great_weapon_master"), "고른 재주")
	assert_eq(Progression.asi_level_for(c, "fighter"), 0, "5레벨은 향상 없음")


func test_athlete_auto_ability() -> void:
	var r := Builder.build(Builder.default_spec("fighter", 3))
	var c: Node = own(r["creature"])
	var p: Array = Progression.feat_choices(c, "fighter").filter(func(x: Dictionary) -> bool: return str(x["pick"].get("feat", "")) == "athlete")
	assert_eq(p.size(), 1)
	var str_before: int = c.abilities["str"]
	assert_true(Progression.level_up({"xp": 999999}, c, "fighter", {"asi_pick": p[0]["pick"]}))
	assert_true(int(c.abilities["str"]) + int(c.abilities["dex"]) > str_before + int(r["creature"].abilities["dex"]) - 1, "고르는 +1 자동")


func _level_with_feat(fid: String) -> Node:
	var c: Node = own(Builder.build(Builder.default_spec("fighter", 3))["creature"])
	var p: Array = Progression.feat_choices(c, "fighter").filter(func(x: Dictionary) -> bool: return str(x["pick"].get("feat", "")) == fid)
	assert_eq(p.size(), 1, fid + " 고를 수 있다")
	assert_true(Progression.level_up({"xp": 999999}, c, "fighter", {"asi_pick": p[0]["pick"]}), fid + " 레벨 업")
	return c


func test_choose_feats_give_something() -> void:
	# 감사 D-16: 고르는 재주를 골라도 하위 선택이 없어 얻는 것이 0이었다 — 기본 선택을 채운다
	var before: Node = own(Builder.build(Builder.default_spec("fighter", 3))["creature"])
	var sk := _level_with_feat("skilled")
	assert_eq(sk.skill_bonuses.size(), before.skill_bonuses.size() + 3, "숙련: 기술 3개")
	var mi := _level_with_feat("magic_initiate_wizard")
	assert_eq(mi.spells.size(), before.spells.size() + 3, "마법 입문: 소마법 2 + 1레벨 1")
	var ss := _level_with_feat("spell_sniper")
	assert_true(ss.spells.size() > before.spells.size(), "주문 저격: 소마법 1")
	var ma := _level_with_feat("martial_adept")
	assert_eq((ma.get_meta("special_attacks", []) as Array).size(), 2, "전투 기법 연마: 기법 2")


func test_ritual_caster_offers_only_rituals() -> void:
	# 감사 D5: 의식 시전자 재주가 의식이 아닌 주문(Longstrider·Jump·Disguise Self·Speak with Dead)을 줬다 — BG3 의식 목록대로
	for sid: String in RulesDB.get_entry("feat", "ritual_caster")["choose"]["from"]:
		assert_true(bool(RulesDB.get_entry("spell", sid).get("cast", {}).get("ritual", false)), sid + "은(는) 의식")


## 감사 P2: 능력치 향상 +1·+1(BG3) — 누르기는 늘 합 2를 지키고, 명세가 받아들인다.
func test_asi_split_one_one() -> void:
	const Plan := preload("res://scripts/rules/level_up_plan.gd")
	var ab := {"str": 15, "dex": 14, "con": 13, "int": 10, "wis": 12, "cha": 19}
	var p: Dictionary = Plan.asi_tap({}, "str", ab)
	assert_eq(p, {"str": 2})
	p = Plan.asi_tap(p, "dex", ab)
	assert_eq(p, {"str": 1, "dex": 1}, "다른 능력치 → 나눔")
	p = Plan.asi_tap(p, "con", ab)
	assert_eq(p, {"dex": 1, "con": 1}, "먼저 고른 것을 뺀다")
	p = Plan.asi_tap(p, "con", ab)
	assert_eq(p, {"con": 2}, "다시 누르면 +2")
	assert_eq(Plan.asi_tap({"feat": "alert"}, "cha", ab), {"cha": 1}, "19면 +1까지")
	assert_eq(Plan.asi_tap({"str": 2}, "cha", {"cha": 20}), {"str": 2}, "20이면 그대로")
	var r := Builder.build(Builder.default_spec("fighter", 3))
	var c: Node = own(r["creature"])
	var s0: int = c.abilities["wis"]
	var c0: int = c.abilities["cha"]
	assert_true(Progression.level_up({"xp": 999999}, c, "fighter", {"asi_pick": {"wis": 1, "cha": 1}}))
	assert_eq([c.abilities["wis"], c.abilities["cha"]], [s0 + 1, c0 + 1], "두 능력치에 +1씩")
