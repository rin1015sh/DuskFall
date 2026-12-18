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
	assert_true(ss.spells.size() > before.spells.size(), "주문 저격수: 소마법 1")
	var ma := _level_with_feat("martial_adept")
	assert_eq((ma.get_meta("special_attacks", []) as Array).size(), 2, "전투 기법 연마: 기법 2")


func test_ritual_caster_offers_only_rituals() -> void:
	# 감사 D5: 의식 시전자 재주가 의식이 아닌 주문(Longstrider·Jump·Disguise Self·Speak with Dead)을 줬다 — BG3 의식 목록대로
	for sid: String in RulesDB.get_entry("feat", "ritual_caster")["choose"]["from"]:
		assert_true(bool(RulesDB.get_entry("spell", sid).get("cast", {}).get("ritual", false)), sid + "은(는) 의식")


class FakeWin:
	var picks: Dictionary
	var c: Node
	func _refresh() -> void:
		pass


## 사용자 2026-12-11(BG3 재주 창): 능력치 향상도 재주 하나 — 고르면 0/2에서 − + 배정, 다른 재주는 하위 선택 기본값·수 제한.
func test_feat_page_choose_and_assign() -> void:
	const FeatPage := preload("res://scenes/ui/level_up_feat_page.gd")
	var rg: Node = own(Builder.build(Builder.default_spec("rogue", 3))["creature"])
	var w := FakeWin.new()
	w.c = rg
	w.picks = {"choices": {}, "asi_pick": {}}
	FeatPage.choose(w, FeatPage.ASI)
	assert_false(FeatPage.done(w.picks, rg), "0/2 — 보류")
	FeatPage.bump(w, "dex", 1)
	FeatPage.bump(w, "wis", 1)
	FeatPage.bump(w, "con", 1)
	assert_eq(w.picks["asi_pick"], {"dex": 1, "wis": 1}, "+1·+1, 몫을 넘기지 않음")
	assert_true(FeatPage.done(w.picks, rg))
	FeatPage.choose(w, "weapon_master")
	assert_eq((w.picks["choices"]["weapon_master"] as Array).size(), 4, "무기 4종 기본값")
	assert_false((w.picks["choices"]["weapon_master"] as Array).any(func(x: String) -> bool: return x in rg.weapon_proficiencies), "이미 숙련인 것은 빼고")
	assert_eq(int(w.picks["asi_pick"].get("dex", 0)), 1, "+1은 높은 쪽(민첩)")
	assert_true(FeatPage.done(w.picks, rg))
	FeatPage.toggle(w, "weapon_master", "", str(w.picks["choices"]["weapon_master"][0]), 4)
	assert_false(FeatPage.done(w.picks, rg), "3/4 — 보류")
	var fi: Node = own(Builder.build(Builder.default_spec("fighter", 3))["creature"])
	w.c = fi
	w.picks = {"choices": {}, "asi_pick": {}}
	FeatPage.choose(w, "weapon_master")
	assert_true(FeatPage.done(w.picks, fi), "전사는 다 숙련 — 고를 것 0이면 끝")


func test_asi_split_one_one() -> void:
	var r := Builder.build(Builder.default_spec("fighter", 3))
	var c: Node = own(r["creature"])
	var s0: int = c.abilities["wis"]
	var c0: int = c.abilities["cha"]
	assert_true(Progression.level_up({"xp": 999999}, c, "fighter", {"asi_pick": {"wis": 1, "cha": 1}}))
	assert_eq([c.abilities["wis"], c.abilities["cha"]], [s0 + 1, c0 + 1], "두 능력치에 +1씩")


## 고른 하위 선택이 레벨 업에 그대로 들어간다(무기의 달인 → 그 무기 숙련).
func test_feat_page_choice_applies() -> void:
	const FeatPage := preload("res://scenes/ui/level_up_feat_page.gd")
	const Plan := preload("res://scripts/rules/level_up_plan.gd")
	var rg: Node = own(Builder.build(Builder.default_spec("rogue", 3))["creature"])
	var w := FakeWin.new()
	w.c = rg
	w.picks = Plan.default_picks(rg, "rogue")
	FeatPage.choose(w, "weapon_master")
	var got: Array = w.picks["choices"]["weapon_master"]
	assert_true(Plan.apply({"xp": 999999}, rg, w.picks))
	assert_eq(rg.level, 4)
	assert_true(got.all(func(x: String) -> bool: return x in rg.weapon_proficiencies), "고른 무기 숙련: %s" % str(got))
