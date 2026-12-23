extends RefCounted
## 시안 11개의 정의. dim = 체형 틀 배율(look.body_mul), mode·line·contact = lab.gdshader·lab_post, k = 도트 배율(2 = 고밀도), parts = parts.gd.
## who = {species, body, hair, beard, hair_color, eye_color, eye, skin}, gear = 아이템 id(Cutout.look_for), over = 모습 덮어쓰기.

const LIST := [
	{"id": "00", "who": {"species": "human", "hair_style": "hair_short"}, "class": "fighter", "gear": {"armor": "chain_mail", "weapon": "longsword", "offhand": "shield"}},
	{"id": "01", "who": {"species": "human", "hair_style": "hair_swept", "hair_color": "#7a4422", "beard": "beard_stubble"},
		"gear": {"armor": "leather_armor", "weapon": "longsword"}, "tunic": "#4e5a66", "armor_color": "#6e5236",
		"parts": [{"p": "half_cape", "c": "#8a3a2a", "side": 1}, {"p": "scarf", "c": "#b8954e", "side": 1}, {"p": "bedroll", "c": "#6d7a48"}, {"p": "satchel", "c": "#7a4e2a", "side": 1}],
		"feet": "#4a3020"},
	{"id": "02", "who": {"species": "human", "body": "body_f", "hair_style": "hair_braid", "hair_color": "#a8522a"},
		"dim": {"head_r": 0.84, "leg": 1.13, "torso": 1.04, "arm": 1.08, "arm_r": 0.98, "leg_r": 0.98, "shoulder": 1.02},
		"gear": {"armor": "padded_armor", "weapon": "halberd"}, "tunic": "#6b5a3a", "armor_color": "#8a7a58",
		"parts": [{"p": "brigandine", "c": "#3f5560", "c2": "#c2ad74"}, {"p": "kettle", "c2": "#737a82"}], "feet": "#3a2a1e", "hands": "#4a3424"},
	{"id": "03", "who": {"species": "human", "hair_style": "hair_short"},
		"dim": {"head_r": 1.2, "shoulder": 1.24, "torso": 1.02, "waist": 1.12, "depth": 1.22, "leg": 0.8, "leg_r": 1.25, "arm_r": 1.3, "arm": 0.98},
		"gear": {"armor": "plate_armor", "weapon": "warhammer", "offhand": "shield"}, "tunic": "#2f4a6b",
		"parts": [{"p": "greathelm_plume", "c": "#a83a2c", "c2": "#7c838c"}, {"p": "great_pauldrons", "c2": "#747b84"}, {"p": "surcoat", "c": "#2f4a6b", "c2": "#c49a40", "mark": "tower"}],
		"hands_g": true},
	{"id": "04", "who": {"species": "elf", "hair_style": "hair_long", "hair_color": "#d8d0c0"},
		"dim": {"head_r": 0.9, "leg": 1.2, "torso": 0.98, "shoulder": 0.9, "waist": 0.78, "depth": 0.86, "leg_r": 0.84, "arm_r": 0.84, "arm": 1.1},
		"gear": {"armor": "leather_armor", "weapon": "dagger", "offhand": "dagger"}, "tunic": "#7a3040", "armor_color": "#54424e", "drop_extras": ["ears_pointed"],
		"parts": [{"p": "deep_hood", "c": "#33404a", "c2": "#e8b84a"}, {"p": "split_tails", "c": "#33404a"}, {"p": "knife_belt", "c": "#8a5a34", "side": 1}],
		"feet": "#2a2028", "hands": "#2a2028"},
	{"id": "05", "who": {"species": "human", "hair_style": "hair_long", "hair_color": "#d2ccc0", "beard": "beard_sage"}, "mode": 1, "contact": 0.85,
		"gear": {"armor": "", "weapon": "quarterstaff"}, "tunic": "#4a4a80",
		"parts": [{"p": "slouch_hat", "c": "#41477c", "c2": "#c8a24c", "side": 1}, {"p": "layer_robe", "c": "#41477c", "c2": "#c8a24c"}]},
	{"id": "06", "who": {"species": "halfling", "body": "body_f", "hair_style": "hair_bob", "hair_color": "#7a4e2a"}, "mode": 2,
		"dim": {"head_r": 1.08}, "gear": {}, "tunic": "#a8583c",
		"parts": [{"p": "kerchief", "c": "#d8c08a"}, {"p": "dress_apron", "c": "#a8583c", "c2": "#dcd0b0"}, {"p": "basket", "c": "#8a6234", "c2": "#d8a24a"}]},
	{"id": "07", "who": {"species": "half_elf", "body": "body_f", "hair_style": "hair_bun", "hair_color": "#3a2418"}, "mode": 3, "line": 0.6, "contact": 0.5,
		"gear": {"armor": "chain_mail", "weapon": "mace", "offhand": "shield"}, "tunic": "#7a2a30", "weapon_scale": 0.72,
		"head": {"shape": "circlet", "color": "#d0a848", "form": {"accent": "#f4e0a0"}},
		"parts": [{"p": "vestment", "c": "#d8cfb8", "c2": "#c49a40"}], "feet": "#4a3020", "hands_g": true},
	{"id": "08", "who": {"species": "half_orc", "hair_style": "hair_mohawk"}, "k": 2,
		"dim": {"shoulder": 1.14, "arm_r": 1.22, "leg_r": 1.1, "depth": 1.08},
		"gear": {"weapon": "greataxe"}, "tunic": "#6a4a2e", "armor_over": {"cover": ["skirt"], "color": "#6a4a2e", "material": "mat_leather", "clothes": true},
		"parts": [{"p": "fur_beast", "c": "#7a6248", "side": 1}, {"p": "hide_skirt", "c": "#7a5232", "c2": "#a8894a"}, {"p": "warpaint", "c": "#a8322a"}], "feet": "#4a3424", "hands_w": "#8a7050"},
	{"id": "09", "who": {"species": "tiefling", "hair_style": "hair_swept", "hair_color": "#4a2630", "skin": "#c05a48"}, "mode": 4, "line": 0.95,
		"dim": {"leg": 1.05, "head_r": 0.97}, "gear": {"weapon": "rapier"}, "tunic": "#74426a", "drop_extras": ["horns", "tail"],
		"parts": [{"p": "ram_horns", "c": "#a08c6a"}, {"p": "high_coat", "c": "#74426a", "c2": "#c89c44"}], "feet": "#2a1c16", "hands": "#2a1c16"},
	{"id": "10", "who": {"species": "dwarf", "hair_style": "hair_short", "hair_color": "#b0602a", "beard": "beard_full"}, "mode": 3,
		"dim": {"head_r": 1.12, "shoulder": 1.08, "arm_r": 1.2, "leg_r": 1.1, "leg": 0.92}, "gear": {"armor": "leather_armor", "weapon": "war_pick"}, "tunic": "#c49a40", "armor_color": "#55683e", "weapon_scale": 1.15,
		"parts": [{"p": "cap_flaps", "c": "#7a4e2c", "c2": "#cbb890"}, {"p": "great_beard", "c2": "#c49a40"}, {"p": "big_pack", "c": "#7c5a38", "c2": "#5a6e7a", "side": 1}, {"p": "big_hands", "c": "#50331f"}]},
	{"id": "11", "who": {"species": "drow", "body": "body_f", "hair_style": "hair_long", "hair_color": "#d8d4e0", "skin": "#7f78a0"}, "mode": 3, "line": 0.45, "contact": 0.7,
		"dim": {"head_r": 1.05, "leg": 1.04}, "gear": {"weapon": "longbow"}, "tunic": "#a87a48",
		"parts": [{"p": "ranger_cloak", "c": "#486048", "c2": "#c49a40"}, {"p": "satchel", "c": "#6a4426", "side": 1}], "feet": "#4a3020", "hands_b": "#5a3a24"},
]


static func by_id(id: String) -> Dictionary:
	for c: Dictionary in LIST:
		if c["id"] == id:
			return c
	return {}


## control = 같은 인물(00의 옷·장비)에 이 시안의 비율·음영만
static func look_of(id: String, control := false) -> Dictionary:
	var Cutout := load("res://scripts/rules/cutout.gd")
	var Appearance := load("res://scripts/rules/appearance.gd")
	var c := by_id(id)
	var src := by_id("00") if control else c
	var app: Dictionary = (src["who"] as Dictionary).duplicate()
	var sp := str(app["species"])
	app.erase("species")
	var lk: Dictionary = Cutout.look_for(sp, Appearance.normalized(app, sp), str(src.get("class", "")), src.get("gear", {}))
	if app.has("skin"):
		lk["skin"] = app["skin"]
	if src.has("tunic"):
		lk["tunic"] = src["tunic"]
	if src.has("armor_color") and not (lk["armor"] as Dictionary).is_empty():
		lk["armor"]["color"] = src["armor_color"]
	if src.has("armor_over"):
		lk["armor"] = src["armor_over"]
	if src.has("head"):
		lk["head_look"] = src["head"]
	if src.has("feet"):
		lk["feet_look"] = {"shape": "boots", "color": src["feet"]}
	if src.has("hands"):
		lk["hands_look"] = {"shape": "gloves", "color": src["hands"]}
	if src.has("hands_g"):
		lk["hands_look"] = {"shape": "gauntlets", "color": "#8c939c", "material": "mat_plate"}
	if src.has("hands_w"):
		lk["hands_look"] = {"shape": "wraps", "color": src["hands_w"]}
	if src.has("hands_b"):
		lk["hands_look"] = {"shape": "bracers", "color": src["hands_b"]}
	for x: String in src.get("drop_extras", []):
		(lk["extras"] as Array).erase(x)
	if src.has("weapon_scale"):
		var f: Dictionary = lk["weapon"].get("form", {})
		f["scale"] = src["weapon_scale"]
		lk["weapon"]["form"] = f
	var mul: Dictionary = (lk.get("body_mul", {}) as Dictionary).duplicate()
	for k: String in c.get("dim", {}):
		mul[k] = float(mul.get(k, 1.0)) * float(c["dim"][k])
	lk["body_mul"] = mul
	if not control:
		lk["lab_parts"] = c.get("parts", [])
	lk["key"] = JSON.stringify(lk)
	return lk


static func make_rig(id: String, control := false) -> Node3D:
	var c := by_id(id)
	var d: Node3D = load("res://tools/char_lab/lab_rig.gd").new()
	d.mode = int(c.get("mode", 0))
	d.line = float(c.get("line", 0.0))
	d.contact = float(c.get("contact", 0.0))
	d.dot = d.BASE_DOT * float(c.get("k", 1))
	return d
