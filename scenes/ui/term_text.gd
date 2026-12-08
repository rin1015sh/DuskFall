extends RichTextLabel
## 용어 링크 글(살펴보기, 2026-12-08): Label 대신 쓰는 설명 글. show_text(글)이면 고유명사에 밑줄(Glossary.link),
## 살펴보기 모드(T·화면 단추 — TermInspect 오토로드)에서 누르면 뜻 풀이 카드가 뜬다. 모드가 아니면 누름은 그냥 지나간다.

const Glossary := preload("res://scenes/ui/glossary.gd")

var plain := ""


## 만들기: 글·글자 크기·색·최소 너비(Label 만들 때와 같은 꼴).
static func make(t: String = "", size: int = 14, col: Color = Color(0, 0, 0, 0), min_w: float = 0.0) -> RichTextLabel:
	var r: RichTextLabel = load("res://scenes/ui/term_text.gd").new()
	r.add_theme_font_size_override("normal_font_size", size)
	if col.a > 0.0:
		r.add_theme_color_override("default_color", col)
	if min_w > 0.0:
		r.custom_minimum_size = Vector2(min_w, 0)
	r.show_text(t)
	return r


## 글이 아닌 것(상태 칩·주문 칸): 살펴보기 모드에서 누르면 그 키의 풀이를 연다(모드가 아니면 원래 동작).
static func attach(ctl: Control, key: String) -> void:
	ctl.gui_input.connect(func(ev: InputEvent) -> void:
		if ev is InputEventMouseButton and ev.pressed and ev.button_index == MOUSE_BUTTON_LEFT:
			var ti: Node = inspector()
			if ti != null and ti.active:
				ti.open(key, null)
				ctl.accept_event())
	if ctl.mouse_filter == Control.MOUSE_FILTER_IGNORE:
		ctl.mouse_filter = Control.MOUSE_FILTER_PASS
	var ti2: Node = inspector()
	if ti2 != null:
		ti2.register(ctl)


func _init() -> void:
	bbcode_enabled = true
	fit_content = true
	scroll_active = false
	autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	mouse_filter = Control.MOUSE_FILTER_PASS
	meta_underlined = true
	meta_clicked.connect(_on_meta)


func show_text(t: String) -> void:
	plain = t
	text = Glossary.link(t)


## 오토로드 TermInspect(트리 밖의 글에서도 찾게 메인 루프 루트로).
static func inspector() -> Node:
	var ml := Engine.get_main_loop()
	return (ml as SceneTree).root.get_node_or_null("TermInspect") if ml is SceneTree else null


func _on_meta(meta: Variant) -> void:
	var ti: Node = inspector()
	if ti != null and ti.active:
		ti.open(str(meta), self)


func _enter_tree() -> void:
	var ti: Node = inspector()
	if ti != null:
		ti.register(self)
