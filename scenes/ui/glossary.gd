extends RefCounted
## 용어 사전(살펴보기, 2026-12-08): 설명 글 속 고유명사(상태·표면·규칙 용어·무기 속성·무기 액션)를 찾아 링크 bbcode로 바꾸고,
## 링크 키("condition:poisoned" 등)로 뜻 풀이 {title, kind, desc}를 돌려준다. 손으로 쓴 풀이는 data/rules/glossary.json,
## 없으면(주문 전용 상태 등) 효과 데이터에서 만든다. 화면 글은 한·영(UiText.lang).
## 글을 만드는 쪽이 정확히 가리키고 싶으면 mark(kind, id, 보이는 글) → "⟦kind:id|글⟧" 토큰(주문처럼 자동으로 찾지 않는 것도).

const UiText := preload("res://scenes/ui/ui_text.gd")
const LINK_COLOR := "#e8c27a"
const KIND_NAMES := {"condition": ["상태", "Condition"], "surface": ["표면", "Surface"], "term": ["용어", "Term"],
	"weapon_action": ["무기 액션", "Weapon Action"], "spell": ["주문", "Spell"]}

## 언어 → {첫 글자 → [[표기, 키], ...](긴 것 먼저)}
static var _index := {}
static var _desc := {}  # 키 → glossary.json 항목


static func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


## 정확한 링크 토큰(자동 찾기와 상관없이).
static func mark(kind: String, id: String, shown: String) -> String:
	return "⟦%s:%s|%s⟧" % [kind, id, shown]


## 토큰을 보이는 글로(링크가 없는 곳 — 기본 툴팁·로그).
static func plain(text: String) -> String:
	var re := RegEx.create_from_string("⟦[^|⟧]*\\|([^⟧]*)⟧")
	return re.sub(text, "$1", true)


## 데이터를 다시 읽은 뒤(시험) 색인을 비운다.
static func reset() -> void:
	_index.clear()
	_desc.clear()


static func _build() -> void:
	_desc.clear()
	for e: Dictionary in RulesDB.entries("glossary"):
		var key := "term:" + str(e["id"]) if str(e["kind"]) == "term" else "%s:%s" % [e["kind"], e.get("ref", "")]
		_desc[key] = e
	for lang: String in ["ko", "en"]:
		var pairs: Array = []
		for key: String in _desc:
			var e: Dictionary = _desc[key]
			if e.get("hidden", false):
				continue
			pairs.append([str(_name_dict(key).get(lang, "")), key])
			for al: Variant in e.get("aliases", {}).get(lang, []):
				pairs.append([str(al), key])
		for c: Dictionary in RulesDB.entries("condition"):  # 풀이가 없는 상태도 이름으로 찾는다(자동 풀이)
			var k := "condition:" + str(c["id"])
			if not _desc.has(k):
				pairs.append([str(c.get("name", {}).get(lang, "")), k])
		for wa: Dictionary in RulesDB.entries("weapon_action"):
			pairs.append([str(wa.get("name", {}).get(lang, "")), "weapon_action:" + str(wa["id"])])
		var by_first := {}
		var seen := {}
		for dn: Dictionary in UiText.DAMAGE_NAMES.values():
			seen[str(dn.get(lang, ""))] = true  # 피해 종류 이름(화염·냉기…)은 같은 이름 표면·상태로 잇지 않는다
		for p: Array in pairs:
			var s: String = p[0]
			if s.length() < 2 or seen.has(s):
				continue  # 한 글자 이름은 다른 낱말 속에서 잘못 잡힌다
			seen[s] = true
			var f := s.substr(0, 1).to_lower()
			if not by_first.has(f):
				by_first[f] = []
			by_first[f].append(p)
		for f: String in by_first:
			(by_first[f] as Array).sort_custom(func(a: Array, b: Array) -> bool: return a[0].length() > b[0].length())
		_index[lang] = by_first


static func _name_dict(key: String) -> Dictionary:
	var kind := key.get_slice(":", 0)
	var id := key.get_slice(":", 1)
	match kind:
		"term":
			return _desc.get(key, {}).get("name", {"ko": id, "en": id})
		"condition", "surface", "weapon_action", "spell":
			return RulesDB.get_entry(kind, id).get("name", {"ko": id, "en": id})
	return {"ko": id, "en": id}


static func _is_hangul(ch: String) -> bool:
	if ch == "":
		return false
	var u := ch.unicode_at(0)
	return u >= 0xAC00 and u <= 0xD7A3


static func _is_letter(ch: String) -> bool:
	return ch != "" and (ch.to_lower() != ch.to_upper() or _is_hangul(ch))


## 글 → 링크 bbcode. [ ]는 글자로 남긴다. 링크 = [url=키]표기[/url](밑줄 + 색).
static func link(text: String) -> String:
	if _index.is_empty():
		_build()
	var idx: Dictionary = _index.get(UiText.lang, {})
	var out := ""
	var i := 0
	var n := text.length()
	while i < n:
		var ch := text.substr(i, 1)
		if ch == "⟦":
			var end := text.find("⟧", i)
			if end > i:
				var body := text.substr(i + 1, end - i - 1)
				out += _url(body.get_slice("|", 0), body.get_slice("|", 1))
				i = end + 1
				continue
		var prev := text.substr(i - 1, 1) if i > 0 else ""
		var hit: Array = []
		if not (_is_letter(prev) and (_is_hangul(ch) == _is_hangul(prev))):  # 낱말 안쪽에서 시작하지 않는다
			for p: Array in idx.get(ch.to_lower(), []):
				var s: String = p[0]
				if text.substr(i, s.length()).to_lower() != s.to_lower():
					continue
				var nxt := text.substr(i + s.length(), 1)
				if not _is_hangul(ch) and _is_letter(nxt) and not _is_hangul(nxt):
					continue  # 영어는 낱말 끝까지 맞아야(한국어는 뒤에 조사가 붙는다)
				hit = p
				break
		if not hit.is_empty():
			out += _url(hit[1], text.substr(i, (hit[0] as String).length()))
			i += (hit[0] as String).length()
			continue
		out += "[lb]" if ch == "[" else ("[rb]" if ch == "]" else ch)
		i += 1
	return out


static func _url(key: String, shown: String) -> String:
	return "[url=%s][color=%s]%s[/color][/url]" % [key, LINK_COLOR, shown.replace("[", "[lb]")]


## 링크 키 → {"title", "kind", "desc"}. 모르면 빈 Dictionary.
static func entry(key: String) -> Dictionary:
	if _index.is_empty():
		_build()
	var kind := key.get_slice(":", 0)
	var id := key.get_slice(":", 1)
	if kind != "term" and RulesDB.get_entry(kind, id).is_empty():
		return {}
	if kind == "term" and not _desc.has(key):
		return {}
	var desc := ""
	if _desc.has(key):
		desc = UiText.name_of(_desc[key].get("desc", {}))
	else:
		var d: Dictionary = RulesDB.get_entry(kind, id)
		match kind:
			"condition":
				desc = auto_condition(d)
			"weapon_action":
				desc = UiText.name_of(d.get("desc", {}))
			"spell":  # 주문 notes_ko는 작업 메모라 쓰지 않고 행동 설명(레벨·사거리·집중·내성·주사위)
				var i: Dictionary = load("res://scenes/ui/action_info.gd").describe({}, null, "spell:" + id, false)
				desc = "\n".join([i["meta"], i["dice"], i["desc"]].filter(func(s: String) -> bool: return s != ""))
			"surface":
				desc = preload("res://scripts/rules/note_text.gd").clean(str(d.get("notes_ko", ""))) if UiText.lang == "ko" else ""
	return {"title": UiText.name_of(_name_dict(key)), "kind": _t(KIND_NAMES.get(kind, ["", ""])[0], KIND_NAMES.get(kind, ["", ""])[1]), "desc": desc}


## 풀이가 없는 상태: 효과 데이터(수정치·유리·플래그·끝나는 조건)로 한두 줄.
static func auto_condition(c: Dictionary) -> String:
	var Fx := load("res://scenes/ui/item_effect_text.gd")
	var parts: Array = []
	for m: Variant in c.get("modifiers", []):
		if m is Dictionary:
			var s: String = Fx._modifier(m)
			if s != "":
				parts.append(s)
	for f: Variant in c.get("flags", []):
		var fs := str(f)
		if FLAG_TEXT.has(fs):
			parts.append(_t(FLAG_TEXT[fs][0], FLAG_TEXT[fs][1]))
	var ends: Array = []
	for k: String in END_TEXT:
		if c.get(k, false):
			ends.append(_t(END_TEXT[k][0], END_TEXT[k][1]))
	var out := ". ".join(parts) if not parts.is_empty() else _t("특별한 효과가 걸린 상태.", "Under a special effect.")
	if not ends.is_empty():
		out += (". " if not out.ends_with(".") else " ") + _t("%s 풀린다.", "Ends %s.") % _t(" 또는 ", " or ").join(ends)
	return out


const FLAG_TEXT := {"incapacitated": ["행동·반응을 할 수 없다", "Can't take actions or reactions"], "speed_zero": ["움직일 수 없다", "Can't move"],
	"auto_fail_saves": ["근력·민첩 내성에 자동 실패", "Automatically fails STR and DEX saves"], "no_spellcasting": ["주문을 쓸 수 없다", "Can't cast spells"],
	"auto_crit_within_tiles": ["가까이서 맞히면 치명타", "Hits from nearby are critical hits"], "cannot_speak": ["말을 할 수 없다", "Can't speak"],
	"cannot_act": ["아무것도 할 수 없다", "Can't act"], "flying": ["날고 있다", "Flying"], "no_jump": ["점프할 수 없다", "Can't jump"],
	"disarmed": ["무기를 놓쳤다", "Disarmed"], "drops_held": ["쥔 것을 떨어뜨린다", "Drops what it holds"], "concealed": ["가려져 보이지 않는다", "Concealed"],
	"extra_bonus_action": ["보너스 행동 하나 더", "One extra bonus action"], "action_minus_one": ["행동 하나 적게", "One fewer action"]}
const END_TEXT := {"ends_on_damage": ["피해를 받으면", "when damaged"], "ends_on_heal": ["치유받으면", "when healed"],
	"ends_on_attack": ["공격하면", "when attacking"], "ends_on_attacked": ["공격받으면", "when attacked"]}
