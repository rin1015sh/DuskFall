extends RefCounted
## 물에 잠긴 곳(2026-12-24 스테이지 개별화 — 올루네 사원): 깃발이 설 때까지 깊은 물이 길을 막고, 서면 물이 빠져 바닥이 드러난다.
## 맵 "floods": [{"id", "dry": [대화 조건 문법], "cells": [[x, y]…] 또는 "points": 여러모꼴, "surface"?: "deep_water"(기본) | "none"(물 없는 틈 — 고리 길이 돌아와 이어진다),
##   "max_height"?: 이 높이까지만 잠긴다(부두·계단 위는 마른 채 — 종골 2026-12-24)}]
##   "keep"?: [[x, y]…] 잠기지 않는 칸(여울목 바위 줄). 거꾸로 "dry": ["!깃발"]이면 깃발이 설 때 물이 찬다(얼음이 풀린 강 — 2026-12-26):
##   그때 잠기는 칸에 서 있던 생물은 가장 가까운 마른 칸으로 옮긴다(갇히지 않게).
##   잠김 = 원래 지나갈 수 있던 칸에 못 지나감 + 물 표면. 빠짐 = 둘 다 걷는다. 규칙 수치는 없다(깊은 물 표면·못 지나감은 있던 것).
##   "walk"?: true — 표면만 깔고 길은 막지 않는다(얼음·화염 바닥 — 기억의 투기장 2026-12-26).
## 언제: 맵을 지을 때(world_builder)·깃발이 바뀔 때(quests.apply_flags — 대화·장치·불러오기). 물이 빠지면 EventBus.on_contraption {"kind": "drain"}.
## 상태는 저장하지 않는다 — 깃발에서 다시 정해진다. 그리드 meta "floods" {id: {"cells": 잠긴 칸들, "open": 원래 지나갈 수 있던 칸들, "dry"}}

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const MapShapes := preload("res://scripts/rules/map_shapes.gd")


static func cells_of(f: Dictionary, size: Vector2i) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for p: Array in f.get("cells", []):
		out.append(Vector2i(int(p[0]), int(p[1])))
	if f.has("points"):
		var pts := MapShapes._points(f["points"])
		for y in size.y:
			for x in size.x:
				if Geometry2D.is_point_in_polygon(Vector2(x + 0.5, y + 0.5), pts):
					out.append(Vector2i(x, y))
	var keep := {}
	for p: Array in f.get("keep", []):
		keep[Vector2i(int(p[0]), int(p[1]))] = true
	return out.filter(func(c: Vector2i) -> bool: return not keep.has(c)) if not keep.is_empty() else out


static func update(world: Dictionary) -> void:
	var list: Array = RulesDB.get_entry("map", str(world.get("map_id", ""))).get("floods", []) if world.has("map_id") else []
	if list.is_empty() or world.get("grid") == null:
		return
	var grid: Node = world["grid"]
	var first: bool = not grid.has_meta("floods")
	var state: Dictionary = grid.get_meta("floods", {})
	grid.set_meta("floods", state)
	for f: Dictionary in list:
		var id := str(f["id"])
		var dry := Dialogue.requires_met(world, f["dry"])
		if not state.has(id):
			var cs: Array = cells_of(f, grid.size).filter(func(c: Vector2i) -> bool: return grid.in_bounds(c) and not grid.has_flag(c, "wall") \
				and grid.height(c) <= int(f.get("max_height", 99)))
			state[id] = {"cells": cs, "open": cs.filter(func(c: Vector2i) -> bool: return not grid.has_flag(c, "impassable") or grid.get_meta("flooded", {}).has(c)), "dry": true}
		var st: Dictionary = state[id]
		if bool(st["dry"]) == dry:
			continue
		st["dry"] = dry
		for c: Vector2i in st["cells"]:
			if str(f.get("surface", "")) == "none":
				pass
			elif dry:
				if not _covered(state, id, c):
					grid.set_surface(c, null)
			else:
				grid.set_surface(c, {"id": str(f.get("surface", "deep_water")), "turns_left": -1, "source": null, "dc": 12})
		var wet: Dictionary = grid.get_meta("flooded", {})
		for c: Vector2i in st["open"]:
			if dry and _covered(state, id, c):  # 다른 물이 아직 덮은 칸(겹친 수문 둘 — 종골 2026-12-24)
				continue
			if bool(f.get("walk", false)):  # 깔리기만 하고 지나갈 수 있는 표면(기억의 투기장 — 용마다 바뀌는 바닥)
				continue
			grid.set_flag(c, "impassable", not dry)
			if dry:
				wet.erase(c)
			else:
				wet[c] = true
		grid.set_meta("flooded", wet)
		if not dry and not bool(f.get("walk", false)):
			_push_out(grid, st["open"])
		if dry and not first and not bool(f.get("walk", false)):
			var gap := str(f.get("surface", "")) == "none"
			Dice.log_text("길이 이어진다" if gap else "물이 빠진다")
			EventBus.on_contraption.emit({"kind": "bridge" if gap else "drain", "id": id, "cells": st["cells"]})



## 물이 찬 칸에 서 있던 생물을 가장 가까운 마른 칸으로(대화가 끝나자마자 강이 풀려도 아무도 물 가운데 갇히지 않게)
static func _push_out(grid: Node, cells: Array) -> void:
	var open := func(who: Node, n: Vector2i) -> bool:
		for dy in grid.size_of(who):
			for dx in grid.size_of(who):
				var q: Vector2i = n + Vector2i(dx, dy)
				if grid.blocks_movement(q) or (grid.creature_at(q) != null and grid.creature_at(q) != who):
					return false
		return true
	for c: Vector2i in cells:
		var who: Node = grid.creature_at(c)
		if who == null or who.dead:
			continue
		var best := Vector2i(-1, -1)
		for ring in range(1, 14):
			for dy in range(-ring, ring + 1):
				for dx in range(-ring, ring + 1):
					var n := c + Vector2i(dx, dy)
					if maxi(absi(dx), absi(dy)) != ring or not open.call(who, n):
						continue
					if best.x < 0 or (n - c).length_squared() < (best - c).length_squared():
						best = n
			if best.x >= 0:
				break
		if best.x >= 0:
			grid.move_creature(who, best)


static func _covered(state: Dictionary, id: String, c: Vector2i) -> bool:
	return state.keys().any(func(k: String) -> bool: return k != id and not bool(state[k]["dry"]) and c in state[k]["cells"])


## 맵 점검용: 잠긴 칸을 물이 빠진 셈 치고 연다(on)·되돌린다
static func open_all(grid: Node, on: bool) -> void:
	for c: Vector2i in grid.get_meta("flooded", {}):
		grid.set_flag(c, "impassable", not on)
