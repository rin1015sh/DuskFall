extends RefCounted
## 마지막 행렬(2026-12-27 — 칼레단 축제 거리): 맵 `marches` [{zone, faction, path, per_round, when?, set, lamp_flag, rise?, sign, blocked, text, lost}].
##   그 구역에서 싸움이 나면 등을 든 faction이 우리 편이 되어 길(path — 꺾이는 칸들)을 따라 걷는다. 누군가의 차례가 끝날 때마다 한 칸, 라운드에 per_round 칸까지(모자란 걸음은 라운드 끝에 채운다).
##   앞 칸에 적이 서 있으면 그 자리에 멈춘다. 우리 편이 서 있으면 비켜 지나간다. 걷는 이는 순서에 들지 않고 싸우지 않지만 맞으면 쓰러지고, 그 등은 꺼진다.
##   길 끝에 닿으면 떠난다. 모두 닿거나 쓰러졌을 때 하나라도 닿았으면 남은 적이 물러나고 이긴다. 적을 먼저 다 쓰러뜨리면 남은 이는 무사히 닿은 것으로 친다.
##   닿은 수만큼 깃발 <lamp_flag>_1..n이 선다(광장의 등). rise = 라운드마다 행렬 앞길에 새로 일어나는 적(경험치 없음 — 다 잡는 것이 목표가 아니다).
## 이름·길은 데이터가 정한다. TurnManager가 전투 시작·차례 끝·라운드 시작·전투 끝에 부른다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Encounters := preload("res://scripts/rules/encounters.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")
const AHEAD := Vector2i(5, 12)  # 새 적은 맨 앞 등에서 이만큼 앞길 둘레에 선다


## 지금 싸움의 행렬(없으면 {})
static func entry(world: Dictionary) -> Dictionary:
	return world["march"]["entry"] if world.has("march") else {}


static func walkers(world: Dictionary) -> Array:
	return world["march"]["who"].filter(func(c: Variant) -> bool: return is_instance_valid(c) and not c.dead and not c.is_down() and world["grid"].has_creature(c)) if world.has("march") else []


static func combat_start(world: Dictionary) -> void:
	world.erase("march")
	if not world.has("map_id"):
		return
	for e: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("marches", []):
		if str(e["zone"]) != str(world["turns"].zone) or world.get("flags", {}).has(str(e["set"][0])) or not Dialogue.requires_met(world, e.get("when", [])):
			continue
		var who: Array = world["grid"].creatures().filter(func(c: Node) -> bool: return c.faction == str(e["faction"]) and not c.dead)
		if who.is_empty():
			continue
		var path := cells(e["path"])
		who.sort_custom(func(a: Node, b: Node) -> bool: return path.find(world["grid"].cell_of(a)) > path.find(world["grid"].cell_of(b)))
		for c: Node in who:
			c.team = "party"
			c.set_meta("ally", true)
			c.set_meta("marching", true)
			world["turns"].order.erase(c)
		world["march"] = {"entry": e, "path": path, "who": who, "steps": 0, "arrived": 0, "total": who.size(), "stuck": false}
		_say(world, "sign", e["sign"])
		return


## 꺾이는 칸들 → 지나는 칸 전부(팔방 걸음)
static func cells(points: Array) -> Array:
	var out: Array = [Vector2i(int(points[0][0]), int(points[0][1]))]
	for i in range(1, points.size()):
		var to := Vector2i(int(points[i][0]), int(points[i][1]))
		while out[-1] != to:
			out.append(out[-1] + (to - out[-1]).sign())
	return out


## 차례가 끝날 때마다 한 걸음
static func after_turn(world: Dictionary) -> void:
	if not world.has("march") or int(world["march"]["steps"]) >= int(entry(world)["per_round"]):
		return
	world["march"]["steps"] += 1
	_step(world)


## 라운드가 시작될 때: 모자란 걸음을 채우고 앞길에 새 적이 일어난다. 새로 온 이들을 돌려준다
static func round_start(world: Dictionary) -> Array:
	if not world.has("march"):
		return []
	while world.has("march") and int(world["march"]["steps"]) < int(entry(world)["per_round"]):
		world["march"]["steps"] += 1
		_step(world)
	if not world.has("march") or walkers(world).is_empty():
		return []
	world["march"]["steps"] = 0
	return _rise(world)


static func _step(world: Dictionary) -> void:
	var m: Dictionary = world["march"]
	var path: Array = m["path"]
	var stuck := false
	for c: Node in walkers(world):  # 앞사람부터
		var at := path.find(world["grid"].cell_of(c))
		if at < 0:  # 밀려났다: 가장 가까운 길로 돌아온다
			var near := _nearest(world, path, world["grid"].cell_of(c))
			if near >= 0:
				world["grid"].move_creature(c, path[near])
			continue
		if at >= path.size() - 1:
			_arrive(world, c)
			continue
		var to := _next(world, path, at)
		if to < 0:
			stuck = stuck or _foe_at(world, path[at + 1])
			continue
		c.facing = path[to] - path[at]
		world["grid"].move_creature(c, path[to])
	if stuck and not m["stuck"]:
		_say(world, "sign", m["entry"]["blocked"])
	m["stuck"] = stuck
	if walkers(world).is_empty():
		_over(world)


## 다음에 설 칸 번호(-1 = 멈춤): 바로 앞에 적·물건이 있으면 멈추고, 우리 편이면 그 너머 빈 칸(셋까지)으로 비켜 지난다
static func _next(world: Dictionary, path: Array, at: int) -> int:
	for i in range(at + 1, mini(at + 4, path.size())):
		if world["grid"].blocks_movement(path[i]) or _foe_at(world, path[i]):
			return -1
		var o: Node = world["grid"].creature_at(path[i])
		if o == null:
			return i
		if o.has_meta("marching"):
			return -1
	return -1


static func _foe_at(world: Dictionary, c: Vector2i) -> bool:
	var o: Node = world["grid"].creature_at(c)
	return o != null and o.team == "enemy"


static func _nearest(world: Dictionary, path: Array, c: Vector2i) -> int:
	var best := -1
	for i in path.size():
		if world["grid"].creature_at(path[i]) == null and (best < 0 or world["grid"].distance(path[i], c) < world["grid"].distance(path[best], c)):
			best = i
	return best


static func _arrive(world: Dictionary, c: Node) -> void:
	var m: Dictionary = world["march"]
	m["arrived"] += 1
	_leave(world, c)
	_say(world, "sign", {"ko": "%s (%d / %d)" % [m["entry"]["arrive"]["ko"], m["arrived"], m["total"]], "en": "%s (%d of %d)" % [m["entry"]["arrive"]["en"], m["arrived"], m["total"]]})


static func _leave(world: Dictionary, c: Node) -> void:
	c.set_meta("retreated", true)
	c.team = "neutral"
	world["grid"].remove(c)
	load("res://scripts/rules/story_spawns.gd").mark_gone(world, c, false)
	if not world.has("departed"):
		world["departed"] = []
	world["departed"].append(c)


## 걷는 이가 아무도 안 남았다: 하나라도 닿았으면 남은 적이 물러난다
static func _over(world: Dictionary) -> void:
	var m: Dictionary = world["march"]
	if int(m["arrived"]) == 0:
		_say(world, "text", m["entry"]["lost"])
		return
	_say(world, "text", m["entry"]["text"])
	m["done"] = true
	for c: Node in world["grid"].creatures().duplicate():
		if c.team == "enemy" and not c.dead and c in world["turns"].order + world["turns"]._pending:
			world["turns"]._pending.erase(c)
			load("res://scripts/rules/retreat.gd").retreat(world, c)


static func _rise(world: Dictionary) -> Array:
	var m: Dictionary = world["march"]
	var r: Dictionary = m["entry"].get("rise", {})
	if r.is_empty():
		return []
	var level := str(Difficulty.of(world)["id"])
	if int(m.get("risen", 0)) >= int(r["times"].get(level, 0)):
		return []
	var foes: int = world["turns"].order.filter(func(c: Node) -> bool: return c.team == "enemy" and not c.dead).size()
	var n := mini(int(r["count"].get(level, 0)), int(r["most"]) - foes)
	var head: int = m["path"].find(world["grid"].cell_of(walkers(world)[0]))
	var spots: Array = r["cells"].map(func(c: Array) -> Vector2i: return Vector2i(int(c[0]), int(c[1]))).filter(func(c: Vector2i) -> bool:
		var i := _path_near(m["path"], c) - head
		return i >= AHEAD.x and i <= AHEAD.y)
	var out: Array = []
	for i in mini(n, spots.size()):
		var c := Encounters._spawn(world, str(r["monster"]), spots.pop_at(Dice.die(spots.size()) - 1), "march_%d_%d" % [int(world["turns"].round_number), i])
		if c != null:
			c.set_meta("xp_given", true)
			out.append(c)
	if not out.is_empty():
		m["risen"] = int(m.get("risen", 0)) + 1
		_say(world, "sign", r["text"])
	return out


static func _path_near(path: Array, c: Vector2i) -> int:
	var best := 0
	for i in path.size():
		if maxi(absi(path[i].x - c.x), absi(path[i].y - c.y)) < maxi(absi(path[best].x - c.x), absi(path[best].y - c.y)):
			best = i
	return best


static func finish(world: Dictionary, outcome: String) -> void:
	if not world.has("march"):
		return
	var m: Dictionary = world["march"]
	if outcome == "victory":
		for c: Node in walkers(world):
			m["arrived"] += 1
			_leave(world, c)
		if not world.has("flags"):
			world["flags"] = {}
		for f: String in m["entry"]["set"]:
			world["flags"][f] = true
		for i in int(m["arrived"]):
			world["flags"]["%s_%d" % [m["entry"]["lamp_flag"], i + 1]] = true
	for c: Variant in m["who"]:
		if is_instance_valid(c):
			c.remove_meta("marching")
	world.erase("march")
	if outcome == "victory":
		load("res://scripts/rules/quests.gd").apply_flags(world)


static func _say(world: Dictionary, kind: String, text: Dictionary) -> void:
	Dice.log_text(str(text["ko"]))
	EventBus.on_wave.emit({"kind": kind, "text": text, "round": int(world["turns"].round_number)})
