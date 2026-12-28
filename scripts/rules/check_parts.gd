extends RefCounted
## 능력 판정에 붙는 것들(2026-12-28 — 룰북 2단계 'DC 공개'·5단계 '굴리기 전 보조'): 무엇이 몇 점을 주는지 하나씩 이름과 함께 낸다.
##   of(...)       지금 붙는 것: 능력·숙련·전문화·장비·상태·주문의 주사위, 유리·불리의 까닭, 성공 확률
##   helpers(...)  굴리기 전에 더 받을 수 있는 것: 곁의 파티원이 걸어 줄 수 있는 주문(데이터 효과가 능력 판정을 거드는 것)
##   aid(...)      고른 도움을 실제로 시전한다
## 점수의 합은 언제나 Resolver.ability_check의 bonus와 같다(시험 test_check_parts).

const DiceExpr := preload("res://scripts/rules/dice_expr.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const ResolverFeats := preload("res://scripts/rules/resolver_feats.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const NEAR := 6  # 싸움 밖에서는 걸어가 손을 얹으면 되니 접촉 주문도 이 칸 안이면 걸어 준다


## 한 줄 {"kind": ability|proficiency|expertise|skill|item|cond|spell|feature|help, "id", "name": {ko,en}, "add": int 또는 "dice": 식}
## 유리·불리 줄은 "adv": 1 | −1. late = 실패했을 때만 더하는 주사위.
static func of(c: Node, ability: String, skill: String, dc: int, help: Dictionary = {}, extra: Array = []) -> Dictionary:
	var rows: Array = [{"kind": "ability", "id": ability, "add": c.ability_mod(ability)}]
	rows.append_array(_skill_rows(c, ability, skill))
	for m: Dictionary in c.modifier_entries():
		var e: Dictionary = m["effect"]
		if e["type"] == "modify" and e["stat"] == "ability_check_flat" and str(e.get("ability", ability)) == ability and int(e["add"]) != 0:
			rows.append(origin(c, m).merged({"add": int(e["add"])}))
		elif e["type"] == "modify" and e["stat"] == "ability_check" and typeof(e.get("add")) == TYPE_STRING:
			rows.append(origin(c, m).merged({"dice": str(e["add"])}))
	if skill == "stealth":
		var wolf: int = ResolverFeats._wolf_stealth(c)
		if wolf != 0:
			rows.append(_cap_row(c, "aspect_wolf").merged({"add": wolf}))
	for ex: Dictionary in extra:
		if ex.has("dice"):
			rows.append(ex)
	var insp: Dictionary = c.condition_instance("bardic_inspiration")
	if not insp.is_empty():
		rows.append({"kind": "cond", "id": "bardic_inspiration", "name": _entry_name("condition", "bardic_inspiration"),
			"dice": str(insp.get("params", {}).get("die", "1d6")), "late": true})
	var adv := _adv_rows(c, ability, skill, help)
	for ex: Dictionary in extra:
		if ex.has("adv"):
			adv.append(ex)
	var good := adv.any(func(r: Dictionary) -> bool: return int(r["adv"]) > 0)
	var bad := adv.any(func(r: Dictionary) -> bool: return int(r["adv"]) < 0)
	var mode := int(good) - int(bad)
	var flat := 0
	var lo := 0
	var hi := 0
	var dice: Array = []
	for r: Dictionary in rows:
		if r.has("add"):
			flat += int(r["add"])
		elif not r.get("late", false):
			dice.append(str(r["dice"]))
			var st := DiceExpr.stats(str(r["dice"]))
			lo += int(st.get("min", 0))
			hi += int(st.get("max", 0))
	var floor_n := 10 if skill != "" and c.skill_bonuses.has(skill) and c.has_cap("reliable_talent") else 1
	return {"rows": rows + adv, "flat": flat, "min": flat + lo, "max": flat + hi, "mode": mode, "dc": dc,
		"chance": chance(dc, flat, dice, mode, floor_n)}


## 성공 확률: 자연 20은 언제나 성공, 자연 1은 언제나 실패. 주사위 도움은 나올 수 있는 합을 모두 센다.
static func chance(dc: int, flat: int, dice: Array, mode: int = 0, floor_n: int = 1) -> float:
	var sums := {0: 1.0}
	for expr: String in dice:
		var p := DiceExpr.parse(expr)
		sums = _shift(sums, int(p.get("flat", 0)))
		for d: Dictionary in p.get("dice", []):
			for i in int(d["count"]):
				var next := {}
				for s: int in sums:
					for f in range(1, int(d["sides"]) + 1):
						var k: int = s + f * int(d["sign"])
						next[k] = float(next.get(k, 0.0)) + float(sums[s]) / float(d["sides"])
				sums = next
	var total := 0.0
	for s: int in sums:
		var ok := 0
		for n in range(1, 21):
			if n == 20 or (n != 1 and maxi(n, floor_n) + flat + s >= dc):
				ok += 1
		total += float(sums[s]) * Resolver.apply_mode(ok / 20.0, mode)
	return total


static func _shift(sums: Dictionary, by: int) -> Dictionary:
	if by == 0:
		return sums
	var out := {}
	for s: int in sums:
		out[s + by] = sums[s]
	return out


static func _skill_rows(c: Node, ability: String, skill: String) -> Array:
	var out: Array = []
	if skill != "" and c.skill_bonuses.has(skill):
		var v := int(c.skill_bonuses[skill])
		var p: int = c.proficiency_bonus
		if p > 0 and v == p * 2:
			out.append({"kind": "proficiency", "id": skill, "add": p})
			out.append({"kind": "expertise", "id": skill, "add": p})
		elif v != 0:
			out.append({"kind": "proficiency", "id": skill, "add": v})
		return out
	if skill != "" and c.has_cap("jack_of_all_trades"):
		out.append(_cap_row(c, "jack_of_all_trades").merged({"add": c.proficiency_bonus / 2}))
	if c.has_cap("half_proficiency_physical") and ability in ["str", "dex", "con"]:
		out.append(_cap_row(c, "half_proficiency_physical").merged({"add": c.proficiency_bonus / 2}))
	return out


static func _adv_rows(c: Node, ability: String, skill: String, help: Dictionary) -> Array:
	var out: Array = []
	for w: Dictionary in help.get("why", []):
		out.append({"kind": "help", "id": "", "name": w["text"], "adv": 1 if w["good"] else -1})
	var seen := {}
	for m: Dictionary in c.modifier_entries():
		var probe := {"advantage": [], "disadvantage": [], "skill": skill, "ctx": {}}
		Resolver._add_adv(m, "ability_check", "self", c, null, probe, ability)
		var v := int(not probe["advantage"].is_empty()) - int(not probe["disadvantage"].is_empty())
		if v != 0:
			var row := origin(c, m).merged({"adv": v})
			var k := "%s:%s:%d" % [row["kind"], row["id"], v]
			if not seen.has(k):
				seen[k] = true
				out.append(row)
	if skill == "stealth":
		if Resolver.armor_stealth_bad(c):
			out.append({"kind": "item", "id": str(c.equipment.get("armor", c.get_meta("armor", ""))), "adv": -1,
				"name": _entry_name("armor", str(c.get_meta("armor", "")))})
	if c.has_condition("tides_of_chaos"):
		out.append({"kind": "cond", "id": "tides_of_chaos", "name": _entry_name("condition", "tides_of_chaos"), "adv": 1})
	return out


## 수정치 하나가 어디서 왔나: 상태·주문·장비·기능
static func origin(c: Node, m: Dictionary) -> Dictionary:
	if str(m.get("condition", "")) != "":
		var cid := str(m["condition"])
		return {"kind": "cond", "id": cid, "name": _entry_name("condition", cid)}
	var inst: Dictionary = m["instance"]
	var src := str(inst.get("source", ""))
	if src == "spell" and Spellcasting.instances.has(inst.get("instance")):
		var sid := str(Spellcasting.instances[inst["instance"]].get("spell", ""))
		return {"kind": "spell", "id": sid, "name": _entry_name("spell", sid)}
	if src.begins_with("item:"):
		var item := str(c.equipment.get(src.trim_prefix("item:"), ""))
		for k: String in ["item", "armor", "weapon"]:
			if RulesDB.has_entry(k, item):
				return {"kind": "item", "id": item, "name": _entry_name(k, item)}
	if c.feature_data.has(src):
		return {"kind": "feature", "id": src, "name": c.feature_data[src].get("name", {})}
	return {"kind": "feature", "id": src, "name": {}}


static func _cap_row(c: Node, cap: String) -> Dictionary:
	for fid: String in c.feature_data:
		if cap in c.feature_data[fid].get("caps", []):
			return {"kind": "feature", "id": fid, "name": c.feature_data[fid].get("name", {})}
	return {"kind": "feature", "id": cap, "name": {}}


static func _entry_name(kind: String, id: String) -> Dictionary:
	return RulesDB.get_entry(kind, id).get("name", {}) if RulesDB.has_entry(kind, id) else {}


# ---------- 굴리기 전에 받을 수 있는 도움 ----------

## 파티원이 지금 걸어 줄 수 있는 주문들. 싸움 중에는 없다(차례를 쓰는 일이라).
## 줄 = of()의 줄 + {"caster": 생물, "spell": id, "level", "conc": 집중 주문, "breaks": 하던 집중이 끊긴다}
static func helpers(world: Dictionary, c: Node, ability: String, skill: String) -> Array:
	var out: Array = []
	if not world.has("grid") or not world["grid"].has_creature(c) or (world.get("turns") != null and world["turns"].in_combat):
		return out
	var have: Array = of(c, ability, skill, 10)["rows"].map(func(r: Dictionary) -> String: return str(r["id"]))
	var best := {}
	for o: Node in load("res://scripts/rules/goals.gd").party_of(world):
		if o.dead or not world["grid"].has_creature(o):
			continue
		for sid: String in o.spells:
			var row := _aid_row(sid, ability, skill)
			if row.is_empty() or sid in have:
				continue
			var spell := RulesDB.get_entry("spell", sid)
			if str(spell["range"]["type"]) == "self" and o != c:
				continue
			if Spellcasting.can_cast(world, o, sid, world["grid"].cell_of(c), _aid_opts(ability)) != "":
				continue
			row.merge({"caster": o, "spell": sid, "level": int(spell["level"]), "conc": bool(spell["concentration"]),
				"breaks": bool(spell["concentration"]) and not o.concentration.is_empty()})
			if not best.has(sid) or (best[sid]["breaks"] and not row["breaks"]):
				best[sid] = row
	for sid: String in best:
		out.append(best[sid])
	return out


static func _aid_opts(ability: String) -> Dictionary:
	return {"beside": NEAR, "choice": ability}


## 이 주문이 이 판정을 거드나 — 효과 데이터만 본다(주문 이름을 적지 않는다)
static func _aid_row(sid: String, ability: String, skill: String) -> Dictionary:
	var spell := RulesDB.get_entry("spell", sid)
	if spell.get("game_status", "") != "included" or spell.has("script") or not spell["range"]["type"] in ["touch", "tiles", "self"] \
			or str(spell["cast"]["cost"]) == "reaction":
		return {}
	for e: Dictionary in spell.get("effects", {}).get("apply", []):
		var base := {"kind": "spell", "id": sid, "name": spell["name"]}
		if e["type"] == "modify" and e.get("stat", "") == "ability_check" and typeof(e.get("add")) == TYPE_STRING:
			return base.merged({"dice": str(e["add"])})
		if e["type"] == "advantage" and e.get("roll", "") == "ability_check" and e.get("side", "self") == "self" and e.get("value", "") == "advantage":
			if typeof(e.get("ability")) == TYPE_ARRAY and not ability in e["ability"]:
				continue
			if e.has("skill") and not skill in e["skill"]:
				continue
			return base.merged({"adv": 1})
	return {}


## 도움을 받는다: 그 주문을 판정하는 이에게 시전한다(슬롯·집중은 여느 시전과 같다).
static func aid(world: Dictionary, c: Node, ability: String, row: Dictionary) -> bool:
	return bool(Spellcasting.cast(world, row["caster"], row["spell"], world["grid"].cell_of(c),
		_aid_opts(ability).merged({"targets": [c]})).get("ok", false))
