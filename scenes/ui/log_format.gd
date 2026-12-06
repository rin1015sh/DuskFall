extends RefCounted
## 기록 창 한 줄 줄이기(BG3식 짧은 기록 — 2026-12-06 사용자 '기록창도 세세한 거 표시 안 하게').
## 규칙 엔진의 기록(Dice.roll_log text)은 그대로 두고(시험·sim이 읽는다) 화면에 보일 때만 줄인다:
##   "A → B 장검: 14 + 3 = 17 vs AC 15 → 명중"   → "A → B 장검: 명중"
##   "B 피해 8 (화염 8) → HP 0/10"              → "B 피해 8"
##   "B dex 내성: 9 + 2 = 11 vs DC 13 → 실패"    → "B 민첩 내성: 실패"
##   "B 사망: 몬스터는 0 HP에서 즉사"            → "B 사망"
##   "경험치 +20 — 전투 (합계 20)"               → "경험치 +20 — 전투"
## 주문 영어 이름은 지금 언어 이름으로. 빈 글을 돌려주면 숨긴다.

const UiText := preload("res://scenes/ui/ui_text.gd")

static var _re_roll: RegEx
static var _re_dmg: RegEx
static var _re_save: RegEx
static var _re_death: RegEx
static var _re_total: RegEx
static var _spell_names: Dictionary = {}  # 영어 이름 → 지금 언어 이름(긴 것부터 바꾼다)
static var _spell_keys: Array = []


static func _init_re() -> void:
	if _re_roll != null:
		return
	_re_roll = RegEx.create_from_string(":[^:→]*? vs (?:AC|DC) -?\\d+ → ")
	_re_dmg = RegEx.create_from_string("피해 (\\d+) \\([^)]*\\)(?: → HP -?\\d+/\\d+)?")
	_re_save = RegEx.create_from_string(" (str|dex|con|int|wis|cha) 내성")
	_re_death = RegEx.create_from_string("^(.+ 사망): .*$")
	_re_total = RegEx.create_from_string(" \\(합계 \\d+\\)$")
	for sp: Dictionary in RulesDB.entries("spell"):
		var nm: Dictionary = sp.get("name", {})
		var en := str(nm.get("en", ""))
		if en != "":
			_spell_names[en] = UiText.name_of(nm)
	_spell_keys = _spell_names.keys()
	_spell_keys.sort_custom(func(a: String, b: String) -> bool: return a.length() > b.length())


static func compact(text: String) -> String:
	_init_re()
	var t := text.strip_edges()
	t = _re_roll.sub(t, ": ", true)
	t = _re_dmg.sub(t, "피해 $1", true)
	var m := _re_save.search(t)
	while m != null:
		var ab: Dictionary = UiText.ABILITY_NAMES.get(m.get_string(1), {})
		t = t.substr(0, m.get_start()) + " " + UiText.name_of(ab) + " 내성" + t.substr(m.get_end())
		m = _re_save.search(t, m.get_start() + 1)
	t = _re_death.sub(t, "$1")
	t = _re_total.sub(t, "")
	if UiText.lang != "en":
		for en: String in _spell_keys:
			if en in t:
				t = t.replace(en, _spell_names[en])
	return t
