extends RefCounted
## 맵 데이터로 세계를 만든다(격자·표면·반응·턴 + 생물). 화면을 모른다 — 그림 메타는 표현 계층이 붙인다.
## 생물 배치(spawns): "monster" = 몬스터 ID, "companion" = {class, name}(영입 동료, 중립), 그 밖에는 ID가 클래스(시작 파티).
## 결과: {"world", "party", "foes"(적·중립 NPC 포함 비파티 생물), "nodes"}

const GridWorldScript := preload("res://scripts/rules/grid_world.gd")
const SurfaceSystemScript := preload("res://scripts/rules/surface_system.gd")
const ReactionQueueScript := preload("res://scripts/rules/reaction_queue.gd")
const TurnManagerScript := preload("res://scripts/rules/turn_manager.gd")
const MapLoader := preload("res://scripts/rules/map_loader.gd")
const Builder := preload("res://scripts/rules/character_builder.gd")
const MonsterFactory := preload("res://scripts/rules/monster_factory.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")


## opts: {"level": 시작 레벨, "monster_for": Callable(spawn id) -> 몬스터 ID(시험용 덮어쓰기),
##        "solo": 주인공만(새 게임),
##        "story": 이야기 상태(StorySpawns.story_of — 스폰 when을 판정, 없으면 빈 플래그)}
static func build(map_id: String, opts: Dictionary = {}) -> Dictionary:
	var level := int(opts.get("level", 1))
	var grid: Node = GridWorldScript.new()
	var surfaces: Node = SurfaceSystemScript.new()
	surfaces.setup(grid)
	var world := {"grid": grid, "surfaces": surfaces}
	surfaces.world_ref = world  # 물체 on_break 연결(contraptions.gd)
	var loaded := MapLoader.load_into(grid, surfaces, MapLoader.load_map(map_id))
	var rq: Node = ReactionQueueScript.new().setup(world)
	var tm: Node = TurnManagerScript.new().setup(world)
	var party: Array = []
	var others: Array = []
	var spawn_cells := {}
	var held := {}  # 조건부 스폰(when — story_spawns.gd)
	var held_off: Array = []  # 그중 지금 맵 밖
	var story: Dictionary = opts.get("story", {})
	# 생성 화면에서 만든 캐릭터(opts.leader_spec)는 파티 자리 하나를 차지한다 — 같은 클래스 자리, 없으면 첫 파티 자리
	var leader_sid := ""
	if opts.has("leader_spec"):
		for sid: String in loaded["spawns"].keys():
			var inf: Dictionary = loaded["spawn_info"].get(sid, {})
			if sid in opts.get("skip", []) or sid.ends_with("_entry") or sid == "return" or str(inf.get("monster", "")) != "" or inf.has("companion") \
					or str(inf.get("team", "party")) != "party" or RulesDB.get_entry("class", sid).is_empty():
				continue
			if leader_sid == "" or sid == str(opts["leader_spec"].get("class", "")):
				leader_sid = sid
	for sid: String in loaded["spawns"].keys():
		spawn_cells[sid] = loaded["spawns"][sid]
		if sid in opts.get("skip", []) or sid.ends_with("_entry") or sid == "return":
			continue  # 이미 있는 파티·동료(맵 이동), 들어오는 자리 표시
		if opts.get("solo", false) and leader_sid != "" and sid != leader_sid and str(loaded["spawn_info"].get(sid, {}).get("monster", "")) == "" \
				and not loaded["spawn_info"].get(sid, {}).has("companion"):
			continue  # 새 게임은 주인공 혼자 — 동료는 이야기에서 만난다
		if StorySpawns.is_gone(opts.get("story", {}), map_id, sid):
			continue  # 떠난 동료·물러난 적(story_spawns.mark_gone)
		var info: Dictionary = loaded["spawn_info"].get(sid, {})
		var c: Node
		var mid: String = info.get("monster", "")
		if opts.has("monster_for"):
			mid = opts["monster_for"].call(sid, mid)
		if mid != "":
			c = MonsterFactory.spawn(mid)
		elif info.has("companion"):
			var spec := companion_spec(info["companion"], level)
			c = Builder.build(spec)["creature"]
			c.team = "neutral"
		elif sid == leader_sid:
			var ls: Dictionary = (opts["leader_spec"] as Dictionary).duplicate(true)
			ls["level"] = level
			ls["team"] = "party"
			Builder.fill_asi(ls)
			var r: Dictionary = Builder.build(ls)
			c = r["creature"]
			if c == null:
				push_warning("생성한 캐릭터 명세가 규칙에 맞지 않아 기본 캐릭터로: %s" % str(r.get("errors", [])))
				c = Builder.build(Builder.default_spec(sid, level))["creature"]
			c.set_meta("leader", true)
		else:
			c = Builder.build(Builder.default_spec(sid, level))["creature"]
		c.name = sid
		if info.has("facing"):
			c.facing = info["facing"]
		if info.has("team"):
			c.team = info["team"]
		if info.has("faction"):
			c.faction = info["faction"]
		if info.has("dialogue"):
			c.set_meta("dialogue", info["dialogue"])
		if info.has("story_id"):
			c.set_meta("story_id", str(info["story_id"]))  # 죽으면 flags["dead_<id>"] (exploration.record_story_deaths)
		if info.has("death_flags"):
			c.set_meta("death_flags", info["death_flags"])
		if info.has("patrol"):
			c.set_meta("patrol", info["patrol"])
		if info.has("retreat"):
			c.set_meta("retreat", info["retreat"])  # 죽지 않고 물러남(retreat.gd)
		if info.get("downs", false):
			c.is_player_character = true  # 이름 있는 이웃: 0 HP면 죽지 않고 쓰러진다 — 도와 일으킬 수 있고, 싸움이 끝나면 일어난다(allies.gd)
		if info.has("name"):
			c.display_name = info["name"].duplicate()  # 화면 이름(몬스터 이름 대신 — 2026-12-18)
		if info.has("look") and c.has_meta("art"):  # 몬스터 인형 겉모습만 덮는다(수치 그대로 — 마을 사람마다 다른 옷, 2026-12-23)
			var art: Dictionary = (c.get_meta("art") as Dictionary).duplicate(true)
			var doll: Dictionary = art.get("doll", {})
			doll.merge(info["look"], true)
			art["doll"] = doll
			c.set_meta("art", art)
		if info.get("ambush", false):
			c.sneaking = true  # 매복: 숨어서 기다린다(먼저 발견하면 알아채지 못한 파티원 기습 — Stealth.ambush_surprised)
		var when: Array = StorySpawns.when_of(story, info)
		if not when.is_empty() or info.has("posts"):
			held[sid] = {"c": c, "cell": loaded["spawns"][sid], "when": when}
			if info.has("posts"):
				held[sid].merge({"posts": info["posts"], "info": info, "base": loaded["spawns"][sid]})
				loaded["spawns"][sid] = StorySpawns.dress(c, info, StorySpawns.post_of(story, info["posts"]), loaded["spawns"][sid])
				held[sid]["cell"] = loaded["spawns"][sid]
			if not StorySpawns.wanted(story, when):
				held_off.append(c)  # 플래그가 맞으면 나타난다(StorySpawns.sync)
				continue
		grid.place(c, loaded["spawns"][sid], int(c.get_meta("cells", 1)))
		var zs: PackedStringArray = grid.zones(loaded["spawns"][sid])
		if not zs.is_empty():
			c.set_meta("home_zone", zs[0])  # 구역 보상은 배치된 구역으로 센다(쫓아 나가 죽어도)
		if info.has("light"):
			# 들고 다니는 광원(횃불 등): 생물을 따라 움직인다
			grid.light_sources.append({"id": "carried_" + sid, "cell": loaded["spawns"][sid], "creature": c,
				"bright": int(info["light"]["bright"]), "dim": int(info["light"].get("dim", 0))})
		if sid == leader_sid:
			party.push_front(c)  # 만든 캐릭터가 파티 맨 앞(리더)
		else:
			(party if c.team == "party" else others).append(c)
	for wp: Dictionary in RulesDB.get_entry("map", map_id).get("waypoints", []):
		spawn_cells["wp:" + str(wp["id"])] = Vector2i(int(wp["cell"][0]), int(wp["cell"][1]))  # 빠른 이동 도착(map_reveal.gd)
	world["spawn_cells"] = spawn_cells
	world["held_spawns"] = held
	world["transitions"] = RulesDB.get_entry("map", map_id).get("transitions", []).duplicate(true)
	world["floors"] = RulesDB.get_entry("map", map_id).get("floors", []).duplicate(true)  # 층 구역(floor_links.gd)
	world["world_rect"] = RulesDB.get_entry("map", map_id).get("world_rect", []).duplicate()
	world["traps"] = loaded["traps"]
	world["plates"] = loaded.get("plates", [])
	world["secrets"] = loaded.get("secrets", [])
	load("res://scripts/rules/secrets.gd").apply_found(world)  # 맵에 찾은 것으로 적힌 숨은 통로는 처음부터 드러남
	world["examines"] = loaded["examines"]
	world["private_zones"] = RulesDB.get_entry("map", map_id).get("private_zones", []).duplicate(true)  # 무단 침입(trespass.gd)
	world["collapses"] = RulesDB.get_entry("map", map_id).get("collapses", []).duplicate(true)  # 무너지는 바닥(contraptions.gd)
	world["arenas"] = RulesDB.get_entry("map", map_id).get("arenas", []).duplicate(true)  # 보스 싸움터 장치(arena.gd)
	world["zone_rewards"] = loaded.get("zone_rewards", {})
	world["zone_marks"] = loaded.get("zone_marks", {})
	var by_id := {}
	for c: Node in party + others + held_off:
		by_id[str(c.name)] = c
	load("res://scripts/rules/encounters.gd").stock(map_id, by_id)  # 전리품(encounters.json)
	load("res://scripts/rules/loot.gd").stock(map_id, by_id, grid)  # 정체·고장 표와 이름 있는 물건(loot_tables.json)
	world["area_level"] = int(loaded.get("area_level", 1))
	world["discoveries"] = loaded.get("discoveries", [])
	world["map_id"] = map_id
	world["flag_effects"] = RulesDB.get_entry("map", map_id).get("flag_effects", []).duplicate(true)  # 세계 플래그 → 맵(quests.gd)
	load("res://scripts/rules/figures.gd").sync({"grid": grid, "map_id": map_id, "flags": story.get("flags", {}), "dialogue_tags": story.get("dialogue_tags", {}), "party": party})  # 굳은 사람 칸
	load("res://scripts/rules/floods.gd").update(world.merged({"flags": story.get("flags", {})}))  # 물에 잠긴 곳
	# 시작 소지품(BG3식 캐릭터마다): 금화는 나눠 갖고, 도구·식량은 앞 캐릭터, 치유 물약은 앞 두 명에게 1개씩
	world["stash"] = {}
	for i in party.size():
		var inv: Dictionary = party[i].inventory
		inv["gold"] = int(inv.get("gold", 0)) + 40 / party.size()
		if i == 0:
			inv.merge({"thieves_tools": 1, "trap_disarm_kit": 1, "honeyed_ham": 4})
		if i < 2:
			inv["potion_of_healing"] = int(inv.get("potion_of_healing", 0)) + 1
		# 클래스 시작 장비 중 들고 다니는 것(BG3 — 바바리안 손도끼 2·팔라딘 투창 2: 던지는 근접 무기는 원거리 칸이 아니라 소지품)
		for it: String in RulesDB.get_entry("class", str(party[i].class_id)).get("starting_equipment", {}).get("pack", []):
			inv[it] = int(inv.get(it, 0)) + 1
		# 배경의 시작 장비·금화(룰북 6단계 배경 — 2026-12-28)
		var bg := RulesDB.get_entry("background", str(party[i].background_id))
		for it: String in bg.get("equipment", []):
			inv[it] = int(inv.get(it, 0)) + 1
		inv["gold"] += int(bg.get("gold", 0))
	if RulesDB.get_entry("map", map_id).has("confiscate"):
		load("res://scripts/rules/confiscate.gd").seize(world.merged({"party": party}), str(RulesDB.get_entry("map", map_id)["confiscate"]))
	world["inspiration"] = 0
	world["xp"] = int(Progression_xp(level))
	world["party"] = party
	world["roster"] = []
	return {"world": world, "party": party, "foes": others, "nodes": [grid, surfaces, rq, tm] + party + others + held_off}


static func Progression_xp(level: int) -> int:
	return load("res://scripts/rules/levels.gd").xp_for(level)


## 동료 명세: 클래스 추천 빌드 + 이 사람만 다른 것(companion.build — 이야기 속 종족·혈통, 2026-12-23).
## 종족을 바꾸면 추천 빌드의 혈통·종족 선택은 버린다(다른 종족의 것이라 규칙에 맞지 않는다).
static func companion_spec(comp: Dictionary, level: int) -> Dictionary:
	var spec := Builder.default_spec(comp["class"], level)
	var own: Dictionary = comp.get("build", {})
	if own.has("species"):
		spec.erase("lineage")
		spec.erase("species_skill")
	spec.merge(own.duplicate(true), true)
	spec["name"] = comp["name"]
	return spec
