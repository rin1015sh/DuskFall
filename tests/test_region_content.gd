extends "res://tests/region_case.gd"
## 월드 확장 지역의 공통 점검(2026-12-24): 닿는 자리, 오가는 길, 죽은 깃발(켜는 곳 없는 조건), 퀘스트의 끝, 보상 물건, 도전.

const REGIONS := ["drowned_bells", "greyear_warren", "noonhold", "lent_market", "lightless_gaol", "starwreck", "charcoal_wood", "frozen_ford", "giant_stair", "name_library", "memory_arena", "high_pass"]


func _maps() -> Array:
	for m: String in REGIONS:
		assert_true(RulesDB.has_entry("map", m), "지역 맵 %s가 있어야 한다" % m)
	return REGIONS


func test_every_place_is_reachable() -> void:
	for m: String in _maps():
		assert_eq(unreached(m, []), [], m)


## 장치·상자·살필 것·문은 옆에 설 수 있어야 한다(맵 점검은 생물·출구·구역만 본다 — 장치가 막히면 놓친다)
func test_every_thing_can_be_touched() -> void:
	for m: String in _maps():
		var md: Dictionary = RulesDB.get_entry("map", m)
		var w := built(m)
		var reached: Dictionary = MapCheck.run(w["grid"], md)["reached"]
		for o: Dictionary in md["objects"] + md["examines"] + md.get("figures", []):
			if not (o.has("lever") or o.has("loot") or o.has("door") or o.has("text") or o.has("success")):
				continue
			var at := Vector2i(int(o["cell"][0]), int(o["cell"][1]))
			var near := false
			for dx in range(-1, 2):
				for dy in range(-1, 2):
					near = near or reached.has(at + Vector2i(dx, dy))
			assert_true(near, "%s: %s %s 옆에 설 자리가 없다" % [m, str(o.get("id", "")), str(at)])


func test_roads_go_both_ways() -> void:
	for m: String in _maps():
		var outs: Array = RulesDB.get_entry("map", m)["transitions"]
		assert_true(outs.size() > 0, "%s: 나가는 길" % m)
		for t: Dictionary in outs:
			var hub: Dictionary = RulesDB.get_entry("map", str(t["to"]))
			assert_true(hub["spawns"].any(func(s: Dictionary) -> bool: return s["id"] == t["spawn"]), "%s → %s: 도착 자리 %s" % [m, t["to"], t["spawn"]])
		var back := RulesDB.entries("map").filter(func(h: Dictionary) -> bool:
			return h.get("transitions", []).any(func(t: Dictionary) -> bool: return str(t["to"]) == m))
		assert_true(back.size() > 0, "%s: 들어오는 길" % m)
		for h: Dictionary in back:
			for t: Dictionary in h["transitions"]:
				if str(t["to"]) == m:
					assert_true(RulesDB.get_entry("map", m)["spawns"].any(func(s: Dictionary) -> bool: return s["id"] == t["spawn"]), "%s → %s: 도착 자리 %s" % [h["id"], m, t["spawn"]])
			# 기존 맵의 출구까지 걸어서 간다
			var w := built(str(h["id"]))
			var r: Dictionary = MapCheck.run(w["grid"], h)
			for t: Array in r["unreached"]:
				assert_false(str(t[0]) == "transition " + m, "%s에서 %s 출구에 닿는다" % [h["id"], m])


## 켜는 곳: 대화 set_flag·result_flags·태그, 맵 장치 flag·death_flags·holds·조사 unlock, 저절로 생기는 이름(dead_·seen_·cut_·failed_)
static func setters() -> Dictionary:
	var out := {}
	for kind: String in ["dialogue", "map", "encounter", "cutscene"]:
		for e: Dictionary in RulesDB.entries(kind):
			_collect(e, out)
	for g: Dictionary in RulesDB.entries("gate_day"):  # 문을 닫은 날: 내보낸 사람마다 하나(gate_day.gd finish)
		out["gate_day_done"] = true
		out["gate_day_tried"] = true
		for p: Dictionary in g["people"]:
			out["gd_out_" + str(p["id"])] = true
	return out


static func _collect(v: Variant, out: Dictionary) -> void:
	if v is Array:
		for x: Variant in v:
			_collect(x, out)
	elif v is Dictionary:
		for k: String in v:
			if k in ["flag", "tag"] and v[k] is String:
				out[v[k]] = true
			elif k == "story_id":
				out["dead_" + str(v[k])] = true  # 이야기 인물이 죽으면(battle_results.gd)
			elif k in ["set", "unlock", "death_flags", "flags"] and v[k] is Array:
				for x: Variant in v[k]:
					if x is String:
						out[x] = true
			_collect(v[k], out)


func test_no_condition_waits_for_a_flag_nobody_sets() -> void:
	var made := setters()
	var auto := RegEx.create_from_string("^(dead|seen|cut|failed|got|bell|spared)_|_in_party$|^(animals|thoughts|charmed|suggested|disguised|ancient_text|truth)$")  # 뒤의 것들은 주문이 켜는 대화 표시(talk_tokens TAG_NAMES)
	var ask := func(where: String, tags: Array) -> void:
		for t: String in tags:
			for f: String in Array(t.split("|")).map(func(x: String) -> String: return x.trim_prefix("!")):
				if ":" in f:
					continue  # 말머리 토큰(talk_tokens.gd) — 데이터 검증이 본다
				assert_true(made.has(f) or auto.search(f) != null, "%s: '%s'를 켜는 곳이 없다" % [where, f])
	for m: String in _maps():
		var md: Dictionary = RulesDB.get_entry("map", m)
		for key: String in ["spawns", "figures", "transitions", "holds"]:
			for s: Dictionary in md.get(key, []):
				ask.call("%s %s" % [m, str(s.get("id", key))], s.get("when", []))
		for f: Dictionary in md.get("floods", []):
			ask.call(m, f["dry"])
		for o: Dictionary in md.get("objects", []):
			ask.call("%s %s" % [m, str(o.get("id", ""))], o.get("lever", {}).get("requires", []))
		for s: Dictionary in md["spawns"]:
			if not s.has("dialogue"):
				continue
			var d: Dictionary = RulesDB.get_entry("dialogue", str(s["dialogue"]))
			for st: Dictionary in d.get("starts", []):
				ask.call(d["id"], st["requires"])
			for n: Dictionary in d["nodes"]:
				for o: Dictionary in n.get("options", []):
					ask.call("%s.%s" % [d["id"], n["id"]], o.get("requires", []))


func test_every_region_quest_can_end() -> void:
	var made := setters()
	for q: Dictionary in RulesDB.entries("quest"):
		if not _mine(q):
			continue
		var ends: Array = q["steps"].filter(func(st: Dictionary) -> bool: return st.get("completes", false))
		assert_true(ends.size() >= 2, "%s: 끝이 둘 이상" % q["id"])
		for st: Dictionary in q["steps"]:
			var fs := {}
			_collect(st["when"], fs)
			for f: String in fs:
				assert_true(made.has(f), "%s.%s: '%s'를 켜는 곳이 없다" % [q["id"], st["id"], f])


func _mine(q: Dictionary) -> bool:
	return str(q["id"]) in _quest_ids()


static func _quest_ids() -> Array:
	var out: Array = []
	for m: String in REGIONS:
		var p := "res://data/content/regions/%s_quests.json" % m
		if FileAccess.file_exists(p):
			for q: Dictionary in JSON.parse_string(FileAccess.get_file_as_string(p))["quests"]:
				out.append(q["id"])
	return out


## 지역 아이템은 모두 얻는 곳이 있다(대화 보상·상자·전리품·상점)
func test_every_region_item_can_be_found() -> void:
	var text := ""
	for dir: String in ["res://data/dialogues", "res://data/maps", "res://data/content/regions"]:
		for f: String in DirAccess.get_files_at(dir):
			if not f.ends_with("_items.json"):
				text += FileAccess.get_file_as_string(dir.path_join(f))
	for m: String in REGIONS:
		var p := "res://data/content/regions/%s_items.json" % m
		if FileAccess.file_exists(p):
			for it: Dictionary in JSON.parse_string(FileAccess.get_file_as_string(p))["items"]:
				assert_true(text.contains("\"%s\"" % it["id"]), "%s: 얻는 곳이 없다" % it["id"])


## 맵 스폰 death_flags: 쓰러뜨리면 실제로 켜진다(story_id가 없어도 — 와이번·살로메가 죽어도 기록되지 않던 것, 2026-12-24)
func test_death_flags_are_set() -> void:
	var results: GDScript = load("res://scripts/rules/battle_results.gd")
	var checked := 0
	for m: String in _maps():
		for s: Dictionary in RulesDB.get_entry("map", m)["spawns"]:
			if s.get("death_flags", []).is_empty():
				continue
			var w := built(m)
			var c: Node = who(w, s["id"])
			if c == null:  # 조건이 맞아야 나오는 이는 세워 놓고 본다
				c = w["held_spawns"][s["id"]]["c"]
				w["grid"].place(c, w["held_spawns"][s["id"]]["cell"], int(c.get_meta("cells", 1)))
			c.dead = true
			results.record_deaths(w)
			for f: String in s["death_flags"]:
				assert_true(flag(w, f), "%s.%s가 죽으면 %s가 켜진다" % [m, s["id"], f])
				checked += 1
	assert_true(checked >= 9, "실제로 본 깃발이 있다")
