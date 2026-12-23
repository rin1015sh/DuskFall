extends Node
## 캐릭터 개편 전후 비교 시트(그림만, 2026-12-23): 같은 인물·같은 장면을 촘촘히 잘라 한 장으로 굽는다 — doll_sheet는 자세 실험용, 이것은 전후 기록용.
##   xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/char_sheet.tscn -- --preset=classes --out=<png> [--scale=3]
##   preset: classes(클래스 12명 × 8방향) · species(종족 × 남녀) · faces(머리·눈·수염) · people(사람형 몬스터) · beasts(짐승) · cast(이름 있는 인물) · motion(--look=<클래스> --anims=a,b --dirs=0,5 --frames=8)
##   motion에서 --monster=<id>면 그 몬스터, --weapon=<id>면 무기를 바꿔 든다

const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")
const DIRS := [0, 5, 2, 7, 3, 6, 1, 4]
## 클래스 → [종족, 체형, 무기, 보조, 갑옷]
const CAST := {
	"fighter": ["human", "body_m", "longsword", "shield", "chain_mail"], "barbarian": ["half_orc", "body_m", "greataxe", "", ""],
	"rogue": ["halfling", "body_m", "shortsword", "dagger", "leather_armor"], "wizard": ["elf", "body_m", "quarterstaff", "", ""],
	"cleric": ["dwarf", "body_m", "mace", "shield", "scale_mail"], "ranger": ["half_elf", "body_f", "longbow", "", "studded_leather_armor"],
	"paladin": ["human", "body_f", "warhammer", "shield", "chain_mail"], "bard": ["tiefling", "body_f", "rapier", "", "leather_armor"],
	"druid": ["gnome", "body_f", "quarterstaff", "", "hide_armor"], "monk": ["astran", "body_f", "", "", ""],
	"sorcerer": ["dragonborn", "body_m", "dagger", "", ""], "warlock": ["drow", "body_f", "dagger", "", "leather_armor"],
}


func _ready() -> void:
	_run.call_deferred()


func _arg(k: String, d: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--" + k + "="):
			return a.substr(k.length() + 3)
	return d


func _class_look(cid: String, weapon := "") -> Dictionary:
	var e: Array = CAST[cid]
	var app := Appearance.normalized({"body": e[1]}, str(e[0]))
	return Cutout.look_for(str(e[0]), app, cid, {"weapon": weapon if weapon != "" else e[2], "offhand": e[3], "armor": e[4]})


func _monster_look(id: String, ranged := false, who := "") -> Dictionary:
	var m := RulesDB.get_entry("monster", id)
	var fake := Node.new()
	fake.name = who if who != "" else id
	fake.set_meta("monster", m)
	fake.set_meta("art", m.get("art", {}))
	if ranged:
		fake.set_meta("doll_set", "ranged")
	var lk := Cutout.monster_look(fake)
	fake.free()
	return lk


## 칸 = {look, anim, t, dir}. 줄마다 cols칸
func _cells() -> Array:
	var out: Array = []
	match _arg("preset", "classes"):
		"classes":
			for cid: String in CAST:
				for d: int in DIRS:
					out.append({"look": _class_look(cid), "dir": d})
			return [out, 8]
		"species":
			for sp: String in ["human", "elf", "drow", "half_elf", "half_orc", "halfling", "gnome", "dwarf", "tiefling", "astran", "dragonborn"]:
				for b: String in ["body_m", "body_f"]:
					for d: int in [0, 5, 2, 3]:
						out.append({"look": Cutout.look_for(sp, Appearance.normalized({"body": b}, sp), "", {}), "dir": d})
			return [out, 8]
		"faces":
			for kind: String in ["hair_styles", "eye_styles", "beards"]:
				var f: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://data/rules/appearance.json"))
				for h: Dictionary in f[kind]:
					for d: int in [0, 5]:
						var a: Dictionary = {"hair_style": "hair_swept"}
						a[{"hair_styles": "hair_style", "eye_styles": "eye_style", "beards": "beard"}[kind]] = h["id"]
						out.append({"look": Cutout.look_for("human", Appearance.normalized(a, "human")), "dir": d})
			return [out, 12]
		"cast":  # 이름 있는 인물(동료 8 · 주요 인물) + 같은 몬스터 여럿의 얼굴
			for e: Array in [["torvan", "fighter"], ["tis", "rogue"], ["isern", "wizard"], ["bruna", "cleric"], ["leonic", "warlock"], ["iren", "paladin"], ["sayra", "ranger"], ["orso", "bard"]]:
				var pa := Appearance.person(e[0])
				var ce: Array = CAST[e[1]]
				for d: int in [0, 5, 3]:
					out.append({"look": Cutout.look_for(str(pa["species"]), pa, e[1], {"weapon": ce[2], "offhand": ce[3], "armor": ce[4]}), "dir": d})
			for id: String in ["marok_els", "odric_vartan", "sayra_bell", "serei_dahm", "osrel", "bandit_captain", "dusk_mage", "cultist_fanatic"]:
				for d: int in [0, 5, 3]:
					out.append({"look": _monster_look(id), "dir": d})
			for id: String in ["commoner", "bandit", "vartan_guard", "ashcloak_veteran"]:
				for k in 6:
					out.append({"look": _monster_look(id, false, "%s_%d" % [id, k]), "dir": 0 if k % 2 == 0 else 5})
			return [out, 12]
		"people", "beasts":
			var want := _arg("preset", "") == "beasts"
			for f: String in DirAccess.get_files_at("res://data/monsters"):
				var lk := _monster_look(f.get_basename())
				if Cutout.is_beast(lk) == want and lk.has("skin"):
					for d: int in [0, 5, 3]:
						out.append({"look": lk, "dir": d})
			return [out, 12]
		_:
			var lk := _monster_look(_arg("monster", ""), _arg("set", "") == "ranged") if _arg("monster", "") != "" else _class_look(_arg("look", "fighter"), _arg("weapon", ""))
			if _arg("off", "x") == "":
				lk["offhand"] = {}
			var nf := int(_arg("frames", "8"))
			for an: String in _arg("anims", "walk").split(","):
				for d: String in _arg("dirs", "0,5").split(","):
					for i in nf:
						out.append({"look": lk, "dir": int(d), "anim": an, "u": float(i) / float(nf)})
			return [out, nf]
	return [out, 8]


func _run() -> void:
	await get_tree().process_frame
	var r := _cells()
	var cells: Array = r[0]
	var cols: int = r[1]
	var crop := Rect2i(34, 22, 60, 78)  # 창 128×130에서 인물 둘레만
	if _arg("preset", "") in ["beasts", "motion"]:
		crop = Rect2i(14, 8, 100, 108)
	var sc := int(_arg("scale", "3"))
	var rows := int(ceil(cells.size() / float(cols)))
	var img := Image.create(crop.size.x * cols, crop.size.y * rows, false, Image.FORMAT_RGBA8)
	img.fill(Color("#5a5f4a"))  # 맵 풀빛 바탕(어두운 바탕이면 윤곽이 묻혀 평가가 안 된다)
	for from in range(0, cells.size(), 64):  # 창을 한꺼번에 너무 많이 만들지 않게 나눠 굽는다
		var vps: Array = []
		for i in range(from, mini(from + 64, cells.size())):
			var c: Dictionary = cells[i]
			var vp := SubViewport.new()
			vp.transparent_bg = true
			vp.own_world_3d = true
			vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
			add_child(vp)
			var d: Node3D = (Beast if Cutout.is_beast(c["look"]) else Doll).new()
			d.dot = Doll.BASE_DOT
			vp.add_child(d)
			d.apply_look(c["look"])
			vp.size = d.canvas_px()
			d.set_process(false)
			d.set_facing(int(c["dir"]))
			var an := str(c.get("anim", "idle"))
			d.anim = an
			d.pose(an, float(d.anims().get(an, {}).get("length", 0.8)) * float(c.get("u", 0.0)))
			vps.append([vp, i])
		for k in 3:
			await get_tree().process_frame
		for e: Array in vps:
			var im: Image = e[0].get_texture().get_image()
			im.convert(Image.FORMAT_RGBA8)
			img.blend_rect(im, crop, Vector2i((int(e[1]) % cols) * crop.size.x, (int(e[1]) / cols) * crop.size.y))
			e[0].queue_free()
		await get_tree().process_frame
	img.resize(img.get_width() * sc, img.get_height() * sc, Image.INTERPOLATE_NEAREST)
	img.save_png(_arg("out", "user://char_sheet.png"))
	get_tree().quit()
