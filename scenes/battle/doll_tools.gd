extends RefCounted
## 일상 동작(chore_*) 동안 손에 드는 것(2026-12-27): 잔·빵·책·깃펜·망치·도끼·국자·류트·낚싯대·상자·자루·목검….
## 놓고 치우는 것은 doll_prop.gd와 같은 방식(쥔 손의 무기는 잠깐 숨긴다). 손 +z = 쥔 것이 뻗는 쪽(아래팔을 앞으로 들면 위).
## 무슨 동작에 무엇을 드는지는 BY_ACT. 생김새는 작은 도형 몇 개 — 2~3도트로 읽히면 된다.

const Rig := preload("res://scenes/battle/doll_rig.gd")
const NODE := "life_tool"
## 동작 → [[도구, 어디(r·l 손, chest = 두 손으로 안음)]…]. weapon = 제 무기를 그대로 쓴다(없으면 도구)
const BY_ACT := {
	"drink": [["mug", "r"]], "sit_drink": [["mug", "r"]], "toast": [["mug", "r"]], "eat": [["bread", "r"]], "cards": [["cards", "l"]],
	"lute": [["lute", "chest"]], "haul": [["crate", "chest"]], "lift": [["sack", "chest"]], "chop": [["axe", "r"]], "hammer": [["hammer", "r"], ["tongs", "l"]],
	"stir": [["ladle", "r"]], "taste": [["ladle", "r"]], "write": [["quill", "r"], ["board", "l"]], "book": [["book", "l"]], "hone": [["stone", "r"], ["blade", "l"]],
	"scrub": [["rag", "r"]], "count": [["purse", "l"]], "fish": [["rod", "r"]], "spar": [["stick", "r"]], "thrust": [["pole", "r"]], "archery": [["bow", "l"]],
	"pipe": [["pipe", "r"]], "sweep": [["broom", "r"]], "draw": [], "mend": [["cloth", "l"]], "knead": [], "carry": [["crate", "chest"]], "lantern": [["lantern", "r"]],
}
const HAND_K := 1.3  # 손에 드는 것은 실제보다 조금 크게(도트로 읽히게)
const OWN_WEAPON := ["spar"]  # 무기를 찬 사람은 제 것으로 연습한다


static func show(r: Node, act: String) -> void:
	clear(r)
	if not r.get("j") is Dictionary or not r.j.has("hand_r") or not r.j.has("chest"):
		return
	var armed: bool = r.j.get("weapon_r") is Node3D
	if act in OWN_WEAPON and armed:
		return
	var put: Array = []
	for t: Array in BY_ACT.get(act, []):
		var chest: bool = t[1] == "chest"
		var at: Node3D = r.j["chest" if chest else "hand_" + str(t[1])]
		var p := Node3D.new()
		p.name = NODE
		p.position = Vector3(0, r._d("torso", 17) * 0.42, r._d("depth", 4.2) + 4.6) if chest else Vector3(0, -2.4, 0.4)
		if not chest:
			p.scale = Vector3.ONE * HAND_K
		at.add_child(p)
		_make(r, p, str(t[0]))
		put.append(p)
	r.set_meta("life_tools", put)
	for side: String in ["r", "l"]:
		var w: Variant = r.j.get("weapon_" + side)
		if w is Node3D and not (BY_ACT.get(act, []) as Array).is_empty():
			(w as Node3D).visible = false
	r.set("_pose_sig", "")


static func clear(r: Node) -> void:
	if not r.has_meta("life_tools"):
		return
	for p: Variant in r.get_meta("life_tools"):
		if is_instance_valid(p):
			(p as Node).get_parent().remove_child(p)
			(p as Node).queue_free()
	r.remove_meta("life_tools")
	for side: String in ["r", "l"]:
		var w: Variant = r.j.get("weapon_" + side)
		if w is Node3D:
			(w as Node3D).visible = true
	r.set("_pose_sig", "")


static func _make(r: Node, p: Node3D, id: String) -> void:
	var wood: Material = r._mat(Color("#8a6238"), 0, Rig.K.WOOD)
	var dark: Material = r._mat(Color("#4e3620"), 0, Rig.K.WOOD)
	var iron: Material = r._mat(Color("#8d939c"), 0, Rig.K.METAL)
	var cloth: Material = r._mat(Color("#b9a988"), 0, Rig.K.CLOTH)
	match id:
		"mug":
			r._box(p, Vector3(3.0, 3.0, 3.8), wood, Vector3(0, -0.6, 1.2))
			r._box(p, Vector3(3.3, 3.3, 0.7), iron, Vector3(0, -0.6, 0.4))
			r._box(p, Vector3(2.4, 2.4, 0.8), r._mat(Color("#f0e2b8"), 0, Rig.K.CLOTH), Vector3(0, -0.6, 3.2))
		"bread":
			r._ball(p, 1.9, r._mat(Color("#c98f4a"), 0, Rig.K.LEATHER), Vector3(0, -0.4, 1.0), Vector3(1.0, 0.8, 1.35))
		"cards":
			for i in 3:
				r._box(p, Vector3(1.8, 0.4, 2.8), r._mat(Color("#e8dcc0"), 0, Rig.K.CLOTH), Vector3(-1.4 + i * 1.4, -0.6, 1.8), Vector3(0, -16.0 + i * 16.0, 0))
		"lute":  # 몸통은 배 앞, 목은 왼손 위로 — 두 팔에 가리지 않게 앞으로 내고 크게(2026-12-28)
			var pale: Material = r._mat(Color("#c08a4a"), 0, Rig.K.WOOD)
			r._ball(p, 6.4, wood, Vector3(-4.0, -4.5, 2.6), Vector3(1.2, 1.0, 0.45))
			r._ball(p, 5.6, pale, Vector3(-4.0, -4.5, 3.6), Vector3(1.2, 1.0, 0.4))
			r._ball(p, 1.7, dark, Vector3(-2.6, -3.9, 5.8), Vector3(1, 1, 0.4))
			r._box(p, Vector3(13.0, 1.8, 1.4), dark, Vector3(7.4, 0.9, 4.4), Vector3(0, 0, 26))
			r._box(p, Vector3(3.0, 2.8, 1.8), wood, Vector3(14.0, 4.2, 4.0), Vector3(0, 0, 26))
		"crate":
			r._box(p, Vector3(11.0, 8.4, 7.6), wood, Vector3(0, -1.6, 2.2))
			for y: float in [-5.2, 2.0]:
				r._box(p, Vector3(11.6, 1.2, 8.2), dark, Vector3(0, y, 2.2))
		"sack":
			r._ball(p, 5.0, cloth, Vector3(0, -2.2, 2.0), Vector3(1.05, 0.95, 0.85))
			r._ball(p, 1.7, r._mat(Color("#8f7f60"), 0, Rig.K.CLOTH), Vector3(1.0, 3.2, 2.0))
		"axe":
			r._box(p, Vector3(1.1, 1.1, 17.0), wood, Vector3(0, 0, 6.0))
			r._box(p, Vector3(0.9, 5.4, 3.6), iron, Vector3(0, -2.4, 13.0))
		"hammer":
			r._box(p, Vector3(1.0, 1.0, 9.0), wood, Vector3(0, 0, 3.0))
			r._box(p, Vector3(2.4, 5.0, 2.6), iron, Vector3(0, 0, 8.0))
		"tongs":
			r._box(p, Vector3(0.8, 0.8, 9.0), dark, Vector3(0, 0, 4.0))
			r._box(p, Vector3(1.6, 1.0, 3.0), r._mat(Color("#ff8a3a"), 0, Rig.K.CLOTH), Vector3(0, 0, 9.0))
		"ladle":
			r._box(p, Vector3(0.9, 0.9, 11.0), wood, Vector3(0, 0, 4.0))
			r._ball(p, 1.7, dark, Vector3(0, 0, 9.8))
		"quill":
			r._box(p, Vector3(0.7, 0.7, 5.0), r._mat(Color("#efe9dc"), 0, Rig.K.CLOTH), Vector3(0, 0.6, 2.2), Vector3(-24, 0, 0))
		"board":
			r._box(p, Vector3(7.0, 7.6, 0.8), wood, Vector3(-1.4, 1.0, 1.8), Vector3(24, 0, 0))
			r._box(p, Vector3(5.6, 6.2, 0.6), r._mat(Color("#e8dcc0"), 0, Rig.K.CLOTH), Vector3(-1.4, 1.2, 2.4), Vector3(24, 0, 0))
		"book":
			r._box(p, Vector3(8.4, 6.0, 1.0), r._mat(Color("#7a3a2c"), 0, Rig.K.LEATHER), Vector3(-3.0, 0.6, 1.8), Vector3(28, 0, 0))
			for sx: float in [-1.0, 1.0]:
				r._box(p, Vector3(3.6, 5.2, 0.9), r._mat(Color("#ece2c8"), 0, Rig.K.CLOTH), Vector3(-3.0 + sx * 1.9, 0.8, 2.6), Vector3(28, sx * 9.0, 0))
		"stone":
			r._box(p, Vector3(1.4, 1.6, 3.2), r._mat(Color("#77787c"), 0, Rig.K.CLOTH), Vector3(0, -0.4, 0.6))
		"blade":
			r._box(p, Vector3(1.4, 1.2, 3.6), dark, Vector3(0, 0, 0))
			r._box(p, Vector3(0.7, 2.0, 12.0), r._mat(Color("#c4ccd4"), 0, Rig.K.BLADE), Vector3(0, 0, 7.6))
		"lantern":  # 팔을 내려 든 등(손 -y = 아래)
			var glow := StandardMaterial3D.new()  # 스스로 밝은 종이
			glow.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
			glow.albedo_color = Color("#ffd27a")
			r._box(p, Vector3(0.8, 2.2, 0.8), iron, Vector3(0, -0.6, 1.4))
			r._box(p, Vector3(5.0, 1.0, 5.0), dark, Vector3(0, -2.2, 1.4))
			r._box(p, Vector3(5.6, 6.4, 5.6), glow, Vector3(0, -5.8, 1.4))
			r._box(p, Vector3(5.0, 1.0, 5.0), dark, Vector3(0, -9.4, 1.4))
		"rag", "cloth":
			r._ball(p, 2.4, r._mat(Color("#c9bda4") if id == "rag" else Color("#8c4a46"), 0, Rig.K.CLOTH), Vector3(0, -1.0, 0.8), Vector3(1.3, 0.55, 1.1))
		"purse":
			r._ball(p, 2.1, r._mat(Color("#6e4a2c"), 0, Rig.K.LEATHER), Vector3(0, -0.4, 0.8))
			r._ball(p, 1.0, r._mat(Color("#e6bf55"), 0, Rig.K.METAL), Vector3(0, 0.4, 2.8), Vector3(1.4, 1.0, 0.6))
		"rod":
			r._box(p, Vector3(0.8, 0.8, 30.0), wood, Vector3(0, -9.0, 8.6), Vector3(46, 0, 0))
		"stick":
			r._box(p, Vector3(1.1, 1.5, 15.0), wood, Vector3(0, 0, 8.6))
			r._box(p, Vector3(4.2, 1.2, 1.1), dark, Vector3(0, 0, 1.6))
		"pole":
			r._box(p, Vector3(1.1, 1.1, 34.0), wood, Vector3(0, -6.0, 0), Vector3(90, 0, 0))  # 아래팔이 가리키는 쪽으로
			r._ball(p, 1.5, cloth, Vector3(0, -23.0, 0))
		"bow":
			for s: float in [-1.0, 1.0]:
				r._box(p, Vector3(1.0, 1.0, 8.0), wood, Vector3(0, -0.6, s * 3.6), Vector3(s * 14.0, 0, 0))
				r._box(p, Vector3(0.9, 0.9, 4.0), dark, Vector3(0, 1.4, s * 9.0), Vector3(s * 32.0, 0, 0))
			r._box(p, Vector3(0.4, 0.4, 20.0), cloth, Vector3(0, 2.4, 0))
		"pipe":
			r._box(p, Vector3(0.7, 0.7, 4.6), dark, Vector3(0, 0, 2.0))
			r._box(p, Vector3(1.7, 2.2, 1.6), r._mat(Color("#7a4a2a"), 0, Rig.K.WOOD), Vector3(0, 0.6, 0.0))
		"broom":
			r._box(p, Vector3(1.0, 1.0, 22.0), wood, Vector3(0, 0, -4.0))
			r._box(p, Vector3(4.6, 2.0, 5.4), r._mat(Color("#c9a558"), 0, Rig.K.CLOTH), Vector3(0, 0, -16.0))
