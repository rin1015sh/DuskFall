extends RefCounted
## 장치 공통(2026-12-14 — 레버·압력판·숨은 통로가 같이 쓴다. 결정 기록 'docs/rules/changes/5_exploration.md'):
##   apply_links: 장치가 켜지고 꺼질 때 연결(links)을 차례로 적용한다.
##     {"door": [x, y], "do": "toggle"|"open"|"close"} — 문 여닫기(장치로 여는 문은 잠금도 풀린다). 그 칸이 아직 못 찾은 숨은 통로면 드러낸 뒤 연다.
##     {"trap": "<함정 id>", "do": "toggle"|"disarm"|"arm"} — 함정 장전·해제(world["traps"])
##     {"flag": "<이름>", "do": "toggle"|"on"|"off"} — 세계 플래그(world["flags"] — 대화·퀘스트 조건이 읽는다)
##     {"count": "<세는 id>", "need": N, "flag": "<이름>"} — 같은 id를 단 장치가 켜진 수를 센다(world["counters"] — 맵 상태로 저장).
##       N개가 함께 켜지면 flag를 켠다(한 번 켜지면 남는다 — 거울 넷·가로등 일곱, 2026-12-16 M9). 장치 하나는 한 번만 센다(껐다 켜도).
##     {"sequence": id, "step": k, "of": n, "flag", "wrong": [연결…]} — 차례대로 눌러야 켜지는 깃발(sequences.gd, 2026-12-24)
##     {"surface"|"roll"|"collapse": …} — 쏟기·굴러가는 바위·무너지는 바닥(contraptions.gd, 켜질 때만)
##     {"vanish": "<몬스터 id>"} — 켜질 때, 장치에서 가장 가까운 그 종류의 적 하나가 사라진다(가로등 → 늘어진 그림자, 2026-12-23).
##       "note" {ko, en} = 알림 글(없으면 "빛에 사라졌다" — 종소리에 눕는 사제들). 물리친 것으로 친다(경험치 — retreat.gd와 같은 길). 장치마다 하나라 그 적보다 장치가 적으면 남은 적은 싸운다.
##     {"pacify": "<세력>", "if": "<플래그>"} — 켜질 때 그 플래그가 서 있으면 그 세력이 싸움을 멈춘다(중립·경험치 — 대화 pacify와 같음). 앞의 count가 켠 플래그를 본다
##       (등 일곱 → 점등인, 2026-12-24). "note"가 알림 글.
##     {"dim": "<스폰 id>", "action": "<행동 id>"} — 켜질 때 그 적의 행동 피해 가운데 마지막 줄의 주사위가 하나 준다(해시계 거울 → 해의 칼, 2026-12-24).
##       내성 행동(type save)이면 실패·성공 피해의 주사위가 하나씩 준다(하나는 남음 — 원장의 빛줄기, 2026-12-25).
##     "do" 생략 = toggle: 장치 상태를 따른다(켜짐 = 열림·해제·true).
##   perceive: 숨은 장치(dc_find) 자동 지각 — 함정 발견과 같은 규칙(룰북 5단계: 3칸 안, 캐릭터마다 1회, 지혜(지각) 숨은 굴림).

const Doors := preload("res://scripts/rules/doors.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const PERCEIVE_TILES := 3
const VANISH_TILES := 24  # 사라지게 할 적을 찾는 거리(같은 맵 먼 곳의 무리는 건드리지 않는다)


## src: 장치 이름(세기 연결이 장치마다 한 번만 세도록 — "lever:x,y"·"plate:id")
static func apply_links(world: Dictionary, links: Array, on: bool, src: String = "", at: Vector2i = Vector2i(-1, -1)) -> Array[String]:
	var notes: Array[String] = []
	for link: Dictionary in links:
		var n := apply_link(world, link, on, src, at)
		if n != "":
			notes.append(n)
	return notes


static func apply_link(world: Dictionary, link: Dictionary, on: bool, src: String = "", at: Vector2i = Vector2i(-1, -1)) -> String:
	var mode := str(link.get("do", "toggle"))
	if link.has("volley"):
		return load("res://scripts/rules/volleys.gd").loose(world, str(link["volley"])) if on else ""  # 멈춘 화살이 마저 난다(2026-12-27)
	if link.has("sequence"):
		return load("res://scripts/rules/sequences.gd").press(world, link, src, at)  # 차례 맞추기(2026-12-24)
	if link.has("count"):
		return _count(world, link, on, src)
	if link.has("pacify"):
		return _pacify(world, link) if on else ""
	if link.has("dim"):
		return _dim(world, link) if on else ""
	if link.has("vanish"):
		return _vanish(world, str(link["vanish"]), at, str(link.get("note", {}).get("ko", "빛에 사라졌다"))) if on else ""
	if link.has("surface") or link.has("roll") or link.has("collapse"):
		return load("res://scripts/rules/contraptions.gd").apply_link(world, link, on)  # 쏟기·굴러가는 바위·무너짐(2026-12-19)
	if link.has("door"):
		var grid: Node = world["grid"]
		var dc := Vector2i(int(link["door"][0]), int(link["door"][1]))
		var want: bool = on if mode == "toggle" else mode == "open"
		if want:
			load("res://scripts/rules/secrets.gd").reveal_at(world, dc)  # 숨은 통로는 장치로 열면 찾지 않아도 드러난다
		var obj: Dictionary = grid.object_at(dc)
		if not Doors.is_door(obj):
			return ""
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
	if link.has("light"):
		# 광원 켜고 끄기(2026-12-18 — 경계 초소 등잔): toggle은 장치가 켜지면 광원도 켠다, on/off는 고정
		for ls: Dictionary in world["grid"].light_sources:
			if str(ls.get("id", "")) != str(link["light"]):
				continue
			var lit: bool = on if mode == "toggle" else mode != "off"
			ls["off"] = not lit
			world["grid"]._mark(ls["cell"], world["grid"].Change.LIGHT)  # 화면이 광원 모음을 다시 잰다(light_field.source_snapshot)
			return "불이 켜졌다" if lit else "불이 꺼졌다"
		return ""
	if link.has("flag"):
		if not world.has("flags"):
			world["flags"] = {}
		var f := str(link["flag"])
		var set_on: bool = on if mode == "toggle" else mode != "off"
		if set_on == world["flags"].has(f):
			return ""
		if set_on:
			world["flags"][f] = true
		else:
			world["flags"].erase(f)
		load("res://scripts/rules/quests.gd").apply_flags(world)  # 물·인물·자물쇠가 바로 따라온다(대화 깃발과 같게 — 2026-12-24)
	return ""


static func _vanish(world: Dictionary, monster: String, at: Vector2i, how: String) -> String:
	var grid: Node = world["grid"]
	var best: Node = null
	var best_d := VANISH_TILES + 1
	for c: Node in grid.creatures():
		if c.dead or c.team != "enemy" or str((c.get_meta("monster", {}) as Dictionary).get("id", "")) != monster:
			continue
		var d: int = grid.distance(grid.cell_of(c), at)
		if d < best_d:
			best = c
			best_d = d
	if best == null:
		return ""
	var note := "%s — %s" % [best.label(), how]
	load("res://scripts/rules/retreat.gd").retreat(world, best)
	return note


## 적 하나의 행동을 약하게: 마지막 피해 줄의 주사위 하나를 뺀다. 0개가 되면 그 줄이 사라진다. 데이터 원본은 건드리지 않는다(복사해서 바꿈).
static func _dim(world: Dictionary, link: Dictionary) -> String:
	for c: Node in world["grid"].creatures():
		if str(c.name) != str(link["dim"]) or c.dead or not c.has_meta("monster"):
			continue
		var m: Dictionary = (c.get_meta("monster") as Dictionary).duplicate(true)
		for a: Dictionary in m.get("actions", []):
			var dmg: Array = a.get("damage", [])
			if str(a["id"]) != str(link["action"]):
				continue
			if str(a.get("type", "")) == "save":
				if not _dim_save(a):
					return ""
				c.set_meta("monster", m)
				return str(link.get("note", {}).get("ko", "빛이 약해졌다"))
			if dmg.is_empty():
				continue
			var part: Dictionary = dmg[-1]
			var bits := str(part["dice"]).split("d")
			var n := int(bits[0]) - 1
			if n <= 0 and dmg.size() < 2:
				continue  # 하나뿐인 줄의 마지막 주사위는 남는다
			if n <= 0:
				dmg.pop_back()
			else:
				part["dice"] = "%dd%s" % [n, bits[1]]
			c.set_meta("monster", m)
			return str(link.get("note", {}).get("ko", "빛이 약해졌다"))
	return ""


## 내성으로 버티는 범위 행동(원장의 빛줄기): 실패·성공 피해의 주사위를 하나씩 줄인다. 하나는 남는다. 더 줄일 것이 없으면 false
static func _dim_save(a: Dictionary) -> bool:
	var cut := false
	for side: String in ["fail", "success"]:
		for e: Dictionary in a.get(side, []):
			var bits := str(e.get("dice", "")).split("d")
			if str(e.get("type", "")) == "damage" and bits.size() == 2 and int(bits[0]) > 1:
				e["dice"] = "%dd%s" % [int(bits[0]) - 1, bits[1]]
				cut = true
	return cut


static func _pacify(world: Dictionary, link: Dictionary) -> String:
	if link.has("if") and not world.get("flags", {}).has(str(link["if"])):
		return ""
	load("res://scripts/rules/dialogue.gd").pacify(world, str(link["pacify"]))
	var tm: Variant = world.get("turns")
	if tm != null and tm.in_combat:
		tm.check_end()
	return str(link.get("note", {}).get("ko", "싸움을 멈췄다"))


static func _count(world: Dictionary, link: Dictionary, on: bool, src: String) -> String:
	if not world.has("counters"):
		world["counters"] = {}
	var id := str(link["count"])
	var got: Dictionary = world["counters"].get(id, {})
	world["counters"][id] = got
	var key := src if src != "" else str(got.size())
	if on:
		got[key] = true
	else:
		got.erase(key)
	var need := int(link.get("need", 1))
	var f := str(link.get("flag", ""))
	if got.size() >= need and f != "":
		if not world.has("flags"):
			world["flags"] = {}
		if not world["flags"].has(f):
			world["flags"][f] = true
			load("res://scripts/rules/quests.gd").apply_flags(world)
	return "%d/%d" % [mini(got.size(), need), need]


## 숨은 것 e({"cell", "dc_find", "found", "checked"})를 파티원 c가 3칸 안에서 처음 보면 지각 굴림. 찾았으면 true(이번에 찾음).
static func perceive(world: Dictionary, c: Node, e: Dictionary, what: String) -> bool:
	if e.get("found", false) or not e.has("dc_find"):
		return false
	var grid: Node = world["grid"]
	var cell := Vector2i(int(e["cell"][0]), int(e["cell"][1]))
	if grid.distance(grid.cell_of(c), cell) > PERCEIVE_TILES:
		return false
	if not e.has("checked"):
		e["checked"] = {}
	if e["checked"].has(c.name):
		return false
	e["checked"][c.name] = true
	var r := Resolver.ability_check(c, "wis", int(e["dc_find"]), {"skill": "perception"})
	if not r["success"]:
		return false
	e["found"] = true
	Dice.log_text("%s가 %s을 찾았다" % [c.label(), what])
	return true


static func is_hidden(e: Dictionary) -> bool:
	return e.has("dc_find") and not e.get("found", false)
