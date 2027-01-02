extends "res://tests/test_case.gd"
## 줄바꿈이 한글 낱말을 가르지 않는지(scenes/ui/word_wrap.gd)

const Wrap := preload("res://scenes/ui/word_wrap.gd")
const TEXT := "북쪽 둑에서 늪의 무리가 깨어나 다리를 건너오고 있는 중이다 이 지점을 기억하십시오"


func _tree() -> SceneTree:
	return Engine.get_main_loop() as SceneTree


func test_lines_break_between_words() -> void:
	Wrap.hook(_tree())
	for width: float in [150.0, 200.0, 260.0, 330.0]:
		var p := TextParagraph.new()
		p.width = width
		p.break_flags = TextServer.BREAK_MANDATORY | TextServer.BREAK_WORD_BOUND | TextServer.BREAK_ADAPTIVE
		p.add_string(TEXT, ThemeDB.fallback_font, 20, Wrap.LANG)
		assert_true(p.get_line_count() > 1, "너비 %d: 여러 줄" % width)
		for i in p.get_line_count() - 1:
			var end: int = p.get_line_range(i).y
			assert_true(TEXT[end - 1] == " " or TEXT[end] == " ", "너비 %d: %d째 줄이 띄어쓴 곳에서 끝난다" % [width, i + 1])


func test_every_text_node_gets_it() -> void:
	Wrap.hook(_tree())
	for n: Control in [Label.new(), RichTextLabel.new(), Button.new()]:
		_tree().root.add_child(n)
		assert_eq(n.get("language"), Wrap.LANG, n.get_class())
		n.free()
