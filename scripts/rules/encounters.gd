extends RefCounted
## 조우 보탬(2026-12-24 — data/content/encounters.json): 맵 전투 구역마다 증원(waves)과 전리품(spoils).
##   증원: 싸움이 시작되면 예고(sign)하고, round가 시작될 때 cell 둘레에 나타나 그 라운드부터 싸운다. min 난이도부터.
##     caller(부르는 이)를 그 전에 쓰러뜨리거나, 그 전에 싸움을 끝내면 오지 않는다 — 빨리 끝내거나 누구를 먼저 칠지 고르는 재미.
##     party = 파티가 이 인원 이상일 때만(2026-12-26 — 동료가 먼저 거절해 혼자·둘인 골짜기).
##   전리품: 그 스폰의 소지품에 넣어 둔다(시체에서 가져간다). 난이도와 상관없이 같다.
##   도움(links가 있는 차례, 2026-12-24 월드 확장): 앞에서 한 일이 돌아온다(종소리·별빛 닻줄). 적 대신 장치 연결을 켠다 — 난이도와 상관없이 온다. when 깃발이 있어야 예고도 한다.
## 상태는 world["waves_done"] {"<조우 id>:<차례>": true} — 저장한다(물러났다 다시 싸워도 또 오지 않는다).

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")


static func for_map(map_id: String) -> Array:
	return RulesDB.ids("encounter").map(func(id: String) -> Dictionary: return RulesDB.get_entry("encounter", id)).filter(
		func(e: Dictionary) -> bool: return str(e["map"]) == map_id)


## 맵을 지을 때 한 번(WorldBuilder): 전리품을 지닌 이에게 넣는다. by_id = {스폰 id: 생물}
static func stock(map_id: String, by_id: Dictionary) -> void:
	for e: Dictionary in for_map(map_id):
		for s: Dictionary in e.get("spoils", []):
			var c: Variant = by_id.get(str(s["on"]))
			if c != null:
				c.inventory[str(s["item"])] = int(c.inventory.get(str(s["item"]), 0)) + int(s.get("count", 1))


## 지금 싸움에서 아직 올 수 있는 증원 [{key, wave}]
static func pending(world: Dictionary) -> Array:
	var tm: Node = world.get("turns")
	var d := Difficulty.of(world)
	if tm == null or not tm.in_combat or tm.mode != "combat":
		return []
	var out: Array = []
	for e: Dictionary in for_map(str(world.get("map_id", ""))):
		if str(e["zone"]) != str(tm.zone):
			continue
		var ws: Array = e.get("waves", [])
		for i in ws.size():
			var w: Dictionary = ws[i]
			var key := "%s:%d" % [e["id"], i]
			if world.get("waves_done", {}).has(key):
				continue
			if not w.has("links") and (not bool(d["waves"]) or int(RulesDB.get_entry("difficulty", str(w["min"]))["rank"]) > int(d["rank"])):
				continue
			if not Dialogue.requires_met(world, w.get("when", [])) or _standing(world) < int(w.get("party", 1)):
				continue
			if w.has("present") and not _alive_foe(world, str(w["present"])):
				continue
			if w.has("caller") and not _alive_foe(world, str(w["caller"])):
				continue
			out.append({"key": key, "wave": w})
	return out


## 서 있는 우리 편 인원(파티 — 함께 싸우는 이는 세지 않는다). 동료가 아직 거절한 초반에는 증원(party)이 오지 않는다
static func _standing(world: Dictionary) -> int:
	return world.get("party", []).filter(func(c: Variant) -> bool: return is_instance_valid(c) and not c.dead).size()


static func _alive_foe(world: Dictionary, id: String) -> bool:
	return world["turns"].order.any(func(c: Node) -> bool: return str(c.name) == id and c.team == "enemy" and not c.dead)


## 싸움이 시작될 때: 난이도 수치를 걸고 올 증원을 알린다.
static func combat_start(world: Dictionary) -> void:
	Difficulty.apply(world)
	var said := {}  # 보통·어려움 증원이 같은 예고를 쓰면 한 번만
	for p: Dictionary in pending(world):
		var t := str(p["wave"]["sign"]["ko"])
		if not said.has(t):
			said[t] = true
			_say(world, p["wave"], "sign")


## 라운드가 시작될 때(TurnManager._end_round): 때가 된 증원을 놓는다. 새로 온 이들을 돌려준다(순서에 넣는 것은 TurnManager).
static func round_start(world: Dictionary) -> Array:
	Difficulty.apply(world)  # 싸우는 중에 적으로 돌아선 이에게도(이미 걸린 이는 건너뛴다)
	var out: Array = []
	for p: Dictionary in pending(world):
		var w: Dictionary = p["wave"]
		if int(world["turns"].round_number) < int(w["round"]):
			continue
		if not world.has("waves_done"):
			world["waves_done"] = {}
		world["waves_done"][p["key"]] = true
		if w.has("links"):
			_say(world, w, "text")
			load("res://scripts/rules/devices.gd").apply_links(world, w["links"], true, str(p["key"]))
			continue
		var n := 0
		for f: Dictionary in w["foes"]:
			var c := _spawn(world, str(f["monster"]), Vector2i(int(f["cell"][0]), int(f["cell"][1])),
				"%s_%d" % [str(p["key"]).replace(":", "_w"), n], str(w.get("caller", w.get("present", ""))))
			n += 1
			if c != null:
				out.append(c)
		if not out.is_empty():
			_say(world, w, "text")
	return out


static func _spawn(world: Dictionary, monster: String, at: Vector2i, id: String, kin: String = "") -> Node:
	var grid: Node = world["grid"]
	var m: Node = load("res://scripts/rules/monster_factory.gd").spawn(monster, "enemy")
	if m == null:
		return null
	var size := int(m.get_meta("cells", 1))
	var cell := _free(grid, at, size)
	if cell.x < 0:
		m.free()
		return null
	m.name = id
	m.set_meta("home_zone", str(world["turns"].zone))  # 구역 보상·정리는 이 구역으로 센다
	for o: Node in world["turns"].order:  # 싸우는 적(부르는 이)과 같은 무리 — 물러남·항복도 같이
		if o.team == "enemy" and not o.dead and (kin == "" or str(o.name) == kin):
			m.faction = o.faction
			break
	grid.place(m, cell, size)
	if grid.get_parent() != null:
		grid.get_parent().add_child(m)  # 화면: battle_scene이 새 생물의 그림을 만든다
	if not world.has("summons"):
		world["summons"] = []
	world["summons"].append(m)  # 맵을 치울 때 같이 치운다
	Difficulty.apply_to(world, m)
	load("res://scripts/rules/loot.gd").roll(str(world.get("map_id", "")), m)
	return m


static func _free(grid: Node, at: Vector2i, size: int) -> Vector2i:
	for r in range(0, 7):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				var c := at + Vector2i(dx, dy)
				if grid.footprint(c, size).all(func(q: Vector2i) -> bool: return grid.in_bounds(q) and not grid.blocks_movement(q) and grid.creature_at(q) == null):
					return c
	return Vector2i(-1, -1)


static func _say(world: Dictionary, w: Dictionary, key: String) -> void:
	Dice.log_text(str(w[key]["ko"]))
	var ctx := {"kind": key, "text": w[key], "round": int(w["round"])}
	if key == "sign" and w.has("caller"):  # 누구를 막아야 하는지 화면이 그 머리 위에 표시한다(town_life.gd)
		for c: Node in world["turns"].order:
			if str(c.name) == str(w["caller"]) and not c.dead:
				ctx["caller"] = c
	EventBus.on_wave.emit(ctx)
