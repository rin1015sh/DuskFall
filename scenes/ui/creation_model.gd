extends RefCounted
## 캐릭터 생성 화면의 상태(룰북 6단계: 포인트 구매 27점, 능력치 자유 배분, 체형 틀 선택).
## 화면(character_creation.gd)은 이 모델을 바꾸고 다시 그리기만 한다. 규칙 검증은 CharacterBuilder가 한다.

const Builder := preload("res://scripts/rules/character_builder.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")
const ABILITIES := ["str", "dex", "con", "int", "wis", "cha"]

var spec: Dictionary = {}


func _init(class_id: String = "fighter") -> void:
	reset(class_id)


func reset(class_id: String) -> void:
	spec = Builder.default_spec(class_id, 1)
	spec["scores"] = {"str": 8, "dex": 8, "con": 8, "int": 8, "wis": 8, "cha": 8}
	spec["bonus"] = {}
	spec["skills"] = []
	spec["name"] = {"ko": "", "en": ""}
	spec["appearance"] = Appearance.defaults(str(spec.get("species", "human")), str(spec.get("lineage", "")), "body_m")


# ---------- 포인트 구매 ----------

func points_used() -> int:
	return Builder.point_cost(spec["scores"])


func points_left() -> int:
	return Builder.POINT_BUDGET - points_used()


func can_raise(a: String) -> bool:
	var v: int = spec["scores"][a]
	if v >= 15:
		return false
	return Builder.POINT_COST[v + 1] - Builder.POINT_COST[v] <= points_left()


func raise(a: String) -> bool:
	if not can_raise(a):
		return false
	spec["scores"][a] += 1
	return true


func lower(a: String) -> bool:
	if spec["scores"][a] <= 8:
		return false
	spec["scores"][a] -= 1
	return true


# ---------- 능력치 보너스(+2/+1 또는 +1/+1/+1) ----------

func set_bonus_two_one(plus2: String, plus1: String) -> void:
	spec["bonus"] = {plus2: 2} if plus2 == plus1 else {plus2: 2, plus1: 1}


func set_bonus_ones(a: String, b: String, c: String) -> void:
	spec["bonus"] = {a: 1, b: 1, c: 1}


func final_score(a: String) -> int:
	return int(spec["scores"][a]) + int(spec["bonus"].get(a, 0))


# ---------- 출신·클래스 ----------

func set_class(class_id: String) -> void:
	var keep := {"name": spec["name"], "scores": spec["scores"], "bonus": spec["bonus"], "species": spec["species"], "appearance": spec.get("appearance", {}),
		"lineage": spec.get("lineage", ""), "background": spec["background"], "size": spec.get("size", "")}
	for f: Dictionary in species_choices():
		if spec.has(str(f["id"])):
			keep[str(f["id"])] = spec[str(f["id"])]  # 별계의 지식·하이 엘프 소마법 선택은 클래스를 바꿔도 남긴다
	spec = Builder.default_spec(class_id, 1)
	spec.merge(keep, true)
	spec["skills"] = []


## 재분배(BG3): 옛 명세의 이름·종족·혈통·배경·외형을 채운다. 클래스·능력치·기술은 1레벨부터 새로 고른다.
func load_respec(old: Dictionary) -> void:
	var first: Dictionary = (old.get("classes", []) as Array)[0] if not old.get("classes", []).is_empty() else {}
	set_class(str(first.get("class", old.get("class", "fighter"))))
	set_species(str(old.get("species", "human")))
	if str(old.get("lineage", "")) != "":
		set_lineage(str(old["lineage"]))
	for k: String in ["background", "name", "appearance"]:
		if old.has(k):
			spec[k] = old[k].duplicate(true) if old[k] is Dictionary else old[k]


func set_species(id: String) -> void:
	spec["species"] = id
	spec["lineage"] = ""
	var sp := RulesDB.get_entry("species", id)
	spec["size"] = sp.get("size", "medium")
	if sp.get("lineage_required", false):
		spec["lineage"] = Builder.lineage_of({"species": id})  # 기본 서브종족(default_lineage)
	for f: Dictionary in species_choices():
		spec.erase(str(f["id"]))
	# 종족을 바꾸면 그 종족 대표 외모로(체형은 그대로 — BG3)
	spec["appearance"] = Appearance.defaults(id, str(spec["lineage"]), str(spec.get("appearance", {}).get("body", "body_m")))


func set_lineage(id: String) -> void:
	spec["lineage"] = id
	for f: Dictionary in species_choices():
		spec.erase(str(f["id"]))
	var lc: Dictionary = Appearance.entry("lineage_colors").get("map", {})
	if lc.has(id):
		spec["appearance"]["skin"] = str(lc[id])  # 드래곤본 조상 색 비늘


# ---------- 외형 ----------

func appearance() -> Dictionary:
	spec["appearance"] = Appearance.normalized(spec.get("appearance", {}), str(spec["species"]), str(spec.get("lineage", "")))
	return spec["appearance"]


func set_appearance(key: String, value: String) -> void:
	var app := appearance()
	if key == "body":
		var fresh := Appearance.defaults(str(spec["species"]), str(spec.get("lineage", "")), value)
		for k: String in ["hair_style", "eye_style", "beard"]:
			app[k] = fresh[k]  # 체형을 바꾸면 그 체형 대표 머리·눈·수염(색은 그대로)
	app[key] = value
	spec["appearance"] = Appearance.normalized(app, str(spec["species"]), str(spec.get("lineage", "")))


func randomize_appearance(rng: RandomNumberGenerator) -> void:
	spec["appearance"] = Appearance.randomized(str(spec["species"]), str(spec.get("lineage", "")), str(appearance()["body"]), rng)


## 클래스 추천 능력치(default_build scores·bonus)
func apply_recommended_scores() -> void:
	var d := Builder.default_spec(str(spec["class"]), 1)
	spec["scores"] = (d.get("scores", spec["scores"]) as Dictionary).duplicate()
	spec["bonus"] = (d.get("bonus", {}) as Dictionary).duplicate()


## 오리진 '무작위 설정': 종족·혈통·클래스·배경·능력치·기능·외형을 한꺼번에(규칙에 맞게)
func randomize_all(rng: RandomNumberGenerator) -> void:
	var classes := RulesDB.ids("class")
	set_class(str(classes[rng.randi() % classes.size()]))
	var cls := RulesDB.get_entry("class", str(spec["class"]))
	var subs: Array = (cls.get("subclasses", []) as Array).filter(func(sc: Dictionary) -> bool: return int(sc.get("level", 3)) <= 1)
	if not subs.is_empty():
		spec["subclass"] = str(subs[rng.randi() % subs.size()]["id"])
	var sps := species_list()
	set_species(str(sps[rng.randi() % sps.size()]))
	var lins := lineages(str(spec["species"]))
	if not lins.is_empty():
		set_lineage(str(lins[rng.randi() % lins.size()]))
	var bgs := RulesDB.ids("background")
	spec["background"] = str(bgs[rng.randi() % bgs.size()])
	apply_recommended_scores()
	spec["skills"] = []
	var from: Array = (cls["skills"]["from"] as Array).duplicate()
	for i in int(cls["skills"]["choose"]):
		if from.is_empty():
			break
		var pick: String = from.pop_at(rng.randi() % from.size())
		toggle_skill(pick)
	var body := "body_f" if rng.randf() < 0.5 else "body_m"
	spec["appearance"] = Appearance.randomized(str(spec["species"]), str(spec.get("lineage", "")), body, rng)


## 1레벨 클래스·하위 클래스의 고르는 기능(하나 고르는 option·feat — 전투 방식·선호하는 적·타고난 탐험가·용의 조상 등).
func class_choices() -> Array:
	var out: Array = []
	var cls := RulesDB.get_entry("class", str(spec.get("class", "")))
	var feats: Array = cls.get("features", []).duplicate()
	for sc: Dictionary in cls.get("subclasses", []):
		if str(sc["id"]) == str(spec.get("subclass", "")) and int(sc.get("level", 3)) <= 1:
			feats.append_array(sc.get("features", []))
	for f: Dictionary in feats:
		if int(f.get("level", 1)) <= 1 and str(f.get("choice_kind", "")) in ["option", "feat"] and int(f.get("count", 1)) == 1 \
				and not f.has("count_by_level") and not f.has("choice_from") and not (f.get("choices", []) as Array).is_empty():
			out.append(f)
	return out


## 종족·서브종족의 고르는 기능(별계의 지식·하이 엘프 소마법 — choice_kind option·spell_pick).
func species_choices() -> Array:
	var out: Array = []
	for sid: String in [str(spec.get("species", "")), str(spec.get("lineage", ""))]:
		for f: Dictionary in RulesDB.get_entry("species", sid).get("features", []):
			if str(f.get("choice_kind", "")) in ["option", "spell_pick"]:
				out.append(f)
	return out


func lineages(species_id: String) -> Array:
	return RulesDB.ids("species").filter(func(i: String) -> bool: return RulesDB.get_entry("species", i).get("parent", "") == species_id)


func species_list() -> Array:
	return RulesDB.ids("species").filter(func(i: String) -> bool: return not RulesDB.get_entry("species", i).has("parent"))


## 체형 틀(1단계): 보통(인간·엘프·티플링·오크), 작은(하플링·노움), 드워프는 작은 체형 변형. 고를 수 있는 종족은 크기를 따른다.
func body_frame() -> String:
	var sp := RulesDB.get_entry("species", spec["species"])
	if sp.get("body", "medium") == "dwarf":
		return "dwarf"
	return "small" if spec.get("size", sp.get("size", "medium")) == "small" else "medium"


func toggle_skill(s: String) -> bool:
	var cls := RulesDB.get_entry("class", spec["class"])
	var list: Array = spec["skills"]
	if s in list:
		list.erase(s)
		return true
	if not s in cls["skills"]["from"] or list.size() >= int(cls["skills"]["choose"]):
		return false
	list.append(s)
	return true


# ---------- 결과 ----------

func errors() -> PackedStringArray:
	var e := Builder.validate(spec)
	if points_left() < 0:
		e.append("포인트 초과")
	return e


func preview() -> Dictionary:
	var r := Builder.build(spec)
	var c: Node = r["creature"]
	if c == null:
		return {"errors": r["errors"]}
	var out := {"errors": r["errors"], "hp": c.hp_max, "ac": c.ac(), "speed": c.speed_tiles, "darkvision": c.darkvision_tiles,
		"saves": {}, "abilities": c.abilities.duplicate(), "spells": c.spells.duplicate(), "features": c.features.duplicate(),
		"body": body_frame()}
	for a: String in ABILITIES:
		out["saves"][a] = c.save_bonus(a)
	c.free()
	return out
