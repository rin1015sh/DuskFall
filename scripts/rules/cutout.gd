extends RefCounted
## 컷아웃 모습(룰북 1단계 '스프라이트 방향' — 데이터만, 상태 없음): 생물 → 체형 틀·피부·머리 색·부가 부위·장비 모양.
## 그리기는 표현 계층(scenes/battle/cutout_rig.gd). 데이터: data/rules/body_templates.json(뼈·순서·애니메이션),
## data/rules/cutout_looks.json(종족 모습·재질 색·무기/갑옷 모양).

const Equipment := preload("res://scripts/rules/equipment.gd")
const Appearance := preload("res://scripts/rules/appearance.gd")

## 갑옷을 입지 않았을 때 옷 색(클래스마다 다르게 — 클래스 id의 해시로 고른다, 이름을 코드에 적지 않는다)
const TUNICS := ["#7a3b2e", "#2f4a6b", "#4b5e34", "#5a3e6b", "#6b5a2e", "#3a5a5a", "#6b2e48", "#4a4a52"]


## 컷아웃으로 그릴 생물인가: 종족이 있는 사람(파티·동료·NPC), 그리고 몬스터 데이터에 art.doll(인형 모습)이 있는 사람형 몬스터
## (2026-12-05 — 고블린·산적·해골 등이 플레이어와 같은 간이 3D 인형). 짐승 등 art.doll이 없는 몬스터는 그림 그대로. art.cutout = false면 끈다.
static func enabled_for(c: Node) -> bool:
	if c == null:
		return false
	if c.has_meta("look_of") and is_instance_valid(c.get_meta("look_of")):
		return enabled_for(c.get_meta("look_of"))
	var art: Dictionary = c.get_meta("art", {})
	if c.has_meta("monster"):
		return art.get("doll") is Dictionary and bool(art.get("cutout", true))
	if str(c.species_id) == "":
		return false
	return bool(art.get("cutout", true))


static func template(id: String) -> Dictionary:
	var t := RulesDB.get_entry("body_template", id)
	return t if not t.is_empty() else RulesDB.get_entry("body_template", "medium")


## 그림 안 얼굴·전신 자리(그림 px): 초상은 얼굴, 소지품 창은 전신을 자른다. 원점(발)은 그림 아래에서 12px 위.
static func portrait_regions(template_id: String) -> Dictionary:
	var t := template(template_id)
	var canvas: Array = t.get("canvas", [160, 240])
	var w := float(canvas[0])
	var foot := float(canvas[1]) - 12.0
	var up := 0.0
	var head_len := 26.0
	for b: Dictionary in t.get("bones", []):
		if str(b["id"]) in ["hips", "neck", "head"]:
			up += absf(float(b["y"]))
		if str(b["id"]) == "head":
			head_len = float(b["len"])
	var r := float(t.get("proportions", {}).get("head_r", 12.0))
	var head_c := Vector2(w * 0.5 + 2.0, foot - up - r)
	var top := foot - up - head_len - 8.0
	return {"face": Rect2(head_c - Vector2(r * 2.6, r * 2.4), Vector2(r * 5.2, r * 5.2)),
		"body": Rect2(Vector2(w * 0.5 - (foot - top) * 0.33, top), Vector2((foot - top) * 0.66, foot - top + 8.0))}


static func species_look(species_id: String) -> Dictionary:
	var sid := species_id
	if not RulesDB.has_entry("cutout_look", sid):
		var lin := RulesDB.get_entry("species", sid)
		sid = str(lin.get("parent", "human"))  # 혈통은 부모 종족 모습
	var e := RulesDB.get_entry("cutout_look", sid)
	return e if not e.is_empty() else RulesDB.get_entry("cutout_look", "human")


## 아이템 → 모양. 무기 종류(바탕 아이템 look_<바탕>)가 부품 틀(shape)·동작(motion)·기본 외형을 정하고,
## 아이템마다의 모양·재질·색은 디자인(gear_design.gd — data/rules/gear_designs.json)이 정한다(동작·틀은 종류 그대로). 없으면 {}.
const GearForm := preload("res://scripts/rules/gear_form.gd")
const GearDesign := preload("res://scripts/rules/gear_design.gd")
const LOOK_LOCKED := ["id", "shape", "motion", "material"]


static func item_look(item_id: String) -> Dictionary:
	if item_id == "":
		return {}
	var e := RulesDB.get_entry("cutout_look", "look_" + Equipment.base_of(item_id))
	var ent: Dictionary = Equipment.entry(item_id)
	var own := RulesDB.get_entry("cutout_look", "look_" + item_id) if item_id != Equipment.base_of(item_id) else {}
	if not e.has("shape"):  # 바탕 모양이 없다(형태만 적은 item_looks 항목이거나 아무것도 없음)
		own = e
		e = GearForm.synth_base(ent)  # 머리·손·발·망토 마법 장비: 이름 낱말로 바탕 모양(투구·두건·모자·건틀릿·각반…)
		if e.is_empty():
			return {}
	var out := e.duplicate()
	for k: String in own:
		if k not in LOOK_LOCKED and k != "form":
			out[k] = own[k]
	out["item"] = item_id
	# form = 초상·소리가 묻는 등급·주제·바탕 이름, design = 인형·아이콘이 그리는 부품
	out["design"] = GearDesign.of(item_id, Equipment.base_of(item_id), ent, out)  # 모양·재질·색(gear_designs.json)
	var d: Dictionary = out["design"]
	var slot := str(ent.get("slot", "armor" if out.has("cover") else ""))
	out["form"] = GearForm.form_for(item_id, out, ent)
	(out["form"] as Dictionary).merge(GearDesign.portrait_form(slot, d))
	if slot == "head" and d.has("base"):
		out["shape"] = str(GearDesign.HEAD_SHAPE.get(str(d["base"]), "helmet"))
	var dc: Dictionary = d.get("c", {})
	var ck := "blade" if slot in ["weapon", "shield", ""] else "main"
	if dc.has(ck):
		out["color"] = "#" + GearDesign.color(str(dc[ck])).to_html(false)
	elif not out.has("color"):
		out["color"] = material_color(str(e.get("material", "mat_steel")))
	if out.has("cover"):
		out["pattern"] = str(d.get("pat", ""))
	var rar := str(ent.get("rarity", "common"))
	out["rarity"] = rar  # 등급 — 색 바꾸기(테두리 빛)
	var props: Array = Equipment.entry(Equipment.base_of(item_id)).get("properties", [])
	out["two_handed"] = "two_handed" in props  # 인형: 두 손으로 쥔다(활·석궁은 제 동작)
	out["versatile"] = "versatile" in props  # 보조 손이 비면 두 손으로
	return out


static func material_color(mat_id: String) -> String:
	return str(RulesDB.get_entry("cutout_look", mat_id).get("color", "#808080"))


## 생물의 모습 한 벌. key는 같은 모습이면 같다(그림 다시 만들기 판단용).
static func look(c: Node) -> Dictionary:
	if c.has_meta("look_of") and is_instance_valid(c.get_meta("look_of")):
		return look(c.get_meta("look_of"))  # 거울 속의 나(story_spawns.gd)
	if c.has_meta("monster"):
		return monster_look(c)
	if c.has_meta("beast_form"):  # 변신 중(야생 형상·새 모습): 그 짐승의 인형
		return monster_look(c)
	return look_with(c, c.equipment)


## 장비 칸 묶음 eq를 걸쳤을 때의 모습(실제 장비는 그대로 — 장착 전후 견주기). hand_set = 보여 줄 무기 묶음(melee·ranged), 비면 지금 든 것
static func look_with(c: Node, eq: Dictionary, hand_set := "") -> Dictionary:
	var app := appearance_of(c)
	var sp := species_look(str(app.get("species", c.species_id)))
	var set_name: String = hand_set if hand_set != "" else (str(c.active_set) if str(c.active_set) != "" else "melee")
	var main := str(eq.get(set_name + "_main", ""))
	var off := str(eq.get(set_name + "_off", ""))
	if main == "":
		main = str(c.weapon("main"))
	if off == "" and set_name == "melee" and bool(c.get_meta("shield", false)):
		off = "shield"
	var tunic: String = TUNICS[absi(hash(str(c.class_id))) % TUNICS.size()]
	var out := {
		"template": str(sp.get("template", "medium")),
		"skin": str(sp.get("skin", "#c99a7a")),
		"hair": str(sp.get("hair", "#4a3222")),
		"extras": Array(sp.get("extras", [])).duplicate(),
		"tunic": tunic,
		"armor": item_look(str(eq.get("armor", ""))),
		"helmet": str(eq.get("head", "")) != "",
		"cloak": str(eq.get("cloak", "")) != "",
		"gloves": str(eq.get("hands", "")) != "",
		"boots": str(eq.get("feet", "")) != "",
		# 착용 아이템 모양(간이 3D 인형이 관절에 붙인다 — 머리·망토·손·발)
		"head_look": item_look(str(eq.get("head", ""))),
		"cloak_look": item_look(str(eq.get("cloak", ""))),
		"hands_look": item_look(str(eq.get("hands", ""))),
		"feet_look": item_look(str(eq.get("feet", ""))),
		"amulet_look": GearDesign.amulet_look(str(eq.get("amulet", ""))),
		"weapon": item_look(main),
		"offhand": item_look(off),
		"set": set_name,
	}
	apply_outfit(out, str(c.class_id))  # 클래스 기본 복장(2026-12-18)
	Appearance.apply_to_look(out, app)  # 생성 화면에서 고른 외형(머리 모양·색·눈·수염·체형)
	out["key"] = JSON.stringify(out)
	return out


## 클래스 기본 복장(2026-12-18 사용자 — 색만 다른 윗옷 대신 클래스 컨셉 옷, 클래스 데이터 outfit): 장비가 없는 칸(머리·망토·손·발)을
## 그 모양으로 채우고, 갑옷이 없으면 로브(robe)·맨 윗몸(bare_chest), 덧옷 부품은 모습 outfit → scenes/battle/doll_outfit.gd. 장비를 입으면 장비가 이긴다.
static func apply_outfit(out: Dictionary, class_id: String) -> void:
	var o: Dictionary = RulesDB.get_entry("class", class_id).get("outfit", {})
	if o.is_empty():
		return
	if o.has("tunic"):
		out["tunic"] = str(o["tunic"])
	out["outfit"] = {"parts": Array(o.get("parts", [])).duplicate(), "accent": str(o.get("accent", "#c9a24a"))}
	for pair: Array in [["head", "head_look"], ["cloak", "cloak_look"], ["hands", "hands_look"], ["feet", "feet_look"]]:
		if o.has(pair[0]) and (out.get(pair[1], {}) as Dictionary).is_empty() and not bool(out.get({"head": "helmet", "cloak": "cloak", "hands": "gloves", "feet": "boots"}[pair[0]], false)):
			out[pair[1]] = (o[pair[0]] as Dictionary).duplicate(true)
	if (out.get("armor", {}) as Dictionary).is_empty():
		if bool(o.get("robe", false)):  # 긴 로브: 천 계열 로브 짜임(doll_armor.robe — 넓은 소매·허리 천·앞 자락)
			out["armor"] = {"cover": ["torso", "upper_arm", "forearm"], "color": str(out["tunic"]), "material": "mat_cloth", "clothes": true,
				"form": {"family": "robe", "rank": 1, "base": "padded_armor"}}
		elif bool(o.get("bare_chest", false)):  # 맨 윗몸 + 짧은 털 자락 + 허리띠
			out["armor"] = {"cover": ["skirt"], "color": str(o.get("skirt_color", "#8a7458")), "material": "mat_cloth", "clothes": true}
			(out["outfit"]["parts"] as Array).append("belt")


## 생물의 외형(spec.appearance — 저장·불러오기는 spec 메타째). 없으면 이름 있는 동료의 외형(people), 그것도 없으면 {}(종족 기본 모습).
static func appearance_of(c: Node) -> Dictionary:
	if c.has_meta("appearance"):
		return c.get_meta("appearance")
	var spec: Variant = c.get_meta("spec", {})
	if spec is Dictionary and (spec as Dictionary).get("appearance") is Dictionary:
		return spec["appearance"]
	return Appearance.person(str(c.name))


## 생성 화면 미리보기용 모습(생물 없이 — 종족·외형·클래스 옷)
static func look_for(species_id: String, app: Dictionary, class_id: String = "", gear: Dictionary = {}) -> Dictionary:
	var sp := species_look(species_id)
	var out := {
		"template": str(sp.get("template", "medium")), "skin": str(sp.get("skin", "#c99a7a")), "hair": str(sp.get("hair", "#4a3222")),
		"extras": Array(sp.get("extras", [])).duplicate(),
		"tunic": TUNICS[absi(hash(class_id)) % TUNICS.size()],
		"armor": item_look(str(gear.get("armor", ""))), "head_look": {}, "cloak_look": item_look(str(gear.get("cloak", ""))),
		"hands_look": {}, "feet_look": item_look(str(gear.get("feet", ""))),
		"weapon": item_look(str(gear.get("weapon", ""))), "offhand": item_look(str(gear.get("offhand", ""))), "set": "melee",
	}
	apply_outfit(out, class_id)
	Appearance.apply_to_look(out, app)
	out["key"] = JSON.stringify(out)
	return out


## 몬스터 인형 모습(데이터 art.doll — 장비 칸이 없어 데이터가 정한다): template·skin·hair·extras·tunic·armor·helmet(색)·cloak·
## weapon(근접)·ranged(원거리 — 원거리 공격 때 바꿔 든다, 메타 doll_set)·offhand, 그대로 넘기는 body_mul·eye_color·eye_doll·horn_color·bare(옷 없음).
const MONSTER_PASS := ["body_mul", "eye_color", "eye_doll", "horn_color", "bare", "body", "shape", "skin2", "skin_kind", "front_legs",
	"wing_color", "wing_span", "hunch", "arms_forward", "snout_len", "tail_k", "face_marks", "anatomy", "loin_color", "mood", "carved", "portrait"]


## 짐승·괴물 인형(beast_rig.gd)으로 그릴 모습인가: body가 아래 다섯 중 하나일 때만(모르는 값은 사람형 — 2026-12-23 버그: 생성한 캐릭터의
## 체형 body_m·body_f를 짐승으로 봤다)
const BEAST_BODIES := ["quad", "spider", "bird", "vortex", "worm", "ooze", "dragon"]


static func is_beast(lk: Dictionary) -> bool:
	return str(lk.get("body", "")) in BEAST_BODIES


const HUMAN_KINDS := ["humanoid", ""]  # 저절로 다른 얼굴을 받는 무리(사람 — 몬스터 데이터 creature_type, 구경거리 사람은 "")


static func m_type(c: Node) -> String:
	var m: Variant = c.get_meta("monster", {})
	return str((m as Dictionary).get("creature_type", "")) if m is Dictionary else ""


## 몬스터 망토 물들이기: 인형은 색을 디자인(design.c)에서 읽는다. 바탕 아이템의 문장은 뗀다(2026-12-28 — 모두 남색에 방패 문장이던 것)
static func _dye(look: Dictionary, color: String) -> void:
	look["color"] = color
	if look.has("design"):
		var ds: Dictionary = (look["design"] as Dictionary).duplicate(true)
		(ds.get_or_add("c", {}) as Dictionary).merge({"main": color, "c2": "#" + Color(color).lightened(0.18).to_html(false)}, true)
		ds["deco"] = "clasp"
		look["design"] = ds


## 그림 데이터: 변신 중이면 그 짐승의 것
static func art_of(c: Node) -> Dictionary:
	return RulesDB.get_entry("monster", str(c.get_meta("beast_form"))).get("art", {}) if c.has_meta("beast_form") else c.get_meta("art", {})


static func monster_look(c: Node) -> Dictionary:
	var d: Dictionary = art_of(c).get("doll", {})
	var ranged := str(c.get_meta("doll_set", "melee")) == "ranged" and str(d.get("ranged", "")) != ""
	var helm := str(d.get("helmet", ""))
	var out := {
		"template": str(d.get("template", "medium")),
		"skin": str(d.get("skin", "#c99a7a")),
		"hair": str(d.get("hair", "#4a3222")),
		"extras": Array(d.get("extras", [])).duplicate(),
		"tunic": str(d.get("tunic", "#4a4038")),
		"armor": item_look(str(d.get("armor", ""))),
		"helmet": helm != "",
		"head_look": {"shape": "helmet", "color": helm} if helm != "" else {},
		"cloak_look": item_look(str(d.get("cloak", ""))),
		"hands_look": {},
		"feet_look": {},
		"weapon": item_look(str(d.get("ranged", "") if ranged else d.get("weapon", ""))),
		"offhand": {} if ranged else item_look(str(d.get("offhand", ""))),
		"set": "ranged" if ranged else "melee",
	}
	if d.has("cloak_color") and not out["cloak_look"].is_empty():
		_dye(out["cloak_look"], str(d["cloak_color"]))
	if d.has("head") and helm == "":  # 모자·두건·관(장비가 아닌 차림)
		out["head_look"] = (d["head"] as Dictionary).duplicate(true)
	if not is_beast(d) and Color(str(out["hair"])).a > 0.01:
		var app := {} if d.has("hair_style") or not HUMAN_KINDS.has(str(m_type(c))) else Appearance.varied(str(c.name) + str(out["tunic"]) + str(out["skin"]))
		if "beard" in out["extras"]:
			app.erase("beard")
			app["body"] = "body_m"
		app.merge(d, true)
		Appearance.apply_to_look(out, app)
	elif d.has("outfit_parts"):
		Appearance.apply_to_look(out, {"outfit_parts": d["outfit_parts"], "accent": d.get("accent", "#c9a24a")})
	for k: String in MONSTER_PASS:
		if d.has(k):
			out[k] = d[k]
	out["key"] = JSON.stringify(out)
	return out
