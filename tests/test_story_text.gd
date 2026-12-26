extends "res://tests/test_case.gd"
## 이야기 글이 플레이어에게 보이는가(2026-12-25 내러티브 개편): 서술·말 가르기, 나레이터 상자, 전투로 넘어가는 말, 판정 글.

const TypeLabel := preload("res://scenes/ui/type_label.gd")
const TalkText := preload("res://scenes/ui/talk_text.gd")
const Narration := preload("res://scenes/ui/narration_box.gd")
const DeviceText := preload("res://scenes/ui/device_text.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _all(dir: String) -> Dictionary:
	var out := {}
	for f: String in DirAccess.get_files_at(dir):
		if f.ends_with(".json"):
			out[f.get_basename()] = JSON.parse_string(FileAccess.get_file_as_string(dir + "/" + f))
	return out


func test_speech_and_narration_are_told_apart() -> void:
	var p := TalkText.parts("숫돌이 멈춘다. 「뭐.」 고개를 든다.")
	assert_eq(p.map(func(x: Dictionary) -> bool: return x["speech"]), [false, true, false])
	assert_eq(p[1]["text"], "「뭐.」")
	assert_eq(TalkText.parts("He stops. \"What.\"")[1]["text"], "\"What.\"")
	assert_true(str(TalkText.pages("[url]")[0]["bb"]).contains("[lb]url"), "모르는 대괄호가 꾸밈으로 읽히지 않는다")


## 모든 대화 글: 따옴표 짝이 맞고, 기술 이름을 글에 적지 않는다(화면이 붙인다)
func test_every_line_uses_one_notation() -> void:
	var skills := RegEx.create_from_string("^[\\[(](설득|통찰|기만|위협|종교|의학|역사|비전|자연|지각|조사|운동|손재주|은신|공연)[\\])]")
	var talks := _all("res://data/dialogues")
	for id: String in talks:
		for n: Dictionary in talks[id]["nodes"]:
			var ko := str(n["text"]["ko"])
			assert_eq(ko.count("「"), ko.count("」"), "%s/%s 따옴표 짝" % [id, n["id"]])
			assert_false(ko.contains("("), "%s/%s 괄호 서술" % [id, n["id"]])
			for o: Dictionary in n.get("options", []) + n.get("auto", []):
				var t := str(o.get("text", o.get("line", {})).get("ko", ""))
				assert_true(skills.search(t) == null, "%s/%s 기술 이름: %s" % [id, n["id"], t])


## 싸움으로 넘어가는 말도 화면에 남는다 — choose가 새 노드에 들어갔다고 알린다
func test_last_words_before_a_fight_are_entered() -> void:
	var w := make_world(["....."])
	var c := make_creature({"team": "party"})
	var npc := make_creature({"team": "neutral", "faction": "goblins"})
	w["grid"].place(c, Vector2i(0, 0))
	w["grid"].place(npc, Vector2i(2, 0))
	w["party"] = [c]
	Dice.force([2, 2])
	var d: RefCounted = Dialogue.start(w, "goblin_toll", c, npc)
	var fight := -1
	for o: Dictionary in d.options():
		var goto := str(d.node()["options"][o["index"]].get("goto", "")) if int(o["index"]) >= 0 else ""
		for n: Dictionary in d.data["nodes"]:
			if n["id"] == goto and n.get("effects", []).any(func(e: Dictionary) -> bool: return e["type"] == "hostile"):
				fight = o["index"]
	assert_true(fight >= 0, "싸움을 거는 말이 있다")
	var r: Dictionary = d.choose(fight)
	assert_true(r.get("entered", false), "들어간 노드의 글을 보여 줄 차례")
	assert_eq(d.outcome, "hostile")
	assert_true(str(d.text()["ko"] if d.text() is Dictionary else d.text()) != "")


func test_every_fight_starts_with_words() -> void:
	var talks := _all("res://data/dialogues")
	for id: String in talks:
		for n: Dictionary in talks[id]["nodes"]:
			if n.get("effects", []).any(func(e: Dictionary) -> bool: return e["type"] in ["hostile", "open_shop"]):
				assert_true(str(n["text"]["ko"]).length() >= 3 and str(n["text"]["en"]).length() >= 3, "%s/%s" % [id, n["id"]])


## 맵 어디에 있든(층·집 안 포함) 판정이 붙은 조사 자리
func _examines(o: Variant) -> Array:
	var out: Array = []
	if o is Dictionary:
		if o.has("id") and o.has("dc") and o.get("success") is Dictionary and o["success"].has("text"):
			out.append(o)
		for v: Variant in o.values():
			out += _examines(v)
	elif o is Array:
		for v: Variant in o:
			if v is Dictionary or v is Array:
				out += _examines(v)
	return out


## 조사: 성공과 실패가 저마다 글을 갖고, 실패가 성공 글을 흘리지 않는다
func test_examines_answer_both_ways() -> void:
	var maps := _all("res://data/maps")
	var found := 0
	for m: String in maps:
		for e: Dictionary in _examines(maps[m]):
			found += 1
			var ok := str(e["success"].get("text", {}).get("ko", ""))
			var no := str(e.get("fail", {}).get("text", {}).get("ko", ""))
			assert_true(no != "", "%s/%s 실패 글" % [m, e["id"]])
			assert_true(no != ok, "%s/%s 성공과 실패가 같다" % [m, e["id"]])
			assert_false(no.length() > 8 and ok.contains(no.trim_suffix(".")), "%s/%s 실패가 성공을 잘라 쓴다" % [m, e["id"]])
	assert_true(found > 200, "조사 글 %d개" % found)


func test_narration_box_waits_for_the_player() -> void:
	var box: Control = own(Narration.new())
	box._ready()
	var talk: Control = own(Control.new())
	box.hold = talk
	talk.visible = true
	box.tell("첫째 문장이 여기 있습니다. 둘째 문장이 여기 있습니다.", "벽")
	box.tell("첫째 문장이 여기 있습니다. 둘째 문장이 여기 있습니다.", "벽")
	box.tell("다른 글.")
	assert_eq(box.queue.size(), 2, "같은 글은 한 번")
	box._process(99.0)
	assert_false(box.box.visible, "대화 중에는 접혀 있다")
	talk.visible = false
	box._process(99.0)
	assert_true(box.box.visible)
	assert_true(box.current().begins_with("첫째"), "시간이 지나도 저절로 넘어가지 않는다")
	box.next()
	assert_false(box.body.typing, "나오는 중에 넘기면 마저 보인다")
	assert_eq(box.at, 0)
	box.next()
	assert_eq(box.at, 1, "한 문장씩")
	box.next()
	box.next()
	assert_eq(box.current(), "다른 글.")
	box.next()
	box.next()
	assert_eq(box.current(), "")


## 쪽 자르기: 서술과 말이 한 쪽에 섞이지 않고, 한 쪽에 한 문장
func test_pages_hold_one_sentence() -> void:
	var p := TalkText.pages("당신은 문을 두드립니다. 대답이 없네요. 「…누구야? 이 밤에.」 오드릭: 「[shout]들어와라![/shout]」")
	assert_eq(p.map(func(x: Dictionary) -> String: return x["text"]), ["당신은 문을 두드립니다.", "대답이 없네요.", "…누구야? 이 밤에.", "들어와라!"])
	assert_eq(p.map(func(x: Dictionary) -> bool: return x["speech"]), [false, false, true, true])
	assert_eq(p[3]["who"], "오드릭")
	assert_true(p[3]["shout"])
	assert_eq(p[3]["beats"].size(), 5, "글자마다 박자 하나")
	assert_eq(TalkText.pages("난 그때… 안 멈췄다.").size(), 1, "말줄임표에서는 자르지 않는다")
	var en := TalkText.pages("He waits... then nods. \"What? No.\" Odric: \"Come in.\"")
	assert_eq(en.map(func(x: Dictionary) -> String: return x["text"]), ["He waits... then nods.", "What? No.", "Come in."])
	assert_eq(en[2]["who"], "Odric")


## 편지는 문단(" / ")째, 조사 결과의 적힌 글은 「」째 넘긴다
func test_letters_turn_by_paragraph() -> void:
	var p := TalkText.pages("봉투를 엽니다. 「[letter]잘 지내니. 나는 잘 있다. / 봄에 보자. — 엄마[/letter]」 글씨가 흐립니다.")
	assert_eq(p.map(func(x: Dictionary) -> String: return x["text"]), ["봉투를 엽니다.", "잘 지내니. 나는 잘 있다.", "봄에 보자. — 엄마", "글씨가 흐립니다."])
	assert_true(p[2]["ink"] == "봄에 보자." and p[2]["sign"] == "엄마", "끝의 — 이름은 서명")
	assert_eq(TalkText.pages("「[letter]첫째 — 테반(서쪽)[/letter]」")[0]["sign"], "", "글 가운데 줄표는 서명이 아니다")
	assert_eq(TalkText.pages("종이가 있습니다. 「오늘. 내일. 모레까지.」", true).size(), 2)


## 대화창은 말하는 사람마다 한 차례. 글자 번호와 박자가 어긋나지 않고, 편지는 한 장으로 묶인다
func test_turns_by_speaker() -> void:
	var p := TalkText.turns(TalkText.pages("문이 [b]열립니다.[/b] 바람이 붑니다. 문지기: 「누구냐. [shout]서라![/shout]」 「[letter]하나다. / 둘이다.[/letter]」 끝입니다."))
	assert_eq(p.map(func(x: Dictionary) -> bool: return x["speech"]), [false, true, true, false])
	assert_eq(p[0]["text"], "문이 열립니다.\n바람이 붑니다.")
	assert_true(p[1]["shout"] and p[1]["who"] == "문지기" and p[1]["mood"] == "angry", "어조가 얼굴이 된다")
	assert_eq(p[2]["papers"].size(), 2)
	assert_eq(TalkText.turns(TalkText.pages("가: 「[grin]좋네요. [shout]와![/shout][/grin]」"))[0]["mood"], "grin", "적은 표정이 어조보다 먼저")
	var l := TypeLabel.new()
	Engine.get_main_loop().root.add_child(l)
	l.play(p[0])
	assert_eq(l.get_total_character_count(), p[0]["beats"].size(), "글자 수 = 박자 수")
	l.finish()
	l.free()


## 연출 표식: 문장을 넘어가도 이어지고, 맨 글에는 남지 않는다
func test_tone_marks_carry_over_and_strip() -> void:
	var p := TalkText.pages("[red]피가 흐릅니다. 바닥까지.[/red]")
	assert_true(p[0]["bb"].contains("e5503f") and p[-1]["bb"].contains("e5503f"))
	assert_eq(TalkText.plain("[b]굵게[/b] [모름]"), "굵게 [모름]")


## 고른 말에만 하는 대답(fail_reply)은 노드 글을 대신하고 효과는 그 노드 그대로다
func test_fail_reply_answers_the_line() -> void:
	var w := make_world(["....."])
	var c := make_creature({"team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c]
	var d: RefCounted = Dialogue.new()
	d.world = w
	d.speaker = c
	d.data = {"id": "t_reply", "nodes": [
		{"id": "a", "text": {"ko": "가", "en": "a"}, "options": [
			{"text": {"ko": "설득", "en": "p"}, "check": {"ability": "cha", "skill": "persuasion", "dc": 40}, "success": "a", "fail": "b", "fail_reply": {"ko": "안 돼", "en": "no"}},
			{"text": {"ko": "간다", "en": "go"}, "goto": "b"}]},
		{"id": "b", "text": {"ko": "나", "en": "b"}, "options": [{"text": {"ko": "뒤로", "en": "back"}, "goto": "a"}]}]}
	d._enter("a")
	d.choose(0)
	assert_eq(str(d.text()["ko"]), "안 돼")
	d.choose(0)
	assert_eq(str(d.text()["ko"]), "가", "대답은 그 자리에서만")
	d.choose(1)
	assert_eq(str(d.text()["ko"]), "나")


func test_device_words_fit_the_device() -> void:
	var lamp := DeviceText.lever_fail({"verb": {"ko": "가로등 켜기", "en": "Light the lamp"}, "check": {"skill": "sleight_of_hand"}})
	assert_true(DeviceText.BY_VERB["등"].any(func(r: Array) -> bool: return lamp in r), lamp)
	assert_true(DeviceText.lever_fail({"check": {"skill": "없는 기술"}}) != "")
	assert_true(DeviceText.lock(true) != DeviceText.lock(false))


## DC 0은 굴리지 않는다 — 자연 1로 단서를 놓치지 않게
func test_plain_reading_needs_no_roll() -> void:
	var ex := {"id": "sign", "dc": 0, "success": {"text": {"ko": "읽힌다", "en": "Read"}}, "fail": {"text": {"ko": "모르겠다", "en": "No"}}}
	assert_eq(str(load("res://scripts/rules/interact.gd").examine({}, null, ex)["result"]["text"]["ko"]), "읽힌다")


## 표정 표식은 초상 창구가 아는 표정이어야 하고, 대화 데이터의 표식은 여닫음이 맞는다
func test_mood_marks_are_faces() -> void:
	var P: GDScript = load("res://scenes/ui/pixel_portrait.gd")
	for m: String in TalkText.MOODS + TalkText.TONE_MOOD.values():
		assert_true(P.MOODS.has(m) and (TalkText.TAGS.has(m) or m in TalkText.TONE_MOOD.values()), m)
	var marked := 0
	for d: Dictionary in RulesDB.entries_ro("dialogue"):
		var text := JSON.stringify(d)
		for m: String in TalkText.MOODS:
			marked += text.count("[%s]" % m)
			assert_eq(text.count("[%s]" % m), text.count("[/%s]" % m), "%s %s" % [d["id"], m])
	assert_true(marked > 2000, "표정을 단 말(한·영) %d" % marked)
	assert_eq(TalkText.pages("「[calm][shout]와라.[/shout][/calm]」")[0]["mood"], "calm")
