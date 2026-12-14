extends RefCounted
## 레버(2026-12-14 사용자 결정 — BG3식, 결정 기록 'docs/rules/changes/5_exploration.md'):
##   레버 = 물체(GridWorld.objects) + "lever": {"on": bool, "art_off", "art_on", "links": [...]}.
##   당기기는 옆 칸에서, 전투 중에도 행동 없이(문·상자와 같음). 원거리 공격으로는 당길 수 없다 — 당기기는 이 함수로만.
##   당길 때마다 on이 뒤집히고 links를 차례로 적용한다:
##     {"door": [x, y], "do": "toggle"|"open"|"close"} — 문 여닫기(레버로 여는 문은 잠금도 풀린다 — 잠긴 쇠살문을 레버로 올리는 BG3식)
##     {"trap": "<함정 id>", "do": "toggle"|"disarm"|"arm"} — 함정 장전·해제(world["traps"])
##     {"flag": "<이름>"} — 세계 플래그(world["flags"] — 켜면 true, 끄면 지움. 대화·퀘스트 조건이 읽는다)
##   "do" 생략 = toggle. toggle은 레버 상태를 따른다(켜짐 = 열림·해제·true) — 두 번 당기면 원래대로.

const Doors := preload("res://scripts/rules/doors.gd")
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
	var notes: Array[String] = []
	for link: Dictionary in o2["lever"].get("links", []):
		var n := _apply(world, link, on)
		if n != "":
			notes.append(n)
	Dice.log_text("레버를 당겼다%s" % ("" if notes.is_empty() else " — " + ", ".join(notes)))
	return {"ok": true, "on": on, "notes": notes}


static func _apply(world: Dictionary, link: Dictionary, on: bool) -> String:
	var mode := str(link.get("do", "toggle"))
	if link.has("door"):
		var grid: Node = world["grid"]
		var dc := Vector2i(int(link["door"][0]), int(link["door"][1]))
		var obj: Dictionary = grid.object_at(dc)
		if not Doors.is_door(obj):
			return ""
		var want: bool = on if mode == "toggle" else mode == "open"
		if want and Doors.is_locked(obj):
			var o2 := obj.duplicate(true)
			o2["lock"]["locked"] = false
			grid.place_object(dc, o2)
		var r := Doors.set_open(grid, dc, want)
		return ("문이 열렸다" if want else "문이 닫혔다") if r.get("ok", false) else str(r.get("reason", ""))
	if link.has("trap"):
		for t: Dictionary in world.get("traps", []):
			if str(t.get("id", "")) != str(link["trap"]) or t.get("state", "armed") == "spent":
				continue
			var disarm: bool = on if mode == "toggle" else mode == "disarm"
			t["state"] = "disarmed" if disarm else "armed"
			return "함정이 멈췄다" if disarm else "함정이 다시 움직인다"
		return ""
	if link.has("flag"):
		if not world.has("flags"):
			world["flags"] = {}
		var f := str(link["flag"])
		var set_on: bool = on if mode == "toggle" else mode != "off"
		if set_on:
			world["flags"][f] = true
		else:
			world["flags"].erase(f)
	return ""
