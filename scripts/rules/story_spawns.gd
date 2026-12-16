extends RefCounted
## 플래그로 나타나고 사라지는 인물(2026-12-16 — 스토리보드 엔진 요구 H5).
##   맵 스폰의 `when`: 대화 선택지 requires와 같은 문법(`x`·`!x`·`a|b`·`<이름>_in_party`). 맞으면 맵에 있고, 아니면 없다.
##   맵을 지을 때(WorldBuilder — opts.story의 플래그로) 한 번, 그 뒤 세계 플래그가 바뀔 때마다(Quests.apply_flags) 다시 맞춘다.
##   조건부 스폰은 늘 world["held_spawns"] {spawn id: {"c", "cell", "when"}}에 있다(맵 밖에 있어도 노드는 산다 — 치울 때 같이 치운다).
##   영입한 동료(파티·캠프)는 건드리지 않는다. 전투 중에는 바꾸지 않는다(끝난 뒤 다음 플래그 변화나 맵 진입 때).

const Dialogue := preload("res://scripts/rules/dialogue.gd")


## 맵을 지을 때 쓸 이야기 상태(플래그·대화 태그·파티) — travel·불러오기가 만든다.
static func story_of(flags: Dictionary, tags: Dictionary, party: Array) -> Dictionary:
	return {"flags": flags, "dialogue_tags": tags, "party": party}


static func wanted(world: Dictionary, when: Array) -> bool:
	return Dialogue.requires_met(world, when)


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
		if not is_instance_valid(c) or c.team == "party" or c in world.get("party", []) or c in world.get("roster", []):
			continue
		var on: bool = grid.creatures().has(c)
		var want := wanted(world, e["when"])
		if want and not on:
			var cell := _free_near(grid, e["cell"])
			if cell.x < 0:
				continue
			grid.place(c, cell, int(c.get_meta("cells", 1)))
			n += 1
		elif not want and on:
			grid.remove(c)
			n += 1
	return n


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
