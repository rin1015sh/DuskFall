extends "res://tests/test_case.gd"
## 꿈의 정원(2026-12-29): 노인의 모든 물음과 답이 끝까지 이어지는가, 대화창이 줄 수가 같은 다음 말도 보이는가

const TalkText := preload("res://scenes/ui/talk_text.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")


func _go(w: Dictionary, path: Array) -> RefCounted:
	var d: RefCounted = Dialogue.start(w, "dream_garden_1", w["party"][0], null)
	w.get("dialogue_tags", {}).erase("dream_old_man_sad")  # 숨은 통찰 굴림이 성공하면 꽃 물음이 다른 말로 바뀐다
	for goto: String in path:
		var o: Array = d.options().filter(func(x: Dictionary) -> bool: return str(d.node()["options"][x["index"]].get("goto", "")) == goto)
		assert_eq(o.size(), 1, "%s에서 %s(으)로" % [d.node_id, goto])
		if o.is_empty():
			return d
		d.choose(o[0]["index"])
	return d


func _world() -> Dictionary:
	var w := make_world(["...."])
	var c := make_creature({"team": "party"})
	w["grid"].place(c, Vector2i(0, 0))
	w["party"] = [c]
	w["flags"] = {}
	return w


## 물은 것은 목록에서 빠지고, 어떤 순서로 물어도 손을 잡거나 뺄 수 있다
func test_every_question_is_answered() -> void:
	var w := _world()
	var d := _go(w, ["where", "others", "who", "name", "hold", "offer_hold", "wake_up", "mark", "why_me", "cost", "remove", "accept", "dawn_warm"])
	assert_true(d.finished)
	assert_true(w["flags"].has("mark_spread_1") and w["flags"].has("dream1_seen"))
	var w2 := _world()
	d = _go(w2, ["mark", "refuse", "dawn_cold"])
	assert_true(d.finished)
	assert_true(w2["flags"].has("mark_refused_1") and not w2["flags"].has("mark_spread_1"))


## 아래 창의 말 자리: 앞 말과 줄 수가 같은 말이 와도 접힌 채로 남지 않는다
func test_next_line_is_not_folded() -> void:
	var w := _world()
	var s: Node = load("res://scenes/battle/battle_scene.gd").new()  # 장면에 올리지 않는다(_ready가 돌지 않게)
	own(s)
	var root := Control.new()
	own(root)
	(Engine.get_main_loop() as SceneTree).root.add_child(root)  # 글 높이는 트리에 있어야 재어진다
	root.size = Vector2(1280, 720)
	s.dlg_panel = PanelContainer.new()
	root.add_child(s.dlg_panel)
	var col := VBoxContainer.new()
	s.dlg_panel.add_child(col)
	s.dialog_ui.plate_win = own(preload("res://scenes/ui/plate_view.gd").new())
	var pages: Node = own(preload("res://scenes/battle/dialog_pages.gd").new(s))
	pages.setup(col, root)
	s.dlg = Dialogue.start(w, "dream_garden_1", w["party"][0], null)
	pages._open = true
	for t: String in ["그렇지.", "아니란다."]:  # 둘 다 한 줄
		pages._blank()
		s.dlg_text.play(TalkText.turns(TalkText.pages("「%s」" % t))[0], "", false, "")
		s.dlg_text.size = Vector2(500, 10)
		pages._process(0.016)
		assert_true(pages.roll.custom_minimum_size.y > 0.0, "'%s'의 자리: %s" % [t, pages.roll.custom_minimum_size.y])
