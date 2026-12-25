extends RefCounted
## 아이템 착용 효과 글(아이템 카드·소지품 툴팁 공용, 2026-12-08): equip 데이터(equipment.gd 머리 주석의 키 전부)를 한 줄씩 사람이 읽는 글로.
## 데이터에 없는 키는 건너뛴다. 화면 글은 한·영 둘 다(UiText.lang).

const UiText := preload("res://scenes/ui/ui_text.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Glossary := preload("res://scenes/ui/glossary.gd")
const ROLL_NAMES := {"ability_check": ["능력 판정", "ability checks"], "save": ["내성", "saving throws"], "attack": ["명중", "attack rolls"],
	"initiative": ["이니셔티브", "initiative"], "death_save": ["죽음 내성", "death saves"]}
const ONLY := {"melee": ["근접", "melee"], "ranged": ["원거리", "ranged"], "unarmed": ["맨손", "unarmed"]}


static func _t(ko: String, en: String) -> String:
	return ko if UiText.lang == "ko" else en


static func _pair(p: Array) -> String:
	return _t(str(p[0]), str(p[1]))


static func _skill(s: String) -> String:
	var names: Dictionary = load("res://scenes/ui/character_creation.gd").SKILL_NAMES  # 기술 이름 단일 출처(무거운 생성 창을 미리 싣지 않게 load)
	return _pair(names[s]) if names.has(s) else s


static func _entry_name(kind: String, id: String) -> String:
	var nm := UiText.name_of(RulesDB.get_entry(kind, id).get("name", {"ko": id, "en": id}))
	return Glossary.mark(kind, id, nm) if kind in ["spell", "condition"] else nm  # 살펴보기 링크(정확히)


static func _list(ids: Array, f: Callable) -> String:
	return ", ".join(ids.map(f))


static func _num(v: Variant) -> String:
	return ("%+d" % int(v)) if (v is int or v is float) else ("+" + str(v))  # "1d4" 같은 주사위


## 아이템 하나의 착용 효과 줄들.
static func lines(item: String) -> Array:
	var eq: Dictionary = Equipment.entry(item).get("equip", {})
	var out: Array = []
	if int(eq.get("ac", 0)) != 0:
		out.append(UiText.t("tip_ac") % int(eq["ac"]) + (" " + UiText.t("tip_no_armor") if eq.get("requires", {}).get("no_armor", false) else ""))
	if int(eq.get("saves", 0)) != 0:
		out.append(UiText.t("tip_saves") % int(eq["saves"]))
	for a: String in eq.get("ability_min", {}):
		out.append(UiText.t("tip_min") % [UiText.ability_name(a), int(eq["ability_min"][a])])
	for a: String in eq.get("ability_bonus", {}):
		out.append("%s %+d" % [UiText.ability_name(a), int(eq["ability_bonus"][a])]
			+ (_t(" (최대 %d)", " (max %d)") % int(eq["ability_cap"][a]) if eq.get("ability_cap", {}).has(a) else ""))
	for s: String in eq.get("skill_bonus", {}):
		out.append("%s %+d" % [_skill(s), int(eq["skill_bonus"][s])])
	for m: Dictionary in eq.get("modifiers", []) + eq.get("advantage", []):
		var ln := _modifier(m) if not m.has("when") else ""  # 조건부는 아래 text 줄이 말한다
		if ln != "":
			out.append(ln)
	for cap: String in eq.get("caps", []):
		out.append(UiText.t("tip_cap") % _entry_name("capability", cap))
	out.append_array(_grants(eq.get("grants", {})))
	for sp: Dictionary in eq.get("spells", []):
		var rest := _t("짧은 휴식", "short rest") if str(sp.get("recharge", "long")) == "short" else _t("긴 휴식", "long rest")
		var nm := _entry_name("spell", str(sp["id"])) + (_t(" %d레벨로", " at level %d") % int(sp["level"]) if sp.has("level") else "")
		out.append(_t("주문: %s (%s마다 %d회)", "Spell: %s (%d per %s)") % ([nm, rest, int(sp.get("uses", 1))]
			if UiText.lang == "ko" else [nm, int(sp.get("uses", 1)), rest])
			+ (_t(" — 가려진 곳에서만", " — only while obscured") if "obscured" in sp.get("when", []) else ""))
	var once := _t(" (턴당 1회)", " (once per turn)") if eq.get("once_per_turn", false) else ""
	for e: Dictionary in (eq.get("on_hit", []) as Array).filter(func(x: Dictionary) -> bool: return not x.has("if")):
		out.append(_t("이 무기로 명중: ", "On hit with this weapon: ") + _hit(e) + once)
	for e: Dictionary in (eq.get("on_weapon_hit", []) as Array).filter(func(x: Dictionary) -> bool: return not x.has("if")):
		out.append(_t("무기 명중: ", "On weapon hit: ") + _hit(e) + once)
	out.append_array(load("res://scenes/ui/gear_text.gd").lines(eq))  # 조건부 효과·장비 행동·무기 성질(2026-12-25)
	out.append_array(load("res://scenes/ui/item_use_text.gd").lines(Equipment.entry(item), load("res://scenes/ui/item_effect_text.gd")))  # 쓰는 아이템 효과(물약·던지기·화살·두루마리)
	return out


static func _modifier(m: Dictionary) -> String:
	if str(m.get("type", "")) == "advantage":
		var what: String = _list(m["skill"], _skill) if m.has("skill") else (
			_list(m["ability"], func(a: String) -> String: return UiText.ability_name(a)) + " " + _pair(ROLL_NAMES.get(str(m.get("roll", "")), ["", ""])) if m.has("ability")
			else _pair(ROLL_NAMES.get(str(m.get("roll", "")), [str(m.get("roll", "")), str(m.get("roll", ""))])))
		if m.get("magic", false):
			what = _t("주문에 대한 내성", "saves against spells")
		elif m.get("spell_attack", false):
			what = _t("주문 명중", "spell attack rolls")
		var dis := str(m.get("value", "advantage")) == "disadvantage"
		if str(m.get("side", "self")) == "against":
			return _t("나를 노린 %s %s", "%s against you have %s") % [what, _t("불리", "disadvantage") if dis else _t("유리", "advantage")]
		return _t("%s %s", "%s %s") % [what, _t("불리", "disadvantage") if dis else _t("유리", "advantage")] if UiText.lang == "ko" \
			else ("%s on %s" % ["Disadvantage" if dis else "Advantage", what])
	var add: Variant = m.get("add", 0)
	match str(m.get("stat", "")):
		"speed_tiles":
			return _t("이동 속도 %s칸", "Movement %s tiles") % _num(add) if str(add) != "base_speed" else _t("이동 속도 2배", "Movement doubled")
		"spell_dc":
			return _t("주문 내성 DC %s", "Spell save DC %s") % _num(add)
		"spell_attack":
			return _t("주문 명중 %s", "Spell attack rolls %s") % _num(add)
		"attack_roll":
			return _t("명중 %s", "Attack rolls %s") % _num(add)
		"weapon_attack":
			return _t("무기 명중 %s", "Weapon attack rolls %s") % _num(add)
		"weapon_attack_and_damage":
			return _t("무기 명중·피해 %s", "Weapon attack and damage %s") % _num(add)
		"saving_throw":
			return _t("내성 %s", "Saving throws %s") % _num(add)
		"saving_throw_flat":
			return (_t("%s 내성 %s", "%s saving throws %s") % [UiText.ability_name(str(m["ability"])), _num(add)]) if m.has("ability") \
				else _t("내성 %s", "Saving throws %s") % _num(add)
		"crit_range":
			return _t("치명타 범위 %d (눈 %d 이상)", "Critical range %d (%d or higher)") % [int(add), 20 - int(add)]
		"save_vs_magic":
			return _t("주문에 대한 내성 %s", "Saves against spells %s") % _num(add)
		"ability_check_flat":
			return _t("%s 능력 판정 %s", "%s ability checks %s") % [UiText.ability_name(str(m.get("ability", ""))), _num(add)]
		"ac":
			return _t("AC %s", "AC %s") % _num(add) if m.has("add") else _t("AC 최소 %d", "AC at least %d") % int(m.get("floor", 0))
		"initiative":
			return _t("이니셔티브 %s", "Initiative %s") % _num(add)
		"jump_tiles":
			return _t("점프 거리 %s칸", "Jump distance %s tiles") % _num(add)
		"damage_resistance":
			return _t("%s 저항", "%s resistance") % _list(m.get("damage_types", []), func(d: String) -> String: return UiText.damage_name(d))
	return ""


static func _grants(gr: Dictionary) -> Array:
	var out: Array = []
	var dmg := func(d: String) -> String: return UiText.damage_name(d)
	var cond := func(c: String) -> String: return _entry_name("condition", c)
	var spell := func(s: String) -> String: return _entry_name("spell", s)
	if not gr.get("resistances", []).is_empty():
		out.append(_t("%s 저항", "Resistance: %s") % _list(gr["resistances"], dmg))
	if not gr.get("damage_immunities", []).is_empty():
		out.append(_t("%s 피해 면역", "Immune to %s damage") % _list(gr["damage_immunities"], dmg))
	if not gr.get("condition_immunities", []).is_empty():
		out.append(_t("%s 면역", "Immune to %s") % _list(gr["condition_immunities"], cond))
	if not gr.get("save_advantage_vs", []).is_empty():
		out.append(_t("%s에 대한 내성 유리", "Advantage on saves against %s") % _list(gr["save_advantage_vs"], cond))
	if int(gr.get("darkvision_tiles", 0)) > 0:
		out.append(_t("암시야 %d칸", "Darkvision %d tiles") % int(gr["darkvision_tiles"]))
	if not gr.get("save_proficiencies", []).is_empty():
		out.append(_t("%s 내성 숙련", "Proficiency in %s saves") % _list(gr["save_proficiencies"], func(a: String) -> String: return UiText.ability_name(a)))
	if not gr.get("skills", []).is_empty():
		out.append(_t("%s 숙련", "Proficiency: %s") % _list(gr["skills"], _skill))
	if not gr.get("expertise", []).is_empty():
		out.append(_t("%s 전문화", "Expertise: %s") % _list(gr["expertise"], _skill))
	if int(gr.get("speed_tiles", 0)) != 0:
		out.append(_t("이동 속도 %+d칸", "Movement %+d tiles") % int(gr["speed_tiles"]))
	if int(gr.get("initiative_bonus", 0)) != 0:
		out.append(_t("이니셔티브 %+d", "Initiative %+d") % int(gr["initiative_bonus"]))
	if not gr.get("at_will", []).is_empty():
		out.append(_t("주문: %s (마음대로)", "Spell: %s (at will)") % _list(gr["at_will"], spell))
	if not gr.get("innate_spells", []).is_empty():
		out.append(_t("주문: %s (긴 휴식마다 1회)", "Spell: %s (once per long rest)") % _list(gr["innate_spells"], spell))
	if not gr.get("weapon_training", []).is_empty():
		out.append(_t("무기 숙련: %s", "Weapon proficiency: %s") % ", ".join(gr["weapon_training"].map(func(w: String) -> String:
			return {"simple": _t("단순 무기", "simple weapons"), "martial": _t("군용 무기", "martial weapons")}.get(w, _entry_name("weapon", w)))))
	if not gr.get("armor_training", []).is_empty():
		out.append(_t("갑옷 숙련: %s", "Armour proficiency: %s") % ", ".join(gr["armor_training"].map(func(a: String) -> String:
			return {"light": _t("경갑", "light"), "medium": _t("평갑", "medium"), "heavy": _t("중갑", "heavy"), "shield": _t("방패", "shields")}.get(a, a))))
	for cap: String in gr.get("caps", []):
		out.append(UiText.t("tip_cap") % _entry_name("capability", cap))
	return out


## 명중 효과 하나.
static func _hit(e: Dictionary) -> String:
	var s := ""
	match str(e.get("type", "")):
		"damage":
			s = _t("%s %s 피해 추가", "+%s %s damage") % [str(e["dice"]), UiText.damage_name(str(e["damage_type"]))]
		"apply_condition":
			s = _t("%s %d턴", "%s for %d turns") % [_entry_name("condition", str(e["id"])), int(e.get("turns", 1))]
		"save":
			s = _t("%s 내성 DC %d 실패 시 ", "DC %d %s save or ") % ([UiText.ability_name(str(e["ability"])), int(e.get("dc", 13))]
				if UiText.lang == "ko" else [int(e.get("dc", 13)), UiText.ability_name(str(e["ability"]))])
			s += ", ".join((e.get("on_fail", []) as Array).map(func(f: Dictionary) -> String: return _hit(f)))
		"temp_hp_self":
			s = _t("임시 체력 %s", "%s temporary HP") % str(e["dice"])
		"heal_self":
			s = _t("체력 %s 회복", "Regain %s HP") % str(e["dice"])
	if e.has("only") and ONLY.has(str(e["only"])):
		s = "(%s) %s" % [_pair(ONLY[str(e["only"])]), s]
	return s
