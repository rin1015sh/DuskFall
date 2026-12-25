extends RefCounted
## 일감표(2026-12-25, 룰북 5단계): 마을 사람이 자리 두세 곳을 돌며 그 자리의 일을 한다. 시간이 아니라 순서다.
##   data/content/chores.json {map, who(스폰 id), when, round: [{cell, act, sec, gossip}]} — 도착하면 EventBus.on_chore로 동작을 알린다.
##   data/content/gossips.json — gossip 자리에 이르렀을 때 두 사람이 주고받는 말. 한 판에 한 번씩(world.heard).
## 파티가 세 칸 안에 오면 멈춰 돌아본다(말을 걸려는데 걸어가 버리지 않게). 이끄는 이에게서 먼 사람은 셈하지 않는다(웹 부담).
## 전투·추궁·의심 중에는 멈춘다. 죽은 사람·영입한 동료·순찰(patrol)이 있는 이는 돌지 않는다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const NEAR := 24    # 이보다 멀면 세워 둔다
const STOP := 3     # 파티가 이만큼 오면 멈춘다
const EAR := 11     # 말소리가 들리는 거리
const TICK := 0.2
const CPS := 1.5    # 걷는 빠르기(칸/초)

static var _by_map := {}


static func of_map(map_id: String) -> Array:
	if not _by_map.has(map_id):
		_by_map[map_id] = RulesDB.entries("chore").filter(func(d: Dictionary) -> bool: return str(d["map"]) == map_id)
	return _by_map[map_id]


## 탐험 틱(Exploration.advance)마다
static func advance(ex: Node, delta: float) -> void:
	delta += float(ex.get_meta("daily_t", 0.0))  # 0.2초마다 한 번(매 프레임 온 맵을 훑지 않게)
	ex.set_meta("daily_t", delta if delta < TICK else 0.0)
	if delta < TICK:
		return
	var world: Dictionary = ex.world
	var list := of_map(str(world.get("map_id", "")))
	if list.is_empty() or ex.leader == null or not is_instance_valid(ex.leader):
		return
	var grid: Node = world["grid"]
	if not grid.has_creature(ex.leader):
		return
	var here: Vector2i = grid.cell_of(ex.leader)
	var who := {}
	for o: Node in grid.creatures():
		who[str(o.name)] = o
	for d: Dictionary in list:
		var o: Node = who.get(str(d["who"]))
		if o == null or o.dead or o.team == "party" or o.is_incapacitated() or o.has_meta("patrol") or grid.distance(grid.cell_of(o), here) > NEAR:
			continue
		_step(ex, d, o, who, delta)


static func _step(ex: Node, d: Dictionary, o: Node, who: Dictionary, delta: float) -> void:
	var world: Dictionary = ex.world
	var grid: Node = world["grid"]
	for p: Node in ex.party:
		if is_instance_valid(p) and not p.dead and grid.distance_between(p, o) <= STOP:
			if ex.walks.has(o):
				ex.stop_walk(o)
			return
	if ex.walks.has(o):
		return
	var wait: float = float(o.get_meta("chore_wait", 0.0)) - delta
	if wait > 0.0:
		o.set_meta("chore_wait", wait)
		return
	if d.has("when") and not Dialogue.requires_met(world, d["when"]):
		o.set_meta("chore_wait", 5.0)
		return
	var round_: Array = d["round"]
	var i: int = (int(o.get_meta("chore_i", 0)) + 1) % round_.size()
	o.set_meta("chore_i", i)
	var spot: Dictionary = round_[i]
	o.set_meta("chore_wait", float(spot["sec"]) + 1.0)
	var cell := Vector2i(int(spot["cell"][0]), int(spot["cell"][1]))
	var there := func() -> void:
		if not is_instance_valid(o) or o.dead:
			return
		o.set_meta("chore_wait", float(spot["sec"]))
		EventBus.on_chore.emit({"creature": o, "act": str(spot["act"]), "sec": float(spot["sec"])})
		if spot.get("gossip", false):
			talk(world, o, who, ex.leader)
	if grid.cell_of(o) == cell:
		there.call()
	elif not ex.walk_to(o, cell, Vector2(-1, -1), there, CPS):
		o.set_meta("chore_wait", 2.0)  # 막혔다 — 다음 자리로


## 두 사람의 말 하나: 말할 이들이 모두 살아 있고 여덟 칸 안에 있으며 파티가 들을 수 있을 때. 결과: 시작했나
static func talk(world: Dictionary, o: Node, who: Dictionary, listener: Node) -> bool:
	var grid: Node = world["grid"]
	if listener == null or grid.distance_between(listener, o) > EAR:
		return false
	var heard: Dictionary = world.get_or_add("heard", {})
	for g: Dictionary in RulesDB.entries_ro("gossip"):
		if heard.has(g["id"]) or str(g["map"]) != str(world.get("map_id", "")) or not str(o.name) in g["who"]:
			continue
		if not Dialogue.requires_met(world, g.get("when", [])):
			continue
		var cast: Array = (g["who"] as Array).map(func(n: String) -> Variant: return who.get(n))
		if cast.any(func(c: Variant) -> bool: return c == null or c.dead or grid.distance_between(c, o) > 14):
			continue
		heard[g["id"]] = true
		EventBus.on_gossip.emit(cast, g["lines"])
		return true
	return false
