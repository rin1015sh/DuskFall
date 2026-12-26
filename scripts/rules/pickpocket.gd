extends RefCounted
## 소매치기(룰북 5단계 '숨은 판정', 2026-12-25 — BG3 공식): 은신한 채 옆 칸에서, 깨어 있는 중립 인물의 품에서 하나씩.
##   난이도 = 8 + 지각 수정치 + 무게(kg)/5 + 20 × min(1, √(값/1000)), 반올림, 상한 30. 손에 쥔 무기·입은 것은 못 가져간다.
##   유리: 다른 파티원이 상대 눈앞(2칸 안, 시야 안)에 서서 눈길을 끈다. 보는 사람이 또 있으면 성공해도 들킬 수 있다(watchers).
##   품에 든 것과 걸렸을 때의 태도(temper)는 data/content/pockets.json이 정한다(인물 > 세력 > 몬스터). 없으면 사람만 잔돈.
##   temper: report 신고(추궁) · blackmail 눈감는 값 · recruit 솜씨를 산다 · fear 내놓고 떠난다 · violent 그 사람만 덤빈다
##   성공하면 NOTICE 틱 뒤에 알아챈다 — 그때 도둑이 곁에 보이면 추궁. 같은 사람에게는 한 번 걸리면 끝.

const Interact := preload("res://scripts/rules/interact.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Trespass := preload("res://scripts/rules/trespass.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const Law := preload("res://scripts/rules/law.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const NOTICE := 10
const MAX_DC := 30


## 할 수 없는 까닭(할 수 있으면 "")
static func problem(world: Dictionary, c: Node, t: Node) -> String:
	if t == null or t.dead or t.team != "neutral" or t in world.get("party", []) + world.get("roster", []):
		return "소매치기할 상대가 아니다"
	if t.creature_type != "humanoid" or t.is_incapacitated():
		return "품을 뒤질 상대가 아니다"
	if world.get("turns") != null and world["turns"].in_combat:
		return "싸움 중에는 할 수 없다"
	if not c.sneaking:
		return "숨어서 다가가야 한다"
	if t.get_meta("pick_caught", false):
		return "이 사람은 이제 품을 여민다"
	return ""


## 품을 채운다(처음 볼 때 한 번 — 이름으로 시드를 정해 불러와도 같다)
static func pockets(t: Node) -> Dictionary:
	var p := entry_for(t)
	if not t.get_meta("pockets_filled", false):
		t.set_meta("pockets_filled", true)
		for row: Dictionary in p.get("items", []):
			var rng := RandomNumberGenerator.new()
			rng.seed = hash("%s|%s" % [t.name, row.get("item", row.get("pick", ""))])
			if rng.randf() < float(row.get("chance", 1.0)):
				var item: String = load("res://scripts/rules/loot.gd").item_of(row, rng)
				t.inventory[item] = int(t.inventory.get(item, 0)) + rng.randi_range(int(row.get("min", 1)), int(row.get("max", row.get("min", 1))))
	return t.inventory


static func entry_for(t: Node) -> Dictionary:
	var mid := str((t.get_meta("monster", {}) as Dictionary).get("id", "")) if t.has_meta("monster") else ""
	var best := {}
	var rank := 0
	for p: Dictionary in RulesDB.entries_ro("pocket"):
		var r := 3 if str(t.name) in p.get("who", []) else 2 if t.faction != "" and t.faction in p.get("factions", []) else 1 if mid != "" and mid in p.get("monsters", []) else 0
		if r > rank:
			rank = r
			best = p
	return best


static func dc(t: Node, item: String, n: int) -> int:
	var worth := float(n) if item == "gold" else float(Shop.entry(item).get("price_gp", 1)) * n
	var kg := Interact._item_kg(item) * n
	var per: int = t.ability_mod("wis")
	return mini(MAX_DC, roundi(8.0 + per + kg / 5.0 + 20.0 * minf(1.0, sqrt(worth / 1000.0))))


## 눈길을 끄는 동료가 있나
static func distracted(world: Dictionary, c: Node, t: Node) -> bool:
	var g: Node = world["grid"]
	for p: Node in world.get("party", []):
		if p != c and not p.dead and not p.sneaking and g.has_creature(p) and g.distance_between(p, t) <= 2 and Stealth.in_cone(g, t, p):
			return true
	return false


## 지금 c를 볼 수 있는 다른 사람들(창에 미리 보여 준다)
static func watchers(world: Dictionary, c: Node, t: Node) -> Array:
	var g: Node = world["grid"]
	return g.creatures().filter(func(o: Node) -> bool:
		return o != t and not o.dead and o.team == "neutral" and not o.is_incapacitated() and not Deeds.community_of(o.faction).is_empty() \
			and g.distance_between(o, c) <= 12 and Stealth.sight_of(g, o, c) in ["bright", "dim"])


## 주인 있는 상자: 지금 손대면 볼 사람들(상자를 가리킬 때 미리 알려 준다)
static func owner_watchers(world: Dictionary, c: Node, faction: String) -> Array:
	var g: Node = world["grid"]
	return g.creatures().filter(func(o: Node) -> bool:
		return o.faction == faction and not o.dead and not o.is_incapacitated() and Stealth.sight_of(g, o, c) in ["bright", "dim"]).slice(0, 3)


## 창에 보일 줄: [{item, count, dc, chance}] 금화는 통째로 한 줄
static func rows(world: Dictionary, c: Node, t: Node) -> Array:
	var out: Array = []
	var adv := distracted(world, c, t)
	var inv := pockets(t)
	for item: String in inv:
		if ["weapon", "armor"].any(func(k: String) -> bool: return not RulesDB.get_entry(k, item).is_empty()):
			continue  # 손에 쥔 것·입은 것
		var n := int(inv[item]) if item == "gold" else 1
		if n <= 0:
			continue
		var d := dc(t, item, n)
		var ch: float = Interact.preview_check(c, "dex", "sleight_of_hand", d)["chance"]
		out.append({"item": item, "count": int(inv[item]), "dc": d, "chance": 1.0 - (1.0 - ch) * (1.0 - ch) if adv else ch})
	return out


## 손을 댄다. 결과: {"ok", "success", "item", "count", "outcome": ""|"confront"|"hostile"|"unknown"|"dialogue"|"violent"}
static func attempt(world: Dictionary, c: Node, t: Node, item: String) -> Dictionary:
	var why := problem(world, c, t)
	if why != "":
		return {"ok": false, "reason": why}
	if world["grid"].distance_between(c, t) > 1:
		return {"ok": false, "reason": "너무 멀다"}
	var inv := pockets(t)
	if int(inv.get(item, 0)) <= 0:
		return {"ok": false, "reason": "없는 물건이다"}
	var n := int(inv[item]) if item == "gold" else 1
	var opts := {"skill": "sleight_of_hand", "visible": true}
	if distracted(world, c, t):
		opts["advantage"] = ["눈길을 끄는 동료"]
	var r := Resolver.ability_check(c, "dex", dc(t, item, n), opts)
	load("res://scripts/rules/tutor.gd").did(world, "steal")
	var worth := n if item == "gold" else roundi(float(Shop.entry(item).get("price_gp", 1)))
	var out := {"ok": true, "success": r["success"], "check": r, "item": item, "count": n, "outcome": ""}
	if r["success"]:
		var com := str(Deeds.community_of(t.faction).get("id", ""))
		_move(world, c, t, item, n)
		Law.mark_stolen(world, com, item, n)
		load("res://scripts/rules/item_traits.gd").fire("steal", c)
		load("res://scripts/rules/goals.gd").complete(world, "steal_unseen")
		var note: Dictionary = entry_for(t).get("note", {})
		if str(note.get("item", "")) == item and not t.get_meta("pocket_note", false):
			t.set_meta("pocket_note", true)
			out["note"] = note["text"]
		for o: Node in watchers(world, c, t):
			if Trespass._spots(world["grid"], o, c):
				out["outcome"] = Law.caught(world, c, o, "theft", worth, {item: n})
				return out
		t.set_meta("pick_notice", {"left": NOTICE, "who": str(c.name), "item": item, "count": n, "worth": worth})
		return out
	t.set_meta("pick_caught", true)
	match str(entry_for(t).get("temper", "report")):
		"violent":
			Deeds.record(world, "pickpocket", c, t, worth)
			t.team = "enemy"
			if world.get("explore") != null:
				world["explore"].hostile_action(c, t)
			out["outcome"] = "violent"
		"blackmail", "recruit", "fear":
			Deeds.record(world, "pickpocket", c, t, worth)
			world["pick_case"] = {"npc": str(t.name), "who": str(c.name), "item": item, "count": n, "worth": worth}
			world["pending_dialogue"] = {"id": "pick_" + str(entry_for(t)["temper"]), "npc": t, "reason": "law", "speaker": c}
			out["outcome"] = "dialogue"
		_:
			out["outcome"] = Law.caught(world, c, t, "pickpocket", worth)
	return out


static func _move(world: Dictionary, c: Node, t: Node, item: String, n: int) -> void:
	t.inventory[item] = int(t.inventory[item]) - n
	if int(t.inventory[item]) <= 0:
		t.inventory.erase(item)
	Interact.gain(world, item, n, c)
	Interact.update_load(c)


## 대화 효과 {"type": "pocket", "do": "give"|"report"|"leave"}
static func act(world: Dictionary, what: String, npc: Node) -> void:
	var pc: Dictionary = world.get("pick_case", {})
	if pc.is_empty() or npc == null:
		return
	var thief: Node = null
	for c: Node in world.get("party", []):
		if str(c.name) == str(pc["who"]):
			thief = c
	if thief == null:
		return
	match what:
		"give":
			if int(npc.inventory.get(pc["item"], 0)) >= int(pc["count"]):
				_move(world, thief, npc, str(pc["item"]), int(pc["count"]))
		"report":
			Law.caught(world, thief, npc, "pickpocket", int(pc["worth"]))
		"leave":
			load("res://scripts/rules/story_spawns.gd").mark_gone(world, npc, false)
			world["grid"].remove(npc)


## 탐험 틱: 털린 사람이 알아챈다. 그때 도둑이 곁(8칸)에 보이면 추궁, 아니면 소리만 지른다(본 사람이 없으면 용의자도 없다).
static func tick(world: Dictionary) -> void:
	for t: Node in world["grid"].creatures():
		if not t.has_meta("pick_notice"):
			continue
		var pn: Dictionary = t.get_meta("pick_notice")
		pn["left"] = int(pn["left"]) - 1
		if int(pn["left"]) > 0 or t.dead or t.team != "neutral":
			continue
		t.remove_meta("pick_notice")
		for c: Node in world.get("party", []):
			if str(c.name) == str(pn["who"]) and world["grid"].has_creature(c) and world["grid"].distance_between(c, t) <= 8 \
					and Trespass._spots(world["grid"], t, c) and not world.has("pending_dialogue"):
				Law.caught(world, c, t, "pickpocket", int(pn["worth"]), {pn["item"]: int(pn["count"])})
				return
		EventBus.on_bark.emit(t, {"ko": "어? 없다. 분명히 여기 있었는데.", "en": "Huh? It's gone. I had it right here."})
