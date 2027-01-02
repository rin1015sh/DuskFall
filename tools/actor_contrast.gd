extends SceneTree
# 인물이 바닥에서 뜨는지 재는 화면(2027-01-02, 시각 리워크 C1): 모든 몬스터 인형과 직업 기본 차림을 한 바닥에 줄지어 세워, 사람이 있는 것·없는 것 두 장씩 찍는다.
# 실행: xvfb-run -a godot --path . --rendering-driver opengl3 --fixed-fps 60 --resolution 1920x1080 -s res://tools/actor_contrast.gd -- --map=<맵> --create=0 --roofs=open --seed=1 --shot=/dev/null --frames=999999 --at=<왼쪽 위 칸 x,y> --grab=<앞머리> --mat=<바닥 재질,…> [--ids=a,b]
# 네 바닥을 한 번에 재고 표로 내는 것은 tools/check_actors.sh
# 기다리는 동안 그리기를 끈다(--fixed-fps 60 필요, GPU 입자가 생기면 걷을 것)
const V := preload("res://scenes/battle/view3d.gd")
# 게임 스크립트는 오토로드가 뜬 뒤에 불러야 한다(여기서 preload하면 RulesDB가 없어 깨진다)
const PAGE := 60  # 둘레 선을 지우는 인물 수 한도(actor_mask.MAX) 안
const VIEW := Vector2i(38, 20)  # 배율 0.5에서 보이는 칸
var opt := {"grab": "", "at": "0,0", "ids": "", "mat": ""}
var wait := 90
var page := 0
var hidden := false
var list: Array = []
var made: Array = []
var cells: Array = []


func _initialize() -> void:
	for a in OS.get_cmdline_user_args():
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
	if wait == 30:
		_clear(s)
		_page(s)
	if wait == 5:
		RenderingServer.render_loop_enabled = true
	if wait > 0:
		return false
	s.pixel.pvp.get_texture().get_image().save_png("%s_%d_%s.png" % [opt["grab"], page, "off" if hidden else "on"])
	if not hidden:
		for i in made.size():  # 찍는 순간의 카메라로(먼저 재면 아직 안 옮겨진 카메라다)
			var scr: Vector2 = s.pixel.cam.unproject_position((made[i] as Node3D).global_position)
			print("AT %d %s %.1f %.1f" % [page, list[page * cells.size() + i][0], scr.x, scr.y])
		hidden = true
		for n: Node3D in made:
			n.visible = false
			for c: Node in n.get_children():  # 가림 판(actor_mask)도 빠지게
				for sp: Node in c.get_children():
					sp.remove_from_group("still_figure")
		wait = 5
		return false
	hidden = false
	page += 1
	for n: Node3D in made:
		n.free()
	made.clear()
	if page * cells.size() >= list.size():
		quit()
		return false
	RenderingServer.render_loop_enabled = false
	_page(s)
	wait = 12
	return false


func _clear(s: Node) -> void:
	for c: Node in s.map_view.sorted.get_children():
		if c is Node3D:
			(c as Node3D).visible = false
	for c in s.views:
		(s.views[c] as Node3D).visible = false
	var db: Node = root.get_node("RulesDB")
	var want := String(opt["ids"]).split(",", false)
	for id: String in db.ids("monster"):
		var d: Variant = db.get_entry("monster", id).get("art", {}).get("doll")
		if d is Dictionary and (want.is_empty() or id in want):
			list.append([id, {"look": d}])
	for id: String in db.ids("class"):
		if want.is_empty() or id in want:
			list.append(["class_" + id, {"look": {}, "lk": load("res://scripts/rules/cutout.gd").look_for("human", {}, id, db.get_entry("class", id).get("starting_equipment", {}))}])


## 세울 자리: 둘레 한 칸까지 같은 재질·같은 높이인 바닥만(벽·벼랑·허공 위에 서면 색차가 아니라 빛을 잰다)
func _spots(s: Node) -> void:
	var g: Node = s.world["grid"]
	var p: PackedStringArray = String(opt["at"]).split(",")
	var at := Vector2i(int(p[0]), int(p[1]))
	var mats := String(opt["mat"]).split(",")
	for y in range(at.y + 2, at.y + VIEW.y):
		for x in range(at.x + 1, at.x + VIEW.x - 1):
			var ok := true
			for k in 9:
				var c := Vector2i(x + k % 3 - 1, y + k / 3 - 1)
				ok = ok and g.in_bounds(c) and s.map_view.ruin_t.top_key(c) in mats and g.height(c) == g.height(Vector2i(x, y)) and not g.blocks_movement(c)
			for c: Vector2 in cells:
				ok = ok and (absf(c.x - x) >= 2.0 or absf(c.y - y) >= 3.0)
			if ok:
				cells.append(Vector2(x, y))
	print("SPOTS ", cells.size())


func _page(s: Node) -> void:
	var figs: Node3D = s.map_view.find_child("map_figures", true, false)
	if figs == null:
		figs = s.find_child("map_figures", true, false)
	if cells.is_empty():
		_spots(s)
		if cells.size() < 12:
			push_error("세울 자리가 모자란다")
			quit(1)
			return
		cells.resize(mini(cells.size(), PAGE))
	for i in mini(cells.size(), list.size() - page * cells.size()):
		var it: Array = list[page * cells.size() + i]
		var c: Vector2 = cells[i]
		var f: Dictionary = (it[1] as Dictionary).duplicate()
		f.merge({"cell": [c.x, c.y], "facing": [1, 1], "amber": false})
		var n: Node3D = figs._build(f)
		made.append(n)
	s.follow = false
	s.cam_zoom = 0.5
	var p: PackedStringArray = String(opt["at"]).split(",")
	var mid := Vector2(float(p[0]), float(p[1])) + Vector2(VIEW) * 0.5
	s.cam_target = V.pos(Vector2i(mid), s.world["grid"].height(Vector2i(mid)))
	s._apply_camera()
