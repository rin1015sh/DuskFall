extends RefCounted
## 창살 너머로 말하기(2026-12-29): 옆 칸이 아니어도 네 칸 안에서 서로 보이고 그 사이에 창살이 있으면 말이 통한다.
##   대화가 열릴 때 말하는 사람이 어디 섰는지 적어 둔다(talk_from) — 대사가 그 자리에 맞게 갈린다:
##     across:bars = 창살을 사이에 두고 있다 · room:<id> = 말하는 사람이 그 방 안에 있다(맵 talk_rooms [{id, rect}])

const REACH := 4
const NEAR_WALK := 5  # 걸어서 이만큼이면 창살 너머로 부르지 않고 곁으로 간다

static var _bars := {}  # map_id → {칸: true}


## 이 맵의 창살 칸(그림 소품 bars — 막지만 시야는 끊지 않는다)
static func bars_of(map_id: String) -> Dictionary:
	if not _bars.has(map_id):
		var out := {}
		for p: Dictionary in RulesDB.get_entry("map", map_id).get("art", {}).get("props", []):
			if str(p.get("id", "")) == "bars":
				out[Vector2i(int(p["at"][0]), int(p["at"][1]))] = true
		_bars[map_id] = out
	return _bars[map_id]


static func across(world: Dictionary, a: Vector2i, b: Vector2i) -> bool:
	var g: Node = world["grid"]
	var bars := bars_of(str(world.get("map_id", "")))
	if bars.is_empty() or g.distance(a, b) > REACH or not g.has_line_of_sight(a, b, true):
		return false
	for item: Variant in g.line_between(a, b):
		for c: Vector2i in (item if item is Array else [item]):
			if bars.has(c):
				return true
	return false


## 창살 너머로 말을 걸 자리: 지금 자리거나 걸어갈 수 있는 가장 가까운 칸. 곁까지 금방 걸어갈 수 있거나 자리가 없으면 (-1, -1)
static func spot(world: Dictionary, who: Node, at: Vector2i, party: Array) -> Vector2i:
	var none := Vector2i(-1, -1)
	if bars_of(str(world.get("map_id", ""))).is_empty():
		return none
	var g: Node = world["grid"]
	var me: Vector2i = g.cell_of(who)
	if g.distance(me, at) <= 1:
		return none
	var walk := 1 << 20
	for dy in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			walk = mini(walk, _cost(g, who, at + Vector2i(dx, dy), party))
	if walk <= NEAR_WALK:
		return none
	var best := none
	var best_cost := walk
	for dy in range(-REACH, REACH + 1):
		for dx in range(-REACH, REACH + 1):
			var c := at + Vector2i(dx, dy)
			if g.in_bounds(c) and across(world, c, at):
				var cost := _cost(g, who, c, party)
				if cost < best_cost:
					best_cost = cost
					best = c
	return best


static func _cost(g: Node, who: Node, c: Vector2i, party: Array) -> int:
	if g.cell_of(who) == c:
		return 0
	if not g.in_bounds(c) or g.blocks_movement(c) or g.creature_at(c) != null:
		return 1 << 20
	var p: Dictionary = g.find_path(who, c, -1, party)
	return 1 << 20 if p.is_empty() else int(p["cost"])


## 대화가 열릴 때(dialogue.gd start)
static func note(world: Dictionary, who: Node, npc: Node) -> void:
	world.erase("talk_from")
	var g: Variant = world.get("grid")
	if who == null or not g is Node or not g.has_creature(who):
		return
	var me: Vector2i = g.cell_of(who)
	world["talk_from"] = {"cell": me, "across": npc != null and g.has_creature(npc) and across(world, me, g.cell_of(npc))}


static func met(world: Dictionary, head: String, v: String) -> bool:
	var from: Dictionary = world.get("talk_from", {})
	if from.is_empty():
		return false
	if head == "across":
		return from["across"]
	for r: Dictionary in RulesDB.get_entry("map", str(world.get("map_id", ""))).get("talk_rooms", []):
		if str(r["id"]) == v and Rect2i(int(r["rect"][0]), int(r["rect"][1]), int(r["rect"][2]), int(r["rect"][3])).has_point(from["cell"]):
			return true
	return false
