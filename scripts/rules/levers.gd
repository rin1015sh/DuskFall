extends RefCounted
## 레버(2026-12-14 사용자 결정 — BG3식, 결정 기록 'docs/rules/changes/5_exploration.md'):
##   레버 = 물체(GridWorld.objects) + "lever": {"on": bool, "art_off", "art_on", "links": [...]}.
##   당기기는 옆 칸에서, 전투 중에도 행동 없이(문·상자와 같음). 원거리 공격으로는 당길 수 없다 — 당기기는 이 함수로만.
##   당길 때마다 on이 뒤집히고 links를 차례로 적용한다(문·함정·플래그 — devices.gd apply_links, 압력판과 같음). 두 번 당기면 원래대로.

const Devices := preload("res://scripts/rules/devices.gd")
const ADJACENT := 1


static func is_lever(obj: Dictionary) -> bool:
	return obj.has("lever")


static func is_on(obj: Dictionary) -> bool:
	return bool(obj.get("lever", {}).get("on", false))


## 그림을 상태에 맞춘다(MapLoader가 물체를 놓은 뒤·당긴 뒤).
static func sync(grid: Node, c: Vector2i) -> void:
	var obj: Dictionary = grid.object_at(c)
	if not is_lever(obj):
		return
	var d: Dictionary = obj["lever"]
	var art := str(d.get("art_on", "lever.right") if is_on(obj) else d.get("art_off", "lever.left"))
	if str(obj.get("art", "")) != art:
		var o2 := obj.duplicate(true)
		o2["art"] = art
		grid.place_object(c, o2)


static func sync_all(grid: Node) -> void:
	for c: Vector2i in grid.objects.keys():
		if is_lever(grid.objects[c]):
			sync(grid, c)


## 당기기. by가 있으면 옆 칸이어야 한다. 결과 {"ok", "reason", "on", "notes": [연결마다 결과 글]}.
static func pull(world: Dictionary, c: Vector2i, by: Node = null) -> Dictionary:
	var grid: Node = world["grid"]
	var obj: Dictionary = grid.object_at(c)
	if not is_lever(obj):
		return {"ok": false, "reason": "레버가 아니다"}
	if by != null and grid.distance(grid.cell_of(by), c) > ADJACENT:
		return {"ok": false, "reason": "너무 멀다"}
	var o2 := obj.duplicate(true)
	var on := not is_on(obj)
	o2["lever"]["on"] = on
	grid.place_object(c, o2)
	sync(grid, c)
	var notes := Devices.apply_links(world, o2["lever"].get("links", []), on, "lever:%d,%d" % [c.x, c.y])
	Dice.log_text("레버를 당겼다%s" % ("" if notes.is_empty() else " — " + ", ".join(notes)))
	return {"ok": true, "on": on, "notes": notes}
