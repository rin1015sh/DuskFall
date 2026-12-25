extends RefCounted
## 캐릭터 생성·성장(룰북 6단계). 데이터(classes·species·backgrounds·feats·armor·weapons)를 읽어 Creature를 만든다.
## 같은 명세(spec)에 레벨만 바꿔 다시 만들면 레벨업이다(선택은 명세에 누적해 둔다).
##
## spec = {
##   "name": {"ko", "en"}, "species": "elf", "lineage": "elf_high", "size": "medium"(고를 수 있는 종족),
##   "background": "sage", "class": "wizard", "subclass": "evoker", "level": 1~5,
##   "scores": {"str": 8, ...}(포인트 구매 전 값 8~15), "bonus": {"int": 2, "con": 1}(+2/+1 또는 +1/+1/+1),
##   "skills": [클래스 기능], "species_skill": "perception", "expertise": [...], "extra_skills": [숙련 재주 등],
##   <고르는 기능 id>: 고른 것 — 기능 데이터 choice_kind(feat·expertise·option)대로. 예 "fighting_style": "defense", "divine_order": "protector", "scholar": "arcana",
##   "asi": {"4": {"str": 2}}(4레벨 능력치 향상 또는 {"feat": id, <고르는 +1 능력>: 1}), <고르는 재주 id>: [고른 것](숙련·무기의 달인·의식 시전자 등),
##   "cantrips": [...], "spells": [준비 주문 / 주문서],
##   "armor": "chain_mail", "shield": true, "weapons": {"melee": {"main", "off"}, "ranged": {"main"}}
## }

const Brand := preload("res://scripts/rules/brand.gd")
const CreatureScript := preload("res://scripts/rules/creature.gd")
const Levels := preload("res://scripts/rules/levels.gd")
const SpellPrep := preload("res://scripts/rules/spell_prep.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")

const BuilderSpells := preload("res://scripts/rules/builder_spells.gd")
const POINT_COST := {8: 0, 9: 1, 10: 2, 11: 3, 12: 4, 13: 5, 14: 7, 15: 9}
const POINT_BUDGET := 27
const ABILITIES := ["str", "dex", "con", "int", "wis", "cha"]
const SKILL_ABILITY := {
	"acrobatics": "dex", "animal_handling": "wis", "arcana": "int", "athletics": "str", "deception": "cha",
	"history": "int", "insight": "wis", "intimidation": "cha", "investigation": "int", "medicine": "wis",
	"nature": "int", "perception": "wis", "performance": "cha", "persuasion": "cha", "religion": "int",
	"sleight_of_hand": "dex", "stealth": "dex", "survival": "wis"}


## 결과: {"creature": Node 또는 null, "errors": PackedStringArray}
static func build(spec: Dictionary) -> Dictionary:
	var errors := validate(spec)
	if not errors.is_empty():
		return {"creature": null, "errors": errors}
	var c: Node = CreatureScript.new()
	apply(c, spec)
	if fit_armor(c, spec):
		apply(c, spec)  # 추천 빌드 갑옷을 숙련 있는 것으로 바꿨다
	return {"creature": c, "errors": errors}


## 추천 빌드(명세 auto_armor)의 갑옷·방패가 숙련 밖이면(서브클래스·멀티클래스로 바뀜 — 예: 죽음 영역 클레릭의 사슬 갑옷)
## 숙련 있는 갑옷 중 AC가 가장 높은 것(같으면 은신 불리 없는 것)으로 명세를 고친다. 고쳤으면 true. 장비 칸 명세(equipment)는 건드리지 않는다.
static func fit_armor(c: Node, spec: Dictionary) -> bool:
	if not spec.get("auto_armor", false) or spec.has("equipment") or not Equipment.unproficient(c):
		return false
	var training: Array = c.get_meta("armor_training", [])
	var shield: bool = bool(spec.get("shield", false)) and "shield" in training
	var best := ""
	var best_ac := -1
	var best_quiet := false
	for a: Dictionary in RulesDB.entries("armor"):
		var cat := str(a.get("category", ""))
		if cat == "shield" or not cat in training:
			continue
		var ac: int = armor_class(c, str(a["id"]), shield, training)
		var quiet: bool = not bool(a.get("stealth_disadvantage", false))
		if ac > best_ac or (ac == best_ac and quiet and not best_quiet):
			best = str(a["id"])
			best_ac = ac
			best_quiet = quiet
	spec["armor"] = best
	spec["shield"] = shield
	return true


# ======================================================================
# 검증
# ======================================================================

static func validate(spec: Dictionary) -> PackedStringArray:
	var e := PackedStringArray()
	var entries := class_entries(spec)
	var seen := {}
	for ce: Dictionary in entries:
		if ce["cls"].is_empty():
			e.append("모르는 클래스 '%s'" % ce["id"])
			return e
		if seen.has(ce["id"]):
			e.append("같은 클래스를 두 번 적었다(%s)" % ce["id"])
		seen[ce["id"]] = true
		if int(ce["level"]) < 1:
			e.append("%s 레벨은 1 이상" % ce["id"])
	var cls: Dictionary = entries[0]["cls"]
	var lv := total_level(spec)  # 멀티클래스 선행 조건(능력치 13)은 없다(BG3식 — 사용자 결정 2026-11-23)
	if lv < 1 or lv > Levels.level_cap():
		e.append("레벨 범위는 1~%d(data/rules/progression.json)" % Levels.level_cap())
	var sp := RulesDB.get_entry("species", spec.get("species", ""))
	if sp.is_empty():
		e.append("모르는 종족 '%s'" % spec.get("species", ""))
	elif sp.get("lineage_required", false) and str(spec.get("lineage", "")) != "":
		var lin := RulesDB.get_entry("species", spec.get("lineage", ""))
		if lin.is_empty() or lin.get("parent", "") != sp["id"]:
			e.append("%s의 혈통이 아니다: %s" % [sp["id"], spec.get("lineage", "")])
	if RulesDB.get_entry("background", spec.get("background", "")).is_empty():
		e.append("모르는 배경 '%s'" % spec.get("background", ""))
	e.append_array(validate_point_buy(spec.get("scores", {})))
	e.append_array(validate_bonus(spec.get("bonus", {})))
	var skills: Array = spec.get("skills", [])
	var sk: Dictionary = cls["skills"]
	if skills.size() != int(sk["choose"]):
		e.append("클래스 기능을 %d개 골라야 한다" % sk["choose"])
	for s: String in skills:
		if not s in sk["from"]:
			e.append("%s는 %s 기능 목록에 없다" % [s, cls["id"]])
	for ce: Dictionary in entries:
		var sub_lv := 99
		for sc: Dictionary in ce["cls"].get("subclasses", []):
			sub_lv = mini(sub_lv, int(sc.get("level", 3)))
		var picked := str(spec.get("subclass", "")) if ce["primary"] and spec.get("classes", []).is_empty() else str(ce["entry"].get("subclass", ""))
		if int(ce["level"]) >= sub_lv and picked == "":
			e.append("%s %d레벨부터 하위 클래스를 골라야 한다" % [ce["id"], sub_lv] if not ce["primary"] or not spec.get("classes", []).is_empty() else "%d레벨부터 하위 클래스를 골라야 한다" % sub_lv)
		e.append_array(BuilderSpells.validate_spells(ce["cls"], spec if ce["primary"] else ce["entry"], int(ce["level"])))
	e.append_array(BuilderSpells.validate_feat_spells(spec))
	e.append_array(validate_feats(spec, entries))
	e.append_array(BuilderSpells.validate_sub_spells(spec, entries))
	return e


## 재주 선택(능력치 향상 칸 asi {"feat": id, <능력>: n}): 일반 재주만, 같은 재주 두 번 X(능력치 향상 제외),
## 고르는 +1은 ability_increase.choose 안에서 total만큼, 고정 +1 재주는 능력을 적지 않는다, requires(갑옷 숙련) 확인.
static func validate_feats(spec: Dictionary, entries: Array) -> PackedStringArray:
	var e := PackedStringArray()
	var picks: Array = []
	for ce: Dictionary in entries:
		var asi_src: Dictionary = spec.get("asi", {}) if ce["primary"] else ce["entry"].get("asi", {})
		for k: String in asi_src:
			if asi_src[k] is Dictionary and asi_src[k].has("feat"):
				picks.append(asi_src[k])
	var armor: Array = entries[0]["cls"].get("armor_training", []).duplicate()
	for ce: Dictionary in entries.slice(1):
		armor.append_array(ce["cls"].get("multiclass", {}).get("armor_training", []))
	for p: Dictionary in picks:
		armor.append_array(RulesDB.get_entry("feat", str(p["feat"])).get("grants", {}).get("armor_training", []))
	var seen := {}
	for p: Dictionary in picks:
		var fid := str(p["feat"])
		var ft := RulesDB.get_entry("feat", fid)
		if ft.is_empty():
			e.append("모르는 재주 '%s'" % fid)
			continue
		if str(ft.get("category", "")) != "general":
			e.append("%s는 능력치 향상 칸에서 고를 수 없다" % fid)
		if seen.has(fid) and fid != "ability_score_improvement":
			e.append("재주 %s는 한 번만" % fid)
		seen[fid] = true
		var req := str(ft.get("requires", {}).get("armor_training", ""))
		if req != "" and not req in armor:
			e.append("%s: %s 갑옷 숙련이 필요하다" % [fid, req])
		var inc: Dictionary = ft.get("ability_increase", {})
		var total := 0
		for a: String in p:
			if a in ABILITIES:
				total += int(p[a])
				if inc.has("choose") and not a in inc["choose"]:
					e.append("%s: %s는 올릴 수 없다" % [fid, a])
		if inc.has("choose") and total != int(inc.get("total", 1)):
			e.append("%s: 능력치를 %d 올려야 한다" % [fid, int(inc.get("total", 1))])
		elif not inc.has("choose") and not inc.has("total") and total != 0:
			e.append("%s는 고르는 능력치 상승이 없다" % fid)
	return e


## 클래스 레벨에 따라 더 열리는 주문 목록(spellcasting.extra_lists {"level", "lists"} — 바드 마법의 비밀 10레벨).
static func extra_lists(cls: Dictionary, lv: int) -> Array:
	var x: Dictionary = cls.get("spellcasting", {}).get("extra_lists", {})
	if x.is_empty() or lv < int(x.get("level", 99)):
		return []
	return (x.get("lists", []) as Array).duplicate()


## 포인트 구매 27점: 능력치마다 8~15, 비용 합계 ≤ 27(룰북 6단계).
static func validate_point_buy(scores: Dictionary) -> PackedStringArray:
	var e := PackedStringArray()
	var total := 0
	for a: String in ABILITIES:
		var v := int(scores.get(a, 8))
		if not POINT_COST.has(v):
			e.append("%s %d: 포인트 구매는 8~15" % [a, v])
		else:
			total += POINT_COST[v]
	if total > POINT_BUDGET:
		e.append("포인트 %d점 사용(최대 27)" % total)
	return e


static func point_cost(scores: Dictionary) -> int:
	var total := 0
	for a: String in ABILITIES:
		total += POINT_COST.get(int(scores.get(a, 8)), 99)
	return total


## 능력치 보너스: 아무 능력치에나 +2/+1 또는 +1/+1/+1(룰북 6단계 결정 1).
static func validate_bonus(bonus: Dictionary) -> PackedStringArray:
	var vals: Array = bonus.values().map(func(v: Variant) -> int: return int(v))
	vals.sort()
	if vals == [1, 2] or vals == [1, 1, 1]:
		return PackedStringArray()
	return PackedStringArray(["능력치 보너스는 +2/+1 또는 +1/+1/+1"])


# ======================================================================
# 적용
# ======================================================================

## 명세의 혈통(서브종족). 고르지 않았으면 그 종족의 첫 혈통(BG3 — 서브종족은 늘 하나 골라져 있다).
static func lineage_of(spec: Dictionary) -> String:
	var lid := str(spec.get("lineage", ""))
	if lid != "":
		return lid
	var sp := RulesDB.get_entry("species", spec.get("species", ""))
	if not sp.get("lineage_required", false):
		return ""
	if str(sp.get("default_lineage", "")) != "":
		return str(sp["default_lineage"])
	for l: Dictionary in RulesDB.entries("species"):
		if str(l.get("parent", "")) == str(sp.get("id", "")):
			return str(l["id"])
	return ""


static func apply(c: Node, spec: Dictionary) -> void:
	var entries := class_entries(spec)  # 멀티클래스: 첫 클래스가 주 클래스(내성·기능 숙련·전체 훈련)
	var cls: Dictionary = entries[0]["cls"]
	var sp := RulesDB.get_entry("species", spec["species"])
	var lin := RulesDB.get_entry("species", lineage_of(spec))
	var bg := RulesDB.get_entry("background", spec["background"])
	var lv := total_level(spec)
	var sub: Dictionary = entries[0]["sub"]
	c.display_name = spec.get("name", {"ko": cls["name"]["ko"], "en": cls["name"]["en"]})
	c.team = spec.get("team", "party")
	c.is_player_character = true
	c.level = lv
	c.class_id = cls["id"]
	c.subclass_id = sub.get("id", "")
	c.class_levels = {}
	c.subclass_ids = {}
	c.feature_class = {}
	for e: Dictionary in entries:
		c.class_levels[e["id"]] = int(e["level"])
		c.subclass_ids[e["id"]] = e["sub"].get("id", "")
	c.species_id = sp["id"]
	c.lineage_id = lin.get("id", "")
	c.background_id = bg["id"]
	c.proficiency_bonus = Levels.proficiency_bonus(lv)
	# 능력치: 포인트 구매 + 보너스 + 4레벨 능력치 향상(최대 20)
	var ab := {}
	for a: String in ABILITIES:
		ab[a] = int(spec.get("scores", {}).get(a, 8)) + int(spec.get("bonus", {}).get(a, 0))
	var feats: Array = []  # 출신 재주 없음(BG3식 — 배경·인간이 재주를 주지 않는다, 2026-11-23)
	for e: Dictionary in entries:
		var asi_src: Dictionary = spec.get("asi", {}) if e["primary"] else e["entry"].get("asi", {})  # 능력치 향상은 클래스 레벨로
		for asi_lv: int in e["cls"].get("asi_levels", []):
			if int(e["level"]) >= asi_lv:
				var pick: Dictionary = asi_src.get(str(asi_lv), {})
				var cap := 20
				if pick.has("feat"):
					feats.append(pick["feat"])
					cap = int(RulesDB.get_entry("feat", str(pick["feat"])).get("ability_increase", {}).get("max", 20))
				for a: String in pick.keys():
					if a in ABILITIES:
						ab[a] = mini(int(ab[a]) + int(pick[a]), maxi(cap, int(ab[a])))
	# 장비(equipment.gd): 착용 능력치 최소값(오우거 힘의 건틀릿 등)
	var slots := Equipment.from_spec(spec, cls)
	var mins := Equipment.ability_mins(slots)
	for a: String in mins:
		ab[a] = maxi(int(ab[a]), int(mins[a]))
	Equipment.add_ability_bonus(slots, ab, str(spec.get("species", "")))  # 장비 능력치 +N(BG3)
	c.abilities = ab
	# 크기·속도·감각
	c.size = spec.get("size", sp.get("size", "medium"))
	c.speed_tiles = int(lin.get("speed_tiles", sp.get("speed_tiles", 6)))
	c.darkvision_tiles = int(lin.get("darkvision_tiles", sp.get("darkvision_tiles", 0)))
	c.senses = ["darkvision"] if c.darkvision_tiles > 0 else []
	c.weight_kg = 35.0 if c.size == "small" else 75.0
	c.damage_resistances = sp.get("resistances", []) + lin.get("resistances", [])
	c.save_advantage_vs = sp.get("save_advantage_vs", []) + lin.get("save_advantage_vs", [])  # 혈통도(굳센심장·회색 드워프)
	c.save_advantage_abilities = sp.get("save_advantage_abilities", []).duplicate()
	c.condition_immunities = sp.get("condition_immunities", []) + lin.get("condition_immunities", [])
	# 기능·재주(먼저 모아야 전문화·숙련 부여를 기능 계산에 쓸 수 있다)
	c.features = []
	c.feature_data = {}
	c.feature_hooks = {}
	c.set_meta("special_attacks", [])
	c.set_meta("picked_spells", [])
	c.caps = []
	for e: Dictionary in entries:
		for f: Dictionary in e["cls"]["features"] + e["sub"].get("features", []):
			if int(f.get("level", 1)) <= int(e["level"]):
				if not c.feature_class.has(f["id"]):
					c.feature_class[f["id"]] = e["id"]  # 기능 → 클래스(기능 스크립트는 그 클래스 레벨로 — creature.feature_level)
				elif c.feature_data.has(f["id"]) and f.has("choices"):
					# 여러 클래스가 같은 고르기 기능(전투 방식 — 전사·팔라딘·레인저): 선택지를 합치고 덮어쓰지 않는다(2026-12-05).
					# 두 번째 클래스의 선택은 명세 classes[i]의 같은 키(BG3: 클래스마다 하나씩).
					var merged: Dictionary = c.feature_data[f["id"]].duplicate(true)
					for ch: Variant in f.get("choices", []):
						if not ch in merged.get("choices", []):
							merged["choices"].append(ch)
					var cg: Dictionary = merged.get("choice_grants", {})
					for k: String in f.get("choice_grants", {}):
						if not cg.has(k):
							cg[k] = f["choice_grants"][k]
					merged["choice_grants"] = cg
					c.feature_data[f["id"]] = merged
					continue
				_add_feature(c, f)
	for f: Dictionary in sp.get("features", []) + lin.get("features", []):
		_add_feature(c, f)
	var brand_res: Array = Brand.add_to(c, spec, _add_feature)  # 낙인의 힘(명세 brand)
	# 고르는 기능(choice_kind): 명세 키 = 기능 id. feat = 재주, expertise = 전문화, option = choice_grants 효과
	var expertise: Array = spec.get("expertise", []).duplicate()
	var extra_skill: Array = []
	var grants: Array = []  # [출처 기능 id, grants]
	for fid: String in c.feature_data:
		var f: Dictionary = c.feature_data[fid]
		if f.has("grants"):
			grants.append([fid, f["grants"]])
		var kind := str(f.get("choice_kind", ""))
		if kind == "option" and spec.get(fid) is Array:
			var on := _by_level(f.get("count_by_level", {}), c.feature_level(fid), int(f.get("count", 1)))  # 레벨마다 늘어나는 선택(4원소 수련)
			for pick: Variant in (spec[fid] as Array).slice(0, on):
				if c.feature_level(fid) < int(f.get("choice_min_level", {}).get(str(pick), 0)):
					continue  # 선행 레벨이 안 된 선택지(워락 영창)
				if f.get("choice_grants", {}).has(str(pick)):
					grants.append([fid, f["choice_grants"][str(pick)]])  # 여러 개 고르기(소서러 변형 마법 2)
			continue
		if kind == "expertise" and spec.get(fid) is Array:
			for pick: Variant in (spec[fid] as Array).slice(0, int(f.get("count", 1))):
				if str(pick) in f.get("choices", []) or f.get("choices", []).is_empty():
					expertise.append(str(pick))  # 여러 개 고르기(로그 6레벨 전문화 2)
					if f.get("also_proficiency", false):
						extra_skill.append(str(pick))  # 숙련 + 전문화(지식의 축복)
			continue
		if kind == "skill" and spec.get(fid) is Array:
			for pick: Variant in (spec[fid] as Array).slice(0, int(f.get("count", 1))):
				if str(pick) in f.get("choices", []):
					extra_skill.append(str(pick))  # 여러 개 고르기(전승학파 추가 숙련 3)
			continue
		if kind == "spell" and spec.get(fid) is Array:
			continue  # 고른 주문(마법의 발견): 아래 주문 단계에서 항상 준비로
		if kind == "special_attack" and spec.get(fid) is Array:
			# 기법·비전 사격(배틀 마스터·아케인 아처·무예 숙련): 레벨표 count_by_level만큼 배운다(무기 액션 group 항목)
			var n := _by_level(f.get("count_by_level", {}), c.feature_level(fid), int(f.get("count", 1)))
			var learned: Array = c.get_meta("special_attacks", []).duplicate()
			for pick: Variant in (spec[fid] as Array).slice(0, n):
				var wa := RulesDB.get_entry("weapon_action", str(pick))
				if not wa.is_empty() and str(wa.get("group", "")) == str(f.get("group", "")) and not str(pick) in learned:
					learned.append(str(pick))
					c.caps.append_array(wa.get("caps", []))  # 반격·정밀 공격
			c.set_meta("special_attacks", learned)
			continue
		var chosen := str(spec.get(str(f.get("choice_from", fid)), ""))  # choice_from: 다른 기능의 선택을 따른다(자연의 결계 = 대지 종류)
		if kind in ["option", "feat"]:
			# 다른 클래스(명세 classes[i])가 같은 기능으로 고른 것도 — 전투 방식 둘(전사 + 팔라딘)
			for e: Dictionary in entries:
				var more := str(e["entry"].get(str(f.get("choice_from", fid)), ""))
				if e["primary"] or more == "" or more == chosen or not more in f.get("choices", []):
					continue
				if kind == "feat" and not more in feats:
					feats.append(more)
				elif kind == "option" and f.get("choice_grants", {}).has(more):
					grants.append([fid, f["choice_grants"][more]])
		if kind == "" or chosen == "" or not chosen in f.get("choices", []):
			continue
		match kind:
			"feat":
				feats.append(chosen)
			"expertise":
				expertise.append(chosen)
			"skill":
				extra_skill.append(chosen)  # 기능 숙련 하나 더(바바리안 원시 지식)
			"spell_pick":
				var pk: Array = c.get_meta("picked_spells", []).duplicate()
				pk.append(chosen)  # 고르는 주문 하나(비전 궁수 소마법) — 재주 주문처럼 시전 능력 없으면 지능·지혜·매력 중 높은 것
				c.set_meta("picked_spells", pk)
			"option":
				if f.get("choice_grants", {}).has(chosen):
					grants.append([fid, f["choice_grants"][chosen]])
	var feat_weapons: Array = []
	var feat_spells: Array = []
	for fid: String in feats:
		var ft := RulesDB.get_entry("feat", fid)
		c.features.append(fid)
		c.caps.append_array(ft.get("tags", []))
		if ft.has("grants"):
			grants.append([fid, ft["grants"]])  # 재주도 기능과 같은 부여 장치(훈련·내성·HP·태그·능력치 등)
		if (ft.has("hook") and ft.has("script")) or ft.has("toggle") or ft.has("kind"):
			_add_feature(c, ft)  # 켜고 끄는·반응 재주는 기능과 같은 장치(상시 설정·반응 목록)
		# 고르는 재주(choose): 명세 키 = 재주 id, 값 = 고른 목록
		var ch: Dictionary = ft.get("choose", {})
		var picks: Array = (spec.get(fid, []) as Array).slice(0, int(ch.get("count", 0))) if spec.get(fid) is Array else []
		match str(ch.get("kind", "")):
			"skills":
				extra_skill.append_array(picks)
			"weapons":
				feat_weapons.append_array(picks)
			"spells":
				for sid: Variant in picks:
					if str(sid) in ch.get("from", []):
						feat_spells.append(str(sid))
			"special_attacks":
				var learned: Array = c.get_meta("special_attacks", []).duplicate()
				for pick: Variant in picks:
					var wa := RulesDB.get_entry("weapon_action", str(pick))
					if not wa.is_empty() and str(wa.get("group", "")) == str(ch.get("group", "")) and not str(pick) in learned:
						learned.append(str(pick))
						c.caps.append_array(wa.get("caps", []))
				c.set_meta("special_attacks", learned)
	for row: Array in Equipment.active_effects(slots):
		if row[1].has("grants"):
			grants.append(["item:" + str(row[0]), row[1]["grants"]])  # 장비도 같은 부여 장치(저항·암시야·기술·주문 등)
	var uniq_f: Array = []
	for f: String in c.features:
		if not f in uniq_f:
			uniq_f.append(f)
	c.features = uniq_f
	# 기능이 주는 것(grants): 공격 횟수·치명타 범위·훈련·소마법 수·태그·유리
	var wt: Array = cls["weapon_training"].duplicate()
	var armor_training: Array = cls["armor_training"].duplicate()
	for e: Dictionary in entries.slice(1):
		wt.append_array(e["cls"].get("multiclass", {}).get("weapon_training", []))  # 멀티클래스로 들어온 클래스는 일부 숙련만(SRD)
		armor_training.append_array(e["cls"].get("multiclass", {}).get("armor_training", []))
	var extra_cantrips := 0
	var hp_per_level := 0
	var at_will: Array = []
	var grant_spells: Array = []
	var innate_grants: Array = []
	var skill_bonus_ability := {}
	var hit_bonus: Array = []
	var type_bonus: Array = []
	var extra_saves: Array = []
	var init_bonus := 0
	c.remove_meta("elemental_adept")
	c.remove_meta("ignore_resistance")
	c.remove_meta("scribe_discount")
	c.remove_meta("bonus_action_spells")
	c.remove_meta("condition_immunity_from")
	wt.append_array(feat_weapons)  # 무기의 달인: 고른 무기 4종
	for g: Array in grants:
		var gr: Dictionary = g[1]
		c.attacks_per_action = maxi(c.attacks_per_action, int(gr.get("attacks_per_action", 1)))
		c.crit_threshold = mini(c.crit_threshold, int(gr.get("crit_threshold", 20)))
		wt.append_array(gr.get("weapon_training", []))
		armor_training.append_array(gr.get("armor_training", []))
		extra_cantrips += int(gr.get("extra_cantrips", 0))
		hp_per_level += int(gr.get("hp_per_level", 0))
		at_will.append_array(gr.get("at_will", []))  # 슬롯 없이 마음대로 쓰는 주문(워락 영창)
		innate_grants.append_array(gr.get("innate_spells", []))  # 긴 휴식마다 슬롯 없이 1회(워락 영창·깊어진 계약 — BG3)
		for k: String in gr.get("always_prepared", {}):
			if c.feature_level(str(g[0])) >= int(k):
				grant_spells.append_array(gr["always_prepared"][k])  # 선택에 따른 항상 준비(땅의 회합 주문)
		for sk: String in gr.get("skill_bonus_ability", {}):
			skill_bonus_ability[sk] = str(gr["skill_bonus_ability"][sk])  # 원초의 질서 마법사: 비전·자연 + 지혜
		if int(gr.get("darkvision_tiles", 0)) > c.darkvision_tiles:
			c.darkvision_tiles = int(gr["darkvision_tiles"])  # 악마의 시야
			if not c.senses.has("darkvision"):
				c.senses.append("darkvision")
		if gr.has("darkvision_upgrade") and c.darkvision_tiles > int(gr.get("darkvision_tiles", 0)):
			c.darkvision_tiles = maxi(c.darkvision_tiles, int(gr["darkvision_upgrade"]))  # 이미 어둠을 보는 이는 더 멀리(뿔 투구)
		c.caps.append_array(gr.get("caps", []))
		c.save_advantage_vs.append_array(gr.get("save_advantage_vs", []))  # 장비·기능: 이 상태를 거는 효과의 내성 유리
		for r: String in gr.get("resistances", []):
			if not r in c.damage_resistances:
				c.damage_resistances.append(r)  # 자연의 결계·악마의 회복력
		for ci: String in gr.get("condition_immunities", []):
			if not ci in c.condition_immunities:
				c.condition_immunities.append(ci)
		type_bonus.append_array(gr.get("spell_damage_types", []))
		extra_saves.append_array(gr.get("save_proficiencies", []))  # 수련된 생존자(전부)·미끄러운 정신(지혜·매력)  # 원소 친화: 그 종류 주문 피해 + 주문 능력
		if gr.has("weapon_hit_bonus"):
			var hb: Dictionary = gr["weapon_hit_bonus"].duplicate(true)
			hb["feature"] = str(g[0])
			hit_bonus.append(hb)  # 신성한 일격·원초적 일격: 턴당 1회 무기 명중 추가 피해(resolver._hit_riders)
		for adv: Dictionary in gr.get("advantage", []):
			c.extra_modifiers.append({"effect": adv.duplicate(true), "source": g[0], "builder": true})
		extra_skill.append_array(gr.get("skills", []))  # 배우: 기만·공연
		expertise.append_array(gr.get("expertise", []))
		init_bonus += int(gr.get("initiative_bonus", 0))  # 경계 +5
		if str(gr.get("initiative_bonus_from", "")) == "proficiency_bonus":
			init_bonus += c.proficiency_bonus  # 대담함(스워시버클러형): 레벨에 따라 오르는 이니셔티브
		if gr.has("special_attacks"):
			var sl: Array = c.get_meta("special_attacks", []).duplicate()
			for sa: String in gr["special_attacks"]:
				if c.feature_level(str(g[0])) >= int(gr.get("special_attacks_level", 0)) and not sa in sl:
					sl.append(sa)  # 정해진 특수 공격(지저분한 수법)
			c.set_meta("special_attacks", sl)
		c.speed_tiles += int(gr.get("speed_tiles", 0))  # 날랜 발 +2칸
		if gr.has("condition_immunity_from"):
			c.set_meta("condition_immunity_from", gr["condition_immunity_from"])
		if gr.has("damage_immunities"):
			for di: String in gr["damage_immunities"]:
				if not di in c.damage_immunities:
					c.damage_immunities.append(di)
		if gr.has("bonus_action_spells"):
			var ba: Array = c.get_meta("bonus_action_spells", []).duplicate()
			ba.append_array(gr["bonus_action_spells"])
			c.set_meta("bonus_action_spells", ba)
		if gr.has("scribe_discount"):
			var sd: Array = c.get_meta("scribe_discount", []).duplicate()
			sd.append(str(gr["scribe_discount"]))
			c.set_meta("scribe_discount", sd)  # 학파 주문 옮겨 적기 절반
		if gr.has("ignore_resistance"):
			var ir: Array = c.get_meta("ignore_resistance", []).duplicate()
			ir.append_array(gr["ignore_resistance"])
			c.set_meta("ignore_resistance", ir)  # 피할 수 없는 파괴(죽음 영역): 사령 저항 무시
		if gr.has("elemental_adept"):
			var ea: Array = c.get_meta("elemental_adept", []).duplicate()
			ea.append(str(gr["elemental_adept"]))
			c.set_meta("elemental_adept", ea)
	# 능력치 상승 부여(ability_increase {능력: n, "max": m} — 원시 투사·몸과 마음: +4, 최대 25)
	for g: Array in grants:
		var inc: Dictionary = g[1].get("ability_increase", {})
		for a: String in inc:
			if a in ABILITIES:
				c.abilities[a] = mini(int(c.abilities[a]) + int(inc[a]), maxi(int(inc.get("max", 20)), int(c.abilities[a])))
	c.initiative_bonus = init_bonus
	# 내성·기능 숙련
	c.save_proficiencies = cls["saves"].duplicate()
	for sv: String in extra_saves:
		if not sv in c.save_proficiencies:
			c.save_proficiencies.append(sv)
	var skills: Array = spec.get("skills", []).duplicate() + bg["skills"]
	if spec.get("species_skill", "") != "":
		skills.append(spec["species_skill"])
	skills.append_array(spec.get("extra_skills", []))
	skills.append_array(extra_skill)
	for e: Dictionary in entries.slice(1):
		skills.append_array(e["entry"].get("skills", []).slice(0, int(e["cls"].get("multiclass", {}).get("skills", {}).get("choose", 0))))
	c.skill_bonuses = {}
	for s: String in skills:
		c.skill_bonuses[s] = c.proficiency_bonus * (2 if s in expertise else 1)  # 전문화는 숙련 기능에만
	for sk: String in skill_bonus_ability:
		c.skill_bonuses[sk] = int(c.skill_bonuses.get(sk, 0)) + maxi(1, c.ability_mod(skill_bonus_ability[sk]))
	for row: Array in Equipment.active_effects(slots):
		for sk: String in row[1].get("skill_bonus", {}):
			c.skill_bonuses[sk] = int(c.skill_bonuses.get(sk, 0)) + int(row[1]["skill_bonus"][sk])  # 장비 기술 +N(BG3)
	# 훈련·숙련
	c.weapon_proficiencies = _weapon_profs(wt)
	# HP: 1레벨 최대, 이후 평균 올림(룰북 6단계) + 건강 수정치, 드워프 +1/레벨
	var con: int = c.ability_mod("con")
	var hp: int = (int(sp.get("hp_per_level", 0)) + int(RulesDB.get_entry("species", lineage_of(spec)).get("hp_per_level", 0))) * lv  # 언덕 드워프(혈통)
	for e: Dictionary in entries:
		var hd: int = e["cls"]["hit_die"]
		var n := int(e["level"])
		if e["primary"]:
			hp += hd + con + (n - 1) * (hd / 2 + 1 + con)  # 캐릭터 1레벨만 최대(SRD 멀티클래스)
		else:
			hp += n * (hd / 2 + 1 + con)
	hp += hp_per_level * lv  # 기능 부여 hp_per_level(용의 회복력: 레벨당 +1)
	c.hp_max = maxi(hp, lv)
	c.hp = c.hp_max
	# 자원
	c.resources = {}
	var res_src: Array = []  # [자원 데이터, 그 클래스 레벨]
	for e: Dictionary in entries:
		for r: Dictionary in e["cls"].get("resources", []):
			if str(r.get("subclass", "")) != "" and str(r["subclass"]) != str(e["sub"].get("id", "")):
				continue  # 하위 클래스 자원(우월 주사위·비전 화살)
			res_src.append([r, int(e["level"])])
	for r: Dictionary in sp.get("resources", []):
		res_src.append([r, lv])
	for fid: String in feats:
		for r: Dictionary in RulesDB.get_entry("feat", fid).get("resources", []):
			res_src.append([r, lv])  # 재주 자원(행운 점수)
	for r: Dictionary in brand_res:
		res_src.append([r, lv])
	for row: Array in res_src:
		var r: Dictionary = row[0]
		var mx := _resource_max(r["max"], int(row[1]), c.proficiency_bonus, c)
		if mx > 0:
			var rc: Variant = r["recharge"]
			if rc is Dictionary:
				rc = _by_level_str(rc, int(row[1]), "long")  # 레벨표(바드: 5레벨부터 짧은 휴식 — 영감의 샘)
			if c.resources.has(r["id"]) and r.get("add", false):
				c.resources[r["id"]]["max"] = int(c.resources[r["id"]]["max"]) + mx  # add: 더한다(무예 숙련 우월 주사위 +1)
				c.resources[r["id"]]["current"] = c.resources[r["id"]]["max"]
				continue
			if c.resources.has(r["id"]) and int(c.resources[r["id"]]["max"]) >= mx:
				continue  # 같은 자원을 두 클래스가 주면 큰 쪽(신성한 권능 등)
			c.resources[r["id"]] = {"current": mx, "max": mx, "recharge": str(rc)}
	# 장비·AC: 칸에서 갑옷·방패·무기 묶음과 착용 효과(마법 보너스·반지·망토 등은 수정치 source "item:<칸>")
	c.set_meta("armor_training", armor_training)
	Equipment.apply_to(c, slots)
	c.ac_base = armor_class(c, str(c.get_meta("armor")), bool(c.get_meta("shield")), armor_training)
	Equipment.sync_conditions(c)  # 숙련 없는 갑옷·무게 상태(BG3식)
	# 갑옷 근력 요구치(SRD 속도 −10피트)는 BG3에 없다(2026-11-30 삭제)
	if c.has_cap("fast_movement") and not _heavy(str(c.get_meta("armor"))):
		c.speed_tiles += 2  # 빠른 이동: 중갑이 아니면 +10피트
	if c.has_cap("unarmored_movement") and str(c.get_meta("armor")) == "" and not bool(c.get_meta("shield")):
		var mv: Dictionary = c.feature_data.get("unarmored_movement", {}).get("bonus_by_level", {})
		c.speed_tiles += _by_level(mv, c.feature_level("unarmored_movement"), 2) if not mv.is_empty() else 2  # 몽크 맨몸 이동: +10~30피트(레벨표)
	# 주문
	BuilderSpells._apply_spells(c, entries, sp, lin, spec, lv, extra_cantrips)
	BuilderSpells._apply_feat_spells(c, feats, spec)
	# 고른 재주 주문(의식 시전자·주문 저격수): 소마법은 그냥, 1레벨 이상은 슬롯 없이(BG3 의식). 시전 능력은 내 시전 능력 — 없으면 지능·지혜·매력 중 높은 것
	var sab: Dictionary = c.get_meta("spell_ability", {})
	for sid: String in feat_spells + c.get_meta("picked_spells", []):
		if int(RulesDB.get_entry("spell", sid).get("level", 0)) == 0:
			if not c.spells.has(sid):
				c.spells.append(sid)
		elif not sid in at_will:
			at_will.append(sid)
		if not sab.has(sid) and c.spellcasting_ability == "":
			var best := "int"
			for a: String in ["wis", "cha"]:
				if c.ability_mod(a) > c.ability_mod(best):
					best = a
			sab[sid] = best
	c.set_meta("spell_ability", sab)
	at_will.append_array(c.get_meta("chosen_at_will", []))
	if c.has_meta("chosen_at_will"):
		c.remove_meta("chosen_at_will")
	c.set_meta("at_will", at_will)
	c.set_meta("weapon_hit_bonus", hit_bonus)
	c.set_meta("spell_type_bonus", type_bonus)
	var aura := {}
	for fid: String in c.feature_data:
		var fa: Dictionary = c.feature_data[fid].get("aura", {})
		if fa.is_empty():
			continue
		if fa.has("range_by_level"):
			aura["range_by_level"] = fa["range_by_level"]
			aura["feature"] = fid
		if fa.has("save_bonus"):
			aura["save_bonus"] = fa["save_bonus"]
		if fa.has("spell_resistance"):
			aura["spell_resistance"] = true  # 수호의 오라
		if fa.has("melee_bonus_types"):
			aura["melee_bonus_types"] = fa["melee_bonus_types"]  # 증오의 오라
		var im: Array = aura.get("immune", [])
		im.append_array(fa.get("immune", []))
		aura["immune"] = im
	if aura.has("feature"):
		c.set_meta("aura", aura)  # 팔라딘 오라(scripts/rules/auras.gd)
	elif c.has_meta("aura"):
		c.remove_meta("aura")
	var sub_spells: Array = grant_spells.duplicate()  # 하위 클래스 주문(무료 시전 free_cast_from subclass — 자연 회복)
	for e: Dictionary in entries:
		for k: String in (e["sub"] as Dictionary).get("always_prepared", {}):
			if int(e["level"]) >= int(k):
				sub_spells.append_array(e["sub"]["always_prepared"][k])
	c.set_meta("subclass_spells", sub_spells)
	for sid: String in at_will + grant_spells + innate_grants:
		if not c.spells.has(sid) and not RulesDB.get_entry("spell", sid).is_empty():
			c.spells.append(sid)
	for sid: String in innate_grants:
		if not RulesDB.get_entry("spell", sid).is_empty():
			c.resources["innate_" + sid] = {"current": 1, "max": 1, "recharge": "long"}
	for g: Dictionary in Equipment.spell_grants(slots):  # 장비가 주는 시전(BG3 — 짧은/긴 휴식마다 N회)
		if not RulesDB.get_entry("spell", str(g["id"])).is_empty():
			if not c.spells.has(str(g["id"])):
				c.spells.append(str(g["id"]))
			var n := int(g.get("uses", 1))
			c.resources["innate_" + str(g["id"])] = {"current": n, "max": n, "recharge": str(g.get("recharge", "long"))}
			for k: String in ["level", "when"]:
				if g.has(k):
					c.resources["innate_" + str(g["id"])][k] = g[k]  # 올려 쓰기 레벨·쓸 수 있는 조건(item_traits.holds)
	Equipment.ItemTraits.add_resources(c, slots)
	# 반응
	c.known_reactions = ["opportunity_attack"]
	for sid: String in c.spells:
		if str(RulesDB.get_entry("spell", sid).get("cast", {}).get("cost", "")) == "reaction":
			c.known_reactions.append(sid)  # 반응 주문(주문 데이터 cast.cost — 반응 처리는 reaction_queue)
	for fid: String in c.feature_data:
		if str(c.feature_data[fid].get("kind", "")) == "reaction":
			c.known_reactions.append(fid)  # 반응 기능(기묘한 회피 등)
	if c.has_cap("riposte"):
		c.known_reactions.append("riposte")  # 반격(기법 — 무기 액션 능력 태그): 반응 설정·기록을 따른다(2026-12-05)
	c.known_reactions.append_array(Equipment.ItemTraits.reactions(c))
	if c.has_cap("cosmic_omen"):
		c.set_meta("omen", "weal" if Dice.die(20) % 2 == 0 else "woe")  # 우주의 징조: 긴 휴식마다 짝수 행운·홀수 불운
	if c.has_cap("portent") and c.resources.has("portent_dice"):
		var pv: Array = []
		for i in int(c.resources["portent_dice"]["max"]):
			pv.append(Dice.die(20))
		c.set_meta("portent_values", pv)  # 예지: 새로 만든 캐릭터는 막 쉰 것처럼 굴려 둔다
	Brand.finish(c)
	c.set_meta("spec", spec.duplicate(true))
	# 새로 만든 캐릭터는 막 쉰 것처럼 준비 교체 창이 열려 있다(spell_prep.gd)
	SpellPrep.open_window(c, "long")
	c.reset_turn()


## 명세를 다시 적용한다(장비 바꾸기·레벨 업): 잃은 HP·쓴 자원·턴 상태·고른 무기 묶음·준비 교체 창은 그대로 둔다.
## 기능·장비가 붙인 수정치는 다시 붙으므로 걷어 낸다(주문·상태가 붙인 것은 남긴다).
static func reapply(c: Node, spec: Dictionary) -> void:
	var lost: int = c.hp_max - c.hp
	var was_down: bool = c.hp <= 0
	var used := {}
	for id: String in c.resources:
		used[id] = int(c.resources[id]["max"]) - int(c.resources[id]["current"])
	var turn: Dictionary = c.turn.duplicate(true)
	var active: String = c.active_set
	var window := [c.prep_swaps, c.prep_base.duplicate()]
	for m in c.extra_modifiers.duplicate():
		if m.get("builder", false):
			c.extra_modifiers.erase(m)  # 생성기가 단 것(기능 grants·장비)만 걷어 낸다
	var keep := {}  # 긴 휴식에 굴려 둔 예지·징조, 셋째 눈 감각은 장비를 갈아입어도 그대로
	for k: String in ["portent_values", "omen"]:
		if c.has_meta(k):
			keep[k] = c.get_meta(k)
	var spent: Dictionary = c.get_meta("spent_innate", {}).duplicate()  # 벗은 장비가 주던 주문 횟수: 다시 껴도 쓴 만큼은 그대로
	for id: String in used:
		if (id.begins_with("innate_") or id.begins_with("gear_") or id.begins_with("wa_g_")) and int(used[id]) > 0:
			spent[id] = [int(used[id]), str(c.resources[id].get("recharge", "long"))]
	var rng := Dice.get_state()
	apply(c, spec)
	Dice.set_state(rng)
	for k: String in keep:
		c.set_meta(k, keep[k])
	if keep.has("portent_values"):  # 레벨이 올라 예지 주사위가 늘면 그만큼만 새로 굴린다
		for i in int(c.resources.get("portent_dice", {}).get("max", 0)) - int(used.get("portent_dice", 0)) - keep["portent_values"].size():
			c.set_meta("portent_values", c.get_meta("portent_values") + [Dice.die(20)])
	for id: String in spent:
		if c.resources.has(id):
			used[id] = int(spent[id][0])
	c.set_meta("spent_innate", spent)
	c.hp_max = maxi(c.hp_max - int(c.get_meta("hp_max_lost", 0)), 1)  # 생명 흡수: 긴 휴식까지
	for sn: String in c.get_meta("temp_senses", []):
		if not c.senses.has(sn):
			c.senses.append(sn)
	if c.has_meta("base_darkvision"):
		c.set_meta("base_darkvision", c.darkvision_tiles)
		c.darkvision_tiles = maxi(c.darkvision_tiles, 24)
		if not c.senses.has("darkvision"):
			c.senses.append("darkvision")
	preload("res://scripts/rules/stacking.gd").reapply(c)  # 원조·암시야·확대 등 걸려 있는 주문
	c.hp = 0 if was_down else maxi(1, c.hp_max - lost)
	for id: String in c.resources:
		if used.has(id):
			c.resources[id]["current"] = maxi(0, int(c.resources[id]["max"]) - int(used[id]))
	c.turn = turn
	c.active_set = active
	c.prep_swaps = window[0]
	c.prep_base = window[1]


static func _add_feature(c: Node, f: Dictionary) -> void:
	if f.get("status", "active") == "deferred":
		c.features.append(f["id"])  # 표시만, 동작은 뒤 단계
		return
	c.feature_data[f["id"]] = f
	c.caps.append_array(f.get("caps", []))
	if f.has("hook") and f.has("script"):
		for h: String in [str(f["hook"])] + Array(f.get("also_hooks", [])):  # also_hooks: 같은 스크립트를 다른 훅에도(어둠의 자의 행운)
			if not c.feature_hooks.has(h):
				c.feature_hooks[h] = []
			c.feature_hooks[h].append(f["script"])


## AC: 갑옷 기본값 + 민첩(상한) + 방패 2 + 방어 재주 1(갑옷을 입었을 때). 갑옷이 없으면 10 + 민첩.
## 맨몸 방어(갑옷 없음)의 10 + 민첩 위 덤: 공식 중 가장 좋은 것 하나(SRD 멀티클래스). 마법 갑옷(13 + 민첩)도 이것과 비교한다(Creature.ac).
static func unarmored_extra(c: Node, shield: bool) -> int:
	var extra := 0
	if c.has_cap("unarmored_defense_con"):
		extra = maxi(extra, c.ability_mod("con"))  # 바바리안 맨몸 방어: 10 + 민첩 + 건강(방패 가능)
	if c.has_cap("unarmored_defense_cha"):
		extra = maxi(extra, c.ability_mod("cha"))  # 용의 회복력(소서러): 갑옷이 없으면 10 + 민첩 + 매력
	if c.has_cap("unarmored_defense_13"):
		extra = maxi(extra, 3)  # 용의 회복력(BG3): 갑옷이 없으면 13 + 민첩(방패 가능)
	if not shield and c.has_cap("unarmored_defense_wis"):
		extra = maxi(extra, c.ability_mod("wis"))  # 몽크 맨몸 방어: 10 + 민첩 + 지혜(방패 없이)
	return extra


static func armor_class(c: Node, armor_id: String, shield: bool, training: Array = []) -> int:
	var dex: int = c.ability_mod("dex")
	var ac := 10 + dex
	# 맨몸 방어 공식은 하나만(SRD 멀티클래스 — 가장 좋은 것)
	var extra := unarmored_extra(c, shield) if armor_id == "" else 0
	ac += extra
	if armor_id != "":
		var a := RulesDB.get_entry("armor", armor_id)
		var cap: Variant = a.get("dex_cap") if not c.has_cap("full_dex_armor") else null  # 이국적 재질(BG3): 민첩을 모두
		# 중갑(상한 0)은 민첩을 더하지도 빼지도 않는다(SRD Heavy Armor)
		if cap != null and str(a.get("category", "")) == "medium" and c.has_cap("medium_armor_master"):
			cap = 3  # 평갑의 달인: 민첩 +3까지
		ac = int(a["ac_base"]) + (dex if cap == null else (0 if int(cap) == 0 else mini(dex, int(cap))))
		if c.has_cap("armor_ac_plus_1"):
			ac += 1  # 방어(전투 방식)
	if shield:
		ac += 2
	return ac


static func _by_level_str(table: Dictionary, lv: int, default: String) -> String:
	var best := default
	var best_lv := 0
	for k: String in table:
		if lv >= int(k) and int(k) >= best_lv:
			best_lv = int(k)
			best = str(table[k])
	return best


static func _heavy(armor_id: String) -> bool:
	return armor_id != "" and str(RulesDB.get_entry("armor", armor_id).get("category", "")) == "heavy"


static func _weapon_profs(training: Array) -> Array:
	var out: Array = []
	for t: String in training:
		if t == "martial_light":
			for wid: String in RulesDB.ids("weapon"):
				var w := RulesDB.get_entry("weapon", wid)
				if str(w["category"]).begins_with("martial") and "light" in w["properties"]:
					out.append(wid)  # 몽크: 가벼운 군용 무기만(SRD)
		elif t == "martial_finesse_or_light":
			for wid: String in RulesDB.ids("weapon"):
				var w := RulesDB.get_entry("weapon", wid)
				if str(w["category"]).begins_with("martial") and ("finesse" in w["properties"] or "light" in w["properties"]):
					out.append(wid)
		else:
			out.append(t)
	return out


## 명세의 클래스 목록(멀티클래스): classes [{class, level, subclass, (다른 클래스는 skills·cantrips·spells·asi)}],
## 없으면 class·level·subclass 하나. 결과 [{id, level, cls, sub, entry, primary}].
static func class_entries(spec: Dictionary) -> Array:
	var raw: Array = spec.get("classes", [])
	if raw.is_empty():
		raw = [{"class": spec.get("class", ""), "level": int(spec.get("level", 1)), "subclass": spec.get("subclass", "")}]
	var out: Array = []
	for i in raw.size():
		var e: Dictionary = raw[i]
		var cls := RulesDB.get_entry("class", str(e.get("class", "")))
		var sub := {}
		for sc: Dictionary in cls.get("subclasses", []):
			if sc["id"] == str(e.get("subclass", "")) and int(e.get("level", 1)) >= int(sc["level"]):
				sub = sc
		out.append({"id": str(e.get("class", "")), "level": int(e.get("level", 1)), "cls": cls, "sub": sub, "entry": e, "primary": i == 0})
	return out


## 캐릭터 레벨 = 클래스 레벨 합.
static func total_level(spec: Dictionary) -> int:
	if spec.get("classes", []).is_empty():
		return int(spec.get("level", 1))
	var n := 0
	for e: Dictionary in spec["classes"]:
		n += int(e.get("level", 1))
	return n


## 레벨표에서 배열 값(하위 클래스 주문 슬롯표)
static func _by_level_arr(table: Dictionary, lv: int) -> Array:
	var best: Array = []
	var best_lv := 0
	for k: String in table:
		if lv >= int(k) and int(k) >= best_lv:
			best_lv = int(k)
			best = table[k]
	return best


static func _by_level(table: Variant, lv: int, default: int) -> int:
	if typeof(table) != TYPE_DICTIONARY:
		return default
	var best := default
	var best_lv := 0
	for k: String in table.keys():
		if lv >= int(k) and int(k) >= best_lv:
			best_lv = int(k)
			best = int(table[k])
	return best


static func _resource_max(mx: Variant, lv: int, pb: int, c: Node = null) -> int:
	if typeof(mx) == TYPE_STRING and mx == "proficiency_bonus":
		return pb
	if typeof(mx) == TYPE_STRING and str(mx).begins_with("ability_mod:") and c != null:
		return maxi(1, c.ability_mod(str(mx).get_slice(":", 1)))  # 능력 수정치(최소 1 — 바드의 격려 = 매력)
	if typeof(mx) == TYPE_DICTIONARY:
		return _by_level(mx, lv, 0)
	return int(mx)


## 기본 명세(동료·시험·생성 화면 시작값): 클래스 데이터의 default_build(추천 빌드)에 클래스·레벨·편을 붙인다.
## 클래스 목록을 코드에 두지 않는다 — 새 클래스는 데이터에 default_build만 있으면 된다(룰북 1단계 '클래스 확장 원칙').
static func default_spec(class_id: String, level: int = 1) -> Dictionary:
	var base := {"level": level, "team": "party"}
	var cls := RulesDB.get_entry("class", class_id)
	if cls.is_empty():
		return base
	base.merge((cls.get("default_build", {}) as Dictionary).duplicate(true))
	base["class"] = class_id
	base["auto_armor"] = true  # 추천 빌드 갑옷은 숙련에 맞춰 바꿔도 된다(fit_armor)
	fill_asi(base)
	return base


## 비어 있는 능력치 향상 레벨을 채운다(추천 빌드의 첫 향상 능력 → 20이 되면 건강 → 민첩·지혜). 레벨 업·추천 빌드가 쓴다.
static func fill_asi(spec: Dictionary) -> void:
	var ab := {}
	for a: String in ABILITIES:
		ab[a] = int(spec.get("scores", {}).get(a, 8)) + int(spec.get("bonus", {}).get(a, 0))
	for e: Dictionary in class_entries(spec):
		var key := "asi"
		var src: Dictionary = spec if e["primary"] else e["entry"]
		if not src.has(key):
			src[key] = {}
		var asi: Dictionary = src[key]
		var db_asi: Dictionary = e["cls"].get("default_build", {}).get("asi", {})
		var first: String = str((db_asi.get("4", {"con": 2}) as Dictionary).keys()[0]) if not db_asi.is_empty() else "con"
		for asi_lv: int in e["cls"].get("asi_levels", []):
			if int(e["level"]) < asi_lv:
				continue
			if asi.has(str(asi_lv)):
				for a: String in (asi[str(asi_lv)] as Dictionary).keys():
					if a in ABILITIES:
						ab[a] = mini(int(ab[a]) + int(asi[str(asi_lv)][a]), 20)
				continue
			var pick := {}
			var left := 2
			for a: String in [first, "con", "dex", "wis"]:
				var add := mini(left, 20 - int(ab[a]))
				if add > 0:
					pick[a] = int(pick.get(a, 0)) + add
					ab[a] = int(ab[a]) + add
					left -= add
				if left == 0:
					break
			asi[str(asi_lv)] = pick
