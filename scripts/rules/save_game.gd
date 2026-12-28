extends RefCounted
## 저장·불러오기(룰북 9단계 악용 방지 '불러오기로 다시 굴리기'). 탐험 중에만 저장한다(전투 중 저장 없음).
##   snapshot(world) → 사전(JSON으로 쓸 수 있음), restore(world, snap) → 같은 맵·같은 생물(이름)로 만든 세계에 덮어쓴다.
##   world["options"]["seed_lock"] = true면 난수 상태도 저장해 불러와도 같은 굴림이 나온다(기본 끔, 고난도에서 켬).
##   지속 주문은 spell_restore.gd가 다시 건다. 다시 걸 수 없는 것(내성 주문)의 상태·수정치는 '긴 휴식까지'로 남긴다. 소환수는 save_extras.gd.

## 2(2026-12-11): 세계 전체 저장 — 다른 맵 상태·상점 재고·캠프 돌아갈 자리·표면·구름·캠프에서 쉬는 동료.
##   불러오기는 rebuild(snap)로 저장된 맵을 새로 짓는다(어느 맵에서든, 시작 화면 '이어하기'에서도). 1도 읽는다.
const SpellRestore := preload("res://scripts/rules/spell_restore.gd")
const Extras := preload("res://scripts/rules/save_extras.gd")
const Stacking := preload("res://scripts/rules/stacking.gd")
const VERSION := 2
const SAVE_DIR := "user://saves"
## 세계에서 그대로 저장하는 값(맵 이동이 들고 가는 값 travel.gd CARRY를 모두 포함해야 한다 — test_save_web)
const WORLD_KEYS := ["stash", "inspiration", "short_rests_left", "party_resources", "dialogue_tags", "flags",
	"goals_done", "xp", "options", "map_id", "traps", "plates", "secrets", "examines", "zones_cleared", "zones_hot", "discovered", "trespass", "cave_in", "tables", "markers", "visited_maps", "quest_zones",
	"map_states", "shop_stock", "shop_gold", "shop_attitude", "shop_magic", "shop_roll", "return_to", "at_camp", "explored", "waypoints_found", "gone", "counters", "collapses", "arena", "boss", "waves_done",
	"deeds", "deeds_seen", "regard", "favor", "favor_said", "standing", "wanted", "stolen", "memory", "bell", "shop_buyback", "news", "heard", "brand_uses", "rest_owed", "names_read", "tracked", "brewed", "tutor"]
const CREATURE_KEYS := ["hp", "hp_max", "temp_hp", "dead", "stable", "death_saves", "team", "sneaking", "level", "faction",
	"spells", "spellbook", "prepared", "prep_swaps", "prep_base", "known_reactions", "inventory", "equipment", "reaction_settings", "options", "active_set"]
## 생물 메타 중 저장하는 것(대화를 이미 했는지, 경험치를 이미 줬는지, 레벨 업 명세)
const CREATURE_METAS := ["dialogue_done", "xp_given", "spec", "beast_form", "wild_shape_hp", "spell_favorites", "leader", "dialogue", "result_flags",
	"stayed", "hp_max_lost", "spent_innate", "portent_values", "omen", "pockets_filled", "pick_caught", "pick_notice", "pocket_note", "loot_rolled", "wares_dropped", "spared", "brand_pending", "slain", "body_found", "inquest",
	"temp_skills", "temp_senses", "base_darkvision", "intimidation_resisted", "controlled_from_team", "hexed_weapon", "hand_seen"]
## 저장 칸: 빠른 저장(quick)·자동 저장(auto)·직접 저장 1~3
const SLOTS := ["quick", "auto", "slot1", "slot2", "slot3"]


static func can_save(world: Dictionary) -> bool:
	if not world.has("grid") or world.get("party", []).is_empty():
		return false  # 시작 화면·세계가 없을 때(빈 저장을 쓰지 않는다)
	return world.get("turns") == null or not world["turns"].in_combat


## full = false: 맵 이동이 맡겨 두는 맵 하나의 상태(map_states를 다시 품지 않는다 — 품으면 맵마다 겹겹이 커진다).
static func snapshot(world: Dictionary, full: bool = true) -> Dictionary:
	var out := {"version": VERSION, "world": {}, "creatures": {}, "objects": []}
	for k: String in WORLD_KEYS:
		if world.has(k) and not (k == "map_states" and not full):
			out["world"][k] = _plain(world[k])
	var grid: Node = world["grid"]
	var on_grid: Array = grid.creatures()
	# 캠프에서 쉬는 동료처럼 맵에 없는 파티 사람도 저장한다(칸 없음)
	var members: Array = on_grid.duplicate()
	if full:
		for c: Variant in world.get("party", []) + world.get("roster", []):
			if c is Node and is_instance_valid(c) and not c in members:
				members.append(c)
	for c: Node in members:
		var e := {}
		for k: String in CREATURE_KEYS:
			e[k] = _plain(c.get(k))
		e["hp_max"] = c.hp_max - Stacking.hp_max_bonus(c)  # 원조가 준 몫은 주문을 이어 걸 때 다시 붙는다
		e["cell"] = [grid.cell_of(c).x, grid.cell_of(c).y] if c in on_grid else null
		e["facing"] = [c.facing.x, c.facing.y]
		var res := {}
		for id: String in c.resources:
			res[id] = int(c.resources[id]["current"])
		e["resources"] = res
		e["conditions"] = c.conditions.map(func(x: Dictionary) -> Dictionary: return _plain_effect(x))
		e["modifiers"] = c.extra_modifiers.map(func(x: Dictionary) -> Dictionary: return _plain_effect(x))
		var metas := {}
		for m: String in CREATURE_METAS:
			if c.has_meta(m):
				metas[m] = _plain(c.get_meta(m))
		e["metas"] = metas
		var aw := {}
		for k in c.awareness:
			if k is Node and is_instance_valid(k):
				aw[str(k.name)] = {"state": c.awareness[k].get("state", ""), "last": _plain(c.awareness[k].get("last", Vector2i.ZERO))}
		e["awareness"] = aw
		var made := Extras.pack(world, c, full)
		if not made.is_empty():
			e["made"] = _plain(made)  # 소환수·불려 온 적: 맵에서 다시 지을 수 없다
		out["creatures"][str(c.name)] = e
	out["party"] = world.get("party", []).map(func(c: Node) -> String: return str(c.name))
	out["roster"] = world.get("roster", []).map(func(c: Node) -> String: return str(c.name))
	for cell in grid.all_cells():
		var obj: Dictionary = grid.object_at(cell)
		if not obj.is_empty():
			out["objects"].append({"cell": [cell.x, cell.y], "obj": _plain(obj)})
	out["spells"] = SpellRestore.snapshot(world)
	var surf: Array = []
	for cell in grid.all_cells():
		for layer: String in ["surface", "cloud"]:
			var inst: Variant = grid.surface(cell) if layer == "surface" else grid.cloud(cell)
			if inst is Dictionary:
				var p: Dictionary = _plain(inst)
				p["source"] = null
				surf.append({"cell": [cell.x, cell.y], "layer": layer, "inst": p})
	out["surfaces"] = surf
	# 광원: 맵 광원(켜고 끔)·들고 다니는 횃불(생물 이름). 주문 빛은 주문을 다시 걸 때 생긴다
	var lights: Array = []
	for src: Dictionary in grid.light_sources:
		if src.has("instance"):
			continue
		var l: Dictionary = _plain(src)
		l["creature"] = str(src["creature"].name) if src.get("creature") is Node and is_instance_valid(src["creature"]) else null
		lights.append(l)
	out["light_sources"] = lights
	if world.get("options", {}).get("seed_lock", false):
		out["dice_state"] = str(Dice.get_state())
	return out


## opts.skip: 되살리지 않을 생물 이름(맵 이동 때 데리고 다니는 파티)
static func restore(world: Dictionary, snap: Dictionary, opts: Dictionary = {}) -> bool:
	if not int(snap.get("version", 0)) in [1, VERSION]:
		return false
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	for id: Variant in Sp.instances.keys():
		if Sp.in_world(Sp.instances[id], world):
			Sp.end_instance(id)  # 값을 덮어쓰기 전에 끝낸다(나중에 끝내면 저장값에서 원조 몫을 또 뺀다)
	for k: String in snap["world"]:
		if opts.get("skip", []).is_empty() or k in ["traps", "plates", "secrets", "examines", "zones_cleared", "zones_hot", "discovered", "map_id", "counters", "trespass", "cave_in", "collapses", "arena", "boss", "waves_done"]:
			world[k] = snap["world"][k]  # 맵 이동이면 맵 고유 값만(소지품 등은 들고 온 값)
	if opts.get("skip", []).is_empty() and not snap["world"].has("favor"):
		world.erase("favor")
		load("res://scripts/rules/favor.gd").from_ledger(world)  # 호감도가 없던 저장(2026-12-26 앞)
	var grid: Node = world["grid"]
	var by_name := {}
	for c: Node in grid.creatures():
		by_name[str(c.name)] = c
	for c: Variant in opts.get("members", {}).values() + world.get("party", []) + world.get("roster", []):
		if c is Node and is_instance_valid(c) and not by_name.has(str(c.name)):
			by_name[str(c.name)] = c  # 맵에 없는 파티 사람(캠프에서 쉬는 동료)
	load("res://scripts/rules/story_spawns.gd").restore_missing(world, snap["creatures"], by_name)
	Extras.unpack(world, snap["creatures"], by_name)
	for n: String in snap["creatures"]:
		var c: Node = by_name.get(n)
		if c == null or n in opts.get("skip", []):
			continue
		var e: Dictionary = snap["creatures"][n]
		# 저장된 명세로 캐릭터를 다시 만든다(레벨·장비 — 파생 값: AC·무기 묶음·착용 효과)
		var spec: Variant = e.get("metas", {}).get("spec")
		if spec is Dictionary:
			load("res://scripts/rules/character_builder.gd").apply(c, spec)  # 레벨·장비 등 명세로 다시 만든다
		for k: String in CREATURE_KEYS:
			if e.has(k):
				c.set(k, _typed(c.get(k), e[k]))
		var on_errand: bool = not c.dead and c.team == "neutral" and world.get("held_spawns", {}).get(n, {}).has("posts")  # 영입 전 동료는 깃발이 정한 자리에
		if e.get("cell") is Array and grid.has_creature(c) and not on_errand:
			var at := Vector2i(int(e["cell"][0]), int(e["cell"][1]))
			grid.move_creature(c, Extras.standable(grid, at) if c.team == "party" else at)  # 일부러 막힌 칸에 앉힌 사람은 그대로
		c.facing = Vector2i(int(e["facing"][0]), int(e["facing"][1]))
		for id: String in e.get("resources", {}):
			if c.resources.has(id):
				c.resources[id]["current"] = int(e["resources"][id])
		c.conditions.clear()
		for x: Dictionary in e.get("conditions", []):
			if x.get("recast", false):
				continue
			x["turns_left"] = int(x["turns_left"])
			x["source"] = null  # 근원 생물 참조는 저장하지 않는다
			Extras.unlink(x)
			c.conditions.append(x)
		c.extra_modifiers.clear()
		for x: Dictionary in e.get("modifiers", []):
			if x.get("recast", false):
				continue
			if x.has("turns_left"):
				x["turns_left"] = int(x["turns_left"])
			Extras.unlink(x)
			c.extra_modifiers.append(x)
		c.concentration = {}
		for m: String in e.get("metas", {}):
			if on_errand and m == "dialogue":
				continue
			c.set_meta(m, e["metas"][m])
		Extras.temp_gifts(c)
		if c.has_meta("beast_form"):
			load("res://scripts/rules/effects/wild_shape.gd").shape_stats(c, str(c.get_meta("beast_form")), true)  # 야생 형상 중 저장(HP는 저장값)
		elif c.has_condition("wild_shaped"):
			c.remove_condition("wild_shaped")
		c.awareness.clear()
		for n2: String in e.get("awareness", {}):
			if by_name.has(n2):
				var a: Dictionary = e["awareness"][n2]
				c.awareness[by_name[n2]] = {"state": a["state"], "last": Vector2i(int(a["last"][0]), int(a["last"][1]))}
	if snap.has("party") and opts.get("skip", []).is_empty():
		world["party"] = snap["party"].filter(func(n3: String) -> bool: return by_name.has(n3)).map(func(n3: String) -> Node: return by_name[n3])
		world["roster"] = snap.get("roster", []).filter(func(n3: String) -> bool: return by_name.has(n3)).map(func(n3: String) -> Node: return by_name[n3])
		if world.get("explore") != null:
			world["explore"].party = world["party"].duplicate()
	# 옛 저장(공용 가방 world.inventory) → 고른 캐릭터 소지품으로 옮긴다(캐릭터별 소지품 2026-11-23)
	if world.has("inventory"):
		var old_bag: Dictionary = world["inventory"]
		world.erase("inventory")
		for item: String in old_bag:
			load("res://scripts/rules/interact.gd").give(world, item, int(old_bag[item]))
	for cell in grid.all_cells():
		if not grid.object_at(cell).is_empty():
			grid.remove_object(cell)
	for o: Dictionary in snap.get("objects", []):
		grid.place_object(Vector2i(int(o["cell"][0]), int(o["cell"][1])), o["obj"])
	load("res://scripts/rules/contraptions.gd").restore(world)  # 무너진 바닥 높이
	load("res://scripts/rules/cave_in.gd").restore(world)  # 내려앉은 천장의 잔해
	load("res://scripts/rules/secrets.gd").apply_found(world)  # 찾은 숨은 통로: 벽을 다시 걷음(맵은 JSON에서 새로 지어 벽)
	load("res://scripts/rules/doors.gd").sync_all(grid)  # 문 시야 막힘을 저장된 열림 상태에 맞춤
	if snap.has("surfaces"):
		for cell in grid.all_cells():
			if grid.surface(cell) != null:
				grid.set_surface(cell, null)
			if grid.cloud(cell) != null:
				grid.set_cloud(cell, null)
		for s: Dictionary in snap["surfaces"]:
			var inst: Dictionary = s["inst"]
			inst["turns_left"] = int(inst.get("turns_left", -1))
			inst["dc"] = int(inst.get("dc", 12))
			var at := Vector2i(int(s["cell"][0]), int(s["cell"][1]))
			if s["layer"] == "cloud":
				grid.set_cloud(at, inst)
			else:
				grid.set_surface(at, inst)
	if snap.has("light_sources"):
		grid.light_sources.clear()
		for l: Dictionary in snap["light_sources"]:
			var src: Dictionary = l.duplicate(true)
			src["cell"] = Vector2i(int(l["cell"][0]), int(l["cell"][1])) if l.get("cell") is Array else Vector2i.ZERO
			src["bright"] = int(l.get("bright", 0))
			src["dim"] = int(l.get("dim", 0))
			if l.get("creature") != null:
				if not by_name.has(str(l["creature"])):
					continue  # 광원을 든 생물이 없다
				src["creature"] = by_name[str(l["creature"])]
			else:
				src.erase("creature")
			grid.light_sources.append(src)
	# 지속 주문 다시 걸기(비용 없이, 남은 집중 시간 이어서)
	SpellRestore.restore(world, snap.get("spells", []), by_name)
	for n: String in snap["creatures"]:
		if by_name.has(n) and not n in opts.get("skip", []) and not by_name[n].has_meta("beast_form"):
			by_name[n].hp = mini(int(snap["creatures"][n]["hp"]), by_name[n].hp_max)  # 이어 건 주문이 HP를 바꾸지 않게 저장값으로
			by_name[n].temp_hp = int(snap["creatures"][n].get("temp_hp", 0))
	load("res://scripts/rules/quests.gd").apply_flags(world)  # 불러온 플래그 → 맵 flag_effects(B17)
	if snap.has("dice_state"):
		Dice.set_state(int(snap["dice_state"]))
	load("res://scripts/rules/item_traits.gd").sync_lights(world)  # 빛나는 장비(저장한 광원과 겹치지 않게 다시 센다)
	load("res://scripts/rules/arena.gd").refresh(world)  # 예고 칸(boss.gd)
	return true


static func write(slot: String, world: Dictionary) -> int:
	if not can_save(world):
		return ERR_BUSY
	var snap := snapshot(world)
	snap["meta"] = header(world)
	return write_snap(slot, snap)


## 저장 파일 쓰기: 임시 파일에 다 쓰고 닫은 뒤 이름을 바꾼다(쓰는 도중 탭을 닫아도 앞 저장이 남는다).
## 웹(브라우저)에서는 user://가 IndexedDB라 파일을 닫을 때 Godot가 동기화한다 — 그래서 close()를 반드시 부른다.
static func write_snap(slot: String, snap: Dictionary) -> int:
	DirAccess.make_dir_recursive_absolute(SAVE_DIR)
	var path := path_of(slot)
	var tmp := path + ".tmp"
	var f := FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		return FileAccess.get_open_error()
	f.store_string(JSON.stringify(snap))
	var err := f.get_error()
	f.close()
	if err != OK:
		return err
	return DirAccess.rename_absolute(tmp, path)


static func path_of(slot: String) -> String:
	return "%s/%s.json" % [SAVE_DIR, slot]


static func read(slot: String) -> Dictionary:
	return parse(FileAccess.get_file_as_string(path_of(slot)) if FileAccess.file_exists(path_of(slot)) else "")


## 저장 글(파일·가져오기) → 저장 사전. 저장이 아니면 빈 사전.
static func parse(text: String) -> Dictionary:
	if text == "":
		return {}
	var j := JSON.new()
	if j.parse(text) != OK:
		return {}  # 깨진 파일(오류 로그 없이 — 가져오기에 아무 파일이나 고를 수 있다)
	var d: Variant = j.data
	if typeof(d) != TYPE_DICTIONARY or not d.has("world") or not d.has("creatures") or not int(d.get("version", 0)) in [1, VERSION]:
		return {}
	d = load("res://scripts/rules/save_migrate.gd").apply(d)  # 없어진 맵에서 저장한 파일
	return d if usable(d) else {}


## 세계를 다시 지을 수 있는 저장인가: 아는 맵 + 명세가 있는 파티원 하나 이상. 못 지을 저장을 열면 지금 세계를 치운 뒤에 멈춘다.
static func usable(d: Dictionary) -> bool:
	if not RulesDB.has_entry("map", str(d["world"].get("map_id", ""))) or not d.get("party") is Array:
		return false
	return d["party"].any(func(n: Variant) -> bool:
		return d["creatures"].get(str(n), {}).get("metas", {}).get("spec") is Dictionary)


static func delete(slot: String) -> void:
	if FileAccess.file_exists(path_of(slot)):
		DirAccess.remove_absolute(path_of(slot))


## 저장 칸 목록용 머리말: 언제·어느 맵·리더 이름·레벨.
static func header(world: Dictionary) -> Dictionary:
	var party: Array = world.get("party", [])
	var lead: Variant = party[0] if not party.is_empty() else null
	return {"time": int(Time.get_unix_time_from_system()), "map_id": str(world.get("map_id", "")),
		"leader": (lead.display_name if lead != null else {}), "level": (int(lead.level) if lead != null else 1)}


## 칸마다 머리말(없는 칸은 빠짐). 옛 저장(머리말 없음)은 파일 안 값으로 채운다.
static func list_slots() -> Dictionary:
	var out := {}
	for slot: String in SLOTS:
		var d := read(slot)
		if d.is_empty():
			continue
		var m: Dictionary = d.get("meta", {})
		if m.is_empty():
			m = {"time": int(FileAccess.get_modified_time(path_of(slot))), "map_id": str(d["world"].get("map_id", "")), "leader": {}, "level": 1}
		out[slot] = m
	return out


## 가장 최근 저장 칸(없으면 "")
static func latest() -> String:
	var best := ""
	var t := -1
	var all := list_slots()
	for slot: String in all:
		if int(all[slot].get("time", 0)) > t:
			t = int(all[slot].get("time", 0))
			best = slot
	return best


## 저장으로 세계를 새로 짓는다(어느 맵에서든 — 맵 이동처럼): 파티·동료를 저장된 명세로 다시 만들고, 저장된 맵을 짓고,
## 파티를 저장된 칸에 놓은 뒤 restore로 덮어쓴다. 결과는 WorldBuilder.build와 같은 {world, party, foes, nodes}.
static func rebuild(snap: Dictionary) -> Dictionary:
	var Builder: Variant = load("res://scripts/rules/character_builder.gd")
	var made := {}
	for n: String in snap.get("party", []) + snap.get("roster", []):
		var e: Dictionary = snap["creatures"].get(n, {})
		var spec: Variant = e.get("metas", {}).get("spec")
		if not (spec is Dictionary) or made.has(n):
			continue
		var r: Dictionary = Builder.build(spec)
		if r.get("creature") == null:
			push_warning("저장된 명세로 캐릭터를 못 만듦: %s %s" % [n, str(r.get("errors", []))])
			continue
		r["creature"].name = n
		made[n] = r["creature"]
	var map_id := str(snap["world"].get("map_id", ""))
	var story: Dictionary = load("res://scripts/rules/story_spawns.gd").story_of(snap["world"].get("flags", {}), snap["world"].get("dialogue_tags", {}),
		snap.get("party", []).filter(func(n2: String) -> bool: return made.has(n2)).map(func(n2: String) -> Node: return made[n2]), snap["world"].get("gone", {}))
	var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(map_id, {"skip": made.keys(), "story": story})
	var w: Dictionary = b["world"]
	var grid: Node = w["grid"]
	for n: String in made:
		var cell: Variant = snap["creatures"][n].get("cell")
		if cell is Array:
			grid.place(made[n], Vector2i(int(cell[0]), int(cell[1])), int(made[n].get_meta("cells", 1)))
	w["party"] = []
	w["roster"] = []
	restore(w, snap, {"members": made})
	b["party"] = w["party"]
	b["nodes"] = b["nodes"] + made.values() + w.get("summons", [])
	return b


## JSON 숫자는 실수로 돌아오므로 원래 형에 맞춘다.
static func _typed(old: Variant, v: Variant) -> Variant:
	if typeof(old) == TYPE_INT:
		return int(v)
	if typeof(old) == TYPE_DICTIONARY and typeof(v) == TYPE_DICTIONARY:
		var d := {}
		for k in v:
			d[k] = _typed(old.get(k), v[k])  # 지금 없는 키(새 장비 칸·새 아이템)는 저장값 그대로 — 글자를 0으로 바꾸지 않는다
		return d
	if old == null and typeof(v) == TYPE_FLOAT and v == floorf(v):
		return int(v)  # JSON 정수(소지품 개수 등)
	return v


## 상태·수정치: 생물·노드 참조는 이름으로, 주문 인스턴스 연결은 끊고 '긴 휴식까지'로 표시한다.
static func _plain_effect(x: Dictionary) -> Dictionary:
	var y: Dictionary = _plain(x)
	var params: Dictionary = y.get("params", {})
	var inst_id: Variant = params.get("instance", y.get("instance"))
	var Sp: Variant = load("res://scripts/rules/spellcasting.gd")
	if inst_id != null and Sp.instances.has(inst_id) and SpellRestore.recastable(Sp.instances[inst_id]):
		y["recast"] = true  # 불러올 때 주문을 다시 거므로 이 항목은 버린다(나머지는 restore가 '긴 휴식까지'로 — save_extras.unlink)
	return y


## JSON으로 쓸 수 있는 값으로 바꾼다(노드 → 이름, Vector2i → [x, y]).
static func _plain(v: Variant) -> Variant:
	match typeof(v):
		TYPE_DICTIONARY:
			var d := {}
			for k in v:
				d[str(k.name) if k is Node else str(k)] = _plain(v[k])
			return d
		TYPE_ARRAY:
			return v.map(func(x: Variant) -> Variant: return _plain(x))
		TYPE_OBJECT:
			return str(v.name) if v is Node else null
		TYPE_VECTOR2I:
			return [v.x, v.y]
	return v
