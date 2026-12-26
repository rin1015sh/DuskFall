extends RefCounted
## 사건 장부와 관계(룰북 5단계, 2026-12-25 — 기획서 6-1). 한 일은 한 곳에 적고, 관계마다 다르게 읽는다.
##   world["deeds"]    [{id, kind, who, as, victim, community, map, worth, settled}] 저지른 일(law.gd·pickpocket.gd가 적는다)
##   world["deeds_seen"] {deed id: true} 이야기 깃발로 정해지는 일(data/content/deeds.json) 중 이미 헤아린 것
##   world["regard"]   {동료: {표식: 횟수}} 동료가 곁에서 본 일. 표식 여덟: MARKS. 점수(호감도)는 favor.gd — 같은 일이 둘 다 바꾼다
##   world["standing"] {공동체: {"value": −3~3, "why": [까닭 셋까지 {ko, en}]}}
##   world["memory"]   {인물: [일 최대 넷]} 그 사람이 기억하는 일(대화 조건 knows:)
## 동료마다 어떤 표식을 좋게·언짢게 보는지는 data/rules/regard.json. 코드에는 이름을 적지 않는다.

const MARKS := {"mercy": {"ko": "자비", "en": "mercy"}, "cruelty": {"ko": "잔혹", "en": "cruelty"},
	"honesty": {"ko": "정직", "en": "honesty"}, "deceit": {"ko": "기만", "en": "deceit"}, "greed": {"ko": "욕심", "en": "greed"},
	"sacrifice": {"ko": "희생", "en": "sacrifice"}, "freedom": {"ko": "자유", "en": "freedom"}, "order": {"ko": "질서", "en": "order"}}
const NEAR := 12  # 칸 — 이 안에서 한 일은 본다
const WARM := 2  # 마음이 기울기 시작(대화 조건 warm:)
const STEADY := 3  # 이만큼 쌓이면 그 사람을 두고 "그런 사람"이라고 말한다
const STEPS := {-2: {"ko": "원수", "en": "Enemy"}, -1: {"ko": "꺼림", "en": "Shunned"}, 0: {"ko": "모름", "en": "Unknown"},
	1: {"ko": "이웃", "en": "Neighbor"}, 2: {"ko": "은인", "en": "Benefactor"}}


## 이야기 깃발이 바뀐 뒤(quests.apply_flags): 새로 맞는 일을 헤아린다. 한꺼번에 많으면(옛 저장) 조용히.
static func sync(world: Dictionary) -> void:
	var seen: Dictionary = world.get_or_add("deeds_seen", {})
	var flags: Dictionary = world.get("flags", {})
	var fresh: Array = RulesDB.entries_ro("deed").filter(func(d: Dictionary) -> bool: return flags.has(str(d["flag"])) and not seen.has(d["id"]))
	for d: Dictionary in fresh:
		seen[d["id"]] = true
		mark(world, d.get("marks", []), fresh.size() > 3, not d.get("standing", {}).is_empty(), "", int(d.get("size", 5)))
		for who: String in d.get("favor", {}):  # 그 사람 제 일(캠프에서 쉬고 있어도 안다)
			var c: Node = load("res://scripts/rules/party_leave.gd").find(world, who)
			if c != null:
				load("res://scripts/rules/favor.gd").add(world, who, int(d["favor"][who]), c, fresh.size() > 3)
		for com: String in d.get("standing", {}):
			shift(world, com, int(d["standing"][com]), d.get("text", {}))


## 지금 당신을 보고 있는 동료 {id: 생물}: 파티, 그리고 아직 합류하지 않았지만 만난 사람(regard.json met — 2026-12-26)이 가까이 있을 때(NEAR).
## heard = 소문난 일(공동체의 마음이 바뀐 일)이면 만난 사람 모두, who = 그 사람만(대화에서 직접 말해 준 일). 눈앞에 없으면 값이 null.
static func watchers(world: Dictionary, heard: bool = false, who: String = "") -> Dictionary:
	var names := {}
	for c: Variant in world.get("party", []):
		if is_instance_valid(c) and not c.dead and RulesDB.has_entry("regard", str(c.name)):
			names[str(c.name)] = c
	for r: Dictionary in RulesDB.entries_ro("regard"):
		var id := str(r["id"])
		if not names.has(id) and _knows_you(world, r):
			var c: Node = _near(world, id)
			if c != null or heard or who == id:
				names[id] = c
	return names if who == "" else {who: names.get(who)}


## 곁에 있는 동료가 이 표식을 본다. size = 호감도가 바뀌는 크기(favor.gd: 말 1 · 일 5 · 큰일 10)
static func mark(world: Dictionary, marks: Array, quiet: bool = false, heard: bool = false, who: String = "", size: int = 5) -> void:
	var all: Dictionary = world.get_or_add("regard", {})
	var names := watchers(world, heard, who)
	for n: String in names:
		if RulesDB.get_entry("regard", n).get("likes", {}).is_empty():
			continue
		var mine: Dictionary = all.get_or_add(n, {})
		for m: String in marks:
			mine[m] = int(mine.get(m, 0)) + 1
		var Favor: Variant = load("res://scripts/rules/favor.gd")
		Favor.add(world, n, Favor.taste(n, marks) * size, names[n], quiet)


## 만났고 아직 어디에도 들지 않은 사람인가(캠프에서 쉬는 동료는 보지 못한 일)
static func _knows_you(world: Dictionary, r: Dictionary) -> bool:
	var f: Dictionary = world.get("flags", {})
	return r.has("met") and f.has(r["met"]) and not f.has("dead_" + str(r["id"])) and not f.has(str(r["id"]) + "_recruited")


static func _near(world: Dictionary, id: String) -> Node:
	var grid: Variant = world.get("grid")
	if not grid is Node:
		return null
	for c: Node in grid.creatures():
		if str(c.name) == id and not c.dead:
			var at: Vector2i = grid.cell_of(c)
			return c if world.get("party", []).any(func(p: Variant) -> bool:
				return is_instance_valid(p) and grid.has_creature(p) and maxi(absi(grid.cell_of(p).x - at.x), absi(grid.cell_of(p).y - at.y)) <= NEAR) else null
	return null


static func seen_count(world: Dictionary, who: String, m: String) -> int:
	return int(world.get("regard", {}).get(who, {}).get(m, 0))


## 그 동료의 마음이 기운 쪽: 좋게 본 일 − 언짢게 본 일(대화 조건에만 쓴다. 화면에는 문장으로)
static func leaning(world: Dictionary, who: String) -> int:
	var likes: Dictionary = RulesDB.get_entry("regard", who).get("likes", {})
	var n := 0
	for m: String in likes:
		n += int(likes[m]) * seen_count(world, who, m)
	return n


## 가장 많이 본 표식(마지막 밤의 첫마디 등). 없으면 ""
static func strongest(world: Dictionary, who: String) -> String:
	var best := ""
	for m: String in MARKS:
		if seen_count(world, who, m) > (seen_count(world, who, best) if best != "" else 0):
			best = m
	return best


## 동료의 마음 한 줄(관계 탭)
static func regard_line(world: Dictionary, who: String) -> Dictionary:
	var top := strongest(world, who)
	if top == "":
		return {"ko": "아직 당신을 재고 있다.", "en": "Still taking your measure."}
	var likes: int = int(RulesDB.get_entry("regard", who).get("likes", {}).get(top, 0))
	var tone: Dictionary = {1: {"ko": "그 점을 믿는다.", "en": "They trust that."}, 0: {"ko": "아직 판단하지 않았다.", "en": "They haven't judged it yet."},
		-1: {"ko": "그 점이 마음에 걸린다.", "en": "It troubles them."}}[signi(likes)]
	return {"ko": "당신에게서 %s을(를) 가장 많이 보았다. %s" % [MARKS[top]["ko"], tone["ko"]],
		"en": "What they've seen most in you is %s. %s" % [MARKS[top]["en"], tone["en"]]}


# ---------- 공동체 ----------

static func community_of(faction: String) -> Dictionary:
	if faction != "":
		for c: Dictionary in RulesDB.entries_ro("community"):
			if faction in c["factions"]:
				return c
	return {}


static func standing(world: Dictionary, com: String) -> int:
	return int(world.get("standing", {}).get(com, {}).get("value", 0))


## 다섯 단계 −2~2
static func step(world: Dictionary, com: String) -> int:
	var v := standing(world, com)
	return -2 if v <= -3 else -1 if v < 0 else 2 if v >= 3 else 1 if v > 0 else 0


static func shift(world: Dictionary, com: String, by: int, why: Dictionary = {}) -> void:
	if com == "" or by == 0:
		return
	var st: Dictionary = world.get_or_add("standing", {}).get_or_add(com, {"value": 0, "why": []})
	st["value"] = clampi(int(st["value"]) + by, -3, 3)
	if not why.is_empty():
		st["why"] = ([why] + st["why"]).slice(0, 3)


# ---------- 저지른 일 ----------

static func record(world: Dictionary, kind: String, who: Node, victim: Node, worth: int = 0, unknown: bool = false) -> Dictionary:
	var list: Array = world.get_or_add("deeds", [])
	var com := str(community_of(victim.faction if victim != null else "").get("id", ""))
	var d := {"id": list.size() + 1, "kind": kind, "who": str(who.name) if who != null else "", "as": "" if unknown else str(who.name) if who != null else "",
		"victim": str(victim.name) if victim != null else "", "community": com, "map": str(world.get("map_id", "")), "worth": worth, "settled": ""}
	list.append(d)
	if victim != null and not unknown:
		remember(world, str(victim.name), kind)
	return d


static func remember(world: Dictionary, npc: String, what: String) -> void:
	var m: Array = world.get_or_add("memory", {}).get_or_add(npc, [])
	if not what in m:
		m.append(what)
		if m.size() > 4:
			m.pop_front()


static func remembers(world: Dictionary, npc: String, what: String) -> bool:
	return what in world.get("memory", {}).get(npc, [])
