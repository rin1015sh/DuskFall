extends SceneTree
## 외형 확인 시트(도트 초상): 머리 모양 전부 · 눈 모양 전부 · 수염 전부를 한 장 PNG로.
##   godot --headless --path . -s res://tools/appearance_sheet.gd -- --out=<png> [--species=human] [--body=body_f] [--hair_color=#d8c27a] [--scale=4]

## 오토로드(RulesDB)가 붙은 뒤에 읽는다(-s 실행은 미리 읽기에서 전역 이름을 모른다)
var Portrait: GDScript
var Cutout: GDScript
var Appearance: GDScript


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


var _done := false


func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	Portrait = load("res://scenes/ui/pixel_portrait.gd")
	Cutout = load("res://scripts/rules/cutout.gd")
	Appearance = load("res://scripts/rules/appearance.gd")
	var sp := _arg("species", "human")
	var base: Dictionary = Appearance.defaults(sp, "", _arg("body", "body_m"))
	if _arg("hair_color", "") != "":
		base["hair_color"] = _arg("hair_color", "")
	var rows: Array = []
	var hairs: Array = []
	for h: String in Appearance.hair_style_ids(sp):
		var a: Dictionary = base.duplicate()
		a["hair_style"] = h
		hairs.append(a)
	rows.append(hairs)
	var eyes: Array = []
	for e: Dictionary in Appearance.list("eye_"):
		for ec: Dictionary in [Appearance.list("ec_")[eyes.size() % Appearance.list("ec_").size()]]:
			var a: Dictionary = base.duplicate()
			a["eye_style"] = str(e["id"])
			a["eye_color"] = str(ec["color"])
			eyes.append(a)
	rows.append(eyes)
	var beards: Array = []
	for b: Dictionary in Appearance.list("beard_"):
		var a: Dictionary = base.duplicate()
		a["beard"] = str(b["id"])
		a["hair_style"] = "hair_short"
		beards.append(a)
	rows.append(beards)
	var cols := 0
	for r: Array in rows:
		cols = maxi(cols, r.size())
	var sc := int(_arg("scale", "4"))
	var img := Image.create(cols * (Portrait.W + 2), rows.size() * (Portrait.H + 2), false, Image.FORMAT_RGBA8)
	img.fill(Color(0.17, 0.17, 0.26))
	for ri in rows.size():
		for ci in (rows[ri] as Array).size():
			var lk: Dictionary = Cutout.look_for(sp, Appearance.normalized(rows[ri][ci], sp), "fighter")
			var p: Image = Portrait.paint(lk, 0)
			img.blit_rect(p, Rect2i(0, 0, Portrait.W, Portrait.H), Vector2i(ci * (Portrait.W + 2), ri * (Portrait.H + 2)))
	img.resize(img.get_width() * sc, img.get_height() * sc, Image.INTERPOLATE_NEAREST)
	img.save_png(_arg("out", "user://appearance_sheet.png"))
	print("saved ", _arg("out", ""))
	return true
