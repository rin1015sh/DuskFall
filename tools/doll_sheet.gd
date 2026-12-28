extends Node
## 간이 3D 인형 확인 시트(그림만): 4방향 × 동작 장면을 한 장 PNG로(창 화소 그대로 × 배율).
##   xvfb-run godot --path . --rendering-driver opengl3 res://tools/doll_sheet.tscn -- --out=<png> [--species=human] [--anim=idle,walk] [--frames=6] [--scale=4] [--dirs=0,2,3,1] [--times=0,0.14,0.26]
##   자세 실험: --ov='{"idle_2h": {"shoulder_r": [-15, 0, 10]}}' (그 동작의 관절 키를 한 자세로)
##   외형: --hair=hair_ponytail --body=body_f --beard=beard_full --hair_color=#d8c27a --eye_color=#3a72c0 --eye=eye_sharp (appearance.json — 줄마다 다른 머리: --hairs=a,b,c, 눈: --eyes=a,b,c, 수염: --beards=a,b,c)
##   몬스터 인형(art.doll): --monsters=goblin_warrior,skeleton,... (줄마다 하나, idle — --set=ranged면 원거리 무기)
##   줄마다 장비 한 벌: --gear='w=longsword,a=plate_armor|w=...'(w 무기·o 보조·a 갑옷·h 머리·c 망토·g 손·f 발·n 목걸이)
##   착용: --armor=<아이템 id> --head= --cloak= --hands= --feet= --weapon= --off= (--helmet=1 --boots=1 = 모양 없는 투구·장화)

const Doll := preload("res://scenes/battle/doll_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")


func _ready() -> void:
	_run.call_deferred()


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _run() -> void:
	await get_tree().process_frame
	var sp := Cutout.species_look(_arg("species", "human"))
	var lk := {"template": str(sp.get("template", "medium")), "skin": str(sp.get("skin")), "hair": str(sp.get("hair")),
		"extras": Array(sp.get("extras", [])), "armor": Cutout.item_look(_arg("armor", "")),
		"head_look": Cutout.item_look(_arg("head", "")), "cloak_look": Cutout.item_look(_arg("cloak", "")),
		"hands_look": Cutout.item_look(_arg("hands", "")), "feet_look": Cutout.item_look(_arg("feet", "")),
		"helmet": _arg("helmet", "0") == "1", "boots": _arg("boots", "0") == "1",
		"weapon": Cutout.item_look(_arg("weapon", "")), "offhand": Cutout.item_look(_arg("off", ""))}
	var app := {}
	for k: String in ["hair_style:hair", "body:body", "beard:beard", "hair_color:hair_color", "eye_color:eye_color", "skin:skin", "eye_style:eye"]:
		var v := _arg(k.get_slice(":", 1), "")
		if v != "":
			app[k.get_slice(":", 0)] = v
	if not app.is_empty():
		Appearance.apply_to_look(lk, Appearance.normalized(app, _arg("species", "human")))
	lk["key"] = JSON.stringify(lk)
	var hairs := _arg("hairs", "").split(",", false)  # 줄마다 머리 모양(동작 대신 — 외형 확인 시트)
	var row_key := "hair_style"
	if hairs.is_empty() and _arg("eyes", "") != "":
		hairs = _arg("eyes", "").split(",", false)  # 줄마다 눈 모양
		row_key = "eye_style"
	if hairs.is_empty() and _arg("beards", "") != "":
		hairs = _arg("beards", "").split(",", false)  # 줄마다 수염
		row_key = "beard"
	var looks: Array = []
	if not hairs.is_empty():
		for h: String in hairs:
			var a2 := app.duplicate()
			a2[row_key] = h
			var l2 := lk.duplicate(true)
			Appearance.apply_to_look(l2, Appearance.normalized(a2, _arg("species", "human")))
			l2["key"] = JSON.stringify(l2)
			looks.append(l2)
	if _arg("gear", "") != "":
		# 줄마다 장비 한 벌(형태 비교): --gear='w=longsword,a=plate_armor|w=titanfeller_greatsword,h=helm_of_the_old_hero'
		# 열쇠 w 무기·o 보조·a 갑옷·h 머리·c 망토·g 손·f 발·n 목걸이
		var keymap := {"w": "weapon", "o": "offhand", "a": "armor", "h": "head_look", "c": "cloak_look", "g": "hands_look", "f": "feet_look"}
		for row: String in _arg("gear", "").split("|", false):
			var l3 := lk.duplicate(true)
			for kv: String in row.split(",", false):
				if kv.begins_with("n="):
					l3["amulet_look"] = load("res://scripts/rules/gear_design.gd").amulet_look(kv.get_slice("=", 1))
				else:
					l3[keymap[kv.get_slice("=", 0)]] = Cutout.item_look(kv.get_slice("=", 1))
			l3["key"] = JSON.stringify(l3)
			looks.append(l3)
	if _arg("monsters", "") != "":
		# 줄마다 몬스터 인형 모습(데이터 art.doll — Cutout.monster_look, 크기 배율 없이 체형 틀 그대로): --monsters=goblin_warrior,skeleton
		for mid: String in _arg("monsters", "").split(",", false):
			var m := RulesDB.get_entry("monster", mid)
			var fake := Node.new()
			fake.set_meta("monster", m)
			fake.set_meta("art", m.get("art", {}))
			if _arg("set", "") == "ranged":
				fake.set_meta("doll_set", "ranged")
			looks.append(Cutout.monster_look(fake))
			fake.free()
	var anims := _arg("anim", "idle,walk").split(",")
	if looks.size() == 1 and _arg("monsters", "") != "" and _arg("anim", "") != "":
		for i in anims.size() - 1:  # 몬스터 하나 + --anim: 줄마다 동작
			looks.append(looks[0])
	elif not looks.is_empty():
		anims = PackedStringArray()
		for i in looks.size():
			anims.append("idle")
	var ov_s := _arg("ov", "")  # 자세 실험: --ov='{"idle_2h": {"shoulder_r": [-15, 0, 10]}}' = 그 동작의 관절 키를 한 자세로 덮어씀
	if ov_s != "":
		var all: Dictionary = Cutout.template("medium").get("doll_anims", {})
		var ov: Dictionary = JSON.parse_string(ov_s)
		for an: String in ov:
			for jn: String in ov[an]:
				all[an]["keys"][jn] = [[0, ov[an][jn]]]
	var times: Array = Array(_arg("times", "").split(",", false)).map(func(x: String) -> float: return float(x))  # 장면 시각(초) — 주면 frames 대신
	var nf: int = times.size() if not times.is_empty() else int(_arg("frames", "6"))
	var dirs: Array = Array(_arg("dirs", "0,2,3,1").split(",")).map(func(x: String) -> int: return int(x))  # 방향 facing 0 아래·1 왼·2 오른·3 위·4 왼아래·5 오른아래·6 왼위·7 오른위 (8방향 한 바퀴: --dirs=0,5,2,7,3,6,1,4)
	var sc := int(_arg("scale", "4"))
	var vps: Array = []
	var dolls: Array = []
	for ai in anims.size():
		for f in dirs.size():
			for i in nf:
				var vp := SubViewport.new()
				vp.transparent_bg = true
				vp.own_world_3d = true
				vp.msaa_3d = Viewport.MSAA_DISABLED
				vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
				add_child(vp)
				var lk2: Dictionary = looks[ai] if not looks.is_empty() else lk
				var d: Node3D = (preload("res://scenes/battle/beast_rig.gd") if Cutout.is_beast(lk2) else Doll).new()
				d.dot = Doll.BASE_DOT
				vp.add_child(d)
				d.apply_look(looks[ai] if not looks.is_empty() else lk)
				vp.size = d.canvas_px()
				d.set_facing(dirs[f])
				d.set_process(false)
				if _arg("prop", "") != "":  # --prop=flask·vial·pouch(아이템 동작 손 소품 — doll_prop; vial은 왼손)
					var P := preload("res://scenes/battle/doll_prop.gd")
					var pk: String = _arg("prop", "")
					P.show(d, {"flask": P.FLASK, "vial": P.VIAL, "pouch": P.POUCH}.get(pk, P.FLASK), Color("#d8403a"), pk == "vial")
				if _arg("tool", "") != "":  # --tool=1: 일상 동작(chore_*)의 손 도구를 쥐여 준다
					preload("res://scenes/battle/doll_tools.gd").show(d, anims[ai].trim_prefix("chore_"))
				var length := float(d.anims().get(anims[ai], {}).get("length", 0.8))
				d.anim = anims[ai]
				d.aloft = _arg("aloft", "0") == "1"  # --aloft=1: 떠 있는 자세
				d.pose(anims[ai], float(times[i]) if not times.is_empty() else length * float(i) / float(nf))
				vps.append([vp, ai, f, i])
				dolls.append(d)
	for k in 4:
		await get_tree().process_frame

	var cw: int = vps[0][0].size.x
	var ch: int = vps[0][0].size.y
	var cols: int = dirs.size() * nf
	var img := Image.create(cw * cols, ch * anims.size(), false, Image.FORMAT_RGBA8)
	img.fill(Color(0.17, 0.17, 0.26))
	for e: Array in vps:
		var im: Image = e[0].get_texture().get_image()
		im.convert(Image.FORMAT_RGBA8)
		var x: int = (int(e[2]) * nf + int(e[3])) * cw
		img.blend_rect(im, Rect2i(Vector2i.ZERO, im.get_size()), Vector2i(x, int(e[1]) * ch))
	img.resize(img.get_width() * sc, img.get_height() * sc, Image.INTERPOLATE_NEAREST)
	img.save_png(_arg("out", "user://doll_sheet.png"))
	get_tree().quit()
