extends RefCounted
## 맵 점검(데이터 검증 도구·테스트): 시작 자리에서 걸어서 닿는 칸을 넓혀 가며, 닿지 않는 생물 자리·맵 이동 칸·전투 구역과
## 외톨이 바닥 칸을 찾는다. 걸음 = GridWorld.can_step(1단계 오르내림, 오르기 지점) + 2단계 이상 뛰어내리기(돌아오지 못해도 닿기는 한다).
## 점프로만 닿는 곳은 닿지 않는 것으로 친다(대체 경로 점검 — 룰북 2단계: 판정에 실패해도 진행이 막히지 않게).


## 결과: {"reached": {칸: true}, "unreached": [[이름, 칸]...], "isolated": 닿지 않는 바닥 칸 수, "big_blocked": [[이름, 칸]...](2×2 생물이 못 가는 목표)}
static func run(grid: Node, map: Dictionary) -> Dictionary:
	var starts: Array[Vector2i] = []
	var targets: Array = []
	for s: Dictionary in map.get("spawns", []):
		var c := Vector2i(int(s["cell"][0]), int(s["cell"][1]))
		targets.append(["spawn " + String(s.get("id", "")), c])
		if not s.has("monster") and not s.has("companion") and not s.has("dialogue"):
			starts.append(c)
	if starts.is_empty() and not map.get("spawns", []).is_empty():
		var s0: Array = map["spawns"][0]["cell"]
		starts.append(Vector2i(int(s0[0]), int(s0[1])))
	for tr: Dictionary in map.get("transitions", []):
		if tr.has("cell"):
			targets.append(["transition " + String(tr.get("to", tr.get("map", ""))), Vector2i(int(tr["cell"][0]), int(tr["cell"][1]))])
	for l: Dictionary in map.get("links", []):
		for k: String in ["a", "b"]:
			targets.append(["link %s %s" % [str(l.get("kind", "")), k], Vector2i(int(l[k][0]), int(l[k][1]))])  # 층 연결 끝(floor_links.gd)
	for wp: Dictionary in map.get("waypoints", []):
		targets.append(["waypoint " + String(wp["id"]), Vector2i(int(wp["cell"][0]), int(wp["cell"][1]))])
	var zone_cells := {}
	for c: Vector2i in grid.all_cells():
		for z: String in grid.zones(c):
			if not zone_cells.has(z):
				zone_cells[z] = []
			zone_cells[z].append(c)
	var links: Dictionary = load("res://scripts/rules/floor_links.gd").link_map(map)
	var reached := flood(grid, starts, 1, links)
	var big := flood(grid, starts, 2, links)  # 큰 생물은 연결을 못 쓰지만, 층 안 구역의 길 폭을 재려고 건넌 것으로 친다
	var out := {"reached": reached, "unreached": [], "isolated": 0, "big_blocked": []}
	for t: Array in targets:
		if not reached.has(t[1]) and (not grid.blocks_movement(t[1]) or str(t[0]).begins_with("waypoint") or str(t[0]).begins_with("link")):  # 길잡이 지점·층 연결 끝은 서 있을 칸이어야
			out["unreached"].append(t)
	for z: String in zone_cells:
		var any := false
		for c: Vector2i in zone_cells[z]:
			if reached.has(c):
				any = true
				break
		if not any:
			out["unreached"].append(["zone " + z, zone_cells[z][0]])
		var any_big := false
		for c: Vector2i in zone_cells[z]:
			if big.has(c):
				any_big = true
				break
		if not any_big:
			out["big_blocked"].append(["zone " + z, zone_cells[z][0]])
	for c: Vector2i in grid.all_cells():
		if not grid.blocks_movement(c) and not reached.has(c):
			out["isolated"] += 1
	return out


## 칸 넓히기: sz×sz 생물(왼위 칸 기준)이 걸어서·뛰어내려 닿는 칸. links(칸 → 반대쪽 끝)를 주면 층 연결도 건넌다.
static func flood(grid: Node, starts: Array[Vector2i], sz: int, links: Dictionary = {}) -> Dictionary:
	var seen := {}
	var queue: Array[Vector2i] = []
	for s in starts:
		if grid.in_bounds(s):
			seen[s] = true
			queue.append(s)
	var head := 0
	while head < queue.size():
		var cur: Vector2i = queue[head]
		head += 1
		for d: Vector2i in grid.DIRS_8:
			var nxt: Vector2i = cur + d
			if seen.has(nxt) or not _step(grid, cur, nxt, sz):
				continue
			seen[nxt] = true
			queue.append(nxt)
		if links.has(cur) and not seen.has(links[cur]):
			seen[links[cur]] = true
			queue.append(links[cur])
	if sz > 1:
		# 2×2: 왼위 칸이 닿으면 덮는 칸 모두 닿는 것으로
		for c: Vector2i in seen.keys():
			for f: Vector2i in grid.footprint(c, sz):
				seen[f] = true
	return seen


static func _step(grid: Node, from: Vector2i, to: Vector2i, sz: int) -> bool:
	var d := to - from
	for c: Vector2i in grid.footprint(from, sz):
		var n: Vector2i = c + d
		if grid.can_step(c, n):
			continue
		# 뛰어내리기: 막히지 않고, 대각선 모서리도 열렸고, 2단계 이상 낮다
		if grid.blocks_movement(n) or grid.height(n) - grid.height(c) > -2:
			return false
		if d.x != 0 and d.y != 0 and (grid._corner_blocks(c + Vector2i(d.x, 0)) or grid._corner_blocks(c + Vector2i(0, d.y))):
			return false
	return true
