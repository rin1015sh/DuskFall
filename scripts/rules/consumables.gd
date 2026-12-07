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
				who.extra_modifiers.append(m)


## 같은 묶음(영약)의 수정치·상태를 지운다.
static func clear_group(who: Node, group: String) -> void:
	for m: Dictionary in who.extra_modifiers.duplicate():
		if str(m.get("group", "")) == group:
			who.extra_modifiers.erase(m)
	for cond: Dictionary in who.conditions.duplicate():
		if str(cond.get("params", {}).get("group", "")) == group:
			who.remove_condition(str(cond["id"]))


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
