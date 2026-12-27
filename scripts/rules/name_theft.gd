extends RefCounted
## 빼앗긴 이름(2026-12-27 사용자 승인 — 결정 기록 docs/rules/changes/3_combat.md). 몬스터 내성 행동에 "steals_name": true를 달면 실패한 파티원의 이름을 가져간다:
##   그 몬스터의 턴이 시작될 때 재충전이 끝났으면 행동을 쓰지 않고 부른다 — 보이는 사람 가운데 이야기를 아는 동료부터, 아직 이름을 빼앗긴 적 없는 사람부터.
##   상태 name_taken(행동 불능, 최대 3턴) — 그동안 화면 어디에도 이름이 "———"로 나온다(Creature.label).
##   되찾기: 12칸 안의 아군이 보너스 행동으로 그 사람을 부른다(행동 speak_name). 동료는 야영 때 들은 이야기(data/content/true_names.json)에서,
##     주인공처럼 이야기가 없는 사람은 이름 넷 가운데서 고른다. 틀리면 그 답이 지워지고 보너스 행동만 쓴다.
##   호감도가 높으면 틀린 답이 줄고(21부터 하나, 41부터 둘) 돌아올 때 임시 HP가 붙는다 — 주인공이 빼앗겼으면 부르는 동료의 호감도로 잰다.
##   맞히면 바로 돌아와 자기 차례면 그 턴을 쓴다. 되찾은 이름은 그 싸움에서 다시 빼앗기지 않는다.
##   한 번에 한 사람만. 불러 줄 사람이 없거나 이미 되찾은 사람이면 이름 대신 1턴 기절.
## 상태 world["stolen_names"] {생물 이름: {"text", "options": [{"text", "right"}], "out": [지운 번호], "bond"}} — 전투가 끝나면 지운다.

const Combat := preload("res://scripts/rules/combat.gd")
const Favor := preload("res://scripts/rules/favor.gd")
const TAKEN := "name_taken"
const HELD := "name_held"
const TURNS := 3
const HEAR := 12
const BLANK := "———"
const ASK := {"ko": "분명히 아는 사람인데 이름이 떠오르지 않는다. 뭐라고 부르던 사람이었더라.", "en": "You know this person. You know you do. What was it everyone called them?"}
const STRANGERS := [{"ko": "리세아", "en": "Lisea"}, {"ko": "이반", "en": "Ivan"}, {"ko": "로웨나", "en": "Rowena"}, {"ko": "페르", "en": "Per"}]


## 이름을 빼앗긴 파티원(없으면 null)
static func victim(world: Dictionary) -> Node:
	for c: Node in world["grid"].creatures():
		if c.team == "party" and not c.dead and c.has_condition(TAKEN):
			return c
	return null


## 턴이 시작될 때(TurnManager.begin_turn)
static func turn_start(world: Dictionary, m: Node) -> void:
	if m.team != "enemy" or m.dead or not m.has_meta("monster") or m.is_incapacitated() or m.has_flag("cannot_act"):
		return
	var g: Node = world["grid"]
	for a: Dictionary in m.get_meta("monster").get("actions", []):
		if not a.get("steals_name", false) or int(m.cooldowns.get(a["id"], 0)) > 0:
			continue
		var foes: Array = g.creatures().filter(func(o: Node) -> bool: return o.team == "party" and m.is_hostile_to(o) and not o.dead and not o.is_down() \
			and not o.has_meta("summoner") and g.distance_between(m, o) <= int(a["range_tiles"]) and g.can_see(m, o))
		for want: Callable in [func(o: Node) -> bool: return not o.has_condition(HELD), func(o: Node) -> bool: return RulesDB.has_entry("true_name", str(o.name))]:
			var some := foes.filter(want)
			foes = some if not some.is_empty() else foes
		if foes.is_empty():
			return
		load("res://scripts/rules/combat_monster.gd")._monster_save_action(world, m, a, foes[Dice.die(foes.size()) - 1])
		m.cooldowns[a["id"]] = load("res://scripts/rules/monster_factory.gd").RECHARGE_TURNS.get(a["recharge"], 3)
		return


## 몬스터 행동이 실패시킨 대상에게(combat_monster.gd)
static func steal(world: Dictionary, m: Node, t: Node) -> void:
	if t.dead or t.is_down():
		return
	var can_hear: bool = world["grid"].creatures().any(func(o: Node) -> bool: return o != t and _can_call(world, o, t))
	if t.team != "party" or t.has_meta("summoner") or t.has_condition(HELD) or victim(world) != null or not can_hear:
		t.apply_condition("stunned", 1, m)
		return
	var q := _question(world, t)
	if not t.apply_condition(TAKEN, TURNS, m):
		return
	world.get_or_add("stolen_names", {})[str(t.name)] = q
	Dice.log_text("한 사람의 이름이 지워졌다(보너스 행동 「이름 불러 주기」)")
	EventBus.on_wave.emit({"kind": "sign", "round": int(world["turns"].round_number), "text": {
		"ko": "한 사람의 이름이 지워졌습니다\n「이름 불러 주기」로 되찾으세요 (보너스 행동)",
		"en": "Someone's name is gone\nCall them back with Speak Their Name (bonus action)"}})


static func _can_call(world: Dictionary, c: Node, t: Node) -> bool:
	return c.team == "party" and not c.dead and not c.is_down() and not c.is_incapacitated() and not c.has_flag("silenced") \
		and not c.has_meta("summoner") and world["grid"].distance_between(c, t) <= HEAR


static func _question(world: Dictionary, t: Node) -> Dictionary:
	var id := str(t.name)
	var data := RulesDB.get_entry("true_name", id)
	var opts: Array = []
	var text: Dictionary = ASK
	if data.is_empty():
		opts.append({"text": t.display_name if not t.display_name.is_empty() else {"ko": id, "en": id}, "right": true})
		var taken := [str(opts[0]["text"].get("ko", ""))]
		var pool: Array = world.get("party", []).filter(func(o: Node) -> bool: return o != t and not o.display_name.is_empty()).map(func(o: Node) -> Dictionary: return o.display_name)
		for n: Dictionary in pool + STRANGERS:
			if opts.size() < 4 and not str(n.get("ko", "")) in taken:
				taken.append(str(n.get("ko", "")))
				opts.append({"text": n, "right": false})
	else:
		var ask: Dictionary = data["ask"][Dice.die(data["ask"].size()) - 1]
		text = ask["text"]
		opts.append({"text": ask["right"], "right": true})
		for w: Dictionary in ask["wrong"]:
			opts.append({"text": w, "right": false})
	for i in range(opts.size() - 1, 0, -1):
		var j := Dice.die(i + 1) - 1
		var tmp: Dictionary = opts[i]
		opts[i] = opts[j]
		opts[j] = tmp
	return {"text": text, "options": opts, "out": []}


## 쓸 수 없는 까닭("" = 쓸 수 있다)
static func why_not(world: Dictionary, c: Node) -> String:
	var t := victim(world)
	if t == null or not world.get("stolen_names", {}).has(str(t.name)):
		return "이름을 잃은 사람이 없다"
	if not _can_call(world, c, t):
		return "목소리가 닿지 않는다"
	return "" if Combat.can_spend(c, "bonus") else "보너스 행동이 없다"


static func bond(world: Dictionary, c: Node, t: Node) -> int:
	return Favor.value(world, str(t.name) if RulesDB.has_entry("regard", str(t.name)) else str(c.name))


## 물음과 답: {"who", "text", "options": [{"i", "text", "out": 지워졌나}]} — 호감도로 미리 지운 틀린 답 포함
static func ask(world: Dictionary, c: Node) -> Dictionary:
	var t := victim(world)
	if t == null:
		return {}
	var q: Dictionary = world["stolen_names"][str(t.name)]
	var out: Array = (q["out"] as Array).duplicate()
	var b := bond(world, c, t)
	var spare := int(b >= 21) + int(b >= 41)
	for i in q["options"].size():
		if spare > 0 and not q["options"][i]["right"]:
			spare -= 1
			if not i in out:
				out.append(i)
	var rows: Array = []
	for i in q["options"].size():
		rows.append({"i": i, "text": q["options"][i]["text"], "out": i in out})
	return {"who": t, "text": q["text"], "options": rows}


## 불러 본다(보너스 행동). 결과 {"ok", "right"}
static func call_out(world: Dictionary, c: Node, i: int) -> Dictionary:
	var why := why_not(world, c)
	if why != "":
		return {"ok": false, "reason": why}
	var t := victim(world)
	var q: Dictionary = world["stolen_names"][str(t.name)]
	Combat.spend(c, "bonus")
	EventBus.on_bark.emit(c, q["options"][i]["text"])
	if not q["options"][i]["right"]:
		q["out"].append(i)
		Dice.log_text("%s이(가) 불렀지만 돌아보지 않는다" % c.label())
		return {"ok": true, "right": false}
	var b := bond(world, c, t)
	t.remove_condition(TAKEN)
	t.apply_condition(HELD, -1, c)
	world["stolen_names"].erase(str(t.name))
	Dice.log_text("%s: 이름이 돌아왔다" % t.label())
	if b >= 21:
		load("res://scripts/rules/resolver.gd").grant_temp_hp(t, 10 if b < 41 else 20)
	if world["turns"].is_current(t):  # 자기 차례에 불려 왔으면 그 턴을 쓴다
		t.reset_turn()
	var back: Dictionary = RulesDB.get_entry("true_name", str(t.name)).get("back", {})
	if not back.is_empty():
		EventBus.on_bark.emit(t, back)
	EventBus.on_contraption.emit({"kind": "unward", "creature": t, "cells": []})
	return {"ok": true, "right": true}


## AI(자동 전투·밸런스 측정): 자기 턴에 이름을 잃은 아군이 있으면 부른다(아는 사이니 맞힌다)
static func ai_call(world: Dictionary, c: Node) -> void:
	if c.team != "party" or why_not(world, c) != "":
		return
	for o: Dictionary in ask(world, c)["options"]:
		if world["stolen_names"][str(victim(world).name)]["options"][int(o["i"])]["right"]:
			call_out(world, c, int(o["i"]))
			return


static func finish(world: Dictionary) -> void:
	if world.erase("stolen_names") and world.has("grid"):
		for c: Node in world["grid"].creatures():
			c.remove_condition(TAKEN)
			c.remove_condition(HELD)
