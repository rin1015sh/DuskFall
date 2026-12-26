extends "res://tests/test_case.gd"
## 대화 글에는 클래스 이름을 적지 않는다(2026-12-26 사용자 결정 — 멀티클래스 때문에). 클래스 전용 선택지의 [파이터] 꼬리표는 화면이 requires에서 붙인다(talk_tokens.gd).


func test_no_class_names_in_dialogue_text() -> void:
	var ko: Array = []
	var en := RegEx.new()
	var names: Array = []
	for c: Dictionary in RulesDB.entries_ro("class"):
		ko.append(str(c["name"]["ko"]))
		names.append(str(c["name"]["en"]))
	assert_true(ko.size() >= 12)
	en.compile("\\b(%s)s?\\b" % "|".join(names))
	var bad: Array = []
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		_walk(d, str(d["id"]), ko, en, bad)
	assert_true(bad.is_empty(), "클래스 이름이 든 대사: %s" % "\n".join(bad.slice(0, 10)))


func _walk(v: Variant, id: String, ko: Array, en: RegEx, bad: Array) -> void:
	if v is Array:
		for x: Variant in v:
			_walk(x, id, ko, en, bad)
	elif v is Dictionary:
		if v.get("ko") is String and v.get("en") is String:
			if ko.any(func(n: String) -> bool: return n in v["ko"]) or en.search(v["en"]) != null:
				bad.append("%s: %s" % [id, v["ko"].left(60)])
		for k: String in v:
			if k != "note_ko":
				_walk(v[k], id, ko, en, bad)
