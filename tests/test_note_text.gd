extends "res://tests/test_case.gd"
## 화면에 보이는 설명에 작업 메모(원작 이름·생략 표시)가 섞이지 않는다.

const NoteText := preload("res://scripts/rules/note_text.gd")
const Actions := preload("res://scripts/rules/actions.gd")


func test_notes_are_cleaned() -> void:
	assert_eq(NoteText.clean("BG3: 실패하면 5칸(8m) 밀어냄. [생략] 표면 연계."), "실패하면 5칸(8m) 밀어냄.")
	assert_eq(NoteText.clean("+1. [생략] 물체 치명타. [생략] 무기 동작."), "+1.")
	assert_eq(NoteText.clean("서술형 — 1차 제외"), "")


func test_no_dev_words_on_cards() -> void:
	var bad := RegEx.create_from_string("BG3|bg3|SRD|\\[생략\\]|\\[변형\\]")
	for sid: String in RulesDB.ids("spell"):
		var d: String = str(Actions.def_of("spell:" + sid).get("desc", {}).get("ko", ""))
		assert_true(bad.search(d) == null, "%s: %s" % [sid, d])
	for kind: String in ["condition", "surface"]:
		for id: String in RulesDB.ids(kind):
			var d2 := NoteText.clean(str(RulesDB.get_entry(kind, id).get("notes_ko", "")))
			assert_true(bad.search(d2) == null, "%s: %s" % [id, d2])
