extends Node
## 몬스터 생김새 찍기(콘텐츠 아카이브용): 게임이 쓰는 그 인형(data/monsters art.doll)을 네 자세로 찍어 <out>/<id>.png 한 줄로(칸 넷 같은 크기, 바탕 투명, 1도트 = 1화소).
##   칸: 앞 비스듬히 서 있기 · 옆 · 뒤 비스듬히 · 공격(무기 든 이는 베기, 짐승은 물기). 나는 것은 떠서 날개를 편 채.
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/monster_shots.tscn -- --out=<폴더> [--ids=a,b]
## 함께 index.json {id: {"w": 칸 너비, "h": 높이, "n": 칸 수}}를 남긴다.

const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const BATCH := 10
## [자세, 방향(facing), 시각]
const POSES := [["idle", 5, 0.0], ["idle", 1, 0.0], ["idle", 7, 0.0], ["attack", 5, 0.26]]


func _ready() -> void:
	_run.call_deferred()


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _run() -> void:
	await get_tree().process_frame
	var out := _arg("out", "user://monster_shots")
	DirAccess.make_dir_recursive_absolute(out)
	var ids: Array = Array(_arg("ids", "").split(",", false))
	if ids.is_empty():
		ids = RulesDB.ids("monster")
	ids.sort()
	var index := {}
	for from in range(0, ids.size(), BATCH):
		var shots: Array = []
		for id: String in ids.slice(from, from + BATCH):
			for p: Array in POSES:
				shots.append([id, _shot(id, p)])
		for i in 3:
			await get_tree().process_frame
		await RenderingServer.frame_post_draw
		var by := {}
		for s: Array in shots:
			var im: Image = s[1].get_texture().get_image()
			im.convert(Image.FORMAT_RGBA8)
			by.get_or_add(s[0], []).append(im)
			s[1].queue_free()
		for id: String in by:
			index[id] = _strip(by[id], out.path_join(id + ".png"))
		await get_tree().process_frame
	var f := FileAccess.open(out.path_join("index.json"), FileAccess.WRITE)
	f.store_string(JSON.stringify(index))
	f.close()
	print("몬스터 %d마리 → %s" % [index.size(), out])
	get_tree().quit()


func _shot(id: String, p: Array) -> SubViewport:
	var m := RulesDB.get_entry("monster", id)
	var fake := Node.new()
	fake.set_meta("monster", m)
	fake.set_meta("art", m.get("art", {}))
	var lk: Dictionary = Cutout.monster_look(fake)
	fake.free()
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(vp)
	var d: Node3D = (Beast if Cutout.is_beast(lk) else Doll).new()
	d.dot = Doll.BASE_DOT
	vp.add_child(d)
	d.apply_look(lk)
	vp.size = d.canvas_px()
	d.set_facing(int(p[1]))
	d.set_process(false)
	d.aloft = int(m.get("fly_tiles", 0)) > 1
	var nm := str(p[0])
	if nm == "attack" and not Cutout.is_beast(lk):
		nm = "attack_slash"
	d.anim = nm
	d.pose(nm, float(p[2]) + (0.0 if nm == "idle" else 0.0) + (0.4 if d.aloft and nm == "idle" else 0.0))
	return vp


## 네 장을 같은 크기 칸으로: 모두를 담는 테두리(발 자리가 어긋나지 않게)로 잘라 옆으로 잇는다
func _strip(list: Array, path: String) -> Dictionary:
	var box := Rect2i()
	for im: Image in list:
		var r: Rect2i = im.get_used_rect()
		box = r if box.size == Vector2i.ZERO else box.merge(r)
	box = box.grow(2).intersection(Rect2i(Vector2i.ZERO, list[0].get_size()))
	var img := Image.create(box.size.x * list.size(), box.size.y, false, Image.FORMAT_RGBA8)
	for i in list.size():
		img.blit_rect(list[i], box, Vector2i(box.size.x * i, 0))
	img.save_png(path)
	return {"w": box.size.x, "h": box.size.y, "n": list.size()}
