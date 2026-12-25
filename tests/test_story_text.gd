extends "res://tests/test_case.gd"
## 이야기 글이 플레이어에게 보이는가(2026-12-25 내러티브 개편): 서술·말 가르기, 나레이터 상자, 전투로 넘어가는 말, 판정 글.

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
	assert_true(TalkText.bb("[b]").contains("[lb]b"), "글 속 대괄호가 꾸밈으로 읽히지 않는다")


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


func test_narration_box_queues_and_waits() -> void:
	var box: Control = own(Narration.new())
	box._ready()
	var talk: Control = own(Control.new())
	box.hold = talk
	talk.visible = true
	box.tell("첫째.", "벽")
	box.tell("첫째.", "벽")
	box.tell("둘째.")
	assert_eq(box.queue.size(), 2, "같은 글은 한 번")
	box._process(99.0)
	assert_eq(box.current(), "첫째.", "대화 중에는 시간이 가지 않는다")
	assert_false(box.box.visible)
	talk.visible = false
	box._process(99.0)
	assert_eq(box.current(), "둘째.")
	box.next()
	assert_eq(box.current(), "")
	assert_true(box.stay_of("가".repeat(60)) > box.stay_of("가"), "긴 글은 오래 머문다")


func test_device_words_fit_the_device() -> void:
	var lamp := DeviceText.lever_fail({"verb": {"ko": "가로등 켜기", "en": "Light the lamp"}, "check": {"skill": "sleight_of_hand"}})
	assert_true(DeviceText.BY_VERB["등"].any(func(r: Array) -> bool: return lamp in r), lamp)
	assert_true(DeviceText.lever_fail({"check": {"skill": "없는 기술"}}) != "")
	assert_true(DeviceText.lock(true) != DeviceText.lock(false))


## DC 0은 굴리지 않는다 — 자연 1로 단서를 놓치지 않게
func test_plain_reading_needs_no_roll() -> void:
	var ex := {"id": "sign", "dc": 0, "success": {"text": {"ko": "읽힌다", "en": "Read"}}, "fail": {"text": {"ko": "모르겠다", "en": "No"}}}
	assert_eq(str(load("res://scripts/rules/interact.gd").examine({}, null, ex)["result"]["text"]["ko"]), "읽힌다")
