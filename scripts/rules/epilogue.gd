extends RefCounted
## 에필로그(2026-12-24, docs/story/03_act3.md 7절): 결말 깃발(world_sun_set = 해가 졌다 / world_endless = 저녁이 끝나지 않는다)이
## 서고 대화·전투가 끝나면 화면(scenes/ui/epilogue_screen.gd)이 여기서 고른 장면들을 차례로 보여 준다. 규칙·판정 없음 — 글만 고른다.
## 동료가 끝내 쓰러진 채면(되살리지 않고 결말) 그 묶음의 fallen 한 장만 나온다(2026-12-24 사용자 결정).
## 데이터 data/content/epilogue.json: 묶음(stages) 차례대로. 묶음마다 위에서부터 처음 맞는 한 장(pick all = 맞는 것 전부, max까지).

const Quests := preload("res://scripts/rules/quests.gd")
const PartyLeave := preload("res://scripts/rules/party_leave.gd")
const ENDINGS := ["world_sun_set", "world_endless"]


## 지금 에필로그를 틀 때인가(전투·이어질 대화·이동이 남아 있지 않을 때)
static func due(world: Dictionary) -> bool:
	var flags: Dictionary = world.get("flags", {})
	if not ENDINGS.any(func(f: String) -> bool: return flags.has(f)):
		return false
	if world.has("pending_dialogue") or world.has("pending_travel"):
		return false
	return world.get("turns") == null or not world["turns"].in_combat


## 보여 줄 장면들: [{"id", "text", "land", "sky", "mark", "who"}]
static func slides(world: Dictionary) -> Array:
	var out: Array = []
	for st: Dictionary in RulesDB.get_entry("epilogue", "main").get("stages", []):
		if st.has("when") and not Quests.cond_met(world, st["when"]):
			continue
		var n := 0
		if st.has("fallen") and fallen(world, str(st.get("who", ""))):
			var f: Dictionary = st["fallen"].duplicate()
			f["who"] = str(st["who"])
			out.append(f)
			continue
		for s: Dictionary in st["slides"]:
			if s.has("when") and not Quests.cond_met(world, s["when"]):
				continue
			var o := s.duplicate()
			o["who"] = str(st.get("who", ""))
			out.append(o)
			n += 1
			if str(st.get("pick", "first")) == "first" or n >= int(st.get("max", 99)):
				break
	return out


## 되살리지 않은 채 결말을 맞은 동료(파티·캠프에 죽은 채로 있다)
static func fallen(world: Dictionary, who: String) -> bool:
	var c := PartyLeave.find(world, who)
	return c != null and c.dead


## 초상에 쓸 사람: 파티·캠프에 있으면 그대로, 떠났으면 떠난 노드, 그것도 없으면 맵 데이터의 동료 명세로 새로 만든다("own" = 화면이 치울 것)
static func person(world: Dictionary, who: String) -> Dictionary:
	if who == "player":
		for c: Node in world.get("party", []) + world.get("roster", []):
			if is_instance_valid(c) and c.has_meta("leader"):
				return {"node": c, "own": false}
		var party: Array = world.get("party", [])
		return {} if party.is_empty() else {"node": party[0], "own": false}
	var c := PartyLeave.find(world, who)
	if c != null:
		return {"node": c, "own": false}
	for d: Node in world.get("departed", []):
		if is_instance_valid(d) and str(d.name) == who:
			return {"node": d, "own": false}
	var WB: Variant = load("res://scripts/rules/world_builder.gd")
	for m: Dictionary in RulesDB.entries("map"):
		for sp: Dictionary in m.get("spawns", []):
			if str(sp.get("id", "")) == who and sp.has("companion"):
				var n: Node = load("res://scripts/rules/character_builder.gd").build(WB.companion_spec(sp["companion"], 10))["creature"]
				if n == null:
					return {}
				n.name = who
				return {"node": n, "own": true}
	return {}
