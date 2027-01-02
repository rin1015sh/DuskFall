extends RefCounted
## 세계 올리기·내리기·캠프·전투 시작 연출·AI 턴·휴식·저장·불러오기.
## battle_scene.gd에서 떼어 냄(2026-12-12) — 씬 상태는 s(BattleScene)에 있다.

const MapStories := preload("res://scenes/battle/map_stories.gd")
const Roster := preload("res://scenes/battle/test_roster.gd")
const V := preload("res://scenes/battle/view3d.gd")
const MapLoader := preload("res://scripts/rules/map_loader.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const ActorView := preload("res://scenes/battle/actor_view.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const Rehearsal := preload("res://scripts/rules/rehearsal.gd")
const ReactionPrompt := preload("res://scenes/ui/reaction_prompt.gd")
const Exploration := preload("res://scripts/rules/exploration.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const FOLLOW_UP := Vector3(0, 1, 0)
const Travel := preload("res://scripts/rules/travel.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")

var s: BattleScene


func _init(scene: BattleScene) -> void:
	s = scene


## 맵 하나를 화면에 올린다(처음 시작·맵 이동 공용).
func _setup_world(b: Dictionary, map_id: String) -> void:
	s.world = b["world"]
	if not s.world.has("options"):
		s.world["options"] = {}
	s.world["options"]["difficulty"] = s.args.get("difficulty", s.world["options"].get("difficulty", "normal"))  # --difficulty=hard
	preload("res://scripts/rules/difficulty.gd").apply(s.world)
	s.party = b["party"]
	s.foes = b["foes"]
	for n: Node in [s.world["grid"], s.world["surfaces"], s.world["reactions"], s.world["turns"]]:
		s.add_child(n)
	for c: Node in s.party + s.foes + s.world.get("summons", []):
		if c.get_parent() == null:
			s.add_child(c)
		Roster.add_art(c)
	s.sorted = Node3D.new()
	s.map_view = MapView.new()
	s.add_child(s.map_view)
	Sfx.set_ambience(str(RulesDB.get_entry("map", map_id).get("art", {}).get("ambience", "")))  # 맵 환경음(art.ambience = 소리 키)
	Sfx.music.scene = s
	Sfx.music.fixed = ""
	s.add_child(s.sorted)
	if s.highlights != null and s.highlights.get_parent() == s:
		s.move_child(s.highlights, -1)
	if s.pixel != null and not s.args.has("look"):
		s.pixel.set_look(str(RulesDB.get_entry("map", map_id).get("art", {}).get("look", "ruin")))  # 화면 마감(screen_look.gd)
	s.map_view.build(s.world["grid"], s.sorted, MapLoader.load_map(map_id))
	var stories: Node = MapStories.new()  # 이야기 흔적·전투 흔적(그림만)
	s.map_view.add_child(stories)
	stories.setup(s.map_view, s.world)
	stories.set("fx", s.vfx)  # 맵을 옮길 때(처음엔 battle_scene이 vfx를 만든 뒤)
	var figures: Node3D = preload("res://scenes/battle/map_figures.gd").new()  # 굳은 사람·빛줄기·깃발로 바뀌는 하늘
	s.map_view.add_child(figures)
	figures.setup(s.map_view, s.world, s.pixel)
	var mood: Node = preload("res://scenes/battle/map_mood.gd").new()  # 구역·깃발마다 바뀌는 빛
	mood.focus = s.focus_cell
	mood.instant = s.args.has("shot") and not s.args.has("cutscene")
	s.map_view.add_child(mood)
	mood.setup(s.map_view, s.world, s.pixel)
	var movers: Node3D = preload("res://scenes/battle/map_movers.gd").new()  # 살아 있는 배경(진자·톱니·등불…)
	s.map_view.add_child(movers)
	movers.setup(s.map_view, s.world)
	var decks: Node3D = preload("res://scenes/battle/deck_view.gd").new()  # 벽 없는 위층(비계·해시계판)
	s.map_view.add_child(decks)
	decks.setup(s.map_view, s.world)
	movers.focus = func() -> Vector3: return s.cam_target
	for c: Node in s.party + s.foes + s.world.get("roster", []) + s.world.get("summons", []):
		if s.world["grid"].has_creature(c) and not s.views.has(c):
			var v: Node3D = ActorView.new()
			v.ground = s.map_view.ground_at
			v.free_pos = s._free_pos
			v.setup(c, s.world["grid"])
			s.sorted.add_child(v)
			s.views[c] = v
	var start_cell: Vector2i = s.world["grid"].cell_of(s.party[0]) if not s.party.is_empty() else s.world["grid"].size / 2
	s.cam_target = V.pos(start_cell, s.world["grid"].height(start_cell)) + FOLLOW_UP
	s._apply_camera()
	s.explore = Exploration.new()
	s.add_child(s.explore)
	s.explore.setup(s.world, s.party)
	s.explore.live = true  # 자유 탐험(턴 없이 이어 걷기 — Exploration.advance)
	if s.minimap != null:
		s.minimap.grid = s.world["grid"]


## 다른 맵으로(맵 이동·캠프). 지금 맵 상태를 맡겨 두고 파티만 데려간다.
## 페이드는 실제 플레이에서만(캡처·헤드리스 시험은 화면이 바로 보여야 한다)
func _use_fade() -> bool:
	if s.fade != null and s.args.get("fade", "") == "1":
		return true  # 캡처: --fade=1 페이드·지역 이름 보기
	return s.fade != null and not s.args.has("shot") and not s.args.has("autoplay") and DisplayServer.get_name() != "headless"


func _area_name(map_id: String) -> String:
	return UiText.name_of(RulesDB.get_entry("map", map_id).get("name", {"ko": map_id, "en": map_id}))


## 지금 세계를 내린다(맵 이동·불러오기 공용). keep: 살려 둘 생물(맵 이동의 파티) — 나머지 생물·맵 노드는 지운다.
func _teardown_world(keep: Array) -> void:
	var grid: Node = s.world["grid"]
	for c: Node in keep:
		if grid.has_creature(c):
			grid.remove(c)
	for v in s.views.values():
		v.queue_free()
	s.views.clear()
	var gone: Array = [s.world["grid"], s.world["surfaces"], s.world["reactions"], s.world["turns"], s.explore, s.map_view, s.sorted]
	for n: Node in gone + s.foes + s.world.get("summons", []) + s.party + s.world.get("roster", []) + StorySpawns.nodes(s.world) + s.world.get("departed", []):
		if is_instance_valid(n) and not n in keep:
			n.name = "old_%d" % n.get_instance_id()  # 지워지기 전에 새 세계가 올라온다 — 같은 이름이 남으면 새 생물이 "@Node@…"가 되어 저장이 깨진다
			n.queue_free()
	for id: Variant in Spellcasting.instances.keys():
		Spellcasting.end_instance(id)
	# 새 map_view의 판 번호가 옛 것과 같을 수 있다 — 빛 지도·반사·잠깐 광원을 다시 넣게 한다
	s._light_ver = -1
	s._refl_ver = -1
	if s.pixel != null:
		s.pixel.set_dyn_lights([])


func _go_camp() -> void:
	if s.world.get("at_camp", false):
		_rest("camp")  # 캠프 안에서 긴 휴식(보급품이 모자라면 부분 휴식)
		return
	if Rest.bunk(s.world, s.selected):
		_rest("camp")  # 침상이 있는 방: 캠프로 가지 않고 여기서 잔다
		return
	var why := Travel.can_go_camp(s.world, s.selected)
	if why != "":
		s._notify({"ok": false, "reason": why})
		return
	s.world["return_to"] = {"map": s.world["map_id"], "cell": [s.world["grid"].cell_of(s.selected).x, s.world["grid"].cell_of(s.selected).y]}
	s.call_deferred("_travel", Travel.camp_of(str(s.world["map_id"])), "camp_entry")


func _begin_battle() -> void:
	if s.loot_win != null:
		s.loot_win.close()
	if s.explore != null:
		s.explore.stop_all()
		s.explore.pos.clear()  # 전투는 칸 가운데에서(화면은 미끄러져 들어간다)
	s.capture._apply_cam_arg()
	s.exploring = false
	if not s.world["turns"].in_combat:
		var zone_id: String = s.args.get("zone", "")
		if zone_id == "":
			for c in s.world["grid"].all_cells():
				if not s.world["grid"].zones(c).is_empty():
					zone_id = s.world["grid"].zones(c)[0]
					break
		s.world["turns"].start_combat(zone_id)
	_combat_intro()
	s.selected = null
	s._refresh()
	s.turn_ctl._advance()


## 전투 시작 연출: 배너(기습 여부) + 소리 + 우선권 줄(초상·이니셔티브 숫자).
##   적 쪽에 기습당한 생물이 있으면 "기습!"(금빛), 파티가 기습당했으면 "기습당했다!"(붉게), 아니면 "전투 시작!".
func _combat_intro() -> void:
	var tm: Node = s.world["turns"]
	if tm.mode != "combat":
		return
	var party_surprised := false
	var foe_surprised := false
	for c: Node in tm.order:
		if c.has_condition("surprised"):
			if c.team == "party":
				party_surprised = true
			else:
				foe_surprised = true
	var key := "surprised_banner" if party_surprised else ("surprise_banner" if foe_surprised else "combat_start")
	s._flash_banner(UiText.t(key), s.init_intro.BANNER_T, S.WARN if party_surprised else S.GOLD)
	s.notify.wait_big(s.init_intro.STAY)  # 큰 알림(증원 예고·경험치)은 우선권 줄이 지나간 뒤에
	Sfx.play(Sfx.combat_start_key(s.foes))
	s.init_intro.show_order(tm.order)
	var boss := _combat_boss()
	if boss != null:
		_boss_intro(boss)


## 전투 중인 보스(살아 있는 적 중 xp_category boss·miniboss — 처음 것). 없으면 null.
func _combat_boss() -> Node:
	var tm: Node = s.world["turns"]
	if not tm.in_combat:
		return null
	for c: Node in tm.order:
		if Vfx.is_boss(c) and not c.dead and c.team != "party":
			return c
	return null


## 보스 등장: 위 큰 HP 막대 + 짧은 컷신(scene_boss.gd — 띠·다가가는 카메라·동작·이름과 한 줄)
var boss_ui: RefCounted

func _boss_intro(b: Node) -> void:
	s.boss_bar.show_boss(b)
	if s.args.has("fast") or DisplayServer.get_name() == "headless":
		return
	boss_ui = preload("res://scenes/battle/scene_boss.gd").new(s)
	boss_ui.play(b)


func _rest(kind: String) -> void:
	var r: Dictionary = Rest.short_rest(s.world, s.party) if kind == "short" else Rest.long_rest(s.world, s.party, {"tiny_hut": kind == "camp"})
	s._notify(r)
	s._refresh()
	if kind != "short" and r.get("ok", false):
		_autosave()  # 긴 휴식 뒤 자동 저장(적어 두고 부르지 않고 있었다 — 2026-12-24)


## 대화·이야기 장면·장면이 막 열리려는 참: 본 장면은 여는 순간 '봤다'고 적히므로(story_next.gd·zone_talk.gd·cutscenes.gd)
## 이때 저장하면 불러왔을 때 그 장면이 통째로 사라진다.
func _in_scene() -> bool:
	return s.dlg != null or (s.cut != null and s.cut.playing) or ["pending_dialogue", "pending_ui", "pending_travel"].any(func(k: String) -> bool: return s.world.has(k))


func _save(slot: String = "quick") -> void:
	if _in_scene() and SaveGame.can_save(s.world):
		s.notify.error(UiText.t("save_in_scene"))
		return
	if not SaveGame.can_save(s.world):
		s.notify.error(UiText.t("save_no_combat"))
		return
	var err := SaveGame.write(slot, s.world)
	if err == OK:
		s.notify.push("save", UiText.t("saved"))
	else:
		s.notify.error(UiText.t("blocked") % str(err))
	if s.save_win != null and s.save_win.visible:
		s.save_win.open(true)
	s._refresh()


## 자동 저장(맵 이동·긴 휴식·전투 승리 뒤). 시험·캡처 실행에서는 쓰지 않는다(사용자 저장을 덮지 않게).
func _autosave() -> void:
	if s.args.has("shot") or s.args.has("autoplay") or DisplayServer.get_name() == "headless" or not SaveGame.can_save(s.world):
		return
	var w: Dictionary = s.world
	while _in_scene():  # 이야기가 끝난 뒤에(그 사이 싸움이 나거나 맵을 옮기면 그쪽 자동 저장에 맡긴다)
		await s.get_tree().create_timer(0.5).timeout
		if not is_same(w, s.world) or not SaveGame.can_save(s.world):
			return
	if SaveGame.write("auto", s.world) == OK:
		s.notify.push("save", UiText.t("autosaved"))


## 이 맵에서 한 빠른 저장이 있나(패배 화면 단추) — 2026-12-11부터 다른 맵 저장도 불러올 수 있다(세계를 새로 짓는다)
## 패배 화면 [마지막 저장 불러오기]: 가장 최근 저장으로
func _defeat_load() -> void:
	if SaveGame.latest() != "":
		s.defeat_win.visible = false
		s.banner.visible = false
		_load(SaveGame.latest())


var _loading := false


func _load(slot: String = "quick") -> void:
	_load_snap(SaveGame.read(slot))


## 저장으로 세계를 새로 짓는다(어느 맵 저장이든 — 다른 맵이면 그 맵으로 간다).
func _load_snap(snap: Dictionary) -> void:
	if _loading:
		return  # 이미 불러오는 중(화면이 덮이는 사이 두 번 누름)
	if snap.is_empty() or s.busy:
		s.notify.error(UiText.t("save_bad_file") if snap.is_empty() else UiText.t("blocked") % "-")
		return  # 적 턴 연출 중에는 불러오지 않는다(진행 중인 턴이 지운 세계를 만진다)
	_loading = true
	s.args.erase("difficulty")  # 난이도는 저장된 것을 따른다(이번에 새로 시작한 게임의 난이도가 덮지 않게)
	if s.save_win != null:
		s.save_win.close()
	s.aim_ui._clear_preview()  # 전투 중 불러오기: 이전 세계의 미리보기·범위·고른 대상이 남지 않게
	s._picked.clear()
	s.banner.visible = false
	if _use_fade():
		await s.fade.cover(UiText.t("loading"))
	s.dialog_ui._close_dialogue()
	while s.close_top_window():
		pass
	_teardown_world([])
	var b := SaveGame.rebuild(snap)
	var map_id := str(s.world.get("map_id", "")) if b.is_empty() else str(b["world"]["map_id"])
	_setup_world(b, map_id)
	s.exploring = true
	s.mode = "move"
	var alive := s.party.filter(func(p: Node) -> bool: return not p.dead)
	s.selected = alive[0] if not alive.is_empty() else s.party[0]
	s.explore.leader = s.selected
	s._refresh()
	_loading = false
	s.notify.push("save", UiText.t("loaded"))
	if _use_fade():
		s.fade.reveal(_area_name(map_id))


# ---------- 대화창 ----------


func _ai_turn(c: Node) -> void:
	if not _asks_on():
		SimpleAI.take_turn(s.world, c)
		return
	var rq: Node = s.world["reactions"]
	var answers: Array = []
	var later := {}
	var order: Array = []
	for i in 12:
		var q: Dictionary = Rehearsal.probe(s.world, func() -> void: SimpleAI.take_turn(s.world, c), answers)
		order = q.get("order", [])
		if not q.has("reaction"):
			break
		var text := str(q["text"].get(UiText.lang, q["text"]["en"]))
		var choice: String
		if s.args.has("ask_answer"):
			choice = str(s.args["ask_answer"])
			print("반응 묻기: ", text.replace("\n", " / "), " → ", choice)
		else:
			if s.reaction_prompt == null:
				s.reaction_prompt = ReactionPrompt.new()
				s.ui.add_child(s.reaction_prompt)
			s._refresh()
			choice = await s.reaction_prompt.ask(text)
		answers.append(choice == "yes" or choice == "always")
		if choice == "always" or choice == "never":
			later[q["creature"]] = later.get(q["creature"], {})
			later[q["creature"]][q["reaction"]] = "auto" if choice == "always" else "off"
	rq.begin_script(answers)
	SimpleAI.take_turn(s.world, c)
	var real: Array = rq.asked.duplicate(true)
	rq.end_script()
	if s.args.has("ask_answer"):
		print("반응 묻기: 실제 실행 질문 ", real.size(), "개, 리허설과 같음 = ", real == order)
	if real != order:
		push_warning("반응 묻기: 실제 실행의 질문 순서가 리허설과 다르다 %s ≠ %s" % [str(real), str(order)])
	for who: Node in later:
		if is_instance_valid(who):
			for r: String in later[who]:
				who.reaction_settings[r] = later[who][r]


func _asks_on() -> bool:
	if s.args.has("autoplay") or s.args.get("ask", "1") == "0":
		return false
	if s.args.get("steps", "-1") != "-1" and not s.args.has("ask_answer"):
		return false  # 캡처용 자동 진행은 묻지 않는다(--ask_answer=yes|no면 답을 정해 두고 묻기 길을 시험)
	for p: Node in s.party:
		if is_instance_valid(p) and not p.dead:
			for r: String in p.known_reactions:
				if p.reaction_setting(r) == "ask":
					return true
	return false
