extends RefCounted
## 데이터의 작업 메모(notes_ko)를 화면에 보일 글로 다듬는다(2026-12-24): 원작·룰북·구현 이야기와 '[생략]' 조각을 뺀다.
## 데이터는 그대로 두고(근거 기록) 보여 줄 때만 거른다. 다듬고 남는 것이 없으면 "".

const DEV := "BG3|bg3|SRD|원문|원작|원래|스크립트|엔진|생략|단순화|확신|추정|위키|opts|감사|사용자|결정|태그|데이터|구현|1차|확인 필요|changes|룰북|_ui|UI|2024|[0-9]단계"
static var _cache := {}
static var _paren: RegEx
static var _lead: RegEx
static var _dev: RegEx
static var _code: RegEx


static func clean(note: String) -> String:
	if note == "":
		return ""
	if not _cache.has(note):
		_cache[note] = _clean(note)
	return _cache[note]


static func _clean(note: String) -> String:
	if _paren == null:
		_paren = RegEx.create_from_string("\\s*\\([^()]*(" + DEV + ")[^()]*\\)")
		_lead = RegEx.create_from_string("(BG3|SRD|원문)( 수치| 기준| 5\\.2(\\.1)?)?\\s*[:：]\\s*")
		_dev = RegEx.create_from_string(DEV)
		_code = RegEx.create_from_string("[a-z]+_[a-z_]+")
	var s := _lead.sub(_paren.sub(note, "", true), "", true)
	var keep: PackedStringArray = []
	for part: String in s.replace("[생략]", "§x").replace("[변형]", "§x").replace(". ", ".§").split("§", false):
		var p := part.strip_edges()
		if p == "" or p.begins_with("x") or _dev.search(p) != null or _code.search(p) != null:
			continue
		keep.append(p)
	return " ".join(keep).strip_edges().trim_suffix("—").strip_edges()
