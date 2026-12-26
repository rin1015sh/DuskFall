extends RefCounted
## 목격과 전투 시작(룰북 5단계 '적대 행동', 2026-12-26 — BG3 '은신 공격'·'범죄' 규칙, bg3.wiki Stealth·Surprise·Crime):
##   탐험 중에 때렸다고 바로 싸움이 열리지 않는다. 누가 보았는지로 갈린다(strike).
##     ① 살아남은 상대를 바로 옆에서 때렸거나, 때린 사람을 누가 보고 있었다 → 전투
##     ② 아무도 보지 못했지만 볼 수 있는 자리(시야 거리 안, 가리는 것 없음)에 누가 있다 → 은신(불리) 대 그들의 지각 굴림. 지면 전투
##     ③ 들키지 않았다 → 전투 없음. 살아남은 상대와 둘레의 같은 편은 찾아다닌다(5턴 동안 지각 유리)
##   들키지 않고 죽인 시체(slain)를 같은 편이 보면 시체 곁으로 와서 INQUEST 턴 동안 살핀다. 그때 파티가 눈에 띄면 —
##     적은 보통 발견(전투), 이웃은 추궁(law.gd 'murder'). 못 찾으면 제자리로 돌아간다. 시체를 치워 두면 아무 일도 없다.
##   시체 발견은 위키에 규칙이 적혀 있지 않아 '범인을 못 찾으면 몇 턴 살피다 흩어진다'(Crime)를 그대로 썼다(결정 기록 5단계).
##   중립을 때리면 맞은 사람만 돌아서고(struck), 무리 전체는 들켰을 때만 돌아선다.

const Stealth := preload("res://scripts/rules/stealth.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Deeds := preload("res://scripts/rules/deeds.gd")
const INQUEST := 5  # 턴(30초) — BG3: 숨은 공격을 받은 쪽이 찾아다니는 시간
const NOTICE_TILES := 8  # 이웃이 얼굴을 알아보는 거리(law.gd watch와 같다)


## 이 규칙을 쓰는 자리인가(탐험 중). 전투 중이거나 탐험 장치가 없으면(시험) 옛 방식: 때리는 즉시 무리가 돌아선다.
static func applies(world: Dictionary) -> bool:
	var ex: Variant = world.get("explore")
	return ex is Node and is_instance_valid(ex) and not ex.in_combat()


## 중립을 때린 순간(Resolver.provoke): 맞은 사람만 돌아선다. 나머지는 strike가 정한다.
static func struck(world: Dictionary, attacker: Node, target: Node) -> void:
	target.team = "enemy"
	target.set_meta("struck_neutral", true)
	world.get_or_add("struck", []).append([attacker, target])


## 탐험 중 적대 행동을 마친 뒤. 결과: "combat" | "unseen"
static func strike(world: Dictionary, attacker: Node, target: Node) -> String:
	var hit: Array = world.get("struck", []).filter(func(p: Array) -> bool: return is_instance_valid(p[1])).map(func(p: Array) -> Node: return p[1])
	world.erase("struck")
	if not target in hit:
		hit.append(target)
	if not applies(world):
		return "combat"
	var grid: Node = world["grid"]
	var seer := _seer(grid, attacker, hit)
	if seer == null and not target.dead and grid.distance_between(attacker, target) <= 1:
		seer = target
	var near: Array = [] if seer != null else _near(grid, attacker, hit)
	if seer == null and not near.is_empty() and not _slips_away(attacker, near):
		seer = near[0]
	if seer != null:
		_reveal(world, attacker, hit, seer)
		return "combat"
	_unseen(world, attacker, hit, near)
	return "unseen"


## 때린 사람을 보고 있는 이(맞은 이 포함). 공격하면 숨은 것이 드러나므로 원뿔 안이고 어둠만 아니면 본다.
static func _seer(grid: Node, attacker: Node, hit: Array) -> Node:
	for o: Node in grid.creatures():
		if _cares(o, attacker, hit) and Stealth.sight_of(grid, o, attacker) in ["bright", "dim"]:
			return o
	return null


## 보고 있지는 않았지만 고개만 돌리면 보일 자리에 있는 이
static func _near(grid: Node, attacker: Node, hit: Array) -> Array:
	return grid.creatures().filter(func(o: Node) -> bool:
		if not _cares(o, attacker, hit):
			return false
		if o in hit:
			return true
		for q: Node in [attacker] + hit:
			if _could_see(grid, o, q):
				return true
		return false)


static func _could_see(grid: Node, o: Node, q: Node) -> bool:
	return grid.has_creature(q) and grid.distance_between(o, q) <= o.sight_tiles and grid.has_line_of_sight(grid.cell_of(o), grid.cell_of(q), true)


## 깨어 있고, 파티의 적이거나 맞은 이와 같은 편·같은 이웃인가
static func _cares(o: Node, attacker: Node, hit: Array) -> bool:
	if o.dead or o == attacker or o.team == attacker.team or o.is_incapacitated():
		return false
	return o.is_hostile_to(attacker) or hit.any(func(v: Node) -> bool: return kin(o, v))


static func kin(o: Node, v: Node) -> bool:
	if o.faction == "" or v.faction == "":
		return false
	return o.faction == v.faction or (not Deeds.community_of(o.faction).is_empty() and Deeds.community_of(o.faction) == Deeds.community_of(v.faction))


## 은신(불리) 대 둘레 사람들의 지각 굴림 가운데 가장 높은 것
static func _slips_away(attacker: Node, near: Array) -> bool:
	var best := 0
	for o: Node in near:
		best = maxi(best, int(Resolver.ability_check(o, "wis", 0, {"skill": "perception"})["total"]))
	var r := Resolver.ability_check(attacker, "dex", best, {"skill": "stealth", "disadvantage": ["방금 공격함"],
		"bonus": Stealth.stealth_bonus(attacker) - attacker.ability_mod("dex") - int(attacker.skill_bonuses.get("stealth", 0))})
	var nat := int(r["natural"])
	return nat == 20 or (nat != 1 and int(r["total"]) > best)


static func _reveal(world: Dictionary, attacker: Node, hit: Array, seer: Node) -> void:
	for v: Node in hit:
		if v.has_meta("struck_neutral"):
			v.remove_meta("struck_neutral")
			Resolver.turn_hostile(attacker, v)
	if seer.team == "neutral":
		Resolver.turn_hostile(attacker, seer)  # 맞은 이와 세력은 다르지만 같은 이웃
	var foe: Node = seer
	for v: Node in hit:
		if not v.dead and v.is_hostile_to(attacker):
			foe = v
			break
	world["explore"].hostile_action(attacker, foe)


static func _unseen(world: Dictionary, attacker: Node, hit: Array, near: Array) -> void:
	var grid: Node = world["grid"]
	attacker.set_meta("strike_wait", true)  # 한 턴(6초)에 한 번 — 틱에서 풀린다
	var killed := false
	for v: Node in hit:
		v.remove_meta("struck_neutral") if v.has_meta("struck_neutral") and v.dead else null
		if v.has_meta("struck_neutral"):
			v.remove_meta("struck_neutral")
			v.team = "neutral"
	for v: Node in grid.creatures():  # 범위 공격에 함께 쓰러진 이들도
		if v.dead and v.team != "party" and not v.has_meta("xp_given") and not v.has_meta("slain"):
			v.set_meta("slain", true)
			killed = true
	if killed:
		load("res://scripts/rules/progression.gd").award_defeated(world, grid.creatures())
		load("res://scripts/rules/battle_results.gd").record_deaths(world)
	for o: Node in near:
		_search(world, o, attacker, grid.cell_of(attacker), "assault")
	EventBus.on_bark.emit(null, {"ko": "아무도 보지 못했다." if near.is_empty() else "들키지 않았다. 둘레를 찾기 시작한다.",
		"en": "No one saw." if near.is_empty() else "You weren't spotted. They start searching."})


## o가 cell 쪽을 찾기 시작한다: 적은 수색 상태(Exploration 틱이 걷고 살핀다), 이웃은 살펴보기(inquest)
static func _search(world: Dictionary, o: Node, who: Node, cell: Vector2i, kind: String) -> void:
	var grid: Node = world["grid"]
	Stealth.face_toward(grid, o, cell)
	if o.is_hostile_to(who):
		o.awareness[who] = {"state": "searching", "last": cell, "keen": true}
	elif not o.has_meta("inquest"):
		var at: Vector2i = grid.cell_of(o)
		o.set_meta("inquest", {"cell": [cell.x, cell.y], "home": [at.x, at.y], "left": INQUEST, "kind": kind})


# ---------- 틱(6초) ----------

static func tick(world: Dictionary) -> void:
	for p: Variant in world.get("party", []):
		if is_instance_valid(p) and p.has_meta("strike_wait"):
			p.remove_meta("strike_wait")
	for pair: Array in world.get("struck", []).duplicate():  # 불길·함정처럼 행동 뒤에 늦게 해를 입힌 것
		if is_instance_valid(pair[0]) and is_instance_valid(pair[1]) and world.has("struck"):
			if strike(world, pair[0], pair[1]) == "combat":
				return
	if not applies(world) or world.has("pending_dialogue"):
		return
	_find_bodies(world)
	_inquests(world)


static func _find_bodies(world: Dictionary) -> void:
	var grid: Node = world["grid"]
	var all: Array = grid.creatures()
	var lead: Variant = null
	for p: Variant in world.get("party", []):
		if lead == null and is_instance_valid(p) and not p.dead:
			lead = p
	if lead == null:
		return
	for body: Node in all:
		if not body.dead or not body.has_meta("slain") or body.has_meta("body_found"):
			continue
		for o: Node in all:
			if o.dead or o.team == "party" or o.is_incapacitated() or not kin(o, body) or not Stealth.sight_of(grid, o, body) in ["bright", "dim"]:
				continue
			body.set_meta("body_found", true)
			EventBus.on_bark.emit(o, {"ko": "여기… 사람이 죽어 있어!", "en": "There's... someone's dead here!"} if body.creature_type == "humanoid" else {"ko": "누가 이랬지?", "en": "Who did this?"})
			for q: Node in all:
				if q == o or (not q.dead and q.team != "party" and not q.is_incapacitated() and kin(q, body) and _could_see(grid, q, o)):
					_search(world, q, lead, grid.cell_of(body), "murder")
			break


static func _inquests(world: Dictionary) -> void:
	var grid: Node = world["grid"]
	for o: Node in grid.creatures():
		if not o.has_meta("inquest"):
			continue
		var q: Dictionary = o.get_meta("inquest")
		if o.dead or o.team != "neutral":
			o.remove_meta("inquest")
			continue
		for p: Variant in world.get("party", []):
			if is_instance_valid(p) and not p.dead and grid.has_creature(p) and grid.distance_between(o, p) <= NOTICE_TILES \
					and load("res://scripts/rules/trespass.gd")._spots(grid, o, p):
				accuse(world, p, o, str(q["kind"]))
				return
		q["left"] = int(q["left"]) - 1
		if int(q["left"]) <= 0:
			o.remove_meta("inquest")
			world["explore"]._walk_toward(o, Vector2i(int(q["home"][0]), int(q["home"][1])), 1000)
			Dice.log_text("%s: 경계를 푼다" % o.label())
			continue
		o.set_meta("inquest", q)
		world["explore"]._walk_toward(o, Vector2i(int(q["cell"][0]), int(q["cell"][1])), 3)


## 살피던 이웃 눈에 띄었다: 추궁(법이 없는 무리면 바로 싸움)
static func accuse(world: Dictionary, p: Node, o: Node, kind: String) -> void:
	for x: Node in world["grid"].creatures():
		if x.has_meta("inquest"):
			x.remove_meta("inquest")
	if load("res://scripts/rules/law.gd").caught(world, p, o, kind) == "hostile":
		world["explore"].hostile_action(p, o)


## 몰래 죽인 이의 시체를 챙기는 것을 이웃이 보았나(Interact.pick_up_corpse)
static func body_taken(world: Dictionary, c: Node, body: Node) -> void:
	if not body.has_meta("slain") or not applies(world):
		return
	for o: Node in world["grid"].creatures():
		if not o.dead and o.team == "neutral" and not o.is_incapacitated() and kin(o, body) and load("res://scripts/rules/trespass.gd")._spots(world["grid"], o, c):
			accuse(world, c, o, "murder")
			return


# ---------- 미리 보기 ----------

## 상대를 겨눌 때 보여 줄 줄: 지금 그 자리를 보고 있는 다른 이의 수
static func onlookers(world: Dictionary, c: Node, target: Node) -> int:
	var grid: Node = world["grid"]
	return grid.creatures().filter(func(o: Node) -> bool:
		return o != target and _cares(o, c, [target]) and Stealth.sight_of(grid, o, target) in ["bright", "dim"]).size()
