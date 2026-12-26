extends RefCounted
## 레버(2026-12-14 사용자 결정 — BG3식, 결정 기록 'docs/rules/changes/5_exploration.md'):
##   레버 = 물체(GridWorld.objects) + "lever": {"on": bool, "art_off", "art_on", "links": [...]}.
##   당기기는 옆 칸에서, 전투 중에도 행동 없이(문·상자와 같음). 원거리 공격으로는 당길 수 없다 — 당기기는 이 함수로만.
##   당길 때마다 on이 뒤집히고 links를 차례로 적용한다(문·함정·플래그 — devices.gd apply_links, 압력판과 같음). 두 번 당기면 원래대로.
##   판정 장치(2026-12-23 — 꺼진 가로등): "check": {"ability","skill","dc"} — 성공해야 켜진다. 전투 중에는 시도마다 행동 1회(실패해도 쓴다), 다시 할 수 있다.
##     "requires": [...] — 대화 선택지와 같은 문법. 안 맞으면 시도할 수 없다(틀린 주문 고치기 — 기억을 찾은 이세른이 있을 때만, 2026-12-24)
##     "why": {ko, en} — requires가 안 맞을 때 보여 줄 까닭(없으면 "지금은 어떻게 하는지 모른다")
##     "once": true — 한 번 켜지면 끝. "verb": {ko,en} — 화면 글("가로등 켜기"). 화면은 needs_check면 굴림 창 뒤 attempt를 부른다.

const Devices := preload("res://scripts/rules/devices.gd")
const ADJACENT := 1


static func is_lever(obj: Dictionary) -> bool:
	return obj.has("lever")


static func is_on(obj: Dictionary) -> bool:
	return bool(obj.get("lever", {}).get("on", false))


## 이미 켜져서 더 쓸 수 없는 장치(once)
static func is_spent(obj: Dictionary) -> bool:
	return is_on(obj) and bool(obj.get("lever", {}).get("once", false))


static func needs_check(obj: Dictionary) -> bool:
	return obj.get("lever", {}).has("check") and not is_on(obj)


## 판정 장치를 지금 시도할 수 있는가. 빈 글 = 된다. (전투 중이면 행동이 남아 있어야 한다)
static func why_not(world: Dictionary, c: Vector2i, by: Node) -> String:
	var obj: Dictionary = world["grid"].object_at(c)
	if not is_lever(obj):
		return "레버가 아니다"
	if is_spent(obj):
		return "이미 켜져 있다"
	if not load("res://scripts/rules/dialogue.gd").requires_met(world, obj["lever"].get("requires", [])):
		return str(obj["lever"].get("why", {}).get("ko", "지금은 어떻게 하는지 모른다"))
	if world["grid"].distance(world["grid"].cell_of(by), c) > ADJACENT:
		return "너무 멀다"
	if by.is_incapacitated():
		return "행동할 수 없다"
	if needs_check(obj) and _fighting(world) and int(by.turn.get("action", 0)) <= 0:
		return "행동이 없다"
	return ""


static func _fighting(world: Dictionary) -> bool:
	return world.get("turns") != null and world["turns"].in_combat


## 판정하고 켠다. opts.result가 있으면 굴림 창에서 이미 굴린 결과. 결과 {"ok", "reason", "success", "result", "on", "notes"}.
static func attempt(world: Dictionary, c: Vector2i, by: Node, opts: Dictionary = {}) -> Dictionary:
	var why := why_not(world, c, by)
	if why != "":
		return {"ok": false, "reason": why}
	var ck: Dictionary = world["grid"].object_at(c)["lever"]["check"]
	if _fighting(world):
		by.turn["action"] = int(by.turn.get("action", 0)) - 1
	var r: Dictionary = load("res://scripts/rules/interact.gd").visible_check(world, by, str(ck["ability"]), str(ck["skill"]), int(ck["dc"]),
		load("res://scripts/rules/check_help.gd").of(world, ck, by).merged(opts, true))
	if not r["success"]:
		return {"ok": true, "success": false, "result": r, "notes": []}
	var out := pull(world, c, by)
	out.merge({"success": true, "result": r})
	return out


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
	if is_spent(obj):
		return {"ok": false, "reason": "이미 켜져 있다"}
	var o2 := obj.duplicate(true)
	var on := not is_on(obj)
	o2["lever"]["on"] = on
	grid.place_object(c, o2)
	sync(grid, c)
	var notes := Devices.apply_links(world, o2["lever"].get("links", []), on, "lever:%d,%d" % [c.x, c.y], c)
	Dice.log_text("레버를 당겼다%s" % ("" if notes.is_empty() else " — " + ", ".join(notes)))
	return {"ok": true, "on": on, "notes": notes}
