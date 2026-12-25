extends RefCounted
## 대화·서술 글의 모양(2026-12-25 내러티브 개편). 데이터는 `서술 「말」 서술`(영어는 서술 "말") 한 가지로 쓴다.
##   말 = 밝은 글자, 서술 = 가라앉은 글자. 기술 이름은 글에 적지 않고 여기서 표식으로 붙인다.
## 글만 다룬다 — 규칙도 노드도 모른다.

const S := preload("res://scenes/ui/ui_style.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const TalkTokens := preload("res://scripts/rules/talk_tokens.gd")

const SPEECH := Color(0.95, 0.90, 0.79)
const NARRATION := Color(0.68, 0.64, 0.56)
const INSIGHT := Color(0.6, 0.67, 0.87)  # 숨은 판정이 알려 준 것


## [{"speech": bool, "text": String}] — 따옴표까지 말에 넣는다. 닫히지 않은 따옴표는 끝까지 말로 본다.
static func parts(text: String) -> Array:
	var out: Array = []
	var cur := ""
	var speech := false
	for ch: String in text:
		var opens := ch == "「" or (ch == "\"" and not speech)
		var closes := ch == "」" or (ch == "\"" and speech)
		if opens and not speech:
			if cur != "":
				out.append({"speech": false, "text": cur})
			cur = ch
			speech = true
		elif closes and speech:
			out.append({"speech": true, "text": cur + ch})
			cur = ""
			speech = false
		else:
			cur += ch
	if cur != "":
		out.append({"speech": speech, "text": cur})
	return out


static func bb(text: String) -> String:
	var out := ""
	for p: Dictionary in parts(text):
		out += "[color=#%s]%s[/color]" % [(SPEECH if p["speech"] else NARRATION).to_html(false), str(p["text"]).replace("[", "[lb]")]
	return out


static func skill_name(skill: String) -> String:
	return str(TalkTokens.SKILLS.get(skill, skill)) if UiText.lang == "ko" else skill.capitalize()


## 숨은 판정이 성공해 알게 된 것: 작은 기술 표식 + 글
static func insight(skill: String, text: String) -> String:
	var mark := "[font_size=13][color=#%s]◆ %s[/color][/font_size]  " % [S.GOLD_SOFT.to_html(false), skill_name(skill)] if skill != "" else ""
	return "%s[color=#%s]%s[/color]" % [mark, INSIGHT.to_html(false), text.replace("[", "[lb]")]
