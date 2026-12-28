extends RefCounted
## 장비의 조건부 효과(2026-12-25 — 마법 물품의 '생략' 효과를 모두 데이터로 채운 장치). 아이템 이름은 코드에 적지 않는다.
## items.json "equip"에 더하는 키:
##   modifiers[].when: ["bloodied", …] — 모두 맞을 때만 드는 수정치(Creature.modifier_entries가 holds로 거른다)
##   strikes: [{"if": {조건}, "attack": 1 | "1d4", "crit": 1, "advantage": true}] — 이 무기(무기 아닌 장비는 모든 공격)의 명중·치명타 눈
##   on_hit·on_weapon_hit[].if — 조건이 맞을 때만(item_riders.gd), 아래 효과 종류도 모두 쓸 수 있다
##   procs: [{"on": 사건, "if": {조건}, "per": "turn"|"short"|"long", "chance": %, "react": 반응 id, "to": 대상, "do": [효과]}]
##     사건: hit crit miss(내 공격) · hit_taken missed_by(나를 노린 공격) · deal(피해를 줌) damaged(피해를 받음) · kill · down(내 HP 0 — 버티기)
##           save_ok save_fail(내 내성) · foe_saved foe_failed(내 주문에 대한 내성) · heal_other · cast · inflicted got_condition
##           incoming(피해가 들어오기 직전 — 한 종류씩) · steal(훔침)
##           turn_start turn_end · near_turn(범위 안 생물의 턴 시작, "near": 칸) · dash · feature · combat_start
##   reduce: [{"types": ["slashing"…] | "all", "amount": n, "when": […]}] — 받는 피해 줄이기(피해 한 번마다)
##   gear_aura: {"tiles": n, "foes"|"allies": {"types": [생물 종류], "resist"|"vulnerable": [피해]}}
##   weapon: 이 무기의 성질 {finesse, thrown, spell_ability, damage_type, add_mod, double_mod, reroll_low, ignore_resistance[], returns, object_crit, object_damage}
##   damage_bonus: [{"types": [피해], "amount": n | "@cha", "cantrip": true}] — 내가 주는 그 피해 +n(피해 한 번마다)
##   impose: [조건] — 내가 강요하는 내성에 불리를 건다({school, conds, weapon_action, breath, self…})
##   resource_bonus: {자원: n} · ability_cap: {능력: 상한} · light: {bright, dim} · actions: [무기 액션 id(group gear — gear_actions.gd)]
##   parts: [{"requires": {hand, no_armor, no_shield, off_empty}, …같은 키}] — 조건 따로 붙는 묶음
## 조건 {"self": [상태시험], "foe": [상태시험], "kind": melee|ranged|unarmed|weapon|spell, "types": [피해], "adv", "magic", "melee_range", "thrown",
##       "school", "conc", "healing", "conds": [상태 id], "features": [기능 id], "min_level", "offhand"}. 상태시험은 앞에 "!"를 붙이면 반대.
##       "smite"(강타 주문), "unseen"(숨거나 투명한 채), "sneak"(암습), "reaction"(반응 공격), "resource", "min_damage"}
## 효과의 "to": self · foe · allies:N(나 빼고) · party:N(나 포함) · foes:N(내 둘레) · near_foe:N(그 적 둘레 적) · all_near_foe:N(누구든) · line:N(상대 쪽 직선 적)
## 주사위 글의 @cha·@prof·@spell·@level은 그 생물의 수정치로 바뀐다.

const Equipment := preload("res://scripts/rules/equipment.gd")
const Fx := preload("res://scripts/rules/item_fx.gd")
const SIZES := ["tiny", "small", "medium", "large", "huge", "gargantuan"]
const PHYSICAL := ["bludgeoning", "piercing", "slashing"]
## 발동 효과가 또 발동을 부르는 깊이(되튀기 막기)
const MAX_DEPTH := 2
## 상대가 적일 때만 드는 사건
const FOE_EVENTS := ["hit", "crit", "miss", "hit_taken", "missed_by", "deal", "damaged", "kill", "save_ok", "foe_saved", "foe_failed", "inflicted"]
static var _depth := 0



## 본모습을 숨기고 있나(변장·변신 — 장비 조건, 절도 목격, 수배가 같이 쓴다)
static func disguised(c: Node) -> bool:
	return c.has_meta("disguised") or c.has_meta("beast_form") or _under_spell(c, ["disguise_self", "alter_self", "polymorph"])


static func _r() -> Variant:
	return load("res://scripts/rules/resolver.gd")


static func world() -> Dictionary:
	var rq: Node = EventBus.reaction_queue
	return rq.world if rq != null and is_instance_valid(rq) else {}


static func _grid() -> Node:
	return world().get("grid")


## 장비를 걸칠 때 한 번 모아 둔다(Equipment.apply_to). 없으면 메타를 지워 판정마다 드는 값이 0이다.
static func prepare(c: Node, slots: Dictionary) -> void:
	var procs: Array = []
	var strikes: Array = []
	var reduce: Array = []
	var aura: Array = []
	var boost: Array = []
	var impose_l: Array = []
	var whiles: Array = []
	var riders: Array = []
	var acts := {}
	for row: Array in Equipment.active_effects(slots):
		var eq: Dictionary = row[1]
		var id := str(row[2].get("id", slots.get(row[0], "")))
		var weapon := Equipment.kind_of(id) == "weapon"
		var base := {"item": id, "slot": str(row[0]), "weapon": weapon}
		var n := 0
		for p: Dictionary in eq.get("procs", []):
			procs.append(base.merged({"p": p, "key": "gear_%s_%s%d" % [id, str(eq.get("part", "")), n]}))
			n += 1
		for s: Dictionary in eq.get("strikes", []):
			strikes.append(base.merged({"p": s}))
		reduce.append_array(eq.get("reduce", []))
		boost.append_array(eq.get("damage_bonus", []))
		impose_l.append_array(eq.get("impose", []))
		for a: String in eq.get("actions", []):
			acts[a] = id
		if eq.has("while"):
			whiles.append(eq["while"])
		if eq.has("spell_rider"):
			riders.append(eq["spell_rider"])
		if eq.has("gear_aura"):
			aura.append(eq["gear_aura"])
	for pair: Array in [["gear_procs", procs], ["gear_strikes", strikes], ["gear_reduce", reduce], ["gear_aura", aura], ["gear_boost", boost], ["gear_impose", impose_l],
			["gear_while", whiles], ["gear_spell_rider", riders]]:
		if not (pair[1] as Array).is_empty():
			c.set_meta(pair[0], pair[1])
		elif c.has_meta(pair[0]):
			c.remove_meta(pair[0])
	c.set_meta("gear_actions", acts)
	if not acts.is_empty():
		c.set_meta("special_attacks", c.get_meta("special_attacks", []) + acts.keys())


## 휴식으로 차는 발동 횟수(생성기가 자원을 만든 뒤 부른다) + 장비가 늘리는 자원.
static func add_resources(c: Node, slots: Dictionary) -> void:
	for row: Dictionary in c.get_meta("gear_procs", []):
		var per := str(row["p"].get("per", ""))
		if per in ["short", "long"]:
			c.resources[row["key"]] = {"current": 1, "max": 1, "recharge": per}
	for key: String in c.get_meta("gear_actions", {}):  # 노래·비명처럼 횟수를 함께 쓰는 장비 행동
		var wa := RulesDB.get_entry("weapon_action", key)
		var rid := str(wa.get("resource", ""))
		if rid.begins_with("wa_g_") and not c.resources.has(rid):
			c.resources[rid] = {"current": 1, "max": 1, "recharge": str(wa.get("recharge", "short"))}
	for row: Array in Equipment.active_effects(slots):
		for id: String in row[1].get("resource_bonus", {}):
			if c.resources.has(id):
				for k: String in ["current", "max"]:
					c.resources[id][k] = int(c.resources[id][k]) + int(row[1]["resource_bonus"][id])


## 장비가 여는 반응(방패 치기 등 — procs "react"): 반응 설정 목록에 뜬다.
static func reactions(c: Node) -> Array:
	var out: Array = []
	for row: Dictionary in c.get_meta("gear_procs", []):
		if row["p"].has("react") and not str(row["p"]["react"]) in out:
			out.append(str(row["p"]["react"]))
	return out


## "while": {"when": [상태시험], "caps": [...], "condition_immunities": [...]} — 조건이 맞는 동안만 드는 능력 태그·면역(집중 중 넘어지지 않기).
static func while_has(c: Node, key: String, id: String) -> bool:
	for w: Dictionary in c.get_meta("gear_while", []):
		if id in w.get(key, []) and holds(c, w["when"]):
			return true
	return false


# ======================================================================
# 조건
# ======================================================================

## 상태시험이 모두 맞는가.
static func holds(c: Node, tests: Array, item: String = "") -> bool:
	for t: String in tests:
		var want := not t.begins_with("!")
		if _test(c, t.trim_prefix("!"), item) != want:
			return false
	return true


static func _test(c: Node, t: String, item: String) -> bool:
	var arg := t.get_slice(":", 1) if ":" in t else ""
	match t.get_slice(":", 0):
		"bloodied":
			return c.hp * 2 <= c.hp_max
		"wounded":
			return c.hp < c.hp_max
		"concentrating":
			return not c.concentration.is_empty()
		"obscured":
			return obscured(c)
		"hidden":
			return c.has_condition("invisible")
		"cond":
			return Array(arg.split("|")).any(func(x: String) -> bool: return c.has_condition(x))
		"type":
			return str(c.creature_type) in arg.split("|")
		"size":
			return SIZES.find(str(c.size)) >= SIZES.find(arg)
		"species":
			return str(c.get_meta("spec", {}).get("species", c.get_meta("species", ""))) in arg.split("|")
		"cap":
			return c.has_cap(arg)
		"crowded":
			return _adjacent_foes(c) >= int(arg)
		"not_acted":
			return c.has_meta("not_acted_yet")
		"unarmored":
			return str(c.get_meta("armor", "")) == "" and not bool(c.get_meta("shield", false))
		"off_empty":
			return c.weapon("off") == "" and not bool(c.get_meta("shield", false))
		"beast_form":
			return c.has_meta("beast_form") or c.has_condition("wild_shaped")
		"disguised":
			return disguised(c)
		"temp_hp":
			return c.temp_hp > 0
		"spell":
			return _under_spell(c, arg.split("|"))
		"surface":
			var g := _grid()
			return g != null and g.has_creature(c) and g.surface_id(g.cell_of(c)) in arg.split("|")
		"pact":
			var base := str(Equipment.base_of(item))
			return c.has_cap("pact_blade") or c.has_cap("weapon_bond") or (c.has_meta("hexed_weapon") and str(c.get_meta("hexed_weapon")) == base)
		"res":
			return c.resources.has(arg)
		"casting":
			return c.has_meta("casting_spell")
		"castspell":
			return str(c.get_meta("casting_spell", "")) in arg.split("|")
		"shillelagh":
			return c.has_meta("shillelagh")
		"monster":
			return str(c.get_meta("monster", "")) in arg.split("|")
		"shapechanger":
			return c.has_meta("beast_form") or c.has_condition("wild_shaped") or "shapechanger" in c.get_meta("tags", [])
		"hit_foe":
			return bool(c.turn.get("gear_hit", false))
	return false


## 가려짐: 어스름·어둠이거나 안개·연기 속.
static func obscured(c: Node) -> bool:
	var g := _grid()
	if g == null or not g.has_creature(c):
		return false
	var at: Vector2i = g.cell_of(c)
	if g.light_at(at) != g.Light.BRIGHT:
		return true
	var cl: String = g.cloud_id(at)
	return cl != "" and str(RulesDB.get_entry("surface", cl).get("obscurity", "")) != ""


static func _adjacent_foes(c: Node) -> int:
	var g := _grid()
	if g == null or not g.has_creature(c):
		return 0
	var n := 0
	for o: Node in g.creatures():
		if o != c and not o.dead and o.is_hostile_to(c) and not o.is_incapacitated() and g.distance_between(c, o) <= 1:
			n += 1
	return n


static func _under_spell(c: Node, ids: Array) -> bool:
	for inst: Dictionary in load("res://scripts/rules/spellcasting.gd").instances.values():
		if str(inst["spell"]) in ids and (inst.get("targets", []).has(c) or is_same(inst["caster"], c)):
			return true
	return false


## 발동·명중 조건. info: {"foe": 상대, "atk": 공격 정의, "mode": 유리 1, "types": [피해], "magic", "spell": 주문 데이터, "conds", "feature"}
static func fits(c: Node, cond: Dictionary, info: Dictionary, item: String = "") -> bool:
	if cond.is_empty():
		return true
	var atk: Dictionary = info.get("atk", {})
	if cond.has("self") and not holds(c, cond["self"], item):
		return false
	if cond.has("foe"):
		var f: Variant = info.get("foe")
		if not (f is Node) or not holds(f, cond["foe"]):
			return false
	match str(cond.get("kind", "")):
		"melee", "ranged":
			if str(atk.get("kind", "")) != str(cond["kind"]) or not atk.get("weapon", false):
				return false
		"unarmed":
			if str(atk.get("weapon_id", "")) != "unarmed":
				return false
		"weapon":
			if not atk.get("weapon", false):
				return false
		"spell":
			if not atk.has("spell") and not info.has("spell") and not info.get("magic", false):
				return false
	if cond.get("adv", false) and int(info.get("mode", 0)) <= 0:
		return false
	if cond.get("magic", false) and not info.get("magic", false):
		return false
	if cond.get("thrown", false) and not atk.get("thrown", false):
		return false
	if cond.get("offhand", false) and str(atk.get("hand", "main")) != "off":
		return false
	if cond.get("melee_range", false) and int(info.get("distance", 1)) > 1:
		return false
	if cond.has("types") and not (cond["types"] as Array).any(func(t: String) -> bool: return t in info.get("types", [])):
		return false
	if cond.get("smite", false) and str(_spell_of(c, info).get("script", "")) != "smite_attack":
		return false
	if cond.has("resource") and str(info.get("resource", "")) != str(cond["resource"]):
		return false
	if cond.has("min_damage") and int(info.get("total", 0)) < int(cond["min_damage"]):
		return false
	for flag: String in ["weapon_action", "breath", "sneak", "unseen", "reaction"]:
		if cond.get(flag, false) and not info.get(flag, false):
			return false
	if cond.has("abilities") and not str(info.get("ability", "")) in cond["abilities"]:
		return false
	if cond.get("no_dis", false) and int(info.get("mode", 0)) < 0:
		return false
	if cond.has("conds") and not (cond["conds"] as Array).any(func(t: String) -> bool: return t in info.get("conds", [])):
		return false
	if cond.has("features") and not str(info.get("feature", "")) in cond["features"]:
		return false
	if cond.has("spells") and not str(_spell_of(c, info).get("id", "")) in cond["spells"]:
		return false
	if cond.has("school") and str(_spell_of(c, info).get("school", "")) != str(cond["school"]):
		return false
	if cond.get("conc", false) and not bool(_spell_of(c, info).get("concentration", false)):
		return false
	if cond.has("min_level") and int(info.get("spell", {}).get("level", 0)) < int(cond["min_level"]):
		return false
	return true


static func _spell_of(c: Node, info: Dictionary) -> Dictionary:
	var sp: Dictionary = info.get("spell", {})
	return sp if not sp.is_empty() else RulesDB.get_entry("spell", str(c.get_meta("casting_spell", "")))


## 명중 결과(res)에서 조건이 보는 것들.
static func attack_info(res: Dictionary) -> Dictionary:
	var atk: Dictionary = res["attack"]
	return {"atk": atk, "mode": int(res.get("mode", 0)), "distance": int(res.get("distance", 1)), "magic": atk.has("spell"),
		"unseen": bool(res.get("attacker_unseen", false)), "sneak": res.has("sneak_attack"), "reaction": bool(atk.get("opportunity", false))}


# ======================================================================
# 명중·피해
# ======================================================================

static func _strike_rows(attacker: Node, target: Node, atk: Dictionary, mode: int) -> Array:
	var out: Array = []
	for row: Dictionary in attacker.get_meta("gear_strikes", []):
		if row["weapon"] and str(atk.get("item_id", "")) != row["item"]:
			continue
		if fits(attacker, row["p"].get("if", {}), {"foe": target, "atk": atk, "mode": mode, "reaction": bool(atk.get("opportunity", false))}, row["item"]):
			out.append(row["p"])
	return out


## 내가 건 주문(축복)이 닿은 동료의 명중에 얹는 주사위(spell_rider: {"spell", "strike": {if, attack}}).
static func _rider_dice(attacker: Node, target: Node, atk: Dictionary) -> Array:
	var out: Array = []
	for inst: Dictionary in load("res://scripts/rules/spellcasting.gd").instances.values():
		var by: Variant = inst["caster"]
		if by is Node and is_instance_valid(by) and by.has_meta("gear_spell_rider") and inst.get("targets", []).has(attacker):
			for r: Dictionary in by.get_meta("gear_spell_rider"):
				if str(r["spell"]) == str(inst["spell"]) and fits(attacker, r["strike"].get("if", {}), {"foe": target, "atk": atk}):
					out.append(str(r["strike"]["attack"]))
	return out


## 유리·불리와 고정 명중 보너스(판정 준비 — 미리보기에서도 부르므로 아무것도 바꾸지 않는다).
static func attack_setup(attacker: Node, target: Node, atk: Dictionary, res: Dictionary) -> void:
	if attacker.has_meta("gear_strikes"):
		for s: Dictionary in _strike_rows(attacker, target, atk, 0):
			if s.get("advantage", false):
				res["advantage"].append("장비")
			if typeof(s.get("attack")) in [TYPE_INT, TYPE_FLOAT]:
				res["attack_bonus"] += int(s["attack"])
	for m in attacker.modifier_entries():
		if m["effect"]["type"] == "modify" and m["effect"]["stat"] == "attack_flat":
			res["attack_bonus"] += int(m["effect"].get("add", 0))  # 번개 충전 +1, 빛나는 구 −1(남은 턴마다)


static func strike_dice(attacker: Node, target: Node, atk: Dictionary, mode: int) -> int:
	var total := 0
	if attacker.has_meta("gear_strikes"):
		for s: Dictionary in _strike_rows(attacker, target, atk, mode):
			if s.get("attack") is String:
				total += int(Dice.roll(expr(attacker, s["attack"]), "장비 명중")["total"])
	for d: String in _rider_dice(attacker, target, atk):
		total += int(Dice.roll(d, "장비 명중")["total"])
	return total


static func strike_avg(attacker: Node, target: Node, atk: Dictionary, mode: int) -> float:
	var total := 0.0
	if attacker.has_meta("gear_strikes"):
		for s: Dictionary in _strike_rows(attacker, target, atk, mode):
			if s.get("attack") is String:
				total += float(load("res://scripts/rules/dice_expr.gd").stats(expr(attacker, s["attack"])).get("avg", 0.0))
	for d: String in _rider_dice(attacker, target, atk):
		total += float(load("res://scripts/rules/dice_expr.gd").stats(d).get("avg", 0.0))
	return total


## 내가 주는 피해 더하기(원소·소마법). 발동으로 생긴 피해(gear)에는 붙지 않는다.
static func boost(src: Variant, raw: Dictionary, opts: Dictionary) -> void:
	if not (src is Node) or not src.has_meta("gear_boost") or opts.get("gear", false):
		return
	for b: Dictionary in src.get_meta("gear_boost"):
		if not holds(src, b.get("when", [])):
			continue
		if b.get("cantrip", false) and (not src.has_meta("casting_spell") or int(RulesDB.get_entry("spell", str(src.get_meta("casting_spell"))).get("level", 0)) != 0):
			continue
		for t: String in raw:
			if int(raw[t]) > 0 and (not b.has("types") or t in b["types"]):
				raw[t] = int(raw[t]) + int(expr(src, str(b["amount"])))
				break


## 내성 준비: 주문·마법에 대한 내성 +N(stat save_vs_magic), 강요한 쪽 장비의 불리(impose).
static func save_setup(c: Node, opts: Dictionary, res: Dictionary) -> void:
	if res["magic"]:
		for m in c.modifier_entries():
			if m["effect"]["type"] == "modify" and m["effect"]["stat"] == "save_vs_magic":
				res["bonus"] += int(m["effect"].get("add", 0))
	var src: Variant = opts.get("source")
	if src is Node and src != c and src.has_meta("gear_impose"):
		var info := {"foe": c, "magic": res["magic"], "conds": opts.get("against_conditions", []), "ability": res["ability"],
			"weapon_action": opts.get("weapon_action", false), "breath": opts.get("breath", false),
			"spell": RulesDB.get_entry("spell", str(src.get_meta("casting_spell", "")))}
		for i: Dictionary in src.get_meta("gear_impose"):
			if fits(src, i, info):
				res["disadvantage"].append("장비")
				break


static func crit_bonus(attacker: Node, target: Node, atk: Dictionary) -> int:
	var n := 0
	if attacker.has_meta("gear_strikes"):
		for s: Dictionary in _strike_rows(attacker, target, atk, 0):
			n += int(s.get("crit", 0))
	return n


## 받는 피해 줄이기: raw {종류: 양}을 고친다(저항보다 먼저).
static func reduce(target: Node, raw: Dictionary) -> void:
	if target.has_meta("gear_procs"):
		for t: String in raw:
			if fire("incoming", target, {"types": [t], "raw": raw, "total": int(raw[t])}):
				break  # 원소 흡수: 들어오기 직전
	var rows: Array = target.get_meta("gear_reduce", []).duplicate()
	for a in target.active_conditions():
		var per := int(a["def"].get("reduce_per_turn", 0))
		if per > 0:
			rows.append({"types": PHYSICAL, "amount": per * maxi(1, int(a["instance"].get("turns_left", 1)))})  # 역장 전도
	for r: Dictionary in rows:
		if not holds(target, r.get("when", [])):
			continue
		var left := int(r["amount"])
		for t: String in raw.keys():
			if left > 0 and (str(r["types"]) == "all" or t in r["types"]):
				var cut := mini(left, int(raw[t]))
				raw[t] = int(raw[t]) - cut
				left -= cut


## 둘레 오라(gear_aura)가 이 생물에게 주는 저항·취약(want "resist"|"vulnerable").
static func aura_types(c: Node, want: String) -> Array:
	var g := _grid()
	if g == null or not g.has_creature(c):
		return []
	var out: Array = []
	for o: Node in g.creatures():
		if o == c or not o.has_meta("gear_aura") or o.dead or o.is_incapacitated():
			continue
		for a: Dictionary in o.get_meta("gear_aura"):
			var side: Dictionary = a.get("foes" if o.is_hostile_to(c) else "allies", {})
			if side.has(want) and g.distance_between(o, c) <= int(a["tiles"]) and (not side.has("types") or str(c.creature_type) in side["types"]):
				out.append_array(side[want])
	return out


# ======================================================================
# 발동
# ======================================================================

## 사건 하나: c의 장비 발동을 모두 본다. 발동했으면 true.
static func fire(on: String, c: Variant, info: Dictionary = {}) -> bool:
	if not (c is Node) or not is_instance_valid(c) or not c.has_meta("gear_procs") or _depth >= MAX_DEPTH or c.dead:
		return false
	if c.hp <= 0 and on != "down":
		return false
	var other: Variant = info.get("foe")
	if other is Node and on in FOE_EVENTS and not other.is_hostile_to(c):
		return false  # 아군의 실수(범위 주문 등)에는 앙갚음하지 않는다
	var any := false
	for row: Dictionary in c.get_meta("gear_procs"):
		var p: Dictionary = row["p"]
		if str(p["on"]) != on:
			continue
		if row["weapon"] and on in ["hit", "crit", "miss"] and str(p.get("scope", "this")) == "this" \
				and str(info.get("atk", {}).get("item_id", "")) != row["item"]:
			continue
		if not fits(c, p.get("if", {}), info, row["item"]):
			continue
		if p.has("chance") and Dice.die(100) > int(p["chance"]):
			continue
		match str(p.get("per", "")):
			"turn":
				var used: Array = c.turn.get("item_rider_used", [])
				var ukey := str(p.get("group", row["key"]))  # group: 둘 중 하나만(회복 또는 기세)
				if ukey in used:
					continue
				used.append(ukey)
				c.turn["item_rider_used"] = used
			"short", "long":
				if c.resource(row["key"]) <= 0:
					continue
		if p.has("react"):
			var rq: Node = EventBus.reaction_queue
			if rq == null or not is_instance_valid(rq):
				continue
			var foe: Variant = info.get("foe")
			any = rq.offer(c, str(p["react"]), {"attacker": foe}, func() -> void:
				c.turn["reaction"] = int(c.turn.get("reaction", 1)) - 1
				_pay_and_run(c, row, info)) or any
			continue
		_pay_and_run(c, row, info)
		any = true
	return any


static func _pay_and_run(c: Node, row: Dictionary, info: Dictionary) -> void:
	var p: Dictionary = row["p"]
	if str(p.get("per", "")) in ["short", "long"]:
		c.spend_resource(row["key"])
	_go(c, p["do"], info, str(p.get("to", "foe")), row["item"])


## 효과를 부르는 단 하나의 길: 발동 효과가 또 발동을 부르는 깊이를 센다.
static func _go(c: Node, list: Array, info: Dictionary, to: String, item: String = "") -> void:
	_depth += 1
	Fx.run(c, list, info, to, item)
	_depth -= 1


static func expr(c: Node, dice: String) -> String:
	return Fx.expr(c, dice)


# ======================================================================
# 사건 모음 — 엔진이 부르는 짧은 창구
# ======================================================================

## 명중이 정해진 뒤, 피해를 굴리기 전: 쌓인 상태를 터뜨려 피해를 더한다.
static func before_damage(res: Dictionary) -> void:
	if res["attacker"].has_meta("gear_procs") and res["target"].is_hostile_to(res["attacker"]):
		res["attacker"].turn["gear_hit"] = true
	_stack_rules(res["attacker"], res["target"], res["attack"], res)


## 공격이 다 끝난 뒤(피해까지).
static func after_attack(res: Dictionary) -> void:
	var a: Node = res["attacker"]
	var t: Node = res["target"]
	var atk: Dictionary = res["attack"]
	var info := attack_info(res)
	var mine := info.merged({"foe": t})
	var theirs := info.merged({"foe": a})
	if res["hit"]:
		fire("hit", a, mine)
		if res["crit"]:
			fire("crit", a, mine)
		fire("hit_taken", t, theirs)
	else:
		fire("miss", a, mine)
		fire("missed_by", t, theirs)
	for cond: Dictionary in a.conditions.duplicate():
		_drain(a, cond, "drain_on_attack")


## 쏜 공격을 되돌리는 껍질(상태 플래그 reflect_projectiles): 맞은 원거리 공격이 빗나가고 쏜 이에게 돌아간다.
static func deflect(res: Dictionary) -> void:
	if res["hit"] and str(res["attack"].get("kind", "")) == "ranged" and res["target"].has_flag("reflect_projectiles"):
		res["hit"] = false
		res["crit"] = false
		res["reflected"] = true
		Dice.log_text("%s: 쏜 공격을 되돌렸다" % res["target"].label())
		_go(res["target"], [{"type": "reflect"}], {"foe": res["attacker"], "atk": res["attack"]}, "foe")


## 다음 주문 하나를 슬롯 없이(상태 정의 free_slot {"school"?}) — 그 상태 id, 없으면 "".
static func free_slot(c: Node, spell: Dictionary) -> String:
	if int(spell.get("level", 0)) < 1:
		return ""
	for x in c.active_conditions():
		if x["def"].has("free_slot") and str(x["def"]["free_slot"].get("school", spell.get("school", ""))) == str(spell.get("school", "")):
			return str(x["id"])
	return ""


## 한 칸 움직일 때마다(Combat.move): 파열 — 움직이면 피해(상태 정의 step_damage), 어둠의 저주(shade_damage).
static func on_step(c: Node) -> void:
	for x in c.active_conditions():
		var md: Dictionary = x["def"].get("step_damage", {})
		if not md.is_empty() and not c.dead:
			_r().apply_damage(c, [{"amount": int(md["amount"]), "damage_type": str(md["damage_type"])}], {"gear": true})
	_shade(c)


## 그늘에서 다치는 저주: 가려진 칸에 들어가거나 거기서 턴을 시작하면(턴당 한 번).
static func _shade(c: Node) -> void:
	if c.dead or c.turn.get("shade_hit", false):
		return
	for x in c.active_conditions():
		var sd: Dictionary = x["def"].get("shade_damage", {})
		if not sd.is_empty() and obscured(c):
			c.turn["shade_hit"] = true
			_r().apply_damage(c, [{"amount": int(Dice.roll(str(sd["dice"]), str(x["id"]))["total"]), "damage_type": str(sd["damage_type"])}], {"gear": true})
			return


## 쌓이는 상태의 한계(BG3 — 번개 충전·역장 전도·열기): 상태 정의 "burst"가 정한다.
##   burst: {"at": 5, "on": "hit"|"melee_hit_taken"|"weapon_hit", "dice"|"per_turn_damage", "damage_type", "tiles"}
static func _stack_rules(a: Node, t: Node, atk: Dictionary, res: Dictionary) -> void:
	for x in a.active_conditions():
		var b: Dictionary = x["def"].get("burst", {})
		var left := int(x["instance"].get("turns_left", 0))
		if b.is_empty() or left < int(b.get("at", 1)) or not str(b.get("on", "")) in ["hit", "weapon_hit"]:
			continue
		if b["on"] == "weapon_hit" and not atk.get("weapon", false):
			continue
		var dice := str(b["dice"]) if b.has("dice") else str(left * int(b.get("per_turn_damage", 1)))
		res["extra_damage"] = res.get("extra_damage", []) + [{"dice": dice, "damage_type": str(b["damage_type"])}]
		a.remove_condition(str(x["id"]))
	if str(atk.get("kind", "")) != "melee":
		return
	for x in t.active_conditions():
		var b2: Dictionary = x["def"].get("burst", {})
		if str(b2.get("on", "")) == "melee_hit_taken" and int(x["instance"].get("turns_left", 0)) >= int(b2.get("at", 1)):
			t.remove_condition(str(x["id"]))
			_go(t, [{"type": "damage", "dice": str(b2["dice"]), "damage_type": str(b2["damage_type"]), "to": "foes:%d" % int(b2.get("tiles", 1))}], {"foe": a}, "foe")


static func _drain(c: Node, cond: Dictionary, key: String) -> void:
	var n := int(RulesDB.get_entry("condition", str(cond["id"])).get(key, 0))
	if n > 0 and int(cond.get("turns_left", 0)) > 0:
		cond["turns_left"] = int(cond["turns_left"]) - n
		if int(cond["turns_left"]) <= 0:
			c.remove_condition(str(cond["id"]))


static func after_damage(target: Node, by_type: Dictionary, total: int, opts: Dictionary) -> void:
	if total <= 0:
		return
	load("res://scripts/rules/monster_traits.gd").after_damage(target, by_type, total, opts)
	for cond: Dictionary in target.conditions.duplicate():
		_drain(target, cond, "drain_on_damage")
	var src: Variant = opts.get("attacker")
	var types: Array = by_type.keys().filter(func(k: String) -> bool: return int(by_type[k]) > 0)
	var magic: bool = src is Node and src.has_meta("casting_spell")
	var sp: Dictionary = RulesDB.get_entry("spell", str(src.get_meta("casting_spell"))) if magic else {}
	if src is Node and src != target:
		if not opts.get("gear", false):
			fire("deal", src, {"foe": target, "types": types, "magic": magic, "spell": sp})
			fire("damaged", target, {"foe": src, "types": types, "magic": magic})
	elif not (src is Node):
		fire("damaged", target, {"types": types})


static func after_save(creature: Node, res: Dictionary, src: Variant) -> void:
	var magic := bool(res.get("magic", false))
	fire("save_ok" if res["success"] else "save_fail", creature, {"foe": src, "magic": magic, "ability": res["ability"]})
	if src is Node and src != creature and magic and src.is_hostile_to(creature):
		fire("foe_saved" if res["success"] else "foe_failed", src, {"foe": creature, "magic": true})


## 턴 시작: 내 발동 + 둘레 생물의 near_turn.
static func on_turn_start(c: Node) -> void:
	fire("turn_start", c)
	_shade(c)
	var g := _grid()
	if g == null or not g.has_creature(c):
		return
	for o: Node in g.creatures():
		if not o.has_meta("gear_procs") or o.dead or o.hp <= 0:
			continue
		for row: Dictionary in o.get_meta("gear_procs"):
			var p: Dictionary = row["p"]
			if str(p["on"]) == "near_turn" and not c.dead and g.distance_between(o, c) <= int(p.get("near", 1)) \
					and (str(p.get("side", "foe")) == "any" or o.is_hostile_to(c) == (str(p.get("side", "foe")) == "foe")) \
					and fits(o, p.get("if", {}), {"foe": c}, row["item"]):
				_go(o, p["do"], {"foe": c}, str(p.get("to", "foe")), row["item"])


# ======================================================================
# 무기 성질·빛
# ======================================================================

## 무기 데이터에 장비 성질을 얹는다(Combat.weapon_data).
static func weapon_tweak(w: Dictionary, item: Dictionary) -> void:
	var tw: Dictionary = item.get("equip", {}).get("weapon", {})
	if tw.is_empty():
		return
	w["tweak"] = tw
	if tw.get("finesse", false) and not "finesse" in w["properties"]:
		w["properties"] = w["properties"] + ["finesse"]
	if tw.has("damage_type"):
		w["damage_type"] = str(tw["damage_type"])


## 무기 성질이 피해에 더하는 값(능력 수정치 두 배·근력 더하기).
static func tweak_damage(c: Node, w: Dictionary, mod: int) -> int:
	var tw: Dictionary = w.get("tweak", {})
	var dmg := maxi(0, mod) if tw.get("double_mod", false) else 0
	if tw.has("add_mod"):
		dmg += maxi(0, c.ability_mod(str(tw["add_mod"])))
	return dmg


## 상태를 걸었을 때: 건 쪽(inflicted)·걸린 쪽(got_condition) 발동.
static func after_condition(c: Node, id: String, source: Variant) -> void:
	if c.has_meta("monster"):
		load("res://scripts/rules/monster_traits.gd").after_condition(c, id)
	fire("got_condition", c, {"conds": [id], "foe": source if source is Node else null})
	if source is Node and source != c:
		fire("inflicted", source, {"conds": [id], "foe": c, "magic": source.has_meta("casting_spell"),
			"spell": RulesDB.get_entry("spell", str(source.get_meta("casting_spell", "")))})


## 빛나는 장비: 걸친 동안 몸에서 빛이 난다(광원 id gear_<이름>).
static func sync_lights(w: Dictionary) -> void:
	var g: Variant = w.get("grid")
	if g == null:
		return
	var keep: Array = g.light_sources.filter(func(s: Dictionary) -> bool: return not str(s.get("id", "")).begins_with("gear_"))
	var had: int = g.light_sources.size() - keep.size()
	var add: Array = []
	for c: Variant in w.get("party", []):
		if not (c is Node) or not is_instance_valid(c) or not g.has_creature(c):
			continue
		for row: Array in Equipment.active_effects(c.equipment):
			var l: Dictionary = row[1].get("light", {})
			if not l.is_empty():
				add.append({"id": "gear_%s" % c.name, "cell": g.cell_of(c), "creature": c, "bright": int(l["bright"]), "dim": int(l.get("dim", 0))})
				break
	if had > 0 or not add.is_empty():
		g.light_sources.assign(keep + add)
