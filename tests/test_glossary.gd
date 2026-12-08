extends "res://tests/test_case.gd"
## 용어 사전·살펴보기(2026-12-08): 설명 글의 고유명사를 링크로(낱말 경계·조사·토큰·[ ] 글자), 풀이(손으로 쓴 것·자동·주문),
## TermInspect 오토로드의 모드·카드 열기(겹쳐 열기·닫기).

const Glossary := preload("res://scenes/ui/glossary.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const TermText := preload("res://scenes/ui/term_text.gd")

const TEST_TERMS := {
	"zz_test_term": {"id": "zz_test_term", "kind": "term", "name": {"ko": "시험용어", "en": "Testterm"}, "aliases": {"ko": ["시험말"], "en": []},
		"desc": {"ko": "시험 풀이. 중독과 이어진다.", "en": "Test text."}, "source": "original"},
}
var _lang := "ko"
var _saved := {}


func before_each() -> void:
	super.before_each()
	_lang = UiText.lang
	UiText.lang = "ko"
	if not RulesDB._entries.has("glossary"):
		RulesDB._entries["glossary"] = {}
	_saved = (RulesDB._entries["glossary"] as Dictionary).duplicate()
	for id: String in TEST_TERMS:
		RulesDB._entries["glossary"][id] = TEST_TERMS[id]
	Glossary.reset()


func cleanup() -> void:
	RulesDB._entries["glossary"] = _saved
	Glossary.reset()
	UiText.lang = _lang
	var ti: Node = tree.root.get_node_or_null("TermInspect")
	if ti != null:
		ti.set_active(false)
	super.cleanup()


func test_link_finds_terms_with_particles_and_boundaries() -> void:
	var b := Glossary.link("대상은 중독되고 시험용어를 얻는다")
	assert_true("[url=condition:poisoned]" in b, "상태 이름 + 조사")
	assert_true("[url=term:zz_test_term]" in b, "사전 용어")
	assert_false("[url=" in Glossary.link("무중독"), "낱말 안쪽에서 시작하면 링크하지 않는다")
	assert_true("[url=term:zz_test_term]" in Glossary.link("시험말 하나"), "다른 표기(aliases)")
	assert_eq(Glossary.link("[주의]"), "[lb]주의[rb]", "대괄호는 글자로")
	UiText.lang = "en"
	assert_true("[url=condition:poisoned]" in Glossary.link("The target is Poisoned."))
	assert_false("[url=" in Glossary.link("Unpoisonedx"), "영어는 낱말 단위")


func test_mark_token_and_plain() -> void:
	var t := "주문: " + Glossary.mark("spell", "fire_bolt", "화염살") + " 마음대로"
	assert_true("[url=spell:fire_bolt]" in Glossary.link(t), "토큰은 정확한 링크")
	assert_eq(Glossary.plain(t), "주문: 화염살 마음대로", "링크 없는 곳(기본 툴팁)은 보이는 글만")


func test_entries_written_auto_and_spell() -> void:
	var e := Glossary.entry("term:zz_test_term")
	assert_eq(e["title"], "시험용어")
	assert_eq(e["desc"], "시험 풀이. 중독과 이어진다.")
	var auto := Glossary.auto_condition({"modifiers": [{"type": "modify", "stat": "speed_tiles", "add": -2}], "flags": ["no_spellcasting"], "ends_on_heal": true})
	assert_true("이동 속도 -2칸" in auto and "주문을 쓸 수 없다" in auto and "치유받으면" in auto, auto)
	var sp := Glossary.entry("spell:fire_bolt")
	assert_false(str(sp["desc"]).is_empty(), "주문 풀이(레벨·사거리·주사위)")
	for c: Dictionary in RulesDB.entries("condition"):
		assert_false(str(Glossary.entry("condition:" + str(c["id"]))["desc"]).is_empty(), "모든 상태에 풀이: " + str(c["id"]))
	assert_true(Glossary.entry("term:nope").is_empty())


func test_glossary_refs_exist() -> void:
	for e: Dictionary in RulesDB.entries("glossary"):
		if str(e["kind"]) != "term":
			assert_false(RulesDB.get_entry(str(e["kind"]), str(e.get("ref", ""))).is_empty(), "풀이가 가리키는 데이터: " + str(e["id"]))
		else:
			assert_true(e.has("name"), "용어 이름: " + str(e["id"]))


func test_inspect_mode_opens_nested_cards() -> void:
	var ti: Node = tree.root.get_node_or_null("TermInspect")
	assert_true(ti != null, "오토로드 TermInspect")
	var txt: RichTextLabel = own(TermText.make("중독 상태", 14))
	ti.set_active(false)
	txt._on_meta("condition:poisoned")
	assert_eq(ti._cards.size(), 0, "모드가 꺼져 있으면 열지 않는다")
	ti.set_active(true)
	txt._on_meta("condition:poisoned")
	assert_eq(ti._cards.size(), 1, "모드에서 누르면 카드")
	var inner: Node = ti._cards[0].find_children("*", "RichTextLabel", true, false)[0]
	ti.open("term:zz_test_term", inner)
	assert_eq(ti._cards.size(), 2, "카드 속 말 → 한 겹 더")
	ti.open("condition:prone", null)
	assert_eq(ti._cards.size(), 1, "바깥 글에서 열면 새로")
	ti.set_active(false)
	assert_eq(ti._cards.size(), 0, "모드를 끄면 닫힌다")
