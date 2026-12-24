extends RefCounted
## 차례 맞추기(2026-12-24 월드 확장 — docs/content_expansion/DESIGN.md 6절). 장치 연결 {"sequence": id, "step": k, "of": n, "flag", "wrong": [연결…], "note"}:
##   같은 id를 단 장치를 1번부터 차례대로 누르면 flag가 켜진다. 틀리면 처음부터(누른 것이 1번이면 1번부터) — wrong 연결을 켜고, 같은 id의 레버를 모두 꺼진 자리로 되돌린다.
##   켜고 끄는 방향은 보지 않는다(누른 것만 센다). 다 맞춘 뒤에는 아무 일도 없다. 진행은 world["counters"]["seq_<id>"] {"at": k} — 맵 상태로 저장.

const NOTE_WRONG := {"ko": "차례가 틀렸다 — 처음부터", "en": "Wrong order — it starts over"}


static func press(world: Dictionary, link: Dictionary, src: String, at: Vector2i) -> String:
	if not world.has("counters"):
		world["counters"] = {}
	if not world.has("flags"):
		world["flags"] = {}
	var flag := str(link["flag"])
	if world["flags"].has(flag):
		return ""
	var key := "seq_" + str(link["sequence"])
	var got: Dictionary = world["counters"].get(key, {})
	world["counters"][key] = got
	var step := int(link["step"])
	var of := int(link["of"])
	if step == int(got.get("at", 0)) + 1:
		got["at"] = step
		if step >= of:
			world["flags"][flag] = true
			load("res://scripts/rules/quests.gd").apply_flags(world)
			return str(link.get("note", {}).get("ko", "차례가 맞았다"))
		return "%d/%d" % [step, of]
	got["at"] = 1 if step == 1 else 0
	_reset(world, str(link["sequence"]), at if step == 1 else Vector2i(-1, -1))
	load("res://scripts/rules/devices.gd").apply_links(world, link.get("wrong", []), true, src, at)
	return str(NOTE_WRONG["ko"])


## 같은 차례에 든 레버를 꺼진 자리로(지금 1번을 누른 것이면 그것만 켠 채)
static func _reset(world: Dictionary, id: String, keep: Vector2i) -> void:
	var grid: Node = world["grid"]
	var Levers: GDScript = load("res://scripts/rules/levers.gd")
	for c: Vector2i in grid.objects.keys():
		var obj: Dictionary = grid.objects[c]
		if not Levers.is_lever(obj) or not (obj["lever"].get("links", []) as Array).any(func(l: Dictionary) -> bool: return str(l.get("sequence", "")) == id):
			continue
		if bool(obj["lever"].get("on", false)) == (c == keep):
			continue
		var o2 := obj.duplicate(true)
		o2["lever"]["on"] = c == keep
		grid.place_object(c, o2)
		Levers.sync(grid, c)
