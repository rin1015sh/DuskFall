class_name BattleScene
extends Node3D
## 시험 맵 화면: 탐험(6단계, 실시간) → 발견·적대 행동이면 전투(4단계 최소 화면, 턴제).
## 규칙은 scripts/rules가 처리하고, 이 씬은 판정 결과를 그리고 입력을 '미리보기 → 확정'으로 넘긴다.
##
## 실행 인자(-- 뒤): --difficulty=normal|hard, --combat(탐험 없이 바로 전투), --autoplay(파티도 AI, 바로 전투), --seed=<n>, --lang=en, --fast(지연 없음),
##   --sneak(탐험: 은신 켜고 시작), --dialogue=<생물 이름>(탐험: 그 생물과 대화를 열고 시작), --goto=x,y(탐험: 리더 이동),
##   --shot=<png 경로> --frames=<n>(n프레임 뒤 캡처하고 끝), --steps=<n>(캡처 전 n턴 진행), --cam=x,y --zoom=<배율>(카메라 고정),
##   --title(캡처로 메인 메뉴 찍기 — --title_menu 아래 화면·--title_pan=<0~1>·--title_descend_at=<프레임>, main_menu.gd),
##   --select=<생물 이름> --mode=<move|attack|shove|jump|spell:<id>> --preview=x,y 또는 생물 이름(캡처할 미리보기)

const Roster := preload("res://scenes/battle/test_roster.gd")
const V := preload("res://scenes/battle/view3d.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const PIXEL_KIT_DIR := "res://assets/pixel_kit"
const ActorView := preload("res://scenes/battle/actor_view.gd")
const InputRouter := preload("res://scenes/battle/input_router.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const ReactionPrompt := preload("res://scenes/ui/reaction_prompt.gd")
const TurnOrderBar := preload("res://scenes/ui/turn_order_bar.gd")
const RespecFlow := preload("res://scenes/ui/respec_flow.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const MainMenu := preload("res://scenes/ui/main_menu.gd")
const GameSettings := preload("res://scenes/ui/game_settings.gd")
const WebIO := preload("res://scenes/ui/web_io.gd")
const TICK_SEC := 6.0
const TICK_STEP := 8  # 나눠 도는 틱: 프레임마다 생물 수
## 따라가는 카메라는 발보다 화면 40px(1단계) 위를 본다
const FOLLOW_UP := Vector3(0, 1, 0)
const FloorLinksV := preload("res://scripts/rules/floor_links.gd")
const Progression := preload("res://scripts/rules/progression.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")

const Highlights := preload("res://scenes/battle/highlights.gd")
const SceneCapture := preload("res://scenes/battle/scene_capture.gd")
const SceneAim := preload("res://scenes/battle/scene_aim.gd")
const SceneExplore := preload("res://scenes/battle/scene_explore.gd")
const SceneDialog := preload("res://scenes/battle/scene_dialog.gd")
const SceneHud := preload("res://scenes/battle/scene_hud.gd")
const StoryNext := preload("res://scripts/rules/story_next.gd")
const EpilogueScreen := preload("res://scenes/ui/epilogue_screen.gd")
const SceneFlow := preload("res://scenes/battle/scene_flow.gd")
var capture := SceneCapture.new(self)  # 캡처·연출 점검용 실행 인자(--cam·--do·--actor·--place·--shots).
var aim_ui := SceneAim.new(self)  # 대상 미리보기 → 확정(BG3 대상 막대·확률 칩·미리보기 계산).
var explore_ui := SceneExplore.new(self)  # 탐험 중 칸 행동(살펴보기·열기·함정·도약·다가가기)과 WASD 걷기.
var dialog_ui := SceneDialog.new(self)  # 대화창·판정 창(보이는 굴림)·조사·전리품·상점 창 열기.
var hud := SceneHud.new(self)  # 화면 UI 짓기·파티 초상 카드·레벨 업 표·창 열고 닫기·탐험 탭 버튼.
var flow := SceneFlow.new(self)  # 세계 올리기·내리기·캠프·전투 시작 연출·AI 턴·휴식·저장·불러오기.
const SceneTurns := preload("res://scenes/battle/scene_turns.gd")
const SceneActions := preload("res://scenes/battle/scene_actions.gd")
var turn_ctl := SceneTurns.new(self)  # 턴 진행(_advance)·수동 턴제·턴 종료·전투 WASD 한 걸음·모은 대상으로 시전.
const SceneCutscene := preload("res://scenes/battle/scene_cutscene.gd")
var cut := SceneCutscene.new(self)  # 컷신(카메라·띠·자막·빛)
var act_ui := SceneActions.new(self)  # 단축 막대 행동 고르기·실행, 칸 확정 실행, 칸 정보(우클릭), 반응·표면 이름 글.
var world: Dictionary
var party: Array = []
var foes: Array = []
var map_view: Node3D
var sorted: Node3D
var views := {}  # creature → ActorView
var camera: Camera3D
## 도트 화면(저해상도 렌더링·외곽선·디더링)
var pixel: PixelView
var _light_ver := -1  # 빛 지도 판(map_view.lighting_version)
var _refl_ver := -1  # 물 반사 판(map_view.reflect_version)
## 카메라가 바라보는 점(세계)·확대(1 = 1칸 64px). 직교 투영, 회전 없음(view3d.gd).
var cam_target := Vector3.ZERO
var cam_zoom := 0.92
var router: RefCounted
var highlights: Node3D

var selected: Node = null
var mode := "move"
## 여러 대상 고르기(BG3식): 고른 칸 목록과 그 주문 모드. Spellcasting.target_plan이 수·종류를 정한다.
var _picked: Array = []
## 상호작용 물체 강조(G 또는 화면 버튼으로 켜고 끄기 — iPad 키보드·터치)
var alt_highlight := false
var hp_btn: Button
var hl_btn: Button
var _picked_mode := ""
var cast_now_btn: Button
## 고른 행동 설명 카드(아이패드 — 마우스 올리기 툴팁 대신, BG3 콘솔식): 단축 막대 위에 고르는 동안 떠 있다
var info_card: PanelContainer
var info_title: Label
var info_body: RichTextLabel  # 용어 링크 글(살펴보기 T — term_text.gd)
var info_hint: Label
## 마지막 입력이 터치인가(터치면 자신 대상 행동도 '고르기 → 같은 칸 다시 누르기 = 실행')
var touch_ui := false
## 터치로 골라 둔 자신 대상 행동(다시 누르면 실행)
var armed_self := ""
var preview_cell := Vector2i(-1, -1)
var preview_data := {}
var busy := false

var args := {}
# UI
var ui: CanvasLayer
var round_label: Label
var order_box: HBoxContainer
var party_box: VBoxContainer
var action_box: HBoxContainer
var status_label: Label
var tooltip: PanelContainer
var tooltip_label: Label
## BG3식 대상 정보 막대(위 가운데)·커서 옆 확률
var target_panel: PanelContainer
var tp_name: Label
var tp_bar: Control  # 대상 판 HP 막대(HpBar — 따라오는 막대·피해 미리보기)
var tp_hp: Label
var tp_conds: HBoxContainer
var tp_chips: HBoxContainer
var hit_label: Label
var hit_sub: Label  # 확률 밑 작은 글(원거리 공격이 벽·지형에 가로막힘)
var info_panel: PanelContainer
var info_label: Label
var banner: Label
var init_intro: Control  # 전투 시작 우선권 줄
var boss_bar: Control  # 보스 HP 막대(검토 P2-10)
var level_win: Control  # 레벨 업 창(처음 열 때 만든다)
var reaction_prompt: ReactionPrompt = null
var turn_btn: Button  # 수동 턴제 켜고 끄기(T — 미니맵 아래)
var manual_on := false  # 수동 턴제 중(적이 알아채 진짜 전투가 되면 끈다)  # 반응 묻기 팝업(처음 물을 때 만든다)
var _frames := 0
# 탐험
var explore: Node
var exploring := false
var _tick_acc := 0.0
var follow := true
## 로그: 전투 중에는 보이고, 탐험 중에는 L 키로 켤 때만(BG3처럼 화면을 비움)
var fade: CanvasLayer  # 화면 전환 페이드 + 지역 이름(scenes/ui/screen_fade.gd)
var epilogue_win: CanvasLayer  # 에필로그 화면(결말 깃발이 서고 대화가 끝나면 — 캡처 --epilogue=<장 번호>)
var defeat_win: Control  # 패배 화면(scenes/ui/defeat_screen.gd)
var save_win: Control  # 저장·불러오기 창(scenes/ui/save_window.gd)
var notify: Control  # 화면 알림(획득·경험치·레벨 업·일지·실패 이유 — scenes/ui/notify_feed.gd)
var _gained: Array = []  # 이번 프레임에 얻은 아이템(소리 한 번)
var _lvl_noted: Dictionary = {}  # 레벨 업 가능 알림을 낸 캐릭터 → 그때 레벨
var _journal_sig := ""
var dlg: RefCounted = null
var dlg_panel: PanelContainer
var dlg_text: RichTextLabel
var dlg_portrait: TextureRect  # 대화 상대 초상
var dlg_me: TextureRect  # 말하는 파티원 작은 초상
var dlg_me_name: Label
var dlg_options: VBoxContainer
var dlg_use_insp: CheckBox
var hotbar: Control
var sheet: Control
var spellbook: Control
var journal: Control  # 퀘스트 일지(J)
var map_win: Control  # 큰 지도(M — 길잡이 지점 빠른 이동)
var minimap: Control
var vfx: Node2D
var debug_panel: Control  # 디버그 패널(scenes/ui/debug_panel.gd — F1·DBG 단추)


func _ready() -> void:
	_parse_args()
	get_viewport().size_changed.connect(_on_viewport_resized)
	GameSettings.apply()  # 저장된 설정(언어·소리·화면) — --lang 인자가 앞선다
	if args.has("lang"):
		UiText.lang = str(args["lang"])
	Dice.set_seed(int(args.get("seed", "7")))
	WebIO.request_persist()  # 웹: 브라우저가 저장소를 함부로 지우지 않게(사파리 ITP)
	var map_id: String = args.get("map", "")
	var picked := false
	var snap: Dictionary = SaveGame.read(str(args["load"])) if args.has("load") else {}  # --load=<칸>: 저장으로 시작(시험·캡처)
	if map_id == "" and snap.is_empty():
		# 메인 메뉴(이어하기·새 게임 → 난이도·불러오기·설정·제작진) — 캡처·헤드리스면 건너뜀(--title이면 메뉴를 찍는다)
		if args.has("title") or DisplayServer.get_name() != "headless" and not args.has("shot") and not args.has("autoplay") and not args.has("combat"):
			var layer := CanvasLayer.new()
			layer.layer = 100
			add_child(layer)
			var ts: Control = MainMenu.new()
			ts.difficulty = str(args.get("difficulty", "normal"))
			ts.cap = args
			layer.add_child(ts)
			var pick: Dictionary = await ts.chosen
			picked = true
			layer.queue_free()
			map_id = str(pick.get("map", ""))
			snap = pick.get("snap", {})
			if pick.has("difficulty"):
				args["difficulty"] = pick["difficulty"]
			if pick.has("new_game"):
				args["tutorial"] = "1" if pick.get("tutorial", false) else "0"
		else:
			map_id = "ashbrook_vale"
	if not snap.is_empty():
		map_id = str(snap["world"].get("map_id", "ashbrook_vale"))
	# 새 게임: 캐릭터 생성 화면(BG3식) → 만든 캐릭터가 파티 리더 자리에. 캡처·헤드리스·--create=0·불러오기면 건너뜀
	var leader: Dictionary = {}
	if snap.is_empty() and DisplayServer.get_name() != "headless" and not args.has("shot") and not args.has("autoplay") and not args.has("combat") \
			and str(args.get("create", "1")) != "0":
		leader = await _create_character()
	elif args.has("create_demo"):
		leader = load("res://scenes/ui/character_creation.gd").demo_spec()  # 캡처: 예시 캐릭터를 리더로
	var loading: CanvasLayer = null  # 메뉴·생성 화면이 멈춘 채로 보이지 않게 맵을 짓기 전에 덮는다(scene_hud의 페이드가 이어받음)
	if (picked or not leader.is_empty()) and not args.has("shot"):
		loading = preload("res://scenes/ui/screen_fade.gd").loading_layer(self)
		for i in 2:
			await get_tree().process_frame
	var b := SaveGame.rebuild(snap) if not snap.is_empty() else Roster.build(map_id, int(args.get("level", "1")), str(args.get("monster", "goblin_warrior")), leader, picked or args.has("tutorial"))  # --monster=<id>: test_arena 고블린 자리
	if snap.is_empty() and args.has("tutorial"):
		preload("res://scripts/rules/tutor.gd").begin(b["world"], str(args["tutorial"]) != "0")  # 배움 카드
	camera = Camera3D.new()
	camera.projection = Camera3D.PROJECTION_ORTHOGONAL
	camera.near = 1.0
	camera.far = V.CAM_DIST * 2.0
	RenderingServer.set_default_clear_color(Color("0c0b0e"))
	add_child(camera)
	camera.make_current()
	_setup_pixel()
	router = InputRouter.new()
	router.cell_at = func(pos: Vector2) -> Vector2i: return _pick(pos)
	router.preview.connect(aim_ui._on_preview)
	router.confirm.connect(aim_ui._on_confirm)
	router.info.connect(act_ui._on_info)
	router.pan.connect(func(delta: Vector2) -> void:
		follow = false
		cam_target -= V.pan_delta(delta, cam_zoom))
	router.zoom.connect(_on_zoom)
	router.cancel.connect(_cancel_mode)
	EventBus.on_enter_tile.connect(func(c: Object, cell: Vector2i) -> void:
		if views.has(c):
			views[c].sync()
			if c == selected and not c.get("flying"):
				var g: Node = world["grid"]
				Sfx.play(Sfx.step_key(g.material(cell), g.surface_id(cell))))  # 고른 캐릭터 발걸음만(파티 넷이 다 내면 시끄럽다)
	highlights = Highlights.new()
	highlights.scene = self
	flow._setup_world(b, map_id)
	add_child(highlights)
	vfx = Vfx.new()
	vfx.scene = self
	if args.has("shot"):
		vfx.fixed_dt = 1.0 / 30.0
	add_child(vfx)
	map_view.get_node("map_stories").set("fx", vfx)
	# 반응 기본(2026-12-05, BG3식): 슬롯을 쓰는 반응 주문(방패·주문 방해·지옥의 질책 등)은 매번 묻기, 나머지는 자동.
	# --ask=0이면 모두 자동, --ask=all이면 기회 공격 말고 모두 묻기(묻기 팝업은 적 턴을 리허설로 미리 돌려 찾는다 — _ai_turn).
	for c: Node in party:
		for r: String in c.known_reactions:
			if c.reaction_settings.has(r):
				continue
			var lv := int(RulesDB.get_entry("spell", r).get("level", 0))
			var ask_all: bool = args.get("ask", "1") == "all" and r != "opportunity_attack"  # --ask=all: 기능 반응도 묻기(시험용)
			c.reaction_settings[r] = "ask" if (lv > 0 and args.get("ask", "1") != "0") or ask_all else "auto"
	hud._build_ui()
	if loading != null:
		loading.queue_free()
	EventBus.on_item_gained.connect(_on_item_gained)  # 화면 알림(메서드라 장면이 사라지면 저절로 끊긴다)
	EventBus.on_xp_gained.connect(_on_xp_gained)
	EventBus.on_bark.connect(_on_bark)
	EventBus.on_wave.connect(_on_wave)
	EventBus.on_regard.connect(_on_regard)
	add_child(preload("res://scenes/battle/town_life.gd").new(self))  # 마을 사람들의 하루·머리 위 말·종
	if args.has("boss"):  # 캡처: --boss=<생물 이름> 그 적을 보스로(보스 등장·막대 점검 — 검토 P2-10)
		for f: Node in foes:
			if f.name == args["boss"]:
				var m: Dictionary = f.get_meta("monster", {}).duplicate()
				m["xp_category"] = "boss"
				f.set_meta("monster", m)
	if args.has("combat") or args.has("autoplay"):
		flow._begin_battle()
		return
	exploring = true
	selected = party[0]
	if args.has("sneak"):
		explore.set_sneak(selected, true)
	if args.has("goto"):
		var gp: PackedStringArray = args["goto"].split(",")
		explore.move_to(selected, Vector2i(int(gp[0]), int(gp[1])))
	_refresh()
	if flow._use_fade():
		fade.reveal(flow._area_name(map_id))
	if args.has("turn_mode"):
		# 캡처·시험용: --turn_mode=1 수동 턴제로 시작(--turn_mode=2면 켰다가 바로 끔)
		turn_ctl._toggle_turn_mode()
		print("수동 턴제: ", world["turns"].mode, " 차례 ", world["turns"].current_group().size(), "명")
		if args["turn_mode"] == "2":
			turn_ctl._toggle_turn_mode()
			print("수동 턴제 끔: ", world["turns"].mode, " 탐험 ", exploring)
	if args.has("walk"):
		# 캡처용: --walk=x,y 자유 탐험으로 그 칸(찍은 점 = 칸 안 0.3, 0.7)까지 걷기 시작(--frames로 걷는 중을 찍는다)
		var wp: PackedStringArray = args["walk"].split(",")
		explore.take_lead(selected)
		explore.walk_to(selected, Vector2i(int(wp[0]), int(wp[1])), Vector2(float(wp[0]) + 0.3, float(wp[1]) + 0.7))
	if args.has("levelup"):
		for cid: String in str(args["levelup"]).split(","):
			world["xp"] = 999999  # 시험용: --levelup=클래스,클래스(고른 캐릭터를 그 클래스로 레벨 업 — 멀티클래스 확인)
			var ex: Dictionary = {} if selected.class_levels.has(cid) else Progression.new_class_extra(selected, cid)
			Progression.level_up(world, selected, cid, ex)
	if args.has("defeat_win"):
		defeat_win.open(SaveGame.latest() != "")  # 캡처용: --defeat_win 패배 화면
	if args.has("give"):
		for it: String in str(args["give"]).split(","):
			Interact.gain(world, it, 1, selected)  # 시험용: --give=아이템,아이템(획득 알림도 뜬다)
	if args.has("xp"):
		Progression.award(world, int(args["xp"]), "시험")  # 시험용: --xp=<경험치>(알림·레벨 업 가능 알림 확인)
	if args.has("level_win"):
		# 캡처용: --xp=<n> --level_win[=<클래스>] [--level_step=<단계>] [--level_mc] — 레벨 업 창을 열어 둔다
		hud._open_level_up()
		if level_win != null and str(args["level_win"]) not in ["", "true", "1"]:
			level_win._set_class(str(args["level_win"]))
		if level_win != null and args.has("level_sub"):  # --level_sub=<하위 직업 id>
			level_win.picks["subclass"] = str(args["level_sub"])
			level_win._choices = load("res://scripts/rules/level_up_plan.gd").choices(level_win.c, str(level_win.picks["class"]), str(args["level_sub"]))
			for ch: Dictionary in level_win._choices:
				level_win.picks["choices"][ch["id"]] = ch["default"]
			level_win._refresh()
		if level_win != null and args.has("level_step"):
			level_win._goto(str(args["level_step"]))
		if level_win != null and args.has("level_mc"):  # --level_mc = 멀티클래스 고르기 창
			level_win.toggle_multiclass()
	if args.has("notify_err"):
		notify.error(str(args["notify_err"]))  # 캡처용: --notify_err=<글>(가운데 실패 글)
	if args.has("equip"):
		for it: String in str(args["equip"]).split(","):
			Equipment.equip(world, selected, it)  # 시험용: --equip=아이템,아이템(소지품에 있어야)
		_refresh.call_deferred()
	if args.has("plate"):
		dialog_ui.plate("", RulesDB.get_entry("plate", str(args["plate"])))  # 캡처: 일러스트 자리(plate_view.gd)
	if args.has("sheet"):
		if str(args["sheet"]) == "party":
			sheet.view_mode = "party"  # 캡처용: --sheet=party
		sheet.show_for(world, selected)
		if args.has("craft"):
			sheet.CraftWindow.open.call_deferred(sheet)
		if args.has("card"):
			sheet.open_card.call_deferred(str(args["card"]))  # 캡처용: --sheet=1 --card=<아이템>(세부 카드 — 장착 전후 모습)
	if args.has("loot"):
		dialog_ui.open_first_loot.call_deferred(str(args["loot"]))  # 캡처용: --loot=1(가장 가까운 상자) 또는 --loot=<아이템,…>(그 물건을 담아 연다)
	if args.has("flags"):
		# 캡처·시험용: --flags=플래그,플래그 세계 플래그를 켜고 맵 flag_effects 적용, --journal=1 일지 창
		if not world.has("flags"):
			world["flags"] = {}
		for fl: String in str(args["flags"]).split(","):
			world["flags"][fl] = true
		load("res://scripts/rules/quests.gd").apply_flags(world)
		_refresh()  # 플래그로 나타난 인물의 그림(story_spawns)
	if args.has("journal"):
		hud._toggle_journal()
		journal._pick(str(args["journal"]).trim_prefix("1"))  # --journal=people·news·names·<퀘스트>
	if args.has("map_win"):
		map_win.toggle()  # 캡처: --map_win=1 큰 지도
	if args.has("spellbook"):
		var bi := int(str(args["spellbook"])) if str(args["spellbook"]).is_valid_int() else 0
		selected = party[clampi(bi, 0, party.size() - 1)]
		selected.inventory["spell_scroll_magic_missile"] = 1  # 시험용: 배우기 단추가 보이게
		for sid: String in str(args.get("fav", "")).split(",", false):
			load("res://scripts/rules/actions.gd").toggle_favorite(selected, sid)  # 시험용: 즐겨찾기 별
		_refresh()
		spellbook.show_for(world, selected)
	if args.has("recruit"):
		capture._capture_recruit()  # 시험: --recruit=id,id 그 동료를 영입한 채로 시작
	if args.has("camp"):
		flow._go_camp()
	if args.has("shop"):
		dialog_ui._open_shop(args["shop"], str(args.get("pick", "")))
	if args.has("roll"):
		dialog_ui._visible_roll(selected, "dex", "sleight_of_hand", 15, dialog_ui._skill_name("sleight_of_hand"), func(_r: Dictionary) -> void: pass)
		if args["roll"] == "fail":
			Dice.force([2])
			_roll_ctx["result"] = Interact.visible_check(world, selected, "dex", "sleight_of_hand", 15)
			world["inspiration"] = 1
			dialog_ui._draw_roll()
		elif args["roll"] == "anim":
			# 캡처용: 주사위가 구르는 중(--frames로 고름)
			_roll_ctx["result"] = Interact.visible_check(world, selected, "dex", "sleight_of_hand", 15)
			_roll_ctx["rolling"] = true
			dialog_ui._draw_roll()
	if args.has("steal"):
		dialog_ui.open_steal(args["steal"])
	if args.has("dialogue"):
		for o: Node in foes:
			if o.name == args["dialogue"]:
				dialog_ui._open_dialogue(o.get_meta("dialogue", ""), o)
	if args.has("preview"):
		var pp: PackedStringArray = args["preview"].split(",")
		aim_ui._show_preview(Vector2i(int(pp[0]), int(pp[1])))
	capture._apply_cam_arg()
	for q in String(args.get("collapse", "")).split(",", false):  # 캡처: --collapse=<무너짐 id,…>
		preload("res://scripts/rules/contraptions.gd").collapse(world, q)
		map_view.refresh()
	if args.has("cutscene"):  # 캡처: --cutscene=<id> [--cut_step=<n>]
		cut.play(RulesDB.get_entry("cutscene", str(args["cutscene"])))
	_check_combat()
	if args.has("load_now"):
		await get_tree().create_timer(float(args.get("load_wait", "0"))).timeout
		flow._load(str(args["load_now"]))  # 시험·캡처: --load_now=<칸> 시작한 뒤 그 저장을 불러오기(다른 맵이면 세계를 새로 짓는다)


## 캐릭터 생성 화면을 띄우고 완료를 기다린다 → 명세(spec, 외형 포함)
func _create_character() -> Dictionary:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	var cc: Control = load("res://scenes/ui/character_creation.tscn").instantiate()
	layer.add_child(cc)
	var spec: Dictionary = await cc.created
	layer.queue_free()
	return spec


func _travel(to: String, spawn: String) -> void:
	world.erase("pending_travel")
	to = Travel.target(to, spawn, world)  # 캠프 떠나기 → 들어오기 전 맵
	if flow._use_fade():
		await fade.cover(UiText.t("loading"))
	dialog_ui._close_dialogue()
	var carry := Travel.leave(world)
	flow._teardown_world(party + world.get("roster", []))
	var b := Travel.enter(to, party, carry, spawn)
	flow._setup_world(b, to)
	exploring = true
	mode = "move"
	selected = party[0]
	world["at_camp"] = RulesDB.get_entry("map", to).get("camp", false)  # BG3: 캠프에 와도 쉬지 않는다 — 캠프에서 긴 휴식 단추로(2026-12-11)
	_refresh()
	preload("res://scripts/rules/pacing.gd").announce(world)
	flow._autosave()  # BG3: 지역을 옮기면·긴 휴식하면 자동 저장
	if flow._use_fade():
		fade.reveal(flow._area_name(to))


## 탐험 중 전투가 시작됐으면(발견·적대 행동) 턴제로 넘어간다.
## 자유 탐험: 화면이 따를 연속 위치(탐험 중 live일 때만 — 전투면 null → 칸 가운데)
func _free_pos(c: Node) -> Variant:
	if not exploring or explore == null or not explore.live or world["turns"].in_combat:
		return null
	return explore.pos_of(c)


func _check_combat() -> void:
	if exploring and not world["turns"].in_combat and Rest.party_wiped(party) and not defeat_win.visible:
		defeat_win.open(SaveGame.latest() != "")  # 탐험 중 전멸(함정·낙하) — 게임 오버(감사 D-17)
	if exploring and world.has("pending_travel") and not world["turns"].in_combat:
		var pt: Dictionary = world["pending_travel"]
		world.erase("pending_travel")
		call_deferred("_travel", pt["to"], pt["spawn"])
		return
	if world.has("pending_ui") and dlg == null:
		var pu: Dictionary = world["pending_ui"]
		world.erase("pending_ui")
		if pu.has("shop"):
			dialog_ui._open_shop(pu["shop"])
		elif pu.has("table"):
			dialog_ui._open_table(str(pu["table"]))
		elif pu.has("gate_day"):
			preload("res://scenes/ui/gate_day_view.gd").open(self, str(pu["gate_day"]))
			return
		elif pu.has("lost_day"):
			preload("res://scenes/ui/lost_day_view.gd").open(self)
			return
		elif pu.has("respec") and is_instance_valid(pu["respec"]):
			RespecFlow.open(self, world, pu["respec"], _refresh)
	if epilogue_win != null or cut.playing:
		return
	if exploring and dlg == null and not world["turns"].in_combat and cut.check():
		return
	if exploring and dlg == null and EpilogueScreen.Epilogue.due(world):
		Sfx.music.fixed = "ending"
		epilogue_win = EpilogueScreen.open(self, world, int(args.get("epilogue", "0")))
		return
	if exploring and dlg == null:
		StoryNext.check(world)  # 이어지는 장면(on_flags — 해시계탑 꼭대기)
	if exploring and world.has("pending_dialogue") and dlg == null and not world["turns"].in_combat:
		var pd: Dictionary = world["pending_dialogue"]
		world.erase("pending_dialogue")
		if pd.get("speaker") != null and pd["speaker"] in party:
			selected = pd["speaker"]
		if pd["id"] != "":
			dialog_ui._open_dialogue(pd["id"], pd["npc"])
	if exploring and world["turns"].in_combat and not dialog_ui.last_words():
		dialog_ui._close_dialogue()
		flow._begin_battle()


func _parse_args() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else "true"


## 도트 화면(pixel_view.gd): --pixel=<1도트 px>(0 = 끔), --pixel_ss=<초표본>, --pixel_palette=0이면 색 줄이기 끔,
## 외곽선은 화면 마감(--look, 기본 ruin = 켬, 2026-12-19)을 따르고 --pixel_outline=0/1로 덮어씀
func _setup_pixel() -> void:
	pixel = PixelView.new()
	pixel.scale_px = int(args.get("pixel", str(pixel.scale_px)))
	pixel.ss = maxi(1, int(args.get("pixel_ss", str(pixel.ss))))
	pixel.palette = args.get("pixel_palette", "0") != "0"
	pixel.look = str(args.get("look", "ruin"))  # 화면 마감(screen_look.gd — ruin 기본, dusk 옛 해질녘)
	pixel.outline = args.get("pixel_outline", "1") != "0"
	pixel.outline_fixed = args.has("pixel_outline")
	pixel.lighting = args.get("pixel_light", "1") != "0"  # 화면에 씌우는 빛과 그림자(--pixel_light=0이면 끔)
	if args.has("grade"):
		pixel.grade_override = float(args["grade"])  # 해질녘 보정 세기(--grade=0이면 끔 — 비교용)
	pixel.reflection = args.get("pixel_reflect", "1") != "0"  # 물 반사 거울 카메라(--pixel_reflect=0이면 끔)
	MapView.reflect_doubles = pixel.reflection
	MapView.wall_style = str(args.get("wall_style", "mix"))  # 벽 세우는 방식(scenes/battle/wall_styles.gd — mix·a·tall)
	add_child(pixel)
	pixel.setup(camera)
	# 도트 화면이면 키트 그림도 도트 변환본(assets/pixel_kit — tools/pixelize_kit.py), --pixel_art=0이면 원본 그대로
	DungeonKit.art_dir = PIXEL_KIT_DIR if pixel.scale_px > 0 and args.get("pixel_art", "1") != "0" else ""
	Kit3D.wind = str(args.get("wind", "1")) != "0"  # --wind=0: 바람 끔(비교·캡처용)
	MapView.art_dots = 32.0 if DungeonKit.art_dir != "" else 0.0
	# 캐릭터 도트 그림(컷아웃 뼈대를 도트 해상도로, 3단 음영): 도트 화면 기본, --pixel_chars=0이면 매끈한 그림
	preload("res://scenes/battle/cutout_rig.gd").pixel = pixel.scale_px > 0 and args.get("pixel_chars", "1") != "0"
	# 간이 3D 인형(위에서 본 입체 캐릭터, doll_rig.gd): 도트 캐릭터 기본, --doll=0이면 옛 컷아웃 평면 그림
	preload("res://scenes/battle/doll_rig.gd").enabled = args.get("doll", "1") != "0"


## 지붕 걷기(map_buildings): 파티 편, 전투 중이면 싸우는 이 모두의 칸 + 마우스 칸
func _update_roofs(delta: float) -> void:
	var who: Array = []
	var fight: bool = world["turns"].in_combat
	for c: Node in views.keys():
		if not c.dead and (c.team == "party" or fight and views[c].visible):
			who.append(world["grid"].cell_of(c))
	if args.has("room"):  # 캡처용 --room=x,y: 그 칸에 누가 있는 것처럼(지붕 걷기·가리는 벽 낮추기)
		who.append(Vector2i(int(str(args["room"]).get_slice(",", 0)), int(str(args["room"]).get_slice(",", 1))))
	map_view.bld_b.forced = str(args.get("roofs", ""))  # 캡처용 --roofs=open·closed
	var m := get_viewport().get_mouse_position()
	var hover := Vector2i(-1, -1)
	if not args.has("shot"):
		hover = map_view.bld_b.hover_cell(camera.project_ray_origin(m), camera.project_ray_normal(m))
	map_view.bld_b.update(delta, who, hover)


## 화면 점 → 칸(카메라 광선이 처음 닿는 칸 기둥)
func _pick(screen: Vector2) -> Vector2i:
	_apply_camera()
	var ro := camera.project_ray_origin(screen)
	var rd := camera.project_ray_normal(screen)
	var cell: Vector2i
	if map_view != null and map_view.natural != null:
		# 자연 지형: 그려진 비탈 높이로 고른다(규칙 정수 높이 기둥으로 고르면 비탈에서 이웃 칸이 잡혀 클릭이 씹혔다)
		cell = V.pick_drawn(world["grid"], ro, rd, map_view.ground_at, _pick_tall(), _pick_top())
	else:
		cell = V.pick(world["grid"], ro, rd, _pick_tall())
	if map_view != null and map_view.bld_b != null:
		cell = map_view.bld_b.stair_at(cell)  # 벽에 기대 그려진 계단 → 계단 칸
	# 찍은 점(칸 안 실수 좌표 — 자유 탐험에서 그 자리에 선다): 그 칸 바닥 높이 평면과 광선이 만나는 곳
	var h := float(world["grid"].height(cell)) if world["grid"].in_bounds(cell) else 0.0
	if map_view != null and world["grid"].in_bounds(cell):
		h = map_view.ground_at(Vector2(cell) + Vector2(0.5, 0.5))
	_last_point = Vector2(cell) + Vector2(0.5, 0.5)
	if absf(rd.y) > 0.001:
		var hit := ro + rd * ((h - ro.y) / rd.y)
		var q := Vector2(hit.x, hit.z - 0.18)
		if Vector2i(floori(q.x), floori(q.y)) == cell:
			_last_point = q
	return cell


## 칸 고르기 광선을 시작할 높이(맵에서 가장 높은 칸 윗면 + 서 있는 그림) — 맵마다 한 번 잰다.
var _pick_top_v := -INF
var _pick_top_grid: Node = null
func _pick_top() -> float:
	var g: Node = world["grid"]
	if _pick_top_grid != g:
		_pick_top_grid = g
		_pick_top_v = 0.0
		for c: Vector2i in g.all_cells():
			_pick_top_v = maxf(_pick_top_v, V.cell_top(g, c))
		_pick_top_v += 1.5
	return _pick_top_v


## 칸 고르기용 서 있는 그림 높이: 산 생물 1.2, 상자·문처럼 손댈 수 있는 물체 0.7, 시체 0.3(유닛).
func _pick_tall() -> Dictionary:
	var g: Node = world["grid"]
	var tall := {}
	for c: Vector2i in g.objects:
		var o: Dictionary = g.objects[c]
		if o.has("loot") or o.has("lock") or o.has("door") or o.has("contents") or o.has("stair") or o.get("blocks_movement", true):
			tall[c] = 0.7
	for cr: Node in g.creatures():
		if views.has(cr) and not views[cr].visible:
			continue
		for oc: Vector2i in g.occupied_cells(cr):
			tall[oc] = maxf(float(tall.get(oc, 0.0)), 0.3 if cr.dead else 1.2)
	return tall


## 마지막으로 찍은 점(칸 좌표 실수)
var _last_point := Vector2.ZERO


## 카메라 자세·직교 크기를 cam_target·cam_zoom에 맞춘다.
func _apply_camera() -> void:
	# 카메라가 보는 점은 맵 안으로(맵 밖 둘레 지형 너머의 빈 곳이 보이지 않게)
	if world.has("grid") and world["grid"] != null:
		# 층이 있는 맵(floor_links.gd): 고른 캐릭터가 선 층(또는 바깥 본 지역) 안으로
		var vr := Rect2i(Vector2i.ZERO, world["grid"].size)
		var inside := false
		var vc := Vector2i(-1, -1)
		if selected != null and (world.has("floors") and not world["floors"].is_empty() or not world.get("world_rect", []).is_empty()):
			# 캡처(--cam)는 카메라 자리의 층을 본다
			vc = Vector2i(floori(cam_target.x), floori(cam_target.z)) if args.has("cam") or cut.playing else world["grid"].cell_of(selected)
			vr = FloorLinksV.view_rect(world, vc)
			inside = true  # 층 안이면 층 구역 밖을 도트 빛 층이 검게 가린다
		var in_floor: bool = inside and not FloorLinksV.floor_of(world, vc).is_empty()
		var over: Dictionary = FloorLinksV.floor_of(world, vc).get("over", {}) if in_floor else {}  # 건물 위층(house_plans.gd): 제자리에 겹쳐 그린다
		_set_view_box(Rect2(vr).grow(-0.18) if not over.is_empty() else Rect2(_cut_south(vr)) if in_floor else Rect2())  # 본 지역 밖은 둘레 그림이 덮는다(map_surround)
		if pixel != null:
			pixel.set_backdrop(Vector2i(int(over.get("dx", 0)), int(over.get("dy", 0))))
		if map_view != null and map_view.bld_b != null:
			map_view.bld_b.view = over
		cam_target.x = clampf(cam_target.x, float(vr.position.x), float(vr.end.x))
		cam_target.z = clampf(cam_target.z, float(vr.position.y), float(vr.end.y))
	camera.transform = V.camera_transform(cam_target + (vfx.shake_offset() if vfx != null else Vector3.ZERO))
	# 도트 화면은 확대를 단계로 끊는다(그림 1도트 = 화면 정수 칸 — pixel_view.ZOOM_STEPS)
	var z := PixelView.snap_zoom(cam_zoom) if pixel != null and pixel.scale_px > 0 else cam_zoom
	camera.size = V.ortho_size(get_viewport().get_visible_rect().size.y, z)


## 층 안(동굴·지하실·건물 안)이면 그 칸 구역 밖을 그리지 않는다: 지형·벽·소품 셰이더는 전역 값 view_box로 자르고
## (view_clip.gdshaderinc), 남는 것(인형·효과)은 도트 빛 층이 검게 가린다. 빈 구역 = 끔.
var _view_box := Rect2(0, 0, -1, -1)


## 층 구역 남쪽 끝의 벽·바위(막힘)뿐인 줄은 그리지 않는다(남쪽 벽을 걷어 낸 단면 — 방 맨 아래 줄을 가리지 않게)
var _cut_cache := {}


func _cut_south(r: Rect2i) -> Rect2i:
	if _cut_cache.has(r):
		return _cut_cache[r]
	var g: Node = world["grid"]
	var out := r
	while out.size.y > 1:
		var y := out.end.y - 1
		var all_wall := true
		for x in range(out.position.x, out.end.x):
			if not g.has_flag(Vector2i(x, y), "wall") and not g.has_flag(Vector2i(x, y), "impassable"):
				all_wall = false
				break
		if not all_wall:
			break
		out.size.y -= 1
	_cut_cache[r] = out
	return out


## 빛 대본(map_mood)이 보는 칸: 고른 캐릭터, 컷신·캡처(--cam)에서는 카메라 자리
func focus_cell() -> Vector2i:
	if selected != null and is_instance_valid(selected) and world["grid"].has_creature(selected) and not cut.playing and not args.has("cam"):
		return world["grid"].cell_of(selected)
	return Vector2i(floori(cam_target.x), floori(cam_target.z))


func _set_view_box(r: Rect2) -> void:
	if r == _view_box:
		return
	_view_box = r
	var b := Vector4(r.position.x, r.position.y, r.end.x, r.end.y) if r.size.x > 0 else Vector4(0, 0, -1, -1)
	RenderingServer.global_shader_parameter_set("view_box", b)
	if pixel != null:
		pixel.set_view_box(r)


func _on_zoom(factor: float, _at: Vector2) -> void:
	cam_zoom = clampf(cam_zoom * factor, 0.45, 2.2)


func _input(event: InputEvent) -> void:
	if flow.boss_ui != null and flow.boss_ui.input(event):
		get_viewport().set_input_as_handled()
		return
	if cut.input(event):
		if not event is InputEventMouse and not event is InputEventScreenTouch:  # 누르기는 건너뛰기 단추도 받아야 한다
			get_viewport().set_input_as_handled()
		return
	# 마지막 입력 장치(터치·진짜 마우스)만 기록한다 — 이벤트는 소비하지 않는다
	if event is InputEventScreenTouch:
		touch_ui = true
	# 맵에서 시작한 손가락의 끌기·떼기는 창 위로 넘어가도 맵이 받는다(창이 가져가면 터치 기록이 남아 다음 터치가 핀치로 잡혔다)
	if router != null and (event is InputEventScreenDrag or (event is InputEventScreenTouch and not event.pressed)) \
			and router.tracking(event.index):
		router.handle(event, Time.get_ticks_msec())
		get_viewport().set_input_as_handled()
		return
	if event is InputEventScreenTouch:
		pass
	elif event is InputEventMouseMotion and event.device != InputEvent.DEVICE_ID_EMULATION and event.relative.length() > 0.5:
		touch_ui = false


func _unhandled_input(event: InputEvent) -> void:
	if cut.playing:
		return
	if router == null: return  # 시작 화면·캐릭터 생성 중(_ready가 기다림) — 맵이 아직 없다
	if level_win != null and level_win.visible:
		return  # 레벨 업 창이 떠 있는 동안 맵 입력 없음(Esc는 창이 받는다)
	if (defeat_win != null and defeat_win.visible) or (fade != null and fade.is_busy()):
		return  # 패배 화면·전환 페이드 중엔 맵 입력 없음
	if debug_panel != null and debug_panel.picking(event):
		return  # 디버그 패널: 함정·장치 놓을 칸 찍기
	if event is InputEventKey and event.pressed:
		# 자리 키로 판정: 아이패드 키보드가 한글 입력 상태면 keycode가 'ㅑ' 등으로 와서 I·K가 안 먹는다
		var key: Key = event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode
		var pan := {KEY_LEFT: Vector2(-40, 0), KEY_RIGHT: Vector2(40, 0), KEY_UP: Vector2(0, -40), KEY_DOWN: Vector2(0, 40)}
		if not exploring and key in [KEY_W, KEY_A, KEY_S, KEY_D]:
			# 전투 중 WASD = 키 한 번에 1칸 걷기(사용자 결정 2026-11-30, 이동력 소모·기회 공격은 클릭 이동과 같다).
			# 다른 WASD 키를 같이 누르고 있으면 대각선. 길게 눌러 되풀이되는 입력은 버린다(실수로 위협 범위에 들어가지 않게). 화면 이동은 방향키.
			if not event.echo:
				turn_ctl._combat_step(key)
			return
		if pan.has(key):
			follow = false
			cam_target += V.pan_delta(pan[key], cam_zoom)
		elif key == KEY_I or key == KEY_C:
			hud._toggle_sheet()
		elif key == KEY_K:
			hud._toggle_spellbook()
		elif key == KEY_J:
			hud._toggle_journal()  # 퀘스트 일지(B17)
			_refresh()
		elif key == KEY_M:
			map_win.toggle()  # 큰 지도(길잡이 지점 빠른 이동)
		elif (key == KEY_ENTER or key == KEY_KP_ENTER) and not _picked.is_empty():
			turn_ctl._cast_picked()
		elif key >= KEY_0 and key <= KEY_9 and not event.echo:
			# BG3: 숫자키 = 단축 막대 칸(1~9, 0 = 10번째)
			var idx := 9 if key == KEY_0 else int(key - KEY_1)
			if idx < hotbar.slot_keys.size():
				act_ui._on_action(str(hotbar.slot_keys[idx]))
		elif key == KEY_SPACE and not event.echo and not exploring:
			turn_ctl._end_turn()  # BG3: Space = 턴 끝내기
		elif key == KEY_B and not event.echo:
			turn_ctl._toggle_turn_mode()  # 수동 턴제(룰북 5단계 — 적 없는 턴제). T는 살펴보기(TermInspect, 2026-12-08 사용자 결정)
		elif key == KEY_H and not event.echo:
			_toggle_reveal_hp()  # 모든 HP 보기 켜고 끄기(iPad 키보드 — 누르고 있는 Shift 대신)
		elif key == KEY_G and not event.echo:
			_toggle_highlight()  # 상호작용 물체 강조 켜고 끄기(누르고 있는 Alt 대신)
		elif key == KEY_Z and not event.echo:
			act_ui._on_action("jump")  # BG3: Z 점프
		elif key == KEY_V and not event.echo:
			act_ui._on_action("shove")  # BG3: V 밀치기
		elif key == KEY_F1 and not event.echo and debug_panel != null:
			debug_panel.toggle()
		elif key == KEY_F5 and not event.echo:
			flow._save()  # BG3: F5 빠른 저장, F8 빠른 불러오기
		elif key == KEY_F8 and not event.echo:
			flow._load()
		elif key == KEY_ESCAPE:
			if not close_top_window():
				_cancel_mode()
		return
	router.handle(event, Time.get_ticks_msec())


func _process(delta: float) -> void:
	if router == null: return
	router.update(Time.get_ticks_msec())
	turn_ctl._check_manual_turn()
	if exploring and dlg == null and not cut.playing and explore != null and explore.live and not world["turns"].in_combat:
		var was: bool = not explore.walks.is_empty()
		explore.advance(delta)
		_check_combat()
		if was and explore.walks.is_empty():
			_refresh()  # 다 걸었다 — 단축 막대·상태 줄을 새 자리로
	if exploring and dlg == null and not cut.playing and not args.has("shot"):
		_tick_acc += delta
		# 6초 틱은 생물 TICK_STEP마리씩 여러 프레임에 나눠(렉 줄이기 5차 — 생물 50이면 한 프레임 3.5밀리초가 몰렸다)
		if _tick_acc >= TICK_SEC and not world["turns"].tick_pending():
			_tick_acc = 0.0
			explore.tick_begin()
		if world["turns"].tick_pending() and world["turns"].tick_step(TICK_STEP):
			explore.tick_finish()
			_refresh()
			_check_combat()
	explore_ui._wasd_walk()
	if follow and selected != null and views.has(selected):
		cam_target = cam_target.lerp(views[selected].position + FOLLOW_UP, minf(1.0, delta * 4.0))
	_apply_camera()
	if pixel != null:
		pixel.sync()
		pixel.set_actors(views, cam_target)
		if map_view != null and map_view.lighting_version != _light_ver:
			_light_ver = map_view.lighting_version
			pixel.set_lighting(map_view.lighting, map_view)
		if map_view != null and map_view.reflect_version != _refl_ver:
			_refl_ver = map_view.reflect_version
			pixel.set_reflection(map_view.reflect_on, map_view.reflect_h, [map_view._mats.get("floors_overlay")], map_view.refl_blocks)
	# 가림(2026-12-06): 파티 편만 — 앞 벽은 체크무늬로 비치고 큰 소품(나무)은 옅어지며, 가린 부분은 실루엣(actor_view._update_xray)
	var occ: Array = []
	for c: Node in views.keys():
		views[c].xray_selected = c == selected
		if not c.dead and c.team == "party":
			occ.append(views[c].occlusion_info())
	map_view.update_occlusion(occ)
	if map_view.bld_b != null:
		_update_roofs(delta)
	if map_view.air_b != null:
		map_view.air_b.update(delta, cam_target)
	_frames += 1
	if args.has("hover") and _frames == int(args.get("frames", "30")) - 3:
		# 캡처용: --hover=x,y 칸에 마우스를 올린 것처럼 미리보기(대상 막대·확률), --mode=act:attack 등
		if args.has("mode"):
			mode = args["mode"]
		var hv: PackedStringArray = args["hover"].split(",")
		aim_ui._show_preview(Vector2i(int(hv[0]), int(hv[1])))
	if args.has("fx") and _frames == int(args.get("frames", "30")) - int(args.get("fx_lead", "10")):
		vfx.demo(str(args["fx"]).split(","), selected)  # 캡처용: --fx=이름,이름 --fx_lead=찍기 몇 프레임 전
	if args.has("cond") and _frames == int(args.get("frames", "30")) - int(args.get("fx_lead", "10")):
		# 캡처용: --cond=조건,조건 상태 고리 효과만(규칙 상태는 그대로) — 파티 다음 적 순서로 하나씩 붙인다
		var who: Array = party + foes
		var ids := str(args["cond"]).split(",")
		for i in mini(ids.size(), who.size()):
			vfx._on_cond_on(who[i], ids[i])
	if args.has("state") and _frames == int(args.get("do_at", "20")):
		capture._capture_state()
	if args.has("action") and _frames == int(args.get("frames", "30")) - 5:
		# 캡처용: --action=<행동 키> 단축 막대에서 고른 것처럼(설명 카드), --touch면 터치로
		touch_ui = args.has("touch")
		act_ui._on_action(args["action"])
	if args.has("do_from") and _frames == int(args.get("do_at", "20")) - int(args.get("do_lead", "20")):
		capture._capture_place()  # 먼저 옮겨 두고(화면이 미끄러져 들어가는 시간 --do_lead 프레임, 기본 20) 행동은 do_at에
	if args.has("do") and _frames == int(args.get("do_at", "20")):
		capture._capture_do()
	if args.has("talk_mate") and _frames == int(args.get("talk_at", "40")):
		capture._capture_talk()
	if args.has("resize") and _frames == int(args.get("resize_at", "10")):
		# 캡처용: --resize=WxH --resize_at=<프레임> 실행 중 창 크기 바꾸기(아이패드 돌리기 흉내)
		var wh: PackedStringArray = str(args["resize"]).split("x")
		get_window().size = Vector2i(int(wh[0]), int(wh[1]))
	if args.has("shots") and str(_frames) in str(args["shots"]).split(","):
		# 연출 점검(2026-12-05): --shots=f1,f2,... 프레임마다 찍어 한 장(가로로 이어 붙임 — shot 경로)으로
		_shot_frames.append(get_viewport().get_texture().get_image())
	if args.has("shot") and _frames == int(args.get("frames", "30")):
		if not _shot_frames.is_empty():
			capture._save_sheet(args["shot"])
		else:
			get_viewport().get_texture().get_image().save_png(args["shot"])
		get_tree().quit()


var _shot_frames: Array = []


func _flash_banner(text: String, stay := 1.2, col: Color = S.GOLD) -> void:
	banner.add_theme_color_override("font_color", col)
	banner.text = text
	banner.visible = true
	banner.modulate.a = 1.0
	get_tree().create_timer(stay).timeout.connect(func() -> void:
		if banner.text == text:
			banner.visible = false)


func _toggle_reveal_hp() -> void:
	ActorView.reveal_hp = not ActorView.reveal_hp
	if hp_btn != null:
		hp_btn.button_pressed = ActorView.reveal_hp
	_refresh()


## 상호작용 물체 강조(G·화면 버튼 — 켜고 끄기).
func _toggle_highlight() -> void:
	alt_highlight = not alt_highlight
	if hl_btn != null:
		hl_btn.button_pressed = alt_highlight
	highlights.queue_redraw()


## 고르던 행동·대상 취소(Esc·우클릭 — BG3).
func _cancel_mode() -> void:
	if dialog_ui.pick_win != null and dialog_ui.pick_win.visible:
		dialog_ui.pick_win.close()
	if loot_win != null and loot_win.visible:
		loot_win.close()
	if examine_win != null and examine_win.visible:
		examine_win.close()
	armed_self = ""
	_picked = []
	_picked_mode = ""
	mode = "move"
	hotbar.selected_key = ""
	aim_ui._clear_preview()
	_refresh()


func _select(c: Node) -> void:
	follow = true
	if sheet.visible:
		sheet.creature = c  # 캐릭터 창은 고른 캐릭터를 따라간다
	if exploring:
		if c.dead:
			return
		selected = c
		explore.leader = c
		aim_ui._clear_preview()
		_refresh()
		return
	if not world["turns"].in_combat or not c in world["turns"].order:
		# 전투에 끼지 않은 파티원: 실시간으로 직접 옮길 수 있다
		selected = c
		mode = "rt_move"
		aim_ui._clear_preview()
		_refresh()
		return
	if busy or not world["turns"].is_current(c):
		return
	selected = c
	aim_ui._clear_preview()
	_refresh()


# ======================================================================
# 미리보기 → 확정
# ======================================================================

## 지금 고른 행동의 사거리(칸, 사거리 테두리용 — 0이면 그리지 않음): 원거리 공격·급소(원거리)·무기·물건 던지기·사거리 주문.
func _mode_range() -> int:
	var c := selected
	if c == null:
		return 0
	var key := mode.trim_prefix("act:")
	if key == "ranged_attack" or key == "sneak_ranged":
		var wid: String = c.weapon_sets.get("ranged", {}).get("main", "")
		if wid == "":
			return 0
		var w := Combat.weapon_data(wid)
		if not Combat.is_ranged_weapon(w) and "thrown" in w.get("properties", []):
			return Physics.throw_range_tiles(c, float(w.get("weight_kg", 1.0)))
		var atk := Combat.build_weapon_attack(c, wid, {})
		return int((atk.get("range_tiles", [0, 0]) as Array)[-1])
	if key.begins_with("throw_weapon:"):
		return Physics.throw_range_tiles(c, float(Combat.weapon_data(key.get_slice(":", 1)).get("weight_kg", 1.0)))
	if key.begins_with("throw_item:") or key.begins_with("throw_potion:"):
		return Combat.gear_throw_range(c, RulesDB.get_entry("item", key.get_slice(":", 1)))
	if key.get_slice(":", 0) == "throw":
		return Actions.Throwing.range_of(world, c, key)
	var sid := ""
	if key.begins_with("spell:"):
		sid = key.trim_prefix("spell:")
	elif mode.begins_with("spell:"):
		sid = mode.trim_prefix("spell:")
	if sid != "":
		var sp := RulesDB.get_entry("spell", sid)
		return Spellcasting.range_tiles(sp) if not sp.is_empty() else 0
	if key.begins_with("wa_"):
		var wa := RulesDB.get_entry("weapon_action", key)
		if str(wa.get("weapon_kind", "")) == "ranged" or str(wa.get("group", "")) == "arcane_shot" or wa.get("weapons", []).any(func(x: String) -> bool: return Combat.is_ranged_weapon(Combat.weapon_data(x))):
			var rw: String = c.weapon_sets.get("ranged", {}).get("main", "")
			if rw != "":
				return int((Combat.build_weapon_attack(c, rw, {}).get("range_tiles", [0, 0]) as Array)[-1])
	return 0


## 얻은 아이템 → 오른쪽 알림 + 소리(같은 프레임에 여럿이면 한 번 — 금화·희귀 구별).
func _on_item_gained(c: Object, item: String, n: int) -> void:
	notify.item(item, n)
	dialog_ui.reveal(c, item)
	if _gained.is_empty():
		call_deferred("_flush_gained")
	_gained.append(item)


func _flush_gained() -> void:
	Sfx.play(Sfx.pickup_key(_gained))
	_gained.clear()


## 경험치 → 굵은 글, 레벨 업을 할 수 있게 된 캐릭터도 한 번씩 굵은 글로(초상에는 노란 위 화살표).
## 생물의 한마디(물러나는 적 등 — EventBus.on_bark): 알림 줄에 "이름: 말"
func _on_bark(c: Object, text: Dictionary) -> void:
	var who: String = c.label() if c != null and is_instance_valid(c) else ""
	notify.push("bark:%s:%s" % [who, str(text.get("ko", ""))], UiText.name_of(text) if who == "" else "%s: %s" % [who, UiText.name_of(text)], 0, S.GOLD_SOFT)


## 동료가 이 일을 마음에 둔다(deeds.gd) — 숫자는 보이지 않는다
func _on_regard(c: Object, change: int) -> void:
	notify.favor.show_change(c, change)


## 증원 예고·도착(encounters.gd) — 화면 가운데 큰 글
func _on_wave(ctx: Dictionary) -> void:
	notify.big("wave_%s%s:%s" % [ctx["kind"], ctx["round"], ctx["text"]["ko"]], UiText.name_of(ctx["text"]), 0, S.GOLD if ctx["kind"] == "sign" else Color(0.86, 0.42, 0.32), 5.0)  # 전투 시작 글이 지나간 뒤에도 읽을 수 있게
	Sfx.play("ui_denied" if ctx["kind"] == "sign" else "page")


func _on_xp_gained(amount: int, _why: String) -> void:
	notify.big("xp", UiText.t("xp_gain"), amount, S.GOLD_SOFT)
	var ready: Array = []
	for c: Node in party:
		if Progression.can_level_up(world, c) and int(_lvl_noted.get(c, 0)) != c.level:
			_lvl_noted[c] = c.level
			ready.append(c.label())
	if not ready.is_empty():
		notify.big("lvl", UiText.t("level_up_ready") % ", ".join(ready), 0, S.GOLD)  # 한 줄로(파티 넷이면 넷 줄이 되지 않게)
		Sfx.play("level_up")
	call_deferred("_refresh")  # 초상 화살표


## 일지가 바뀌었으면(새 퀘스트·단계·완료) 알림. 처음 한 번은 기준만 잡는다.
func _check_journal() -> void:
	var j := Quests.journal(world)
	var parts: Array = []
	for q: Dictionary in j:
		parts.append("%s:%d:%s" % [q["id"], q["steps"].size(), q["done"]])
	var sig := "|".join(parts)
	if _journal_sig != "" and sig != _journal_sig:
		var old := _journal_sig.split("|")
		for i in j.size():
			if not parts[i] in old:
				notify.push("quest:" + str(j[i]["id"]), UiText.t("journal_updated") % UiText.name_of(j[i]["name"]), 0, S.GOLD_SOFT)
				Sfx.play("page")
	_journal_sig = sig if sig != "" else "-"


func _notify(r: Dictionary) -> void:
	if not r.get("ok", true):
		Sfx.play("ui_denied")
		if r.has("narrate") and hud.narration != null:
			hud.narration.tell(UiText.name_of(r["narrate"]))
		elif notify != null:
			notify.error(str(r.get("reason", "")))
	if not r.get("ok", true) and r.has("reason"):
		Dice.log_text(r["reason"])


func _toggle_sneak() -> void:
	explore.set_sneak(selected, not selected.sneaking)
	_refresh()
	_check_combat()


## 조사 창(BG3 Examine): 판정 없이 능력치·저항·면역·상태 전부(Actions.examine_info)
var examine_win: Control
var tp_examine: Button
var _tp_creature: Node
## BG3식 전리품 창: 상자(cell) 또는 시체(corpse). 가져가면 알림·절도 목격 대화·화면 갱신.
var loot_win: Control
var shop_panel: Control


var roll_panel: PanelContainer
var _roll_ctx := {}


var _cam_before := {}


## 전투 WASD 한 걸음: 내 차례의 파티원을 그 방향(대각선 = 같이 누른 키) 한 칸으로 — Combat.move(이동력·기회 공격·표면·함정 그대로).
## AI 턴 하나(2026-12-05, B15). 파티에 '묻기' 반응이 있으면 리허설로 먼저 돌려 첫 질문을 찾고 되돌린 뒤 팝업으로 묻는다 —
## 답을 모아 질문이 더 없을 때 연출을 켜고 실제로 돌린다(같은 난수라 질문 전까지 똑같이 흘러간다).
## '항상'·'안 함'은 이번 턴엔 쓴다·안 쓴다로 답하고 설정은 턴이 끝난 뒤 바꾼다(질문 순서가 어긋나지 않게).
## 파티원 누가 이 생물을 볼 수 있나(적 턴 쉼을 둘지 — 검토 P2-9)
func _party_sees(c: Node) -> bool:
	if c in party:
		return true
	for p: Node in party:
		if is_instance_valid(p) and not p.dead and p.hp > 0 and world["grid"].can_see(p, c):
			return true
	return false


## 화면 크기가 바뀌면(2026-12-05, B21 — 아이패드 돌리기·창 크기): 단축 막대 페이지를 다시 재고(_refresh → 서명에 페이지 크기),
## 가운데 뜬 묻기 창을 다시 가운데로. 나머지 UI는 앵커라 저절로 따라간다(늘이기 canvas_items·expand).
func _on_viewport_resized() -> void:
	if world.is_empty():
		return
	if reaction_prompt != null and reaction_prompt.visible:
		reaction_prompt.position = (reaction_prompt.get_viewport_rect().size - reaction_prompt.size) / 2.0
	_refresh()


func _refresh() -> void:
	if boss_bar != null and boss_bar.creature != null and not world["turns"].in_combat:
		boss_bar.show_boss(null)
	if boss_bar != null and target_panel != null:
		target_panel.position.y = 122.0 if boss_bar.visible else 86.0  # 보스 막대 밑으로
	var tm: Node = world["turns"]
	party = world.get("party", party)
	world["active"] = selected  # 받는 사람을 안 정한 소지품(대화 보상 등)은 고른 캐릭터에게
	hud._update_info_card()
	preload("res://scenes/battle/map_traps.gd").sync(map_view, world.get("traps", []))  # 발견·발동한 함정 그림
	preload("res://scenes/battle/map_traps.gd").sync_plates(map_view, world.get("plates", []))  # 압력판 그림(숨은 판 제외)
	var on_grid: Array = world["grid"].creatures()
	for cr: Node in views.keys():
		if not world["grid"].has_creature(cr):  # 맵에서 빠진 생물(챙긴 시체·일으킨 시체·사라진 소환체)
			views[cr].queue_free()
			views.erase(cr)
	for v in views.values():
		v.current = v.creature in tm.current_group()
		v.selected = v.creature == selected
		v.sync()
	var again: Dictionary = {} if exploring else preload("res://scripts/rules/time_loop.gd").label(world)  # 되풀이하는 싸움
	round_label.text = "" if exploring else UiText.t("round") % tm.round_number if again.is_empty() else UiText.name_of(again)
	# 초상 줄·파티 카드는 보이는 내용이 바뀔 때만 다시 만든다(_refresh는 걸음·턴마다 — 렉 줄이기 2026-12-07)
	var osig := TurnOrderBar.sig(tm, _tex_sig)
	if osig != _order_sig_v:
		_order_sig_v = osig
		TurnOrderBar.fill(order_box, tm)
	var psig := hud._party_sig()
	if psig != _party_sig_v:
		_party_sig_v = psig
		for ch in party_box.get_children():
			ch.queue_free()
		for c: Node in party:
			party_box.add_child(hud._party_card(c))
	for m: Node in on_grid:
		if not views.has(m):  # 새로 생긴 생물(소환체·플래그로 나타난 인물 — story_spawns.gd)
			var mv: Node3D = ActorView.new()
			mv.ground = map_view.ground_at
			mv.free_pos = _free_pos
			mv.setup(m, world["grid"])
			sorted.add_child(mv)
			views[m] = mv
	minimap.party = party
	minimap.world = world  # 일지 표시(세계 플래그 — B17)
	minimap.center_creature = selected if selected != null else (party[0] if not party.is_empty() else null)
	if sheet.visible and selected != null:
		var who: Node = sheet.creature if sheet.creature != null and is_instance_valid(sheet.creature) and sheet.creature in party else selected
		sheet.show_for(world, who, sheet.note.text)
	if spellbook.visible and selected != null and selected != spellbook.creature:
		spellbook.show_for(world, selected)
	if dlg != null:
		hotbar.visible = false  # 대화 중에는 단축 막대를 숨긴다(BG3)
	elif selected != null and selected.team == "party" and (exploring or not busy):
		hotbar.show_for(world, selected, exploring, hud._explore_buttons() if exploring else [])
	else:
		hotbar.visible = false
	if exploring:
		status_label.text = ""  # 레벨·경험치·골드·영감은 캐릭터 창(I), 얻은 것은 알림으로
		_check_journal()
	elif busy:
		status_label.text = UiText.t("enemy_turn")
	else:
		status_label.text = ""
	if _picked_mode != "" and _picked_mode != mode:
		_picked = []
		_picked_mode = ""
	if cast_now_btn != null:
		cast_now_btn.visible = not _picked.is_empty() and not busy
	if not _picked.is_empty() and selected != null:
		var plan := Spellcasting.target_plan(selected, _picked_mode.trim_prefix("spell:"))
		var names: Array = _picked.map(func(cc: Vector2i) -> String:
			var n: Node = world["grid"].creature_at(cc)
			return n.label() if n != null else str(cc))
		status_label.text = UiText.t("pick_targets") % [_picked.size(), str(plan["count"]) if int(plan["count"]) > 0 else "∞", ", ".join(names)]
	map_view.refresh()
	if vfx != null:
		vfx.sync_surfaces()


var _order_sig_v := ""
var _party_sig_v := ""


## 초상 그림의 같음 표(AtlasTexture는 매번 새로 만들어지니 원본 그림·영역으로)
static func _tex_sig(t: Texture2D) -> Variant:
	if t == null:
		return 0
	if t is AtlasTexture:
		var at := t as AtlasTexture
		return [at.atlas.get_instance_id() if at.atlas != null else 0, at.region]
	return t.get_instance_id()


## Esc = 맨 위 창부터 하나 닫기(검토 2026-12-06 P1-7). 닫은 창이 있으면 true. 반응 묻기 팝업은 답해야 해서 닫지 않는다.
func close_top_window() -> bool:
	for w: Variant in [act_ui.name_win, examine_win, loot_win, dialog_ui.pick_win, dialog_ui.table_win, save_win, shop_panel, map_win, journal, spellbook, sheet]:
		if w != null and w.visible:
			if w.has_method("close"):
				w.close()
			else:
				w.visible = false
			Sfx.play("ui_back")
			_refresh()
			return true
	return false

