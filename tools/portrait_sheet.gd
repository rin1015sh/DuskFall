extends SceneTree
## 초상 확인 시트: 줄마다 한 갈래(인물·클래스·종족·머리 모양·눈·수염·표정·장비·몬스터).
##   godot --headless --path . -s res://tools/portrait_sheet.gd -- --out=<png> [--rows=people,class,species,hair,eyes,beard,mood,gear,monster] [--scale=3] [--classic=1] [--cols=12] [--ids=a,b(몬스터)]

var _done := false


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _process(_d: float) -> bool:
	if _done:
		return true
	_done = true
	var P: GDScript = load("res://scenes/ui/pixel_portrait_classic.gd" if _arg("classic", "") == "1" else "res://scenes/ui/pixel_portrait.gd")
	var Cut: GDScript = load("res://scripts/rules/cutout.gd")
	var App: GDScript = load("res://scripts/rules/appearance.gd")
	var db: Node = root.get_node("RulesDB")
	var cols := int(_arg("cols", "12"))
	var rows: Array = []
	for kind in _arg("rows", "people,class,species").split(","):
		var items: Array = []
		match kind:
			"people":
				var cls := {"torvan": "fighter", "tis": "rogue", "isern": "wizard", "bruna": "cleric", "leonic": "warlock", "iren": "paladin", "sayra": "ranger", "orso": "bard"}
				for id: String in cls:
					var e: Dictionary = db.get_entry("appearance", "person_" + id)
					items.append([Cut.look_for(str(e["species"]), e, cls[id]), hash(id)])
			"class":
				for e: Dictionary in db.entries("class"):
					var sp := str(e["default_build"]["species"])
					items.append([Cut.look_for(sp, App.defaults(sp, "", "body_f" if items.size() % 2 else "body_m"), str(e["id"])), 0])
			"species":
				for sp: String in ["human", "elf", "drow", "half_elf", "half_orc", "halfling", "gnome", "dwarf", "tiefling", "astran", "dragonborn"]:
					for b: String in ["body_m", "body_f"]:
						items.append([Cut.look_for(sp, App.defaults(sp, "", b), ""), 0])
			"hair", "eyes", "beard":
				var pre: String = {"hair": "hair_", "eyes": "eye_", "beard": "beard_"}[kind]
				var key: String = {"hair": "hair_style", "eyes": "eye_style", "beard": "beard"}[kind]
				for e: Dictionary in App.list(pre):
					var a: Dictionary = App.defaults(_arg("species", "human"), "", _arg("body", "body_m"))
					a["hair_color"] = _arg("hair_color", str(a["hair_color"]))
					a[key] = str(e["id"])
					items.append([Cut.look_for(_arg("species", "human"), a, ""), 0])
			"mood":
				for m: String in P.MOODS:
					var a: Dictionary = App.defaults("human", "", "body_f" if items.size() % 2 else "body_m")
					items.append([Cut.look_for("human", a, ""), 0, m])
			"gear":  # 장비 입은 초상: --ids=<갑옷 또는 목걸이,…> --worn=<늘 함께 입는 갑옷>
				var db_eq: GDScript = load("res://scripts/rules/gear_design.gd")
				for id in _arg("ids", "plate_armor").split(","):
					var slot := str(db.get_entry("item", id).get("slot", "armor")) if db.has_entry("item", id) else "armor"
					var lk: Dictionary = Cut.look_for("human", App.defaults("human", "", "body_f" if items.size() % 2 else "body_m"), "", {"armor": id if slot == "armor" else _arg("worn", "")})
					if slot == "amulet":
						lk["amulet_look"] = db_eq.amulet_look(id)
					elif slot == "head":
						lk["head_look"] = Cut.item_look(id)
					items.append([lk, 0])
			"monster":
				var ids := _arg("ids", "goblin_warrior,ogre")
				if ids == "all":  # 데이터의 몬스터 전부
					ids = ",".join(PackedStringArray(db.entries("monster").map(func(e: Dictionary) -> String: return str(e["id"]))))
				for id in ids.split(","):
					var n := Node.new()
					n.set_meta("monster", db.get_entry("monster", id))
					n.set_meta("art", db.get_entry("monster", id).get("art", {}))
					items.append([Cut.monster_look(n), hash(id), P.FOE[absi(hash(id)) % 4]])
					n.free()
		while not items.is_empty():
			rows.append(items.slice(0, cols))
			items = items.slice(cols)
	var g := 2
	var img := Image.create(cols * (P.W + g) + g, rows.size() * (P.H + g) + g, false, Image.FORMAT_RGBA8)
	img.fill(Color(0.09, 0.08, 0.09))
	var t0 := Time.get_ticks_msec()
	var n2 := 0
	for ri in rows.size():
		for ci in (rows[ri] as Array).size():
			var it: Array = rows[ri][ci]
			var im: Image = P.paint(it[0], int(it[1])) if it.size() < 3 or _arg("classic", "") == "1" else P.paint(it[0], int(it[1]), str(it[2]))
			img.blit_rect(im, Rect2i(0, 0, P.W, P.H), Vector2i(g + ci * (P.W + g), g + ri * (P.H + g)))
			n2 += 1
	print("초상 %d장 · 한 장 %.1fms" % [n2, float(Time.get_ticks_msec() - t0) / maxi(n2, 1)])
	var sc := int(_arg("scale", "3"))
	img.resize(img.get_width() * sc, img.get_height() * sc, Image.INTERPOLATE_NEAREST)
	img.save_png(_arg("out", "/tmp/portraits.png"))
	return true
