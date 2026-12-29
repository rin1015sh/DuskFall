extends Node
## 배움 카드 그림의 인물(2026-12-28): 게임 인형을 낮은 눈높이에서 찍는다(게임 화면은 위에서 내려다본다). 배경과 합치기는 tools/art/tutor_art.py.
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/tutor_figures.tscn -- --spec=<목록.json> --out=<폴더>
##   목록: [{"id", "who": {"class", "species", "weapon", "offhand", "armor", "app"} | {"person": 동료 이름} | {"monster", "look"}, "anim", "t", "f": 방향 0~7, "k": 배율, "pitch": 도}]

const Cutout := preload("res://scripts/rules/cutout.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")


func _ready() -> void:
	RenderingServer.render_loop_enabled = false
	var args := {}
	for a: String in OS.get_cmdline_user_args():
		args[a.get_slice("=", 0).trim_prefix("--")] = a.get_slice("=", 1)
	var out := str(args["out"])
	DirAccess.make_dir_recursive_absolute(out)
	var list: Array = JSON.parse_string(FileAccess.get_file_as_string(str(args["spec"])))
	for i in range(0, list.size(), 12):
		var vps: Array = []
		for s: Dictionary in list.slice(i, i + 12):
			vps.append([s, _figure(s)])
		await get_tree().process_frame
		RenderingServer.render_loop_enabled = true
		for n in 3:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		RenderingServer.render_loop_enabled = false
		for v: Array in vps:
			var im: Image = v[1].get_texture().get_image()
			im.convert(Image.FORMAT_RGBA8)
			im.save_png(out.path_join(str(v[0]["id"]) + ".png"))
			v[1].queue_free()
	print("인물 %d → %s" % [list.size(), out])
	get_tree().quit()


func _look(w: Dictionary) -> Dictionary:
	if w.has("monster"):
		var m := RulesDB.get_entry("monster", str(w["monster"]))
		var art: Dictionary = (m.get("art", {}) as Dictionary).duplicate(true)
		art["doll"].merge(w.get("look", {}), true)
		var fake := Node.new()
		fake.set_meta("monster", m)
		fake.set_meta("art", art)
		var lk := Cutout.monster_look(fake)
		fake.free()
		return lk
	var app: Dictionary = Appearance.person(str(w["person"])) if w.has("person") else w.get("app", {})
	var lk := Cutout.look_for(str(app.get("species", w.get("species", "human"))), app, str(w.get("class", "")), w)
	lk.merge(w.get("look", {}), true)
	return lk


func _figure(s: Dictionary) -> SubViewport:
	var lk := _look(s["who"])
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(vp)
	var d: Node3D = (Beast if Cutout.is_beast(lk) else Doll).new()
	d.dot = Doll.BASE_DOT * float(s.get("k", 2.0))
	vp.add_child(d)
	d.apply_look(lk)
	vp.size = d.canvas_px() + Vector2i(d.canvas_px().x / 2, 0)
	d.set_facing(int(s.get("f", 5)))
	d.set_process(false)
	d.aloft = bool(s.get("aloft", false))
	d.anim = str(s["anim"])
	d.pose(d.anim, float(s.get("t", 0.3)))
	var p := deg_to_rad(float(s.get("pitch", 10.0)))
	var up := Vector3(0, cos(p), -sin(p))
	d.cam.size = float(vp.size.y)
	d.cam.transform = Transform3D(Basis(Vector3.RIGHT, -p), up * (float(vp.size.y) * 0.5 - d.foot_px()) + Vector3(0, sin(p), cos(p)) * 150.0)
	return vp
