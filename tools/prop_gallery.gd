extends SceneTree
# 입체 소품 진열(2027-01-01): 소품의 모든 갈래를 빈 바닥에 줄지어 세워 한 장으로 찍는다 — 맵에 안 쓰인 갈래(부서진 것·넘어진 것)도 눈으로 본다.
# 실행: xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/prop_gallery.gd -- --map=calledan --create=0 --roofs=open --seed=1 --shot=/dev/null --frames=999999
#   --grab=<png 앞머리> --at=<빈 바닥 칸 x,y> --ids=<소품,소품…> [--step=<칸 간격 가로,세로>] [--old](키트 그림으로 — 전후 비교) [--wear=<맵 옷>] [--zoom=0.5]
#   --bare = 바닥을 지우고 소품만(재기용 — 바닥의 어긋남이 섞이지 않는다)
# 모든 입체 소품을 한 번에 재는 것은 tools/check_props.sh(/verify가 부른다)
# 기다리는 동안 그리기를 끈다(--fixed-fps 60 필요, GPU 입자가 생기면 걷을 것)
const V := preload("res://scenes/battle/view3d.gd")
const Kit := preload("res://scenes/kit/kit3d.gd")
var opt := {"grab": "", "at": "0,0", "ids": "", "step": "2,2", "wear": "", "zoom": "1", "cols": "7"}
var old := false
var bare := false
var wait := 90
var made := false


func _initialize() -> void:
	for a in OS.get_cmdline_user_args():
		old = old or a == "--old"
		bare = bare or a == "--bare"
		for k: String in opt:
			if a.begins_with("--%s=" % k):
				opt[k] = a.get_slice("=", 1)
	RenderingServer.render_loop_enabled = false
	change_scene_to_file("res://scenes/battle/battle_scene.tscn")


func _process(_d: float) -> bool:
	var s: Node = current_scene
	if s == null or s.get("pixel") == null or s.pixel == null or s.pixel.pvp == null:
		return false
	wait -= 1
	if wait == 40:
		_place(s)
	if wait == 8:
		RenderingServer.render_loop_enabled = true
	if wait > 0:
		return false
	s.pixel.pvp.get_texture().get_image().save_png(String(opt["grab"]) + ".png")
	quit()
	return false


func _ints(k: String) -> Vector2:
	var p: PackedStringArray = String(opt[k]).split(",")
	return Vector2(float(p[0]), float(p[1]))


func _place(s: Node) -> void:
	var mv: Node3D = s.map_view
	for c: Node in mv.sorted.get_children():
		if c is Node3D:
			(c as Node3D).visible = false
	for c in s.views:
		(s.views[c] as Node3D).visible = false
	if bare:
		for c: Node in mv.get_children():
			if c is Node3D and c != mv.sorted:
				(c as Node3D).visible = false
		var ground := MeshInstance3D.new()  # 밝은 한 색 바닥: 검은 바탕이면 검은 먹선이 어긋나도 안 보인다
		var pm := PlaneMesh.new()
		pm.size = Vector2(60, 60)
		ground.mesh = pm
		var mt := StandardMaterial3D.new()
		mt.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		mt.albedo_color = Color(0.62, 0.56, 0.45)
		ground.material_override = mt
		ground.position = V.pos(Vector2i(_ints("at")), s.world["grid"].height(Vector2i(_ints("at")))) - Vector3(0, 0.02, 0)
		mv.sorted.add_child(ground)
	Kit.Solid.theme = String(opt["wear"])
	Kit.Solid.on = not old
	var at := Vector2i(_ints("at"))
	var step := _ints("step")
	var cols := int(opt["cols"])
	var i := 0
	for id: String in String(opt["ids"]).split(","):
		for v: String in mv.kit.variants(id):
			var n: Node3D = Kit.make(mv.kit, id, v, {"seed": 3 + i})
			n.position = mv._prop_pos(at, 0.0, 0.0) + Vector3((i % cols) * step.x, 0, (i / cols) * step.y)
			mv.sorted.add_child(n)
			print("PROP ", i, " ", id, ".", v)
			i += 1
	var rows := (i - 1) / cols
	s.follow = false
	s.cam_zoom = float(opt["zoom"])
	s.cam_target = V.pos(at, s.world["grid"].height(at)) + Vector3((mini(i, cols) - 1) * step.x * 0.5, 0, rows * step.y * 0.5)
	s._apply_camera()
