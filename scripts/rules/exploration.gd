extends Node
## 탐험(룰북 5단계 '실시간 규칙'): 실시간 6초 틱, 파티 이동(리더를 따라감, 묶기·풀기), 은신 켜고 끄기,
## 원뿔 판정(들어갈 때·틱마다), 함정 자동 지각·발동, 발견·적대 행동이면 전투 시작(전투 구역, 기습).
## world["explore"] = 이 노드. 실시간에서는 반응이 발동하지 않는다(적대 행동은 전투를 시작한다).

const Daily := preload("res://scripts/rules/daily.gd")
const TalkSpots := preload("res://scripts/rules/talk_spots.gd")
const MapReveal := preload("res://scripts/rules/map_reveal.gd")
const FloorLinks := preload("res://scripts/rules/floor_links.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Plates := preload("res://scripts/rules/plates.gd")
const Trials := preload("res://scripts/rules/trials.gd")
const Secrets := preload("res://scripts/rules/secrets.gd")
const Banter := preload("res://scripts/rules/banter.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const ZoneTalk := preload("res://scripts/rules/zone_talk.gd")
const Trespass := preload("res://scripts/rules/trespass.gd")
const Law := preload("res://scripts/rules/law.gd")
const Pickpocket := preload("res://scripts/rules/pickpocket.gd")

var world: Dictionary = {}
## 활성 파티(최대 4)
var party: Array = []
var leader: Node = null
## 묶인 파티원(리더를 따라가고 은신도 함께 켜진다)
var linked := {}
## 전투 시작 알림: [{"zone", "surprised", "reason"}]
var combat_requests: Array = []
var _moving := false
## 전투 중 구역 밖 파티원의 실시간 이동력(라운드마다 속도만큼, 직접 움직인 파티원은 자동 따라오기에서 뺀다)
var rt_budget := {}
var rt_manual := {}


func setup(w: Dictionary, p: Array) -> Node:
	world = w
	world["explore"] = self
	EventBus.realtime = not in_combat()
	party = p.duplicate()
	leader = party[0] if not party.is_empty() else null
	for c: Node in party:
		linked[c] = true
	if not EventBus.on_enter_tile.is_connected(_on_enter_tile):
		EventBus.on_enter_tile.connect(_on_enter_tile)
	if not EventBus.on_round_end.is_connected(_on_round_end):
		EventBus.on_round_end.connect(_on_round_end)
	return self


func _notification(what: int) -> void:
	if what == NOTIFICATION_PREDELETE:
		EventBus.realtime = false
		if EventBus.on_enter_tile.is_connected(_on_enter_tile):
			EventBus.on_enter_tile.disconnect(_on_enter_tile)
		if EventBus.on_round_end.is_connected(_on_round_end):
			EventBus.on_round_end.disconnect(_on_round_end)


## 수동 턴제(적 없는 턴제, 2026-12-05 B16)는 전투가 아니다 — 원뿔 발견·적대 행동·함정·맵 이동이 탐험처럼 일어나고
## 적이 알아채면 진짜 전투(start_combat)로 넘어간다. 6초 틱은 화면이 탐험 중에만 부른다(수동 턴제는 라운드가 시간을 센다).
func in_combat() -> bool:
	return world.get("turns") != null and world["turns"].in_combat and world["turns"].mode != "manual"


# ---------- 은신 ----------

## 은신 켜고 끔(탐험 중 비용 없음). 묶인 파티면 함께.
func set_sneak(c: Node, on: bool) -> void:
	var who: Array = party.filter(func(o: Node) -> bool: return linked.get(o, false)) if linked.get(c, false) else [c]
	for o: Node in who:
		o.sneaking = on
		if not on:
			o.remove_meta("stealth_total")
	for o: Node in who:
		_check_cones_for(o)


func link(c: Node, on: bool) -> void:
	linked[c] = on


# ---------- 이동 ----------

## 리더(또는 풀린 한 명)를 칸으로 옮긴다. 묶인 파티원은 뒤를 따른다. 결과: 옮긴 칸 수.
func move_to(c: Node, to: Vector2i) -> int:
	if in_combat():
		return 0
	var grid: Node = world["grid"]
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != c and not o.is_hostile_to(c))
	var p: Dictionary = _route(c, to, allies)
	if p.is_empty():
		# 걸어서 못 가면(높은 바위 위 등) 점프로 내려가 이어 간다(탐험 중 점프는 비용 없음, 2단계 이상 떨어지면 낙하 피해)
		var land := _jump_spot(c, to, allies)
		if land.x < 0 or not jump(c, land):
			return 0
		return 1 + move_to(c, to)
	var steps := 0
	var trail: Array[Vector2i] = [grid.cell_of(c)]
	for nxt: Vector2i in p["path"]:
		if in_combat() or c.dead or world.has("pending_dialogue"):
			break
		var other: Node = grid.creature_at(nxt)
		if other != null and other != c:
			# 우리 편(파티·캠프에서 쉬는 동료)과는 자리를 바꿔 지나간다(좁은 통로)
			if _ours(other) and grid.size_of(other) == 1 and grid.size_of(c) == 1:
				grid.move_creature(other, grid.cell_of(c))
			else:
				break
		c.facing = Vector2i(signi(nxt.x - grid.cell_of(c).x), signi(nxt.y - grid.cell_of(c).y))
		grid.move_creature(c, nxt)
		trail.push_front(nxt)
		steps += 1
		if c == leader or linked.get(c, false):
			_follow(c, trail)
		if world.has("trial_back"):
			Trials.settle(self)
			break
	return steps


## 자리를 바꿔 지나갈 수 있는 이: 파티원과 캠프에서 쉬는 동료(2026-12-24 — 쉬는 동료가 길목에 서면 나갈 수 없었다)
func _ours(o: Node) -> bool:
	return o in party or o in world.get("roster", [])


## 걷는 길. 자리를 바꿔 줄 수 없는 이(중립 인물)가 길 위에 서 있으면 돌아가는 길을 먼저 고른다
## (2026-12-24 — 중립 인물을 뚫고 가는 길을 골라 그 앞에서 멈춰 섰다). 돌아갈 길이 없으면 그 앞까지.
func _route(c: Node, to: Vector2i, allies: Array) -> Dictionary:
	var grid: Node = world["grid"]
	var p: Dictionary = grid.find_path(c, to, -1, allies, Trials.penalty(world))
	for n: Vector2i in p.get("path", []):
		var o := _blocker(c, n)
		if o != null and not _ours(o):
			var q: Dictionary = grid.find_path(c, to, -1, allies.filter(_ours))
			return p if q.is_empty() else q
	return p


## 방향 걸음(WASD — 컨트롤러식 직접 이동): dir 쪽 이웃 칸으로 한 칸. 대각선이 막히면(벽 모서리 등) 가로·세로 중 되는 쪽으로.
## 돌아가는 길을 찾지 않는다(한 걸음에 바로 닿는 칸만). 결과: 걸었으면 true.
func step_dir(c: Node, dir: Vector2i) -> bool:
	if in_combat() or c == null or c.dead or dir == Vector2i.ZERO:
		return false
	var grid: Node = world["grid"]
	var from: Vector2i = grid.cell_of(c)
	var tries: Array[Vector2i] = [dir]
	if dir.x != 0 and dir.y != 0:
		tries.append(Vector2i(dir.x, 0))
		tries.append(Vector2i(0, dir.y))
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != c and not o.is_hostile_to(c))
	for d: Vector2i in tries:
		var to: Vector2i = from + d
		if not grid.in_bounds(to) or grid.blocks_movement(to):
			continue
		var other: Node = grid.creature_at(to)
		if other != null and not _ours(other):
			continue
		var p: Dictionary = grid.find_path(c, to, -1, allies)
		if p.is_empty() or (p["path"] as Array).size() != 1:
			continue
		return move_to(c, to) > 0
	return false


## 탐험 중 점프(실시간이라 행동·이동력 비용 없음). 거리·착지·높이 제한은 전투 점프와 같다(3단계).
## 걷던 중이면 걷기를 멈추고(옛 길을 이어 걷지 않게) 연속 위치를 착지 칸 가운데로 — 화면은 호를 그리며 날아간다(actor_view).
func jump(c: Node, to: Vector2i) -> bool:
	var grid: Node = world["grid"]
	var from: Vector2i = grid.cell_of(c)
	if Combat.jump_problem(grid, c, to) != "":
		return false
	walks.erase(c)
	grid.move_creature(c, to)
	pos[c] = center_of(c, to)
	load("res://scripts/rules/fragile.gd").jolt(c)
	var drop: int = grid.height(from) - grid.height(to)
	if drop >= 2:
		Physics.fall(c, drop, grid.surface_id(to))
	return true


## 목적지로 이어지는 점프 착지 칸(낙하가 가장 작은 곳 → 목적지에 가까운 곳).
func _jump_spot(c: Node, to: Vector2i, allies: Array) -> Vector2i:
	var grid: Node = world["grid"]
	var from: Vector2i = grid.cell_of(c)
	var reach: int = Combat.jump_distance(c)
	var best := Vector2i(-1, -1)
	var best_key := Vector2i(1 << 20, 1 << 20)
	var dead := {}  # 목적지로 못 가는 땅(한 칸이 못 가면 거기서 걸어 닿는 칸도 모두 못 간다 — 칸마다 온 맵을 뒤지지 않게, 2026-12-27)
	for dy in range(-reach, reach + 1):
		for dx in range(-reach, reach + 1):
			var n := from + Vector2i(dx, dy)
			if n == from or dead.has(n) or not grid.in_bounds(n) or grid.blocks_movement(n) or grid.creature_at(n) != null:
				continue
			if grid.height(n) - grid.height(from) > 1 or not grid.has_line_of_sight(from, n, true):
				continue
			var key := Vector2i(maxi(0, grid.height(from) - grid.height(n)), grid.distance(n, to))
			if key.x > best_key.x or (key.x == best_key.x and key.y >= best_key.y):
				continue
			# 그 칸에서 목적지까지 걸어갈 수 있어야 한다
			var saved: Vector2i = grid.cell_of(c)
			grid._placement[c]["cell"] = n
			var ok: bool = n == to or not grid.find_path(c, to, -1, allies).is_empty()
			if not ok:
				dead.merge(grid.reachable_from(c, allies))
			grid._placement[c]["cell"] = saved
			if ok:
				best = n
				best_key = key
	return best


## 묶인 파티원이 리더가 지나간 자리를 따라간다(줄 대형). 리더가 한 칸 갈 때마다 각자 한 칸씩,
## 멀리 떨어져 있으면 지름길로 다가온다(실시간이라 거리 제한 없음).
func _follow(lead: Node, trail: Array[Vector2i]) -> void:
	var grid: Node = world["grid"]
	var i := 1
	for o: Node in party:
		if o == lead or not linked.get(o, false) or o.dead or o.is_down() or not grid.has_creature(o) or _apart(o, lead):
			continue
		var want: Vector2i = trail[mini(i, trail.size() - 1)]
		i += 1
		if grid.distance(grid.cell_of(o), grid.cell_of(lead)) <= i - 1:
			continue
		var path: Dictionary = grid.find_path(o, want, -1, party)
		if path.is_empty() or path["path"].is_empty():
			continue
		for k in (1 if grid.distance(grid.cell_of(o), want) <= 3 else 2):
			if k >= path["path"].size():
				break
			var step: Vector2i = path["path"][k]
			if grid.creature_at(step) != null:
				break
			o.facing = Vector2i(signi(step.x - grid.cell_of(o).x), signi(step.y - grid.cell_of(o).y))
			grid.move_creature(o, step)
			if in_combat() or world.has("pending_dialogue"):
				return


## 모이기: 묶인 파티원이 리더 뒤 가까운 칸으로 걸어온다(실시간 이동, 은신·원뿔 판정은 그대로 돈다).
func regroup() -> void:
	if in_combat() or leader == null:
		return
	var grid: Node = world["grid"]
	var near: Array[Vector2i] = []
	var lc: Vector2i = grid.cell_of(leader)
	for r in range(1, 4):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				var n := lc + Vector2i(dx, dy)
				if maxi(absi(dx), absi(dy)) == r and grid.in_bounds(n) and not grid.blocks_movement(n) and not n in near:
					near.append(n)
	var taken := {}
	for o: Node in party:
		if o == leader or not linked.get(o, false) or o.dead or o.is_down() or not grid.has_creature(o) or _apart(o, leader):
			continue
		if grid.distance(grid.cell_of(o), lc) <= 2:
			continue
		for n: Vector2i in near:
			if grid.creature_at(n) != null or taken.has(n):
				continue
			if live:
				# 자유 탐험: 그 자리까지 걸어온다
				if walk_to(o, n):
					taken[n] = true
					break
				continue
			var p: Dictionary = grid.find_path(o, n, -1, party)
			if p.is_empty():
				continue
			for step: Vector2i in p["path"]:
				if grid.creature_at(step) != null or in_combat() or world.has("pending_dialogue"):
					break
				o.facing = Vector2i(signi(step.x - grid.cell_of(o).x), signi(step.y - grid.cell_of(o).y))
				grid.move_creature(o, step)
			break
		if in_combat() or world.has("pending_dialogue"):
			return


func _on_enter_tile(c: Object, cell: Vector2i) -> void:
	if world.is_empty() or not world["grid"].has_creature(c):
		return
	# 함정 발동: 설치한 편(owner_team)이 있으면 그 반대편이 밟을 때(Glyph of Warding), 맵 함정은 전투 중 누가 밟아도(밀려 들어간 적 포함 — 감사 P2).
	# 탐험 중 파티는 Interact.on_party_enter(지각·발동), 탐험 중 적·중립은 자기 맵 함정을 안다(순찰이 밟지 않음)
	for t: Dictionary in world.get("traps", []):
		if t["state"] != "armed" or Vector2i(int(t["cell"][0]), int(t["cell"][1])) != cell:
			continue
		var owner: String = t.get("owner_team", "")
		if (owner != "" and c.team != owner) or (owner == "" and in_combat()):
			Interact.trigger(world, t, c)
	Plates.update(world)  # 압력판: 누가 밟든(전투 중에도), 내려온 판은 되돌림
	if in_combat():
		return
	if c == leader:
		for tr: Dictionary in world.get("transitions", []):
			if Vector2i(int(tr["cell"][0]), int(tr["cell"][1])) == cell and load("res://scripts/rules/dialogue.gd").requires_met(world, tr.get("when", [])):
				world["pending_travel"] = {"to": tr["to"], "spawn": tr["spawn"]}  # 화면이 맵을 바꾼다
	if c in party:
		Interact.on_party_enter(world, c)
		Trials.step(self, c, cell)  # 보이지 않는 다리(「해 없는 시험」)
		Plates.on_party_enter(world, c)  # 숨은 압력판·숨은 통로 자동 지각(함정과 같은 규칙)
		Secrets.on_party_enter(world, c)
		_check_discovery(cell)
		StorySpawns.walk_posts(world)  # 영입 전 동료가 볼일 보러 옮겨 간다
		MapReveal.update(world)  # 큰 지도: 가 본 칸·길잡이 지점
		ZoneTalk.on_party_enter(world, c, cell)  # 구역 진입 대화(대화 데이터 on_enter)
		_check_trespass(c, false)
		_check_cones_for(c)
	else:
		# 적이 움직이면 그 적의 원뿔도 다시 본다
		for p: Node in party:
			_observe(c, p)


## 장소 발견(BG3): 파티원이 발견 구역에 처음 들어가면 크기 × 파티 평균 레벨 경험치. 맵마다 한 번(world["discovered"]).
func _check_discovery(cell: Vector2i) -> void:
	var ds: Array = world.get("discoveries", [])
	if ds.is_empty():
		return
	var zs: PackedStringArray = world["grid"].zones(cell)
	if zs.is_empty():
		return
	if not world.has("discovered"):
		world["discovered"] = {}
	for d: Dictionary in ds:
		var key := "%s:%s" % [world.get("map_id", ""), d["zone"]]
		if not d["zone"] in zs or world["discovered"].has(key):
			continue
		world["discovered"][key] = true
		var P: Variant = load("res://scripts/rules/progression.gd")
		var xp: int = P.Levels.discovery_xp(str(d["size"]), P.party_level(world))
		var nm: Dictionary = d.get("name", {})
		P.award(world, xp, "장소 발견: " + str(nm.get("ko", d["zone"])))


func _check_cones_for(target: Node) -> void:
	for o: Node in world["grid"].creatures():
		if o != target and o.is_hostile_to(target):
			_observe(o, target)


## 원뿔 판정. 숨은 대상은 원뿔에 '들어올 때' 한 번만 굴리고, 머무는 동안은 틱마다(reroll) 다시 굴린다(5단계 은신 판정).
func _observe(observer: Node, target: Node, reroll: bool = false) -> void:
	if in_combat():
		return
	var inside: Dictionary = observer.get_meta("cone_inside", {})
	if not Stealth.in_cone(world["grid"], observer, target):
		inside.erase(target)
		observer.set_meta("cone_inside", inside)
		return
	var was_inside: bool = inside.has(target)
	inside[target] = true
	observer.set_meta("cone_inside", inside)
	if was_inside and target.sneaking and not reroll:
		return
	var r := Stealth.observe(world["grid"], observer, target)
	if r == "alerted":
		if world.has("pending_dialogue"):
			return  # 대화가 먼저 열린다
		# 같은 세력에 대화할 상대가 있으면 전투 대신 대화를 먼저 연다(한 번만)
		var talker := _talker_of(observer)
		if talker != null:
			talker.set_meta("dialogue_done", true)
			world["pending_dialogue"] = {"id": talker.get_meta("dialogue"), "npc": talker, "reason": "detected", "speaker": target}
			return
		_request_combat(observer, [], "발견", [target])


func _talker_of(o: Node) -> Node:
	TalkSpots.refresh(world)
	for c: Node in world["grid"].creatures():
		if c.dead or not c.has_meta("dialogue") or c.get_meta("dialogue_done", false):
			continue
		if (c == o or (o.faction != "" and c.faction == o.faction)) and not RulesDB.get_entry("dialogue", str(c.get_meta("dialogue"))).get("small", false):
			return c  # 잡담(small)은 싸움을 말리지 못한다
	return null


## 전투 중 구역 밖 파티원: 실시간으로 계속 움직여(라운드마다 속도만큼) 전투 중인 파티원 쪽으로 간다.
## 구역에 들어오면 TurnManager가 다음 라운드에 합류시킨다(3단계 전투 참가).
## 전투 중 구역 밖 파티원을 직접 옮긴다(실시간, 라운드마다 속도만큼). 결과: 옮긴 칸 수.
func realtime_move(c: Node, to: Vector2i) -> int:
	if not in_combat() or c in world["turns"].order or c in world["turns"]._pending:
		return 0
	var grid: Node = world["grid"]
	var p: Dictionary = grid.find_path(c, to, -1, party)
	if p.is_empty():
		return 0
	rt_manual[c] = true
	var budget: int = int(rt_budget.get(c, c.speed()))
	var steps := 0
	for nxt: Vector2i in p["path"]:
		if steps >= budget or grid.creature_at(nxt) != null:
			break
		c.facing = Vector2i(signi(nxt.x - grid.cell_of(c).x), signi(nxt.y - grid.cell_of(c).y))
		grid.move_creature(c, nxt)
		steps += 1
		if c in world["turns"]._pending:
			break  # 구역에 들어왔다 — 다음 라운드에 합류
	rt_budget[c] = budget - steps
	return steps


func _on_round_end() -> void:
	if not in_combat() or world.is_empty():
		return
	var manual := rt_manual.duplicate()
	rt_budget.clear()
	rt_manual.clear()
	var tm: Node = world["turns"]
	var grid: Node = world["grid"]
	var fighting: Array = party.filter(func(o: Node) -> bool: return o in tm.order and not o.dead)
	if fighting.is_empty():
		return
	var anchor: Node = fighting[0]
	for o: Node in party:
		if o in tm.order or o.dead or o.is_down() or not linked.get(o, false) or not grid.has_creature(o) or manual.has(o):
			continue
		var best := {}
		for dy in [-1, 0, 1]:
			for dx in [-1, 0, 1]:
				var n: Vector2i = grid.cell_of(anchor) + Vector2i(dx, dy) * 2
				if not grid.in_bounds(n) or grid.blocks_movement(n) or grid.creature_at(n) != null:
					continue
				var p: Dictionary = grid.find_path(o, n, -1, party)
				if not p.is_empty() and (best.is_empty() or int(p["cost"]) < int(best["cost"])):
					best = p
		if best.is_empty():
			continue
		var steps := 0
		for nxt: Vector2i in best["path"]:
			if steps >= o.speed() or grid.creature_at(nxt) != null or not in_combat():
				break
			o.facing = Vector2i(signi(nxt.x - grid.cell_of(o).x), signi(nxt.y - grid.cell_of(o).y))
			grid.move_creature(o, nxt)
			steps += 1
			if o in tm._pending:
				break
		# 구역 밖에서 싸움이 벌어지면(쫓아 나온 적) 3칸 안까지 다가온 파티원도 합류한다
		if not o in tm._pending:
			for q: Node in tm.order:
				if q.team == "enemy" and not q.dead and grid.distance_between(o, q) <= 3:
					tm._pending.append(o)
					break


# ---------- 시간 ----------

## 6초 틱: 지속시간·표면(TurnManager.tick), 원뿔 안에 머무는 은신 재판정, 의심·수색하는 적의 감지 행동.
func tick() -> void:
	if tick_begin():
		if world.get("turns") != null:
			world["turns"].tick_step(1 << 30)
		_tick_rest()


## 나눠 도는 틱(렉 줄이기 5차): tick_begin → 프레임마다 turns.tick_step(n) → 끝나면 tick_finish(감지·수색). tick()은 한 번에.
func tick_begin() -> bool:
	if in_combat() or world.has("pending_dialogue"):
		return false
	if world.get("turns") != null:
		world["turns"].tick_start()
	return true


## 나눠 도는 사이 전투·대화가 시작됐으면 감지·수색은 건너뜀
func tick_finish() -> void:
	if in_combat() or world.has("pending_dialogue"):
		return
	_tick_rest()


func _tick_rest() -> void:
	record_story_deaths()
	check_zone_rewards()
	_decay_awareness()
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if o.dead or o.team == "party":
			continue
		for p: Node in party:
			if in_combat():
				return
			var aw: Dictionary = o.awareness.get(p, {})
			if aw.get("state", "") == "searching" and aw.has("last"):
				_walk_toward(o, aw["last"], 3)  # 수색: 마지막 위치 쪽으로(5단계 '수색은 마지막 위치 주변')
			if aw.get("state", "") in ["suspicious", "searching"]:
				if Stealth.search(grid, o, p) == "alerted":
					_request_combat(o, [], "수색", [p])
					continue
			if Stealth.in_cone(grid, o, p):
				_observe(o, p, true)
	for p: Node in party:
		_check_trespass(p, true)
	Pickpocket.tick(world)
	load("res://scripts/rules/witness.gd").tick(world)  # 시체 발견·이웃의 살펴보기


## 무단 침입(trespass.gd): 경고 뒤에도 보이면 주인 세력이 적대 → 전투
func _check_trespass(c: Node, on_tick: bool) -> void:
	if in_combat() or world.has("pending_dialogue"):
		return
	if Law.watch(world, c, on_tick):
		return  # 수배된 사람을 알아봤다 — 추궁 대화가 열린다
	var r := Trespass.check(world, c, on_tick)
	if r.has("hostile"):
		_request_combat(r["hostile"], [], "무단 침입", [c])


## 실시간 적 이동: 칸 쪽으로 최대 n칸(틱 6초 — 걸음 반)
func _walk_toward(o: Node, cell: Vector2i, n: int) -> void:
	var grid: Node = world["grid"]
	if o.speed() <= 0 or grid.distance(grid.cell_of(o), cell) <= 1:
		return
	if live:
		# 자유 탐험: 마지막 위치까지 실제로 걸어간다(이미 걷는 중이면 그대로)
		if not walks.has(o):
			walk_to(o, cell, Vector2(-1, -1), Callable(), NPC_CPS)
		return
	var p: Dictionary = grid.find_path(o, cell, -1, [])
	if p.is_empty():
		return
	var steps := 0
	for nxt: Vector2i in p["path"]:
		if steps >= n or grid.creature_at(nxt) != null or in_combat():
			break
		o.facing = Vector2i(signi(nxt.x - grid.cell_of(o).x), signi(nxt.y - grid.cell_of(o).y))
		grid.move_creature(o, nxt)
		steps += 1


## 알아챔이 시간이 지나면 풀린다: 의심 10턴(1분), 수색 100턴(10분). 발견은 전투로 이어지므로 그대로(changes.md).
const SUSPICIOUS_TURNS := 10
const SEARCHING_TURNS := 100


func _decay_awareness() -> void:
	for o: Node in world["grid"].creatures():
		if o.dead or o.team == "party":
			continue
		for k in o.awareness.keys():
			var a: Dictionary = o.awareness[k]
			var st: String = a.get("state", "")
			if st != "suspicious" and st != "searching":
				continue
			a["turns"] = int(a.get("turns", 0)) + 1
			if a["turns"] >= (SUSPICIOUS_TURNS if st == "suspicious" else SEARCHING_TURNS):
				o.awareness.erase(k)
				Dice.log_text("%s: 경계를 푼다" % o.label())


# ---------- 이야기 인물의 죽음 ----------

## story_id가 있는 NPC가 죽어 있으면 flags["dead_<id>"]와 death_flags를, 대화가 건 결과 플래그(result_flags)를 켠다(H13·H9 — battle_results.gd).
## 파티(동료)는 빼고 센다 — 동료는 캠프에서 되살아나므로 죽음이 이야기 상태가 아니다.
## 대화 없이 시작한 전투·한 방 처치·숨은 공격으로 죽은 경우도 다음 틱에 기록된다. 몇 번 불러도 같다.
func record_story_deaths() -> void:
	load("res://scripts/rules/battle_results.gd").record_deaths(world)  # 결과 플래그(H9)도 함께


# ---------- 구역 보상 ----------

## 구역에 적대 생물이 하나도 남지 않으면(쓰러뜨렸거나 평화 해결) 구역 보상 경험치를 한 번 준다.
func check_zone_rewards() -> void:
	var rewards: Dictionary = world.get("zone_rewards", {})
	if rewards.is_empty() or in_combat():
		return
	if not world.has("zones_cleared"):
		world["zones_cleared"] = {}
	var grid: Node = world["grid"]
	var hot: Dictionary = world.get_or_add("zones_hot", {})  # 적이 선 적 있는 구역(전투 시작 때도 적는다 — TurnManager)
	for z: String in rewards:
		var mk: Dictionary = world.get("zone_marks", {}).get(z, {})
		if world["zones_cleared"].has(z) or not load("res://scripts/rules/dialogue.gd").requires_met(world, mk.get("when", [])):
			continue
		var hostile := false
		var any := false
		for o: Node in grid.creatures():
			var inz := false
			if o.has_meta("home_zone"):
				inz = o.get_meta("home_zone") == z
			else:
				for c in grid.occupied_cells(o):
					inz = inz or z in grid.zones(c)
			if not inz or o.team == "party":
				continue
			any = true
			if o.team == "enemy":
				hot[z] = true
				if not o.dead:
					hostile = true
		if any and not hostile and hot.has(z):  # 처음부터 중립만 선 구역(장원 경비·시장)은 적이 된 적이 있어야 정리다
			world["zones_cleared"][z] = true
			if not world.has("quest_zones"):
				world["quest_zones"] = {}
			world["quest_zones"][z] = true  # 맵을 옮겨도 남는 기록(퀘스트 일지)
			var P: Variant = load("res://scripts/rules/progression.gd")
			P.award_defeated(world, grid.creatures())
			var xp: int = P.Levels.quest_step_xp(str(rewards[z]), int(world.get("area_level", 1)))
			if xp > 0:
				P.award(world, xp, "구역 정리: " + z)
			load("res://scripts/rules/battle_results.gd")._set_flags(world, mk.get("set", []))


# ---------- 전투 시작 ----------

## 적대 행동(공격·적대 주문): 숨은 채 하면 알아채지 못한 적은 기습당한다(3단계 기습).
func hostile_action(attacker: Node, target: Node) -> void:
	if in_combat():
		return
	var hidden: bool = attacker.sneaking or attacker.has_condition("invisible")
	var surprised: Array = []
	if hidden:
		for o: Node in world["grid"].creatures():
			if o.is_hostile_to(attacker) and not o.dead and o.awareness.get(attacker, {}).get("state", "") != "alerted":
				surprised.append(o)
		Stealth.after_hidden_attack(world["grid"], attacker, target)
	_request_combat(target, surprised, "적대 행동", [attacker])


func _request_combat(near: Node, surprised: Array, reason: String, extra: Array = []) -> void:
	var grid: Node = world["grid"]
	var zone := ""
	for c in grid.occupied_cells(near):
		if not grid.zones(c).is_empty():
			zone = grid.zones(c)[0]
			break
	if surprised.is_empty() and near.team != "party" and zone != "":
		# 적이 먼저 발견했다(발견·수색): 숨어 있던 적(매복)이면 알아채지 못한 파티원이 기습당한다
		var foes: Array = []
		for c: Node in grid.creatures():
			if not c.dead and c.team != "party" and c.is_hostile_to(party[0] if not party.is_empty() else near) and grid.zones(grid.cell_of(c)).has(zone):
				foes.append(c)
		surprised = Stealth.ambush_surprised(grid, party, foes)
	combat_requests.append({"zone": zone, "surprised": surprised, "reason": reason})
	for p: Node in party:
		p.sneaking = false
	for c: Node in grid.creatures():
		if c.team != "party":
			c.sneaking = false  # 매복은 전투가 시작되면 드러난다
	if world.get("turns") == null:
		return
	if zone != "":
		world["turns"].start_combat(zone, surprised, extra)
		return
	var foes := _zoneless_foes(near)
	if not foes.is_empty():
		world["turns"].start_combat("", surprised, extra + foes)


## 전투 구역 밖에 선 이와의 싸움(2026-12-24 — 구역 밖의 적은 쳐도 전투가 열리지 않아 공짜로 맞기만 했다. 룰북 5단계 '적대 행동 = 전투 시작'):
## 그 사람과, 그가 보는 곳(12칸)의 구역 밖 같은 세력.
func _zoneless_foes(near: Node) -> Array:
	var grid: Node = world["grid"]
	return grid.creatures().filter(func(o: Node) -> bool:
		if o.dead or o.team != "enemy" or (o != near and (near.faction == "" or o.faction != near.faction)):
			return false
		var at: Vector2i = grid.cell_of(o)
		return o == near or (grid.zones(at).is_empty() and grid.distance(at, grid.cell_of(near)) <= 12 and grid.has_line_of_sight(at, grid.cell_of(near), true)))


# ======================================================================
# 자유 탐험 걷기(2026-11-29 — BG3처럼 탐험은 턴 없이 이어 걷는다). 규칙은 칸 그대로:
#   걷는 길은 칸 가운데를 잇되 모서리를 둥글게 깎은 곡선, 발이 칸 경계(두 칸 가운데의 가운데)를 넘는 순간 grid.move_creature —
#   함정·원뿔·발견·맵 이동·대화가 실제로 그 자리에 닿았을 때 일어나고, 전투·대화가 열리면 그 자리에서 멈춘다.
#   멈추는 자리는 찍은 점(규칙상 칸 = 그 점이 든 칸). 전투가 시작되면 모두 칸 가운데로(화면이 미끄러져 들어감).
# live = false(테스트·시뮬레이션)면 move_to처럼 즉시 옮기는 옛 길을 그대로 쓴다. 화면은 live = true로 켜고 매 프레임 advance(delta).
# 6초 턴 틱(지속시간·은신 다시 굴림)은 그대로(룰북 5단계 '실시간 규칙').
# ======================================================================

var live := false
## 걷는 속도(칸/초): 파티 = 칸당 0.22초, 순찰·수색하는 적은 천천히
const WALK_CPS := 1.0 / 0.22
const NPC_CPS := 1.6
const PATROL_CPS := 1.2
## 묶인 파티원 대형 간격(리더 발자국을 따라 몇 칸 뒤)
const FOLLOW_GAP := 1.6
## 순찰 지점에서 쉬는 시간(초)
const PATROL_WAIT := 1.5
## 생물 → 연속 위치(칸 좌표 — 1칸 생물의 칸 가운데 = 칸 + 0.5). 화면(actor_view)이 이것을 따른다.
var pos := {}
## 생물 → 걷기 {pts, cum, cells, sw(칸을 바꿀 진행 길이), ci, s, cps, on_arrive, stall}
var walks := {}
## 리더 발자국(대형용, 0.25칸마다)
var _trail := PackedVector2Array()
var _trail_of: Node = null


## 생물이 칸 anchor에 섰을 때의 가운데(큰 생물은 덮는 칸 가운데)
func center_of(c: Node, anchor: Vector2i) -> Vector2:
	return Vector2(anchor) + Vector2.ONE * float(world["grid"].size_of(c)) * 0.5


## 화면이 따를 연속 위치(걷기 중이 아니면 칸 가운데 — live에서 멈춘 자리는 찍은 점)
func pos_of(c: Node) -> Vector2:
	var grid: Node = world["grid"]
	if pos.has(c) and not in_combat():
		var p: Vector2 = pos[c]
		var cell: Vector2i = grid.cell_of(c)
		var sz: int = grid.size_of(c)
		# 걷기 밖에서 칸이 바뀌었으면(불러오기·순간이동·밀치기) 옛 자리를 버리고 새 칸 가운데로
		if walks.has(c) or Rect2(Vector2(cell) - Vector2(0.6, 0.6), Vector2.ONE * float(sz) + Vector2(1.2, 1.2)).has_point(p):
			return p
		pos.erase(c)
	return center_of(c, grid.cell_of(c))


func is_walking(c: Node) -> bool:
	return walks.has(c)


## 화면에서 고른 묶인 파티원이 앞장선다(나머지가 그 발자국을 따라 걷는다 — BG3)
func take_lead(c: Node) -> void:
	if c in party and linked.get(c, false):
		leader = c


## 칸 to(찍은 점 goal — 없으면 칸 가운데)까지 걸어간다. 도착하면 on_arrive. 걸어서 못 가면 점프로 이어 간다(move_to와 같음).
## live가 아니면 즉시 move_to. 결과: 출발했는가(또는 이미 거기).
func walk_to(c: Node, to: Vector2i, goal := Vector2(-1, -1), on_arrive := Callable(), cps := WALK_CPS) -> bool:
	if in_combat() or c == null or c.dead:
		return false
	if not live:
		var ok: bool = move_to(c, to) > 0 or world["grid"].cell_of(c) == to
		if ok and on_arrive.is_valid() and world["grid"].cell_of(c) == to:
			on_arrive.call()
		return ok
	var grid: Node = world["grid"]
	var allies: Array = grid.creatures().filter(func(o: Node) -> bool: return o != c and not o.is_hostile_to(c))
	var p: Dictionary = {"path": []} if grid.cell_of(c) == to else _route(c, to, allies)
	if p.is_empty():
		var land := _jump_spot(c, to, allies)
		if land.x < 0 or not jump(c, land):
			return false
		pos[c] = center_of(c, land)
		if grid.cell_of(c) == to:
			p = {"path": []}
		else:
			p = _route(c, to, allies)
			if p.is_empty():
				return false
	var g := goal if goal.x >= 0.0 else center_of(c, to)
	_set_walk(c, p["path"], g, on_arrive, cps)
	return true


## 걷기 곡선: 지금 자리 → (칸 경계 M_i → 칸 가운데 C_i를 둥글게 돌아 → M_i+1) … → 마지막 칸 안 goal
func _set_walk(c: Node, cells: Array, goal: Vector2, on_arrive: Callable, cps: float) -> void:
	var grid: Node = world["grid"]
	var start := pos_of(c)
	var prev := center_of(c, grid.cell_of(c))
	var pts := PackedVector2Array([start])
	var sw: Array = []  # 각 칸으로 바꾸는 점의 pts 번호
	var ctrs: Array = []
	for cl: Vector2i in cells:
		ctrs.append(center_of(c, cl))
	for i in ctrs.size():
		var a: Vector2 = prev if i == 0 else ctrs[i - 1]
		var m: Vector2 = (a + ctrs[i]) * 0.5
		if i == 0:
			pts.append(m)
		sw.append(pts.size() - 1)
		if i + 1 < ctrs.size():
			var m2: Vector2 = (ctrs[i] + ctrs[i + 1]) * 0.5
			for k in range(1, 5):
				var t := k / 4.0
				pts.append(m.lerp(ctrs[i], t).lerp(ctrs[i].lerp(m2, t), t))  # 칸 가운데를 둥글게(이차 베지에)
	# 마지막 칸 안 goal(칸 밖이면 칸 안으로)
	var last_c: Vector2i = cells[cells.size() - 1] if not cells.is_empty() else grid.cell_of(c)
	var lo := Vector2(last_c) + Vector2(0.15, 0.15)
	var hi := Vector2(last_c) + Vector2.ONE * float(grid.size_of(c)) - Vector2(0.15, 0.15)
	pts.append(goal.clamp(lo, hi))
	var cum := PackedFloat32Array([0.0])
	for i in range(1, pts.size()):
		cum.append(cum[i - 1] + pts[i].distance_to(pts[i - 1]))
	var sws: Array = sw.map(func(i: int) -> float: return cum[i])
	walks[c] = {"pts": pts, "cum": cum, "cells": cells.duplicate(), "sw": sws, "ci": 0, "s": 0.0, "cps": cps, "on_arrive": on_arrive, "stall": 0.0,
		"at": grid.cell_of(c)}
	pos[c] = start


static func _point_at(w: Dictionary, s: float) -> Vector2:
	var pts: PackedVector2Array = w["pts"]
	var cum: PackedFloat32Array = w["cum"]
	if s <= 0.0 or pts.size() == 1:
		return pts[0]
	for i in range(1, pts.size()):
		if cum[i] >= s:
			var seg := cum[i] - cum[i - 1]
			return pts[i - 1].lerp(pts[i], 0.0 if seg <= 0.0 else (s - cum[i - 1]) / seg)
	return pts[pts.size() - 1]


## 걷기를 멈춘다(그 자리에 선다)
func stop_walk(c: Node) -> void:
	walks.erase(c)


func stop_all() -> void:
	walks.clear()


## 매 프레임(live): 걷기 진행·대형·순찰. 전투가 시작되면 모두 칸 가운데로, 대화가 열리면 그 자리에 멈춘다.
func advance(delta: float) -> void:
	if not live:
		return
	if in_combat():
		if not walks.is_empty() or not pos.is_empty():
			walks.clear()
			pos.clear()
		return
	if world.has("pending_dialogue") or world.has("pending_travel"):
		walks.clear()
		return
	_update_trail()
	_follow_clock += delta
	_update_followers()
	_update_patrols(delta)
	Trials.advance(self, delta)  # 움직이는 등불
	Daily.advance(self, delta)
	Banter.advance(self, delta)
	for c: Node in walks.keys():
		if walks.has(c):
			_step_walk(c, delta)
		if in_combat() or world.has("pending_dialogue") or world.has("pending_travel"):
			walks.clear()
			return


func _step_walk(c: Node, delta: float) -> void:
	var grid: Node = world["grid"]
	var w: Dictionary = walks[c]
	if c.dead or c.is_down() or not grid.has_creature(c):
		walks.erase(c)
		return
	if grid.cell_of(c) != w["at"]:
		# 걷는 사이 다른 까닭으로 옮겨졌다(밀치기·순간이동) — 걷기를 그만둔다
		walks.erase(c)
		pos.erase(c)
		return
	var cells: Array = w["cells"]
	var sws: Array = w["sw"]
	var s_new: float = float(w["s"]) + float(w["cps"]) * delta
	while int(w["ci"]) < cells.size() and float(sws[int(w["ci"])]) <= s_new:
		var nxt: Vector2i = cells[int(w["ci"])]
		var blocker := _blocker(c, nxt)
		if blocker != null:
			if _ours(blocker) and c in party and grid.size_of(blocker) == 1 and grid.size_of(c) == 1 and not walks.has(blocker):
				# 서 있는 파티원과는 자리를 바꿔 지나간다(좁은 통로)
				var here: Vector2i = grid.cell_of(c)
				grid.move_creature(blocker, here)
				pos[blocker] = center_of(blocker, here)
			else:
				# 걷는 중인 상대면 잠깐 기다리고, 오래 막히면(1초) 멈춘다
				s_new = float(sws[int(w["ci"])]) - 0.001
				w["stall"] = float(w["stall"]) + delta
				if float(w["stall"]) > 1.0 or not walks.has(blocker):
					walks.erase(c)
					pos[c] = _point_at(w, s_new)
					var cb0: Callable = w["on_arrive"]
					if cb0.is_valid():
						cb0.call()  # 막혀 멈춰도 알린다(받는 쪽이 닿았는지 다시 본다 — 상자 앞에서 동료에게 막혀 열기가 씹히던 것)
					return
				break
		w["stall"] = 0.0
		var from: Vector2i = grid.cell_of(c)
		c.facing = Vector2i(signi(nxt.x - from.x), signi(nxt.y - from.y))
		grid.move_creature(c, nxt)
		w["at"] = nxt
		w["ci"] = int(w["ci"]) + 1
		if in_combat() or world.has("pending_dialogue") or world.has("pending_travel") or c.dead:
			pos[c] = _point_at(w, float(sws[int(w["ci"]) - 1]))
			walks.erase(c)
			return
	var total: float = (w["cum"] as PackedFloat32Array)[(w["cum"] as PackedFloat32Array).size() - 1]
	w["s"] = minf(s_new, total)
	pos[c] = _point_at(w, float(w["s"]))
	if float(w["s"]) >= total - 0.0001 and int(w["ci"]) >= cells.size():
		walks.erase(c)
		var cb: Callable = w["on_arrive"]
		if cb.is_valid():
			cb.call()


## 칸 nxt로 들어설 때 막는 다른 생물(큰 생물은 덮을 칸 전부)
func _blocker(c: Node, nxt: Vector2i) -> Node:
	var grid: Node = world["grid"]
	for fc: Vector2i in grid.footprint(nxt, grid.size_of(c)):
		var o: Node = grid.creature_at(fc)
		if o != null and o != c:
			return o
	return null


# ---------- 방향 걷기(WASD·화면 기준) ----------

## 누르고 있는 동안 매 프레임 부른다: 걷기 끝이 가까우면 dir 쪽 다음 칸을 이어 붙인다(멈추지 않고 이어 걷기).
## 막히면 가로·세로 중 되는 쪽으로(벽을 따라 미끄러짐). 결과: 걷는 중인가.
func push_dir(c: Node, dir: Vector2i) -> bool:
	if not live or in_combat() or c == null or c.dead or dir == Vector2i.ZERO:
		return false
	var grid: Node = world["grid"]
	var rest: Array = []
	var end: Vector2i = grid.cell_of(c)
	if walks.has(c):
		var w: Dictionary = walks[c]
		var total: float = (w["cum"] as PackedFloat32Array)[(w["cum"] as PackedFloat32Array).size() - 1]
		if total - float(w["s"]) > 0.55:
			return true
		rest = (w["cells"] as Array).slice(int(w["ci"]))
		if not rest.is_empty():
			end = rest[rest.size() - 1]
	var tries: Array[Vector2i] = [dir]
	if dir.x != 0 and dir.y != 0:
		tries.append(Vector2i(dir.x, 0))
		tries.append(Vector2i(0, dir.y))
	for d: Vector2i in tries:
		var to: Vector2i = end + d
		if not grid.in_bounds(to) or not grid.can_step_sized(end, to, grid.size_of(c), c, [c]):
			continue
		var o := _blocker(c, to)
		if o != null and not _ours(o):
			continue
		var cb: Callable = walks[c]["on_arrive"] if walks.has(c) else Callable()
		_set_walk(c, rest + [to], center_of(c, to), cb, WALK_CPS)
		return true
	return walks.has(c)


# ---------- 대형(묶인 파티원) ----------

func _update_trail() -> void:
	if leader == null or not world["grid"].has_creature(leader):
		return
	if _trail_of != leader:
		_trail_of = leader
		_trail = PackedVector2Array([pos_of(leader)])
	var p := pos_of(leader)
	if _trail.is_empty() or _trail[_trail.size() - 1].distance_to(p) >= 0.25:
		_trail.append(p)
		if _trail.size() > 64:
			_trail = _trail.slice(_trail.size() - 64)


## 발자국을 거슬러 dist칸 뒤 점(발자국이 짧으면 가장 오래된 점)
func _trail_back(dist: float) -> Vector2:
	var p := pos_of(leader)
	var acc := 0.0
	for i in range(_trail.size() - 1, -1, -1):
		var q := _trail[i]
		var d := q.distance_to(p)
		if acc + d >= dist:
			return p.lerp(q, (dist - acc) / maxf(d, 0.0001))
		acc += d
		p = q
	return p


## 다른 층에 있나(전투 중 혼자 계단을 오른 뒤 등) — 걸어서는 못 가니 따라가기를 쉰다.
## (안 거르면 프레임마다 맵 전체를 뒤져 큰 맵에서 몇 초씩 멈췄다. 묶인 파티원은 다음에 계단을 쓸 때 같이 건넌다.)
func _apart(a: Node, b: Node) -> bool:
	if (world.get("floors", []) as Array).is_empty():
		return false
	var grid: Node = world["grid"]
	return FloorLinks.floor_of(world, grid.cell_of(a)) != FloorLinks.floor_of(world, grid.cell_of(b))


## 갈 수 없는 곳(벼랑 아래 등)에 있는 리더를 따라갈 때: 실패하면 0.5초부터 두 배씩 뜸하게 다시 찾는다(2026-12-27 — 프레임마다 맵 전체를 뒤져 멈췄다).
const FOLLOW_RETRY_MAX := 4.0
var _follow_clock := 0.0


func _update_followers() -> void:
	if leader == null or (not walks.has(leader) and _trail.size() < 2):
		return
	var grid: Node = world["grid"]
	var k := 0
	for o: Node in party:
		if o == leader or not linked.get(o, false) or o.dead or o.is_down() or not grid.has_creature(o) or _apart(o, leader):
			continue
		k += 1
		var target := _trail_back(FOLLOW_GAP * k)
		var tc := Vector2i(floori(target.x), floori(target.y))
		if not grid.in_bounds(tc) or grid.blocks_movement(tc):
			continue
		var here: Vector2 = pos_of(o)
		if here.distance_to(target) < 0.7:
			continue
		if o.get_meta("follow_cell", Vector2i(-99, -99)) == tc and walks.has(o):
			continue
		var b := _blocker(o, tc)
		if b != null and b != o:
			continue
		if _follow_clock < float(o.get_meta("follow_retry", 0.0)):
			continue
		o.set_meta("follow_cell", tc)
		var far := here.distance_to(target) > FOLLOW_GAP * 2.0
		if walk_to(o, tc, target, Callable(), WALK_CPS * (1.35 if far else 1.0)):
			o.set_meta("follow_gap", 0.0)
		else:
			var gap := clampf(float(o.get_meta("follow_gap", 0.0)) * 2.0, 0.5, FOLLOW_RETRY_MAX)
			o.set_meta("follow_gap", gap)
			o.set_meta("follow_retry", _follow_clock + gap)
			return  # 한 프레임에 맵 전체를 뒤지는 일은 한 번만


# ---------- 적 순찰·수색 ----------

## 순찰(맵 생물 patrol — 지점 칸 목록을 차례로 돌고 지점마다 잠깐 선다). 의심·수색 중이면 순찰을 멈춘다.
func _update_patrols(delta: float) -> void:
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if o.team == "party" or o.dead or o.is_incapacitated() or not o.has_meta("patrol") or walks.has(o):
			continue
		var alert := false
		for p: Node in party:
			if String(o.awareness.get(p, {}).get("state", "")) != "":
				alert = true
		if alert:
			continue
		var wait: float = float(o.get_meta("patrol_wait", 0.0)) - delta
		if wait > 0.0:
			o.set_meta("patrol_wait", wait)
			continue
		var pts: Array = o.get_meta("patrol")
		if pts.is_empty():
			continue
		var i: int = (int(o.get_meta("patrol_i", -1)) + 1) % pts.size()
		o.set_meta("patrol_i", i)
		o.set_meta("patrol_wait", PATROL_WAIT)
		walk_to(o, pts[i], Vector2(-1, -1), Callable(), PATROL_CPS)
