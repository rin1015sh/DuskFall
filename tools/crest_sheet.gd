extends Control
## 인장 문장 시트(crest_icon.gd 모든 문장 — 클래스·하위 클래스 모양). xvfb-run -a godot --path . --rendering-driver opengl3 --resolution 1280x720 res://tools/crest_sheet.tscn -- <png>
const Crest := preload("res://scenes/ui/crest_icon.gd")
var _f := 0
func _ready() -> void:
	var root := Control.new()
	root.size = Vector2(1280, 720)
	var bg := ColorRect.new()
	bg.color = Color(0.1, 0.08, 0.07)
	bg.size = root.size
	root.add_child(bg)
	add_child(root)
	var i := 0
	var cols := ["#c0392b", "#8e5bb5", "#d8b04a", "#3f8f4f", "#6b7d8f", "#3c8fb0"]
	for m: String in Crest.EMBLEMS:
		for st: String in (["class", "subclass"] if i < 12 else ["subclass"]):
			var ic: Control = Crest.new()
			ic.kind = "glyph:%s:%s" % [m, cols[i % cols.size()]]
			ic.style = st
			var n := root.get_child_count() - 1
			ic.position = Vector2(10 + (n % 12) * 104, 10 + (n / 12) * 104)
			ic.size = Vector2(96, 96)
			root.add_child(ic)
		i += 1
func _process(_d: float) -> void:
	_f += 1
	if _f == 8:
		get_viewport().get_texture().get_image().save_png(OS.get_cmdline_user_args()[0])
		get_tree().quit()
