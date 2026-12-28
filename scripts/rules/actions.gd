extends RefCounted
## 행동 목록(룰북 3단계 행동 경제 — BG3 단축 막대 구조 참고). 화면은 이 목록을 그리기만 한다.
##   공용 행동: data/rules/actions.json(이름·설명·비용·대상), 실행은 여기서 Combat·Physics·Interact로.
##   클래스 행동: 생물의 기능 중 스크립트가 있고 직접 쓰는 것(Features.use).
##   아이템: 소지품의 물약 → 마시기·먹이기·던지기.
##   주문: 생물의 주문(Spellcasting).
## 행동 키: 공용 = 행동 ID, 기능 = "feature:<id>", 아이템 = "<행동>:<아이템 ID>"(drink:potion_of_healing), 주문 = "spell:<id>".
## 탐험 중(explore)에는 행동 비용이 없다(5단계 '탐험 중 주문·소모품'): 실행 전에 턴 자원을 채운다.
## 탐험 중 적대 행동은 먼저 처리하고 전투를 시작한다(숨은 채 하면 알아채지 못한 적은 기습 — 5단계).

const NoteText := preload("res://scripts/rules/note_text.gd")
const HostileWatch := preload("res://scripts/rules/hostile_watch.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Features := preload("res://scripts/rules/features.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const SpellUtil := preload("res://scripts/rules/spell_util.gd")
## 소환 존재 조종(주문이 남긴 entity): 원문 비용·거리
const ENTITY_ACTIONS := {
	"spiritual_weapon": {"id": "entity:spiritual_weapon", "name": {"ko": "영적 무기 휘두르기", "en": "Spiritual Weapon Strike"},
		"desc": {"ko": "영적 무기를 4칸까지 옮겨 곁의 적을 친다(1d8 + 주문 수정치 역장).", "en": "Move the weapon up to 4 tiles and strike."},
		"cost": "bonus", "target": "enemy", "tab": "spells", "icon": "res://assets/statuses/whetted.webp", "explore": false},
	"flaming_sphere": {"id": "entity:flaming_sphere", "name": {"ko": "불구체 굴리기", "en": "Roll Flaming Sphere"},
		"desc": {"ko": "불구체를 6칸까지 굴린다. 생물 칸에 닿으면 민첩 내성 2d6 화염, 지나간 가연성 칸에 불이 붙는다.", "en": "Roll the sphere up to 6 tiles."},
		"cost": "bonus", "target": "cell", "tab": "spells", "icon": "res://assets/statuses/burn.webp", "explore": false},
	"mage_hand": {"id": "entity:mage_hand", "name": {"ko": "유령 손 쓰기", "en": "Use Mage Hand"},
		"desc": {"ko": "6칸 안에서 상자를 열어 꺼내 오거나, 찾은 함정을 멀리서 미리 터뜨린다.", "en": "Loot a container or trigger a found trap from afar."},
		"cost": "action", "target": "cell", "tab": "spells", "icon": "res://assets/statuses/shield_arm.webp", "explore": true},
}

const Throwing := preload("res://scripts/rules/throwing.gd")
const NameTheft := preload("res://scripts/rules/name_theft.gd")
const Nonlethal := preload("res://scripts/rules/nonlethal.gd")
const ActionsWeapon := preload("res://scripts/rules/actions_weapon.gd")
const COST_NAME := {"action_": "action", "bonus_action": "bonus", "action": "action", "free": "free", "reaction": "reaction"}


static var _defs_src: Array = []
static var _defs: Dictionary = {}


## 행동 데이터 id → 항목(렉 줄이기 5차: RulesDB 목록이 같으면 만든 표를 다시 씀 — def_of·list_for가 행동마다 새로 만들었다). 읽기만.
static func defs() -> Dictionary:
	var src: Array = RulesDB.entries_ro("action")
	if not is_same(src, _defs_src):
		_defs_src = src
		_defs = {}
		for a: Dictionary in src:
			_defs[a["id"]] = a
	return _defs


static func def_of(key: String) -> Dictionary:
	if key.begins_with("spell:"):
		var sp := RulesDB.get_entry("spell", key.trim_prefix("spell:"))
		return {"id": key, "name": sp.get("name", {}), "desc": sp.get("desc", {"ko": NoteText.clean(str(sp.get("notes_ko", ""))), "en": ""}),
			"cost": Spellcasting._cost(sp) if not sp.is_empty() else "action", "target": "cell", "tab": "spells", "spell": sp}
	if key.begins_with("feature:"):
		var fid := key.trim_prefix("feature:")
		var f: Dictionary = _feature_index().get(fid, {})
		return {"id": key, "name": f.get("name", {"ko": fid, "en": fid}), "desc": f.get("desc", f.get("summary", {"ko": NoteText.clean(str(f.get("notes_ko", ""))), "en": ""})),
			"cost": COST_NAME.get(str(f.get("kind", "free")), "free"), "target": str(f.get("target", "self")), "tab": "class",
			"icon": "res://assets/" + str(f.get("icon", "statuses/buff.webp")), "explore": bool(f.get("explore", false)),
			"resource": f.get("resource", ""), "requires_condition": f.get("requires_condition", []), "requires_cap": f.get("requires_cap", ""),
			"resource_amount": int(f.get("resource_amount", 1)), "script": str(f.get("script", "")), "whirlwind": bool(f.get("whirlwind", false)),
			"range_tiles": int(f.get("range_tiles", 0))}
	if key.begins_with("entity:"):
		var kind := key.trim_prefix("entity:")
		return ENTITY_ACTIONS.get(kind, {}).duplicate(true)
	if key.begins_with("wa_"):
		var wa := RulesDB.get_entry("weapon_action", key)
		if wa.is_empty():
			return {}
		var out := wa.duplicate(true)
		out["target"] = str(wa.get("target", "enemy"))
		out["cost"] = "free" if str(wa["cost"]) == "movement" else str(wa["cost"])
		out["tab"] = "class"
		out["explore"] = out["target"] == "enemy"
		out["resource"] = str(wa["resource"]) if wa.has("resource") else ("" if wa.get("unlimited", false) else key)
		if str(wa["cost"]) == "free" or str(wa["cost"]) == "passive":
			out["cost"] = "free"
		out["weapon_action"] = true
		return out
	var parts := key.split(":")
	var base: Dictionary = defs().get(parts[0], {})
	if parts.size() > 1 and not base.is_empty():
		base = base.duplicate(true)
		if parts[0] == "throw":
			var tn := Throwing.name_of(key)
			base["name"] = {"ko": "%s: %s" % [base["name"]["ko"], tn["ko"]], "en": "%s: %s" % [base["name"]["en"], tn["en"]]}
			return base
		base["item"] = parts[1]
		var item := RulesDB.get_entry("item", parts[1])
		base["name"] = {"ko": "%s: %s" % [base["name"]["ko"], item.get("name", {}).get("ko", parts[1])],
			"en": "%s: %s" % [base["name"]["en"], item.get("name", {}).get("en", parts[1])]}
	return base


static var _fi_src: Array = []
static var _fi: Dictionary = {}


## 기능 id → 기능 데이터(같은 id가 여럿이면 all_features 순서의 마지막 — 옛 def_of 찾기와 같음). 클래스·종족 목록이 같으면 다시 씀.
static func _feature_index() -> Dictionary:
	var src := [RulesDB.entries_ro("class"), RulesDB.entries_ro("species")]
	if _fi_src.size() != 2 or not is_same(src[0], _fi_src[0]) or not is_same(src[1], _fi_src[1]):
		_fi_src = src
		_fi = {}
		for f: Dictionary in all_features():
			_fi[f["id"]] = f
	return _fi


## 모든 클래스·하위 클래스·종족 기능(아이콘·이름 조회)
static func all_features() -> Array:
	var out: Array = []
	for cls: Dictionary in RulesDB.entries("class"):
		out.append_array(cls.get("features", []))
		for s: Dictionary in cls.get("subclasses", []):
			out.append_array(s.get("features", []))
	for sp: Dictionary in RulesDB.entries("species"):
		out.append_array(sp.get("features", []))
	return out


## 탭별 행동 키 목록: {"common": [...], "class": [...], "items": [...], "spells": [...]}
static func list_for(world: Dictionary, c: Node, explore: bool = false) -> Dictionary:
	var out := {"common": [], "class": [], "items": [], "spells": []}
	var ds := defs()
	for id: String in ds:
		var d: Dictionary = ds[id]
		if d["tab"] == "items":
			continue
		if str(d.get("requires", "")) != "" and not c.has_cap(str(d["requires"])):
			continue  # 행동 데이터 requires: 이 능력 태그가 있어야 뜬다(교활한 행동·암습 등)
		if id == "offhand_attack" and c.weapon("off") == "":
			continue
		if explore and not d["explore"]:
			continue
		if id == "speak_name":  # 이름을 잃은 사람이 있을 때만 맨 앞에(name_theft.gd)
			if NameTheft.victim(world) != null and NameTheft.victim(world) != c:
				out[d["tab"]].push_front(id)
			continue
		if id == "break_free":  # 붙들렸을 때만 맨 앞에
			if not Combat.escapable_from(c).is_empty():
				out[d["tab"]].push_front(id)
			continue
		if id == "throw":  # 던질 것마다 한 칸(throwing.gd). 없으면 흐린 던지기 하나
			var near: Array = Throwing.things(world, c).map(func(t: Dictionary) -> String: return t["key"])
			if not near.is_empty():
				out[d["tab"]].append_array(near.slice(0, 5))
				continue
		out[d["tab"]].append(id)
	for fid: String in c.feature_data:
		var f: Dictionary = c.feature_data[fid]
		if str(f.get("requires_cap", "")) != "" and not c.has_cap(str(f["requires_cap"])):
			continue  # 고르지 않은 수련(4원소)
		if f.has("script") and (str(f.get("kind", "")) in ["action", "bonus_action", "free"] or bool(f.get("usable", false))):
			if explore and not def_of("feature:" + fid)["explore"]:
				continue
			out["class"].append("feature:" + fid)
	for wa: String in weapon_actions_for(c):
		if not str(RulesDB.get_entry("weapon_action", wa)["cost"]) in ["reaction", "passive"]:
			out["class"].append(wa)  # 반응(끈기·반격)·켜 두는 것(정밀 공격)은 상시 설정 — 단축 막대에 두지 않는다
	for kind: String in ENTITY_ACTIONS:
		if not SpellUtil.find_entity(c, kind).is_empty():
			out["spells"].append("entity:" + kind)
	for item: String in c.inventory:
		var e := RulesDB.get_entry("item", item)
		if load("res://scripts/rules/consumables.gd").drinkable(e) or e.get("use", {}).has("arrow") or e.get("use", {}).has("coat"):
			out["items"].append_array(load("res://scripts/rules/consumables.gd").item_keys(world, c, item, e))  # 마시기·먹이기·물약 던지기·화살·바르기
		elif e.get("category", "") == "gear" and Interact.count(world, item, c) > 0:
			if e.get("use", {}).has("throw"):
				out["items"].append("throw_item:" + item)  # 산·연금술사의 불·성수·기름
			if e.get("use", {}).has("spread"):
				out["items"].append("spread_item:" + item)  # 마름쇠·쇠구슬
		elif "thrown" in Combat.weapon_data(item).get("properties", []) and Combat.weapon_data(item).get("id", "") != "unarmed" and Interact.count(world, item, c) > 0:
			out["items"].append("throw_weapon:" + item)  # 소지품의 투척 무기(투창·손도끼·단검 — bg3.wiki Throw: 소지품에서도 던진다)
		elif e.get("category", "") == "scroll" and Interact.count(world, item, c) > 0 and can_read_scroll(c, e):
			out["items"].append("read_scroll:" + item)
	for sid: String in c.spells:
		if not RulesDB.get_entry("spell", sid).is_empty():
			out["spells"].append("spell:" + sid)
	for sid: String in c.spellbook:
		if not sid in c.spells and Spellcasting.ritual_from_book(world, c, sid):
			out["spells"].append("spell:" + sid)  # 의식 숙련: 주문서의 의식 주문(탐험 중)
	# 즐겨찾기 주문은 앞으로(2026-12-05, B21 — 순서는 그대로 두고 즐겨찾기만 맨 앞에)
	var fav := favorites(c)
	if not fav.is_empty():
		var front: Array = out["spells"].filter(func(k: String) -> bool: return k.begins_with("spell:") and k.trim_prefix("spell:") in fav)
		out["spells"] = front + out["spells"].filter(func(k: String) -> bool: return not k in front)
	return out


## 주문 즐겨찾기(생물 메타 spell_favorites — 저장함). 규칙에는 영향 없음: 단축 막대 순서·주문서 거르기만.
static func favorites(c: Node) -> Array:
	return c.get_meta("spell_favorites", []) if c.has_meta("spell_favorites") else []


## 즐겨찾기 켜고 끄기 → 켜졌으면 true
static func toggle_favorite(c: Node, sid: String) -> bool:
	var fav: Array = favorites(c).duplicate()
	var on := not sid in fav
	if on:
		fav.append(sid)
	else:
		fav.erase(sid)
	c.set_meta("spell_favorites", fav)
	return on


## 지금 쓸 수 없는 이유("" = 가능). 대상과 상관없는 검사만.
static func unavailable(world: Dictionary, c: Node, key: String, explore: bool = false) -> String:
	var d := def_of(key)
	if d.is_empty():
		return "모르는 행동"
	if c.dead or c.is_down():
		return "쓰러졌다"
	if key.begins_with("wa_"):
		if not key in weapon_actions_for(c):  # 무기 액션 자원(짧은 휴식 1회)도 여기서 만든다
			return "이 무기로는 쓸 수 없다"
	if not explore:
		var cost: String = d.get("cost", "action")
		if (key in ["attack", "ranged_attack"] or key.get_slice(":", 0) in ["throw", "throw_item", "throw_weapon", "shoot_arrow"]) and int(c.turn.get("attacks_left", 0)) > 0:
			cost = "free"  # 공격 행동의 남은 공격(추가 공격) — 던지기도 공격 하나(bg3.wiki Throw: 추가 공격을 일으키고 남은 공격으로 던진다)
		if key.begins_with("spell:") and d.has("spell") and not (d["spell"] as Dictionary).is_empty():
			cost = Spellcasting._mm_cost(c, d["spell"])  # 보너스 행동으로 바뀐 주문(개선된 하급환영·신속 주문)
			if cost == "attack":  # 강타(BG3): 공격 행동의 공격 하나
				cost = "free" if int(c.turn.get("attacks_left", 0)) > 0 else "action"
		if key.begins_with("wa_") and cost == "action" and int(c.turn.get("attacks_left", 0)) > 0:
			cost = "free"  # 무기 액션은 공격 행동의 공격 하나(추가 공격과 이어진다 — BG3)
		if cost != "free" and not Combat.can_spend(c, cost):
			return {"action": "행동이 없다", "bonus": "보너스 행동이 없다", "reaction": "반응이 없다"}.get(cost, "비용이 없다")
	if d.get("resource", "") != "" and c.resource(d["resource"]) < int(d.get("resource_amount", 1)):
		return "남은 횟수가 없다"
	if key.begins_with("feature:") and not Features.condition_ok(c, d):
		return "지금은 쓸 수 없다"
	if key.begins_with("spell:") and Spellcasting.lacks_slot(world, c, key.trim_prefix("spell:")):
		return "주문 슬롯이 없다"
	if key.get_slice(":", 0) == "throw" and Throwing.pick(world, c, key).is_empty():
		return "옆에 던질 물체가 없다"
	match key:
		"speak_name":
			return NameTheft.why_not(world, c)
		"break_free":
			if Combat.escapable_from(c).is_empty():
				return "붙들려 있지 않다"
		"stand_up":
			if not c.has_condition("prone"):
				return "넘어지지 않았다"
		"jump":
			if not explore and int(c.turn.get("movement", 0)) < Combat.JUMP_MOVE_COST:
				return "이동력이 모자란다"
		"dip":
			if _dip_kind(world, c) == "":
				return "담글 표면이 없다"
		"sneak_melee", "sneak_ranged":
			if c.turn.get("sneak_used", false) and not explore:
				return "이번 턴에 이미 암습을 했다"
			if key == "sneak_ranged" and c.weapon_sets.get("ranged", {}).get("main", "") == "":
				return "원거리 무기가 없다"
	if key.begins_with("wa_") and not explore:
		var wa := RulesDB.get_entry("weapon_action", key)
		if wa.get("per_turn", false) and key in c.turn.get("item_rider_used", []):
			return "이번 턴에 이미 썼다"
		if not load("res://scripts/rules/item_traits.gd").holds(c, wa.get("when", [])):
			return "지금은 쓸 수 없다"
		if str(wa["cost"]) == "movement" and int(c.turn.get("movement", 0)) < int(wa.get("move_tiles", 0)):
			return "이동력이 모자란다"
		if wa.has("requires_turn") and not (wa["requires_turn"] as Array).any(func(f: String) -> bool: return c.turn.get(f, false)):
			return "이번 턴에 질주나 이탈을 해야 한다"
	if key.begins_with("wa_") and c.has_flag("disarmed"):
		return "무기를 놓쳤다"
	if not explore:
		var rt: Array = d.get("requires_turn", [])
		if not rt.is_empty() and not rt.any(func(f: String) -> bool: return c.turn.get(f, false)):
			return "지금은 쓸 수 없다"  # 행동 데이터 requires_turn: 이번 턴 조건(강타 추가 공격·자루 공격)
		if str(d.get("also_costs", "")) != "" and not Combat.can_spend(c, str(d["also_costs"])):
			return "보너스 행동이 없다" if str(d["also_costs"]) == "bonus" else "행동이 없다"
	return ""


## 굴림 칩(BG3 대상 막대): 공격 미리보기에서 유리·불리 이유와 명중 보정({"text", "value"}).
static func roll_chips(p: Dictionary) -> Dictionary:
	var mods: Array = []
	if p.has("high_ground"):
		mods.append({"text": "높은 곳" if int(p["high_ground"]) > 0 else "낮은 곳", "value": int(p["high_ground"])})
	var atk: Dictionary = p.get("attack", {})
	if int(atk.get("flat_damage", 0)) >= 10:
		mods.append({"text": "전력 공격", "value": -5})  # 대형 무기 강타·명사수 켬
	return {"advantage": Array(p.get("advantage", [])).duplicate(), "disadvantage": Array(p.get("disadvantage", [])).duplicate(), "mods": mods}


## 대상 정보(BG3 위 가운데 막대): 이름·레벨·HP·상태. 표현 계층이 그린다.
static func target_info(t: Node) -> Dictionary:
	var conds: Array = []
	var seen := {}
	for cond in t.conditions:
		var cid := str(cond["id"])
		if seen.has(cid):
			continue
		seen[cid] = true
		var def := RulesDB.get_entry("condition", cid)
		conds.append({"id": cid, "name": def.get("name", {"ko": cid, "en": cid}), "turns": int(cond.get("turns_left", -1))})
	return {"name": t.label(), "level": int(t.level), "hp": int(t.hp), "hp_max": int(t.hp_max), "temp_hp": int(t.temp_hp),
		"team": str(t.team), "conditions": conds, "dead": bool(t.dead)}


## 조사(2026-11-30 — BG3 Examine, 판정 없이 전부): 능력치·내성·AC·HP·속도·이니셔티브·저항/면역/취약·상태 면역·지금 상태·감각·특성·공격.
static func examine_info(t: Node) -> Dictionary:
	var abil := {}
	for ab: String in ["str", "dex", "con", "int", "wis", "cha"]:
		abil[ab] = {"score": int(t.abilities.get(ab, 10)), "mod": t.ability_mod(ab), "save": t.save_bonus(ab), "prof": t.save_proficiencies.has(ab)}
	var uniq := func(a: Array) -> Array:
		var out: Array = []
		for x: Variant in a:
			if not out.has(x):
				out.append(x)
		return out
	var feats: Array = []
	for fid: String in t.feature_data:
		var fd: Dictionary = t.feature_data[fid]
		feats.append({"id": fid, "name": fd.get("name", {"ko": fid, "en": fid}), "notes": NoteText.clean(str(fd.get("notes_ko", fd.get("description_ko", ""))))})
	var attacks: Array = []
	if t.has_meta("monster"):
		for a: Dictionary in (t.get_meta("monster") as Dictionary).get("actions", []):
			var dmg: Array = []
			for d: Dictionary in a.get("damage", []):
				dmg.append({"dice": str(d.get("dice", "")), "type": str(d.get("damage_type", ""))})
			attacks.append({"name": a.get("name", {"ko": str(a.get("id", "")), "en": str(a.get("id", ""))}), "kind": str(a.get("kind", "")),
				"bonus": int(a.get("bonus", 0)), "damage": dmg, "save": a.get("save", {})})
	var info := target_info(t)
	info.merge({"type": str(t.creature_type), "size": str(t.size), "ac": t.ac(), "speed": t.speed(),
		"initiative": t.ability_mod("dex") + int(t.initiative_bonus), "abilities": abil, "proficiency": int(t.proficiency_bonus),
		"resistances": uniq.call(t._damage_list("damage_resistance", t.damage_resistances)),
		"immunities": uniq.call(t._damage_list("damage_immunity", t.damage_immunities)),
		"vulnerabilities": uniq.call(t._damage_list("damage_vulnerability", t.damage_vulnerabilities)),
		"condition_immunities": uniq.call(t.condition_immunities), "darkvision": int(t.darkvision_tiles), "senses": t.senses,
		"features": feats, "attacks": attacks}, true)
	return info


## 원거리 무기 칸의 던지는 근접 무기(투창·손도끼 등)는 던져서 공격한다(그렇지 않으면 근접 도달로 판정되던 문제).
static func _thrown_opts(wid: String) -> Dictionary:
	var w := Combat.weapon_data(wid)
	if not Combat.is_ranged_weapon(w) and "thrown" in w.get("properties", []):
		return {"thrown": true}
	return {}


## 아군·중립을 노릴 때 경고(BG3 붉은 표시): "" = 적.
static func friendly_fire_warning(c: Node, t: Node) -> String:
	if t == null or c.is_hostile_to(t):
		return ""
	if t.team == "neutral":
		return "중립 — 공격하면 그 무리 전체가 적대가 된다" if t.faction != "" else "중립 — 공격하면 적대가 된다"
	return "아군을 공격한다"


## 대상 칸에 대한 미리보기: {"valid", "lines": [..], "path", "path_from"(경로 시작 — 없으면 행동하는 생물), "jump"(앞 몇 마디가 도약), "area", "warning"(아군·중립)}
static func preview(world: Dictionary, c: Node, key: String, cell: Vector2i, explore: bool = false) -> Dictionary:
	var grid: Node = world["grid"]
	var d := def_of(key)
	var why := unavailable(world, c, key, explore)
	if why != "":
		return {"valid": false, "lines": [why]}
	var t: Node = grid.creature_at(cell)
	var out := {"valid": true, "lines": []}
	if t != null:
		out["lines"].append_array(Resolver.lore_lines(c, t))  # 사냥꾼의 지식: 표식한 대상의 저항·면역·취약
	var area := {}  # 여럿을 치는 무기 행동: 대상이 없어도 휘두를 쪽을 보여 준다(strike_area.gd)
	if key.begins_with("wa_") and str(d.get("kind", "")) != "gear" or str(d.get("script", "")) == "volley":
		var sw := ActionsWeapon.StrikeArea.of(world, c, key, d, cell)
		if not sw.is_empty():
			area = {"area": sw["cells"], "shape": sw["shape"]}
			out.merge(area)
	match d.get("target", "self"):
		"enemy":
			if t == null and key in ["attack", "ranged_attack"] and not grid.object_at(cell).is_empty():
				var obj: Dictionary = grid.object_at(cell)
				return {"valid": key != "ranged_attack" or grid.has_line_of_sight(grid.cell_of(c), cell), "object": true, "lines": ["%s 공격(AC %d, HP %d)" % [obj.get("id", "물체"), int(obj.get("ac", 10)), int(obj.get("hp", 1))]]}  # 벽 너머 물체는 못 쏜다
			if t == null or t == c or t.dead:
				return {"valid": false, "lines": ["대상을 골라야 한다"]}.merged(area)  # BG3: 아군·중립도 노릴 수 있다(미리보기에 경고)
			var warn := friendly_fire_warning(c, t)
			if warn != "":
				out["warning"] = warn
		"ally", "ally_down", "ally_help":
			if t == null or c.is_hostile_to(t) or t.dead:
				return {"valid": false, "lines": ["아군을 골라야 한다"]}
			if d["target"] == "ally_down" and not t.is_down():
				return {"valid": false, "lines": ["쓰러진 아군에게만"]}
			if d["target"] == "ally_help" and not t.is_down() and not t.active_conditions().any(func(a: Dictionary) -> bool:
					return a["def"].get("helpable", false) or str(a["id"]) == "prone"):
				return {"valid": false, "lines": ["쓰러졌거나 돕기로 풀 상태가 있는 아군에게만"]}
			if grid.distance_between(c, t) > 1 and key != "spell":
				return {"valid": false, "lines": ["인접해야 한다"]}
		"creature":
			if t == null or t.dead:
				return {"valid": false, "lines": ["생물을 골라야 한다"]}
	match key.get_slice(":", 0):  # 아이템 행동(throw_potion:물약 등)은 앞부분으로
		"attack", "ranged_attack", "offhand_attack", "sneak_melee", "sneak_ranged", "shoot_arrow":
			var opts := {}
			if key == "ranged_attack" or key == "sneak_ranged" or key.begins_with("shoot_arrow:"):
				opts["weapon"] = c.weapon_sets.get("ranged", {}).get("main", "")
				opts.merge(_thrown_opts(str(opts["weapon"])), true)
			elif key == "offhand_attack":
				opts["weapon"] = c.weapon("off")
			var p := Combat.preview_attack(world, c, t, opts)
			if not p.get("valid", false):
				if p.get("blocked", false):
					return {"valid": false, "lines": [p.get("reason", "")], "chance": p.get("hit_chance", 0.0), "blocked": true}
				return {"valid": false, "lines": [p.get("reason", "")]}
			out["lines"].append("명중 %d%%" % roundi(p["hit_chance"] * 100))
			out["lines"].append("피해 %d~%d" % [p["damage"]["min"], p["damage"]["max"]])
			out["chance"] = p["hit_chance"]
			out["damage"] = p["damage"]  # 대상 판 피해 미리보기(검토 P2-2)
			out.merge(roll_chips(p), true)
			if key.begins_with("sneak_"):
				out["lines"].append("암습 +%dd6(조건이 맞으면)" % sneak_dice(c))
		"jump":
			var reach := Combat.jump_distance(c)
			var jwhy := Combat.jump_problem(grid, c, cell)
			out["valid"] = jwhy == ""
			out["path"] = [cell]
			out["jump"] = 1  # 경로 첫 마디가 도약(화면이 호로 그린다)
			out["lines"].append("도약 %d칸까지" % reach)
			if jwhy != "":
				out["lines"].append(jwhy)
			var drop: int = grid.height(grid.cell_of(c)) - grid.height(cell)
			if drop >= 2:
				out["lines"].append("낙하 %d단계" % drop)
		"shove":
			if grid.distance_between(c, t) > 1:
				return {"valid": false, "lines": ["인접한 대상만"]}
			var p := Physics.preview_shove(grid, c, t, c.team == t.team)
			if not p["valid"]:
				return {"valid": false, "lines": [p.get("reason", "")]}
			out["path"] = p["path"]
			out["path_from"] = grid.cell_of(t)  # 밀리는 대상에서 시작
			out["lines"].append("성공 %d%% · %d칸" % [roundi(p["chance"] * 100), p["distance"]])
			if p["fall_levels"] > 0:
				out["lines"].append("낙하 %d단계" % p["fall_levels"])
		"throw":
			var tp := Throwing.preview(world, c, key, cell)
			if not tp["valid"]:
				return tp
			out["lines"].append_array(tp["lines"])
		"throw_weapon":
			var wid := key.get_slice(":", 1)
			if t == null or t.dead:
				return {"valid": false, "lines": ["생물을 골라야 한다"]}
			var trng2 := Physics.throw_range_tiles(c, float(Combat.weapon_data(wid).get("weight_kg", 1.0)))
			if grid.distance_between(c, t) > grid.effective_range(c, cell, trng2):
				return {"valid": false, "lines": ["사거리 밖(%d칸)" % trng2]}
			var pa := Combat.preview_attack(world, c, t, {"weapon": wid, "thrown": true})
			if not pa.get("valid", true):
				return {"valid": false, "lines": [str(pa.get("reason", ""))]}
			out["chance"] = pa.get("hit_chance", 0.0)
			if pa.has("damage"):
				out["damage"] = pa["damage"]
			out["lines"].append("명중 %d%% · 피해 %s" % [roundi(float(pa.get("hit_chance", 0.0)) * 100), "%d~%d" % [int(pa["damage"]["min"]), int(pa["damage"]["max"])] if pa.has("damage") else ""])
		"throw_item":
			var rng := Combat.gear_throw_range(c, RulesDB.get_entry("item", key.get_slice(":", 1)))
			if grid.distance(grid.cell_of(c), cell) > rng:
				return {"valid": false, "lines": ["%d칸 안" % rng]}
			out["lines"].append("민첩 내성 DC %d" % (8 + c.ability_mod("dex") + c.proficiency_bonus))
		"spread_item":
			var sp: Dictionary = RulesDB.get_entry("item", key.get_slice(":", 1)).get("use", {}).get("spread", {})
			var n := int(sp.get("size", 1))
			var cells2: Array = []
			for dy in n:
				for dx in n:
					cells2.append(cell + Vector2i(dx, dy))
			out["area"] = cells2
			if grid.distance(grid.cell_of(c), cell) > int(sp.get("range_tiles", 1)):
				return {"valid": false, "lines": ["너무 멀다"]}
		"throw_potion":
			var prng := Combat.gear_throw_range(c, RulesDB.get_entry("item", key.get_slice(":", 1)))
			if grid.distance(grid.cell_of(c), cell) > prng:
				return {"valid": false, "lines": ["%d칸 안" % prng]}
			var cells: Array = [cell]
			for dd: Vector2i in grid.DIRS_4:
				cells.append(cell + dd)
			out["area"] = cells
		_:
			if key.begins_with("wa_") and str(d.get("kind", "")) == "gear":
				load("res://scripts/rules/gear_actions.gd").preview(world, c, key, d, cell, t, out)
			elif key.begins_with("wa_"):
				var wa := def_of(key)
				var wid := _wa_weapon(c, key)
				var p := Combat.preview_attack(world, c, t, {"weapon": wid})
				if not p.get("valid", false):
					return {"valid": false, "lines": [p.get("reason", "")]}.merged(area)
				out["lines"].append("명중 %d%%" % roundi(p["hit_chance"] * 100))
				ActionsWeapon.StrikeArea.add_preview(world, c, key, wa, cell, wid, out)
				out["chance"] = p["hit_chance"]
				out.merge(roll_chips(p), true)
				if wa.has("save"):
					out["lines"].append("%s 내성 DC %d" % [str(wa["save"]).to_upper(), weapon_action_dc(c, wid)])
			elif str(d.get("script", "")) == "volley":
				var swing: Dictionary = ActionsWeapon.StrikeArea.of(world, c, key, d, cell)
				ActionsWeapon.StrikeArea.add_preview(world, c, key, d, cell, str(c.weapon_sets.get("melee" if d.get("whirlwind", false) else "ranged", {}).get("main", "")), out)
				if (swing["foes"] as Array).is_empty():
					out["valid"] = false
					out["lines"] = ["맞을 적이 없다"]
			elif key.begins_with("spell:"):
				var p := Spellcasting.preview(world, c, key.trim_prefix("spell:"), cell)
				out["valid"] = p["valid"]
				out["area"] = p["cells"]
				out["partial"] = p.get("partial", [])
				out["shape"] = p.get("shape", {})
				if not p["valid"]:
					out["lines"].append(p["reason"])
				for row: Dictionary in p["targets"]:
					if row.has("chance"):
						out["lines"].append("%s %d%%" % [row["creature"].label(), roundi(row["chance"] * 100)])
					if row.has("damage") and grid.cell_of(row["creature"]) == cell:
						out["damage"] = row["damage"]  # 대상 판 피해 미리보기·☠ 처치 가능(커서 아래 대상)
	return out


## 실행. 결과: {"ok", "reason"?, "hostile": 적대 행동이었나}
static func execute(world: Dictionary, c: Node, key: String, cell: Vector2i, explore: bool = false) -> Dictionary:
	var grid: Node = world["grid"]
	if explore:
		c.reset_turn()  # 탐험 중에는 행동 비용이 없다
	var W: Variant = load("res://scripts/rules/witness.gd")
	var why := unavailable(world, c, key, explore)
	if why != "":
		return {"ok": false, "reason": why}
	var t: Node = grid.creature_at(cell)
	var hostile: bool = t != null and c.is_hostile_to(t) and (key in ["attack", "ranged_attack", "offhand_attack", "shove", "sneak_melee", "sneak_ranged"] or key.get_slice(":", 0) in ["throw", "throw_weapon", "shoot_arrow"] or key.begins_with("wa_") or HostileWatch.aimed(c, key, def_of(key), t))
	if key.begins_with("spell:"):
		var hit_foe: Node = spell_hostile_target(world, c, RulesDB.get_entry("spell", key.trim_prefix("spell:")), cell)
		hostile = hit_foe != null
		if hostile and (t == null or not c.is_hostile_to(t)):
			t = hit_foe  # 적 옆 빈칸에 쏜 범위 주문: 범위에 든 적이 전투 시작 상대
	if key.begins_with("throw:"):  # 적을 집어 던지는 것은 어디로 던지든 적대 행동이다
		var held: Node = Throwing.pick(world, c, key).get("creature")
		if held != null and c.is_hostile_to(held):
			hostile = true
			t = held
	if hostile and explore and c.has_meta("strike_wait"):
		return {"ok": false, "reason": "방금 공격했다 — 한 턴(6초) 뒤에 다시"}
	# 탐험 중 숨은 채 하는 적대 행동: 알아채지 못한 적에게는 숨은 상태의 공격(유리 — 5단계 은신 공격)
	if explore and hostile and c.sneaking and t != null and t.awareness.get(c, {}).get("state", "") != "alerted":
		c.apply_condition("invisible", -1, "hide", {"stealth_total": int(c.get_meta("stealth_total", 10))})
	# 수동 턴제(적 없는 턴제)에서의 적대 행동도 진짜 전투를 시작한다(2026-12-05, B16)
	var manual: bool = world.get("turns") != null and world["turns"].mode == "manual"
	var snap: Dictionary = HostileWatch.before(world, c) if (explore or manual) and not hostile else {}
	var r: Dictionary = _run(world, c, key, cell, t)
	if not r.get("ok", true):
		hostile = false  # 못 한 행동(너무 멀다 등)은 싸움을 걸지 않는다
	var hurt: Node = HostileWatch.harmed(snap)  # 빈칸에 던졌어도 옆의 적이 다쳤으면 적대 행동이다
	if hurt != null:
		hostile = true
		t = hurt
	r["hostile"] = hostile
	if (explore or manual) and world.has("struck"):  # 중립을 때렸다
		hostile = true
		t = world["struck"][0][1] if t == null or not t.has_meta("struck_neutral") else t
		r["hostile"] = true
	if (explore or manual) and hostile and world.get("explore") != null and t != null:
		r["seen"] = W.strike(world, c, t) == "combat"  # 누가 보았는지로 전투가 갈린다
	return r


## 적대 주문(탐험 → 전투 시작): 판정·피해·상태를 거는 주문이 적(범위 안 또는 대상)에게 닿는다(2026-12-05 —
## 전에는 조준 칸에 적이 선 판정 주문만 셌다: 적 옆 빈칸 화염구·마력탄로는 전투가 시작되지 않았다).
static func spell_hostile_target(world: Dictionary, c: Node, sp: Dictionary, cell: Vector2i) -> Node:
	if sp.is_empty():
		return null
	var eff: Dictionary = sp.get("effects", {})
	var harmful: bool = eff.has("check")
	for k: String in ["apply", "hit", "fail"]:
		for e: Dictionary in eff.get(k, []):
			harmful = harmful or str(e.get("type", "")) in ["damage", "apply_condition"]
	if not harmful:
		return null
	var S: Variant = load("res://scripts/rules/spellcasting.gd")
	var cells: Array = S.area_cells(world, c, sp, cell) if sp.get("area") != null else [cell]
	for o: Node in S.targets_for(world, c, sp, cell, cells, {}, int(sp.get("level", 0))):
		if o != c and c.is_hostile_to(o):
			return o
	return null


static func _run(world: Dictionary, c: Node, key: String, cell: Vector2i, t: Node) -> Dictionary:
	var grid: Node = world["grid"]
	if key.begins_with("spell:"):
		return Spellcasting.cast(world, c, key.trim_prefix("spell:"), cell)
	if key.begins_with("feature:"):
		var tgt: Variant = cell if str(def_of(key).get("target", "self")) == "cell" else t  # 칸을 고르는 기능(땅의 도움)은 칸을
		return Features.use(world, c, key.trim_prefix("feature:"), tgt)
	if key.begins_with("wa_"):
		var wr := ActionsWeapon._weapon_action(world, c, key, t)
		if wr.get("ok", false):
			EventBus.on_weapon_action.emit({"creature": c, "key": key, "target": t})  # 화면: 공격 굴림이 없는 무기 액션(자세·지휘·재정비·조롱)도 동작
		return wr
	if key.begins_with("entity:"):
		return _entity_action(world, c, key.trim_prefix("entity:"), cell, t)
	match key:
		"bonus_weapon_attack":
			return ActionsWeapon._bonus_weapon_attack(world, c, t)
		"war_magic_attack":
			return ActionsWeapon._bonus_weapon_attack(world, c, t, "war_magic_ready")
		"war_priest_attack":
			var wr := ActionsWeapon._bonus_weapon_attack(world, c, t, "weapon_attacked")
			if wr.get("ok", true) and wr.has("hit"):
				c.spend_resource("war_priest")
				c.turn["war_priest_used"] = true
			return wr
		"haft_strike":
			return ActionsWeapon._haft_strike(world, c, t)
		"charger_attack", "charger_shove":
			return ActionsWeapon._charge(world, c, t, key == "charger_shove")
	var parts := key.split(":")
	match parts[0]:
		"attack":
			if c.active_set != "melee":
				Combat.switch_weapon_set(c)
			if t == null:
				return Combat.attack_object(world, c, cell)
			return Combat.attack(world, c, t)
		"ranged_attack":
			if c.active_set != "ranged":
				Combat.switch_weapon_set(c)
			if t == null:
				return Combat.attack_object(world, c, cell)
			return Combat.attack(world, c, t, _thrown_opts(c.weapon("main")))
		"offhand_attack":
			return Combat.offhand_attack(world, c, t)
		"sneak_melee", "sneak_ranged":
			var want := "ranged" if parts[0] == "sneak_ranged" else "melee"
			if c.active_set != want:
				Combat.switch_weapon_set(c)
			c.turn["sneak_armed"] = true
			var r := Combat.attack(world, c, t)
			c.turn["sneak_armed"] = false
			return r
		"jump":
			if world.get("explore") != null and not world["turns"].in_combat:
				return {"ok": world["explore"].jump(c, cell)}
			return Combat.jump(world, c, cell)
		"shove":
			return Combat.shove(world, c, t)
		"throw":
			return Throwing.execute(world, c, key, cell)
		"dash":
			return Combat.dash(c)
		"disengage":
			return Combat.disengage(c)
		"hide":
			return Combat.hide(world, c)
		"cunning_dash", "cunning_disengage", "cunning_hide":
			return Combat.cunning_action(world, c, parts[0].trim_prefix("cunning_"))
		"help":
			return Combat.help(world, c, t)
		"dip":
			return Combat.dip(world, c)
		"break_free":
			return Combat.escape(world, c)
		"stand_up":
			return Combat.stand_up(c)
		"switch_weapons":
			Combat.switch_weapon_set(c)
			return {"ok": true}
		"read_scroll":
			return read_scroll(world, c, parts[1], cell)
		"drink", "feed", "shoot_arrow", "coat":
			return load("res://scripts/rules/consumables.gd").execute(world, c, parts[0], parts[1], t)  # 물약·화살·코팅
		"throw_item":
			return Combat.throw_gear(world, c, parts[1], cell)
		"throw_weapon":
			return Combat.throw_weapon(world, c, parts[1], t)
		"spread_item":
			return Combat.spread_gear(world, c, parts[1], cell)
		"throw_potion":
			var item := RulesDB.get_entry("item", parts[1])
			if grid.distance(grid.cell_of(c), cell) > Combat.gear_throw_range(c, item):
				return {"ok": false, "reason": "너무 멀다"}
			if not Combat.spend(c, "action"):
				return {"ok": false, "reason": "행동이 없다"}
			Interact.take(world, parts[1], 1, c)
			EventBus.on_item_use.emit({"creature": c, "verb": "throw", "item": parts[1], "cell": cell, "target": t})  # 화면: 효과 전에
			Physics.throw_potion(grid, cell, item.get("effects", []), t, item)
			return {"ok": true}
	return {"ok": false, "reason": "모르는 행동"}


static func _dip_kind(world: Dictionary, c: Node) -> String:
	var grid: Node = world["grid"]
	for cell in preload("res://scripts/rules/area.gd").circle(null, grid.cell_of(c), 2):  # Combat.dip과 같은 3m(2칸 — 감사 P3)
		var sid: String = grid.surface_id(cell) if grid.in_bounds(cell) else ""
		if sid == "fire" or (sid != "" and RulesDB.get_entry("surface", sid).get("coats", "") != ""):
			return sid
	return ""


# ======================================================================
# 무기 액션(BG3 구조 참고 — data/rules/weapon_actions.json)
# ======================================================================

## 쥔 무기(근접·원거리 세트 주 무기)로 쓸 수 있는 무기 액션 ID. 그 무기에 숙련이 있어야 한다(BG3 — 보조 손 무기는 주지 않는다).
static func weapon_actions_for(c: Node) -> Array:
	var out: Array = []
	var learned: Array = c.get_meta("special_attacks", [])
	for wa: Dictionary in RulesDB.entries("weapon_action"):
		if wa.has("group") and not wa["id"] in learned:
			continue  # 기법·비전 사격은 배운 것만
		if _wa_weapon(c, wa["id"]) != "":
			out.append(wa["id"])
			if not wa.get("unlimited", false) and not wa.has("resource") and not c.resources.has(wa["id"]):
				c.resources[wa["id"]] = {"current": 1, "max": 1, "recharge": str(wa.get("recharge", "short"))}  # 짧은 휴식에 1회(캐릭터마다)
	return out


## 이 무기 액션에 쓸 무기(없으면 ""): 근접 세트 → 원거리 세트 순.
static func _wa_weapon(c: Node, key: String) -> String:
	var wa := RulesDB.get_entry("weapon_action", key)
	var wk := str(wa.get("weapon_kind", ""))
	if wa.has("group") and (wk == "" or str(wa.get("kind", "")) in ["self_buff", "ally_temp_hp", "passive", "command"]):
		return "-"  # 무기가 필요 없는 기법(회피 발놀림·재정비·반격·정밀·지휘)
	if str(wa.get("group", "")) == "gear" and str(wa.get("kind", "")) == "gear":
		return "-"
	for set_name: String in ["melee", "ranged"]:
		var wid: String = c.weapon_sets.get(set_name, {}).get("main", "")
		var gid := str(c.get_meta("gear_actions", {}).get(key, ""))
		if str(wa.get("group", "")) == "gear" and wid != gid and load("res://scripts/rules/equipment.gd").kind_of(gid) == "weapon":
			continue  # 장비 고유 무기 동작은 그 무기로만
		if wid == "":
			continue
		if wk != "":
			var ranged: bool = Combat.is_ranged_weapon(Combat.weapon_data(wid))
			if wa.has("weapon_prop") and not str(wa["weapon_prop"]) in Combat.weapon_data(wid).get("properties", []):
				continue  # 손목 튕기기: 교묘함 무기만(BG3)
			if wk == "any" or (wk == "melee" and not ranged) or (wk == "ranged" and ranged):
				return wid
			continue
		if ActionsWeapon._base_weapon(wid) in wa.get("weapons", []) and ActionsWeapon._proficient(c, wid):
			return wid
	return ""


## 기법·비전 사격 자원의 주사위(우월 주사위: 그 자원을 쓰는 기능의 dice_by_level 중 가장 큰 것 — 배틀 마스터 d8→d10, 무예 숙련 d6)
static func special_die(c: Node, resource_id: String) -> String:
	var best := "1d6"
	var best_avg := 0.0
	for fid: String in c.feature_data:
		var f: Dictionary = c.feature_data[fid]
		if str(f.get("resource", "")) != resource_id or not f.has("dice_by_level"):
			continue
		var lv: int = c.feature_level(fid)
		var pick := ""
		var pl := 0
		for k: String in f["dice_by_level"]:
			if lv >= int(k) and int(k) >= pl:
				pl = int(k)
				pick = str(f["dice_by_level"][k])
		var avg := float(pick.get_slice("d", 1)) if pick != "" else 0.0
		if avg > best_avg:
			best_avg = avg
			best = pick
	return best


## 무기 액션 DC(BG3) = 8 + 숙련 보너스 + 근력·민첩 중 높은 수정치 + dc_bonus. dc int·cha·dex면 8 + 숙련 + 그 능력.
## dc "hybrid"면 (그것 + 2)와 주문 내성 DC 중 높은 쪽(울리는 일격).
static func weapon_action_dc(c: Node, key: String) -> int:
	var wa := RulesDB.get_entry("weapon_action", key)
	var dc: int = 8 + c.proficiency_bonus + maxi(c.ability_mod("str"), c.ability_mod("dex")) + int(wa.get("dc_bonus", 0))
	if str(wa.get("dc", "weapon")) == "int":
		return 8 + c.proficiency_bonus + c.ability_mod("int")  # 비전 사격: 지능
	if str(wa.get("dc", "weapon")) in ["cha", "dex"]:
		return 8 + c.proficiency_bonus + c.ability_mod(str(wa["dc"]))  # 더러운 기술(BG3 — 매력, 모래 뿌리기는 민첩)
	if str(wa.get("dc", "weapon")) == "hybrid":
		var sdc: int = Spellcasting.spell_dc(c) if c.spellcasting_ability != "" else 0
		dc = maxi(dc + 2, sdc)
	return dc


## 레벨에 따라 커지는 피해 주사위(damage_by_level {"5": "2d4", "10": "3d4"} — 캐릭터 레벨, 소마법처럼)
static func _scaled_dice(c: Node, wa: Dictionary) -> String:
	var dice := str(wa["damage"])
	var pl := 0
	for k: String in wa.get("damage_by_level", {}):
		if c.level >= int(k) and int(k) > pl:
			pl = int(k)
			dice = str(wa["damage_by_level"][k])
	return dice


## 주문 두루마리(BG3 — bg3.wiki Scrolls): 누구나 읽는다(클래스 주문 목록과 상관없음).
static func can_read_scroll(_c: Node, item: Dictionary) -> bool:
	return not RulesDB.get_entry("spell", str(item.get("spell", ""))).is_empty()


## 두루마리 시전 능력(BG3): 클래스 시전 능력, 시전 능력이 없으면(전사·로그) 지능.
## (BG3는 멀티클래스면 가장 최근 클래스 — 클래스 얻은 순서를 기록하지 않아 주 시전 능력을 쓴다)
static func scroll_ability(c: Node) -> String:
	var ab := str(c.spellcasting_ability)
	return ab if ab != "" else "int"


## 두루마리로 한 번 시전: 슬롯 없이, 읽는 사람의 DC·공격 보너스로(BG3). 시전하면 두루마리가 사라진다.
static func read_scroll(world: Dictionary, c: Node, item_id: String, cell: Vector2i) -> Dictionary:
	var item := RulesDB.get_entry("item", item_id)
	if item.get("category", "") != "scroll" or Interact.count(world, item_id, c) <= 0:
		return {"ok": false, "reason": "두루마리가 없다"}
	if not can_read_scroll(c, item):
		return {"ok": false, "reason": "두루마리 주문이 없다"}
	var mod: int = c.ability_mod(scroll_ability(c))
	c.set_meta("scroll_cast", {"dc": 8 + c.proficiency_bonus + mod, "attack": c.proficiency_bonus + mod})  # BG3: 읽는 사람의 숙련 + 시전 능력
	var r: Dictionary = Spellcasting.cast(world, c, str(item["spell"]), cell, {"no_slot": true, "granted": true})  # 모르는 주문도(BG3 — 전사·로그도 읽는다)
	c.remove_meta("scroll_cast")
	if r.get("ok", false):
		Interact.take(world, item_id, 1, c)
	return r


static func sneak_dice(c: Node) -> int:
	var table: Dictionary = c.feature_data.get("sneak_attack", {}).get("dice_by_level", {"1": "1d6"})
	var best := 1
	var best_lv := 0
	for lv: String in table:
		if c.feature_level("sneak_attack") >= int(lv) and int(lv) > best_lv:
			best_lv = int(lv)
			best = int(str(table[lv]).get_slice("d", 0))
	return best


# ======================================================================
# 상시 발동(BG3 패시브 탭): 켜고 끄는 설정
# ======================================================================

## [{"id", "name": {ko,en}, "state": 표시 글, "desc"}] — 기능 데이터 toggle(상시 발동 설정)과 반응 설정
static func passives(c: Node) -> Array:
	var out: Array = []
	for fid: String in c.feature_data:
		var f: Dictionary = c.feature_data[fid]
		if not f.has("toggle"):
			continue
		var vals: Array = f["toggle"]["values"]
		var cur := str(c.options.get(fid, vals[0]["id"]))
		var name_of: Dictionary = vals[0]["name"]
		for v: Dictionary in vals:
			if str(v["id"]) == cur:
				name_of = v["name"]
		out.append({"id": fid, "name": f.get("name", {"ko": fid, "en": fid}), "state": name_of,
			"desc": f["toggle"].get("desc", {"ko": "", "en": ""})})
	if c.is_player_character:
		out.append(Nonlethal.passive(c))
	for r: String in c.known_reactions:
		var st: String = c.reaction_setting(r)
		out.append({"id": "reaction:" + r, "name": reaction_name(c, r),
			"state": REACTION_STATE.get(st, REACTION_STATE["auto"]),
			"desc": {"ko": "반응 설정(누를 때마다 자동 → 묻기 → 끄기).", "en": "Reaction setting (click: Auto → Ask → Off)."}})
	# 반응형 무기 액션(끈기): 쥔 무기가 주면 상시 설정에
	for wa: String in weapon_actions_for(c):
		var d := RulesDB.get_entry("weapon_action", wa)
		if str(d["cost"]) in ["reaction", "passive"]:
			var on := str(c.options.get(wa, "on")) == "on"
			out.append({"id": wa, "name": d["name"], "state": {"ko": "자동" if on else "끄기", "en": "Auto" if on else "Off"}, "desc": d["desc"]})
	return out


const REACTION_STATE := {"ask": {"ko": "묻기", "en": "Ask"}, "auto": {"ko": "자동", "en": "Auto"}, "off": {"ko": "끄기", "en": "Off"}}


## 반응 이름: 주문이면 주문 이름, 기능이면 기능 이름(코드에 이름 표를 두지 않는다)
static func reaction_name(c: Node, r: String) -> Dictionary:
	if r == "opportunity_attack":
		return {"ko": "기회 공격", "en": "Opportunity Attack"}
	var sp := RulesDB.get_entry("spell", r)
	if not sp.is_empty():
		return {"ko": sp["name"].get("ko") if sp["name"].get("ko") != null else sp["name"]["en"], "en": sp["name"]["en"]}
	if c.feature_data.has(r):
		return c.feature_data[r].get("name", {"ko": r, "en": r})
	if RulesDB.has_entry("weapon_action", r):
		return RulesDB.get_entry("weapon_action", r)["name"]  # 장비가 여는 반응(방패 치기)
	return {"ko": r, "en": r}


static func toggle_passive(c: Node, id: String) -> void:
	if id == "nonlethal":
		return Nonlethal.toggle(c)
	if id.begins_with("reaction:"):
		var r := id.trim_prefix("reaction:")
		c.reaction_settings[r] = {"auto": "ask", "ask": "off", "off": "auto"}.get(c.reaction_setting(r), "auto")  # BG3식 세 가지(2026-12-05)
		return
	if id.begins_with("wa_"):
		c.options[id] = "off" if str(c.options.get(id, "on")) == "on" else "on"  # 끈기 켜기·끄기
		return
	var f: Dictionary = c.feature_data.get(id, {})
	if not f.has("toggle"):
		return
	var mins: Dictionary = f.get("choice_min_level", {})
	var lv: int = c.feature_level(id)
	var ids: Array = f["toggle"]["values"].map(func(v: Dictionary) -> String: return str(v["id"])).filter(
		func(v: String) -> bool: return lv >= int(mins.get(v, 0)))  # 레벨이 안 된 선택지는 건너뛴다(교묘한 일격 14레벨 등)
	var cur := str(c.options.get(id, ids[0]))
	c.options[id] = ids[(ids.find(cur) + 1) % ids.size()]


static func _entity_action(world: Dictionary, c: Node, kind: String, cell: Vector2i, t: Node) -> Dictionary:
	var grid: Node = world["grid"]
	var inst := SpellUtil.find_entity(c, kind)
	if inst.is_empty():
		return {"ok": false, "reason": "주문이 끝났다"}
	var e: Dictionary = inst["entity"]
	var cost: String = ENTITY_ACTIONS[kind]["cost"]
	if not Combat.spend(c, cost):
		return {"ok": false, "reason": "비용이 없다"}
	var Summon := load("res://scripts/rules/effects/summon.gd")
	match kind:
		"spiritual_weapon":
			if t == null:
				return {"ok": false, "reason": "적을 골라야 한다"}
			var best := Vector2i(-1, -1)
			for dy in [-1, 0, 1]:
				for dx in [-1, 0, 1]:
					var n: Vector2i = grid.cell_of(t) + Vector2i(dx, dy)
					if grid.in_bounds(n) and grid.distance(n, e["cell"]) <= 4 and (best.x < 0 or grid.distance(n, e["cell"]) < grid.distance(best, e["cell"])):
						best = n
			if best.x < 0:
				return {"ok": false, "reason": "너무 멀다(4칸)"}
			e["cell"] = best
			return Summon.strike(world, c, inst, best, t)
		"flaming_sphere":
			var path: Array[Vector2i] = []
			var cur: Vector2i = e["cell"]
			for i in 6:
				if cur == cell:
					break
				var nxt := cur + Vector2i(signi(cell.x - cur.x), signi(cell.y - cur.y))
				if grid.blocks_movement(nxt):
					break
				cur = nxt
				path.append(cur)
				var hit: Node = grid.creature_at(cur)
				if hit != null and not hit.dead:
					var pushed: Variant = Spellcasting.push_ability(c, str(inst.get("spell", "")))
					var sdc2: int = Spellcasting.spell_dc(c)
					Spellcasting.pop_ability(c, pushed)
					Summon.sphere_burn(world, hit, inst, sdc2)
					break
			e["cell"] = cur
			if world.get("surfaces") != null and not path.is_empty():
				world["surfaces"].tile_damage(path, "fire")
			return {"ok": true, "path": path}
		"mage_hand":
			if grid.distance(grid.cell_of(c), cell) > 6:
				return {"ok": false, "reason": "6칸 안만"}
			e["cell"] = cell
			for tr: Dictionary in world.get("traps", []):
				if tr["state"] == "armed" and tr.get("found", false) and Vector2i(int(tr["cell"][0]), int(tr["cell"][1])) == cell:
					_show_hand(c, e)
					Interact.trigger(world, tr)
					return {"ok": true, "triggered": true}
			if not grid.object_at(cell).get("loot", {}).is_empty():
				return Interact.take_loot(world, c, cell, "", _show_hand(c, e))
			return {"ok": true}
	return {"ok": false}


## 보이지 않던 손이 무언가 건드리면 드러난다(짧은 휴식까지). 건드리기 전에 안 보였으면 true — 이번 짓은 아무도 못 본다.
static func _show_hand(c: Node, e: Dictionary) -> bool:
	var was: bool = e.get("unseen", false)
	if was:
		e["unseen"] = false
		c.set_meta("hand_seen", true)
	return was
