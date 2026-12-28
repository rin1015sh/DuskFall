extends RefCounted
## 몬스터 데이터(data/monsters/<id>.json) → Creature. /add-monster 변환 규칙(룰북 2·4·7단계).

const CreatureScript := preload("res://scripts/rules/creature.gd")

const SIZE_CELLS := {"tiny": 1, "small": 1, "medium": 1, "large": 2, "huge": 3, "gargantuan": 4}
## 재충전 → 고정 쿨다운(룰북 2단계): 5~6 → 3턴, 6 → 6턴
const RECHARGE_TURNS := {"5-6": 3, "6": 6}


static func spawn(id: String, team: String = "enemy") -> Node:
	var m := RulesDB.get_entry("monster", id)
	if m.is_empty():
		push_error("모르는 몬스터 '%s'" % id)
		return null
	var c: Node = CreatureScript.new()
	c.name = id
	c.display_name = m["name"].duplicate()
	c.team = team
	c.is_player_character = false
	c.size = m["size"]
	c.creature_type = m["creature_type"]
	c.abilities = m["abilities"].duplicate()
	c.proficiency_bonus = int(m["proficiency_bonus"])
	c.ac_base = int(m["ac"])
	c.hp_max = int(m["hp"])
	c.hp = c.hp_max
	c.speed_tiles = int(m["speed_tiles"])
	c.weight_kg = float(m["weight_kg"])
	if m.get("push_immune", false):
		c.caps.append("push_immune")  # 밀리지 않음(감사 D-14 — 보스를 절벽으로 밀어 즉사, 9단계 악용 3)
	c.darkvision_tiles = int(m.get("senses", {}).get("darkvision_tiles", 0))
	c.senses = ["darkvision"] if c.darkvision_tiles > 0 else []
	c.damage_resistances = m.get("resistances", []).duplicate()
	c.damage_vulnerabilities = m.get("vulnerabilities", []).duplicate()
	c.damage_immunities = m.get("immunities", []).duplicate()
	c.condition_immunities = m.get("condition_immunities", []).duplicate()
	c.save_overrides = m["saves"].duplicate()
	for s: String in m.get("skills", {}).keys():
		c.skill_bonuses[s] = int(m["skills"][s])
	c.features = []
	c.feature_hooks = {}
	for t: Dictionary in m.get("traits", []):
		c.features.append(t["id"])
		c.feature_data[t["id"]] = t
		if t.has("hook") and t.has("script"):
			if not c.feature_hooks.has(t["hook"]):
				c.feature_hooks[t["hook"]] = []
			c.feature_hooks[t["hook"]].append(t["script"])
	for b: Dictionary in m.get("bonus_actions", []):
		c.features.append(b["id"])
		c.feature_data[b["id"]] = b
	c.set_meta("monster", m)
	if m.get("hover", false):
		load("res://scripts/rules/monster_traits.gd").take_off(c)
	# 들고 있는 무기(행동 id가 무기 데이터에 있는 것 — 시미터·단궁 등)는 소지품에: 시체에서 주울 수 있다(BG3, changes.md 2026-11-30).
	# 물기·할퀴기 같은 자연 공격은 무기가 아니라 빠진다.
	for a: Dictionary in m.get("actions", []):
		var aid := str(a.get("id", ""))
		if RulesDB.has_entry("weapon", aid) and not c.inventory.has(aid):
			c.inventory[aid] = 1
	c.set_meta("cells", SIZE_CELLS.get(m["size"], 1))
	c.set_meta("art", m.get("art", {}))
	c.attacks_per_action = int(m.get("multiattack", {}).get("count", 1))
	c.weapon_sets = {"melee": {"main": "", "off": ""}, "ranged": {"main": ""}}
	c.known_reactions = ["opportunity_attack"]
	c.sight_tiles = int(m.get("sight_cone_tiles", 8))
	c.faction = str(m.get("kin", id))  # 검사·궁수로 나뉜 무리는 한패다(kin)
	_spellcasting(c, m.get("spellcasting", {}))
	c.reset_turn()
	return c


## 몬스터 주문 시전(SRD 5.2.1 Spellcasting 행동 — 슬롯 없이 하루 횟수): 데이터 spellcasting
##   {ability, dc?, attack?, at_will: [주문], uses: [{id, per_day, spells: [주문], cost?: "bonus_action"}]}
## at_will = 횟수 없이(메타 at_will), uses = 긴 휴식마다 per_day회 — 묶음 하나를 여러 주문이 나눠 씀(Divine Aid 3/Day). cost bonus_action = 보너스 행동으로.
## dc·attack은 원문이 공식(8 + 숙련 + 능력)과 다를 때만.
static func _spellcasting(c: Node, sc: Dictionary) -> void:
	if sc.is_empty():
		return
	c.spellcasting_ability = str(sc.get("ability", "int"))
	var at_will: Array = []
	for sid: String in sc.get("at_will", []):
		if RulesDB.has_entry("spell", sid):
			at_will.append(sid)
			if not c.spells.has(sid):
				c.spells.append(sid)
	c.set_meta("at_will", at_will)
	var pool := {}
	var bonus: Array = []
	for u: Dictionary in sc.get("uses", []):
		var res := "innate_" + str(u["id"])
		c.resources[res] = {"current": int(u["per_day"]), "max": int(u["per_day"]), "recharge": "long"}
		for sid: String in u.get("spells", []):
			if not RulesDB.has_entry("spell", sid):
				continue
			pool[sid] = res
			if not c.spells.has(sid):
				c.spells.append(sid)
			if str(u.get("cost", "")) == "bonus_action":
				bonus.append(sid)
	c.set_meta("innate_pool", pool)
	if not bonus.is_empty():
		c.set_meta("bonus_action_spells", bonus)
	if sc.has("dc"):
		c.set_meta("monster_spell_dc", int(sc["dc"]))
	if sc.has("attack"):
		c.set_meta("monster_spell_attack", int(sc["attack"]))
	for sid: String in c.spells:
		if str(RulesDB.get_entry("spell", sid).get("cast", {}).get("cost", "")) == "reaction" and not sid in c.known_reactions:
			c.known_reactions.append(sid)


static func actions(c: Node) -> Array:
	var all: Array = c.get_meta("monster", {}).get("actions", []) if c.has_meta("monster") else []
	if all.any(func(a: Dictionary) -> bool: return a.get("not_while_holding", false)) and load("res://scripts/rules/monster_traits.gd").holding(c):
		all = all.filter(func(a: Dictionary) -> bool: return not a.get("not_while_holding", false))
	if c.has_flag("disarmed"):
		return all.filter(func(a: Dictionary) -> bool:  # 무기 놓침: 무기 이름의 공격은 못 쓴다
			return not (a.get("type", "") == "attack" and RulesDB.has_entry("weapon", str(a["id"]))))
	return all


static func action(c: Node, id: String) -> Dictionary:
	for a: Dictionary in actions(c):
		if a["id"] == id:
			return a
	return {}


## 행동 정의 → Resolver.attack 공격 정의. use = "melee" | "ranged"(근접·투척 겸용 무기)
static func to_attack(a: Dictionary, use: String = "") -> Dictionary:
	var kind: String = a.get("kind", "melee")
	if kind == "both":
		kind = use if use != "" else "melee"
	var rng: Variant = a.get("range_tiles", [a.get("reach_tiles", 1), a.get("reach_tiles", 1)])
	return {"name": str(a["name"].get("ko", a["name"]["en"])), "bonus": int(a["bonus"]), "kind": kind, "weapon": true, "monster_action": a["id"],
		"damage": a["damage"].duplicate(true), "extra_if_advantage": a.get("extra_if_advantage", []).duplicate(true),
		"properties": ["reach"] if int(a.get("reach_tiles", 1)) >= 2 else [],
		"reach_tiles": int(a.get("reach_tiles", 1)),
		"range_tiles": rng if kind == "ranged" else [int(a.get("reach_tiles", 1)), int(a.get("reach_tiles", 1))]}


## 근접 도달(기회 공격용): 근접 행동 중 가장 긴 도달
static func melee_reach(c: Node) -> int:
	var best := 0
	for a: Dictionary in actions(c):
		if a["type"] == "attack" and a.get("kind", "melee") in ["melee", "both"]:
			best = maxi(best, int(a.get("reach_tiles", 1)))
	return best
