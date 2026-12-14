extends RefCounted
## 문(2026-12-14 사용자 결정 — BG3식, 룰북 5단계 결정 기록 'docs/rules/changes/5_exploration.md'):
##   문 = 물체(GridWorld.objects) + "door": {"open": bool, "art_closed", "art_open", "art_locked"}. 잠금은 물체 "lock"(자물쇠 규칙 그대로 — Interact.open_lock).
##   닫힌 문은 시야를 막는다(칸 플래그 blocks_sight). 잠긴 문만 이동을 막는다 — 잠기지 않은 닫힌 문은 길찾기가 지나가고,
##   생물이 그 칸에 들어서면 저절로 열린다(BG3: 문 너머를 찍으면 열고 지나감, 적도 문을 연다 — GridWorld.move_creature가 on_enter를 부른다).
##   여닫기는 옆 칸에서, 전투 중에도 행동 없이(상자와 같은 결정 2026-12-06). 부수기는 물체 AC·HP(4단계 — 부서지면 시야 막힘도 풀림, SurfaceSystem.break_object).
##   칸 데이터는 GridWorld set_flag·place_object로만 바꾼다.

const ADJACENT := 1


static func is_door(obj: Dictionary) -> bool:
	return obj.has("door")


static func is_open(obj: Dictionary) -> bool:
	return bool(obj.get("door", {}).get("open", false))


static func is_locked(obj: Dictionary) -> bool:
	return bool(obj.get("lock", {}).get("locked", false))


## 문 상태를 칸에 맞춘다: 그림·이동 막힘·시야 막힘. 맵을 읽을 때·상태를 바꿀 때 부른다.
static func sync(grid: Node, c: Vector2i) -> void:
	var obj: Dictionary = grid.object_at(c).duplicate(true)
	if not is_door(obj):
		return
	var locked := is_locked(obj)
	if locked:
		obj["door"]["open"] = false
	var open := is_open(obj)
	obj["blocks_movement"] = locked and not open
	var d: Dictionary = obj["door"]
	if open:
		obj["art"] = str(d.get("art_open", obj.get("art", "")))
	elif locked:
		obj["art"] = str(d.get("art_locked", d.get("art_closed", obj.get("art", ""))))
	else:
		obj["art"] = str(d.get("art_closed", obj.get("art", "")))
	grid.place_object(c, obj)
	if grid.has_flag(c, "blocks_sight") == open:
		grid.set_flag(c, "blocks_sight", not open)


## 맵 전체의 문을 맞춘다(MapLoader가 물체를 놓은 뒤).
static func sync_all(grid: Node) -> void:
	for c: Vector2i in grid.objects.keys():
		if is_door(grid.objects[c]):
			sync(grid, c)


## 열기·닫기. by가 있으면 옆 칸이어야 한다. 결과 {"ok", "reason", "open"}.
static func set_open(grid: Node, c: Vector2i, open: bool, by: Node = null) -> Dictionary:
	var obj: Dictionary = grid.object_at(c)
	if not is_door(obj):
		return {"ok": false, "reason": "문이 아니다"}
	if by != null and grid.distance(grid.cell_of(by), c) > ADJACENT:
		return {"ok": false, "reason": "너무 멀다"}
	if open and is_locked(obj):
		return {"ok": false, "reason": "잠겨 있다"}
	if not open and grid.creature_at(c, true) != null:
		return {"ok": false, "reason": "문간에 무언가 있다"}
	if is_open(obj) == open:
		return {"ok": true, "open": open}
	var o2 := obj.duplicate(true)
	o2["door"]["open"] = open
	grid.place_object(c, o2)
	sync(grid, c)
	Dice.log_text("문을 %s" % ("열었다" if open else "닫았다"))
	return {"ok": true, "open": open}


static func toggle(grid: Node, c: Vector2i, by: Node = null) -> Dictionary:
	return set_open(grid, c, not is_open(grid.object_at(c)), by)


## 생물이 칸에 들어섰다(GridWorld.move_creature): 잠기지 않은 닫힌 문이면 연다.
static func on_enter(grid: Node, c: Vector2i) -> void:
	var obj: Dictionary = grid.object_at(c)
	if is_door(obj) and not is_open(obj) and not is_locked(obj):
		var o2 := obj.duplicate(true)
		o2["door"]["open"] = true
		grid.place_object(c, o2)
		sync(grid, c)


## 문이 부서졌다(SurfaceSystem.break_object): 시야 막힘을 푼다.
static func on_broken(grid: Node, c: Vector2i, obj: Dictionary) -> void:
	if is_door(obj) and grid.has_flag(c, "blocks_sight"):
		grid.set_flag(c, "blocks_sight", false)
