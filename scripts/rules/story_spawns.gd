extends RefCounted
## 플래그로 나타나고 사라지는 인물(2026-12-16 — 스토리보드 엔진 요구 H5).
##   맵 스폰의 `when`: 대화 선택지 requires와 같은 문법(`x`·`!x`·`a|b`·`<이름>_in_party`). 맞으면 맵에 있고, 아니면 없다.
##   맵을 지을 때(WorldBuilder — opts.story의 플래그로) 한 번, 그 뒤 세계 플래그가 바뀔 때마다(Quests.apply_flags) 다시 맞춘다.
##   조건부 스폰은 늘 world["held_spawns"] {spawn id: {"c", "cell", "when"}}에 있다(맵 밖에 있어도 노드는 산다 — 치울 때 같이 치운다).
##   스폰의 `posts` [{cell, when, facing, dialogue}]: 영입 전 동료가 볼일을 따라 옮겨 다니는 자리(2026-12-26). 조건이 맞는 마지막 것이 지금 자리.
##     보는 앞에서 사라지지 않게, 파티가 지금 자리와 다음 자리에서 모두 멀 때(POST_FAR) 옮긴다.
##   영입한 동료(파티·캠프)는 건드리지 않는다. 전투 중에는 바꾸지 않는다(끝난 뒤 다음 플래그 변화나 맵 진입 때).

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const POST_FAR := 8  # 칸


## 맵을 지을 때 쓸 이야기 상태(플래그·대화 태그·파티·떠난 인물) — travel·불러오기가 만든다.
static func story_of(flags: Dictionary, tags: Dictionary, party: Array, gone: Dictionary = {}) -> Dictionary:
	return {"flags": flags, "dialogue_tags": tags, "party": party, "gone": gone}


## 다시 짓지 않을 인물로 적는다(world["gone"] — 맵을 옮겨도·저장해도 남는다).
##   맵 하나의 인물(물러난 적)은 "<맵>:<스폰 id>", 어느 맵에서든 안 나올 인물(떠난 동료)은 스폰 id만.
static func mark_gone(world: Dictionary, c: Node, any_map: bool) -> void:
	if not world.has("gone"):
		world["gone"] = {}
	world["gone"][str(c.name) if any_map else "%s:%s" % [str(world.get("map_id", "")), str(c.name)]] = true


static func is_gone(story: Dictionary, map_id: String, sid: String) -> bool:
	var g: Dictionary = story.get("gone", {})
	return g.has(sid) or g.has("%s:%s" % [map_id, sid])


## 스폰의 등장 조건. 이야기 이름(story_id)이 있는 사람은 죽었으면(dead_<id>) 다른 자리·다른 맵에서도 다시 나오지 않는다
## (2026-12-25, 기획서 A10 — 할다·핌·보르스 등이 죽인 뒤 다음 자리에 멀쩡히 서 있었다). 맵 데이터에 !dead_를 일일이 적지 않아도 된다.
static func when_of(story: Dictionary, info: Dictionary) -> Array:
	var when: Array = (info.get("when", []) as Array).duplicate()
	if info.has("story_id"):
		var alive := "!dead_" + str(info["story_id"])
		if not when.any(func(t: String) -> bool: return alive in t.split("|")) and (not when.is_empty() or story.get("flags", {}).has(alive.substr(1))):
			when.append(alive)
	return when


static func wanted(world: Dictionary, when: Array) -> bool:
	return Dialogue.requires_met(world, when)


## 지금 있을 자리(posts 중 조건이 맞는 마지막 것, 없으면 {} = 스폰 칸).
static func post_of(world: Dictionary, posts: Array) -> Dictionary:
	var out := {}
	for p: Dictionary in posts:
		if wanted(world, p["when"]):
			out = p
	return out


## 자리에 맞는 방향·대화를 입힌다. 결과: 그 자리 칸.
static func dress(c: Node, info: Dictionary, post: Dictionary, base: Vector2i) -> Vector2i:
	c.set_meta("dialogue", str(post.get("dialogue", info.get("dialogue", ""))))
	if post.is_empty():
		return base
	if post.has("facing"):
		c.facing = Vector2i(int(post["facing"][0]), int(post["facing"][1]))
	return Vector2i(int(post["cell"][0]), int(post["cell"][1]))


## 볼일을 보러 옮겨 간다(플래그 변화·파티가 걸을 때마다). 결과: 옮긴 수.
static func walk_posts(world: Dictionary) -> int:
	if world.get("grid") == null or (world.get("turns") != null and world["turns"].in_combat):
		return 0
	var grid: Node = world["grid"]
	var n := 0
	for e: Dictionary in world.get("held_spawns", {}).values():
		if not e.has("posts"):
			continue
		var c: Node = e["c"]
		if not is_instance_valid(c) or c.dead or c.team != "neutral" or not grid.has_creature(c) or c in world.get("party", []) or c in world.get("roster", []):
			continue
		var post := post_of(world, e["posts"])
		var to: Vector2i = e["base"] if post.is_empty() else Vector2i(int(post["cell"][0]), int(post["cell"][1]))
		if to == e["cell"]:
			continue
		if _party_near(world, grid.cell_of(c)) or _party_near(world, to):
			continue
		var cell := _free_near(grid, to)
		if cell.x < 0:
			continue
		e["cell"] = dress(c, e["info"], post, e["base"])
		grid.remove(c)
		grid.place(c, cell, int(c.get_meta("cells", 1)))
		n += 1
	return n


static func _party_near(world: Dictionary, at: Vector2i) -> bool:
	var grid: Node = world["grid"]
	return world.get("party", []).any(func(p: Node) -> bool:
		if not is_instance_valid(p) or not grid.has_creature(p):
			return false
		var d: Vector2i = grid.cell_of(p) - at
		return maxi(absi(d.x), absi(d.y)) < POST_FAR)


## 세계 플래그에 맞춰 조건부 인물을 놓거나 치운다. 결과: 바뀐 수.
static func sync(world: Dictionary) -> int:
	var held: Dictionary = world.get("held_spawns", {})
	if held.is_empty() or world.get("grid") == null:
		return 0
	if world.get("turns") != null and world["turns"].in_combat:
		return 0
	var grid: Node = world["grid"]
	var n := 0
	for sid: String in held:
		var e: Dictionary = held[sid]
		var c: Node = e["c"]
		if not is_instance_valid(c) or c.team == "party" or c in world.get("party", []) or c in world.get("roster", []) \
				or is_gone(world, str(world.get("map_id", "")), sid):
			continue
		var on: bool = grid.has_creature(c)
		var want := wanted(world, e["when"])
		if want and not on and not c.dead:
			var cell := _free_near(grid, e["cell"])
			if cell.x < 0:
				continue
			if c.has_cap("mirrored"):
				_mirror(world, c)
			grid.place(c, cell, int(c.get_meta("cells", 1)))
			n += 1
		elif not want and on and not c.dead:
			# 죽은 이는 치우지 않는다(when에 !dead_<id>가 있으면 죽는 순간 시체·전리품이 사라졌다 — 2026-12-24)
			grid.remove(c)
			n += 1
	return n + walk_posts(world)


## 거울 속의 나: 앞장선 사람의 모습과 이름으로 선다(trials.gd)
static func _mirror(world: Dictionary, c: Node) -> void:
	var ps: Array = world.get("party", []).filter(func(p: Node) -> bool: return is_instance_valid(p) and not p.dead)
	if not ps.is_empty():
		c.set_meta("look_of", ps[0])


## 불러오기·다시 온 맵: 저장에는 있는데 새로 지은 맵에는 없는 이를 제자리에 놓는다(2026-12-24).
##   ① when이 거짓이 된 뒤 남은 시체 ② 이 맵에 남은 동료(PartyLeave stay — gone이라 맵이 짓지 않는다). by_name에 넣어 준다.
static func restore_missing(world: Dictionary, saved: Dictionary, by_name: Dictionary) -> void:
	var grid: Node = world["grid"]
	for n: String in saved:
		var e: Dictionary = saved[n]
		if by_name.has(n) or not e.get("cell") is Array:
			continue
		var metas: Dictionary = e.get("metas", {})
		var c: Node = null
		if metas.get("stayed", false) and metas.get("spec") is Dictionary:
			c = load("res://scripts/rules/character_builder.gd").build(metas["spec"]).get("creature")
			if c == null:
				continue
			c.name = n
			if not world.has("departed"):
				world["departed"] = []
			world["departed"].append(c)  # 화면이 세계를 치울 때 같이 치운다
		elif e.get("dead", false) and world.get("held_spawns", {}).has(n) and not is_gone(world, str(world.get("map_id", "")), n):
			c = world["held_spawns"][n]["c"]
		if c != null:
			grid.place(c, Vector2i(int(e["cell"][0]), int(e["cell"][1])), int(c.get_meta("cells", 1)))
			by_name[n] = c


static func _free_near(grid: Node, at: Vector2i) -> Vector2i:
	for r in range(0, 6):
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				var c := at + Vector2i(dx, dy)
				if grid.in_bounds(c) and not grid.blocks_movement(c) and grid.creature_at(c) == null:
					return c
	return Vector2i(-1, -1)


## 조건부 인물 노드 전부(맵 밖 포함) — 화면이 세계를 치울 때.
static func nodes(world: Dictionary) -> Array:
	var out: Array = []
	for e: Dictionary in world.get("held_spawns", {}).values():
		if is_instance_valid(e["c"]):
			out.append(e["c"])
	return out


## 합류한 사람을 제자리에 다시 세운다(2026-12-28): 대화가 '<누구>_recruited' 깃발을 합류보다 먼저 켜면 when이 꺼져
## 파티에 들기도 전에 치워졌다 — 다음 맵으로 갈 때까지 보이지 않는 동료가 되었다.
static func stand_again(world: Dictionary, c: Node) -> void:
	var grid: Node = world.get("grid")
	if grid == null or grid.has_creature(c) or c.dead:
		return
	var at := Vector2i(-1, -1)
	for e: Dictionary in world.get("held_spawns", {}).values():
		if e["c"] == c:
			at = e["cell"]
	if at.x < 0:
		for p: Node in world.get("party", []):
			if p != c and grid.has_creature(p):
				at = grid.cell_of(p)
				break
	if at.x < 0:
		return
	var cell := _free_near(grid, at)
	if cell.x >= 0:
		grid.place(c, cell, int(c.get_meta("cells", 1)))
