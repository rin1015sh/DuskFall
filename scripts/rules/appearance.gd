extends RefCounted
## 외형 꾸미기(캐릭터 생성 '외형' 단계 — 그림만, 규칙에 영향 없음). 데이터 data/rules/appearance.json.
## 명세 spec.appearance = {body, skin, hair_style, hair_color, eye_style, eye_color, beard, horn_color}.
## Cutout.look이 종족 모습(cutout_looks species) 위에 덮어쓰고, 인형(doll_rig)·도트 초상(pixel_portrait)·생성 화면이 같은 값을 읽는다.

const KEYS := ["body", "skin", "hair_style", "hair_color", "eye_style", "eye_color", "beard", "horn_color"]


const FILE := "res://data/rules/appearance.json"
static var _order := {}


## id 머리말로 묶음 고르기(body_·skin_·hair_·hc_·eye_·ec_·beard_) — 파일에 적힌 순서대로(생성 화면 격자 순서)
static func list(prefix: String) -> Array:
	if _order.is_empty():
		var raw: Variant = JSON.parse_string(FileAccess.get_file_as_string(FILE))
		if raw is Dictionary:
			for k: String in raw:
				if raw[k] is Array:
					for i in (raw[k] as Array).size():
						if raw[k][i] is Dictionary and raw[k][i].has("id"):
							_order[str(raw[k][i]["id"])] = i
	var out := RulesDB.entries("appearance").filter(func(e: Dictionary) -> bool: return str(e["id"]).begins_with(prefix))
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return int(_order.get(str(a["id"]), 0)) < int(_order.get(str(b["id"]), 0)))
	return out


static func entry(id: String) -> Dictionary:
	return RulesDB.get_entry("appearance", id)


## 혈통 → 기본 종족 id
static func base_species(species_id: String) -> String:
	var e := RulesDB.get_entry("species", species_id)
	return str(e.get("parent", species_id)) if e.has("parent") else species_id


static func skins(species_id: String) -> Array:
	var sid := base_species(species_id)
	for p: Dictionary in list("skin_"):
		if sid in p["species"]:
			return p["colors"]
	return list("skin_")[0]["colors"] if not list("skin_").is_empty() else ["#c99a7a"]


static func species_defaults(species_id: String) -> Dictionary:
	var d := entry("app_" + base_species(species_id))
	return d if not d.is_empty() else entry("app_human")


static func has_hair(species_id: String) -> bool:
	return not bool(species_defaults(species_id).get("no_hair", false))


static func has_horns(species_id: String) -> bool:
	return "horns" in RulesDB.get_entry("cutout_look", base_species(species_id)).get("extras", [])


## 수염을 고를 수 있나(머리카락이 있는 종족 — 드래곤본 없음)
static func can_beard(species_id: String) -> bool:
	return has_hair(species_id)


static func hair_style_ids(species_id: String) -> Array:
	if not has_hair(species_id):
		return ["hair_none"]
	return list("hair_").map(func(e: Dictionary) -> String: return str(e["id"]))


## 종족·혈통·체형의 기본 외형(종족 대표 모습 — 체형마다 머리 모양이 다르다)
static func defaults(species_id: String, lineage_id: String = "", body: String = "body_m") -> Dictionary:
	var d := species_defaults(species_id)
	var sp := RulesDB.get_entry("cutout_look", base_species(species_id))
	var styles: Array = d.get("hair_style", ["hair_short", "hair_long"])
	var skin := str(sp.get("skin", skins(species_id)[0]))
	var lc: Dictionary = entry("lineage_colors").get("map", {})
	if lc.has(lineage_id):
		skin = str(lc[lineage_id])  # 드래곤본 조상 색 비늘
	var horns: Array = entry("horn_colors").get("colors", ["#3a2e2a"])
	return {
		"body": body,
		"skin": skin,
		"hair_style": str(styles[1 if body == "body_f" and styles.size() > 1 else 0]),
		"hair_color": str(d.get("hair_color", sp.get("hair", "#4a3222"))),
		"eye_style": "eye_almond" if body == "body_f" else "eye_round",
		"eye_color": str(d.get("eye_color", "#5a3a22")),
		"beard": str(d.get("beard_f", "beard_none")) if body == "body_f" else str(d.get("beard", "beard_none")),
		"horn_color": str(horns[0]),
	}


## 무작위 외형(생성 화면 '무작위 외모'). rng를 주면 같은 씨앗 = 같은 모습.
static func randomized(species_id: String, lineage_id: String, body: String, rng: RandomNumberGenerator) -> Dictionary:
	var out := defaults(species_id, lineage_id, body)
	var pick := func(arr: Array) -> Variant: return arr[rng.randi() % arr.size()]
	var sk := skins(species_id)
	if not entry("lineage_colors").get("map", {}).has(lineage_id):
		out["skin"] = str(pick.call(sk))
	out["hair_style"] = str(pick.call(hair_style_ids(species_id)))
	if has_hair(species_id):
		out["hair_color"] = str(pick.call(list("hc_"))["color"])
	out["eye_style"] = str(pick.call(list("eye_"))["id"])
	out["eye_color"] = str(pick.call(list("ec_"))["color"])
	if can_beard(species_id) and body == "body_m" and rng.randf() < 0.45:
		out["beard"] = str(pick.call(list("beard_"))["id"])
	else:
		out["beard"] = "beard_none" if body == "body_f" or not can_beard(species_id) else out["beard"]
	out["horn_color"] = str(pick.call(entry("horn_colors").get("colors", ["#3a2e2a"])))
	return out


## 빈 칸·맞지 않는 값을 기본값으로 채운다(종족을 바꿨을 때 — 드래곤본이 머리카락을 갖지 않게 등)
static func normalized(app: Dictionary, species_id: String, lineage_id: String = "") -> Dictionary:
	var body := str(app.get("body", "body_m"))
	if entry(body).is_empty():
		body = "body_m"
	var out := defaults(species_id, lineage_id, body)
	for k: String in KEYS:
		if app.has(k) and str(app[k]) != "":
			out[k] = str(app[k])
	if not str(out["hair_style"]) in hair_style_ids(species_id):
		out["hair_style"] = defaults(species_id, lineage_id, body)["hair_style"]
	if not can_beard(species_id):
		out["beard"] = "beard_none"
	if not has_hair(species_id):
		out["hair_color"] = "#00000000"
	return out


## 모습(Cutout.look)에 외형을 덮어쓴다 — 인형·초상이 읽는 키: skin·hair·hair_style·hair_parts·eye_color·eye_style·eye_cell·eye_doll·beard_parts·horn_color·body_mul
static func apply_to_look(lk: Dictionary, app: Dictionary) -> void:
	if app.is_empty():
		return
	for k: String in ["skin", "eye_color", "horn_color", "hair_style", "eye_style", "beard"]:  # 체형(body)은 body_mul로만 — 모습의 body는 몬스터 몸 종류(네발·거미…)다
		if app.has(k):
			lk[k] = str(app[k])
	if app.has("hair_color"):
		lk["hair"] = str(app["hair_color"])
	var hs := entry(str(app.get("hair_style", "")))
	if not hs.is_empty():
		lk["hair_parts"] = hs["parts"]
		lk["hair_portrait"] = str(hs.get("portrait", "short"))
	var es := entry(str(app.get("eye_style", "")))
	if not es.is_empty():
		lk["eye_cell"] = int(es["cell"])
		lk["eye_doll"] = es.get("doll", {})
	var bd := entry(str(app.get("beard", "")))
	if not bd.is_empty():
		lk["beard_parts"] = bd["parts"]
		var ex: Array = Array(lk.get("extras", [])).duplicate()
		ex.erase("beard")  # 종족 기본 수염 대신 고른 수염
		lk["extras"] = ex
	var bt := entry(str(app.get("body", "")))
	if not bt.is_empty():
		lk["body_mul"] = bt.get("doll_mul", {})
