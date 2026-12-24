extends HBoxContainer
## 고른 주문의 갈래(원소·능력·저주…) 단추 줄 — 단축 막대 위. 누르면 바로 바뀌고 그대로 조준을 잇는다(BG3 하위 주문).

const Variants := preload("res://scripts/rules/spell_variants.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const S := preload("res://scenes/ui/ui_style.gd")

var _shown := ""


func _init() -> void:
	alignment = BoxContainer.ALIGNMENT_CENTER
	add_theme_constant_override("separation", 4)
	visible = false


## key: 단축 막대에서 고른 행동("spell:<id>"일 때만 줄이 보인다).
func show_for(c: Node, key: String) -> void:
	var sid := key.trim_prefix("spell:") if key.begins_with("spell:") else ""
	var list := Variants.of(sid) if sid != "" and c != null else []
	var now := "" if list.is_empty() else "%d|%s|%s|%s" % [c.get_instance_id(), sid, Variants.picked(c, sid), UiText.lang]
	if now == _shown:
		return
	_shown = now
	visible = not list.is_empty()
	for ch in get_children():
		ch.queue_free()
		remove_child(ch)
	for o: Dictionary in list:
		var id := str(o["id"])
		var on: bool = id == Variants.picked(c, sid)
		var b := Button.new()
		b.text = UiText.name_of(o["name"])
		b.focus_mode = Control.FOCUS_NONE
		b.custom_minimum_size = Vector2(0, 30)
		b.add_theme_font_size_override("font_size", 14)
		b.add_theme_color_override("font_color", S.GOLD if on else S.TEXT)
		for st: String in ["normal", "hover"]:
			b.add_theme_stylebox_override(st, S.pill(on))
		b.add_theme_stylebox_override("pressed", S.pill_pressed())
		b.pressed.connect(func() -> void:
			Variants.pick(c, sid, id)
			Sfx.play("ui_click")
			show_for(c, key))
		add_child(b)
