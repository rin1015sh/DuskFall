extends Node3D
## 시험 맵 화면: 탐험(6단계, 실시간) → 발견·적대 행동이면 전투(4단계 최소 화면, 턴제).
## 규칙은 scripts/rules가 처리하고, 이 씬은 판정 결과를 그리고 입력을 '미리보기 → 확정'으로 넘긴다.
##
## 실행 인자(-- 뒤): --difficulty=normal|hard, --combat(탐험 없이 바로 전투), --autoplay(파티도 AI, 바로 전투), --seed=<n>, --lang=en, --fast(지연 없음),
##   --sneak(탐험: 은신 켜고 시작), --dialogue=<생물 이름>(탐험: 그 생물과 대화를 열고 시작), --goto=x,y(탐험: 리더 이동),
##   --shot=<png 경로> --frames=<n>(n프레임 뒤 캡처하고 끝), --steps=<n>(캡처 전 n턴 진행), --cam=x,y --zoom=<배율>(카메라 고정),
##   --select=<생물 이름> --mode=<move|attack|shove|jump|spell:<id>> --preview=x,y 또는 생물 이름(캡처할 미리보기)

const Roster := preload("res://scenes/battle/test_roster.gd")
const V := preload("res://scenes/battle/view3d.gd")
const MapLoader := preload("res://scripts/rules/map_loader.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const PIXEL_KIT_DIR := "res://assets/pixel_kit"
const ActorView := preload("res://scenes/battle/actor_view.gd")
const InputRouter := preload("res://scenes/battle/input_router.gd")
const ActionInfo := preload("res://scenes/ui/action_info.gd")
const UiText := preload("res://scenes/ui/ui_text.gd")
const LootWindow := preload("res://scenes/ui/loot_window.gd")
const NotifyFeed := preload("res://scenes/ui/notify_feed.gd")
const InitiativeIntro := preload("res://scenes/ui/initiative_intro.gd")
const LevelUpWindow := preload("res://scenes/ui/level_up_window.gd")
const MenuDock := preload("res://scenes/ui/menu_dock.gd")
const ExamineWindow := preload("res://scenes/ui/examine_window.gd")
const Combat := preload("res://scripts/rules/combat.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const Spellcasting := preload("res://scripts/rules/spellcasting.gd")
const SimpleAI := preload("res://scripts/ai/simple_ai.gd")
const Rehearsal := preload("res://scripts/rules/rehearsal.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const ReactionPrompt := preload("res://scenes/ui/reaction_prompt.gd")
const ScreenFade := preload("res://scenes/ui/screen_fade.gd")
const HpBar := preload("res://scenes/ui/hp_bar.gd")
const DefeatScreen := preload("res://scenes/ui/defeat_screen.gd")
const Exploration := preload("res://scripts/rules/exploration.gd")
const Interact := preload("res://scripts/rules/interact.gd")
const Stealth := preload("res://scripts/rules/stealth.gd")
const Rest := preload("res://scripts/rules/rest.gd")
const Dialogue := preload("res://scripts/rules/dialogue.gd")
const SaveGame := preload("res://scripts/rules/save_game.gd")
const TICK_SEC := 6.0
## 따라가는 카메라는 발보다 화면 40px(1단계) 위를 본다
const FOLLOW_UP := Vector3(0, 1, 0)
const Progression := preload("res://scripts/rules/progression.gd")
const Travel := preload("res://scripts/rules/travel.gd")
const Shop := preload("res://scripts/rules/shop.gd")
const Actions := preload("res://scripts/rules/actions.gd")
const Hotbar := preload("res://scenes/ui/hotbar.gd")
const S := preload("res://scenes/ui/ui_style.gd")
const CharacterSheet := preload("res://scenes/ui/character_sheet.gd")
const SpellbookWindow := preload("res://scenes/ui/spellbook_window.gd")
const Equipment := preload("res://scripts/rules/equipment.gd")
const Minimap := preload("res://scenes/ui/minimap.gd")
const JournalWindow := preload("res://scenes/ui/journal_window.gd")
const DiceRoll := preload("res://scenes/ui/dice_roll.gd")
const BossBar := preload("res://scenes/ui/boss_bar.gd")
const Vfx := preload("res://scenes/battle/vfx.gd")
## 상태 → 아이콘(assets/statuses). 없으면 이로운 것 buff, 해로운 것 debuff.
const CONDITION_ICON := {"blinded": "blind", "charmed": "charm", "frightened": "fear", "paralyzed": "paralysis",
	"poisoned": "poison", "stunned": "stun", "restrained": "snare", "grappled": "snare", "invisible": "hidden",
	"prone": "daze", "wet": "soaked", "burning": "burn", "surprised": "telegraphed", "unconscious": "stamina_depleted",
	"incapacitated": "daze", "slowed": "lethargy", "outlined": "marked", "coated_weapon": "venom_weapon",
	"enfeebled": "debuff", "sanctuary_ward": "guarding", "acid": "acid_corrosion", "deafened": "f3_auditory",
	"petrified": "petrify", "exhaustion": "exhaustion", "hasted": "haste"}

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
var info_body: Label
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
var defeat_win: Control  # 패배 화면(scenes/ui/defeat_screen.gd)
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
var minimap: Control
var vfx: Node2D


class Highlights extends Node3D:
	## 바닥 위 표시(이동 경로·범위·미리보기 칸·시야 원뿔 등): 칸 윗면 높이에 얇게 깐 판(ImmediateMesh).
	var scene: Node
	var _im := ImmediateMesh.new()
	var _mi := MeshInstance3D.new()
	## 가리지 않는 판(사거리 테두리 — 나무·벽 위로 보인다)
	var _im_top := ImmediateMesh.new()
	var _mi_top := MeshInstance3D.new()
	var _cur: ImmediateMesh = _im
	var _dirty := true
	var _g: Node

	func _ready() -> void:
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.vertex_color_use_as_albedo = true
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		m.render_priority = 3
		_mi.mesh = _im
		_mi.material_override = m
		_mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_mi)
		var mt := m.duplicate() as StandardMaterial3D
		mt.no_depth_test = true
		mt.render_priority = 4
		_mi_top.mesh = _im_top
		_mi_top.material_override = mt
		_mi_top.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		add_child(_mi_top)

	func queue_redraw() -> void:
		_dirty = true

	func _process(_delta: float) -> void:
		if not _dirty:
			return
		_dirty = false
		for im: ImmediateMesh in [_im, _im_top]:
			im.clear_surfaces()
			im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
			# 빈 표면은 만들 수 없어 보이지 않는 삼각형 하나로 연다
			_cur = im
			_tri(Vector3.ZERO, Vector3.ZERO, Vector3.ZERO, Color(0, 0, 0, 0))
		_cur = _im
		_draw()
		_im.surface_end()
		_im_top.surface_end()

	func _tri(a: Vector3, b: Vector3, c: Vector3, col: Color) -> void:
		for p: Vector3 in [a, b, c]:
			_cur.surface_set_color(col)
			_cur.surface_add_vertex(p)

	func _quad(a: Vector3, b: Vector3, c: Vector3, d: Vector3, col: Color) -> void:
		_tri(a, b, c, col)
		_tri(a, c, d, col)

	## 칸 평면 점(칸 단위) → 그 자리 바닥 위(자연 지형은 언덕 면을 따라)
	func _at(p: Vector2) -> Vector3:
		return V.flat(p, scene.map_view.ground_at(p) + V.LIFT * 2.0)

	## 바닥 위 선(굵기 w 유닛). 점마다 그 칸 높이.
	func _line(pts: Array, w: float, col: Color) -> void:
		for i in pts.size() - 1:
			var a: Vector3 = _at(pts[i])
			var b: Vector3 = _at(pts[i + 1])
			var dv := b - a
			var n := Vector3(-dv.z, 0, dv.x).normalized() * (w * 0.5)
			if n == Vector3.ZERO:
				continue
			_quad(a + n, b + n, b - n, a - n, col)

	## 바닥 위 원(채움 + 테두리)
	func _disc(center: Vector2, r: float, fill: Color, line: Color) -> void:
		var c: Vector3 = _at(center)
		var pts := []
		for i in 33:
			var a := TAU * i / 32.0
			pts.append(center + Vector2(cos(a), sin(a)) * r)
		for i in 32:
			var p0: Vector3 = V.flat(pts[i], c.y)
			var p1: Vector3 = V.flat(pts[i + 1], c.y)
			_tri(c, p0, p1, fill)
		_line(pts, 2.0 / V.T, line)

	func _draw() -> void:
		var g: Node = scene.world["grid"]
		_g = g
		var d: Dictionary = scene.preview_data
		_entities(g)
		if scene.exploring:
			_explore_marks(g)
		if scene.alt_highlight:
			# BG3: Alt를 누르는 동안 상호작용할 수 있는 물체(전리품·자물쇠·문·살펴볼 것) 강조
			for oc: Vector2i in g.objects.keys():
				var obj: Dictionary = g.objects[oc]
				if not obj.get("loot", {}).is_empty() or obj.has("lock") or obj.has("door") or obj.has("contents"):
					_cell(g, oc, Color(1, 0.85, 0.3, 0.18), Color(1, 0.85, 0.3, 1.0))
			for e: Dictionary in scene.world.get("examines", []):
				if not e.get("done", false):
					_cell(g, Vector2i(int(e["cell"][0]), int(e["cell"][1])), Color(1, 0.85, 0.3, 0.18), Color(1, 0.85, 0.3, 1.0))
		_range_ring(g)
		var partial: Array = d.get("partial", [])
		for c: Vector2i in d.get("area", []):
			_cell(g, c, Color(1, 0.55, 0.1, 0.33), Color(1, 0.6, 0.2, 0.0))  # 걸친 칸도 똑같이 맞는다
		_shape_outline(d.get("shape", {}), Color(1, 0.75, 0.35, 0.95))
		_path_line(g, d)
		for c: Vector2i in d.get("reaction_cells", []):
			_cell(g, c, Color(0.2, 1.0, 1.0, 0.25), Color(0.2, 1.0, 1.0, 0.9))
		for c: Vector2i in d.get("spread", []):
			_cell(g, c, Color(1, 0.3, 0.0, 0.15), Color(1, 0.3, 0.0, 0.9))
		for c: Vector2i in d.get("oa", []):
			var m := Vector2(c) + Vector2(0.5, 0.5)
			var k := 10.0 / V.T
			_line([m + Vector2(-k, -k), m + Vector2(k, k)], 4.0 / V.T, Color.RED)
			_line([m + Vector2(k, -k), m + Vector2(-k, k)], 4.0 / V.T, Color.RED)
		var cell: Vector2i = scene.preview_cell
		if g.in_bounds(cell):
			var col := Color(1, 1, 1, 0.9) if d.get("valid", true) else Color(1, 0.2, 0.2, 0.9)
			_cell(g, cell, Color(1, 1, 1, 0.08), col)

	## 이동·도약·밀치기 경로(2026-12-01 — BG3): 칸을 칠하지 않고 흰 선으로, 도착 칸만 칸으로 표시.
	## 걷는 길은 칸 가운데를 둥글게 이은 곡선(실제 걷는 곡선과 같은 모양), 도약 마디(preview "jump" = 앞 마디 수)는 점선 호.
	## 시작 = preview "path_from"(밀치기 = 대상) 또는 고른 생물(자유 탐험이면 지금 연속 위치).
	func _path_line(g: Node, d: Dictionary) -> void:
		var path: Array = d.get("path", [])
		if path.is_empty():
			return
		var who: Node = scene.selected
		var sz: int = g.size_of(who) if who != null else 1
		var half := Vector2.ONE * float(sz) * 0.5
		var start: Vector2
		if d.has("path_from"):
			var pf: Vector2i = d["path_from"]
			var o: Node = g.creature_at(pf)
			start = Vector2(pf) + Vector2.ONE * float(g.size_of(o) if o != null else 1) * 0.5
			half = Vector2.ONE * float(g.size_of(o) if o != null else 1) * 0.5
		elif who != null and scene.exploring and scene.explore != null and scene.explore.live:
			start = scene.explore.pos_of(who)
		elif who != null:
			start = Vector2(g.cell_of(who)) + half
		else:
			return
		var pts: Array = [start]
		for c: Vector2i in path:
			pts.append(Vector2(c) + half)
		var jumps: int = mini(int(d.get("jump", 0)), path.size())
		const SHADE := Color(0.05, 0.04, 0.08, 0.45)
		const WHITE := Color(1, 1, 1, 0.92)
		# 도약 마디: 점선 호(높이는 거리에 따라)
		for i in jumps:
			var a: Vector2 = pts[i]
			var b: Vector2 = pts[i + 1]
			var ya: float = _at(a).y
			var yb: float = _at(b).y
			var h := 0.35 + 0.12 * a.distance_to(b)
			const N := 16
			var arc: Array = []
			for k in N + 1:
				var t := float(k) / N
				var q := a.lerp(b, t)
				arc.append(V.flat(q, lerpf(ya, yb, t) + sin(PI * t) * h))
			for k in N:
				if k % 2 == 0:
					_line3([arc[k], arc[k + 1]], 7.0 / V.T, SHADE)
					_line3([arc[k], arc[k + 1]], 3.0 / V.T, WHITE)
		# 걷는 마디: 칸 경계 가운데 → 칸 가운데를 둥글게(이차 베지에) — 실제 걷기 곡선(Exploration._set_walk)과 같은 모양
		var walk: Array = pts.slice(jumps)
		if walk.size() >= 2:
			var curve: Array = [walk[0]]
			for i in range(1, walk.size()):
				var m: Vector2 = (walk[i - 1] + walk[i]) * 0.5
				if i == 1:
					curve.append(m)
				if i + 1 < walk.size():
					var m2: Vector2 = (walk[i] + walk[i + 1]) * 0.5
					for k in range(1, 5):
						var t := k / 4.0
						curve.append(m.lerp(walk[i], t).lerp((walk[i] as Vector2).lerp(m2, t), t))
			curve.append(walk[walk.size() - 1])
			_line(curve, 7.0 / V.T, SHADE)
			_line(curve, 3.0 / V.T, WHITE)
			for i in range(1, curve.size() - 1):
				_disc_flat(curve[i], 1.5 / V.T, WHITE)  # 꺾이는 곳 이음(굵은 선 틈 메우기)
		# 도착 칸만 칸으로
		var dest: Vector2i = path[path.size() - 1]
		for yy in sz:
			for xx in sz:
				_cell(g, dest + Vector2i(xx, yy), Color(1, 1, 1, 0.16), Color(1, 1, 1, 0.95))

	## 원거리 공격·던지기·주문을 고르면 사거리 테두리(흰 선 — BG3). 거리 = max(|dx|, |dy|)라 실제 사거리는 네모:
	## 칸 경계(N + 0.5칸) 네모를 모서리만 둥글게 그려 규칙과 같은 곳을 보여 준다(바닥을 따라).
	func _range_ring(g: Node) -> void:
		var who: Node = scene.selected
		if who == null:
			return
		var n: int = scene._mode_range()
		if n <= 1:
			return
		var sz: int = g.size_of(who)
		var half := Vector2.ONE * float(sz) * 0.5
		var ctr: Vector2 = Vector2(g.cell_of(who)) + half
		var r := float(n) + float(sz) * 0.5  # 생물 가장자리에서 n칸 바깥 칸 경계까지
		var rc := minf(r * 0.3, 2.5)  # 모서리 둥글기
		var pts: Array = []
		var corners := [Vector2(1, 1), Vector2(-1, 1), Vector2(-1, -1), Vector2(1, -1)]
		for k in 4:
			var cdir: Vector2 = corners[k]
			var cc := ctr + cdir * (r - rc)
			var a0: float = PI * 0.5 * float(k)
			for i in 7:
				var a: float = a0 + PI * 0.5 * float(i) / 6.0
				pts.append(cc + Vector2(cos(a), sin(a)) * rc)
		pts.append(pts[0])
		# 바닥을 따라가게 곧은 변은 잘게 나눈다
		var fine: Array = [pts[0]]
		for i in range(1, pts.size()):
			var a: Vector2 = pts[i - 1]
			var b: Vector2 = pts[i]
			var steps := maxi(1, ceili(a.distance_to(b) / 0.35))
			for k in range(1, steps + 1):
				fine.append(a.lerp(b, float(k) / steps))
		_cur = _im_top
		_line(fine, 6.0 / V.T, Color(0.05, 0.04, 0.08, 0.3))
		_line(fine, 2.5 / V.T, Color(1, 1, 1, 0.8))
		for i in range(1, fine.size() - 1):
			_disc_flat(fine[i], 1.25 / V.T, Color(1, 1, 1, 0.8))
		_cur = _im

	## 3D 점을 잇는 선(도약 호 — 바닥에 붙이지 않음)
	func _line3(pts: Array, w: float, col: Color) -> void:
		for i in pts.size() - 1:
			var a: Vector3 = pts[i]
			var b: Vector3 = pts[i + 1]
			var dv := b - a
			var n := Vector3(-dv.z, 0, dv.x).normalized() * (w * 0.5)
			if n == Vector3.ZERO:
				continue
			_quad(a + n, b + n, b - n, a - n, col)

	## 바닥 위 작은 채운 원(선 이음)
	func _disc_flat(center: Vector2, r: float, fill: Color) -> void:
		var c: Vector3 = _at(center)
		for i in 8:
			var a0 := TAU * i / 8.0
			var a1 := TAU * (i + 1) / 8.0
			_tri(c, V.flat(center + Vector2(cos(a0), sin(a0)) * r, c.y), V.flat(center + Vector2(cos(a1), sin(a1)) * r, c.y), fill)

	## 탐험 표시: 은신 중이면 적 시야 원뿔(칸 빛 단계별 색 — 5단계), 찾은 함정(붉게), 살펴볼 것(노랗게).
	## 주문이 남긴 존재(Spiritual Weapon·Flaming Sphere·Mage Hand·환영·침묵·오두막)
	func _entities(g: Node) -> void:
		const COL := {"spiritual_weapon": Color(0.75, 0.8, 1.0), "flaming_sphere": Color(1.0, 0.5, 0.15), "mage_hand": Color(0.6, 0.9, 0.8),
			"illusion": Color(0.75, 0.6, 1.0), "silence": Color(0.6, 0.6, 0.7), "tiny_hut": Color(0.9, 0.8, 0.5)}
		for inst: Dictionary in preload("res://scripts/rules/spellcasting.gd").instances.values():
			var e: Dictionary = inst.get("entity", {})
			if e.is_empty():
				continue
			var cell: Vector2i = e["cell"]
			var col: Color = COL.get(e["kind"], Color.WHITE)
			var r := 26.0 if e["kind"] in ["silence", "tiny_hut"] else 13.0
			_disc(Vector2(cell) + Vector2(0.5, 0.5), r / V.T, Color(col, 0.35), col)

	func _explore_marks(g: Node) -> void:
		var sneaking := false
		for p: Node in scene.party:
			sneaking = sneaking or p.sneaking
		if sneaking:
			for o: Node in g.creatures():
				if o.dead or o.team == "party" or o.is_incapacitated():
					continue
				var cov: Dictionary = Stealth.cone_coverage(g, o)
				for c: Vector2i in cov:
					var l: int = g.light_at(c)
					var k := 1.0  # 걸친 칸도 시야 안(완전히 벗어난 칸만 안전)
					if l == 2:
						_cell(g, c, Color(1, 0.15, 0.1, 0.30 * k), Color(1, 0.2, 0.1, 0.0))
					elif l == 1:
						_cell(g, c, Color(1, 0.55, 0.1, 0.18 * k), Color(1, 0.5, 0.1, 0.0))
				var f := Vector2(o.facing).normalized()
				var apex := Vector2(g.cell_of(o)) + Vector2(0.5, 0.5)
				_shape_outline({"type": "cone", "apex": apex, "dir": f, "len": o.sight_tiles + 0.5, "half": PI / 4}, Color(1, 0.35, 0.25, 0.6))
		for t: Dictionary in scene.world.get("traps", []):
			if t.get("found", false) and t["state"] == "armed":
				var tc := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
				_cell(g, tc, Color(1, 0, 0, 0.35), Color(1, 0.1, 0.1, 1.0))
		for e: Dictionary in scene.world.get("examines", []):
			if not e.get("done", false):
				var ec := Vector2i(int(e["cell"][0]), int(e["cell"][1]))
				_cell(g, ec, Color(1, 0.9, 0.3, 0.06), Color(1, 0.9, 0.3, 0.7))

	## 매끄러운 범위 윤곽(칸 좌표 → 화면: 바닥 기준)
	func _shape_outline(sh: Dictionary, col: Color) -> void:
		if sh.is_empty():
			return
		var pts := []
		match sh["type"]:
			"circle":
				for i in 49:
					var a := TAU * i / 48.0
					pts.append(sh["center"] + Vector2(cos(a), sin(a)) * sh["r"])
			"cone":
				var apex: Vector2 = sh["apex"]
				var base: float = sh["dir"].angle()
				pts.append(apex)
				for i in 17:
					var a: float = base - sh["half"] + 2.0 * sh["half"] * i / 16.0
					pts.append(apex + Vector2(cos(a), sin(a)) * sh["len"])
				pts.append(apex)
			"line":
				var a: Vector2 = sh["a"]
				var dv: Vector2 = sh["dir"]
				var n: Vector2 = Vector2(-dv.y, dv.x) * float(sh["half_w"])
				var b: Vector2 = a + dv * sh["len"]
				pts = [a + n, b + n, b - n, a - n, a + n]
		_line(pts, 6.0 / V.T, Color(col, col.a * 0.35))
		_line(pts, 2.0 / V.T, col)

	## 칸 하나: 윗면 채움 + 테두리(2px 안쪽). 바닥을 따라 4×4 조각으로 깐다(언덕에서도 묻히지 않게).
	func _cell(g: Node, c: Vector2i, fill: Color, line: Color) -> void:
		var i := 2.0 / V.T
		var o := Vector2(c) + Vector2(i, i)
		var span := 1.0 - 2.0 * i
		const N := 4
		if fill.a > 0.0:
			for zz in N:
				for xx in N:
					var p0 := o + Vector2(xx, zz) * span / N
					var p1 := o + Vector2(xx + 1, zz + 1) * span / N
					_quad(_at(p0), _at(Vector2(p1.x, p0.y)), _at(p1), _at(Vector2(p0.x, p1.y)), fill)
		if line.a > 0.0:
			var pts := []
			for k in N * 4 + 1:
				var t := float(k) / N
				var side := mini(int(t), 3)
				var f := t - side
				var corner := [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1), Vector2(0, 0)]
				pts.append(o + (corner[side] as Vector2).lerp(corner[side + 1], f) * span)
			_line(pts, 2.0 / V.T, line)


func _ready() -> void:
	_parse_args()
	get_viewport().size_changed.connect(_on_viewport_resized)
	UiText.lang = args.get("lang", "ko")
	Dice.set_seed(int(args.get("seed", "7")))
	var map_id: String = args.get("map", "")
	if map_id == "":
		# 플레이테스트: 맵을 안 정했고 캡처·헤드리스가 아니면 맵 고르기 화면(새 맵에 갈 길이 없던 문제)
		if DisplayServer.get_name() != "headless" and not args.has("shot") and not args.has("autoplay") and not args.has("combat"):
			map_id = await _pick_map()
		else:
			map_id = "fallen_watch"
	# 새 게임: 캐릭터 생성 화면(BG3식) → 만든 캐릭터가 파티 리더 자리에. 캡처·헤드리스·--create=0이면 건너뜀
	var leader: Dictionary = {}
	if DisplayServer.get_name() != "headless" and not args.has("shot") and not args.has("autoplay") and not args.has("combat") \
			and str(args.get("create", "1")) != "0":
		leader = await _create_character()
	elif args.has("create_demo"):
		leader = load("res://scenes/ui/character_creation.gd").demo_spec()  # 캡처: 예시 캐릭터를 리더로
	var b := Roster.build(map_id, int(args.get("level", "1")), "goblin_warrior", leader)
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
	router.preview.connect(_on_preview)
	router.confirm.connect(_on_confirm)
	router.info.connect(_on_info)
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
	_setup_world(b, map_id)
	add_child(highlights)
	vfx = Vfx.new()
	vfx.scene = self
	if args.has("shot"):
		vfx.fixed_dt = 1.0 / 30.0
	add_child(vfx)
	# 반응 기본(2026-12-05, BG3식): 슬롯을 쓰는 반응 주문(방패·주문 방해·지옥의 질책 등)은 매번 묻기, 나머지는 자동.
	# --ask=0이면 모두 자동, --ask=all이면 기회 공격 말고 모두 묻기(묻기 팝업은 적 턴을 리허설로 미리 돌려 찾는다 — _ai_turn).
	for c: Node in party:
		for r: String in c.known_reactions:
			if c.reaction_settings.has(r):
				continue
			var lv := int(RulesDB.get_entry("spell", r).get("level", 0))
			var ask_all: bool = args.get("ask", "1") == "all" and r != "opportunity_attack"  # --ask=all: 기능 반응도 묻기(시험용)
			c.reaction_settings[r] = "ask" if (lv > 0 and args.get("ask", "1") != "0") or ask_all else "auto"
	_build_ui()
	EventBus.on_item_gained.connect(_on_item_gained)  # 화면 알림(메서드라 장면이 사라지면 저절로 끊긴다)
	EventBus.on_xp_gained.connect(_on_xp_gained)
	if args.has("boss"):  # 캡처: --boss=<생물 이름> 그 적을 보스로(보스 등장·막대 점검 — 검토 P2-10)
		for f: Node in foes:
			if f.name == args["boss"]:
				var m: Dictionary = f.get_meta("monster", {}).duplicate()
				m["xp_category"] = "boss"
				f.set_meta("monster", m)
	if args.has("combat") or args.has("autoplay"):
		_begin_battle()
		return
	exploring = true
	selected = party[0]
	if args.has("sneak"):
		explore.set_sneak(selected, true)
	if args.has("goto"):
		var gp: PackedStringArray = args["goto"].split(",")
		explore.move_to(selected, Vector2i(int(gp[0]), int(gp[1])))
	_refresh()
	if _use_fade():
		fade.reveal(_area_name(map_id))
	if args.has("turn_mode"):
		# 캡처·시험용: --turn_mode=1 수동 턴제로 시작(--turn_mode=2면 켰다가 바로 끔)
		_toggle_turn_mode()
		print("수동 턴제: ", world["turns"].mode, " 차례 ", world["turns"].current_group().size(), "명")
		if args["turn_mode"] == "2":
			_toggle_turn_mode()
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
		defeat_win.open(_can_load_here())  # 캡처용: --defeat_win 패배 화면
	if args.has("give"):
		for it: String in str(args["give"]).split(","):
			Interact.gain(world, it, 1, selected)  # 시험용: --give=아이템,아이템(획득 알림도 뜬다)
	if args.has("xp"):
		Progression.award(world, int(args["xp"]), "시험")  # 시험용: --xp=<경험치>(알림·레벨 업 가능 알림 확인)
	if args.has("level_win"):
		# 캡처용: --xp=<n> --level_win[=<클래스>] [--level_step=<단계>] [--level_mc] — 레벨 업 창을 열어 둔다
		_open_level_up()
		if level_win != null and str(args["level_win"]) not in ["", "true", "1"]:
			level_win._set_class(str(args["level_win"]))
		if level_win != null and args.has("level_step"):
			level_win._goto(str(args["level_step"]))
		if level_win != null and args.has("level_mc"):  # --level_mc = 멀티클래스 고르기 창
			level_win.toggle_multiclass()
	if args.has("notify_err"):
		notify.error(str(args["notify_err"]))  # 캡처용: --notify_err=<글>(가운데 실패 글)
	if args.has("equip"):
		for it: String in str(args["equip"]).split(","):
			Equipment.equip(world, selected, it)  # 시험용: --equip=아이템,아이템(소지품에 있어야)
	if args.has("sheet"):
		if str(args["sheet"]) == "party":
			sheet.view_mode = "party"  # 캡처용: --sheet=party
		sheet.show_for(world, selected)
	if args.has("flags"):
		# 캡처·시험용: --flags=플래그,플래그 세계 플래그를 켜고 맵 flag_effects 적용, --journal=1 일지 창
		if not world.has("flags"):
			world["flags"] = {}
		for fl: String in str(args["flags"]).split(","):
			world["flags"][fl] = true
		load("res://scripts/rules/quests.gd").apply_flags(world)
	if args.has("journal"):
		_toggle_journal()
	if args.has("spellbook"):
		var bi := int(str(args["spellbook"])) if str(args["spellbook"]).is_valid_int() else 0
		selected = party[clampi(bi, 0, party.size() - 1)]
		selected.inventory["spell_scroll_magic_missile"] = 1  # 시험용: 배우기 단추가 보이게
		for sid: String in str(args.get("fav", "")).split(",", false):
			load("res://scripts/rules/actions.gd").toggle_favorite(selected, sid)  # 시험용: 즐겨찾기 별
		_refresh()
		spellbook.show_for(world, selected)
	if args.has("camp"):
		_go_camp()
	if args.has("shop"):
		_open_shop(args["shop"])
	if args.has("roll"):
		_visible_roll(selected, "dex", "sleight_of_hand", 15, _skill_name("sleight_of_hand"), func(_r: Dictionary) -> void: pass)
		if args["roll"] == "fail":
			Dice.force([2])
			_roll_ctx["result"] = Interact.visible_check(world, selected, "dex", "sleight_of_hand", 15)
			world["inspiration"] = 1
			_draw_roll()
		elif args["roll"] == "anim":
			# 캡처용: 주사위가 구르는 중(--frames로 고름)
			_roll_ctx["result"] = Interact.visible_check(world, selected, "dex", "sleight_of_hand", 15)
			_roll_ctx["rolling"] = true
			_draw_roll()
	if args.has("dialogue"):
		for o: Node in foes:
			if o.name == args["dialogue"]:
				_open_dialogue(o.get_meta("dialogue", ""), o)
	if args.has("preview"):
		var pp: PackedStringArray = args["preview"].split(",")
		_show_preview(Vector2i(int(pp[0]), int(pp[1])))
	_apply_cam_arg()
	_check_combat()


## 시작 맵 고르기: 캠프를 뺀 모든 맵을 단추로 늘어놓고 고른 맵 id를 돌려준다.
func _pick_map() -> String:
	var layer := CanvasLayer.new()
	layer.layer = 100
	add_child(layer)
	var bg := ColorRect.new()
	bg.color = Color("0c0b0e")
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(bg)
	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	layer.add_child(center)
	var box := VBoxContainer.new()
	box.add_theme_constant_override("separation", 8)
	center.add_child(box)
	box.add_child(S.title("맵 고르기 / Choose Map", 24))
	# 난이도(2026-12-05): 보통 / 어려움(적 역할 AI가 더 영리함 — 고블린이 후열을 노림)
	var diff_row := HBoxContainer.new()
	diff_row.alignment = BoxContainer.ALIGNMENT_CENTER
	diff_row.add_theme_constant_override("separation", 8)
	box.add_child(diff_row)
	var diff_btns: Array = []
	for d: Array in [["normal", "보통 / Normal"], ["hard", "어려움 / Hard"]]:
		var db := Button.new()
		db.text = d[1]
		db.toggle_mode = true
		db.custom_minimum_size = Vector2(150, 40)
		db.button_pressed = args.get("difficulty", "normal") == d[0]
		var did: String = d[0]
		db.pressed.connect(func() -> void:
			args["difficulty"] = did
			for o: Button in diff_btns:
				o.button_pressed = o == db)
		diff_row.add_child(db)
		diff_btns.append(db)
	var ids: Array = RulesDB.ids("map")
	ids.sort()
	var picked := [""]
	for id: String in ids:
		var e: Dictionary = RulesDB.get_entry("map", id)
		if e.get("camp", false):
			continue
		var nm: Variant = e.get("name", {})
		var label: String = "%s  (%s)" % [nm.get(UiText.lang, id) if nm is Dictionary else id, id]
		var btn := Button.new()
		btn.text = label
		btn.custom_minimum_size = Vector2(420, 48)
		btn.pressed.connect(func() -> void: picked[0] = id)
		box.add_child(btn)
	while picked[0] == "":
		await get_tree().process_frame
	layer.queue_free()
	return picked[0]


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


## 맵 하나를 화면에 올린다(처음 시작·맵 이동 공용).
func _setup_world(b: Dictionary, map_id: String) -> void:
	world = b["world"]
	if not world.has("options"):
		world["options"] = {}
	world["options"]["difficulty"] = args.get("difficulty", world["options"].get("difficulty", "normal"))  # --difficulty=hard
	party = b["party"]
	foes = b["foes"]
	for n: Node in [world["grid"], world["surfaces"], world["reactions"], world["turns"]]:
		add_child(n)
	for c: Node in party + foes:
		if c.get_parent() == null:
			add_child(c)
		Roster.add_art(c)
	sorted = Node3D.new()
	map_view = MapView.new()
	add_child(map_view)
	Sfx.set_ambience(str(RulesDB.get_entry("map", map_id).get("art", {}).get("ambience", "")))  # 맵 환경음(art.ambience = 소리 키)
	add_child(sorted)
	if highlights != null and highlights.get_parent() == self:
		move_child(highlights, -1)
	map_view.build(world["grid"], sorted, MapLoader.load_map(map_id))
	for c: Node in party + foes + world.get("roster", []):
		if world["grid"].creatures().has(c) and not views.has(c):
			var v: Node3D = ActorView.new()
			v.ground = map_view.ground_at
			v.free_pos = _free_pos
			v.setup(c, world["grid"])
			sorted.add_child(v)
			views[c] = v
	var start_cell: Vector2i = world["grid"].cell_of(party[0]) if not party.is_empty() else world["grid"].size / 2
	cam_target = V.pos(start_cell, world["grid"].height(start_cell)) + FOLLOW_UP
	_apply_camera()
	explore = Exploration.new()
	add_child(explore)
	explore.setup(world, party)
	explore.live = true  # 자유 탐험(턴 없이 이어 걷기 — Exploration.advance)
	if minimap != null:
		minimap.grid = world["grid"]


## 다른 맵으로(맵 이동·캠프). 지금 맵 상태를 맡겨 두고 파티만 데려간다.
## 페이드는 실제 플레이에서만(캡처·헤드리스 시험은 화면이 바로 보여야 한다)
func _use_fade() -> bool:
	if fade != null and args.get("fade", "") == "1":
		return true  # 캡처: --fade=1 페이드·지역 이름 보기
	return fade != null and not args.has("shot") and not args.has("autoplay") and DisplayServer.get_name() != "headless"


func _area_name(map_id: String) -> String:
	return UiText.name_of(RulesDB.get_entry("map", map_id).get("name", {"ko": map_id, "en": map_id}))


func _travel(to: String, spawn: String) -> void:
	world.erase("pending_travel")
	if _use_fade():
		await fade.cover(UiText.t("loading"))
	_close_dialogue()
	var carry := Travel.leave(world)
	var grid: Node = world["grid"]
	var keep: Array = party + world.get("roster", [])
	for c: Node in keep:
		if grid.creatures().has(c):
			grid.remove(c)
	for v in views.values():
		v.queue_free()
	views.clear()
	for n: Node in [world["grid"], world["surfaces"], world["reactions"], world["turns"], explore, map_view, sorted] + foes + world.get("summons", []):
		if is_instance_valid(n) and not n in keep:
			n.queue_free()
	var Sp: Variant = Spellcasting
	for id: Variant in Sp.instances.keys():
		Sp.end_instance(id)
	var b := Travel.enter(to, party, carry, spawn)
	_setup_world(b, to)
	exploring = true
	mode = "move"
	selected = party[0]
	world["at_camp"] = RulesDB.get_entry("map", to).get("camp", false)
	if world["at_camp"]:
		var r := Rest.long_rest(world, party, {"tiny_hut": true})  # 캠프에 오면 긴 휴식(보급품이 모자라면 부분 휴식)
		Dice.log_text(UiText.t("camp_rested") % (UiText.t("partial") if r.get("partial", false) else ""))
	_refresh()
	if _use_fade():
		fade.reveal(_area_name(to))


func _go_camp() -> void:
	var why := Travel.can_go_camp(world, selected)
	if why != "":
		_notify({"ok": false, "reason": why})
		return
	world["return_to"] = {"map": world["map_id"], "cell": [world["grid"].cell_of(selected).x, world["grid"].cell_of(selected).y]}
	call_deferred("_travel", "camp", "camp_entry")


func _begin_battle() -> void:
	if loot_win != null:
		loot_win.close()
	if explore != null:
		explore.stop_all()
		explore.pos.clear()  # 전투는 칸 가운데에서(화면은 미끄러져 들어간다)
	_apply_cam_arg()
	exploring = false
	if not world["turns"].in_combat:
		var zone_id: String = args.get("zone", "")
		if zone_id == "":
			for c in world["grid"].all_cells():
				if not world["grid"].zones(c).is_empty():
					zone_id = world["grid"].zones(c)[0]
					break
		world["turns"].start_combat(zone_id)
	_combat_intro()
	selected = null
	_refresh()
	_advance()


## 전투 시작 연출: 배너(기습 여부) + 소리 + 우선권 줄(초상·이니셔티브 숫자).
##   적 쪽에 기습당한 생물이 있으면 "기습!"(금빛), 파티가 기습당했으면 "기습당했다!"(붉게), 아니면 "전투 시작!".
func _combat_intro() -> void:
	var tm: Node = world["turns"]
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
	_flash_banner(UiText.t(key), 2.0, S.WARN if party_surprised else S.GOLD)
	Sfx.play(Sfx.combat_start_key(foes))
	init_intro.show_order(tm.order)
	var boss := _combat_boss()
	if boss != null:
		_boss_intro(boss)


## 전투 중인 보스(살아 있는 적 중 xp_category boss·miniboss — 처음 것). 없으면 null.
func _combat_boss() -> Node:
	var tm: Node = world["turns"]
	if not tm.in_combat:
		return null
	for c: Node in tm.order:
		if Vfx.is_boss(c) and not c.dead and c.team != "party":
			return c
	return null


## 보스 등장(검토 P2-10): 카메라가 보스로 1.6초 갔다가 돌아오고, 이름 배너(전투 시작 배너 뒤), 화면 위 큰 HP 막대.
func _boss_intro(b: Node) -> void:
	boss_bar.show_boss(b)
	if not views.has(b) or args.has("fast"):
		return
	var back_follow := follow
	follow = false
	var bc: Vector2i = world["grid"].cell_of(b)
	var tw := create_tween()
	tw.tween_interval(1.0)  # 전투 시작 배너를 먼저 보이고
	tw.tween_property(self, "cam_target", V.pos(bc, world["grid"].height(bc)) + FOLLOW_UP, 0.45).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tw.tween_callback(func() -> void:
		_flash_banner(b.label(), 1.6, S.WARN))  # 소리는 전투 시작 때 boss_start(Sfx.combat_start_key)
	tw.tween_interval(1.6)
	tw.tween_callback(func() -> void: follow = back_follow)


## 탐험 중 전투가 시작됐으면(발견·적대 행동) 턴제로 넘어간다.
## 자유 탐험: 화면이 따를 연속 위치(탐험 중 live일 때만 — 전투면 null → 칸 가운데)
func _free_pos(c: Node) -> Variant:
	if not exploring or explore == null or not explore.live or world["turns"].in_combat:
		return null
	return explore.pos_of(c)


func _check_combat() -> void:
	if exploring and world.has("pending_travel") and not world["turns"].in_combat:
		var pt: Dictionary = world["pending_travel"]
		world.erase("pending_travel")
		call_deferred("_travel", pt["to"], pt["spawn"])
		return
	if world.has("pending_ui") and dlg == null:
		var pu: Dictionary = world["pending_ui"]
		world.erase("pending_ui")
		if pu.has("shop"):
			_open_shop(pu["shop"])
	if exploring and world.has("pending_dialogue") and dlg == null and not world["turns"].in_combat:
		var pd: Dictionary = world["pending_dialogue"]
		world.erase("pending_dialogue")
		if pd.get("speaker") != null and pd["speaker"] in party:
			selected = pd["speaker"]
		if pd["id"] != "":
			_open_dialogue(pd["id"], pd["npc"])
	if exploring and world["turns"].in_combat:
		_close_dialogue()
		_begin_battle()


func _parse_args() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		args[kv[0]] = kv[1] if kv.size() > 1 else "true"


## 캡처용: --cam=x,y면 그 칸을 보고 따라가지 않는다(--zoom=배율)
func _apply_cam_arg() -> void:
	if args.has("zoom"):
		cam_zoom = float(args["zoom"])
	if args.has("cam"):
		var cp: PackedStringArray = args["cam"].split(",")
		var cc := Vector2i(int(cp[0]), int(cp[1]))
		follow = false
		cam_target = V.pos(cc, world["grid"].height(cc))
		_apply_camera()


## 도트 화면(pixel_view.gd): --pixel=<1도트 px>(0 = 끔), --pixel_ss=<초표본>, --pixel_palette=0이면 색 줄이기 끔,
## --pixel_outline=0이면 외곽선 끔
func _setup_pixel() -> void:
	pixel = PixelView.new()
	pixel.scale_px = int(args.get("pixel", str(pixel.scale_px)))
	pixel.ss = maxi(1, int(args.get("pixel_ss", str(pixel.ss))))
	pixel.palette = args.get("pixel_palette", "0") != "0"
	pixel.outline = args.get("pixel_outline", "1") != "0"
	pixel.lighting = args.get("pixel_light", "1") != "0"  # 화면에 씌우는 빛과 그림자(--pixel_light=0이면 끔)
	if args.has("grade"):
		pixel.grade_override = float(args["grade"])  # 해질녘 보정 세기(--grade=0이면 끔 — 비교용)
	pixel.reflection = args.get("pixel_reflect", "1") != "0"  # 물 반사 거울 카메라(--pixel_reflect=0이면 끔)
	MapView.reflect_doubles = pixel.reflection
	add_child(pixel)
	pixel.setup(camera)
	# 도트 화면이면 키트 그림도 도트 변환본(assets/pixel_kit — tools/pixelize_kit.py), --pixel_art=0이면 원본 그대로
	DungeonKit.art_dir = PIXEL_KIT_DIR if pixel.scale_px > 0 and args.get("pixel_art", "1") != "0" else ""
	MapView.art_dots = 32.0 if DungeonKit.art_dir != "" else 0.0
	# 캐릭터 도트 그림(컷아웃 뼈대를 도트 해상도로, 3단 음영): 도트 화면 기본, --pixel_chars=0이면 매끈한 그림
	preload("res://scenes/battle/cutout_rig.gd").pixel = pixel.scale_px > 0 and args.get("pixel_chars", "1") != "0"
	# 간이 3D 인형(위에서 본 입체 캐릭터, doll_rig.gd): 도트 캐릭터 기본, --doll=0이면 옛 컷아웃 평면 그림
	preload("res://scenes/battle/doll_rig.gd").enabled = args.get("doll", "1") != "0"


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
		if o.has("loot") or o.has("lock") or o.has("door") or o.has("contents") or o.get("blocks_movement", true):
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
		var gs: Vector2i = world["grid"].size
		cam_target.x = clampf(cam_target.x, 0.0, float(gs.x))
		cam_target.z = clampf(cam_target.z, 0.0, float(gs.y))
	camera.transform = V.camera_transform(cam_target + (vfx.shake_offset() if vfx != null else Vector3.ZERO))
	# 도트 화면은 확대를 단계로 끊는다(그림 1도트 = 화면 정수 칸 — pixel_view.ZOOM_STEPS)
	var z := PixelView.snap_zoom(cam_zoom) if pixel != null and pixel.scale_px > 0 else cam_zoom
	camera.size = V.ortho_size(get_viewport().get_visible_rect().size.y, z)


func _on_zoom(factor: float, _at: Vector2) -> void:
	cam_zoom = clampf(cam_zoom * factor, 0.45, 2.2)


func _input(event: InputEvent) -> void:
	# 마지막 입력 장치(터치·진짜 마우스)만 기록한다 — 이벤트는 소비하지 않는다
	if event is InputEventScreenTouch:
		touch_ui = true
	elif event is InputEventMouseMotion and event.device != InputEvent.DEVICE_ID_EMULATION and event.relative.length() > 0.5:
		touch_ui = false


func _build_info_card(parent: Control) -> void:
	info_card = PanelContainer.new()
	info_card.add_theme_stylebox_override("panel", S.panel(12, S.BRONZE, S.BG, 2))
	info_card.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	info_card.custom_minimum_size = Vector2(380, 0)
	info_card.visible = false
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 10)
	info_card.add_child(row)
	var col := VBoxContainer.new()
	col.add_theme_constant_override("separation", 2)
	col.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	row.add_child(col)
	info_title = S.title("", 18)
	col.add_child(info_title)
	info_body = Label.new()
	info_body.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	info_body.custom_minimum_size = Vector2(360, 0)
	info_body.add_theme_font_size_override("font_size", 13)
	info_body.add_theme_color_override("font_color", S.TEXT)
	col.add_child(info_body)
	info_hint = Label.new()
	info_hint.add_theme_font_size_override("font_size", 12)
	info_hint.add_theme_color_override("font_color", S.GOLD_SOFT)
	col.add_child(info_hint)
	var x := Button.new()
	x.text = "×"
	x.focus_mode = Control.FOCUS_NONE
	x.custom_minimum_size = Vector2(40, 40)
	x.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	x.pressed.connect(_cancel_mode)
	row.add_child(x)
	parent.add_child(info_card)


## 고른 행동이 있으면 설명 카드를 채워 보인다(대상 고르는 동안 계속).
func _update_info_card() -> void:
	if info_card == null:
		return
	var key: String = hotbar.selected_key if hotbar != null else ""
	if key == "" or selected == null:
		info_card.visible = false
		return
	var i := ActionInfo.describe(world, selected, key, exploring)
	info_title.text = i["title"]
	var lines: PackedStringArray = [i["meta"]]
	for k: String in ["dice", "desc"]:
		if i[k] != "":
			lines.append(i[k])
	if i["why"] != "":
		lines.append("— " + i["why"])
	info_body.text = "\n".join(lines)
	info_hint.text = UiText.t("info_tap_again") if armed_self == key else UiText.t("info_pick_target")
	info_card.visible = true


func _unhandled_input(event: InputEvent) -> void:
	if level_win != null and level_win.visible:
		return  # 레벨 업 창이 떠 있는 동안 맵 입력 없음(Esc는 창이 받는다)
	if (defeat_win != null and defeat_win.visible) or (fade != null and fade.is_busy()):
		return  # 패배 화면·전환 페이드 중엔 맵 입력 없음
	if event is InputEventKey and event.pressed:
		# 자리 키로 판정: 아이패드 키보드가 한글 입력 상태면 keycode가 'ㅑ' 등으로 와서 I·K가 안 먹는다
		var key: Key = event.physical_keycode if event.physical_keycode != KEY_NONE else event.keycode
		var pan := {KEY_LEFT: Vector2(-40, 0), KEY_RIGHT: Vector2(40, 0), KEY_UP: Vector2(0, -40), KEY_DOWN: Vector2(0, 40)}
		if not exploring and key in [KEY_W, KEY_A, KEY_S, KEY_D]:
			# 전투 중 WASD = 키 한 번에 1칸 걷기(사용자 결정 2026-11-30, 이동력 소모·기회 공격은 클릭 이동과 같다).
			# 다른 WASD 키를 같이 누르고 있으면 대각선. 길게 눌러 되풀이되는 입력은 버린다(실수로 위협 범위에 들어가지 않게). 화면 이동은 방향키.
			if not event.echo:
				_combat_step(key)
			return
		if pan.has(key):
			follow = false
			cam_target += V.pan_delta(pan[key], cam_zoom)
		elif key == KEY_I or key == KEY_C:
			_toggle_sheet()
		elif key == KEY_K:
			_toggle_spellbook()
		elif key == KEY_J:
			_toggle_journal()  # 퀘스트 일지(B17)
			_refresh()
		elif (key == KEY_ENTER or key == KEY_KP_ENTER) and not _picked.is_empty():
			_cast_picked()
		elif key >= KEY_0 and key <= KEY_9 and not event.echo:
			# BG3: 숫자키 = 단축 막대 칸(1~9, 0 = 10번째)
			var idx := 9 if key == KEY_0 else int(key - KEY_1)
			if idx < hotbar.slot_keys.size():
				_on_action(str(hotbar.slot_keys[idx]))
		elif key == KEY_SPACE and not event.echo and not exploring:
			_end_turn()  # BG3: Space = 턴 끝내기
		elif key == KEY_T and not event.echo:
			_toggle_turn_mode()  # 수동 턴제(룰북 5단계 — 적 없는 턴제, 파티만 순서대로)
		elif key == KEY_H and not event.echo:
			_toggle_reveal_hp()  # 모든 HP 보기 켜고 끄기(iPad 키보드 — 누르고 있는 Shift 대신)
		elif key == KEY_G and not event.echo:
			_toggle_highlight()  # 상호작용 물체 강조 켜고 끄기(누르고 있는 Alt 대신)
		elif key == KEY_Z and not event.echo:
			_on_action("jump")  # BG3: Z 점프
		elif key == KEY_V and not event.echo:
			_on_action("shove")  # BG3: V 밀치기
		elif key == KEY_ESCAPE:
			if not close_top_window():
				_cancel_mode()
		return
	router.handle(event, Time.get_ticks_msec())


func _process(delta: float) -> void:
	router.update(Time.get_ticks_msec())
	_check_manual_turn()
	if exploring and dlg == null and explore != null and explore.live and not world["turns"].in_combat:
		var was: bool = not explore.walks.is_empty()
		explore.advance(delta)
		_check_combat()
		if was and explore.walks.is_empty():
			_refresh()  # 다 걸었다 — 단축 막대·상태 줄을 새 자리로
	if exploring and dlg == null and not args.has("shot"):
		_tick_acc += delta
		if _tick_acc >= TICK_SEC:
			_tick_acc = 0.0
			explore.tick()
			_refresh()
			_check_combat()
	_wasd_walk()
	if follow and selected != null and views.has(selected):
		cam_target = cam_target.lerp(views[selected].position + FOLLOW_UP, minf(1.0, delta * 4.0))
	_apply_camera()
	if pixel != null:
		pixel.sync()
		if map_view != null and map_view.lighting_version != _light_ver:
			_light_ver = map_view.lighting_version
			pixel.set_lighting(map_view.lighting)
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
	_frames += 1
	if args.has("hover") and _frames == int(args.get("frames", "30")) - 3:
		# 캡처용: --hover=x,y 칸에 마우스를 올린 것처럼 미리보기(대상 막대·확률), --mode=act:attack 등
		if args.has("mode"):
			mode = args["mode"]
		var hv: PackedStringArray = args["hover"].split(",")
		_show_preview(Vector2i(int(hv[0]), int(hv[1])))
	if args.has("fx") and _frames == int(args.get("frames", "30")) - int(args.get("fx_lead", "10")):
		vfx.demo(str(args["fx"]).split(","), selected)  # 캡처용: --fx=이름,이름 --fx_lead=찍기 몇 프레임 전
	if args.has("cond") and _frames == int(args.get("frames", "30")) - int(args.get("fx_lead", "10")):
		# 캡처용: --cond=조건,조건 상태 고리 효과만(규칙 상태는 그대로) — 파티 다음 적 순서로 하나씩 붙인다
		var who: Array = party + foes
		var ids := str(args["cond"]).split(",")
		for i in mini(ids.size(), who.size()):
			vfx._on_cond_on(who[i], ids[i])
	if args.has("action") and _frames == int(args.get("frames", "30")) - 5:
		# 캡처용: --action=<행동 키> 단축 막대에서 고른 것처럼(설명 카드), --touch면 터치로
		touch_ui = args.has("touch")
		_on_action(args["action"])
	if args.has("do_from") and _frames == int(args.get("do_at", "20")) - 20:
		_capture_place()  # 먼저 옮겨 두고(화면이 미끄러져 들어가는 시간) 행동은 do_at에
	if args.has("do") and _frames == int(args.get("do_at", "20")):
		_capture_do()
	if args.has("resize") and _frames == int(args.get("resize_at", "10")):
		# 캡처용: --resize=WxH --resize_at=<프레임> 실행 중 창 크기 바꾸기(아이패드 돌리기 흉내)
		var wh: PackedStringArray = str(args["resize"]).split("x")
		get_window().size = Vector2i(int(wh[0]), int(wh[1]))
	if args.has("shots") and str(_frames) in str(args["shots"]).split(","):
		# 연출 점검(2026-12-05): --shots=f1,f2,... 프레임마다 찍어 한 장(가로로 이어 붙임 — shot 경로)으로
		_shot_frames.append(get_viewport().get_texture().get_image())
	if args.has("shot") and _frames == int(args.get("frames", "30")):
		if not _shot_frames.is_empty():
			_save_sheet(args["shot"])
		else:
			get_viewport().get_texture().get_image().save_png(args["shot"])
		get_tree().quit()


var _shot_frames: Array = []


## 연출 점검용 행동(2026-12-05): --do=<move|attack|spell:id>@x,y [--do_dice=n,n,...] [--do_by=생물 이름] — do_at 프레임에 실행하고
## 판정 기록(굴림 로그)을 출력한다. 연출(타격 효과·피해 숫자·피격 동작)이 판정과 맞는지 --shots로 시간 순서대로 찍어 본다.
func _capture_do() -> void:
	var spec: PackedStringArray = str(args["do"]).split("@")
	var xy: PackedStringArray = spec[1].split(",")
	_capture_actor()
	selected.reset_turn()
	mode = spec[0]
	if args.has("do_dice"):
		var vals: Array = []
		for v: String in str(args["do_dice"]).split(","):
			vals.append(int(v))
		Dice.force(vals)
	var before: int = Dice.roll_log.size()
	_execute(Vector2i(int(xy[0]), int(xy[1])))
	for r: Dictionary in Dice.roll_log.slice(before):
		print("판정: ", str(r.get("text", r)))


func _capture_actor() -> void:
	if args.has("do_by"):
		for o: Node in party + foes:
			if o.name == args["do_by"]:
				selected = o
	if selected == null:
		selected = party[0]


func _capture_place() -> void:
	_capture_actor()
	var fp: PackedStringArray = str(args["do_from"]).split(",")
	world["grid"].move_creature(selected, Vector2i(int(fp[0]), int(fp[1])))
	if views.has(selected):
		views[selected].sync()


func _save_sheet(path: String) -> void:
	var w := 0
	var h := 0
	var k := float(args.get("sheet_scale", "0.5"))
	var imgs: Array = []
	for im: Image in _shot_frames:
		var c := im.duplicate()
		c.resize(int(im.get_width() * k), int(im.get_height() * k), Image.INTERPOLATE_BILINEAR)
		imgs.append(c)
		w += c.get_width()
		h = maxi(h, c.get_height())
	var sheet := Image.create(w, h, false, imgs[0].get_format())
	var x := 0
	for c: Image in imgs:
		sheet.blit_rect(c, Rect2i(Vector2i.ZERO, c.get_size()), Vector2i(x, 0))
		x += c.get_width()
	sheet.save_png(path)


## 탐험 중 WASD = 고른 캐릭터 직접 걷기(컨트롤러식, 화면 기준 — 카메라 회전 없음: W 북·S 남·A 서·D 동, 둘 누르면 대각선).
## 누르고 있는 동안 걸음이 끝나 갈 때마다 한 칸씩. 묶인 파티원은 따라온다(Exploration.step_dir).
func _wasd_walk() -> void:
	if not exploring or dlg != null or selected == null or selected.team != "party" or not views.has(selected):
		return
	if (sheet != null and sheet.visible) or (spellbook != null and spellbook.visible) or (level_win != null and level_win.visible):
		return
	var fo := get_viewport().gui_get_focus_owner()
	if fo is LineEdit or fo is TextEdit:
		return
	var d := Vector2i.ZERO
	if Input.is_physical_key_pressed(KEY_W):
		d.y -= 1
	if Input.is_physical_key_pressed(KEY_S):
		d.y += 1
	if Input.is_physical_key_pressed(KEY_A):
		d.x -= 1
	if Input.is_physical_key_pressed(KEY_D):
		d.x += 1
	if d == Vector2i.ZERO:
		return
	if explore.live:
		explore.take_lead(selected)
		if explore.push_dir(selected, d):
			follow = true
			_clear_preview()
		return
	if views[selected].steps_left() > 1:
		return
	if explore.step_dir(selected, d):
		follow = true
		_clear_preview()
		_refresh()
		_check_combat()


# ======================================================================
# 턴 흐름
# ======================================================================

func _advance() -> void:
	var tm: Node = world["turns"]
	var steps_left := int(args.get("steps", "-1"))
	while tm.in_combat:
		var group: Array = tm.current_group()
		if group.is_empty():
			break
		# 쓰러진 파티원(사망 내성은 턴 시작에 이미 굴림)은 할 수 있는 것이 없다 — 플레이어가 턴 끝을 누르지 않아도 넘긴다(2026-12-05)
		var downed: Array = group.filter(func(m: Node) -> bool: return m.team == "party" and not m.has_meta("summoner") and m.is_down())
		if not downed.is_empty():
			for m: Node in downed:
				tm.end_turn(m)
			continue
		var c: Node = group[0]
		var ai: bool = c.team != "party" or c.has_meta("summoner") or args.has("autoplay") or steps_left > 0
		if not ai:
			if not group.has(selected):
				selected = group[0]
			busy = false
			_refresh()
			if args.has("select"):
				# 캡처용: --shot이면 차례가 아니어도 그 캐릭터를 고른다
				for m: Node in (party if args.has("shot") else group):
					if m.name == args["select"]:
						selected = m
			if args.has("precast"):
				# 시험용: --precast=주문@x,y[;주문@x,y]
				var pc: Node = selected
				for o: Node in party:
					if o.name == args.get("select", ""):
						pc = o
				for part: String in args["precast"].split(";"):
					var sp: PackedStringArray = part.split("@")
					var xy: PackedStringArray = sp[1].split(",")
					pc.spells.append(sp[0])
					pc.reset_turn()
					var pr: Dictionary = Spellcasting.cast(world, pc, sp[0], Vector2i(int(xy[0]), int(xy[1])))
					if not pr.get("ok", false):
						print("precast ", sp[0], ": ", pr.get("reason", ""))
				args.erase("precast")
				map_view.refresh()
			if args.has("mode"):
				mode = args["mode"]
				if mode.begins_with("act:"):
					hotbar.selected_key = mode.trim_prefix("act:")
					hotbar.tab = "spells" if mode.begins_with("act:spell:") else hotbar.tab
			_refresh()
			if args.has("preview"):
				var p: PackedStringArray = args["preview"].split(",")
				if p.size() == 2:
					_show_preview(Vector2i(int(p[0]), int(p[1])))
				else:
					for o: Node in party + foes:
						if o.name == args["preview"]:
							_show_preview(world["grid"].cell_of(o))
			return
		busy = true
		selected = c
		_refresh()
		if not args.has("fast") and steps_left < 0 and _party_sees(c):
			await get_tree().create_timer(0.6).timeout  # 파티가 못 보는 적(안개·어둠·숨음)은 쉼 0(검토 P2-9)
		await _ai_turn(c)
		_refresh()
		if tm.in_combat:
			tm.end_turn(c)
		if steps_left > 0:
			steps_left -= 1
			args["steps"] = str(steps_left)
	busy = false
	_refresh()
	if not tm.in_combat:
		banner.add_theme_color_override("font_color", S.GOLD)
		banner.text = UiText.t("victory") if tm.result == "victory" else UiText.t("defeat")
		banner.visible = tm.result == "victory" or args.has("autoplay")
		if tm.result != "victory" and not args.has("autoplay"):
			defeat_win.open(_can_load_here())
			defeat_win.move_to_front()
		if tm.result == "victory":
			# 승리 배너는 마지막 적 연출(느린 화면) 뒤에 페이드로 떠서 2.2초 머문다(검토 P2-5)
			var wait: float = vfx.finale_t if vfx != null else 0.0
			vfx.finale_t = 0.0
			banner.modulate.a = 0.0
			var btw := banner.create_tween()
			btw.tween_interval(wait)
			btw.tween_property(banner, "modulate:a", 1.0, 0.35)
			btw.tween_interval(2.2)
			btw.tween_property(banner, "modulate:a", 0.0, 0.4)
			btw.tween_callback(func() -> void:
				if banner.text == UiText.t("victory"):
					banner.visible = false
				banner.modulate.a = 1.0)
		Sfx.play("victory" if tm.result == "victory" else "defeat", {"delay": 0.5})  # 마지막 쓰러짐 소리 뒤에
		if tm.result == "victory" and not args.has("autoplay"):
			# 이기면 탐험으로 돌아간다(경험치·구역 보상)
			exploring = true
			explore.check_zone_rewards()
			selected = party.filter(func(p: Node) -> bool: return not p.dead)[0]
			explore.leader = selected
			mode = "move"
			_refresh()


## 모든 생물 HP 보기(H·화면 버튼 — 켜고 끄기).
## 수동 턴제 켜고 끄기(2026-12-05, B16 — 룰북 5단계 '탐험 중 버튼으로 턴제 전환'). 진짜 전투 중에는 아무것도 안 한다.
func _toggle_turn_mode() -> void:
	var tm: Node = world["turns"]
	if manual_on and tm.mode == "manual":
		if busy:
			return
		_clear_preview()
		tm.end_manual()
		manual_on = false
		exploring = true
		if selected == null or selected.dead:
			selected = party.filter(func(p: Node) -> bool: return not p.dead)[0]
		explore.leader = selected
		mode = "move"
		_flash_banner(UiText.t("turn_mode_off"))
	elif exploring and not tm.in_combat and dlg == null:
		if explore != null:
			explore.stop_all()
			explore.pos.clear()  # 턴제는 칸 가운데에서
		var members: Array = party.filter(func(p: Node) -> bool: return not p.dead and world["grid"].creatures().has(p))
		if members.is_empty():
			return
		exploring = false
		manual_on = true
		tm.start_manual(members)
		selected = null
		_flash_banner(UiText.t("turn_mode_on"))
		_advance()
	if turn_btn != null:
		turn_btn.button_pressed = manual_on
	_refresh()


## 수동 턴제 중 적이 알아채거나 적대 행동을 하면 진짜 전투가 된다 — 화면도 전투로(_process가 본다).
func _check_manual_turn() -> void:
	if not manual_on or world["turns"].mode == "manual":
		return
	manual_on = false
	if turn_btn != null:
		turn_btn.button_pressed = false
	if world["turns"].in_combat:
		_combat_intro()
		if not busy:
			selected = null
			_advance()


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
	if loot_win != null and loot_win.visible:
		loot_win.close()
	if examine_win != null and examine_win.visible:
		examine_win.close()
	armed_self = ""
	_picked = []
	_picked_mode = ""
	mode = "move"
	hotbar.selected_key = ""
	_clear_preview()
	_refresh()


func _end_turn() -> void:
	if busy or selected == null:
		return
	_clear_preview()
	world["turns"].end_turn(selected)
	selected = null
	_advance()


func _select(c: Node) -> void:
	follow = true
	if sheet.visible:
		sheet.creature = c  # 캐릭터 창은 고른 캐릭터를 따라간다
	if exploring:
		if c.dead:
			return
		selected = c
		explore.leader = c
		_clear_preview()
		_refresh()
		return
	if not world["turns"].in_combat or not c in world["turns"].order:
		# 전투에 끼지 않은 파티원: 실시간으로 직접 옮길 수 있다
		selected = c
		mode = "rt_move"
		_clear_preview()
		_refresh()
		return
	if busy or not world["turns"].is_current(c):
		return
	selected = c
	_clear_preview()
	_refresh()


# ======================================================================
# 미리보기 → 확정
# ======================================================================

func _on_preview(pos: Vector2) -> void:
	if (busy and mode != "rt_move") or selected == null or dlg != null:
		return
	_show_preview(_pick(pos))


func _show_preview(cell: Vector2i) -> void:
	preview_cell = cell
	preview_data = _compute_preview(cell)
	preview_data["spread"] = world["surfaces"].preview_spread()
	highlights.queue_redraw()
	var text: String = preview_data.get("text", "")
	tooltip_label.text = text
	tooltip_label.visible = text != ""
	var screen := camera.unproject_position(V.top(world["grid"], cell)) if world["grid"].in_bounds(cell) else Vector2.ZERO
	_show_target_info(cell, screen)
	tooltip.visible = text != "" or tp_chips.get_child_count() > 0
	tooltip.reset_size()
	var vp := tooltip.get_viewport_rect().size  # UI 창 크기(도트 화면 SubViewport가 아니라)
	tooltip.position = screen + Vector2(30, -100)  # 확률(큰 %) 바로 오른쪽
	if tooltip.position.x + tooltip.size.x > vp.x - 8:
		tooltip.position.x = screen.x - 34 - tooltip.size.x  # 오른쪽 끝이면 왼쪽으로
	tooltip.position.y = clampf(tooltip.position.y, 8.0, maxf(8.0, vp.y - tooltip.size.y - 8.0))


## BG3 대상 막대: 커서 아래 생물의 이름·레벨·HP·상태, 노리는 중이면 유리·불리·보정 칩과 커서 옆 확률.
func _show_target_info(cell: Vector2i, screen: Vector2) -> void:
	if target_panel == null:
		return
	var g: Node = world["grid"]
	var t: Node = g.creature_at(cell) if g.in_bounds(cell) else null
	for ch in tp_chips.get_children():
		tp_chips.remove_child(ch)  # 바로 빼야 칸 옆 상자 크기·보임이 이번 프레임에 맞는다
		ch.queue_free()
	if t == null or (t != selected and not views.has(t)) or (views.has(t) and not views[t].visible):
		target_panel.visible = false
		hit_label.visible = false
		hit_sub.visible = false
		return
	var info := Actions.target_info(t)
	_tp_creature = t
	tp_name.text = "%s  %s" % [info["name"], UiText.t("level_short") % int(info["level"])]
	tp_bar.creature = t
	tp_bar.hp_override = int(info["hp"])
	tp_bar.max_override = maxi(1, int(info["hp_max"]))
	var col: Color = S.HP_ALLY if t.team == "party" else (S.HP_ENEMY if selected != null and selected.is_hostile_to(t) else S.MOVE)
	tp_bar.color = col
	# 피해 미리보기(검토 P2-2): 노리는 공격의 피해 범위만큼 깎일 몫이 깜박이고, 최대 피해로 쓰러뜨릴 수 있으면 '처치 가능'
	var dmg: Dictionary = preview_data.get("damage", {}) if t != selected else {}
	tp_bar.preview_min = int(dmg.get("min", 0))
	tp_bar.preview_max = int(dmg.get("max", 0))
	tp_bar.queue_redraw()
	var kill := not dmg.is_empty() and int(dmg.get("max", 0)) >= int(info["hp"]) + int(info["temp_hp"])
	tp_hp.text = "%d/%d%s" % [int(info["hp"]), int(info["hp_max"]), "  (+%d)" % int(info["temp_hp"]) if int(info["temp_hp"]) > 0 else ""]
	if kill:
		tp_hp.text += "   " + UiText.t("can_kill")
	for ch in tp_conds.get_children():
		ch.queue_free()
	for cd: Dictionary in info["conditions"]:
		tp_conds.add_child(_chip(UiText.name_of(cd["name"]), S.TEXT_DIM, ""))
	var aiming := t != selected and not preview_data.is_empty()
	for r: Variant in (preview_data.get("advantage", []) if aiming else []):
		tp_chips.add_child(_chip(str(r), Color(0.35, 0.62, 0.36), "▲"))
	for r: Variant in (preview_data.get("disadvantage", []) if aiming else []):
		tp_chips.add_child(_chip(str(r), Color(0.72, 0.25, 0.22), "▼"))
	for m: Dictionary in (preview_data.get("mods", []) if aiming else []):
		tp_chips.add_child(_chip("%s %+d" % [m["text"], int(m["value"])], Color(0.35, 0.62, 0.36) if int(m["value"]) > 0 else Color(0.72, 0.25, 0.22), ""))
	target_panel.visible = true  # 경고(⚠)는 칸 옆 글 첫 줄에 있다
	var blocked: bool = preview_data.get("blocked", false)
	if aiming and preview_data.has("chance") and (preview_data.get("valid", false) or blocked):
		hit_label.text = "%d%%" % roundi(float(preview_data["chance"]) * 100)
		hit_label.position = screen + Vector2(-26, -96)
		hit_label.modulate = Color(1, 1, 1, 0.55) if blocked else Color.WHITE  # 가로막히면 흐리게
		hit_label.visible = true
		hit_sub.visible = blocked
		if blocked:
			hit_sub.reset_size()
			hit_sub.position = hit_label.position + Vector2(hit_label.size.x * 0.5 - hit_sub.size.x * 0.5, hit_label.size.y - 4)
	else:
		hit_label.visible = false
		hit_sub.visible = false


## 칩(BG3 유리·불리 표시): 색 테두리 둥근 판에 기호 + 글.
func _chip(text: String, color: Color, mark: String) -> Control:
	var p := PanelContainer.new()
	var sb := S.panel(10, color, Color(color, 0.28), 1)
	sb.set_content_margin_all(3)
	sb.content_margin_left = 8
	sb.content_margin_right = 8
	p.add_theme_stylebox_override("panel", sb)
	var l := Label.new()
	l.text = ("%s %s" % [mark, text]) if mark != "" else text
	l.add_theme_font_size_override("font_size", 13)
	l.add_theme_color_override("font_color", S.TEXT)
	p.add_child(l)
	p.mouse_filter = Control.MOUSE_FILTER_IGNORE
	return p


func _clear_preview() -> void:
	preview_cell = Vector2i(-1, -1)
	preview_data = {}
	tooltip.visible = false
	if target_panel != null:
		target_panel.visible = false
		hit_label.visible = false
		hit_sub.visible = false
	router.previewed_cell = Vector2i(-1, -1)
	highlights.queue_redraw()


func _compute_preview(cell: Vector2i) -> Dictionary:
	var g: Node = world["grid"]
	var c := selected
	if not g.in_bounds(cell):
		return {}
	if mode == "rt_move":
		var rp: Dictionary = g.find_path(c, cell, -1, party)
		if rp.is_empty():
			return {"valid": false}
		return {"valid": true, "path": rp["path"].slice(0, int(explore.rt_budget.get(c, c.speed()))), "text": UiText.t("rt_move") % int(explore.rt_budget.get(c, c.speed()))}
	if mode.begins_with("act:"):
		var ap: Dictionary = Actions.preview(world, c, mode.trim_prefix("act:"), cell, exploring)
		var ao := {"valid": ap.get("valid", false), "text": "\n".join(PackedStringArray(ap.get("lines", [])))}
		for k: String in ["chance", "advantage", "disadvantage", "mods", "blocked", "damage"]:
			if ap.has(k):
				ao[k] = ap[k]
		if ap.has("warning"):
			ao["warning"] = ap["warning"]  # 아군·중립 공격 경고(BG3 — 붉은 표시)
			ao["text"] = "⚠ %s\n%s" % [ap["warning"], ao["text"]]
		for k: String in ["path", "path_from", "jump"]:
			if ap.has(k):
				ao[k] = ap[k]
		if ap.has("area"):
			ao["area"] = ap["area"]
			ao["partial"] = ap.get("partial", [])
			ao["shape"] = ap.get("shape", {})
		return ao
	if exploring:
		return _explore_preview(cell)
	var target: Node = g.creature_at(cell)
	var lines: PackedStringArray = []
	var out := {"valid": true}
	if mode == "move" and target == null:
		# 턴제(전투·수동 턴제)에서도 상자·시체를 연다(BG3 — 옆이면 행동 없이 전리품 창, 멀면 옆 칸까지 걷고 다시 누른다)
		var lk := _loot_kind(cell)
		if lk != "":
			if g.distance(g.cell_of(c), cell) <= 1:
				return {"valid": true, "loot": lk, "text": UiText.t("loot_corpse") if lk == "corpse" else UiText.t("loot")}
			lines.append(UiText.t("loot_corpse") if lk == "corpse" else UiText.t("loot"))
	if mode == "move" and (target == null or (target != c and not c.is_hostile_to(target))) and (target != null or g.blocks_movement(cell)):
		# 벽·막힌 칸·아군이 선 칸: 가장 가까운 닿는 칸으로(BG3)
		var near := _nearest_open(cell)
		if near.x < 0:
			return {"valid": false, "text": UiText.t("blocked") % "-"}
		out["dest"] = near
		cell = near
		target = null
	if mode == "move" and target == null:
		var p := Combat.preview_move(world, c, cell)
		if not p.get("valid", false) or p["cost"] > int(c.turn.get("movement", 0)):
			return {"valid": false, "text": UiText.t("blocked") % "-"}
		out["path"] = p["path"]
		out["oa"] = p["opportunity_attacks"].map(func(o: Dictionary) -> Vector2i: return o["cell"])
		lines.append(UiText.t("move_cost") % [p["cost"], int(c.turn["movement"]) - p["cost"]])
		if not out["oa"].is_empty():
			lines.append(UiText.t("opportunity") % out["oa"].size())
	elif target != null and target != c and not target.dead and ((mode == "move" and c.is_hostile_to(target)) or mode == "attack"):
		var p := Combat.preview_attack(world, c, target)
		if not p.get("valid", false):
			if p.get("blocked", false):
				return {"valid": false, "text": UiText.t("blocked") % p.get("reason", ""), "chance": p.get("hit_chance", 0.0), "blocked": true}
			return {"valid": false, "text": UiText.t("blocked") % p.get("reason", "")}
		out["chance"] = p["hit_chance"]
		out["damage"] = p["damage"]
		out.merge(Actions.roll_chips(p), true)
		var ffw := Actions.friendly_fire_warning(c, target)
		if ffw != "":
			out["warning"] = ffw
			lines.append("⚠ " + ffw)
		lines.append(UiText.t("hit_chance") % roundi(p["hit_chance"] * 100))
		lines.append(UiText.t("damage_range") % [p["damage"]["min"], p["damage"]["max"], p["damage"]["avg"]])
		if p.has("high_ground"):
			lines.append(UiText.t("high_ground") % p["high_ground"])
		if "근접 위협" in p.get("disadvantage", []):
			lines.append(UiText.t("threatened"))
	elif mode == "shove" and target != null:
		var p := Physics.preview_shove(g, c, target, c.team == target.team)
		if not p["valid"] or g.distance_between(c, target) > 1:
			return {"valid": false, "text": UiText.t("blocked") % p.get("reason", "")}
		out["path"] = p["path"]
		out["path_from"] = g.cell_of(target)
		lines.append(UiText.t("shove_chance") % [roundi(p["chance"] * 100), p["distance"]])
		if p["fall_levels"] > 0:
			lines.append(UiText.t("fall") % p["fall_levels"])
		var reacts: Array = world["surfaces"].preview_tile_damage([p["landing"]], "fire")
		if g.surface_id(p["landing"]) != "":
			lines.append(g.surface_id(p["landing"]))
	elif mode == "jump":
		var why := Combat.jump_problem(g, c, cell)
		out["valid"] = why == "" and int(c.turn.get("movement", 0)) >= Combat.JUMP_MOVE_COST and int(c.turn.get("bonus", 0)) > 0
		out["path"] = [cell]
		out["jump"] = 1
		var drop: int = g.height(g.cell_of(c)) - g.height(cell)
		lines.append(UiText.t("jump"))
		if why != "":
			lines.append(why)
		if drop >= 2:
			lines.append(UiText.t("fall") % drop)
	elif mode.begins_with("spell:"):
		var sid := mode.trim_prefix("spell:")
		var p := Spellcasting.preview(world, c, sid, cell)
		out["valid"] = p["valid"]
		out["area"] = p["cells"]
		out["partial"] = p.get("partial", [])
		out["shape"] = p.get("shape", {})
		lines.append(UiText.name_of(RulesDB.get_entry("spell", sid)["name"]))
		if not p["valid"]:
			lines.append(UiText.t("blocked") % p["reason"])
		for row: Dictionary in p["targets"]:
			var t: Node = row["creature"]
			var check: Dictionary = RulesDB.get_entry("spell", sid)["effects"].get("check", {})
			if row.has("chance") and t == target:
				out["chance"] = row["chance"]  # 커서 옆 확률(내성 주문은 실패 확률)
			if check.get("type") == "save":
				lines.append(UiText.t("fail_chance") % [t.label(), roundi(row["chance"] * 100)])
			elif row.has("chance"):
				lines.append("%s: %s" % [t.label(), UiText.t("hit_chance") % roundi(row["chance"] * 100)])
		if not p["reactions"].is_empty():
			out["reaction_cells"] = p["reactions"].map(func(r: Dictionary) -> Vector2i: return r["cell"])
			var names := {}
			for r: Dictionary in p["reactions"]:
				names[_reaction_label(r)] = true
			lines.append(UiText.t("reaction_preview") % ", ".join(names.keys()))
	else:
		return {}
	var spread: Array = world["surfaces"].spread_warnings(party)
	if not spread.is_empty():
		lines.append(UiText.t("spread_warning") % ", ".join(spread.map(func(x: Node) -> String: return x.label())))
	out["text"] = "\n".join(lines)
	return out


func _on_confirm(pos: Vector2) -> void:
	if (busy and mode != "rt_move") or selected == null or dlg != null:
		return
	var cell := _pick(pos)
	if cell != preview_cell:
		if router.sticky and preview_cell.x >= 0:
			cell = preview_cell  # 터치 두 번째 탭이 첫 탭 자리 가까이면(비탈·카메라가 움직여 칸이 한 칸 어긋나도) 미리본 칸 그대로
		else:
			_show_preview(cell)  # 미리보기가 늦었으면(바쁜 동안 마우스가 움직임) 지금 칸으로 다시 — 클릭이 조용히 버려지지 않게
	if not preview_data.get("valid", false):
		return
	if mode == "rt_move":
		explore.realtime_move(selected, cell)
		_clear_preview()
		_refresh()
	elif mode.begins_with("act:"):
		_act_execute(mode.trim_prefix("act:"), cell)
	elif exploring:
		_explore_execute(cell)
	else:
		_execute(cell)


# ======================================================================
# 탐험(6단계): 이동·은신·상호작용·대화·휴식·저장
# ======================================================================

func _trap_at(cell: Vector2i) -> Dictionary:
	for t: Dictionary in world.get("traps", []):
		if t.get("found", false) and t["state"] == "armed" and Vector2i(int(t["cell"][0]), int(t["cell"][1])) == cell:
			return t
	return {}


func _examine_at(cell: Vector2i) -> Dictionary:
	for e: Dictionary in world.get("examines", []):
		if not e.get("done", false) and Vector2i(int(e["cell"][0]), int(e["cell"][1])) == cell:
			return e
	return {}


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
	if key == "throw":
		var obj := Actions._throwable(world, c)
		return Physics.throw_range_tiles(c, float(obj.get("weight_kg", 10))) if not obj.is_empty() else 0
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


## 칸에 열 수 있는 것: "corpse"(뒤질 시체) / "loot"(잠기지 않은 상자) / ""
func _loot_kind(cell: Vector2i) -> String:
	var g: Node = world["grid"]
	var corpse: Node = g.corpse_at(cell)
	if corpse != null and g.creature_at(cell) == null and not corpse in party and (not Interact.corpse_contents(corpse).is_empty() or Interact.corpse_item(corpse) != ""):
		return "corpse"
	var obj: Dictionary = g.object_at(cell)
	if not obj.get("lock", {}).get("locked", false) and not obj.get("loot", {}).is_empty():
		return "loot"
	return ""


## 칸에서 할 수 있는 탐험 행동: {"kind", ...}
func _explore_action(cell: Vector2i) -> Dictionary:
	var g: Node = world["grid"]
	var target: Node = g.creature_at(cell)
	if target != null and target != selected:
		if world.get("at_camp", false) and target in world.get("roster", []):
			return {"kind": "swap", "creature": target}
		if target.has_meta("dialogue") and not target.dead and target.team != "party" and not target.get_meta("dialogue_done", false):
			var aware: bool = target.awareness.values().any(func(a: Dictionary) -> bool: return a.get("state", "") == "alerted")
			if not aware:
				return {"kind": "talk", "creature": target}
		if selected.is_hostile_to(target) and not target.dead:
			return {"kind": "attack", "creature": target}
		if target in party:
			return {"kind": "move"}  # 파티원이 선 칸: 걸어가면 자리를 바꾼다(자유 탐험)
		return {}
	var corpse: Node = g.corpse_at(cell)
	if corpse != null and target == null and not corpse in party and (not Interact.corpse_contents(corpse).is_empty() or Interact.corpse_item(corpse) != ""):
		return {"kind": "corpse", "creature": corpse}
	var obj: Dictionary = g.object_at(cell)
	if obj.get("lock", {}).get("locked", false):
		return {"kind": "lock", "obj": obj}
	if not obj.get("loot", {}).is_empty():
		return {"kind": "loot", "obj": obj}
	var t := _trap_at(cell)
	if not t.is_empty():
		return {"kind": "disarm", "trap": t}
	var e := _examine_at(cell)
	if not e.is_empty():
		return {"kind": "examine", "examine": e}
	return {"kind": "move"}


## 도약 착지 칸 land에서 cell까지 걸어갈 길(미리보기 선 — Exploration._jump_spot과 같은 방법으로 잠깐 자리를 옮겨 찾는다)
func _walk_after(land: Vector2i, cell: Vector2i) -> Array:
	var g: Node = world["grid"]
	if land == cell:
		return []
	var saved: Vector2i = g.cell_of(selected)
	g._placement[selected]["cell"] = land
	var p: Dictionary = g.find_path(selected, cell, -1, party)
	g._placement[selected]["cell"] = saved
	return p.get("path", [cell])


func _explore_preview(cell: Vector2i) -> Dictionary:
	var g: Node = world["grid"]
	var a := _explore_action(cell)
	var lines: PackedStringArray = []
	var out := {"valid": true}
	match a.get("kind", ""):
		"move":
			if g.blocks_movement(cell):
				# 벽·막힌 칸을 누르면 BG3처럼 가장 가까운 닿는 칸까지 간다
				var near := _nearest_open(cell)
				if near.x < 0:
					return {"valid": false}
				out["dest"] = near
				cell = near
			var p: Dictionary = g.find_path(selected, cell, -1, party)
			if p.is_empty():
				var land: Vector2i = explore._jump_spot(selected, cell, party)
				if land.x < 0:
					return {"valid": false, "text": UiText.t("blocked") % "-"}
				out["path"] = [land] + _walk_after(land, cell)
				out["jump"] = 1
				var drop: int = g.height(g.cell_of(selected)) - g.height(land)
				lines.append(UiText.t("jump"))
				if drop >= 2:
					lines.append(UiText.t("fall") % drop)
			else:
				out["path"] = p["path"]
			if selected.sneaking:
				lines.append(UiText.t("sneaking"))
		"attack":
			lines.append(UiText.t("start_fight"))
			if selected.sneaking:
				lines.append(UiText.t("surprise_hint"))
		"talk":
			lines.append(UiText.t("talk") % a["creature"].label())
		"swap":
			lines.append(UiText.t("swap") % [selected.label(), a["creature"].label()])
		"lock":
			var lk: Dictionary = a["obj"]["lock"]
			var pv := Interact.preview_check(selected, "dex", "sleight_of_hand", int(lk["dc"]))
			lines.append(UiText.t("pick_lock") % [int(lk["dc"]), roundi(pv["chance"] * 100), Interact.count(world, "thieves_tools", selected)])
		"corpse":
			lines.append(UiText.t("loot_corpse"))
		"loot":
			lines.append(UiText.t("loot"))
			if a["obj"].get("owner", "") != "":
				lines.append(UiText.t("owned"))
		"disarm":
			var t: Dictionary = a["trap"]
			var pv := Interact.preview_check(selected, "dex", "sleight_of_hand", int(t["dc_disarm"]))
			lines.append(UiText.t("disarm") % [int(t["dc_disarm"]), roundi(pv["chance"] * 100), Interact.count(world, "trap_disarm_kit", selected)])
		"examine":
			var e: Dictionary = a["examine"]
			var pv := Interact.preview_check(selected, e.get("ability", "int"), e.get("skill", "investigation"), int(e["dc"]))
			lines.append(UiText.t("examine") % [UiText.name_of(e.get("name", {"ko": e["id"], "en": e["id"]})), int(e["dc"]), roundi(pv["chance"] * 100)])
		_:
			return {"valid": false}
	out["text"] = "\n".join(lines)
	return out


## 대상 옆까지 걸어간다(이미 옆이면 그대로). 결과: 옆에 섰는가.
## 막힌 칸(벽·막는 물체·다른 산 생물) 대신 갈 칸: 그 칸에서 가장 가까운(3칸 안) 걸어서 닿는 빈 칸, 같으면 길이 짧은 칸. 없으면 (-1, -1).
func _nearest_open(cell: Vector2i) -> Vector2i:
	var g: Node = world["grid"]
	if selected == null or not g.in_bounds(cell):
		return Vector2i(-1, -1)
	var me: Vector2i = g.cell_of(selected)
	for r in range(1, 4):
		var best := Vector2i(-1, -1)
		var best_key := Vector2(INF, INF)
		for dy in range(-r, r + 1):
			for dx in range(-r, r + 1):
				if maxi(absi(dx), absi(dy)) != r:
					continue
				var n := cell + Vector2i(dx, dy)
				if not g.in_bounds(n) or g.blocks_movement(n):
					continue
				var o: Node = g.creature_at(n)
				if o != null and o != selected:
					continue
				var cost := 0
				if n != me:
					var p: Dictionary = g.find_path(selected, n, -1, party)
					if p.is_empty():
						continue
					cost = int(p["cost"])
				var key := Vector2(Vector2(n - cell).length(), cost)
				if key < best_key:
					best_key = key
					best = n
		if best.x >= 0:
			return best
	return Vector2i(-1, -1)


func _approach(cell: Vector2i) -> bool:
	var g: Node = world["grid"]
	if g.distance(g.cell_of(selected), cell) <= 1:
		return true
	var best := Vector2i(-1, -1)
	var best_cost := 1 << 20
	for dy in [-1, 0, 1]:
		for dx in [-1, 0, 1]:
			var n: Vector2i = cell + Vector2i(dx, dy)
			if n == cell or not g.in_bounds(n) or g.blocks_movement(n) or (g.creature_at(n) != null and g.creature_at(n) != selected):
				continue
			var p: Dictionary = g.find_path(selected, n, -1, party)
			if not p.is_empty() and int(p["cost"]) < best_cost:
				best_cost = int(p["cost"])
				best = n
	if best.x < 0:
		_notify({"ok": false, "reason": UiText.t("cant_reach")})
		return false
	if explore.live:
		# 자유 탐험: 옆 칸까지 걸어가서 도착하면 같은 행동을 다시(그때는 옆이라 바로 한다)
		var who: Node = selected
		explore.take_lead(selected)
		if not explore.walk_to(selected, best, Vector2(-1, -1), func() -> void:
			if selected == who and not world["turns"].in_combat and g.distance(g.cell_of(who), cell) <= 1:
				_explore_execute(cell)):
			_notify({"ok": false, "reason": UiText.t("cant_reach")})
		return false
	explore.move_to(selected, best)
	return g.distance(g.cell_of(selected), cell) <= 1 and not world["turns"].in_combat


func _explore_execute(cell: Vector2i) -> void:
	follow = true
	var a := _explore_action(cell)
	var dest: Vector2i = preview_data.get("dest", cell) if preview_cell == cell else cell
	_clear_preview()
	if a.get("kind", "") == "move" and dest != cell:
		cell = dest  # 막힌 칸을 눌렀으면 가장 가까운 닿는 칸으로
	match a.get("kind", ""):
		"move":
			if explore.live:
				explore.take_lead(selected)
				explore.walk_to(selected, cell, _last_point if Vector2i(floori(_last_point.x), floori(_last_point.y)) == cell else Vector2(-1, -1))
			else:
				explore.move_to(selected, cell)
		"attack":
			views[selected].face_toward(cell)
			explore.hostile_action(selected, a["creature"])
		"talk":
			if _approach(cell):
				_open_dialogue(a["creature"].get_meta("dialogue"), a["creature"])
		"swap":
			var other: Node = a["creature"]
			if Progression.swap(world, selected, other):
				party = world["party"]
				explore.party = party.duplicate()
				explore.leader = other
				selected = other
		"lock":
			if _approach(cell):
				var lk: Dictionary = a["obj"]["lock"]
				var c0: Node = selected
				var open_with := func(res: Dictionary) -> void:
					var r := Interact.open_lock(world, c0, cell, {} if res.is_empty() else {"result": res})
					if r.get("success", false):
						Sfx.play("unlock")
					if r.get("success", false) and a["obj"].has("art_open"):
						a["obj"]["art"] = a["obj"]["art_open"]
					_notify(r)
					if r.get("success", false) and not a["obj"].get("loot", {}).is_empty():
						_open_loot(cell, null)  # 열었으면 바로 전리품 창
					map_view.refresh()
					_refresh()
				if lk.get("key", "") != "" and Interact.count(world, lk["key"]) > 0:
					open_with.call({})
				elif Interact.count(world, "thieves_tools", selected) <= 0:
					_notify({"ok": false, "reason": "도둑 도구가 없다"})
				else:
					_visible_roll(c0, "dex", "sleight_of_hand", int(lk["dc"]), UiText.t("pick_lock").get_slice(" DC", 0), open_with)
		"loot":
			if _approach(cell):
				_open_loot(cell, null)  # BG3식 전리품 창(칸을 누르면 가져감)
		"corpse":
			if _approach(cell):
				_open_loot(cell, a["creature"])
		"disarm":
			if _approach(cell):
				var trap: Dictionary = a["trap"]
				var c1: Node = selected
				if Interact.count(world, "trap_disarm_kit", selected) <= 0:
					_notify({"ok": false, "reason": "함정 해체 도구가 없다"})
				elif trap.get("retry_blocked", false):
					_notify({"ok": false, "reason": "이 함정은 다시 시도할 수 없다"})
				else:
					_visible_roll(c1, "dex", "sleight_of_hand", int(trap["dc_disarm"]), UiText.t("disarm").get_slice(" DC", 0), func(res: Dictionary) -> void:
						_notify(Interact.disarm(world, c1, trap, {"result": res}))
						map_view.refresh()
						_refresh())
		"examine":
			if _approach(cell):
				var ex: Dictionary = a["examine"]
				var c2: Node = selected
				_visible_roll(c2, ex.get("ability", "int"), ex.get("skill", "investigation"), int(ex["dc"]),
					UiText.name_of(ex.get("name", {"ko": ex["id"], "en": ex["id"]})), func(res: Dictionary) -> void:
						var r := Interact.examine(world, c2, ex, {"result": res})
						if r.get("ok", false):
							var txt: Dictionary = r["result"].get("text", {})
							if not txt.is_empty():
								Dice.log_text(UiText.name_of(txt))
						_notify(r)
						_refresh())
	map_view.refresh()
	_refresh()
	_check_combat()


## 얻은 아이템 → 오른쪽 알림 + 소리(같은 프레임에 여럿이면 한 번 — 금화·희귀 구별).
func _on_item_gained(_c: Object, item: String, n: int) -> void:
	notify.item(item, n)
	if _gained.is_empty():
		call_deferred("_flush_gained")
	_gained.append(item)


func _flush_gained() -> void:
	Sfx.play(Sfx.pickup_key(_gained))
	_gained.clear()


## 경험치 → 굵은 글, 레벨 업을 할 수 있게 된 캐릭터도 한 번씩 굵은 글로(초상에는 노란 위 화살표).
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
		if notify != null:
			notify.error(str(r.get("reason", "")))
	if not r.get("ok", true) and r.has("reason"):
		Dice.log_text(r["reason"])


func _toggle_sneak() -> void:
	explore.set_sneak(selected, not selected.sneaking)
	_refresh()
	_check_combat()


func _rest(kind: String) -> void:
	var r: Dictionary = Rest.short_rest(world, party) if kind == "short" else Rest.long_rest(world, party)
	_notify(r)
	_refresh()


func _save() -> void:
	var err := SaveGame.write("quick", world)
	Dice.log_text(UiText.t("saved") if err == OK else UiText.t("blocked") % str(err))
	if err == OK:
		notify.push("save", UiText.t("saved"))
	else:
		notify.error(UiText.t("blocked") % str(err))
	_refresh()


## 이 맵에서 한 빠른 저장이 있나(다른 맵 저장은 이 화면에서 불러올 수 없다 — 맵 이동 불러오기는 아직)
func _can_load_here() -> bool:
	var snap := SaveGame.read("quick")
	return not snap.is_empty() and str(snap.get("world", {}).get("map_id", "")) == str(world.get("map_id", ""))


## 패배 화면 [마지막 저장 불러오기]: 빠른 저장으로 되돌리고 탐험으로
func _defeat_load() -> void:
	if not _can_load_here():
		return
	defeat_win.visible = false
	banner.visible = false
	_load()
	world["turns"].result = ""
	exploring = true
	mode = "move"
	var alive := party.filter(func(p: Node) -> bool: return not p.dead)
	if not alive.is_empty():
		selected = alive[0]
		explore.leader = selected
	_refresh()


func _load() -> void:
	var snap := SaveGame.read("quick")
	if snap.is_empty() or not SaveGame.restore(world, snap):
		Dice.log_text(UiText.t("blocked") % "-")
	for v in views.values():
		v.snap()
	map_view.refresh()
	_refresh()


# ---------- 대화창 ----------

func _open_dialogue(id: String, npc: Node) -> void:
	dlg = Dialogue.start(world, id, selected, npc)
	if dlg == null:
		return
	# 대화 카메라(BG3 참고): 두 사람 사이로 다가가 확대, 닫으면 되돌린다
	if npc != null and views.has(npc) and views.has(selected):
		_cam_before = {"pos": cam_target, "zoom": cam_zoom, "follow": follow}
		follow = false
		# 두 사람 가운데에서 화면 70px 아래를 본다(대화창 자리만큼 인물이 위로)
		var mid: Vector3 = (views[npc].position + views[selected].position) / 2.0 - Vector3(0, 70.0 / V.STEP_PX, 0)
		var tw := create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE)
		tw.tween_property(self, "cam_target", mid, 0.45)
		tw.tween_property(self, "cam_zoom", 1.35, 0.45)
	if npc != null and npc.team == "enemy":
		npc.set_meta("dialogue_done", true)
	if npc != null:
		Stealth.face_toward(world["grid"], npc, world["grid"].cell_of(selected))
		views[npc].face_toward(world["grid"].cell_of(selected))
	_show_dialogue()


func _show_dialogue() -> void:
	dlg_panel.visible = true
	hotbar.visible = false
	var who: Node = dlg.npc
	dlg_portrait.texture = S.portrait_tex(who) if who != null and is_instance_valid(who) else null
	dlg_portrait.get_parent().visible = dlg_portrait.texture != null
	var me: Node = dlg.speaker
	dlg_me.texture = S.portrait_tex(me) if me != null and is_instance_valid(me) else null
	dlg_me_name.text = UiText.t("dlg_speaking") % me.label() if me != null and is_instance_valid(me) else ""
	dlg_text.clear()
	dlg_text.append_text("[font_size=19][color=#c7a35f]%s[/color][/font_size]\n%s\n" % [UiText.name_of(dlg.data["speaker"]), UiText.name_of(dlg.text())])
	for l: Dictionary in dlg.extra_lines:
		dlg_text.append_text("[color=#9ad]%s[/color]\n" % UiText.name_of(l))
	for ch in dlg_options.get_children():
		ch.queue_free()
	if dlg.finished:
		var b := Button.new()
		b.text = UiText.t("close")
		b.pressed.connect(_close_dialogue)
		dlg_options.add_child(b)
	else:
		var n := 1
		for o: Dictionary in dlg.options():
			var b := Button.new()
			var tag := ""
			if o["kind"] == "check":
				tag = "  [DC %d · %d%%]" % [o["dc"], roundi(o["chance"] * 100)]
			elif o["kind"] == "save":
				tag = "  [%s DC %d]" % [o["ability"].to_upper(), o["dc"]]
			b.text = "%d. %s%s" % [n, UiText.name_of(o["text"]), tag]
			b.alignment = HORIZONTAL_ALIGNMENT_LEFT
			b.pressed.connect(_choose_option.bind(o["index"]))
			dlg_options.add_child(b)
			n += 1
	dlg_use_insp.text = UiText.t("use_inspiration") % int(world.get("inspiration", 0))


func _choose_option(index: int) -> void:
	var ck: Dictionary = dlg.option_check(index)
	if not ck.is_empty():
		# 보이는 굴림: 판정 창에서 굴리고(실패하면 영감·전술적 판단) 그 결과로 고른다
		_visible_roll(dlg.speaker, ck["ability"], ck["skill"], int(ck["dc"]), _skill_name(ck["skill"]), func(res: Dictionary) -> void:
			_finish_choice(index, {"result": res}))
		return
	_finish_choice(index, {})


func _finish_choice(index: int, opts: Dictionary) -> void:
	var r: Dictionary = dlg.choose(index, opts)
	if world.has("pending_ui"):
		_close_dialogue()
		_check_combat()
		return
	for k: String in ["check", "save"]:
		if r.has(k):
			var c: Dictionary = r[k]
			dlg_text.append_text("%s\n" % (UiText.t("roll_result") % [int(c["natural"]), int(c["total"]), int(c["dc"]),
				UiText.t("success") if c["success"] else UiText.t("failure")]))
	if dlg.outcome == "hostile":
		_close_dialogue()
		_refresh()
		_check_combat()
		return
	_show_dialogue()
	_refresh()


# ---------- 상점 창 ----------

var shop_panel: PanelContainer


## 조사 창(BG3 Examine): 판정 없이 능력치·저항·면역·상태 전부(Actions.examine_info)
var examine_win: Control
var tp_examine: Button
var _tp_creature: Node
func _open_examine(c: Node) -> void:
	if examine_win == null:
		examine_win = ExamineWindow.new()
		ui.get_child(0).add_child(examine_win)
	examine_win.show_for(c)


## BG3식 전리품 창: 상자(cell) 또는 시체(corpse). 가져가면 알림·절도 목격 대화·화면 갱신.
var loot_win: Control
func _open_loot(cell: Vector2i, corpse: Node) -> void:
	if loot_win == null:
		loot_win = LootWindow.new()
		ui.get_child(0).add_child(loot_win)
		loot_win.taken.connect(func(r: Dictionary) -> void:
			if not r.get("ok", true) or r.has("item"):
				_notify(r)
			var pd: Dictionary = world.get("pending_dialogue", {})
			if not pd.is_empty():
				world.erase("pending_dialogue")
				loot_win.close()
				if pd["id"] != "":
					_open_dialogue(pd["id"], pd["npc"])
			map_view.refresh()
			_refresh())
	if corpse != null:
		loot_win.open_corpse(self, corpse)
	else:
		Sfx.play("chest_open")
		loot_win.open_object(self, cell)


func _open_shop(shop_id: String) -> void:
	if shop_panel == null:
		shop_panel = PanelContainer.new()
		shop_panel.add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
		shop_panel.anchor_left = 0.5
		shop_panel.anchor_right = 0.5
		shop_panel.anchor_top = 0.5
		shop_panel.anchor_bottom = 0.5
		shop_panel.offset_left = -330
		shop_panel.offset_right = 330
		shop_panel.offset_top = -220
		shop_panel.offset_bottom = 200
		ui.get_child(0).add_child(shop_panel)
	for ch in shop_panel.get_children():
		ch.queue_free()
	shop_panel.visible = true
	var shop := RulesDB.get_entry("shop", shop_id)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 6)
	shop_panel.add_child(v)
	var head := HBoxContainer.new()
	head.add_child(S.title(UiText.name_of(shop.get("name", {"ko": shop_id, "en": shop_id})), 20))
	var gold := Label.new()
	gold.text = "   %s · %s %d" % [selected.label(), UiText.t("gold"), Interact.count(world, "gold", selected)]  # 거래하는 캐릭터의 금화
	gold.add_theme_color_override("font_color", S.GOLD)
	head.add_child(gold)
	v.add_child(head)
	var cols := HBoxContainer.new()
	cols.add_theme_constant_override("separation", 20)
	v.add_child(cols)
	var buy := VBoxContainer.new()
	buy.custom_minimum_size = Vector2(300, 0)
	buy.add_child(S.title(UiText.t("buy"), 15))
	for row: Dictionary in Shop.stock(world, shop_id):
		var b := Button.new()
		b.text = "%s ×%d — %dgp" % [UiText.name_of(RulesDB.get_entry("item", row["item"]).get("name", {})), int(row["count"]), int(row["price"])]
		b.disabled = int(row["count"]) <= 0 or Interact.count(world, "gold", selected) < int(row["price"])
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.pressed.connect(func() -> void:
			_notify(Shop.buy(world, shop_id, row["item"], selected))
			_open_shop(shop_id))
		buy.add_child(b)
	cols.add_child(buy)
	var sell := VBoxContainer.new()
	sell.custom_minimum_size = Vector2(300, 0)
	sell.add_child(S.title(UiText.t("sell"), 15))
	for item: String in selected.inventory.keys():
		if Interact.count(world, item, selected) <= 0 or RulesDB.get_entry("item", item).get("category", "currency") == "currency":
			continue
		var b := Button.new()
		b.text = "%s ×%d — %dgp" % [UiText.name_of(RulesDB.get_entry("item", item).get("name", {})), Interact.count(world, item, selected), Shop.sell_price(shop_id, item)]
		b.alignment = HORIZONTAL_ALIGNMENT_LEFT
		b.pressed.connect(func() -> void:
			_notify(Shop.sell(world, shop_id, item, selected))
			_open_shop(shop_id))
		sell.add_child(b)
	cols.add_child(sell)
	var close := Button.new()
	close.text = UiText.t("close")
	close.pressed.connect(func() -> void:
		shop_panel.visible = false
		_refresh())
	v.add_child(close)


# ---------- 판정 창(보이는 굴림 — 2단계, BG3 주사위 창 참고) ----------

var roll_panel: PanelContainer
var _roll_ctx := {}


func _skill_name(skill: String) -> String:
	var ko := {"sleight_of_hand": "손재주", "persuasion": "설득", "intimidation": "위협", "deception": "기만", "insight": "통찰",
		"investigation": "조사", "arcana": "비전", "history": "역사", "perception": "지각", "survival": "생존", "athletics": "운동",
		"acrobatics": "곡예", "stealth": "은신", "religion": "종교", "medicine": "의학", "nature": "자연", "performance": "공연",
		"animal_handling": "동물 조련"}
	return ko.get(skill, skill) if UiText.lang == "ko" else skill.capitalize()


## 판정 창을 띄운다: DC·보너스·성공 확률을 먼저 보여 주고(굴리기), 실패하면 영감 재굴림·전술적 판단을 고른다.
## 끝나면 cb(결과)를 부른다.
func _visible_roll(c: Node, ability: String, skill: String, dc: int, title: String, cb: Callable) -> void:
	_roll_ctx = {"c": c, "ability": ability, "skill": skill, "dc": dc, "title": title, "cb": cb, "result": {}}
	_draw_roll()


func _draw_roll() -> void:
	if roll_panel == null:
		roll_panel = PanelContainer.new()
		roll_panel.add_theme_stylebox_override("panel", S.panel(18, S.BRONZE, S.BG_DEEP, 2))
		roll_panel.anchor_left = 0.5
		roll_panel.anchor_right = 0.5
		roll_panel.anchor_top = 0.5
		roll_panel.anchor_bottom = 0.5
		roll_panel.offset_left = -190
		roll_panel.offset_right = 190
		roll_panel.offset_top = -150
		roll_panel.grow_vertical = Control.GROW_DIRECTION_BOTH
		ui.get_child(0).add_child(roll_panel)
	for ch in roll_panel.get_children():
		ch.queue_free()
	roll_panel.visible = true
	var c: Node = _roll_ctx["c"]
	var v := VBoxContainer.new()
	v.alignment = BoxContainer.ALIGNMENT_CENTER
	v.add_theme_constant_override("separation", 8)
	roll_panel.add_child(v)
	var t := S.title(UiText.t("roll_title") % _roll_ctx["title"], 20)
	t.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(t)
	var pv := Interact.preview_check(c, _roll_ctx["ability"], _roll_ctx["skill"], _roll_ctx["dc"])
	var info := Label.new()
	info.text = "%s · %s  —  DC %d · %+d · %d%%" % [c.label(), _skill_name(_roll_ctx["skill"]), _roll_ctx["dc"], int(pv["bonus"]), roundi(pv["chance"] * 100)]
	info.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	info.add_theme_color_override("font_color", S.TEXT_DIM)
	v.add_child(info)
	var res: Dictionary = _roll_ctx["result"]
	# 주사위 연출(2026-12-05): 굴리면 d20이 구르다 실제 값에 멈추고, 그다음 합계·결과·다시 굴리기 단추
	var dice := DiceRoll.new()
	dice.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	v.add_child(dice)
	var rolling: bool = _roll_ctx.get("rolling", false) and not res.is_empty()
	if not res.is_empty():
		dice.instant = not rolling or (args.has("shot") and args.get("roll", "") != "anim")
		dice.roll(int(res["natural"]), res["success"])
	if rolling and not dice.instant:
		dice.finished.connect(func() -> void:
			_roll_ctx["rolling"] = false
			get_tree().create_timer(0.0 if dice.skipped else 0.35).timeout.connect(func() -> void:
				if not _roll_ctx.is_empty():
					_draw_roll()))
		return
	var big := S.title("d20" if res.is_empty() else str(int(res["total"])), 44 if res.is_empty() else 34)
	big.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	if not res.is_empty():
		big.add_theme_color_override("font_color", S.HP_ALLY.lightened(0.3) if res["success"] else S.HP.lightened(0.3))
	v.add_child(big)
	if res.is_empty():
		dice.visible = false  # 굴리기 전에는 'd20' 글자만
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 6)
	v.add_child(row)
	if res.is_empty():
		var go := Button.new()
		go.text = UiText.t("roll_go")
		go.pressed.connect(func() -> void:
			_roll_ctx["result"] = Interact.visible_check(world, c, _roll_ctx["ability"], _roll_ctx["skill"], _roll_ctx["dc"])
			_roll_ctx["rolling"] = true
			_draw_roll())
		row.add_child(go)
		return
	var detail := Label.new()
	detail.text = "d20 %d %+d%s = %d  →  %s" % [int(res["natural"]), int(res["bonus"]),
		(" %+d" % int(res["tactical_roll"])) if res.has("tactical_roll") else "", int(res["total"]),
		UiText.t("success") if res["success"] else UiText.t("failure")]
	detail.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	v.add_child(detail)
	v.move_child(detail, 4)
	for opt: String in Interact.reroll_options(world, c, res):
		var b := Button.new()
		b.text = UiText.t("roll_inspiration") % int(world.get("inspiration", 0)) if opt == "inspiration" else UiText.t("roll_tactical") % c.resource(c.cap_resource("check_boost_d10"))
		b.pressed.connect(func() -> void:
			_roll_ctx["result"] = Interact.reroll(world, c, res, opt)
			_roll_ctx["rolling"] = true
			_draw_roll())
		row.add_child(b)
	var ok := Button.new()
	ok.text = UiText.t("roll_accept")
	ok.pressed.connect(func() -> void:
		roll_panel.visible = false
		var cb: Callable = _roll_ctx["cb"]
		var final: Dictionary = _roll_ctx["result"]
		_roll_ctx = {}
		cb.call(final))
	row.add_child(ok)


var _cam_before := {}


func _close_dialogue() -> void:
	dlg = null
	if not _cam_before.is_empty() and camera != null:
		var tw := create_tween().set_parallel(true).set_trans(Tween.TRANS_SINE)
		tw.tween_property(self, "cam_zoom", _cam_before["zoom"], 0.35)
		follow = _cam_before["follow"]
		_cam_before = {}
	if dlg_panel != null:
		dlg_panel.visible = false
		_refresh()


func _execute(cell: Vector2i) -> void:
	var g: Node = world["grid"]
	var c := selected
	var target: Node = g.creature_at(cell)
	if mode == "move" and preview_data.has("loot") and preview_cell == cell:
		_open_loot(cell, g.corpse_at(cell) if preview_data["loot"] == "corpse" else null)
		_clear_preview()
		return
	if mode == "move" and preview_data.has("dest") and preview_cell == cell:
		cell = preview_data["dest"]  # 막힌 칸·아군 칸을 눌렀으면 가장 가까운 닿는 칸으로
		target = null
	if mode == "move" and target == null:
		Combat.move(world, c, cell)
	elif target != null and target != c and not target.dead and ((mode == "move" and c.is_hostile_to(target)) or mode == "attack"):
		views[c].face_toward(cell)
		Combat.attack(world, c, target)
	elif mode == "shove" and target != null:
		if views.has(c):
			views[c].play_motion("shove")
		Combat.shove(world, c, target)
	elif mode == "jump":
		if views.has(c):
			views[c].hop_next = true
		Combat.jump(world, c, cell)
		if views.has(c):
			views[c].hop_next = false
	elif mode.begins_with("spell:"):
		var sid := mode.trim_prefix("spell:")
		var plan := Spellcasting.target_plan(c, sid)
		if int(plan["count"]) != 1:
			if _picked_mode != mode:
				_picked = []
				_picked_mode = mode
			if plan["kind"] == "creature" and target == null:
				return
			if not plan["repeat"] and cell in _picked:
				_picked.erase(cell)  # 다시 누르면 빼기
			else:
				_picked.append(cell)
			if int(plan["count"]) > 0 and _picked.size() >= int(plan["count"]):
				_cast_picked()
			else:
				_refresh()
			return
		Spellcasting.cast(world, c, sid, cell)
	map_view.refresh()
	_clear_preview()
	_refresh()
	if world["turns"].check_end():
		_advance()


## 전투 WASD 한 걸음: 내 차례의 파티원을 그 방향(대각선 = 같이 누른 키) 한 칸으로 — Combat.move(이동력·기회 공격·표면·함정 그대로).
const STEP_DIR := {KEY_W: Vector2i(0, -1), KEY_S: Vector2i(0, 1), KEY_A: Vector2i(-1, 0), KEY_D: Vector2i(1, 0)}
func _combat_step(key: Key) -> void:
	if busy or dlg != null or selected == null or selected.team != "party" or not selected in world["turns"].current_group():
		return
	if (sheet != null and sheet.visible) or (spellbook != null and spellbook.visible):
		return
	var fo := get_viewport().gui_get_focus_owner()
	if fo is LineEdit or fo is TextEdit:
		return
	var d: Vector2i = STEP_DIR[key]
	for k: Key in STEP_DIR:
		var dk: Vector2i = STEP_DIR[k]
		if k != key and Input.is_physical_key_pressed(k) and dk.x * d.x + dk.y * d.y == 0:  # 수직인 키만(대각선)
			d += STEP_DIR[k]
	var c := selected
	var cell: Vector2i = world["grid"].cell_of(c) + d
	var p := Combat.preview_move(world, c, cell)
	if not p.get("valid", false) or int(p["cost"]) > int(c.turn.get("movement", 0)):
		_notify({"ok": false, "reason": UiText.t("blocked") % "-"})
		return
	views[c].face_toward(cell)
	Combat.move(world, c, cell)
	follow = true
	map_view.refresh()
	_clear_preview()
	_refresh()
	if world["turns"].check_end():
		_advance()


## 모은 대상으로 시전(다 찼거나 Enter·[시전] — BG3식).
func _cast_picked() -> void:
	if _picked.is_empty() or selected == null or not _picked_mode.begins_with("spell:"):
		return
	var sid := _picked_mode.trim_prefix("spell:")
	var plan := Spellcasting.target_plan(selected, sid)
	var opts := {}
	if plan["kind"] == "cell":
		if _picked.size() > 1:
			opts["second_cell"] = _picked[1]
	else:
		opts["targets"] = _picked.map(func(cc: Vector2i) -> Node: return world["grid"].creature_at(cc)).filter(func(n: Variant) -> bool: return n != null)
	var aim: Vector2i = _picked[0]
	_picked = []
	_picked_mode = ""
	if views.has(selected):
		views[selected].face_toward(aim)
	Spellcasting.cast(world, selected, sid, aim, opts)
	map_view.refresh()
	_clear_preview()
	_refresh()
	if world["turns"].check_end():
		_advance()


func _on_info(pos: Vector2) -> void:
	var cell := _pick(pos)
	var c: Node = world["grid"].creature_at(cell, true)
	if c == null:
		info_panel.visible = false
		return
	if c != selected:
		_open_examine(c)  # 길게 누르기 = 조사(BG3)
		return
	var conds: Array = c.conditions.map(func(i: Dictionary) -> String: return i["id"])
	info_label.text = "%s\n%s\n%s" % [c.label(), UiText.t("hp") % [c.hp, c.hp_max],
		UiText.t("info") % [c.ac(), c.speed(), ", ".join(conds) if not conds.is_empty() else UiText.t("none")]]
	info_panel.visible = true


# ======================================================================
# UI
# ======================================================================

func _build_ui() -> void:
	ui = CanvasLayer.new()
	add_child(ui)
	var root := Control.new()
	root.set_anchors_preset(Control.PRESET_FULL_RECT)
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.theme = S.theme()
	ui.add_child(root)
	# 위: 라운드와 턴 순서 막대
	var top := HBoxContainer.new()
	top.set_anchors_preset(Control.PRESET_CENTER_TOP)
	top.position = Vector2(-300, 8)
	top.add_theme_constant_override("separation", 6)
	root.add_child(top)
	round_label = S.title("", 18)
	round_label.add_theme_color_override("font_outline_color", Color.BLACK)
	round_label.add_theme_constant_override("outline_size", 5)
	top.add_child(round_label)
	order_box = HBoxContainer.new()
	order_box.add_theme_constant_override("separation", 4)
	top.add_child(order_box)
	# 왼쪽: 파티 초상
	party_box = VBoxContainer.new()
	party_box.position = Vector2(12, 90)
	party_box.add_theme_constant_override("separation", 8)
	root.add_child(party_box)
	# 오른쪽 아래: 메뉴 아이콘 칸(BG3 배치 — 캐릭터·주문·일지·기록, 세로 한 줄이라 좁은 화면에서도 단축 막대와 겹치지 않는다)
	var dock := VBoxContainer.new()
	dock.anchor_left = 1.0
	dock.anchor_right = 1.0
	dock.anchor_top = 1.0
	dock.anchor_bottom = 1.0
	dock.offset_left = -54
	dock.offset_right = -14
	dock.offset_bottom = -10
	dock.grow_vertical = Control.GROW_DIRECTION_BEGIN
	dock.add_theme_constant_override("separation", 6)
	root.add_child(dock)
	for spec: Array in [["bag", UiText.t("character") + " (I)", _toggle_sheet], ["book", UiText.t("spells_window") + " (K)", _toggle_spellbook],
			["scroll", UiText.t("journal") + " (J)", _toggle_journal]]:
		var mb := MenuDock.button(spec[0], spec[1])
		mb.pressed.connect(spec[2])
		dock.add_child(mb)
	# 오른쪽 위: 미니맵
	minimap = Minimap.new()
	minimap.anchor_left = 1.0
	minimap.anchor_right = 1.0
	minimap.offset_left = -200
	minimap.offset_top = 8
	minimap.offset_right = -10
	minimap.offset_bottom = 198
	minimap.grid = world["grid"]
	root.add_child(minimap)
	# 미니맵 아래: 켜고 끄는 보기 버튼(터치·iPad — H 모든 HP, G 물체 강조)
	var vbox := HBoxContainer.new()
	vbox.anchor_left = 1.0
	vbox.anchor_right = 1.0
	vbox.offset_left = -200  # 둥근 아이콘 셋(HP·턴제·강조) — 미니맵 아래 가운데
	vbox.offset_right = -10
	vbox.offset_top = 200
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	vbox.add_theme_constant_override("separation", 6)
	root.add_child(vbox)
	hp_btn = MenuDock.button("heart", UiText.t("toggle_hp"), 34, false, true)
	hp_btn.pressed.connect(func() -> void:
		ActorView.reveal_hp = hp_btn.button_pressed
		_refresh())
	vbox.add_child(hp_btn)
	turn_btn = MenuDock.button("turn", UiText.t("toggle_turn"), 34, false, true)
	turn_btn.pressed.connect(func() -> void:
		turn_btn.button_pressed = manual_on  # 실제 상태는 _toggle_turn_mode가 정한다
		_toggle_turn_mode())
	vbox.add_child(turn_btn)
	hl_btn = MenuDock.button("eye", UiText.t("toggle_highlight"), 34, false, true)
	hl_btn.pressed.connect(func() -> void:
		alt_highlight = hl_btn.button_pressed
		highlights.queue_redraw())
	vbox.add_child(hl_btn)
	# 아래: 단축 막대(BG3 구조 — scenes/ui/hotbar.gd)
	var bottom := VBoxContainer.new()
	bottom.anchor_left = 0.5
	bottom.anchor_right = 0.5
	bottom.anchor_top = 1.0
	bottom.anchor_bottom = 1.0
	bottom.grow_horizontal = Control.GROW_DIRECTION_BOTH
	bottom.grow_vertical = Control.GROW_DIRECTION_BEGIN
	bottom.offset_bottom = -6
	root.add_child(bottom)
	_build_info_card(bottom)
	status_label = Label.new()
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	status_label.add_theme_font_size_override("font_size", 13)
	status_label.add_theme_color_override("font_outline_color", Color.BLACK)
	status_label.add_theme_constant_override("outline_size", 4)
	bottom.add_child(status_label)
	cast_now_btn = Button.new()
	cast_now_btn.text = UiText.t("cast_now")
	cast_now_btn.visible = false
	cast_now_btn.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	cast_now_btn.pressed.connect(_cast_picked)
	bottom.add_child(cast_now_btn)
	action_box = HBoxContainer.new()
	hotbar = Hotbar.new()
	bottom.add_child(hotbar)
	hotbar.action_chosen.connect(_on_action)
	hotbar.end_turn_pressed.connect(_end_turn)
	hotbar.explore_pressed.connect(_on_explore_button)
	hotbar.passive_toggled.connect(func(id: String) -> void:
		if selected != null:
			Actions.toggle_passive(selected, id)
			_refresh())
	# 위 가운데: 대상 정보 막대(BG3 — 이름·레벨·HP·상태·유리/불리 칩)
	target_panel = PanelContainer.new()
	target_panel.set_anchors_preset(Control.PRESET_CENTER_TOP)
	target_panel.position = Vector2(-210, 86)
	target_panel.custom_minimum_size = Vector2(420, 0)
	target_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tps := S.panel(10, S.BRONZE_DARK, Color(S.BG_DEEP, 0.72), 1)
	tps.set_content_margin_all(6)
	target_panel.add_theme_stylebox_override("panel", tps)
	var tpv := VBoxContainer.new()
	tpv.add_theme_constant_override("separation", 4)
	tpv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	target_panel.add_child(tpv)
	tp_name = S.title("", 20)
	tp_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tp_name.add_theme_color_override("font_outline_color", Color.BLACK)
	tp_name.add_theme_constant_override("outline_size", 5)
	tp_name.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	var name_row := HBoxContainer.new()
	name_row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	name_row.add_child(tp_name)
	# 조사(BG3 Examine — 판정 없이 능력치·저항·면역·상태 전부): 대상 막대가 떠 있는 동안 누른다(터치: 첫 탭 = 대상 막대)
	tp_examine = Button.new()
	tp_examine.text = UiText.t("examine_btn")
	tp_examine.focus_mode = Control.FOCUS_NONE
	tp_examine.pressed.connect(func() -> void:
		if _tp_creature != null and is_instance_valid(_tp_creature):
			_open_examine(_tp_creature))
	name_row.add_child(tp_examine)
	tpv.add_child(name_row)
	var bar_box := Control.new()
	bar_box.custom_minimum_size = Vector2(400, 18)
	bar_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tpv.add_child(bar_box)
	tp_bar = HpBar.new()
	tp_bar.custom_minimum_size = Vector2(400, 18)
	tp_bar.size = Vector2(400, 18)
	bar_box.add_child(tp_bar)
	tp_hp = Label.new()
	tp_hp.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	tp_hp.size = Vector2(400, 18)
	tp_hp.add_theme_font_size_override("font_size", 13)
	tp_hp.add_theme_color_override("font_outline_color", Color.BLACK)
	tp_hp.add_theme_constant_override("outline_size", 4)
	bar_box.add_child(tp_hp)
	tp_conds = HBoxContainer.new()
	tp_conds.alignment = BoxContainer.ALIGNMENT_CENTER
	tp_conds.add_theme_constant_override("separation", 4)
	tpv.add_child(tp_conds)
	target_panel.visible = false
	root.add_child(target_panel)
	# 커서 옆 확률(BG3 — 노리는 대상 위 큰 %)
	hit_label = S.title("", 26)
	hit_label.add_theme_color_override("font_color", S.TEXT)
	hit_label.add_theme_color_override("font_outline_color", Color.BLACK)
	hit_label.add_theme_constant_override("outline_size", 6)
	hit_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hit_label.visible = false
	root.add_child(hit_label)
	hit_sub = Label.new()
	hit_sub.text = UiText.t("line_blocked")
	hit_sub.add_theme_font_size_override("font_size", 13)
	hit_sub.add_theme_color_override("font_color", S.WARN)
	hit_sub.add_theme_color_override("font_outline_color", Color.BLACK)
	hit_sub.add_theme_constant_override("outline_size", 4)
	hit_sub.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hit_sub.visible = false
	root.add_child(hit_sub)
	# 칸 옆 정보 하나(검토 P2-13): 유리·불리·보정·경고 칩 + 확률·피해 글. 대상 판(위)은 이름·HP·상태만.
	tooltip = PanelContainer.new()
	var tipv := VBoxContainer.new()
	tipv.add_theme_constant_override("separation", 4)
	tipv.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tooltip.add_child(tipv)
	tp_chips = HBoxContainer.new()
	tp_chips.add_theme_constant_override("separation", 4)
	tp_chips.mouse_filter = Control.MOUSE_FILTER_IGNORE
	tipv.add_child(tp_chips)
	tooltip_label = Label.new()
	tipv.add_child(tooltip_label)
	tooltip.visible = false
	tooltip.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(tooltip)
	info_panel = PanelContainer.new()
	info_panel.anchor_left = 1.0
	info_panel.anchor_right = 1.0
	info_panel.offset_left = -330
	info_panel.offset_top = 430
	info_label = Label.new()
	info_panel.add_child(info_label)
	info_panel.visible = false
	root.add_child(info_panel)
	dlg_panel = PanelContainer.new()
	dlg_panel.set_anchors_preset(Control.PRESET_CENTER_BOTTOM)
	dlg_panel.position = Vector2(-340, -330)
	dlg_panel.custom_minimum_size = Vector2(680, 230)
	var dsb := S.panel(18, S.BRONZE, S.BG_DEEP, 2)
	dsb.set_content_margin_all(16)
	dlg_panel.add_theme_stylebox_override("panel", dsb)
	# 화자 초상(2026-12-05): 왼쪽 상대(NPC) 초상, 선택지 위에 말하는 파티원 작은 초상
	var dh := HBoxContainer.new()
	dh.add_theme_constant_override("separation", 14)
	dlg_panel.add_child(dh)
	var pf := PanelContainer.new()
	pf.add_theme_stylebox_override("panel", S.slot(S.GOLD, false))
	pf.size_flags_vertical = Control.SIZE_SHRINK_BEGIN
	dh.add_child(pf)
	dlg_portrait = TextureRect.new()
	dlg_portrait.custom_minimum_size = Vector2(104, 104)
	dlg_portrait.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dlg_portrait.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dlg_portrait.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	pf.add_child(dlg_portrait)
	var dv := VBoxContainer.new()
	dv.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	dh.add_child(dv)
	dlg_text = RichTextLabel.new()
	dlg_text.bbcode_enabled = true
	dlg_text.fit_content = true
	dlg_text.custom_minimum_size = Vector2(520, 60)
	dv.add_child(dlg_text)
	var sp_row := HBoxContainer.new()
	sp_row.add_theme_constant_override("separation", 6)
	dv.add_child(sp_row)
	dlg_me = TextureRect.new()
	dlg_me.custom_minimum_size = Vector2(32, 32)
	dlg_me.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	dlg_me.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	dlg_me.texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	sp_row.add_child(dlg_me)
	dlg_me_name = Label.new()
	dlg_me_name.add_theme_color_override("font_color", S.TEXT_DIM)
	dlg_me_name.add_theme_font_size_override("font_size", 13)
	dlg_me_name.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	sp_row.add_child(dlg_me_name)
	dlg_options = VBoxContainer.new()
	dv.add_child(dlg_options)
	dlg_use_insp = CheckBox.new()
	dlg_use_insp.visible = false  # 영감 재굴림은 판정 창에서 고른다
	dv.add_child(dlg_use_insp)
	dlg_panel.visible = false
	root.add_child(dlg_panel)
	sheet = CharacterSheet.new()
	sheet.changed.connect(_refresh)
	sheet.select_requested.connect(func(c: Node) -> void:
		if exploring and not c.dead:
			_select(c))  # 탐험 중이면 고른 캐릭터도 바꾼다(BG3), 전투 중에는 보기만
	sheet.spellbook_requested.connect(func(c: Node) -> void:
		sheet.visible = false
		spellbook.show_for(world, c if c != null else selected))  # 위 탭 '주문서'
	root.add_child(sheet)
	spellbook = SpellbookWindow.new()
	spellbook.changed.connect(_refresh)
	root.add_child(spellbook)
	notify = NotifyFeed.new()
	root.add_child(notify)
	defeat_win = DefeatScreen.new()
	defeat_win.load_pressed.connect(_defeat_load)
	defeat_win.restart_pressed.connect(func() -> void: get_tree().reload_current_scene())
	root.add_child(defeat_win)
	fade = ScreenFade.new()
	add_child(fade)
	if _use_fade():
		fade.cover_now()  # 첫 화면이 그려지기 전에 덮고 _ready 끝에서 지역 이름과 함께 걷어 낸다
	banner = S.title("", 44)
	banner.set_anchors_preset(Control.PRESET_CENTER)
	banner.add_theme_color_override("font_outline_color", Color.BLACK)
	banner.add_theme_constant_override("outline_size", 8)
	banner.visible = false
	root.add_child(banner)
	init_intro = InitiativeIntro.new()
	root.add_child(init_intro)
	boss_bar = BossBar.new()
	boss_bar.set_anchors_preset(Control.PRESET_CENTER_TOP)
	boss_bar.position = Vector2(-BossBar.W / 2.0, 80)
	root.add_child(boss_bar)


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


func _ai_turn(c: Node) -> void:
	if not _asks_on():
		SimpleAI.take_turn(world, c)
		return
	var rq: Node = world["reactions"]
	var answers: Array = []
	var later := {}
	var order: Array = []
	for i in 12:
		var q: Dictionary = Rehearsal.probe(world, func() -> void: SimpleAI.take_turn(world, c), answers)
		order = q.get("order", [])
		if not q.has("reaction"):
			break
		var text := str(q["text"].get(UiText.lang, q["text"]["en"]))
		var choice: String
		if args.has("ask_answer"):
			choice = str(args["ask_answer"])
			print("반응 묻기: ", text.replace("\n", " / "), " → ", choice)
		else:
			if reaction_prompt == null:
				reaction_prompt = ReactionPrompt.new()
				ui.add_child(reaction_prompt)
			_refresh()
			choice = await reaction_prompt.ask(text)
		answers.append(choice == "yes" or choice == "always")
		if choice == "always" or choice == "never":
			later[q["creature"]] = later.get(q["creature"], {})
			later[q["creature"]][q["reaction"]] = "auto" if choice == "always" else "off"
	rq.begin_script(answers)
	SimpleAI.take_turn(world, c)
	var real: Array = rq.asked.duplicate(true)
	rq.end_script()
	if args.has("ask_answer"):
		print("반응 묻기: 실제 실행 질문 ", real.size(), "개, 리허설과 같음 = ", real == order)
	if real != order:
		push_warning("반응 묻기: 실제 실행의 질문 순서가 리허설과 다르다 %s ≠ %s" % [str(real), str(order)])
	for who: Node in later:
		if is_instance_valid(who):
			for r: String in later[who]:
				who.reaction_settings[r] = later[who][r]


func _asks_on() -> bool:
	if args.has("autoplay") or args.get("ask", "1") == "0":
		return false
	if args.get("steps", "-1") != "-1" and not args.has("ask_answer"):
		return false  # 캡처용 자동 진행은 묻지 않는다(--ask_answer=yes|no면 답을 정해 두고 묻기 길을 시험)
	for p: Node in party:
		if is_instance_valid(p) and not p.dead:
			for r: String in p.known_reactions:
				if p.reaction_setting(r) == "ask":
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
	_update_info_card()
	var on_grid: Array = world["grid"].creatures()
	for cr: Node in views.keys():
		if not on_grid.has(cr):  # 맵에서 빠진 생물(챙긴 시체·일으킨 시체·사라진 소환체)
			views[cr].queue_free()
			views.erase(cr)
	for v in views.values():
		v.current = v.creature in tm.current_group()
		v.selected = v.creature == selected
		v.sync()
	round_label.text = "" if exploring else UiText.t("round") % tm.round_number
	# 초상 줄·파티 카드는 보이는 내용이 바뀔 때만 다시 만든다(_refresh는 걸음·턴마다 — 렉 줄이기 2026-12-07)
	var osig := _order_sig(tm)
	if osig != _order_sig_v:
		_order_sig_v = osig
		for ch in order_box.get_children():
			ch.queue_free()
		for c: Node in tm.order:
			if c.dead:
				continue
			order_box.add_child(_order_portrait(c, c in tm.current_group()))
	var psig := _party_sig()
	if psig != _party_sig_v:
		_party_sig_v = psig
		for ch in party_box.get_children():
			ch.queue_free()
		for c: Node in party:
			party_box.add_child(_party_card(c))
	for m: Node in world.get("summons", []):
		if is_instance_valid(m) and not views.has(m) and world["grid"].creatures().has(m):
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
		hotbar.show_for(world, selected, exploring, _explore_buttons() if exploring else [])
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


## 이니셔티브 막대 모양을 정하는 것(같으면 그대로 둔다)
func _order_sig(tm: Node) -> String:
	var parts: Array = [ActorView.reveal_hp, UiText.lang]
	var cur: Array = tm.current_group()
	for c: Node in tm.order:
		if c.dead:
			continue
		parts.append([c.get_instance_id(), c in cur, c.team, c.hp, c.hp_max, c.temp_hp if c.get("temp_hp") != null else 0, c.initiative, c.label(), _tex_sig(S.portrait_tex(c))])
	return var_to_str(parts)


## 파티 카드 모양을 정하는 것(같으면 그대로 둔다)
func _party_sig() -> String:
	var parts: Array = [exploring, UiText.lang, selected.get_instance_id() if selected != null and is_instance_valid(selected) else 0]
	for c: Node in party:
		var conds: Array = []
		for inst: Dictionary in c.conditions.slice(0, 4):
			conds.append(inst["id"])
		parts.append([c.get_instance_id(), c.dead, c.is_down(), c.hp, c.hp_max, c.level, c.label(), conds,
			exploring and explore != null and explore.linked.get(c, false), not c.dead and Progression.can_level_up(world, c),
			_tex_sig(S.portrait_tex(c, Rect2(144 + 10, 2, 52, 60)))])
	return var_to_str(parts)


## 이니셔티브 막대의 초상 하나(BG3: 둥근 틀, 파티 청록·적 붉은 아래띠, 현재 턴은 금빛 테두리).
func _order_portrait(c: Node, current: bool) -> Control:
	var p := PanelContainer.new()
	var sb := S.panel(8, S.GOLD if current else S.BRONZE_DARK, S.BG_DEEP, 2 if current else 1)
	sb.set_content_margin_all(2)
	sb.shadow_size = 6 if current else 2
	if current:
		sb.shadow_color = Color(S.GOLD, 0.35)
	p.add_theme_stylebox_override("panel", sb)
	var v := VBoxContainer.new()
	v.add_theme_constant_override("separation", 0)
	p.add_child(v)
	var tr := TextureRect.new()
	tr.texture = S.portrait_tex(c)
	var k := 1.18 if current else 1.0
	tr.custom_minimum_size = Vector2(42, 46) * k
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	v.add_child(tr)
	var bar := _hp_bar(c, S.HP_ALLY if c.team == "party" else S.HP_ENEMY, Vector2(42 * k, 5))
	bar.visible = c.team == "party" or ActorView.reveal_hp  # BG3: 적 HP는 마우스를 올렸을 때만(대상 막대)
	v.add_child(bar)
	p.tooltip_text = "%s  HP %d/%d  (%d)" % [c.label(), c.hp, c.hp_max, c.initiative] if c.team == "party" else "%s  (%d)" % [c.label(), c.initiative]
	return p


## 따라오는 HP 막대(scenes/ui/hp_bar.gd)
func _hp_bar(c: Node, col: Color, sz: Vector2) -> Control:
	var bar: Control = HpBar.new()
	bar.creature = c
	bar.color = col
	bar.custom_minimum_size = sz
	bar.size = sz
	return bar


## 왼쪽 파티 초상(BG3: 세로 사각 초상, 아래 HP 글자, 옆에 상태 아이콘). 누르면 선택.
func _portrait_can_drop(c: Node, data: Variant) -> bool:
	if not data is Dictionary or c.dead:
		return false
	return data.get("kind", "") == "loot" or (data.get("kind", "") == "inv" and data.get("owner") != c)


func _portrait_drop(c: Node, data: Dictionary) -> void:
	var r: Dictionary
	if data["kind"] == "loot":
		r = data["window"].take_to(data["item"], c)
	else:
		r = {"ok": Interact.transfer(world, data["owner"], c, data["item"]), "reason": "넘길 수 없다"}
	_notify(r)
	if sheet != null and sheet.visible:
		sheet.show_for(world, sheet.creature)
	_refresh()


func _party_card(c: Node) -> Control:
	var h := HBoxContainer.new()
	h.add_theme_constant_override("separation", 4)
	var b := Button.new()
	b.custom_minimum_size = Vector2(70, 86)
	b.focus_mode = Control.FOCUS_NONE
	# 파티 초상에 아이템 놓기(BG3): 전리품 창 칸 → 그 사람이 가져감, 소지품 칸 → 그 사람에게 넘김
	b.set_drag_forwarding(Callable(), func(_at: Vector2, data: Variant) -> bool: return _portrait_can_drop(c, data),
		func(_at: Vector2, data: Variant) -> void: _portrait_drop(c, data))
	var sel := c == selected
	var st := S.panel(10, S.GOLD if sel else S.BRONZE, S.BG_SLOT, 2 if sel else 1)
	st.set_content_margin_all(0)
	if sel:
		st.shadow_color = Color(S.GOLD, 0.4)
	b.add_theme_stylebox_override("normal", st)
	var hv: StyleBoxFlat = st.duplicate()
	hv.border_color = S.GOLD_SOFT
	b.add_theme_stylebox_override("hover", hv)
	b.add_theme_stylebox_override("pressed", hv)
	var tr := TextureRect.new()
	tr.texture = S.portrait_tex(c, Rect2(144 + 10, 2, 52, 60))
	tr.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	tr.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	tr.set_anchors_preset(Control.PRESET_FULL_RECT)
	tr.offset_left = 3
	tr.offset_top = 3
	tr.offset_right = -3
	tr.offset_bottom = -3
	tr.mouse_filter = Control.MOUSE_FILTER_IGNORE
	if c.dead:
		tr.modulate = Color(0.35, 0.35, 0.35)
	elif c.is_down():
		tr.modulate = Color(0.75, 0.5, 0.5)
	b.add_child(tr)
	var bar := _hp_bar(c, S.HP, Vector2(64, 5))
	bar.position = Vector2(3, 66)
	b.add_child(bar)
	var hpl := Label.new()
	hpl.text = "%d/%d" % [c.hp, c.hp_max]
	hpl.add_theme_font_size_override("font_size", 12)
	hpl.add_theme_color_override("font_outline_color", Color.BLACK)
	hpl.add_theme_constant_override("outline_size", 4)
	hpl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hpl.position = Vector2(0, 68)
	hpl.size = Vector2(70, 16)
	hpl.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_child(hpl)
	b.tooltip_text = "%s%s" % [c.label(), "  (%s)" % UiText.t("linked") if exploring and explore.linked.get(c, false) else ""]
	b.pressed.connect(_select.bind(c))
	if not c.dead and Progression.can_level_up(world, c):
		b.add_child(_level_badge(c))  # 노란 위 화살표 — 누르면 그 캐릭터 레벨 업(BG3)
	h.add_child(b)
	var icons := VBoxContainer.new()
	icons.add_theme_constant_override("separation", 2)
	for inst: Dictionary in c.conditions.slice(0, 4):
		var path := "res://assets/statuses/%s.webp" % CONDITION_ICON.get(inst["id"], "debuff")
		if ResourceLoader.exists(path):
			var ic := TextureRect.new()
			ic.texture = load(path)
			ic.custom_minimum_size = Vector2(18, 18)
			ic.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
			ic.material = S.icon_material()
			ic.tooltip_text = inst["id"]
			icons.add_child(ic)
	h.add_child(icons)
	return h


## 파티 초상 오른쪽 위 레벨 업 표(노란 위 화살표, 숨쉬듯 밝아졌다 어두워짐). 누르면 그 캐릭터를 골라 레벨 업 메뉴.
func _level_badge(c: Node) -> Button:
	var lb := Button.new()
	lb.flat = true
	lb.focus_mode = Control.FOCUS_NONE
	lb.position = Vector2(44, -6)
	lb.size = Vector2(30, 30)
	lb.custom_minimum_size = Vector2(30, 30)
	lb.tooltip_text = UiText.t("level_up") % (c.level + 1)
	lb.set_meta("sfx", "")  # 메뉴가 열리며 소리
	var g := LevelArrow.new()
	g.set_anchors_preset(Control.PRESET_FULL_RECT)
	g.mouse_filter = Control.MOUSE_FILTER_IGNORE
	lb.add_child(g)
	lb.name = "level_badge"
	lb.pressed.connect(func() -> void:
		if world["turns"].in_combat and not exploring:
			_notify({"ok": false, "reason": UiText.t("level_up_combat")})
			return
		_select(c)
		_open_level_up(lb.get_global_rect().end))
	return lb


class LevelArrow extends Control:
	func _process(_d: float) -> void:
		queue_redraw()

	func _draw() -> void:
		var c := size / 2.0
		var t := 0.5 + 0.5 * sin(Time.get_ticks_msec() / 260.0)
		var bob := -2.0 * t
		# 금빛 맥박(검토 P2-6): 퍼지며 사라지는 고리
		var ph := fmod(Time.get_ticks_msec() / 1100.0, 1.0)
		draw_arc(c, 13.0 + 7.0 * ph, 0, TAU, 28, Color(1.0, 0.85, 0.35, 0.7 * (1.0 - ph)), 2.0, true)
		draw_circle(c, 13.0, Color(0.10, 0.07, 0.03, 0.85))
		draw_arc(c, 13.0, 0, TAU, 24, Color(0.95, 0.78, 0.25), 2.0, true)
		var pts := PackedVector2Array([c + Vector2(0, -9 + bob), c + Vector2(8, 0 + bob), c + Vector2(3, 0 + bob),
			c + Vector2(3, 8 + bob), c + Vector2(-3, 8 + bob), c + Vector2(-3, 0 + bob), c + Vector2(-8, 0 + bob)])
		draw_colored_polygon(pts, Color(1.0, 0.84, 0.2).lerp(Color(1.0, 0.95, 0.6), t))
		draw_polyline(pts + PackedVector2Array([pts[0]]), Color(0.45, 0.28, 0.05), 1.2, true)


## Esc = 맨 위 창부터 하나 닫기(검토 2026-12-06 P1-7). 닫은 창이 있으면 true. 반응 묻기 팝업은 답해야 해서 닫지 않는다.
func close_top_window() -> bool:
	if examine_win != null and examine_win.visible:
		examine_win.close()
	elif loot_win != null and loot_win.visible:
		loot_win.close()
	elif shop_panel != null and shop_panel.visible:
		shop_panel.visible = false
	elif journal != null and journal.visible:
		journal.visible = false
	elif spellbook != null and spellbook.visible:
		spellbook.visible = false
	elif sheet != null and sheet.visible:
		sheet.visible = false
	else:
		return false
	Sfx.play("ui_back")
	_refresh()
	return true


func _toggle_sheet() -> void:
	if sheet.visible:
		sheet.visible = false
	elif selected != null:
		spellbook.visible = false
		sheet.show_for(world, selected)


func _toggle_journal() -> void:
	if journal == null:
		journal = JournalWindow.new()
		ui.get_child(0).add_child(journal)
	if journal.visible:
		journal.visible = false
	else:
		sheet.visible = false
		spellbook.visible = false
		journal.show_for(world)


func _toggle_spellbook() -> void:
	if spellbook.visible:
		spellbook.visible = false
	elif selected != null:
		sheet.visible = false
		spellbook.show_for(world, selected)


## 탐험 탭 버튼(BG3의 은신·묶기·휴식·저장 자리)
func _explore_buttons() -> Array:
	var out: Array = []
	var linked: bool = explore.linked.get(selected, false)
	out.append({"id": "link", "text": UiText.t("linked") if linked else UiText.t("unlinked"), "pressed": linked})
	out.append({"id": "regroup", "text": UiText.t("regroup")})
	out.append({"id": "short_rest", "text": UiText.t("short_rest") % int(world.get("short_rests_left", Rest.SHORT_RESTS))})
	out.append({"id": "long_rest", "text": UiText.t("long_rest") % Rest.supplies(world)})
	out.append({"id": "save", "text": UiText.t("save")})
	out.append({"id": "load", "text": UiText.t("load")})
	return out


func _on_explore_button(id: String) -> void:
	match id:
		"sneak":
			_toggle_sneak()
		"link":
			explore.link(selected, not explore.linked.get(selected, false))
			_refresh()
		"regroup":
			explore.regroup()
			_refresh()
			_check_combat()
		"short_rest":
			_rest("short")
		"long_rest":
			_go_camp()
		"level_up":
			_open_level_up()
		"save":
			_save()
		"load":
			_load()


## 레벨 업 창(BG3식 — scenes/ui/level_up_window.gd: 직업·하위 직업·기능·재주·주문을 단계로 고르고 확정).
func _open_level_up(_at := Vector2(-1, -1)) -> void:
	if selected == null or not Progression.can_level_up(world, selected):
		return
	if level_win == null:
		level_win = LevelUpWindow.new()
		ui.get_child(0).add_child(level_win)
		level_win.closed.connect(func(applied: bool) -> void:
			if applied and level_win.c != null:
				_level_done(level_win.c)
			_refresh())
	sheet.visible = false
	spellbook.visible = false
	level_win.open(world, selected)


## 레벨을 올렸다: 소리 + 굵은 글 "레벨 업! 이름 Lv N".
func _level_done(c: Node) -> void:
	Sfx.play("level_up")
	if vfx != null and views.has(c):
		vfx.area_burst("radiant", vfx._foot(c), 1.5)  # 올리면 금빛 고리(검토 P2-6 — 범위 효과 광휘 재사용)
	if notify != null:
		notify.big("lvl_done:%s" % c.label(), UiText.t("level_up_done") % [c.label(), c.level], 0, S.GOLD)


## 단축 막대에서 행동을 골랐다: 자신 대상이면 바로 실행, 아니면 대상 고르기(미리보기 → 확정).
func _on_action(key: String) -> void:
	if selected == null or (busy and not exploring):
		return
	if not exploring and not world["turns"].is_current(selected):
		return
	if mode == "act:" + key:
		_cancel_mode()  # 고른 칸을 다시 누르면 취소(터치에 Esc가 없다)
		return
	var why := Actions.unavailable(world, selected, key, exploring)
	if why != "":
		# 못 쓰는 행동: 들어가지 않고 거부음 + 이유(검토 2026-12-06 — 전엔 모드에 들어가 아무 일도 없었다)
		Sfx.play("ui_denied")
		notify.error(why)
		hotbar.shake(key)
		return
	var d := Actions.def_of(key)
	if d.get("target", "self") == "self":
		if touch_ui and armed_self != key:
			# 터치: 첫 누르기 = 고르고 설명 카드, 같은 칸 다시 누르기 = 실행
			_cancel_mode()
			armed_self = key
			hotbar.selected_key = key
			_refresh()
			return
		armed_self = ""
		_act_execute(key, world["grid"].cell_of(selected))
		return
	armed_self = ""
	mode = "act:" + key
	hotbar.selected_key = key
	_clear_preview()
	_refresh()


func _act_execute(key: String, cell: Vector2i) -> void:
	if key == "jump" and views.has(selected):
		views[selected].hop_next = true  # 화면: 호를 그리며 날기
	var r: Dictionary = Actions.execute(world, selected, key, cell, exploring)
	if views.has(selected):
		views[selected].hop_next = false
	_notify(r)
	if r.get("ok", false) and world["grid"].creature_at(cell) != null and cell != world["grid"].cell_of(selected):
		views[selected].face_toward(cell)
	mode = "move"
	armed_self = ""
	hotbar.selected_key = ""
	map_view.refresh()
	_clear_preview()
	_refresh()
	if exploring:
		_check_combat()
	elif world["turns"].check_end():
		_advance()


## 칸 반응 미리보기 글(데이터 id 대신): "<지금 칸> → <바뀐 뒤>" — 표면·구름 이름은 surfaces.json, 재질 반응은 '가연성 바닥'.
func _reaction_label(r: Dictionary) -> String:
	var res: Dictionary = r.get("result", {})
	var sid: String = world["grid"].surface_id(r["cell"])
	var before := _surface_name(sid) if sid != "" else UiText.t("flammable_ground")
	var after := ""
	if res.has("replace_surface"):
		after = _surface_name(str(res["replace_surface"]))
	elif res.has("create_surface"):
		after = _surface_name(str(res["create_surface"]))
	elif res.has("create_cloud"):
		after = _surface_name(str(res["create_cloud"]))
	elif res.get("remove_surface", false):
		after = UiText.t("surface_gone")
	else:
		after = UiText.t("surface_unchanged")
	return "%s → %s" % [before, after]


func _surface_name(id: String) -> String:
	var e := RulesDB.get_entry("surface", id)
	return UiText.name_of(e["name"]) if e.has("name") else id
