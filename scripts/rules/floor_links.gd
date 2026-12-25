extends RefCounted
## 층과 층 사이 연결(맵 전면 개편 C, 2026-12-19 — 결정 기록 docs/rules/changes/3_combat.md 같은 날짜).
##
## 층(floors): 한 맵 안의 동굴·지하실·건물 안·위층. 엔진은 칸 하나에 높이 하나 그대로이고, 층은 같은 격자 안에
##   따로 떼어 둔 칸 구역이다(맵 데이터 "floors": [{"id", "rect": [x, y, w, h], "kind": "cave"|"cellar"|"interior"|"upper",
##   "name": {ko, en}, "dark"}]). 구역 사이를 벽으로 두르면 시야·거리·길찾기가 저절로 끊긴다 — 판정 코드는 층을 모른다.
## 연결(links): [{"a": [x, y], "b": [x, y], "kind": "stairs"|"ladder"|"cave"|"hatch", "levels": 오르내리는 높이 단계, "name"}].
##   MapLoader가 양 끝 칸에 막지 않는 물체 "stair": {"to", "kind", "cost", "name"}를 놓는다.
##   끝 칸에 서거나 옆 칸에서 쓰면 반대쪽 끝(사람이 있으면 가까운 빈칸)으로 옮겨 간다 — 문·레버처럼 행동은 쓰지 않는다.
## 이동 비용(3단계 '오르기 지점' 규칙을 그대로 넓힘): 계단·입구·뚜껑문 1칸, 사다리 1칸 + 오르는 높이 단계(levels)마다 1칸.
##   전투 중엔 이동력에서 빼고, 떠나는 칸에서 기회 공격 창이 열린다(이탈하면 없음). 자유 탐험은 비용 없음.
## 빗장(bar, 2026-12-24): 한쪽 끝에서만 풀 수 있는 지름길(승강기·밧줄·빗장문) — 푼 뒤에는 flag로 기억해 양쪽에서 쓴다. AI는 풀지 못한다.
## 길찾기는 연결을 지나지 않는다(층마다 길을 찾고, 층을 바꾸는 건 연결을 쓸 때만). AI도 연결을 써서 쫓아온다(chase, 2026-12-22 —
##   사용자 결정: 플레이어와 같은 이동 비용. 전에는 위층으로 피하면 아무도 못 쫓아왔다).
## 건물 위층(house_plans.gd): 층에 "over" {house, storey, dx, dy}가 있으면 본 지역의 그 집 바로 위 — 화면이 제자리에 겹쳐 그린다.

const ADJACENT := 1
## 끝마다 기본 그림(키트 id.변형 — a = 위·바깥 쪽, b = 아래·안쪽). 동굴 입구는 지형(절벽 구멍)이 그림이라 바깥 끝은 비운다.
const DEFAULT_ART := {"stairs": ["stairs_down.stone", "stairs_up.stone"], "ladder": ["ladder.hatch", "ladder.wall"],
	"lift": ["winch.idle", "winch.idle"], "rope": ["ladder.hatch", "ladder.wall"],
	"hatch": ["manhole.open", "ladder.wall"], "cave": ["", "stairs_up.worn"]}


static func is_stair(obj: Dictionary) -> bool:
	return obj.has("stair")


## 맵 연결 하나 → 양 끝 물체 [[칸, 물체], [칸, 물체]]
static func link_objects(link: Dictionary) -> Array:
	var a := Vector2i(int(link["a"][0]), int(link["a"][1]))
	var b := Vector2i(int(link["b"][0]), int(link["b"][1]))
	var kind := str(link.get("kind", "stairs"))
	var cost := cost_of_link(link)
	var nm: Dictionary = link.get("name", {})
	var out: Array = []
	for pair: Array in [[a, b, "a"], [b, a, "b"]]:
		var st := {"to": [pair[1].x, pair[1].y], "kind": kind, "cost": cost, "end": pair[2]}
		if pair[2] == "b" and link.has("name_b"):
			st["name"] = (link["name_b"] as Dictionary).duplicate()  # 끝마다 다른 이름(위층으로 · 아래층으로)
		elif not nm.is_empty():
			st["name"] = nm.duplicate()
		if link.has("bar"):
			st["bar"] = (link["bar"] as Dictionary).duplicate(true)
		var obj := {"id": "stair_" + kind, "stair": st, "blocks_movement": false}
		var art: Variant = link.get("art_" + pair[2], (DEFAULT_ART.get(kind, ["", ""]) as Array)[0 if pair[2] == "a" else 1])
		if str(art) != "":
			obj["art"] = art
		out.append([pair[0], obj])
	return out


## 연결을 쓰는 이동 비용(칸): 사다리는 오르기 지점 규칙(높이 1단계마다 1칸 더), 나머지는 1칸.
static func cost_of_link(link: Dictionary) -> int:
	if link.has("cost"):
		return int(link["cost"])
	if str(link.get("kind", "stairs")) == "ladder":
		return 1 + maxi(0, int(link.get("levels", 2)))
	return 1


## 맵 데이터 연결 → 칸 → 반대쪽 끝(맵 점검·시험용)
static func link_map(map: Dictionary) -> Dictionary:
	var out := {}
	for l: Dictionary in map.get("links", []):
		var a := Vector2i(int(l["a"][0]), int(l["a"][1]))
		var b := Vector2i(int(l["b"][0]), int(l["b"][1]))
		out[a] = b
		out[b] = a
	return out


## 칸이 속한 층(없으면 빈 사전 = 바깥 본 지역)
static func floor_of(world: Dictionary, cell: Vector2i) -> Dictionary:
	for f: Dictionary in world.get("floors", []):
		if rect_of(f).has_point(cell):
			return f
	return {}


static func rect_of(f: Dictionary) -> Rect2i:
	var r: Array = f.get("rect", [0, 0, 0, 0])
	return Rect2i(int(r[0]), int(r[1]), int(r[2]), int(r[3]))


## 칸이 보이는 구역(카메라·작은 지도가 머무는 곳): 층 안이면 그 층, 밖이면 world_rect(없으면 맵 전체)
static func view_rect(world: Dictionary, cell: Vector2i) -> Rect2i:
	var f := floor_of(world, cell)
	if not f.is_empty():
		return rect_of(f)
	var g: Node = world["grid"]
	var wr: Array = world.get("world_rect", [])
	if wr.size() == 4:
		return Rect2i(int(wr[0]), int(wr[1]), int(wr[2]), int(wr[3]))
	return Rect2i(Vector2i.ZERO, g.size)


## 연결 쓰기. by가 끝 칸이나 옆 칸에 있어야 한다. followers = 같이 옮길 생물(자유 탐험의 묶인 파티원).
## 결과 {"ok", "reason", "to": 도착 칸, "moved": [생물], "cost"}
static func use(world: Dictionary, cell: Vector2i, by: Node, followers: Array = []) -> Dictionary:
	var grid: Node = world["grid"]
	var obj: Dictionary = grid.object_at(cell)
	if not is_stair(obj):
		return {"ok": false, "reason": "오르내릴 곳이 아니다"}
	var from: Vector2i = grid.cell_of(by)
	if grid.distance(from, cell) > ADJACENT:
		return {"ok": false, "reason": "너무 멀다"}
	if grid.size_of(by) > 1:
		return {"ok": false, "reason": "몸이 커서 지나갈 수 없다"}
	var st: Dictionary = obj["stair"]
	var to := Vector2i(int(st["to"][0]), int(st["to"][1]))
	var cost := int(st.get("cost", 1))
	if barred(world, st):
		return {"ok": false, "reason": str(st["bar"]["text"].get("ko", "저쪽에서 잠겨 있다")), "narrate": st["bar"]["text"]}
	var tm: Variant = world.get("turns")
	var fight: bool = tm != null and tm.in_combat
	if fight:
		if by.has_flag("no_climb") and str(st.get("kind", "")) == "ladder":
			return {"ok": false, "reason": "짐이 무거워 사다리를 오를 수 없다"}
		if int(by.turn.get("movement", 0)) < cost:
			return {"ok": false, "reason": "이동력이 모자란다(%d칸 필요)" % cost}
	var dest := free_near(grid, to, [])
	if dest.x < 0:
		return {"ok": false, "reason": "건너편이 막혔다"}
	if fight:
		if not by.turn.get("disengaged", false):
			load("res://scripts/rules/combat_extra.gd")._opportunity_attacks(world, by, from, dest)
		if by.dead or by.is_down():
			return {"ok": true, "to": from, "moved": [], "cost": 0, "stopped": "쓰러짐"}
		by.turn["movement"] = int(by.turn["movement"]) - cost
		by.turn["moved"] = true
	grid.move_creature(by, dest)
	var moved: Array = [by]
	var taken: Array = [dest]
	if not fight:
		for f: Node in followers:
			if f == by or f.dead or grid.size_of(f) > 1 or not f in grid.creatures():
				continue
			var fc := free_near(grid, dest, taken)
			if fc.x < 0:
				continue
			grid.move_creature(f, fc)
			taken.append(fc)
			moved.append(f)
	if st.has("bar") and by.team == "party" and not (world.get("flags", {}) as Dictionary).has(str(st["bar"]["flag"])):
		if not world.has("flags"):
			world["flags"] = {}
		world["flags"][str(st["bar"]["flag"])] = true  # 빗장을 풀었다 — 이제 양쪽에서 쓴다
		var opened: Dictionary = st["bar"].get("open", {"ko": "지름길이 열렸다.", "en": "The shortcut is open."})
		Dice.log_text(str(opened.get("ko", "")))
		EventBus.on_narrate.emit(opened, {})
	var nm: Dictionary = st.get("name", {})
	var who := str(by.display_name.get("ko", "")) if str(by.display_name.get("ko", "")) != "" else str(by.name)
	Dice.log_text("%s: %s" % [who, str(nm.get("ko", "다른 층으로 옮겨 갔다"))])
	return {"ok": true, "to": dest, "moved": moved, "cost": cost if fight else 0}


## 빗장 걸린 쪽인가(한쪽에서만 여는 지름길 — 2026-12-24). 반대쪽에서 한 번 쓰면 열린다
static func barred(world: Dictionary, st: Dictionary) -> bool:
	var b: Dictionary = st.get("bar", {})
	return not b.is_empty() and str(b["end"]) == str(st.get("end", "")) and not (world.get("flags", {}) as Dictionary).has(str(b["flag"]))


## AI: 다른 층의 target을 쫓는다 — 닿을 수 있는 연결 가운데 target 곁까지 이어지는 첫 연결로 걸어가고, 이동력이 남으면 건넌다.
## reach = c가 걸어서 닿는 칸(grid.reachable_from). 돌려줌: 움직였으면 true.
static func chase(world: Dictionary, c: Node, target: Node, reach: Dictionary, walk: Callable) -> bool:
	var grid: Node = world["grid"]
	if grid.size_of(c) > 1 or not world.get("floors", []) is Array or (world.get("floors", []) as Array).is_empty():
		return false
	var goal: Vector2i = grid.cell_of(target)
	if _beside(grid, reach, goal):
		return false  # 같은 층(곁이 꽉 찼을 뿐)
	var end := _route(grid, reach, goal)
	if end.x < 0:
		return false
	var moved := false
	if grid.distance(grid.cell_of(c), end) > ADJACENT:
		moved = walk.call(end)
	if c.dead or c.is_down() or grid.distance(grid.cell_of(c), end) > ADJACENT:
		return moved
	return use(world, end, c).get("ok", false) or moved


## 첫 연결 칸 찾기: 연결을 하나씩 건너며 닿는 칸을 넓혀 goal 곁(1칸)이 나오면 처음 쓴 연결의 칸, 없으면 (−1, −1)
static func _route(grid: Node, reach: Dictionary, goal: Vector2i) -> Vector2i:
	var ends: Array[Vector2i] = []
	for cell: Vector2i in grid.objects:
		if is_stair(grid.objects[cell]):
			ends.append(cell)
	ends.sort()  # 늘 같은 순서
	var queue: Array = [[reach, Vector2i(-1, -1)]]
	var used := {}
	while not queue.is_empty():
		var cur: Array = queue.pop_front()
		for e: Vector2i in ends:
			if used.has(e) or not _beside(grid, cur[0], e) or (grid.objects[e]["stair"] as Dictionary).has("bar"):
				continue  # 빗장 있는 지름길은 쫓아오는 길로 쓰지 않는다
			used[e] = true
			var st: Dictionary = grid.objects[e]["stair"]
			var to := Vector2i(int(st["to"][0]), int(st["to"][1]))
			used[to] = true
			var first: Vector2i = e if (cur[1] as Vector2i).x < 0 else cur[1]
			var region := _flood(grid, to)
			if _beside(grid, region, goal):
				return first
			queue.append([region, first])
	return Vector2i(-1, -1)


static func _beside(grid: Node, cells: Dictionary, e: Vector2i) -> bool:
	if cells.has(e):
		return true
	return grid.DIRS_8.any(func(d: Vector2i) -> bool: return cells.has(e + d))


static func _flood(grid: Node, at: Vector2i) -> Dictionary:
	var seen := {at: true}
	var queue: Array[Vector2i] = [at]
	var head := 0
	while head < queue.size():
		var c: Vector2i = queue[head]
		head += 1
		for d: Vector2i in grid.DIRS_8:
			if not seen.has(c + d) and grid.can_step(c, c + d):
				seen[c + d] = true
				queue.append(c + d)
	return seen


## at에서 걸어서 닿는 가장 가까운 빈칸(같은 층 — can_step으로 넓힌다). at 자신이 비었으면 at.
static func free_near(grid: Node, at: Vector2i, taken: Array) -> Vector2i:
	if not grid.in_bounds(at):
		return Vector2i(-1, -1)
	var seen := {at: true}
	var queue: Array[Vector2i] = [at]
	var head := 0
	while head < queue.size() and head < 200:
		var c: Vector2i = queue[head]
		head += 1
		if not grid.blocks_movement(c) and grid.creature_at(c) == null and not c in taken:
			return c
		for d: Vector2i in grid.DIRS_8:
			var n: Vector2i = c + d
			if not seen.has(n) and grid.can_step(c, n):
				seen[n] = true
				queue.append(n)
	return Vector2i(-1, -1)
