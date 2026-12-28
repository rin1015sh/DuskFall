extends RefCounted
## 세계 플래그 읽기·퀘스트 일지(2026-12-05, B17 기반 — 7단계 세계 반응).
## 1) 맵 flag_effects: 대화가 켠 세계 플래그(world.flags)에 맞춰 맵에 일을 한다 — mark(미니맵 표시), unlock(자물쇠 풀기), break(물체 부수기 — 2026-12-19).
##    apply_flags(world)는 몇 번 불러도 같다(표시는 키로 덮어씀, 자물쇠는 푼 채). 대화 set_flag 뒤·맵을 만든 뒤·불러온 뒤 부른다.
## 2) 일지: data/content/quests.json — 저장 상태 없이 세계 상태(플래그·대화 태그·구역 정리·배경 목표·맵)에서 그때그때 만든다.
## 코드에는 퀘스트·플래그 이름을 적지 않는다(데이터가 정한다).


## 맵 flag_effects를 켜진 플래그만큼 적용한다. 새로 적용한 효과 수.
static func apply_flags(world: Dictionary) -> int:
	load("res://scripts/rules/brand.gd").sync(world)  # 낙인의 힘
	load("res://scripts/rules/bells.gd").sync(world)  # 일곱 번의 종 — 맨 먼저: 종이 켠 깃발로 인물·모습이 바뀐다
	load("res://scripts/rules/figures.gd").sync(world)  # 굳은 사람이 서 있는 칸 — 먼저: 사라진 모습의 칸을 비워야 깨어난 이가 바로 그 자리에 선다
	load("res://scripts/rules/floods.gd").update(world)  # 물에 잠긴 곳(깃발이 서면 물이 빠진다) — 인물보다 먼저: 잠긴 칸에는 설 수 없다
	load("res://scripts/rules/story_spawns.gd").sync(world)  # 플래그로 나타나고 사라지는 인물(스폰 when)
	load("res://scripts/rules/goals.gd").on_flags(world)  # 배경 목표(끝낸 부탁)
	load("res://scripts/rules/deeds.gd").sync(world)  # 사건 장부 — 동료의 태도 표식·공동체의 마음
	var flags: Dictionary = world.get("flags", {})
	if not world.has("markers"):
		world["markers"] = {}
	var n := 0
	for fe: Dictionary in world.get("flag_effects", []):
		if not flags.has(str(fe.get("flag", ""))):
			continue
		for e: Dictionary in fe.get("effects", []):
			if _apply(world, str(fe["flag"]), e):
				n += 1
	if world.has("tracked"):
		load("res://scripts/rules/quest_track.gd").refresh(world)  # 따라가는 일의 다음 자리
	return n


static func _apply(world: Dictionary, flag: String, e: Dictionary) -> bool:
	match str(e.get("type", "")):
		"mark":
			var key := "%s:%s" % [flag, str(e.get("object", e.get("spawn", str(e.get("cell", "")))))]
			if world["markers"].has(key):
				return false
			var m := {"text": e.get("text", {"ko": "", "en": ""})}
			if e.has("spawn"):
				m["spawn"] = str(e["spawn"])
			elif e.has("object"):
				var cell: Variant = object_cell(world, str(e["object"]))
				if cell == null:
					return false
				m["cell"] = [cell.x, cell.y]
			elif e.has("cell"):
				m["cell"] = e["cell"]
			world["markers"][key] = m
			return true
		"break":
			# 플래그로 물체가 부서진다(2026-12-19 — 대화에서 '저녁 등불을 깬다'): 부서짐 연결(on_break)·내용물도 그대로
			var cell3: Variant = object_cell(world, str(e.get("object", "")))
			if cell3 == null or world.get("surfaces") == null:
				return false
			world["surfaces"].break_object(cell3)
			return true
		"link":  # 장치 연결 하나(devices.gd — 빛 끄기 등): {"type": "link", "link": {"light": id, "do": "off"}}
			return load("res://scripts/rules/devices.gd").apply_link(world, e.get("link", {}), true, flag) != ""
		"unlock":
			var cell2: Variant = object_cell(world, str(e.get("object", "")))
			if cell2 == null:
				return false
			var obj: Dictionary = world["grid"].objects.get(cell2, {})
			if obj.get("lock", {}).get("locked", false):
				obj["lock"]["locked"] = false
				load("res://scripts/rules/doors.gd").sync(world["grid"], cell2)  # 문이면 길 막힘·그림도(열쇠로 열 때와 같게 — 2026-12-24)
				return true
	return false


## 물체 ID가 놓인 칸(없으면 null)
static func object_cell(world: Dictionary, id: String) -> Variant:
	var objs: Dictionary = world["grid"].objects
	for cell: Vector2i in objs:
		if str(objs[cell].get("id", "")) == id:
			return cell
	return null


## 표시 하나의 지금 칸(생물 표시는 그 생물을 따라간다 — 죽었거나 없으면 null)
static func marker_cell(world: Dictionary, m: Dictionary) -> Variant:
	if m.has("spawn"):
		for c: Node in world["grid"].creatures():
			if str(c.name) == str(m["spawn"]) and not c.dead:
				return world["grid"].cell_of(c)
		return null
	if m.has("cell"):
		return Vector2i(int(m["cell"][0]), int(m["cell"][1]))
	return null


# ---------- 일지 ----------

static func cond_met(world: Dictionary, cond: Dictionary) -> bool:
	if cond.has("all"):
		for c2: Dictionary in cond["all"]:
			if not cond_met(world, c2):
				return false
		return true  # 모두(농가와 거미 숲을 다 정리 등)
	if cond.has("any"):
		return (cond["any"] as Array).any(func(c2: Dictionary) -> bool: return cond_met(world, c2))  # 하나라도(에필로그 — 2026-12-24)
	if cond.has("not"):
		return not cond_met(world, cond["not"])  # 2026-12-15: 사망·미선택 조건
	if cond.has("flag"):
		# 조사(unlock)는 대화 태그를 켜고 대화는 플래그를 켠다 — 같은 이름이면 둘 다 인정(H12)
		var f := str(cond["flag"])
		return world.get("flags", {}).has(f) or world.get("dialogue_tags", {}).has(f)
	if cond.has("tag"):
		return world.get("dialogue_tags", {}).has(str(cond["tag"]))
	if cond.has("zone_cleared"):
		var z := str(cond["zone_cleared"])
		return world.get("zones_cleared", {}).has(z) or world.get("quest_zones", {}).has(z)
	if cond.has("goal"):
		return world.get("goals_done", {}).has(str(cond["goal"]))
	if cond.has("map"):
		return str(world.get("map_id", "")) == str(cond["map"]) or world.get("visited_maps", {}).has(str(cond["map"]))
	return false


## 일지: [{id, name, desc, done, failed, steps: [{id, text}]}] — 시작된 것만, 진행 중 먼저.
## failed = 끝내 못 한 일(단계 fails — 부탁한 사람이 죽었다 등, 2026-12-25). 이미 끝낸 일이면 실패 단계는 적지 않는다.
static func journal(world: Dictionary) -> Array:
	var out: Array = []
	for q: Dictionary in RulesDB.entries("quest"):
		var started := false
		for cond: Dictionary in q.get("start", []):
			started = started or cond_met(world, cond)
		if not started:
			continue
		var met: Array = q.get("steps", []).filter(func(st: Dictionary) -> bool: return cond_met(world, st["when"]))
		var done := met.any(func(st: Dictionary) -> bool: return bool(st.get("completes", false)))
		var steps: Array = []
		var failed := false
		for st: Dictionary in met:
			if bool(st.get("fails", false)):
				if done:
					continue
				failed = true
			steps.append({"id": st["id"], "text": st["text"]})
		out.append({"id": q["id"], "name": q["name"], "desc": q.get("desc", {"ko": "", "en": ""}), "done": done, "failed": failed, "steps": steps})
	out.sort_custom(func(a: Dictionary, b: Dictionary) -> bool: return _over(a) < _over(b))
	return out


static func _over(q: Dictionary) -> int:
	return 1 if q["done"] else (2 if q["failed"] else 0)
