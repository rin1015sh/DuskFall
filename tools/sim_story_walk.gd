extends RefCounted
## 이야기 통주행의 걷는 이(tools/sim_story.gd가 쓴다). 화면(battle_scene)이 하는 일을 규칙 창구로만 흉내 낸다:
##   칸을 걸어 구역 대화·이동 칸을 밟고, 계단·자물쇠·레버·상자·살펴보기를 쓰고, 이동 칸으로 맵을 옮기고, 캠프에서 쉬고 말한다.
## 화면 순서(battle_scene._check_combat): 이동 → 상점 창 → 컷신 → 에필로그 → 이어지는 장면 → 대화.

const Talk := "res://tools/sim_story_talk.gd"
const MAX_ACTIONS := 260

var R := {}  # 규칙 스크립트(오토로드 때문에 실행 중에 불러온다)
var root: Node
var policy := {}
var args := {}
var w := {}
var ex: Node = null
var nodes: Array = []
var talker: RefCounted
var bugs: Array[String] = []
var fights: Array[String] = []
var rows: Array = []
var talks: Array = []
var tried := {}  # map → {열쇠: true}
var ended := false
var rests := 0
var _regions: Array = []  # [{"cells", "from": 앞 구역 번호, "stair": 칸}]
var _dirty := true
var _owner := {}  # 칸 → 구역 번호
var _zone_cells := {}
var _xp_why := {}


func setup(r: Node, p: Dictionary, a: Dictionary) -> void:
	root = r
	policy = p
	args = a
	for k: String in ["world_builder", "exploration", "travel", "dialogue", "progression", "rest", "save_game", "interact", "resolver", "levers", "doors",
			"floor_links", "zone_talk", "story_next", "epilogue", "cutscenes", "companion_talk", "quests", "spellcasting", "story_spawns", "party_leave", "after_talk"]:
		R[k] = load("res://scripts/rules/%s.gd" % k)
	talker = load(Talk).new()
	talker.sim = self
	_bus().on_xp_gained.connect(_on_xp)


func _bus() -> Node:
	return root.get_node("EventBus")


func _dice() -> Node:
	return root.get_node("Dice")


func _db() -> Node:
	return root.get_node("RulesDB")


func _on_xp(n: int, why: String) -> void:
	var k := why.get_slice(":", 0)
	_xp_why[k] = int(_xp_why.get(k, 0)) + n


func log_line(t: String) -> void:
	if args.has("log"):
		print("  · ", t)


func bug(t: String) -> void:
	var line := "[%s] %s" % [str(w.get("map_id", "")), t]
	if not line in bugs:
		bugs.append(line)
		log_line("!! " + line)


func flags() -> Dictionary:
	if not w.has("flags"):
		w["flags"] = {}
	return w["flags"]


func leader() -> Node:
	if ex.leader == null or not is_instance_valid(ex.leader) or ex.leader.dead or not ex.leader in w["party"]:
		for c: Node in w["party"]:
			if not c.dead:
				ex.leader = c
				break
	return ex.leader


# ---------- 큰 흐름 ----------

func run(order: Array) -> String:
	# 새 게임과 같이 주인공 혼자 감방에서(2026-12-26)
	_adopt(R["world_builder"].build(order[0], {"level": 1, "solo": true, "leader_spec": load("res://scripts/rules/character_builder.gd").default_spec(str(policy.get("class", "fighter")), 1)}), order[0])
	for i in order.size():
		var map: String = order[i]
		if str(w["map_id"]) != map:
			return "%s에 있어야 하는데 %s" % [map, w["map_id"]]
		_row("arrive", map)
		for p: Node in w["party"].duplicate():
			if str(p.name) in policy.get("stay_dead", []) and map == str(policy.get("dies_at", "")) and not p.dead:
				R["resolver"].apply_damage(p, [{"amount": 9999, "damage_type": "force"}], {})  # 큰 피해 = 즉사
				log_line("%s 죽음: %s" % [p.name, p.dead])
				_dirty = true
		if policy.get("min", false) and not map in policy.get("explore", []):  # explore = 최소 길에서도 샅샅이 도는 맵
			_minimal(map)
		else:
			_explore()
		if ended:
			_row("end", map)
			break
		_roundtrip("끝")
		_level_all()
		if map != "gnomon":
			_camp()
		_row("leave", map)
		if i + 1 < order.size() and not ended:
			if not _exit_to(order[i + 1]):
				_report_stuck(order[i + 1])
				return "%s → %s 막힘" % [map, order[i + 1]]
		if str(args.get("stop", "")) == map:
			return "%s에서 멈춤(시험)" % map
	if not ended:
		_drain()
	if not ended:
		return "끝까지 왔지만 에필로그가 안 열림(%s)" % w["map_id"]
	var ids: Array = R["epilogue"].slides(w).map(func(s: Dictionary) -> String: return str(s.get("id", "?")))
	for id: String in ids:
		if ids.count(id) > 1:
			bug("[이상] 에필로그 장면 %s가 두 번" % id)
	return "에필로그: " + ", ".join(ids)


func _row(when: String, map: String) -> void:
	var P: Variant = R["progression"]
	var gold := 0
	var potions := 0
	var gear: Array = []
	for bag: Dictionary in R["rest"]._bags(w):
		for id: String in bag:
			var n := int(bag[id])
			var it: Dictionary = _db().get_entry("item", id)
			if id == "gold":
				gold += n
			elif id.begins_with("potion_of_") and id.ends_with("healing"):
				potions += n
			elif str(it.get("rarity", "common")) != "common" or str(_db().get_entry("weapon", id).get("rarity", "common")) != "common" \
					or str(_db().get_entry("armor", id).get("rarity", "common")) != "common":
				gear.append(id if n == 1 else "%s x%d" % [id, n])
	var sup: int = R["rest"].supplies(w)
	rows.append({"when": when, "map": map, "xp": int(w["xp"]), "level": P.level_for(int(w["xp"])), "gold": gold, "potions": potions, "supplies": sup,
		"rests": rests, "party": w["party"].map(func(c: Node) -> String: return str(c.name)), "roster": w.get("roster", []).map(func(c: Node) -> String: return str(c.name)),
		"xp_why": _xp_why.duplicate(), "gear": gear})
	_xp_why.clear()


func _adopt(b: Dictionary, map: String) -> void:
	w = b["world"]
	nodes = b["nodes"].duplicate()
	ex = R["exploration"].new().setup(w, w["party"])
	nodes.append(ex)
	w["at_camp"] = _db().get_entry("map", map).get("camp", false)
	_dirty = true
	_zone_cells.clear()
	flags()
	var grid: Node = w["grid"]
	for c: Vector2i in grid.all_cells():
		for z: String in grid.zones(c):
			if not _zone_cells.has(z):
				_zone_cells[z] = []
			_zone_cells[z].append(c)
	if not tried.has(map):
		tried[map] = {}
	_drain()


func _teardown(keep: Array) -> void:
	var grid: Node = w["grid"]
	for c: Node in keep:
		if grid.has_creature(c):
			grid.remove(c)
	for id: Variant in R["spellcasting"].instances.keys():
		R["spellcasting"].end_instance(id)
	for n: Variant in nodes + R["story_spawns"].nodes(w) + w.get("departed", []) + w["party"] + w.get("roster", []):
		if is_instance_valid(n) and not n in keep:
			n.free()


func cleanup() -> void:
	_bus().on_xp_gained.disconnect(_on_xp)
	_teardown([])


func _travel(to: String, spawn: String) -> void:
	w.erase("pending_travel")
	to = R["travel"].target(to, spawn, w)
	var party: Array = w["party"]
	var carry: Dictionary = R["travel"].leave(w)
	_teardown(party + w.get("roster", []))
	_adopt(R["travel"].enter(to, party, carry, spawn), to)
	_check_people()


## 저장 → JSON → 새로 짓기 → 다시 저장이 같은가. 그 뒤로는 새로 지은 세계에서 이어서 돈다.
func _roundtrip(tag: String) -> void:
	var S: Variant = R["save_game"]
	if not S.can_save(w):
		return
	var a: Dictionary = JSON.parse_string(JSON.stringify(S.snapshot(w)))
	var before := _people()
	_teardown([])
	var map := str(a["world"]["map_id"])
	_adopt(S.rebuild(S.parse(JSON.stringify(a))), map)
	var b: Dictionary = JSON.parse_string(JSON.stringify(S.snapshot(w)))
	var diffs: Array = []
	for k: String in ["world", "party", "roster", "objects", "creatures"]:
		_diff(a[k], b[k], k, diffs)
	for d: String in diffs.slice(0, 12):
		bug("[저장] %s: %s" % [tag, d])
	if diffs.size() > 12:
		bug("[저장] … 다른 곳 %d개 더" % (diffs.size() - 12))
	var after := _people()
	for n: String in before:
		if not after.has(n):
			bug("[저장] 불러오니 %s가 없다" % n)
		elif before[n] != after[n]:
			bug("[저장] %s: %s → %s" % [n, before[n], after[n]])
	for n: String in after:
		if not before.has(n):
			bug("[저장] 불러오니 %s가 새로 생겼다(%s)" % [n, after[n]])


## 맵에 있는 생물: 이름 → 편·살아 있음
func _people() -> Dictionary:
	var out := {}
	for c: Node in w["grid"].creatures():
		out[str(c.name)] = "%s %s" % [c.team, "dead" if c.dead else "alive"]
	return out


func _diff(a: Variant, b: Variant, path: String, out: Array) -> void:
	if a is Dictionary and b is Dictionary:
		for k: Variant in a:
			if not b.has(k):
				out.append("%s.%s 사라짐(%s)" % [path, k, str(a[k]).left(60)])
			else:
				_diff(a[k], b[k], "%s.%s" % [path, k], out)
		for k: Variant in b:
			if not a.has(k):
				out.append("%s.%s 생김(%s)" % [path, k, str(b[k]).left(60)])
	elif a is Array and b is Array:
		if a.size() != b.size():
			out.append("%s 길이 %d → %d" % [path, a.size(), b.size()])
			return
		for i in a.size():
			_diff(a[i], b[i], "%s[%d]" % [path, i], out)
	elif not ((a is float or a is int) and (b is float or b is int) and is_equal_approx(float(a), float(b))) and str(a) != str(b):
		out.append("%s: %s → %s" % [path, str(a).left(50), str(b).left(50)])


## 맥락 점검: 죽었다고 적힌 사람이 살아서 서 있나, 파티에 있는 이와 같은 사람이 맵에 또 있나, 떠난 동료가 있나
func _check_people() -> void:
	var mine: Array = (w["party"] + w.get("roster", [])).map(func(c: Node) -> String: return str(c.name))
	for c: Node in w["grid"].creatures():
		if c in w["party"] or c in w.get("roster", []):
			continue
		var sid := str(c.get_meta("story_id", ""))
		if sid != "" and not c.dead and flags().has("dead_" + sid):
			bug("[이상] 죽은 %s가 살아서 서 있다(스폰 %s)" % [sid, c.name])
		if not c.dead and (str(c.name) in mine or (sid != "" and sid in mine)):
			bug("[이상] 파티에 있는 %s가 맵에도 서 있다" % c.name)
	for n: String in mine:
		if flags().has(n + "_left"):
			bug("[이상] 떠난 동료 %s가 명단에 있다" % n)


# ---------- 밀린 일(화면이 쉬는 틈마다 하는 것) ----------

func _drain(allow_travel: bool = false) -> void:
	for _i in 60:
		if ended:
			return
		if w["turns"].in_combat:
			_fight()
			continue
		if w.has("pending_travel"):
			if allow_travel:
				return
			w.erase("pending_travel")
		w.erase("pending_ui")
		var cut: Dictionary = R["cutscenes"].due(w)
		if not cut.is_empty():
			R["cutscenes"].finish(w, cut)
			_dirty = true
			continue
		if R["epilogue"].due(w):
			ended = true
			return
		R["story_next"].check(w)
		if w.has("pending_dialogue"):
			var pd: Dictionary = w["pending_dialogue"]
			w.erase("pending_dialogue")
			if str(pd["id"]) != "":
				var sp: Variant = pd.get("speaker")
				talker.talk(str(pd["id"]), pd["npc"], sp if sp in w["party"] else leader(), str(pd.get("reason", "")))
				_dirty = true
			continue
		var before := flags().size()
		ex.record_story_deaths()
		ex.check_zone_rewards()
		if flags().size() == before:
			break


## 전투: 참가한 적을 모두 쓰러뜨린다(죽음·물러남·결과 플래그는 규칙 길). 지면 게임이 끝나므로 이기는 쪽만 돈다.
func _fight() -> void:
	var tm: Node = w["turns"]
	var zone: String = tm.zone
	var foes := {}
	var lv: int = R["progression"].level_for(int(w["xp"]))
	for _i in 80:
		if not tm.in_combat:
			break
		if tm.mode == "manual":
			tm.end_manual()
			break
		var any := false
		for f: Node in tm.order + tm.pending():
			if is_instance_valid(f) and f.team == "enemy" and not f.dead:
				any = true
				foes[str(f.name)] = str((f.get_meta("monster", {}) as Dictionary).get("id", f.class_id))
				R["resolver"].apply_damage(f, [{"amount": 9999, "damage_type": "fire" if f.feature_data.has("regeneration") else "force"}], {"attacker": leader(), "in_combat": true})  # 트롤은 불로
				if not tm.in_combat:
					break
		if tm.in_combat:
			tm.check_end()
		if tm.in_combat:
			var g: Array = tm.current_group()
			if g.is_empty():
				bug("[이상] 전투 %s: 턴 그룹이 비었다" % zone)
				break
			tm.end_turn(g[0])
			if not any and _i > 40:
				break
	if tm.in_combat:
		bug("[막힘] 전투 %s가 끝나지 않는다(남은: %s)" % [zone, ", ".join(tm.order.map(func(c: Node) -> String: return "%s/%s" % [c.name, c.team]))])
		tm.end_combat("victory")
	var kinds := {}
	for n: String in foes:
		kinds[foes[n]] = int(kinds.get(foes[n], 0)) + 1
	fights.append("%s/%s 레벨 %d: %s" % [w["map_id"], zone, lv, ", ".join(kinds.keys().map(func(k: String) -> String: return "%s x%d" % [k, kinds[k]]))])
	log_line("전투 " + fights[-1])
	_dirty = true
	_heal()
	_level_all()


func _heal() -> void:
	for p: Node in w["party"]:
		if p.dead:
			if str(p.name) in policy.get("stay_dead", []):
				continue
			R["interact"].give(w, "gold", R["rest"].REVIVE_GP)  # 시험 도구의 표에서 부활 비용은 뺀다
			R["rest"].camp_revive(w, p)
		else:
			p.hp = p.hp_max


func _level_all() -> void:
	for p: Node in w["party"] + w.get("roster", []):
		var guard := 0
		while guard < 14 and R["progression"].can_level_up(w, p):
			guard += 1
			if not R["progression"].level_up(w, p):
				bug("[이상] %s 레벨 업 실패(%d레벨)" % [p.name, p.level])
				break


# ---------- 닿는 곳 ----------

## 지금 자리에서 닿는 구역들: 걸어서(0번) → 계단·사다리 → 뛰어서(높이 +1까지, 2칸 안 — 절벽 아래로 내려가기 포함)
func _reach() -> Array:
	if not _dirty and not _regions.is_empty() and _regions[0]["cells"].has(w["grid"].cell_of(leader())):
		return _regions
	_dirty = false
	_owner.clear()
	_regions = []
	var grid: Node = w["grid"]
	var FL: Variant = R["floor_links"]
	_add_region(grid.cell_of(leader()), -1, {})
	var stairs: Array = grid.objects.keys().filter(func(c: Vector2i) -> bool: return FL.is_stair(grid.objects[c]))
	var i := 0
	var j := 0
	while i < _regions.size() or j < _regions.size():
		if i < _regions.size():
			for s: Vector2i in stairs:
				var st: Dictionary = grid.objects[s]["stair"]
				var to := Vector2i(int(st["to"][0]), int(st["to"][1]))
				if _owner.has(to) or not FL._beside(grid, _regions[i]["cells"], s) or FL.barred(w, st):
					continue
				var at: Vector2i = FL.free_near(grid, to, [])
				if at.x >= 0 and not _owner.has(at):
					_add_region(at, i, {"stair": s})
			i += 1
			continue
		for c: Vector2i in _regions[j]["cells"].keys():
			for d: Vector2i in grid.DIRS_8:
				for n: Vector2i in [c + d, c + d * 2]:
					if _owner.has(n) or not grid.in_bounds(n) or grid.blocks_movement(n) or grid.height(n) - grid.height(c) > 1 or not grid.has_line_of_sight(c, n, true):
						continue
					if grid.creature_at(n) != null and not grid.creature_at(n) in w["party"]:
						continue
					_add_region(n, j, {"jump": [c, n]})
		j += 1
	return _regions


func _add_region(at: Vector2i, from: int, how: Dictionary) -> void:
	var cells: Dictionary = R["floor_links"]._flood(w["grid"], at)
	var k := _regions.size()
	for c: Vector2i in cells:
		if not _owner.has(c):
			_owner[c] = k
	how.merge({"cells": cells, "from": from})
	_regions.append(how)


func _region_of(c: Vector2i) -> int:
	_reach()
	return int(_owner.get(c, -1))


## 물체 옆처럼 '그 칸이나 이웃 칸'에 설 자리(없으면 (-1,-1))
func _stand(c: Vector2i, beside: bool) -> Vector2i:
	var grid: Node = w["grid"]
	if not beside:
		return c if _region_of(c) >= 0 else Vector2i(-1, -1)
	var best := Vector2i(-1, -1)
	var best_r := 1 << 20
	for d: Vector2i in grid.DIRS_8:
		var n := c + d
		var r := _region_of(n)
		var o: Node = grid.creature_at(n) if grid.in_bounds(n) else null
		if r >= 0 and r < best_r and (o == null or o in w["party"]):
			best = n
			best_r = r
	return best


func go(c: Vector2i, beside: bool = false, allow_travel: bool = false) -> bool:
	for _try in 6:
		if ended:
			return false
		var at := _stand(c, beside)
		if at.x < 0:
			return false
		var chain: Array = []
		var i := _region_of(at)
		while i > 0:
			chain.push_front(_regions[i])
			i = int(_regions[i]["from"])
		var broke := false
		for hop: Dictionary in chain:
			if hop.has("jump"):
				if not _step(hop["jump"][0], allow_travel):
					broke = true
					break
				var there: Node = w["grid"].creature_at(hop["jump"][1])
				if there != null and there != leader() and there in w["party"]:
					w["grid"].move_creature(there, R["floor_links"].free_near(w["grid"], w["grid"].cell_of(leader()), [hop["jump"][1]]))
				if not ex.jump(leader(), hop["jump"][1]):
					log_line("뛰지 못함 %s: %s" % [hop["jump"], load("res://scripts/rules/combat.gd").jump_problem(w["grid"], leader(), hop["jump"][1])])
					broke = true
					break
				_bring()
			else:
				var s: Vector2i = hop["stair"]
				# 계단 칸이 건너편 높이에 있을 수 있다(울타리 틈) — 이쪽에서 걸어 닿을 때만 그 칸에, 아니면 곁에 선다
				var st_at := s if _region_of(s) == int(hop["from"]) else _stand(s, true)
				if not _step(st_at, allow_travel):
					broke = true
					break
				var r: Dictionary = R["floor_links"].use(w, s, leader(), w["party"])
				if not r["ok"]:
					bug("[이상] 계단 %s: %s" % [s, r["reason"]])
					return false
			_dirty = true
			_drain(allow_travel)
			if w.has("pending_travel") and allow_travel:
				return true
		if not broke and _step(at, allow_travel):
			return true
		if w.has("pending_travel") and allow_travel:
			return true
	return false


## 뛰어내린 뒤 나머지 파티도 같은 자리 곁으로(각자 같은 도약을 한 것으로 친다)
func _bring() -> void:
	var grid: Node = w["grid"]
	var taken: Array = [grid.cell_of(leader())]
	for p: Node in w["party"]:
		if p == leader() or p.dead:
			continue
		if not grid.has_creature(p):
			bug("파티원이 맵 위에 없다: %s" % p.label())
			continue
		var c: Vector2i = R["floor_links"].free_near(grid, taken[0], taken)
		if c.x >= 0:
			taken.append(c)
			grid.move_creature(p, c)
	_heal()


func _step(at: Vector2i, allow_travel: bool) -> bool:
	var grid: Node = w["grid"]
	for _i in 8:
		if grid.cell_of(leader()) == at:
			return true
		var n: int = ex.move_to(leader(), at)
		_drain(allow_travel)
		if ended or (w.has("pending_travel") and allow_travel):
			return false
		if n == 0:
			break
	return grid.cell_of(leader()) == at


# ---------- 돌아다니기 ----------

func _explore() -> void:
	var here: Dictionary = tried[str(w["map_id"])]
	for _i in MAX_ACTIONS:
		if ended:
			return
		var a := _next(here)
		if a.is_empty():
			break
		log_line("%s %s" % [a["kind"], a["key"]])
		if go(a["cell"], a.get("beside", false)):
			_do(a)
		_drain()
		if _i == MAX_ACTIONS - 1:
			bug("[이상] 할 일이 끝나지 않는다: " + str(a["key"]))
	_unreached(here)


## 다음 할 일 하나: 가까운 구역(계단 수)·가까운 칸부터. 같은 열쇠는 한 번(대화는 플래그가 늘면 한 번 더)
func _next(here: Dictionary) -> Dictionary:
	var best := {}
	var best_d := INF
	var at: Vector2i = w["grid"].cell_of(leader())
	for a: Dictionary in _todo(here):
		var r := _region_of(_stand(a["cell"], a.get("beside", false)))
		if r < 0:
			continue
		var d := float(a["cell"].distance_to(at)) + r * 60.0 + float(a.get("late", 0)) * 1000.0 - (1.0e6 if a["key"] in policy.get("first", []) else 0.0)  # first = 닿으면 맨 먼저 할 일(장부를 보고 영주에게)
		if d < best_d:
			best_d = d
			best = a
	if not best.is_empty():
		here[best["key"]] = true
	return best


func _todo(here: Dictionary) -> Array:
	var out: Array = []
	var grid: Node = w["grid"]
	var map := str(w["map_id"])
	var nf := flags().size()
	for c: Node in grid.creatures():
		if c.dead:
			var ck := "corpse:" + str(c.name)
			if c.team != "party" and not here.has(ck) and not R["interact"].corpse_contents(c).is_empty():
				out.append({"kind": "corpse", "key": ck, "cell": grid.cell_of(c), "beside": true, "who": c})
			continue
		if c.team == "neutral" and c.has_meta("dialogue") and not c.get_meta("dialogue_done", false):
			var k := "talk:%s/%s" % [c.name, c.get_meta("dialogue")]  # 볼일을 보러 옮겨 간 동료는 다른 대화
			var k2 := "%s:%d" % [k, nf]
			var n := here.keys().filter(func(x: String) -> bool: return x.begins_with(k + ":")).size()
			if not here.has(k2) and n < 3:
				out.append({"kind": "talk", "key": k2, "cell": grid.cell_of(c), "beside": true, "who": c, "late": n})
		elif c.team == "enemy":
			var fk := "foe:%s" % c.name
			if not here.has(fk):
				out.append({"kind": "foe", "key": fk, "cell": grid.cell_of(c), "beside": true, "who": c, "late": 0 if policy["style"] == "fight" or ex._talker_of(c) != null else 1})
	for d: Dictionary in R["zone_talk"].candidates(map):
		var oe: Dictionary = d["on_enter"]
		var zk := "zone:%s:%d" % [d["id"], nf]
		if str(d["id"]) in ["border_threshold", "calledan_threshold"] or here.has(zk) or not _zone_cells.has(str(oe["zone"])):
			continue
		if (oe.get("once", true) and flags().has("seen_" + str(d["id"]))) or not R["dialogue"].requires_met(w, oe.get("requires", [])):
			continue
		if oe.has("npc") and R["zone_talk"]._find(grid, str(oe["npc"])) == null:
			continue
		out.append({"kind": "zone", "key": zk, "cell": _zone_goal(str(oe["zone"])), "late": 2 if map in ["gnomon"] and str(oe["zone"]) == "gnomon_top" else 0})
	for d: Dictionary in w.get("discoveries", []):
		var dk := "find:" + str(d["zone"])
		if not here.has(dk) and _zone_cells.has(str(d["zone"])):
			out.append({"kind": "find", "key": dk, "cell": _zone_goal(str(d["zone"]))})
	for c: Vector2i in grid.objects:
		var o: Dictionary = grid.objects[c]
		var k := "obj:%d,%d" % [c.x, c.y]
		if o.get("lock", {}).get("locked", false) and not here.has(k + ":lock"):
			out.append({"kind": "lock", "key": k + ":lock", "cell": c, "beside": true, "late": 1})
		elif not o.get("loot", {}).is_empty() and str(o.get("owner", "")) == "" and not here.has(k + ":loot"):
			out.append({"kind": "loot", "key": k + ":loot", "cell": c, "beside": true})
		elif R["levers"].is_lever(o) and not here.has(k + ":lever") and not R["levers"].is_spent(o) and R["dialogue"].requires_met(w, o["lever"].get("requires", [])):
			out.append({"kind": "lever", "key": k + ":lever", "cell": c, "beside": true})
	for e: Dictionary in w.get("examines", []):
		var ek := "exam:" + str(e["id"])
		if not here.has(ek) and R["interact"].examine_open(w, e):
			out.append({"kind": "exam", "key": ek, "cell": Vector2i(int(e["cell"][0]), int(e["cell"][1])), "beside": true, "ex": e})
	return out


func _zone_goal(z: String) -> Vector2i:
	var at: Vector2i = w["grid"].cell_of(leader())
	var best := Vector2i(-1, -1)
	var bd := INF
	for c: Vector2i in _zone_cells.get(z, []):
		var r := _region_of(c)
		if r < 0 or w["grid"].blocks_movement(c):
			continue
		var o: Node = w["grid"].creature_at(c)
		if o != null and not o in w["party"]:
			continue
		var d := float(c.distance_to(at)) + r * 60.0
		if d < bd:
			bd = d
			best = c
	return best


func _force(ok: bool) -> void:
	_dice().clear_forced()
	_dice().force([20 if ok else 1])


## 짐이 무거워 도약을 못 하는 일이 없게: 운반량의 70%를 넘으면 무거운 것부터 캠프로 보낸다(사람이 하는 짐 정리)
func _sort_bags() -> void:
	var I: Variant = R["interact"]
	for p: Node in w["party"]:
		var items: Array = p.inventory.keys().filter(func(i: String) -> bool: return i != "gold" and int(p.inventory[i]) > 0)
		items.sort_custom(func(a: String, b: String) -> bool: return I._item_kg(a) > I._item_kg(b))
		for i: String in items:
			if I.carried_kg(p) <= I.carry_capacity_kg(p) * 0.7:
				break
			I.send_to_stash(w, p, i, int(p.inventory[i]))
		I.update_load(p)


## 실제 화면은 6초마다 시간이 가서 얼거나 넘어진 사람이 풀린다. 여기서는 시간이 안 가므로 앞사람이 못 움직이면 풀릴 때까지 틱을 준다
func _thaw() -> void:
	for _i in 10:
		if not leader().is_incapacitated() or w["turns"].in_combat:
			return
		ex.tick()
		_drain()
	bug("[이상] 앞사람 %s가 1분이 지나도 못 움직인다: %s" % [leader().label(), leader().conditions.map(func(x: Dictionary) -> String: return "%s %d턴" % [x["id"], int(x["turns_left"])])])


func _do(a: Dictionary) -> void:
	var c: Vector2i = a["cell"]
	var I: Variant = R["interact"]
	_thaw()
	match str(a["kind"]):
		"talk":
			var n: Node = a["who"]
			if is_instance_valid(n) and not n.dead and n.team == "neutral" and w["grid"].has_creature(n):
				talker.talk(str(n.get_meta("dialogue")), n, leader(), "click")
		"foe":
			_engage(a["who"])
		"loot":
			I.take_loot(w, leader(), c)
		"corpse":
			if is_instance_valid(a["who"]):
				I.take_from_corpse(w, leader(), a["who"])
		"lock":
			if I.count(w, I.THIEVES_TOOLS) <= 0:
				I.give(w, I.THIEVES_TOOLS, 1, leader())
			if I.count(w, I.THIEVES_TOOLS, leader()) <= 0:
				I.give(w, I.THIEVES_TOOLS, 1, leader())
			_force(true)
			I.open_lock(w, leader(), c)
			_dice().clear_forced()
		"lever":
			var o: Dictionary = w["grid"].object_at(c)
			if R["levers"].needs_check(o):  # 판정 없는 지레가 쏟는 표면은 d4를 굴린다 — 강제 눈을 남기지 않는다
				_force(true)
			var r: Dictionary = R["levers"].attempt(w, c, leader()) if R["levers"].needs_check(o) else R["levers"].pull(w, c, leader())
			_dice().clear_forced()
			if not r["ok"]:
				bug("[이상] 장치 %s: %s" % [str(o.get("id", c)), r["reason"]])
		"exam":
			_force(true)
			I.examine(w, leader(), a["ex"])
			_dice().clear_forced()
	_sort_bags()
	_dirty = true


func _engage(f: Node) -> void:
	if not is_instance_valid(f) or f.dead or f.team != "enemy" or w["turns"].in_combat:
		return
	var t: Node = ex._talker_of(f)
	if t != null:
		t.set_meta("dialogue_done", true)
		talker.talk(str(t.get_meta("dialogue")), t, leader(), "click")
		_drain()
	if is_instance_valid(f) and not f.dead and f.team == "enemy" and not w["turns"].in_combat:
		ex.hostile_action(leader(), f)
		if not w["turns"].in_combat:
			bug("[이상] %s를 공격해도 전투가 안 열린다(칸 %s 구역 %s)" % [f.name, w["grid"].cell_of(f), w["grid"].zones(w["grid"].cell_of(f))])


func _dump(at: Vector2i, r: int = 9) -> void:
	var g: Node = w["grid"]
	for y in range(at.y - r, at.y + r + 1):
		var row := ""
		for x in range(at.x - r, at.x + r + 1):
			var c := Vector2i(x, y)
			row += " " if not g.in_bounds(c) else ("@" if c == at else ("#" if g.has_flag(c, "wall") else ("X" if g.blocks_movement(c) else ("^" if g.has_flag(c, "climb") else str(g.height(c))))))
		print("    %3d %s" % [y, row])


func _unreached(here: Dictionary) -> void:
	if args.has("dump"):
		_dump(w["grid"].cell_of(leader()))
	log_line("리더 %s(높이 %d) %s, 닿는 구역 %s" % [w["grid"].cell_of(leader()), w["grid"].height(w["grid"].cell_of(leader())), leader().name,
		_reach().map(func(r: Dictionary) -> int: return r["cells"].size())])
	for a: Dictionary in _todo(here):
		if _stand(a["cell"], a.get("beside", false)).x < 0:
			bug("[못 감] %s %s" % [a["key"], a["cell"]])


# ---------- 꼭 지나야 하는 곳만 ----------

func _go_zone(z: String) -> void:
	var c := _zone_goal(z)
	if c.x < 0:
		bug("[못 감] 구역 " + z)
	else:
		go(c)
	_drain()


func _minimal(map: String) -> void:
	match map:
		"tithe_cells", "ashbrook_vale", "ember_road", "vartan_march":
			_meet_companions()
			if map == "ashbrook_vale":  # 골짜기의 동료는 거절하고 옮겨 간 자리에서 한 번 더
				_meet_companions()
			if map == "vartan_march":
				_go_zone("tithe_gate")
				_meet_companions()  # 헌납의 밤 뒤에야 따라나서는 사람(레오닉)
		"amber_fields":
			_go_zone("hill")
		"calledan":
			_go_zone("gate_square")
			for c: Node in w["grid"].creatures():
				if str(c.name) == "lamplighter" and not c.dead and c.team == "neutral" and not flags().has("gate_open"):
					go(w["grid"].cell_of(c), true)
					if is_instance_valid(c) and not c.dead and not flags().has("gate_open"):
						talker.talk("gnomon_gate", c, leader(), "click")
					_drain()
		"gnomon":
			_go_zone("last_stair")
			_go_zone("gnomon_top")


func _meet_companions() -> void:
	for c: Node in w["grid"].creatures():
		var id := str(c.get_meta("dialogue", ""))
		if c.team == "neutral" and (id.begins_with("recruit_") or id in ["torvan_graves", "tis_road"]) and w["party"].size() < 4:
			var at := _stand(w["grid"].cell_of(c), true)
			if at.x >= 0 and go(at):
				talker.talk(id, c, leader(), "click")
				_drain()


# ---------- 맵 나가기·캠프 ----------

func _exit_to(to: String) -> bool:
	talker.cross = true
	for d: String in ["border_threshold", "calledan_threshold"]:
		var oe: Dictionary = _db().get_entry("dialogue", d)["on_enter"]
		if str(oe["map"]) == str(w["map_id"]) and to in ["amber_fields", "calledan"] and str(w["map_id"]) != "calledan" \
				and (d == "border_threshold") == (to == "amber_fields"):
			for _i in 2:
				# 이미 안에 서 있으면 나갔다 다시 들어가야 열린다
				var z := str(oe["zone"])
				if z in w["grid"].zones(w["grid"].cell_of(leader())):
					for c: Vector2i in _reach()[0]["cells"]:
						if not z in w["grid"].zones(c) and w["grid"].creature_at(c) == null and c.distance_to(w["grid"].cell_of(leader())) < 30.0:
							go(c)
							break
				go(_zone_goal(z), false, true)
				if w.has("pending_travel"):
					break
	if not w.has("pending_travel"):
		for t: Dictionary in w.get("transitions", []):
			if str(t["to"]) == to and R["dialogue"].requires_met(w, t.get("when", [])):
				var c := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
				if w["grid"].cell_of(leader()) == c:
					w["pending_travel"] = {"to": t["to"], "spawn": t["spawn"]}
				else:
					go(c, false, true)
				if w.has("pending_travel"):
					break
	talker.cross = false
	if not w.has("pending_travel"):
		return false
	var pt: Dictionary = w["pending_travel"]
	_travel(str(pt["to"]), str(pt["spawn"]))
	return str(w["map_id"]) == to


func _report_stuck(to: String) -> void:
	for t: Dictionary in w.get("transitions", []):
		if str(t["to"]) == to:
			var c := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
			var at: Vector2i = w["grid"].cell_of(leader())
			log_line("이동 칸 %s: 조건 %s, 구역 %d, 막는 이 %s, 리더 %s, 길 %d칸, 닿는 구역 %d개" % [c, t.get("when", []), _region_of(c), w["grid"].creature_at(c), at,
				w["grid"].find_path(leader(), c).get("path", []).size(), _regions.size()])
	bug("[막힘] %s로 갈 수 없다. 플래그: %s" % [to, ", ".join(flags().keys())])


## 캠프: 동료마다 말을 걸고, 긴 휴식을 두 번(보급품이 모자라면 부분 휴식)해 이어지는 꿈·야영 대화를 본다
func _camp() -> void:
	if str(w["map_id"]) == "tithe_cells":
		return  # 감방에서는 야영하지 않는다(맵 전체 no_camp)
	var why: String = R["travel"].can_go_camp(w, leader())
	if why != "":
		# 캠프를 못 치는 자리(no_camp)면 가까운 다른 자리로
		var best := Vector2i(-1, -1)
		_reach()
		for c: Vector2i in _owner:
			if not w["grid"].has_flag(c, "no_camp") and w["grid"].creature_at(c) == null \
					and (best.x < 0 or c.distance_squared_to(w["grid"].cell_of(leader())) < best.distance_squared_to(w["grid"].cell_of(leader()))):
				best = c
		if best.x >= 0 and go(best):
			why = R["travel"].can_go_camp(w, leader())
	if why != "":
		bug("[이상] 캠프에 갈 수 없다: " + why)
		return
	var from := str(w["map_id"])
	var cell: Vector2i = w["grid"].cell_of(leader())
	w["return_to"] = {"map": from, "cell": [cell.x, cell.y]}
	_travel("camp", "camp_entry")
	_swap_in(policy.get("with", []))
	for _round in (1 if policy.get("min", false) else 3):
		_camp_talks()
		if R["rest"].supplies(w) >= R["rest"].LONG_REST_SUPPLIES:
			rests += 1
		var r: Dictionary = R["rest"].long_rest(w, w["party"], {"tiny_hut": true})
		if not r["ok"]:
			bug("[이상] 긴 휴식: " + str(r["reason"]))
		_drain()
	_camp_talks()
	if policy.get("min", false) == false:
		_roundtrip("캠프")
	for t: Dictionary in w.get("transitions", []):
		if go(Vector2i(int(t["cell"][0]), int(t["cell"][1])), false, true) or w.has("pending_travel"):
			break
	if not w.has("pending_travel"):
		bug("[막힘] 캠프를 떠날 수 없다")
		return
	_travel(str(w["pending_travel"]["to"]), str(w["pending_travel"]["spawn"]))
	if str(w["map_id"]) != from or w["grid"].cell_of(leader()).distance_to(cell) > 6.0:
		bug("[이상] 캠프에서 %s %s로 못 돌아왔다(%s %s)" % [from, cell, w["map_id"], w["grid"].cell_of(leader())])


## 데리고 다닐 동료(policy.with)로 파티를 바꾼다 — 동료 이야기 가지(<이름>_in_party)를 보려고
func _swap_in(names: Array) -> void:
	for n: String in names:
		for c: Node in w.get("roster", []).duplicate():
			if str(c.name) != n:
				continue
			for o: Node in w["party"].duplicate():
				if o != leader() and not str(o.name) in names:
					if w["party"].size() < 4:
						break
					R["progression"].swap(w, o, c)
					break
	_dirty = true


func _camp_talks() -> void:
	for c: Node in w["party"] + w.get("roster", []):
		if not is_instance_valid(c) or c == leader():
			continue
		var id: String = R["companion_talk"].talk_id(w, leader(), c)
		if id != "":
			talker.talk(id, c, leader(), "camp")
			_drain()
	for c: Node in w["grid"].creatures():
		if c.team == "neutral" and not c.dead and c.has_meta("dialogue") and str(c.name) != "keeper" and str(c.get_meta("dialogue")) != "camp_keeper":
			var k := "%s:%d" % [c.name, flags().size()]
			if not tried["camp"].has(k):
				tried["camp"][k] = true
				talker.talk(str(c.get_meta("dialogue")), c, leader(), "click")
				_drain()
