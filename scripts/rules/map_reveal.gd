extends RefCounted
## 큰 지도(BG3 지도 창): 맵마다 파티가 가 본 칸 기록 + 길잡이 지점(맵 데이터 waypoints) 찾기·빠른 이동.
## 기록은 세계 값 explored {맵 id: 칸마다 0/1 바이트를 deflate로 줄여 base64} — 저장·맵 이동이 그대로 들고 간다.
## 지금 맵의 풀어 둔 바이트는 world["_reveal"]에 둔다(저장하지 않음).

const RADIUS := 8  # 파티원 둘레 이만큼(칸) 드러난다
const WAYPOINT_FIND := 3  # 길잡이 지점은 이만큼 가까이 가야 찾는다
const NEAR := 6  # 이 거리 안에서 적이 보고 있으면 빠른 이동 불가(멀리서 보는 적은 알아챈 때만)

## 지금 맵의 칸 기록(풀어 둔 것). 처음이면 저장값을 풀거나 새로 만든다.
static func bits(world: Dictionary) -> PackedByteArray:
	var grid: Node = world["grid"]
	var mid := str(world.get("map_id", ""))
	var n: int = grid.size.x * grid.size.y
	var cache: Dictionary = world.get("_reveal", {})
	if cache.get("map", null) == mid and cache["bits"].size() == n:
		return cache["bits"]
	var b := PackedByteArray()
	var saved := str(world.get("explored", {}).get(mid, ""))
	if saved != "":
		b = Marshalls.base64_to_raw(saved).decompress(n, FileAccess.COMPRESSION_DEFLATE)
	if b.size() != n:
		b = PackedByteArray()
		b.resize(n)
	world["_reveal"] = {"map": mid, "bits": b, "cells": {}}
	return b


static func is_explored(world: Dictionary, cell: Vector2i) -> bool:
	var grid: Node = world["grid"]
	if not grid.in_bounds(cell):
		return false
	return bits(world)[cell.y * grid.size.x + cell.x] != 0


## 파티원이 움직였으면 둘레를 드러내고 가까운 길잡이 지점을 찾는다. 새로 드러난 칸이 있으면 true.
static func update(world: Dictionary) -> bool:
	if not world.has("grid") or world.get("map_id", "") == "":
		return false
	var grid: Node = world["grid"]
	var b := bits(world)
	var seen: Dictionary = world["_reveal"]["cells"]
	var changed := false
	for c: Variant in world.get("party", []):
		if not (c is Node) or not is_instance_valid(c) or not grid.creatures().has(c):
			continue
		var at: Vector2i = grid.cell_of(c)
		if seen.get(c.get_instance_id(), Vector2i(-1, -1)) == at:
			continue
		seen[c.get_instance_id()] = at
		changed = _reveal(grid, b, at) or changed
		_find_waypoints(world, at)
	if changed:
		_store(world)
	return changed


static func _reveal(grid: Node, b: PackedByteArray, at: Vector2i) -> bool:
	var w: int = grid.size.x
	var any := false
	for dy in range(-RADIUS, RADIUS + 1):
		var y := at.y + dy
		if y < 0 or y >= grid.size.y:
			continue
		for dx in range(-RADIUS, RADIUS + 1):
			var x := at.x + dx
			if x < 0 or x >= w or dx * dx + dy * dy > RADIUS * RADIUS + RADIUS:
				continue
			if b[y * w + x] == 0:
				b[y * w + x] = 1
				any = true
	return any


static func _store(world: Dictionary) -> void:
	if not world.has("explored"):
		world["explored"] = {}
	var b: PackedByteArray = world["_reveal"]["bits"]
	world["explored"][str(world["map_id"])] = Marshalls.raw_to_base64(b.compress(FileAccess.COMPRESSION_DEFLATE))


## 드러난 칸 수(시험·지도 창 머리글).
static func count(world: Dictionary) -> int:
	return bits(world).count(1)


# ---------- 길잡이 지점 ----------

## 맵 데이터의 길잡이 지점: [{id, cell, name}]
static func waypoints(map_id: String) -> Array:
	return RulesDB.get_entry("map", map_id).get("waypoints", [])


static func found(world: Dictionary, map_id: String, wp_id: String) -> bool:
	return wp_id in world.get("waypoints_found", {}).get(map_id, [])


static func _find_waypoints(world: Dictionary, at: Vector2i) -> void:
	var mid := str(world["map_id"])
	for wp: Dictionary in waypoints(mid):
		var cell := Vector2i(int(wp["cell"][0]), int(wp["cell"][1]))
		if maxi(absi(cell.x - at.x), absi(cell.y - at.y)) <= WAYPOINT_FIND and not found(world, mid, str(wp["id"])):
			if not world.has("waypoints_found"):
				world["waypoints_found"] = {}
			if not world["waypoints_found"].has(mid):
				world["waypoints_found"][mid] = []
			world["waypoints_found"][mid].append(str(wp["id"]))
			EventBus.on_waypoint_found.emit(mid, str(wp["id"]))  # 화면 알림


## 빠른 이동 목록(찾은 것만, 맵 순서): [{map, id, cell, name}]
static func travel_targets(world: Dictionary) -> Array:
	var out: Array = []
	var maps: Array = world.get("waypoints_found", {}).keys()
	maps.sort()
	var here := str(world.get("map_id", ""))
	if here in maps:
		maps.erase(here)
		maps.push_front(here)  # 지금 맵이 맨 위
	for mid: String in maps:
		for wp: Dictionary in waypoints(mid):
			if found(world, mid, str(wp["id"])):
				out.append({"map": mid, "id": str(wp["id"]), "cell": Vector2i(int(wp["cell"][0]), int(wp["cell"][1])), "name": wp["name"]})
	return out


## 빠른 이동을 못 하는 까닭 키(BG3: 전투 중·적이 보고 있을 때 불가 — 글은 화면 map_window.TEXT). 할 수 있으면 "".
static func blocked_reason(world: Dictionary) -> String:
	if world.get("turns") != null and world["turns"].in_combat:
		return "in_combat"
	var grid: Node = world["grid"]
	var party: Array = world.get("party", [])
	for p: Node in party:
		if p.hp <= 0 and not p.dead:
			return "downed"
	for o: Node in grid.creatures():
		if o.dead or o.team == "party" or o.is_incapacitated():
			continue
		for p: Node in party:
			if p.dead or not o.is_hostile_to(p) or not grid.creatures().has(p):
				continue
			if o.awareness.has(p) or (grid.distance(grid.cell_of(o), grid.cell_of(p)) <= NEAR and grid.can_see(o, p)):
				return "enemy_near"  # 적이 알아챘거나(수상·수색·경계) 가까이서 보고 있다
	return ""


## 같은 맵 안 빠른 이동: 파티를 그 지점 둘레 빈 칸으로 옮긴다(다른 맵은 화면이 Travel로 — spawn "wp:<id>").
static func teleport(world: Dictionary, cell: Vector2i) -> void:
	var Travel: Variant = load("res://scripts/rules/travel.gd")
	var grid: Node = world["grid"]
	var placed: Array = []
	for c: Node in world.get("party", []):
		if c.dead or not grid.creatures().has(c):
			continue
		grid.remove(c)
	for c: Node in world.get("party", []):
		if c.dead:
			continue
		var at: Vector2i = Travel._free_near(grid, cell, placed)
		placed.append(at)
		c.altitude = 0
		grid.place(c, at, 1)
	update(world)
