extends RefCounted
## 대화·서술 글의 모양. 데이터는 `서술 「말」 서술`(영어는 서술 "말") 한 가지로 쓰고, 화면은 그것을 **한 문장짜리 쪽**으로 잘라 차례로 보여 준다(2026-12-25).
##   말의 임자가 대화 상대가 아니면 `이름: 「말」` — 이름은 글에서 빠지고 쪽의 이름표가 된다.
## 연출 표식(성우가 없는 대신 글자가 연기한다 — 쓰는 법은 docs/story/VOICE_GUIDE.md 0.5):
##   [b]굵게 [red]피·위협 [gold]해·낙인 [shout]고함(굵게·거칠게 흔들림·창이 튐) [shake]분노의 떨림 [tremble]두려움의 잔떨림
##   표정: [calm]·[smile]·[grin]·[proud]·[stern]·[angry]·[wary]·[sad]·[tired]·[fear]·[surprise] — 글자는 그대로, 그 말을 하는 초상의 얼굴만 바뀐다
##   [whisper]속삭임(작고 흐리게) [slow]또박또박 [wave]꿈·노래의 일렁임 [drop]한 글자씩 내리꽂힘 [fade]꺼져 가는 목소리
## 글만 다룬다 — 규칙도 노드도 모른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")

const SPEECH := Color(0.96, 0.92, 0.83)
const NARRATION := Color(0.80, 0.75, 0.66)
const INSIGHT := Color(0.62, 0.70, 0.92)  # 숨은 판정이 알려 준 것
const TAGS := {
	"b": ["[b]", "[/b]"],
	"red": ["[color=#e5503f]", "[/color]"],
	"gold": ["[color=#f2c35c]", "[/color]"],
	"shout": ["[b][jolt level=2.6]", "[/jolt][/b]"],
	"shake": ["[b][jolt level=1.8]", "[/jolt][/b]"],
	"tremble": ["[shiver level=1.0]", "[/shiver]"],
	"whisper": ["[font_size=12][color=#a89f8fcc]", "[/color][/font_size]"],
	"slow": ["", ""],
	"wave": ["[sway level=2.6]", "[/sway]"],
	"drop": ["[b][slam]", "[/slam][/b]"],
	"fade": ["[dying]", "[/dying]"],
	"letter": ["", ""],  # 편지·문서: 양피지(letter_view.gd)에 펼친다. 문단은 " / "
	"del": ["[s]", "[/s]"],  # 줄을 그어 지운 글
	"calm": ["", ""], "smile": ["", ""], "grin": ["", ""], "proud": ["", ""], "stern": ["", ""], "angry": ["", ""], "wary": ["", ""],
	"sad": ["", ""], "tired": ["", ""], "fear": ["", ""], "surprise": ["", ""],
}
const MOODS := ["calm", "smile", "grin", "proud", "stern", "angry", "wary", "sad", "tired", "fear", "surprise"]  # pixel_portrait.gd MOODS
const TONE_MOOD := {"shout": "angry", "shake": "angry", "tremble": "fear", "fade": "sad"}  # 표정을 적지 않으면 어조가 얼굴이 된다
const INK := {  # 양피지 위의 글씨(움직이는 표식은 쓰지 않는다)
	"b": ["[b]", "[/b]"], "drop": ["[b]", "[/b]"], "shout": ["[b]", "[/b]"], "del": ["[s]", "[/s]"],
	"red": ["[color=#982a1c]", "[/color]"], "gold": ["[b][color=#7a4308]", "[/color][/b]"],
}
const LINES := 4             # 한 차례의 문장이 이보다 많으면 줄을 나누지 않고 이어 쓴다
const TURN_GAP := 0.25       # 한 차례 안에서 문장 사이의 쉼
const CPS := 32.0            # 1초에 나오는 글자(보통)
const PAUSE := {",": 0.10, ".": 0.20, "?": 0.22, "!": 0.16, "…": 0.30, "—": 0.24}
const SHORT := 6             # 이보다 짧은 토막("네." "…됐다.")은 다음 문장에 붙인다


## 글자마다 {"ch", "tags": [이름], "speech"} — 표식은 걷어 내고, 모르는 대괄호는 글자로 둔다
static func cells(text: String) -> Array:
	var out: Array = []
	var open: Array = []
	var speech := false
	var i := 0
	while i < text.length():
		var ch := text[i]
		if ch == "[":
			var end := text.find("]", i)
			var t := text.substr(i + 1, end - i - 1) if end > i else ""
			if TAGS.has(t):
				open.append(t)
				i = end + 1
				continue
			if t.begins_with("/") and TAGS.has(t.substr(1)):
				open.erase(t.substr(1))
				i = end + 1
				continue
		var opens := not speech and ch in ["「", "\""]
		var closes := speech and ch in ["」", "\""]
		if opens:
			speech = true
		out.append({"ch": ch, "tags": open.duplicate(), "speech": speech, "quote": opens or closes})
		if closes:
			speech = false
		i += 1
	return out


## 표식을 걷어 낸 맨 글(기록·알림·시험)
static func plain(text: String) -> String:
	return "".join(cells(text).map(func(c: Dictionary) -> String: return c["ch"]))


## [{"speech": bool, "text": String}] — 따옴표까지 말에 넣는다. 닫히지 않은 따옴표는 끝까지 말로 본다.
static func parts(text: String) -> Array:
	var out: Array = []
	for c: Dictionary in cells(text):
		if out.is_empty() or out[-1]["speech"] != c["speech"] or (c["quote"] and c["ch"] in ["「", "\""] and c["speech"] and str(out[-1]["text"]).ends_with("」")):
			out.append({"speech": c["speech"], "text": ""})
		out[-1]["text"] += c["ch"]
	return out


## 한 문장씩 자른 쪽들: [{"speech", "who"(이름표 — "" = 대화 상대), "text"(맨 글), "bb", "beats": [글자마다 걸리는 초], "shout"}]
## papers = 말이 모두 적힌 글이다(조사 결과) — 「」 안은 문단째
static func pages(text: String, papers := false) -> Array:
	var raw: Array = []  # [{"speech", "who", "cells"}]
	var cur: Array = []
	var speech := false
	var who := ""
	var part := 0
	var all := cells(text)
	for i in all.size():
		var c: Dictionary = all[i]
		if c["speech"] != speech or (c["quote"] and c["ch"] == "「" and not cur.is_empty()):
			if not speech:
				who = _take_name(cur)
			_push(raw, speech, who if speech else "", cur, part)
			cur = []
			part += 1
			speech = c["speech"]
		if c["ch"] == "/" and i > 0 and i + 1 < all.size() and all[i - 1]["ch"] == " " and all[i + 1]["ch"] == " ":
			_push(raw, speech, who if speech else "", cur, part)  # 쪽지·장부의 줄바꿈 " / " = 다음 쪽
			cur = []
			part += 1
		elif not c["quote"]:
			cur.append(c)
			if _ends(all, i) and not (papers and speech):
				_push(raw, speech, who if speech else "", cur, part)
				cur = []
	_push(raw, speech, who if speech else "", cur, part)
	# 한 마디도 안 되는 토막은 이어지는 문장과 함께
	var k := 0
	while k < raw.size() - 1:
		if raw[k]["cells"].size() <= SHORT and raw[k]["part"] == raw[k + 1]["part"]:
			raw[k + 1]["cells"] = raw[k]["cells"] + [{"ch": " ", "tags": [], "speech": raw[k]["speech"], "quote": false}] + raw[k + 1]["cells"]
			raw.remove_at(k)
		else:
			k += 1
	return raw.map(func(r: Dictionary) -> Dictionary: return _page(r))


## 말하는 사람마다 묶은 차례(대화창): 이어진 같은 사람의 문장을 한 쪽으로. 편지는 따로 {"letter": true, "papers": [쪽]}
static func turns(ps: Array) -> Array:
	var out: Array = []
	for p: Dictionary in ps:
		var o: Dictionary = out[-1][0] if not out.is_empty() else {}
		if not o.is_empty() and o["speech"] == p["speech"] and o["who"] == p["who"] and o.get("letter", false) == p.get("letter", false) and o.get("insight", false) == p.get("insight", false):
			out[-1].append(p)
		else:
			out.append([p])
	return out.map(func(g: Array) -> Dictionary: return _turn(g))


static func _turn(g: Array) -> Dictionary:
	var t: Dictionary = g[0].duplicate()
	if t.get("letter", false):
		t["papers"] = g
		return t
	var gap := "\n" if g.size() <= LINES else " "
	t["beats"] = g[0]["beats"].duplicate()
	for p: Dictionary in g.slice(1):
		t["text"] += gap + str(p["text"])
		t["bb"] += gap + str(p["bb"])
		t["beats"][-1] += TURN_GAP
		t["beats"] += [0.0] + p["beats"]
		t["shout"] = t["shout"] or p["shout"]
		t["mood"] = p["mood"] if p["mood"] != "" else t["mood"]
	return t


static func _push(raw: Array, speech: bool, who: String, cs: Array, part: int) -> void:
	var a := 0
	var b := cs.size()
	while a < b and str(cs[a]["ch"]).strip_edges() == "":
		a += 1
	while b > a and str(cs[b - 1]["ch"]).strip_edges() == "":
		b -= 1
	if b > a:
		raw.append({"speech": speech, "who": who, "cells": cs.slice(a, b), "part": part})


## 서술 끝의 `이름:`을 떼어 이름표로 돌려준다(cs에서 지운다)
static func _take_name(cs: Array) -> String:
	var t := "".join(cs.map(func(c: Dictionary) -> String: return c["ch"])).strip_edges(false, true)
	if not t.ends_with(":"):
		return ""
	var from := maxi(maxi(t.rfind(". "), t.rfind("? ")), maxi(t.rfind("! "), t.rfind("… ")))
	var name := t.substr(from + 2 if from >= 0 else 0, t.length() - 1 - (from + 2 if from >= 0 else 0)).strip_edges()
	if name == "" or name.length() > 24:
		return ""
	cs.resize(from + 1 if from >= 0 else 0)
	return name


## 여기서 문장이 끝나는가: 마침표·물음표·느낌표 뒤가 빈칸이나 끝. 말줄임표는 머뭇거림이라 자르지 않는다.
static func _ends(all: Array, i: int) -> bool:
	if not str(all[i]["ch"]) in [".", "?", "!"] or "letter" in all[i]["tags"]:
		return false
	if i + 1 >= all.size():
		return true
	if str(all[i + 1]["ch"]) not in [" ", "\n"]:
		return false
	if all[i]["ch"] == "." and i >= 1:
		if i < 2 or str(all[i - 2]["ch"]) in [" ", "\""] and str(all[i - 1]["ch"]).to_upper() != str(all[i - 1]["ch"]).to_lower():
			return false  # 머리글자(B. O.)
		if all[i - 1]["ch"] == ".":
			return i + 2 < all.size() and str(all[i + 2]["ch"]) == str(all[i + 2]["ch"]).to_upper()  # 영어 말줄임(...)
	return true


static func _page(r: Dictionary) -> Dictionary:
	var beats: Array = []
	var text := ""
	var mood := ""
	var last: Array = []
	var cs: Array = r["cells"]
	for i in cs.size():
		var c: Dictionary = cs[i]
		last = c["tags"]
		for k: String in last:
			if k in MOODS or mood == "" and TONE_MOOD.has(k):
				mood = k if k in MOODS else TONE_MOOD[k]
		text += c["ch"]
		var sec := 1.0 / CPS
		if "slow" in last or "drop" in last or "fade" in last:
			sec *= 3.2
		elif "whisper" in last:
			sec *= 1.5
		elif "shout" in last:
			sec *= 0.55
		if i < cs.size() - 1:
			sec += float(PAUSE.get(c["ch"], 0.0))
		beats.append(sec)
	var out := {"speech": r["speech"], "who": r["who"], "text": text, "beats": beats, "mood": mood, "shout": cs.any(func(c: Dictionary) -> bool: return "shout" in c["tags"]),
		"bb": "[color=#%s]%s[/color]" % [(SPEECH if r["speech"] else NARRATION).to_html(false), _bb(cs, TAGS)]}
	if "letter" in cs[0]["tags"]:
		var cut := _sign_at(text)
		out["letter"] = true
		out["ink"] = _bb(cs.slice(0, cut), INK)
		out["sign"] = _bb(cs.slice(cut + 3), INK) if cut < cs.size() else ""
	return out


## 편지 문단 끝의 서명 " — 이름"이 시작하는 자리(없으면 글 끝)
static func _sign_at(text: String) -> int:
	var i := text.rfind(" — ")
	if i < 1 or not text[i - 1] in [".", "?", "!", "…"] or text.length() - i > 60 or text.substr(i + 3).contains(". "):
		return text.length()
	return i


static func _bb(cs: Array, table: Dictionary) -> String:
	var bb := ""
	var last: Array = []
	for c: Dictionary in cs:
		if c["tags"] != last:
			bb += _shut(last, table) + _open(c["tags"], table)
			last = c["tags"]
		bb += "[lb]" if c["ch"] == "[" else str(c["ch"])
	return bb + _shut(last, table)


static func _open(tags: Array, table: Dictionary) -> String:
	return "".join(tags.map(func(t: String) -> String: return table.get(t, ["", ""])[0]))


static func _shut(tags: Array, table: Dictionary) -> String:
	var t := tags.duplicate()
	t.reverse()
	return "".join(t.map(func(k: String) -> String: return table.get(k, ["", ""])[1]))


static func skill_name(skill: String) -> String:
	return str(TalkTokens.SKILLS.get(skill, skill)) if UiText.lang == "ko" else skill.capitalize()


## 숨은 판정이 성공해 알게 된 것: 푸른 쪽 + 이름표 자리에 기술
static func insight(skill: String, text: String) -> Array:
	var out := pages(text)
	for p: Dictionary in out:
		p["bb"] = str(p["bb"]).replace("[color=#%s]" % NARRATION.to_html(false), "[color=#%s]" % INSIGHT.to_html(false))
		p["who"] = "◆ " + skill_name(skill) if skill != "" else ""
		p["insight"] = true
	return out
