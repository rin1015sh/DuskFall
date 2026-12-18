extends "res://tests/test_case.gd"
## 화면 글자가 글꼴에 있는지(2026-12-18): 웹·iPad에는 시스템 대체 글꼴이 없어 글꼴에 없는 기호(⟲ ✕ ☠ ⚔)가 이상한 문양으로 나왔다.
## scenes/ui·scenes/battle 코드의 문자열과 data/ 의 ko·en 글을 기본 글꼴(NotoSansKR)과 대조한다.

const SKIP := "⟦⟧"  # Glossary.mark 내부 표시(화면에 안 나옴)


func _font() -> Font:
	return load("res://assets/fonts/NotoSansKR-Regular.otf")


func _scan_text(f: Font, path: String, text: String, bad: Dictionary) -> void:
	for i: int in text.length():
		var u := text.unicode_at(i)
		if u < 128 or (u >= 0xAC00 and u <= 0xD7A3) or SKIP.contains(char(u)):
			continue
		if not f.has_char(u):
			bad["%s %s(U+%X)" % [path.get_file(), char(u), u]] = true


func _files(dir: String, ext: String, out: Array) -> void:
	var da := DirAccess.open(dir)
	if da == null:
		return
	for f: String in da.get_files():
		if f.ends_with(ext):
			out.append(dir.path_join(f))
	for d: String in da.get_directories():
		_files(dir.path_join(d), ext, out)


func test_ui_strings_exist_in_font() -> void:
	var f := _font()
	var bad := {}
	var files: Array = []
	_files("res://scenes", ".gd", files)
	_files("res://scripts", ".gd", files)
	for p: String in files:
		for line: String in FileAccess.get_file_as_string(p).split("\n"):
			var code := line.get_slice("#", 0) if not line.strip_edges().begins_with("#") else ""
			if code.contains("\""):
				_scan_text(f, p, code, bad)
	assert_true(bad.is_empty(), "글꼴에 없는 글자: %s" % ", ".join(bad.keys()))


func test_data_text_exists_in_font() -> void:
	var f := _font()
	var bad := {}
	var files: Array = []
	_files("res://data", ".json", files)
	for p: String in files:
		if "schema" in p:
			continue
		_scan_text(f, p, FileAccess.get_file_as_string(p), bad)
	assert_true(bad.is_empty(), "글꼴에 없는 글자: %s" % ", ".join(bad.keys()))
