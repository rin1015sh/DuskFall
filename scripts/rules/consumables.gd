extends RefCounted
## 마시는 소모품(물약·영약·술 — 룰북 3단계 물약 마시기, 7단계 보급품): 아이템 effects를 마신 생물에게 건다.
## 아이템 데이터:
##   effects: heal{dice} · temp_hp{dice} · remove_condition{id | ids} · apply_condition{id, turns}
##            · modify / advantage / grant_action(주문과 같은 효과 모델 — extra_modifiers에 붙음)
##   modify 통계 더: ability_min{ability, value}·crit_range{add}·initiative{add}·speed_tiles{add "base_speed"}
##   duration: {"turns": N} 또는 "until_long_rest" — modify·advantage·grant_action·apply_condition(turns 없을 때)의 지속시간
##   exclusive: "elixir" — 같은 묶음은 하나만(BG3 영약: 새로 마시면 앞 것이 사라진다)
## 능력치 하한 modify{stat "ability_min", ability, value}(거인의 힘 영약)은 Creature.ability_mod가 읽는다.
const Resolver := preload("res://scripts/rules/resolver.gd")


## 마실 수 있는 아이템인가(물약·효과 있는 음식·술).
static func drinkable(item: Dictionary) -> bool:
	var cat := str(item.get("category", ""))
	return cat == "potion" or (cat == "food" and not item.get("effects", []).is_empty())


## 먹일 수 있는가(물약만 — 음식·술은 자기만).
static func feedable(item: Dictionary) -> bool:
	return str(item.get("category", "")) == "potion"


## 던질 수 있는가: 물약은 기본 true, 그 밖은 throwable을 써야.
static func throwable(item: Dictionary) -> bool:
	return bool(item.get("throwable", str(item.get("category", "")) == "potion"))


## 마시는 비용: drink_cost(기본 보너스 행동). 먹이기는 feed_cost(기본 행동).
static func cost(item: Dictionary, feeding: bool) -> String:
	var c := str(item.get("feed_cost" if feeding else "drink_cost", "action" if feeding else "bonus_action"))
	return "bonus" if c == "bonus_action" else c


## 효과를 who에게 건다(비용은 부르는 쪽이 낸다).
static func apply(who: Node, item: Dictionary) -> void:
	var src := "item:" + str(item.get("id", ""))
	var dur: Variant = item.get("duration", {})
	var until_rest: bool = typeof(dur) == TYPE_STRING and dur == "until_long_rest"
	var turns: int = int(dur.get("turns", -1)) if typeof(dur) == TYPE_DICTIONARY else -1
	var group := str(item.get("exclusive", ""))
	if group != "":
		clear_group(who, group)
	var stack := str(item.get("stack", ""))  # 이 물약과 같은 이름으로 치는 주문(가속·축복) — 겹쳐 더하지 않는다
	for m: Dictionary in who.extra_modifiers.duplicate():
		if is_same(m.get("source"), src) or (m.get("source") is String and m["source"] == src):
			who.extra_modifiers.erase(m)  # 같은 물약을 다시 마시면 지속시간만 새로(4단계 중첩)
	var label := str(item.get("name", {}).get("en", "물약"))
	for e: Dictionary in item.get("effects", []):
		match str(e["type"]):
			"heal":
				Resolver.heal(who, Dice.roll(str(e["dice"]), label)["total"])
			"temp_hp":
				Resolver.grant_temp_hp(who, Dice.roll(str(e["dice"]), label)["total"])
			"remove_condition":
				for id: String in e.get("ids", [e.get("id", "")]):
					if id != "":
						who.remove_condition(id)
			"apply_condition":
				var t := int(e.get("turns", turns))
				var params: Dictionary = e.get("params", {}).duplicate()  # ends_on_attack 등(투명 물약)
				params["item"] = src
				if group != "":
					params["group"] = group
				if until_rest and not e.has("turns"):
					params["until_long_rest"] = true
				who.apply_condition(str(e["id"]), t, src, params)
				if params.has("until_long_rest"):
					who.condition_instance(str(e["id"]))["until_long_rest"] = true
			"modify", "advantage", "grant_action":
				var eff := e.duplicate()
				if str(eff.get("add", "")) == "base_speed":
					eff["add"] = int(who.speed_tiles)  # 가속 물약: 속도 2배(마신 때 속도만큼 더함)
				var m := {"effect": eff, "source": src, "turns_left": turns}
				if until_rest:
					m["until_long_rest"] = true
				if group != "":
					m["group"] = group
				if stack != "":
					m["stack"] = stack
				who.extra_modifiers.append(m)
	load("res://scripts/rules/interact.gd").update_load(who)  # 근력 영약이면 운반량이 바뀐다


## 같은 묶음(영약)의 수정치·상태를 지운다.
static func clear_group(who: Node, group: String) -> void:
	for m: Dictionary in who.extra_modifiers.duplicate():
		if str(m.get("group", "")) == group:
			who.extra_modifiers.erase(m)
	for cond: Dictionary in who.conditions.duplicate():
		if str(cond.get("params", {}).get("group", "")) == group:
			who.remove_condition(str(cond["id"]))
	load("res://scripts/rules/interact.gd").update_load(who)


## 능력치 하한(영약): extra_modifiers의 modify ability_min 중 가장 큰 값. 없으면 0.
static func ability_floor(who: Node, ability: String) -> int:
	var best := 0
	for m: Dictionary in who.extra_modifiers:
		var e: Dictionary = m["effect"]
		if str(e.get("stat", "")) == "ability_min" and str(e.get("ability", "")) == ability:
			best = maxi(best, int(e.get("value", 0)))
	return best


## modify{stat, add(정수)} 합(치명타 범위 crit_range·이니셔티브 initiative 등 — 수정치 어디서 왔든).
static func stat_sum(who: Node, stat: String) -> int:
	var total := 0
	for m: Dictionary in who.modifier_entries():
		var e: Dictionary = m["effect"]
		if str(e.get("type", "")) == "modify" and str(e.get("stat", "")) == stat and typeof(e.get("add")) in [TYPE_INT, TYPE_FLOAT]:
			total += int(e["add"])
	return total


# ---------- 행동 목록·실행(actions.gd가 넘긴다 — 아이템 행동 키 "<동사>:<아이템>") ----------

## 이 아이템으로 할 수 있는 행동 키: 마시기·먹이기·물약 던지기, 화살 쏘기(shoot_arrow), 무기에 바르기(coat).
static func item_keys(world: Dictionary, c: Node, item_id: String, e: Dictionary) -> Array:
	var out: Array = []
	if int(c.inventory.get(item_id, 0)) <= 0:
		return out
	if drinkable(e):
		out.append("drink:" + item_id)
		if feedable(e):
			out.append("feed:" + item_id)
		if throwable(e):
			out.append("throw_potion:" + item_id)
	if e.get("use", {}).has("arrow") and not load("res://scripts/rules/ammo.gd").launcher(c).is_empty():
		out.append("shoot_arrow:" + item_id)
	if e.get("use", {}).has("coat"):
		out.append("coat:" + item_id)
	return out


static func execute(world: Dictionary, c: Node, verb: String, item_id: String, t: Node) -> Dictionary:
	var item := RulesDB.get_entry("item", item_id)
	match verb:
		"drink", "feed":
			var r: Dictionary = load("res://scripts/rules/combat.gd").drink_potion(c, item.get("effects", []), c if verb == "drink" else t, world, item)
			if r.get("ok", false):
				load("res://scripts/rules/interact.gd").take(world, item_id, 1, c)
			return r
		"shoot_arrow":
			return load("res://scripts/rules/ammo.gd").shoot(world, c, item_id, t)
		"coat":
			return coat(world, c, item_id)
	return {"ok": false, "reason": "모르는 행동"}


## 코팅 상태가 이 무기 공격에 안 듣는가 — 바른 세트(params sets)가 아닌 무기(던진 근접 무기는 근접 세트).
static func coat_skips(inst: Dictionary, atk: Dictionary) -> bool:
	var sets: Variant = inst.get("params", {}).get("sets")
	if sets == null:
		return false
	return not ("ranged" if str(atk.get("kind", "")) == "ranged" and not atk.get("thrown", false) else "melee") in sets


## 무기에 바르기(BG3 코팅 — 보너스 행동): use.coat{condition, turns(기본 10)}를 바른 사람에게 건다.
## 코팅은 무기 세트마다 하나(params sets — 바를 때 든 세트) — 상태 정의의 on_weapon_hit 훅이 그 세트 무기 명중마다 일한다(resolver._hit_riders).
static func coat(world: Dictionary, c: Node, item_id: String) -> Dictionary:
	var item := RulesDB.get_entry("item", item_id)
	var co: Dictionary = item.get("use", {}).get("coat", {})
	if co.is_empty() or int(c.inventory.get(item_id, 0)) <= 0:
		return {"ok": false, "reason": "바를 것이 없다"}
	if not load("res://scripts/rules/combat.gd").spend(c, "bonus"):
		return {"ok": false, "reason": "보너스 행동이 없다"}
	EventBus.on_item_use.emit({"creature": c, "verb": "coat", "item": item_id})  # 화면: 바르는 동작
	var cid := str(co["condition"])
	var sets: Array = [c.active_set]
	for cond: Dictionary in c.conditions.duplicate():  # BG3: 코팅은 무기 세트(근접·원거리)마다 하나 — 이 세트의 옛 코팅만 지운다
		var pr: Dictionary = cond.get("params", {})
		if str(pr.get("group", "")) != "coating":
			continue
		var left: Array = pr.get("sets", ["melee", "ranged"]).filter(func(s: String) -> bool: return s != c.active_set)
		if str(cond["id"]) == cid:
			sets.append_array(left)  # 같은 코팅을 다른 세트에도 발라 두었으면 함께 남는다
			c.remove_condition(cid)
		elif left.is_empty():
			c.remove_condition(str(cond["id"]))
		else:
			pr["sets"] = left
	c.apply_condition(cid, int(co.get("turns", 10)), "item:" + item_id, {"group": "coating", "sets": sets})
	load("res://scripts/rules/interact.gd").take(world, item_id, 1, c)
	Dice.log_text("%s: %s 바르기" % [c.label(), item["name"]["ko"]])
	return {"ok": true}
