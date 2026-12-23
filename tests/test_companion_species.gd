extends "res://tests/test_case.gd"
## 동료의 규칙 종족 = 이야기 속 종족(2026-12-23 — docs/story/companions.md, 모습은 appearance.json people)

const WB := preload("res://scripts/rules/world_builder.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")


func _companions() -> Array:
	var out: Array = []
	for m: Dictionary in RulesDB.entries("map"):
		_walk(m, str(m["id"]), out)
	return out


func _walk(o: Variant, map_id: String, out: Array) -> void:
	if o is Dictionary:
		if o.get("companion") is Dictionary and o.has("id"):
			out.append([map_id, str(o["id"]), o["companion"]])
		for v: Variant in o.values():
			_walk(v, map_id, out)
	elif o is Array:
		for v: Variant in o:
			_walk(v, map_id, out)


func test_rules_species_matches_story() -> void:
	var seen := {}
	for e: Array in _companions():
		var person: Dictionary = Appearance.entry("person_" + str(e[1]).get_slice("_", 0))
		if person.is_empty():
			continue
		for level: int in [1, 5, 12]:
			var spec := WB.companion_spec(e[2], level)
			assert_eq(str(spec["species"]), str(person["species"]), "%s %s" % [e[0], e[1]])
			var r: Dictionary = Builder.build(spec)
			assert_true(r["creature"] != null, "%s %d레벨: %s" % [e[1], level, str(r.get("errors", []))])
			if r["creature"] != null:
				own(r["creature"])
		seen[str(person["id"])] = true
	assert_eq(seen.size(), 8, "동료 여덟 모두")


func test_species_traits_apply() -> void:
	var comps := {}
	for e: Array in _companions():
		comps[e[1]] = e[2]
	var bruna: Node = own(Builder.build(WB.companion_spec(comps["bruna"], 5))["creature"])
	assert_true(bruna.has_cap("carry_quarter_more"), "브루나 — 인간의 다재다능")
	assert_false(bruna.resists("poison"), "브루나 — 드워프 독 저항 없음")
	var orso: Node = own(Builder.build(WB.companion_spec(comps["orso"], 5))["creature"])
	assert_true(orso.has_cap("savage_attacks"), "오르소 — 야만적인 공격")
	assert_false(orso.has_cap("reroll_natural_1"), "오르소 — 하플링의 행운 없음")
	var iren: Node = own(Builder.build(WB.companion_spec(comps["iren"], 5))["creature"])
	assert_true(iren.skill_bonuses.has("intimidation"), "이렌 — 별계의 지식(매력)")
	var sayra: Node = own(Builder.build(WB.companion_spec(comps["sayra"], 5))["creature"])
	assert_true(sayra.has_cap("immune_magic_sleep"), "사이라 — 요정 혈통")


## 출신 배경도 이야기대로(2026-12-23). 기술이 겹쳐 버려지지 않는다: 배경 2 + 클래스 기술이 모두 다른 기술
const BACKGROUND := {"torvan": "soldier", "tis": "charlatan", "isern": "sage", "bruna": "acolyte", "leonic": "noble",
	"iren": "outlander", "sayra": "urchin", "orso": "criminal"}


func test_background_matches_story() -> void:
	var seen := {}
	for e: Array in _companions():
		var id := str(e[1]).get_slice("_", 0)
		if not BACKGROUND.has(id):
			continue
		var spec := WB.companion_spec(e[2], 5)
		assert_eq(str(spec["background"]), BACKGROUND[id], "%s %s" % [e[0], e[1]])
		if (e[2].get("build", {}) as Dictionary).has("skills"):
			for sk: String in RulesDB.get_entry("background", spec["background"])["skills"]:
				assert_false(sk in spec["skills"], "%s %s 겹침" % [id, sk])
		var c: Node = own(Builder.build(spec)["creature"])
		for sk: String in spec.get("expertise", []):
			assert_true(c.skill_bonuses.has(sk), "%s 전문화 %s는 숙련 위에" % [id, sk])
		seen[id] = true
	assert_eq(seen.size(), 8, "동료 여덟 모두")
