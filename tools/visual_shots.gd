extends SceneTree
# 그래픽 기준 화면 찍기(docs/art/rework/VISUAL_QA_CHECKLIST.md): 한 번 띄워 여러 시점을, 인물·외곽선·빛 판을 켜고 끈 채로 저장한다. UI 없는 도트 화면만(1도트 = 2화소로 키워 저장). --window면 실제 창에 찍힌 최종 화면을 저장한다(UI 숨김 — tools/check_dots.sh가 잰다).
# 실행: xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/visual_shots.gd -- --map=<맵> --create=0 --seed=1 --shot=/dev/null --frames=999999 --grab=<앞머리> --cams="이름,x,y[,배율];…" [--modes=base,noactor,noline,nolight]
# 기다리는 동안 그리기를 끈다(--fixed-fps 60 필요, GPU 입자가 생기면 걷을 것)
const V := preload("res://scenes/battle/view3d.gd")
var out := ""
var cams: Array = []
var vi := 0
var st := 0
var wait := 90
var hide := false
var mode := 0
const MODES := ["base", "noactor", "noline", "nolight"]
var modes := MODES
var window := "--window" in OS.get_cmdline_user_args()
func _initialize() -> void:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--grab="): out = a.get_slice("=", 1)
		if a.begins_with("--cams="):
			for c in a.get_slice("=", 1).split(";"): cams.append(c.split(","))
		if a.begins_with("--modes="): modes = Array(a.get_slice("=", 1).split(","))
	RenderingServer.render_loop_enabled = false
	RenderingServer.frame_pre_draw.connect(_pre)
	change_scene_to_file("res://scenes/battle/battle_scene.tscn")
func _pre() -> void:
	var s: Node = current_scene
	if s == null or s.get("views") == null: return
	var h: bool = modes[mode] == "noactor"
	for c in s.views.keys():
		for k in s.views[c].get_children():
			if k is Node3D:
				if h: 
					if k.visible:
						k.visible = false; k.set_meta("gh", true)
				elif k.has_meta("gh"):
					k.visible = true; k.remove_meta("gh")
func _process(_d: float) -> bool:
	var s: Node = current_scene
	if s == null or s.get("pixel") == null or s.pixel == null or s.pixel.pvp == null: return false
	if wait > 0:
		if wait <= 4: RenderingServer.render_loop_enabled = true
		if wait == 89 or wait==60: _cam(s)
		wait -= 1
		return false
	if st == 0:
		_cam(s); st = 1; mode = 0; wait = 12; RenderingServer.render_loop_enabled = false
		_apply(s)
		return false
	var im: Image = (root if window else s.pixel.pvp).get_texture().get_image()
	if not window and s.cam_zoom >= 1.0:
		im.resize(im.get_width() * 2, im.get_height() * 2, Image.INTERPOLATE_NEAREST)
	im.save_png("%s_%s_%s.png" % [out, cams[vi][0], modes[mode]])
	if mode == 0: print("GRAB ", cams[vi][0], " ", im.get_size(), " ss=", s.pixel.ss, " fps-frame")
	mode += 1
	if mode >= modes.size():
		mode = 0; vi += 1; st = 0; wait = 3
		if vi >= cams.size():
			quit()
		_apply(s)
		return false
	_apply(s)
	wait = 4
	return false
func _cam(s: Node) -> void:
	var c = cams[vi]
	var cc := Vector2i(int(c[1]), int(c[2]))
	s.follow = false
	if window: s.ui.visible = false
	s.cam_zoom = float(c[3]) if c.size() > 3 else 1.0
	s.cam_target = V.pos(cc, s.world["grid"].height(cc))
	s._apply_camera()
func _apply(s: Node) -> void:
	var m: String = modes[mode]
	s.pixel.line_view.visible = m != "noline" and bool(1)
	for x in s.pixel._light_mats:
		pass
	for n in s.pixel.cam.get_children():
		if n is MeshInstance3D and n.material_override in s.pixel._light_mats: n.visible = m != "nolight"
