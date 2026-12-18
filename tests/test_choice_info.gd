extends "res://tests/test_case.gd"
## 고르는 기능 선택지 이름·설명(2026-12-18): 모든 클래스·하위 클래스의 묻는 선택지가 id가 아니라 읽을 수 있는 이름을 갖는다.

const ChoiceInfo := preload("res://scenes/ui/choice_info.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Plan := preload("res://scripts/rules/level_up_plan.gd")


func _all_choice_features() -> Array:
	var out: Array = []
	for cls: Dictionary in RulesDB.entries("class"):
		var feats: Array = cls.get("features", []).duplicate()
		for sc: Dictionary in cls.get("subclasses", []):
			feats.append_array(sc.get("features", []))
		for f: Dictionary in feats:
			if str(f.get("choice_kind", "")) in Plan.ASK_KINDS and not (f.get("choices", []) as Array).is_empty():
				out.append(f)
	return out


func test_every_option_has_a_name_and_desc() -> void:
	ChoiceInfo.reset()
	for lang: String in ["ko", "en"]:
		UiText.lang = lang
		for f: Dictionary in _all_choice_features():
			for o: Variant in f["choices"]:
				var k := str(f["choice_kind"])
				assert_true(ChoiceInfo.has_name(k, str(f["id"]), str(o)), "%s %s:%s 이름 없음 → %s" % [lang, f["id"], o, ChoiceInfo.info(k, str(f["id"]), str(o))["name"]])
				if k != "spell_pick":  # 주문은 전투 설명 카드(action)로
					assert_true(str(ChoiceInfo.info(k, str(f["id"]), str(o))["desc"]) != "", "%s %s:%s 설명 없음" % [lang, f["id"], o])
	UiText.lang = "ko"


func test_fighter_maneuver_reads_as_name() -> void:
	UiText.lang = "ko"
	var i := ChoiceInfo.info("special_attack", "manoeuvres", "wa_m_commanders_strike")
	assert_eq(i["name"], "지휘 일격")
	assert_eq(i["action"], "wa_m_commanders_strike")
	var inv := ChoiceInfo.info("option", "eldritch_invocations_5", "agonizing_blast")
	assert_eq(inv["name"], "고통의 화살")
	var land := ChoiceInfo.info("option", "circle_land_spells", "arctic")
	assert_true(str(land["desc"]).contains("항상 준비"), str(land["desc"]))
	var disc := ChoiceInfo.info("option", "elemental_disciplines", "blade_of_rime")
	assert_eq(disc["name"], "서리의 검")
	assert_true(str(disc["action"]).begins_with("feature:"), str(disc))


func test_info_card_popup_and_pin() -> void:
	UiText.lang = "ko"
	var InfoCard: GDScript = load("res://scenes/ui/info_card.gd")
	var d: Dictionary = InfoCard.from_action({}, null, "feature:second_wind")
	assert_true(str(d["title"]) != "", str(d))
	var host := Control.new()
	(Engine.get_main_loop() as SceneTree).root.add_child(host)
	var card: PanelContainer = InfoCard.popup(host, d)
	assert_true(is_instance_valid(card) and host.has_meta(InfoCard.POPUP_META), "설명 창이 떠야 한다")
	InfoCard.close_popup(host)
	assert_false(host.has_meta(InfoCard.POPUP_META))
	host.free()
	# 툴팁 고정(살펴보기 T): 첫 줄 제목 + 나머지 링크 글
	var ti: Node = (Engine.get_main_loop() as SceneTree).root.get_node("TermInspect")
	ti.set_active(true)
	ti.open_text("밀치기\n보너스 행동 · 적을 밀어낸다")
	assert_eq(ti._cards.size(), 1)
	ti.set_active(false)
	assert_eq(ti._cards.size(), 0)
