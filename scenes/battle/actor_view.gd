extends Node3D
## 캐릭터 한 명의 그림(표현 계층, 3/4 탑뷰 3D). Creature 값을 읽어 그리기만 한다.
## 탐험가: assets/actors 걷기 시트(칸 72×108, 줄 = 아래·왼·오른·위, 칸 5 = 걸음A·반걸음A·섬·반걸음B·걸음B, 원점 = 발).
## 몬스터: assets/actors/monsters 한 장 그림(크기에 맞춰 키 맞춤, 좌우 반전으로 방향).
## 그림은 세운 판(Sprite3D, 세로 View3D.UPRIGHT배)이라 화면 크기가 옛 2D와 같다. 노드 위치 = 발(칸 높이 포함).
## 발밑 그림자·선택 고리는 바닥에 눕힌 판, HP 막대·알아챔 표시는 화면 위(Hud)에 그린다.
## 규칙 엔진이 칸을 옮기면(on_enter_tile) 칸 사이를 걸어서 따라간다(높이가 다르면 비탈처럼).

const HpBar := preload("res://scenes/ui/hp_bar.gd")
const V := preload("res://scenes/battle/view3d.gd")
const LightField := preload("res://scenes/battle/light_field.gd")
const FRAME := Vector2i(72, 108)
const WALK_CYCLE := [2, 1, 0, 1, 2, 3, 4, 3]
const WALK_FPS := 9.0
const STEP_SEC := 0.16
## 그림 키(px): 사람 = 84(1.3칸), 몬스터는 크기 배율
const BODY_PX := 84.0
const SIZE_K := {"tiny": 0.5, "small": 0.8, "medium": 1.0, "large": 1.7, "huge": 2.4, "gargantuan": 3.0}
## 옛 2D 그림자 타원(세로/가로 0.45)을 바닥 판에서 같게 보이게
const SHADOW_Z := 0.45 / V.SIN_P

static var _disc: Texture2D
## BG3: 머리 위 HP 막대는 아군만. H 키·화면 버튼으로 켜면(reveal_hp) 모두.
static var reveal_hp := false

var creature: Node
var grid: Node
## 그려진 바닥 높이(칸 평면 점 → 높이, map_view.ground_at). 없으면 칸 규칙 높이. 자연 지형의 비탈 위에 발을 붙인다.
var ground: Callable
## 자유 탐험(2026-11-29): (생물) → 연속 위치 Vector2(칸 좌표) 또는 null. 값이 있으면 칸 사이를 걷지 않고 그 자리를 그대로 따른다
## (Exploration.pos_of — 둥근 곡선 길·찍은 자리 멈춤). null이 되면(전투 시작) 칸 가운데로 미끄러져 들어간다.
var free_pos: Callable
var _free := false
var _free_move_t := 0.0
var selected := false
var current := false
var sprite: Sprite3D
var facing := 0  # 0 아래, 1 왼, 2 오른, 3 위, 4 왼아래, 5 오른아래, 6 왼위, 7 오른위(facing8.gd — 걷기 시트 줄은 to4)
var hud: Node2D
var _body: Node3D
var _pivot: Node3D
var _shadow: Sprite3D
var _low: Sprite3D  # 발 금 아래(땅에 눕힌 판 — actor_plane.gd)
var _stance := 0  # 판을 놓은 자세(actor_plane.stance)
var _ground_n := Vector3.UP  # 발밑 땅 법선
var _plane_n := Vector3.UP  # 눕힌 판에 쓴 법선(actor_plane.tame)
var _xray: Sprite3D  # 가려졌을 때 실루엣(파티 편만 — xray.gdshader)
var _cast: Sprite3D  # 드리운 그림자(해 반대쪽으로 늘인 실루엣 — Kit3D.make_cast_shadow)
var _ring: MeshInstance3D
var _ring_mat: StandardMaterial3D
var _sheet := false
## 그림 1px의 화면 px(확대 1) — 몬스터 키 맞춤 배율
var _k := 1.0
var _path: Array[Vector3] = []
var _walk_t := 0.0
var _flash := 0.0
## 맞음 번쩍(검토 P2-4): 처음 2프레임(약 0.035초) 흰 번쩍 → 짧은 빨강 한 번(0.1초) → 끝
const FLASH_LEN := 0.16
const FLASH_WHITE := 0.035
var _last_hp := -1
var _cell := Vector2i(-1, -1)
var _last_facing := Vector2i.ZERO
var _state_col := Color.WHITE
## 컷아웃 캐릭터(룰북 1단계): 뼈대 그림을 SubViewport로 그려 세운 판에 입힌다. 종족이 있는 사람만(몬스터는 그림).
var _cutout := false
var _cut_vp: SubViewport
var _rig: Node  # 컷아웃 뼈대(Node2D) 또는 간이 3D 인형(doll_rig.gd, Node3D)
const CUT_K := 0.56  # 컷아웃 그림 1px → 화면 px(걷기 시트 키에 맞춤)
const PIXEL_ACTORS := "res://assets/pixel_actors"
const PIXEL_DOT_PX := 2.0  # 도트 그림 모드: 캐릭터 그림 1화소 = 화면 2px(도트 화면 1도트, pixel_view.scale_px)
var _hk := 1.0  # 컷아웃 그림 px → 화면 px(키·HP 막대 높이)


class Hud extends Node2D:
	## 화면 위 표시: HP 막대·임시 HP·알아챔(?, !). 3D 발 위치를 화면에 투영해 그린다.
	## HP는 탄·효과가 닿을 때(_last_hp — hold 동안 그대로) 줄고, 흰 막대가 따라 줄어든다(HpBar.trail_of — 검토 P2-1).
	static var off := false  # 컷신 중에는 감춘다
	static var all: Array = []  # 지금 있는 표시들(막대가 서로 비키게)
	static var slots := {}  # 생물 그림 → 막대를 위로 올린 화소(화면)
	static var slot_frame := -1
	const W := 46.0
	const H := 8.0  # 막대 높이 4도트: 테 1 + 속 2 + 테 1(옛 6은 테가 반 도트였다)
	const DOT := 2.0  # 1도트(그리는 단위)
	const GAP := 2.0
	var view: Node3D

	func _enter_tree() -> void:
		all.append(self)

	func _exit_tree() -> void:
		all.erase(self)

	func has_bar() -> bool:
		var c: Node = view.creature if view != null else null
		return c != null and not c.dead and view.visible and (c.team == "party" or view.reveal_hp)

	## 붙어 선 이들의 막대가 겹치면 뒤쪽(화면 위) 것이 위로 비킨다(2027-01-02 — 넷이 붙으면 둘만 보였다). 프레임에 한 번.
	static func lay_out(cam: Camera3D, z: float) -> void:
		var f := Engine.get_process_frames()
		if f == slot_frame:
			return
		slot_frame = f
		slots = {}
		var at: Array = []
		for h: Node2D in all:
			if h.has_bar():
				var p := cam.unproject_position(h.view.global_position + Vector3(0, float(int(h.view.creature.altitude)), 0))
				at.append([p.y, p.x, h.view, p.y - (h.view.sprite_px_height() + H) * z])
		at.sort_custom(func(a: Array, b: Array) -> bool: return a[0] > b[0] or (a[0] == b[0] and a[1] < b[1]))
		var tops: Array = at.map(func(a: Array) -> Vector2: return Vector2(a[1] - W * 0.5 * z, a[3]))
		var ups := stack(tops, Vector2(W, H) * z, GAP * z)
		for i in ups.size():
			slots[at[i][2]] = ups[i]

	## 막대 왼쪽 위 자리들(앞사람부터) → 저마다 위로 올릴 화소
	static func stack(tops: Array, sz: Vector2, gap: float) -> Array:
		var placed: Array = []
		var ups: Array = []
		for t: Vector2 in tops:
			var y := t.y
			var again := true
			while again:
				again = false
				for q: Vector2 in placed:
					if absf(q.x - t.x) < sz.x + gap and absf(q.y - y) < sz.y + gap - 0.01:
						y = q.y - sz.y - gap
						again = true
			placed.append(Vector2(t.x, y))
			ups.append(t.y - y)
		return ups

	func _process(_d: float) -> void:
		if view != null and view.creature != null and HpBar.trailing(view.creature):
			queue_redraw()

	func _draw() -> void:
		var cam := view.get_viewport().get_camera_3d()
		var c: Node = view.creature
		if off or cam == null or c == null or c.dead or not view.visible:
			return
		var air: float = float(int(c.altitude))
		var foot := cam.unproject_position(view.global_position + Vector3(0, air, 0))
		var z: float = view.get_viewport().get_visible_rect().size.y / (cam.size * V.T) if cam.projection == Camera3D.PROJECTION_ORTHOGONAL else 1.0
		foot = (foot / (DOT * z)).round() * DOT * z  # 글자·막대도 화면 도트 자리에(참고 글 05·08)
		draw_set_transform(foot, 0, Vector2(z, z))
		var head: float = view.sprite_px_height()
		lay_out(cam, z)
		var top := Vector2(-DOT * 0.5, -snappedf(head + H + float(slots.get(view, 0.0)) / z, DOT))
		var w := W
		var ratio: float = clampf(float(view._last_hp) / maxf(c.hp_max, 1), 0.0, 1.0)
		var trail: float = HpBar.trail_of(c, ratio)
		if c.team == "party" or view.reveal_hp:
			draw_rect(Rect2(top + Vector2(-w / 2, 0), Vector2(w, H)), Color(0.05, 0.04, 0.035))
			var col2: Color = {"party": Color(0.3, 0.85, 0.35), "enemy": Color(0.9, 0.3, 0.25)}.get(c.team, Color(0.9, 0.75, 0.3))
			if trail > ratio:
				draw_rect(Rect2(top + Vector2(-w / 2 + DOT, DOT), Vector2(snappedf((w - DOT * 2.0) * trail, DOT), H - DOT * 2.0)), HpBar.TRAIL_COL)
			draw_rect(Rect2(top + Vector2(-w / 2 + DOT, DOT), Vector2(ceilf((w - DOT * 2.0) * ratio / DOT) * DOT, H - DOT * 2.0)), col2)
		# 알아챔 표시(5단계): 의심·수색 = ?, 발견 = !
		var mark := ""
		for k in c.awareness:
			var st: String = c.awareness[k].get("state", "")
			if st == "alerted":
				mark = "!"
			elif st != "" and mark == "":
				mark = "?"
		if mark != "":
			var f := ThemeDB.fallback_font
			draw_string(f, top + Vector2(-6, -8), mark, HORIZONTAL_ALIGNMENT_LEFT, -1, 26,
				Color(1, 0.25, 0.2) if mark == "!" else Color(1, 0.85, 0.2))
		if c.temp_hp > 0 and (c.team == "party" or view.reveal_hp):
			draw_rect(Rect2(top + Vector2(-w / 2, -DOT), Vector2(minf(w, c.temp_hp * 4.0), DOT)), Color(0.6, 0.8, 1.0))
		if c.team == "party" and c.is_down():
			_death_dots(c, Vector2(0, -34))

	## 쓰러진 아군 사망 내성 점(검토 P2-11): 왼쪽 성공 3(초록)·오른쪽 실패 3(빨강), 채운 만큼 밝게.
	func _death_dots(c: Node, at: Vector2) -> void:
		var ds: Dictionary = c.death_saves
		draw_rect(Rect2(at + Vector2(-33, -6), Vector2(66, 12)), Color(0.05, 0.04, 0.035, 0.75))
		for i in 3:
			var ok := i < int(ds.get("successes", 0))
			var bad := i < int(ds.get("failures", 0))
			var ps := at + Vector2(-27 + i * 9, 0)
			var pf := at + Vector2(9 + i * 9, 0)
			draw_circle(ps, 3.6, Color(0.3, 0.85, 0.35) if ok else Color(0.16, 0.26, 0.17))
			draw_circle(pf, 3.6, Color(0.92, 0.28, 0.22) if bad else Color(0.3, 0.13, 0.12))
		draw_line(at + Vector2(0, -4), at + Vector2(0, 4), Color(0.75, 0.62, 0.38, 0.8), 1.0)


const Motion := preload("res://scenes/battle/actor_motion.gd")
const Plane3 := preload("res://scenes/battle/actor_plane.gd")
var _trail: MeshInstance3D  # 무기 궤적(doll_trail.gd)
var _move_speed := 0.0  # 지금 움직이는 빠르기(칸/초 — 걷기·달리기 고르기)
var _last_attack := ""
var _last_attack_ms := -100000
var _last_hit := {}  # 마지막으로 맞은 피해(on_damage_taken) — 쓰러지는 모양


func setup(c: Node, g: Node) -> void:
	creature = c
	grid = g
	_body = Node3D.new()
	_body.scale = Vector3(1, V.UPRIGHT, 1)
	add_child(_body)
	_pivot = Node3D.new()
	_body.add_child(_pivot)
	sprite = Sprite3D.new()
	var art: Dictionary = c.get_meta("art", {})
	var Cut := preload("res://scripts/rules/cutout.gd")
	var beast_ok := preload("res://scenes/battle/cutout_rig.gd").pixel and preload("res://scenes/battle/doll_rig.gd").enabled  # 짐승 몸은 인형으로만(옛 컷아웃엔 없음)
	if Cut.enabled_for(c) and (beast_ok or not Cut.is_beast(Cut.look(c))):
		_setup_cutout(c)
	elif art.has("sheet") and ResourceLoader.exists(art["sheet"]):
		sprite.texture = load(art["sheet"])
		sprite.region_enabled = true
		sprite.region_rect = Rect2(Vector2(FRAME.x * 2, 0), Vector2(FRAME))
		_sheet = true
	elif art.has("image") and ResourceLoader.exists(art["image"]):
		var img_path := String(art["image"])
		# 도트 그림 모드: 도트 변환본(assets/pixel_actors — tools/pixelize_actors.py, 그림 1화소 = 화면 1도트)
		if preload("res://scenes/battle/cutout_rig.gd").pixel:
			var alt := PIXEL_ACTORS.path_join(img_path.get_file().get_basename() + ".webp")
			if ResourceLoader.exists(alt):
				img_path = alt
		sprite.texture = load(img_path)
		var tex_h: float = sprite.texture.get_size().y
		_k = BODY_PX * float(SIZE_K.get(c.size, 1.0)) / maxf(tex_h, 1.0)
	preload("res://scenes/kit/kit3d.gd").setup_sprite(sprite, _k / V.T)
	_pivot.add_child(sprite)
	_build_ground_marks()
	hud = Hud.new()
	hud.view = self
	add_child(hud)
	_last_hp = c.hp
	_cell = grid.cell_of(c)
	position = _foot(_cell)
	sync()


func _setup_cutout(c: Node) -> void:
	var Cutout := preload("res://scripts/rules/cutout.gd")
	var lk := Cutout.look(c)
	var canvas: Array = Cutout.template(str(lk["template"])).get("canvas", [160, 240])
	_cut_vp = SubViewport.new()
	_cut_vp.transparent_bg = true
	_cut_vp.disable_3d = true
	_cut_vp.size = Vector2i(int(canvas[0]), int(canvas[1]))
	_cut_vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	_cut_vp.canvas_item_default_texture_filter = Viewport.DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST
	add_child(_cut_vp)
	var Rig := preload("res://scenes/battle/cutout_rig.gd")
	var Doll := preload("res://scenes/battle/doll_rig.gd")
	_hk = CUT_K * float(SIZE_K.get(c.size, 1.0)) * float(Cutout.art_of(c).get("doll", {}).get("scale", 1.0))  # scale = 아이(스폰 look, 그림만)
	if Rig.pixel and Doll.enabled:
		# 간이 3D 인형: 자기 세계의 3D를 도트 해상도 창에 찍는다(위에서 본 입체·4방향)
		_rig = (preload("res://scenes/battle/beast_rig.gd") if Cutout.is_beast(lk) else Doll).new()  # 짐승·괴물 몸(2026-12-05)
		_rig.merged = true  # 부품 백여 개를 그리기 한 번으로(doll_batch)
		_cut_vp.disable_3d = false
		_cut_vp.own_world_3d = true
		_cut_vp.render_target_update_mode = SubViewport.UPDATE_ONCE  # 자세가 바뀔 때만 다시 그린다(doll_rig.pose)
		_cut_vp.msaa_3d = Viewport.MSAA_DISABLED
	else:
		_rig = Rig.new()
	if Rig.pixel:
		# 도트 그림: 화면 1도트(PIXEL_DOT_PX) = 그림 1화소가 되게 뼈대를 줄여 도트 해상도 캔버스에 그린다
		_rig.dot = _hk / PIXEL_DOT_PX
	_cut_vp.add_child(_rig)
	_rig.apply_look(lk)
	if "smooth" in _rig:
		_rig.smooth = true
	_rig.anim_t = float(absi(hash(str(c.name))) % 32) * 0.1  # 여럿이 한 박자로 숨 쉬지 않게
	_look_k = look_key(c)
	_shaped = c.has_meta("beast_form")
	_cut_vp.size = _rig.canvas_px()
	sprite.texture = _cut_vp.get_texture()
	_cutout = true
	_k = PIXEL_DOT_PX if Rig.pixel else _hk
	EventBus.on_after_attack_roll.connect(_on_attack_anim)
	EventBus.on_spell_cast.connect(_on_cast_anim)
	EventBus.on_damage_taken.connect(_on_hit_anim)
	EventBus.on_weapon_action.connect(_on_weapon_action)


func _exit_tree() -> void:
	_unhook()


func _unhook() -> void:
	for pair: Array in [[EventBus.on_after_attack_roll, _on_attack_anim], [EventBus.on_spell_cast, _on_cast_anim], [EventBus.on_damage_taken, _on_hit_anim],
			[EventBus.on_weapon_action, _on_weapon_action]]:
		if (pair[0] as Signal).is_connected(pair[1]):
			(pair[0] as Signal).disconnect(pair[1])


## 판정 결과에 맞춰 동작(공격·시전·피격)을 한 번 재생한다.
## 근접은 무기 종류의 동작(cutout_looks motion — 없으면 피해 종류 vfx.melee_style), 주문 공격 굴림은 시전 동작이 이미 맡았다.
## 빗나간 대상은 맞는 순간 몸을 피한다(dodge). 갑옷·방패에 막힌 것이면 막는다(guard — vfx_guard.blocked).
func _on_attack_anim(res: Dictionary) -> void:
	if _rig == null or res.get("preview", false):
		return
	var atk: Dictionary = res.get("attack", {})
	if res.get("attacker") == creature:
		_flush_look()
		if "force" in _rig:
			_rig.force = 1.5 if res.get("crit", false) else 1.0
		if res.get("target") is Node and grid.has_creature(res["target"]):
			face_toward(grid.cell_of(res["target"]))  # 기회 공격·반격도 목표를 보고 휘두른다
		if atk.has("spell") and not atk.get("weapon", false):
			return
		if creature.has_meta("monster") and _cutout:
			# 인형 몬스터: 원거리 공격이면 원거리 무기(art.doll ranged)로, 근접이면 근접 무기로 바꿔 든다
			var want := "ranged" if str(atk.get("kind", "melee")) == "ranged" else "melee"
			if str(creature.get_meta("doll_set", "melee")) != want:
				creature.set_meta("doll_set", want)
				_rig.apply_look(preload("res://scripts/rules/cutout.gd").look(creature))
		if (atk.get("thrown", false) or atk.has("object_art")) and _has_anim("item_throw"):
			_rig.play(preload("res://scenes/battle/vfx_items.gd").throw_anim(atk))  # 던진 무기·물체: 어깨 위로 던짐(활 동작이 아님)
			if atk.get("thrown", false):
				_hide_weapon_r(preload("res://scenes/battle/vfx_items.gd").THROW_RELEASE, 0.8)  # 무기가 손을 떠난 동안
			return
		var skill := _skill_anim(atk, res)  # 무기 스킬 동작(2026-12-12 — tools/skill_motions.py)
		if skill != "":
			_rig.play(skill)
			return
		_rig.play(Motion.attack_name(self, atk))  # 무기 모양·종류마다 다른 동작(actor_motion.gd)
	elif res.get("target") == creature and not res.get("hit", false) and _has_anim("dodge") and Motion.is_calm(_rig):
		var V2 := preload("res://scenes/battle/vfx.gd")
		var at: float = V2.SHOT_RELEASE if str(atk.get("kind", "melee")) == "ranged" else V2.SWING_HIT
		get_tree().create_timer(maxf(at - 0.1, 0.0)).timeout.connect(func() -> void:
			if Motion.is_calm(_rig):
				_rig.play("guard" if _has_anim("guard") and V2.Guard.blocked(res) else "dodge"))


## 무기 스킬 공격의 동작 이름(없으면 ""): 스킬 id 동작이 공격 종류(근접·원거리)와 맞으면 그것,
## 원거리 무기로 쓴 기법·묘기는 wa_shot, 정밀 공격(주사위를 더한 공격)은 wa_m_precision_attack.
func _skill_anim(atk: Dictionary, res: Dictionary) -> String:
	var ranged := str(atk.get("kind", "melee")) == "ranged"
	var key := str(atk.get("weapon_action", ""))
	if key == "" and res.get("precision", false) and not ranged:
		key = "wa_m_precision_attack"
	if key == "" or _rig == null or not _rig.has_method("anims"):
		return ""
	var a: Dictionary = _rig.anims().get(key, {})
	if not a.is_empty() and bool(a.get("ranged", false)) == ranged:
		return key
	return "wa_shot" if ranged and _has_anim("wa_shot") else ""


## 무기 액션을 썼다(공격 굴림 없는 자세·지휘·도발 등도) — 같은 이름 동작을 이미 막 시작했으면 다시 틀지 않는다
func _on_weapon_action(ctx: Dictionary) -> void:
	if _rig == null or ctx.get("creature") != creature or Motion.lying(_rig):
		return
	var key := str(ctx.get("key", ""))
	if _has_anim(key) and not (_rig.anim.begins_with("wa_") and _rig.anim_t < 0.05):  # 공격 신호가 이미 알맞은 동작을 틀었으면 그대로
		_rig.play(key)


## 오른손 무기를 from초부터 to초까지 숨긴다(던진 무기 — 날아가는 그림은 vfx_items)
func _hide_weapon_r(from: float, to: float) -> void:
	var set_vis := func(v: bool) -> void:
		if _rig != null and _rig.get("j") is Dictionary and _rig.j.get("weapon_r") is Node3D:
			_rig.j["weapon_r"].visible = v
			_rig.set("_pose_sig", "")
	get_tree().create_timer(from).timeout.connect(set_vis.bind(false))
	get_tree().create_timer(to).timeout.connect(set_vis.bind(true))


func _has_anim(name: String) -> bool:
	return _rig != null and _rig.has_method("has_anim") and _rig.has_anim(name)


## 판정 신호가 없는 행동(밀치기 등)의 동작을 화면 쪽에서 한 번 재생한다
func play_motion(name: String) -> void:
	if _has_anim(name) and not Motion.lying(_rig):
		_rig.play(name)


## 잠깐 몸을 밀었다 되돌린다(공격 = 대상 쪽으로 내딛기, 피격 = 뒤로 밀림). 그림만 — 칸 위치는 그대로. dir: 세계 xz 방향.
func nudge(dir: Vector3, dist: float, t_out: float = 0.08, t_back: float = 0.18, delay: float = 0.0) -> void:
	if _pivot == null:
		return
	var d := Vector3(dir.x, 0, dir.z).normalized() * dist
	var tw := create_tween()
	if delay > 0.0:
		tw.tween_interval(delay)
	tw.tween_property(_pivot, "position", d, t_out).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tw.tween_property(_pivot, "position", Vector3.ZERO, t_back).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN_OUT)


## 뼈대 그림(컷아웃)이 있나 — 효과가 휘두르는 박자를 맞춘다
func has_rig() -> bool:
	return _rig != null


## 시전: 주문 갈래마다 몸짓이 다르다(actor_motion.cast_name — 겨눔·펼침·들어 올림·내리침·움켜쥠·감쌈)
func _on_cast_anim(ctx: Dictionary) -> void:
	if _rig == null or ctx.get("caster") != creature:
		return
	var aim: Variant = ctx.get("aim")
	if aim is Vector2i:
		face_toward(aim)
	_rig.play(Motion.cast_name(self, RulesDB.get_entry("spell", str(ctx.get("spell", "")))))


func _on_hit_anim(info: Dictionary) -> void:
	if _rig != null and info.get("target") == creature and int(info.get("amount", 0)) > 0:
		_last_hit = info  # 쓰러지는 모양도 마지막으로 맞은 것이 정한다
		_hit_anim_later.call_deferred()  # 같은 신호를 받는 vfx가 hold를 먼저 정하게 한 박자 뒤에


## 맞는 순간(탄이 닿을 때 — vfx가 hold로 알려 준다)에 움찔
func _hit_anim_later() -> void:
	var wait := _hold_left
	var how := Motion.hit_name(self, _last_hit)
	var play_hit := func() -> void:
		if Motion.is_calm(_rig):
			_rig.play(how)
	if wait > 0.0:
		get_tree().create_timer(wait).timeout.connect(play_hit)
	else:
		play_hit.call()


## 피격·쓰러짐·죽음 표시를 sec초 미룬다(vfx — 화살·주문이 닿는 순간에 맞춘다). 게임 시간으로 세고(_process), 끝나면 다시 sync.
var _hold_left := 0.0
func hold(sec: float) -> void:
	_hold_left = maxf(_hold_left, sec)


## 발밑 그림자(눕힌 원판)·선택 고리(눕힌 고리)
func _build_ground_marks() -> void:
	var rad: float = 0.34 * grid.size_of(creature)
	if _disc == null:
		var gr := Gradient.new()
		# 접지 그림자 두 단(2026-11-29 — 발이 바닥을 딛고 서 보이게): 발밑 가운데 짙게, 둘레 옅게
		gr.offsets = PackedFloat32Array([0.0, 0.52, 0.56, 0.92, 1.0])
		gr.colors = PackedColorArray([Color(0, 0, 0, 0.52), Color(0, 0, 0, 0.52), Color(0, 0, 0, 0.32), Color(0, 0, 0, 0.32), Color(0, 0, 0, 0)])
		var gt := GradientTexture2D.new()
		gt.gradient = gr
		gt.fill = GradientTexture2D.FILL_RADIAL
		gt.fill_from = Vector2(0.5, 0.5)
		gt.fill_to = Vector2(1.0, 0.5)
		gt.width = 64
		gt.height = 64
		_disc = gt
	_shadow = Sprite3D.new()
	_shadow.texture = _disc
	_shadow.pixel_size = rad * 2.0 / 64.0
	_shadow.shaded = false
	_shadow.double_sided = true
	_shadow.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	_shadow.render_priority = 1
	_shadow.rotation.x = -PI / 2.0
	_shadow.scale = Vector3(1, SHADOW_Z, 1)
	_shadow.position.y = 0.006
	add_child(_shadow)
	var im := ImmediateMesh.new()
	im.surface_begin(Mesh.PRIMITIVE_TRIANGLE_STRIP)
	var r0 := rad
	var r1 := rad + 3.0 / V.T
	for i in 33:
		var a := TAU * i / 32.0
		var d := Vector3(cos(a), 0, sin(a) * SHADOW_Z)
		im.surface_add_vertex(d * r1)
		im.surface_add_vertex(d * r0)
	im.surface_end()
	_ring_mat = StandardMaterial3D.new()
	_ring_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	_ring_mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	_ring_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	_ring_mat.render_priority = 2
	_ring = MeshInstance3D.new()
	_ring.mesh = im
	_ring.material_override = _ring_mat
	_ring.position.y = 0.01
	_ring.visible = false
	add_child(_ring)


## 칸의 발 위치(칸 높이 포함). 큰 생물은 점유 칸 가운데.
func _foot(cell: Vector2i) -> Vector3:
	var sz: int = grid.size_of(creature)
	var h: float = float(grid.height(cell)) if grid.in_bounds(cell) else 0.0
	var p := V.pos(cell, h) + Vector3((sz - 1) * 0.5, 0.0, (sz - 1) * 0.5 + 0.18)
	if ground.is_valid():
		p.y = ground.call(Vector2(p.x, p.z))
	return p


## 걸음마다 _refresh가 모든 생물 그림을 sync한다(큰 맵 생물 50 — 2026-12-20 최적화): 보이는 것을 정하는 값이 같고 움직이지 않으면 건너뜀.
## 8번에 한 번은 그래도 끝까지(놓친 값이 있어도 곧 맞춰진다)
var _sync_sig := 0
var _sync_skip := 0


func _sync_key(cell: Vector2i) -> int:
	return hash([cell, creature.facing, creature.hp, creature.dead, creature.is_down(), creature.conditions, current, selected,
		creature.altitude, grid.light_at(cell) if grid.in_bounds(cell) else 0, look_key(creature) if _cutout else 0])


func sync() -> void:
	var cell: Vector2i = grid.cell_of(creature)
	var sk := _sync_key(cell)
	if sk == _sync_sig and _sync_skip < 8 and cell == _cell and _path.is_empty() and not is_moving() and _flash <= 0.0 \
			and (_dead_t < 0.0 or _dead_t > DEAD_WAIT + DEAD_FADE) and _hold_left <= 0.0 and _hop_t < 0.0:
		_sync_skip += 1
		return
	_sync_sig = sk
	_sync_skip = 0
	_ft_p2 = Vector2(INF, INF)  # 땅이 바뀌었을 수도 — 자유 탐험 자리 높이를 다시 잼
	_free_idle = false
	if cell != _cell and _free_target() != null:
		# 자유 탐험: 칸만 기억하고 그림은 _process가 연속 위치를 따른다(한 번에 2칸 넘게면 점프 동작)
		var dj := cell - _cell
		if _cell.x >= 0 and maxi(absi(dj.x), absi(dj.y)) >= 2 and maxi(absi(dj.x), absi(dj.y)) <= 12:
			# 도약(또는 밀려남): 순간이동하지 않고 지금 자리에서 착지 자리까지 호를 그리며 날아간다(2026-12-01)
			_hop_from = position
			_hop_t = 0.0
			if maxi(absi(dj.x), absi(dj.y)) <= 6 and Motion.is_calm(_rig):
				play_motion("jump")
		_cell = cell
	if cell != _cell:
		var d := cell - _cell
		# 한 번에 두 칸 넘게 옮겼으면 점프(걷기는 한 칸씩) — 인형은 도약 동작
		if _cell.x >= 0 and maxi(absi(d.x), absi(d.y)) >= 2 and maxi(absi(d.x), absi(d.y)) <= 6 and Motion.is_calm(_rig):
			play_motion("jump")
		_face(d)
		if _cell.x >= 0 and maxi(absi(d.x), absi(d.y)) > 20:  # 층을 건넜다(계단으로 쫓아온 적 — floor_links.gd): 빈 곳을 미끄러지지 않고 바로
			_path.clear()
			position = _foot(cell)
		elif hop_next and _cell.x >= 0 and maxi(absi(d.x), absi(d.y)) >= 2:
			# 전투 도약: 칸을 미끄러지지 않고 호를 그리며 날아간다
			_path.clear()
			_hop_from = position
			_hop_to = _foot(cell)
			_hop_t = 0.0
		else:
			_path.append(_foot(cell))
		hop_next = false
		_cell = cell
	if creature.facing != _last_facing:
		# 규칙 쪽에서 바라보는 쪽을 바꿨다(의심해 돌아봄 등)
		_last_facing = creature.facing
		_face(creature.facing)
	var held := _hold_left > 0.0
	if creature.hp < _last_hp and not held:
		_flash = FLASH_LEN
	if not held:
		_last_hp = creature.hp
	if held:
		pass  # 탄·효과가 닿기 전: 쓰러짐·죽음 색은 그대로(hold가 끝나면 다시 sync)
	elif creature.dead:
		if _dead_t < 0.0:
			_dead_t = 0.0  # 죽은 적: 0.6초 뒤 그림자색으로 가라앉힌다(_process — 검토 P2-11)
		_state_col = _dead_col()
	elif creature.is_down() or creature.has_condition("prone"):
		_dead_t = -1.0
		_state_col = Color(0.8, 0.7, 0.7, 1.0)
	elif creature.has_condition("invisible"):
		_dead_t = -1.0
		_state_col = Color(1, 1, 1, 0.45)
	else:
		_dead_t = -1.0
		_state_col = preload("res://scenes/battle/vfx_status.gd").body_tint(creature)  # 얼음·돌·껍질·흐림(2026-12-13)
	var pose_name := Motion.state_pose(creature) if _rig != null else ""
	var lying: bool = creature.is_down() or creature.dead or Motion.is_asleep(creature) or (pose_name == "prone" and not _has_anim("prone"))
	if held:
		lying = Motion.lying(_rig) if _rig != null and _rig.has_method("has_anim") and _rig.has_anim("down") else _pivot.rotation.z > 0.1
	if _rig != null and _rig.has_method("has_anim") and _rig.has_anim("down"):
		# 인형은 쓰러지는 동작으로 눕는다(판을 돌리지 않는다)
		_pivot.rotation.z = 0.0
		_rig.frozen = not lying and not held and Motion.is_frozen(creature)
		if lying and not Motion.lying(_rig):
			var dn := Motion.down_name(self, _last_hit if creature.is_down() or creature.dead else {})
			_rig.fall_side = Motion.fall_side(self, _last_hit, dn)
			_rig.play(dn)
		elif not lying and Motion.lying(_rig):
			_rig.play("rise")
		if not held:  # 상태 자세(넘어짐·기절·공포·지침 — 한 번 동작이 끝나면 이 자세로 돌아간다)
			var rest := pose_name if pose_name != "" and _has_anim(pose_name) else ("sneak_idle" if creature.sneaking and _has_anim("sneak_idle") else "idle")  # 숨어 멈추면 몸을 낮춘 채
			if rest != _rig.rest_anim:
				var was: String = _rig.rest_anim
				_rig.rest_anim = rest
				if _rig.anim == was or (rest == "prone" and Motion.is_calm(_rig)):
					_rig.fall_side = 0 if rest != "prone" else _rig.fall_side
					_rig.play("rise" if was == "prone" else rest)
	else:
		_pivot.rotation.z = deg_to_rad(80) if lying else 0.0
	_shadow.visible = not creature.dead or held
	_ring.visible = (current or selected) and (not creature.dead or held)
	_ring_mat.albedo_color = Color(1, 0.85, 0.2) if current else Color(0.4, 0.8, 1.0)
	if _cutout:
		# 장비가 바뀌면 부위를 갈아 끼운다 — 모습 사전(look)은 걸음마다 만들면 큰 맵(생물 50)에서 3ms라 입력 열쇠가 바뀔 때만(2026-12-20 최적화)
		var lk := look_key(creature)
		if lk != _look_k:
			_look_k = lk
			_change_look()
	_place_sprite()
	_apply_color()
	_tilt_ground_marks()
	hud.queue_redraw()


## 걷거나 미끄러지지 않고 지금 칸에 바로 선다(시간이 되감겼을 때)
func stand_now() -> void:
	_path.clear()
	_hop_t = -1.0
	_cell = grid.cell_of(creature)
	position = _foot(_cell)
	_last_hp = creature.hp


## 장비가 바뀌었다: 무기를 바꿔 들면 손을 허리로 가져갔다가 뽑는 동작 중간에 그림이 바뀐다(싸우는 중 공격이 바로 이어지면 _flush_look이 먼저 바꾼다)
var _look_wait := false


func _change_look() -> void:
	var lk := preload("res://scripts/rules/cutout.gd").look(creature)
	if creature.has_meta("beast_form") != _shaped:
		_reshape()
		return
	var swap: bool = _on_screen() and _rig.anim == "idle" and _has_anim("equip") and lk.get("weapon", {}) != _rig.look.get("weapon", {})
	if not swap or creature.has_meta("monster"):
		_look_wait = false
		_rig.apply_look(lk)
		return
	_look_wait = true
	_rig.play("equip")
	get_tree().create_timer(Motion.EQUIP_SWAP).timeout.connect(_flush_look)


## 변신·되돌아옴: 사람 인형과 짐승 인형은 뼈대가 다르다 — 인형을 통째로 새로 짓는다
var _shaped := false


func _reshape() -> void:
	_look_wait = false
	_unhook()
	_cut_vp.queue_free()
	_setup_cutout(creature)
	preload("res://scenes/kit/kit3d.gd").setup_sprite(sprite, _k / V.T)


func _flush_look() -> void:
	if _look_wait and _rig != null and creature != null:
		_look_wait = false
		_rig.apply_look(preload("res://scripts/rules/cutout.gd").look(creature))


## 모습 입력 열쇠(cutout.look이 읽는 것 — 장비·무기 묶음·종족·클래스·외형·방패·몬스터 인형 묶음). 같으면 모습도 같다
var _look_k := -1


static func look_key(c: Node) -> int:
	if c.has_meta("monster"):
		return hash(["m", c.get_meta("monster"), c.get_meta("doll_set", "melee"), (c.get_meta("art", {}) as Dictionary).size()])
	return hash([c.equipment, c.active_set, c.weapon_sets, c.species_id, c.class_id, preload("res://scripts/rules/cutout.gd").appearance_of(c), c.get_meta("shield", false), c.get_meta("beast_form", "")])


## 불러오기 등으로 칸이 순간 바뀌었을 때 걷지 않고 바로 놓는다.
func snap() -> void:
	_path.clear()
	_cell = grid.cell_of(creature)
	position = _foot(_cell)
	_last_hp = creature.hp
	sync()


## 바라보는 쪽(공격 대상 등)
func face_toward(cell: Vector2i) -> void:
	_face(cell - grid.cell_of(creature))
	_place_sprite()


func _face(d: Vector2i) -> void:
	if d == Vector2i.ZERO:
		return
	facing = preload("res://scenes/battle/facing8.gd").from_dir(d)  # 8방향(인형은 돌려 찍음)


## 그림 키(그림 px × 배율 — 화면 px, 확대 1)
func sprite_px_height() -> float:
	if sprite.texture == null:
		return 60.0
	if _cutout:
		return _rig.height_px() * _hk
	var h: float = float(FRAME.y) if _sheet else sprite.texture.get_size().y
	return h * _k


func _place_sprite() -> void:
	if sprite.texture == null:
		return
	var size: Vector2 = Vector2(FRAME) if _sheet else (Vector2(_cut_vp.size) if _cutout else sprite.texture.get_size())
	var foot_px: float = _rig.foot_px() if _cutout else 4.0  # 컷아웃·인형은 원점(발)이 그림 아래에서 foot_px 위
	_stance = Plane3.stance(_rig)
	Plane3.place(self, size, foot_px)  # 발(그림 아래 가운데에서 foot_px 위)이 _pivot에 오게
	# 비행·부양: 고도만큼 그림을 띄운다(그림자는 바닥에 남는다)
	_body.position.y = float(int(creature.altitude))
	if _cutout:
		_rig.set_facing(facing)
		_rig.aloft = int(creature.altitude) > 0
		if Motion.lying(_rig) or _rig.anim in ["rise", "jump"]:
			pass
		elif is_moving():
			_rig.play(Motion.gait_name(self))
		elif _rig.anim in Motion.GAITS:
			_move_speed = 0.0
			_rig.play("stop" if _rig.anim == "run" and _has_anim("stop") else str(_rig.rest_anim if "rest_anim" in _rig else "idle"))
	elif _sheet:
		var col: int = WALK_CYCLE[int(_walk_t * WALK_FPS) % WALK_CYCLE.size()] if is_moving() else 2
		sprite.region_rect = Rect2(Vector2(FRAME.x * col, FRAME.y * preload("res://scenes/battle/facing8.gd").to4(facing)), Vector2(FRAME))
	else:
		sprite.flip_h = facing in [1, 4, 6]
	_update_cast(size, foot_px)
	_update_xray()


## 파티 편 캐릭터가 벽·나무·절벽 뒤에 가려지면 그 부분만 청록 실루엣으로 비친다(깊이 시험 뒤집기 — xray.gdshader).
const XRAY_SHADER := preload("res://scenes/battle/xray.gdshader")
const XRAY_TINT := Color(0.55, 0.85, 0.9, 0.5)
const XRAY_TINT_SEL := Color(0.95, 0.85, 0.45, 0.6)  # 고른 캐릭터는 금빛
static var xray_enabled := true
var xray_selected := false


func _update_xray() -> void:
	if not xray_enabled or creature.team != "party" or sprite.texture == null:
		if _xray != null:
			_xray.visible = false
		return
	if _xray == null:
		_xray = Sprite3D.new()
		_xray.name = "Xray"
		_xray.centered = true
		_xray.double_sided = true
		_xray.shaded = false
		_xray.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		_xray.texture_filter = V.TEX_FILTER
		_xray.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
		var m := ShaderMaterial.new()
		m.shader = XRAY_SHADER
		m.render_priority = 126  # 빛 판(124·125) 뒤 — 밤에도 같은 밝기로 읽힌다
		_xray.material_override = m
		_xray.layers = preload("res://scenes/battle/pixel_view.gd").MAIN_ONLY_LAYER  # 거울(물 반사) 카메라는 보지 않는다
		sprite.add_child(_xray)
	var mat: ShaderMaterial = _xray.material_override
	if _xray.texture != sprite.texture:
		_xray.texture = sprite.texture
		mat.set_shader_parameter("texture_albedo", sprite.texture)
	_xray.pixel_size = sprite.pixel_size
	_xray.offset = sprite.offset
	_xray.region_enabled = sprite.region_enabled
	_xray.region_rect = sprite.region_rect
	_xray.flip_h = sprite.flip_h
	_xray.visible = not creature.get("dead") and sprite.visible
	mat.set_shader_parameter("foot_v", 1.0 - ((_rig.foot_px() + 1.0) / float(_cut_vp.size.y) if _cutout else 0.0))  # 땅에 닿은 발끝은 가려진 것이 아니다
	mat.set_shader_parameter("tint", XRAY_TINT_SEL if xray_selected else XRAY_TINT)


func _update_cast(size: Vector2, foot_px: float) -> void:
	const K3 := preload("res://scenes/kit/kit3d.gd")
	if K3.cast_strength <= 0.0 or sprite.texture == null:
		return
	if _cast == null:
		_cast = K3.make_cast_shadow(sprite, Vector2(size.x * 0.5, size.y - foot_px), size, _k / V.T, sprite.flip_h)
		add_child(_cast)
	_cast.texture = sprite.texture
	_cast.region_enabled = _sheet  # 컷아웃·인형 판은 발 금에서 나눠 그린다(actor_plane) — 그림자는 통째로
	_cast.region_rect = sprite.region_rect
	_cast.flip_h = sprite.flip_h
	_cast.visible = not creature.get("dead")
	K3.set_cast_transform(_cast, Vector2(size.x * 0.5, size.y - foot_px), size, _k / V.T, sprite.flip_h)


func _apply_color() -> void:
	var k := 1.0 - LightField.dark_of(grid, _cell, grid.light_at(_cell)) if grid.in_bounds(_cell) else 1.0  # 매끄러운 그림 빛(2026-12-12)
	var lt := Color(k, k, k)
	var col := Color(_state_col.r * lt.r, _state_col.g * lt.g, _state_col.b * lt.b, _state_col.a)
	if _flash > FLASH_LEN - FLASH_WHITE:
		col = Color(3.5, 3.5, 3.5, col.a)  # 흰 번쩍(곱하기라 밝은 쪽으로 넘쳐 거의 흰 실루엣)
	elif _flash > 0.04:
		col = Color(col.r * 1.2, col.g * 0.4, col.b * 0.4, col.a)
	Plane3.tint(self, col)


## 죽음 색(검토 P2-11): 쓰러진 뒤 0.6초는 제 색, 다음 0.6초에 해질녘 그늘색(푸른 보라, 반투명)으로 가라앉음.
## 쓰러짐(아직 살릴 수 있음)은 제 색에 가까운 붉은 기 — 둘이 한눈에 갈린다.
const DEAD_WAIT := 0.6
const DEAD_FADE := 0.6
const DEAD_SHADE := Color(0.3, 0.28, 0.42, 0.5)
var _dead_t := -1.0


func _dead_col() -> Color:
	var k := clampf((_dead_t - DEAD_WAIT) / DEAD_FADE, 0.0, 1.0)
	return Color(0.8, 0.7, 0.7, 1.0).lerp(DEAD_SHADE, k * k * (3.0 - 2.0 * k))


## 자유 탐험 도약 호: 출발 자리·지난 시간(-1 = 날지 않음)
const HOP_TIME := 0.42
var _hop_from := Vector3.ZERO
var _hop_to := Vector3.ZERO
var _hop_t := -1.0
## 다음 칸 바뀜이 도약이다(battle_scene이 도약 실행 직전에 켠다 — 밀려남·걷기와 구별)
var hop_next := false


## 자유 탐험 연속 위치 → 세계 발 자리(그려진 바닥 높이). 자유 탐험이 아니면 null.
func _free_target() -> Variant:
	if not free_pos.is_valid() or creature == null:
		return null
	var fp: Variant = free_pos.call(creature)
	if fp == null:
		return null
	var p2: Vector2 = fp
	if p2 == _ft_p2:
		return _ft_t  # 같은 자리: 땅 높이(ground_at)를 프레임마다 다시 재지 않음(2026-12-20 최적화)
	var t := Vector3(p2.x, 0.0, p2.y + 0.18)
	if ground.is_valid():
		t.y = ground.call(Vector2(t.x, t.z))
	else:
		var c := Vector2i(floori(p2.x), floori(p2.y))
		t.y = float(grid.height(c)) if grid.in_bounds(c) else 0.0
	_ft_p2 = p2
	_ft_t = t
	return t


var _ft_p2 := Vector2(INF, INF)
var _ft_t := Vector3.ZERO
var _free_idle := false  # 자유 탐험에서 서 있음(그림 자리·땅 표시를 이미 맞춤 — 프레임마다 다시 안 함)


## 화면(카메라)에 보이는가 — 넉넉한 테두리(그림 키·드리운 그림자가 걸쳐도). 안 보이게 숨긴 캐릭터는 false.
## 인형 창은 보일 때만 다시 그린다(doll_rig.on_screen — 렉 줄이기 3차 2026-12-07).
const SCREEN_MARGIN := 0.35


func _on_screen() -> bool:
	if not is_visible_in_tree():
		return false
	var cam := get_viewport().get_camera_3d() if is_inside_tree() else null
	if cam == null or cam.is_position_behind(global_position):
		return cam == null
	var vs := get_viewport().get_visible_rect().size
	var sp := cam.unproject_position(global_position)
	var m := vs * SCREEN_MARGIN
	return sp.x > -m.x and sp.y > -m.y and sp.x < vs.x + m.x and sp.y < vs.y + m.y * 2.0


func _process(delta: float) -> void:
	if _rig != null and "on_screen" in _rig:
		_rig.on_screen = _on_screen()
	if _dead_t >= 0.0 and _dead_t < DEAD_WAIT + DEAD_FADE and _hold_left <= 0.0:
		_dead_t += delta
		_state_col = _dead_col()
		_apply_color()
	if _hold_left > 0.0:
		_hold_left -= delta
		if _hold_left <= 0.0:
			_hold_left = 0.0
			_sync_skip = 8  # 기다리는 동안 이미 같은 값으로 기록돼 건너뛰던 것(쓰러짐이 늦게 보임, 2026-12-23)
			sync()  # 탄·효과가 닿았다 — 미뤄 둔 쓰러짐·죽음 표시
	var was := position
	var ft: Variant = _free_target()
	if ft != null:
		var tgt: Vector3 = ft
		var mv := Vector2(tgt.x - position.x, tgt.z - position.z)
		var still := mv.length() <= 0.002 and _hop_t < 0.0
		if mv.length() > 0.002:
			_free_move_t = 0.12  # 잠깐 멈칫해도 걷기 동작이 끊기지 않게
			# 방향 8개: 지금 방향에서 30° 넘게 벗어날 때만 바꾼다(부채꼴 경계에서 떨지 않게)
			facing = preload("res://scenes/battle/facing8.gd").from_vec(mv, facing)
		else:
			_free_move_t = maxf(0.0, _free_move_t - delta)
		if _hop_t >= 0.0:
			_hop_t += delta
			var k := clampf(_hop_t / HOP_TIME, 0.0, 1.0)
			var hop_h := 0.3 + 0.1 * Vector2(tgt.x - _hop_from.x, tgt.z - _hop_from.z).length()
			var hp := _hop_from.lerp(tgt, k)
			hp.y += sin(PI * k) * hop_h
			tgt = hp
			if k >= 1.0:
				_hop_t = -1.0
		position = tgt
		if _free_move_t > 0.0:
			_walk_t += delta
		_path.clear()
		_free = true
		var idle := still and _free_move_t <= 0.0
		if not (idle and _free_idle):
			_place_sprite()
			_tilt_ground_marks()
		_free_idle = idle
	elif _free:
		# 자유 탐험이 끝났다(전투 시작): 칸 가운데로 미끄러져 들어간다
		_free = false
		_free_move_t = 0.0
		_cell = grid.cell_of(creature)
		_path = [_foot(_cell)]
	if ft == null and _hop_t >= 0.0:
		_hop_t += delta
		var hk := clampf(_hop_t / HOP_TIME, 0.0, 1.0)
		var hp := _hop_from.lerp(_hop_to, hk)
		hp.y += sin(PI * hk) * (0.3 + 0.1 * Vector2(_hop_to.x - _hop_from.x, _hop_to.z - _hop_from.z).length())
		position = hp
		if hk >= 1.0:
			_hop_t = -1.0
			position = _hop_to
		_place_sprite()
		_tilt_ground_marks()
	elif not _path.is_empty():
		_walk_t += delta
		var target: Vector3 = _path[0]
		var speed: float = 1.0 / STEP_SEC * (1.0 + _path.size() * 0.15)
		position = position.move_toward(target, speed * delta)
		if ground.is_valid():
			# 비탈을 따라 걷는다(칸 사이 직선이 아니라 그려진 바닥 위)
			var gy: float = ground.call(Vector2(position.x, position.z))
			if absf(target.y - gy) < 1.5:
				position.y = gy
		if position.distance_to(target) < 0.01:
			_pop_step()
		_place_sprite()
		_tilt_ground_marks()
	if _cutout and Plane3.stance(_rig) != _stance:
		_place_sprite()  # 쓰러지다 땅에 닿음·일어남·공격 — 판 앞뒤가 바뀐다
	preload("res://scenes/battle/doll_trail.gd").show(self)
	if is_moving() and _hop_t < 0.0:
		Motion.gait(self, Vector2(position.x - was.x, position.z - was.z).length(), delta)  # 간 거리에 발을 맞춘다
	if _flash > 0.0:
		_flash -= delta
		_apply_color()
	hud.queue_redraw()


func _pop_step() -> void:
	_path.pop_front()
	if _path.is_empty():
		_apply_color()


## 발밑 그림자·선택 고리를 그려진 바닥 기울기에 맞춘다(자연 지형 비탈에서 묻히지 않게)
func _tilt_ground_marks() -> void:
	if not ground.is_valid():
		return
	var p := Vector2(position.x, position.z)
	var e := 0.2
	var dx: float = (float(ground.call(p + Vector2(e, 0))) - float(ground.call(p - Vector2(e, 0)))) / (2.0 * e)
	var dz: float = (float(ground.call(p + Vector2(0, e))) - float(ground.call(p - Vector2(0, e)))) / (2.0 * e)
	var n := Vector3(-dx, 1.0, -dz).normalized()
	if n.y < 0.6:
		n = Vector3(n.x, 0.6, n.z).normalized()
	_ground_n = n
	var tilt := Basis(Quaternion(Vector3.UP, n))
	_shadow.basis = tilt * Basis(Vector3.RIGHT, -PI / 2.0) * Basis.from_scale(Vector3(1, SHADOW_Z, 1))
	_ring.basis = tilt
	_shadow.position.y = 0.006 + 0.02 * (1.0 - n.y) * 4.0
	_ring.position.y = 0.01 + 0.02 * (1.0 - n.y) * 4.0


func is_moving() -> bool:
	return not _path.is_empty() or _free_move_t > 0.0


## 아직 걸어야 할 칸 수(WASD 걸음 간격 맞추기)
func steps_left() -> int:
	return _path.size()


## 가림 판정용: 발 위치와 크기 배율(셰이더가 이 둘레를 비춘다)
func occlusion_info() -> Array:
	return [global_position + Vector3(0, float(int(creature.altitude)), 0), maxf(1.0, sprite_px_height() / BODY_PX) * grid.size_of(creature)]
