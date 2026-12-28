extends Node3D
## 간이 3D 인형 캐릭터(룰북 1단계 '스프라이트 방향', 표현 계층 — 2026-11-28): 컷아웃 평면 그림 대신
## 단순 도형(머리 공·몸통·팔다리 막대·손발)에 관절을 넣은 인형을 캐릭터 전용 창(SubViewport, 자기 세계)에서
## 위에서 비스듬히 내려다보는 직교 카메라(PITCH)로 그림 1도트 = 창 1화소로 찍는다 → 세운 판에 입힘(actor_view).
## 정수리·어깨 윗면이 보이고 다리가 짧아 보이는 위에서 본 느낌이 저절로, 방향은 인형을 돌려(4방향, 8방향도 그림 추가 없이).
## 음영은 doll.gdshader(왼쪽 위·살짝 앞 빛 3단, 밝은 쪽 따뜻하게·그늘 차갑게), 겹친 부위 안쪽 선은 doll_line.gdshader, 1도트 틈 메우기는 doll_fill.gdshader, 몸 윤곽은 화면 외곽선(pixel_outline).
## 몸 치수·동작 세기는 체형 틀 doll(data/rules/body_templates.json, 단위 = 보통 크기 화면 도트).
## 장비는 착용 아이템 모양(Cutout.look ← data/rules/cutout_looks.json)대로 관절에 붙인다: 갑옷 cover 부위 껍데기·무늬, 투구·머리띠,
## 망토, 장갑·건틀릿·팔찌, 장화, 무기(오른손 — 활은 왼손)·방패(왼팔). 안 입은 곳은 맨몸.
## 컷아웃 뼈대(cutout_rig.gd)와 같은 창구: apply_look·set_facing·play·anim·dot·canvas_px·height_px·foot_px.

const Aloft := preload("res://scenes/battle/aloft.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const SHADER := preload("res://scenes/battle/doll.gdshader")
const SHADER_CLASSIC := preload("res://scenes/battle/doll_classic.gdshader")  # 2026-12-23 전의 4단 음영 — classic_tone(--doll_tone=classic)으로 되돌려 견줌
const CONTACT_SHADER := preload("res://scenes/battle/doll_contact.gdshader")
const Head := preload("res://scenes/battle/doll_head.gd")
const Face := preload("res://scenes/battle/doll_face.gd")
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
const Monster := preload("res://scenes/battle/monster_body.gd")  # 종족별 몸·머리·자세(데이터 art.doll.anatomy)
## 고개를 살짝 든다(도) — 위에서 내려다보는 카메라에 얼굴이 옷깃에 묻히지 않게(2026-12-23)
const HEAD_UP := 13.0
static var classic_tone := "--doll_tone=classic" in OS.get_cmdline_user_args()
const FILL_SHADER := preload("res://scenes/battle/doll_fill.gdshader")
## 인형 카메라가 내려다보는 각(도). 맵 카메라(51.3°)보다 조금 눕혀 얼굴·몸이 읽히게.
const PITCH := 40.0
## 보통 크기 캐릭터의 dot(actor_view CUT_K / PIXEL_DOT_PX) — 체형 치수가 이 크기 기준 도트
const BASE_DOT := 0.28
## 창 크기(보통 크기 도트)와 발 자리(창 아래에서 위로)
const CANVAS := Vector2(128, 130)  # 동작 중 무기·팔다리가 잘리지 않게(2026-12-12: 등급 크기 배율 ×1.45 전설 무기·45° 돌린 날 — 옛 104×104)
const FOOT := 40.0
## 켜기: 도트 캐릭터일 때 컷아웃 대신 인형(battle_scene — --doll=0이면 옛 컷아웃)
static var enabled := true

var dot := BASE_DOT
var look: Dictionary = {}
var tpl: Dictionary = {}
var anim := "idle"
var anim_t := 0.0
var facing := 0
var dims: Dictionary = {}
var root: Node3D  # 돌리는 몸(방향)
var j := {}  # 관절 이름 → Node3D
var cam: Camera3D
var _mats := {}
var cloth: Array = []  # 다리를 따르는 자락 재질(doll_cloth.gd)
var face: Array = []  # 얼굴 도트(doll_face.gd)
var merged := false  # 부품을 그물 하나로 묶어 그림(맵 위 캐릭터 — doll_batch.gd). apply_look 전에 켠다
var batch: RefCounted
var _rest := {}  # 관절 이름 → 쉬는 각(라디안 Vector3 — 짐승 인형 동작·날개)


func _k() -> float:
	return dot / BASE_DOT


func _d(key: String, def: float) -> float:
	return float(dims.get(key, def))


## 모습을 입힌다(같은 key면 다시 만들지 않는다)
func apply_look(lk: Dictionary) -> void:
	if not look.is_empty() and str(look.get("key", "")) == str(lk.get("key", "")):
		return
	look = lk
	tpl = Cutout.template(str(lk.get("template", "medium")))
	dims = (tpl.get("doll", {}) as Dictionary).duplicate()
	var mul: Dictionary = lk.get("body_mul", {})  # 외형 체형(성별 — appearance.json body_types doll_mul)
	for key: String in mul:
		if dims.has(key):
			dims[key] = float(dims[key]) * float(mul[key])
	_build()


## 방향: facing 0 아래(카메라 쪽)·1 왼·2 오른·3 위·4 왼아래·5 오른아래·6 왼위·7 오른위(facing8.gd) → 인형을 돌린다(반전 없음)
func set_facing(f: int) -> void:
	if f != facing and smooth and root != null:  # 한 번에 튀지 않고 돌아선다(_process가 줄임)
		_turn = wrapf(_turn + deg_to_rad(Facing8.yaw(facing) - Facing8.yaw(f)), -PI, PI)
	facing = f
	if root != null:
		root.rotation.y = _yaw(anim, anim_t)


const Facing8 := preload("res://scenes/battle/facing8.gd")
const _Weapon := preload("res://scenes/battle/doll_weapon.gd")
const _Bow := preload("res://scenes/battle/doll_bow.gd")
const _Trail := preload("res://scenes/battle/doll_trail.gd")
var trail_pts: Array = []  # 날 끝이 지나간 자리(doll_trail.gd)
var trail_quads: Array = []
const _Batch := preload("res://scenes/battle/doll_batch.gd")
const _Dots := preload("res://scenes/battle/doll_dots.gd")


## 몸 방향(라디안): 바라보는 쪽. 쓰러질 때만 화면 가로로 눕게(앞·뒷모습에서 뒤로 넘어지면 세로로 짧게 눌려 보인다) 넘어지며 돌고, 일어나며 되돈다.
## 동작 전환(2026-12-23): 앞 동작의 관절 각에서 새 동작으로 BLEND_SEC 동안 섞고, 방향은 TURN_RATE로 22.5°씩 돌아선다.
## 맵 위 캐릭터(actor_view)만 켠다 — 초상·인형 창·검사는 그 자세 그대로다.
var smooth := false
const BLEND_SEC := 0.12
const TURN_RATE := 16.0  # 라디안/초
const GAITS := ["idle", "walk", "run", "sneak", "sneak_idle"]  # 두손 무기를 세워 드는 동작
const CALM := ["idle", "walk", "run", "sneak", "sneak_idle", "stop", "weary", "stunned", "frightened"]  # 한손 무기를 늘어뜨리는 동작
var force := 1.0  # 공격에 실린 힘(치명타 1.5 — 몬스터 몸짓이 커진다: monster_body.heft·beast_moves)
var rate := 1.0  # 걷기·달리기 재생 속도(보폭 맞춤 — actor_motion.gait)
var rest_anim := "idle"  # 한 번 동작이 끝나면 돌아갈 자세(상태 — 넘어짐·기절·공포…)
var frozen := false  # 굳음(마비·석화·얼음): 자세를 멈춘다
var fall_side := 0  # 쓰러지는 쪽(1 오른쪽을 보고 · -1 왼쪽 · 0 바라보던 쪽대로)
var _turn := 0.0
var _from := {}  # 섞기 앞 자세: 관절 → 회전
var _from_hips := Vector3.ZERO
var _blend_t := BLEND_SEC


func turn_off() -> float:
	return snappedf(_turn, PI / 8.0)


func _blend_u() -> float:
	return 1.0 if _from.is_empty() else clampf(floorf(_blend_t * 24.0 + 1.0) / 24.0 / BLEND_SEC, 0.0, 1.0)


func _snap_pose() -> void:
	_from.clear()
	_blend_t = 0.0
	for id: String in j:
		_from[id] = (j[id] as Node3D).basis.get_rotation_quaternion()
	if j.has("hips"):
		_from_hips = j["hips"].position


## 새 자세를 다 정한 뒤 앞 자세와 섞는다
func _apply_blend() -> void:
	var u := _blend_u()
	if u >= 1.0:
		return
	u = u * u * (3.0 - 2.0 * u)
	for id: String in _from:
		if j.has(id):
			var n: Node3D = j[id]
			var sc := n.scale
			n.basis = Basis((_from[id] as Quaternion).slerp(n.basis.get_rotation_quaternion(), u)).scaled_local(sc)
	if j.has("hips"):
		j["hips"].position = _from_hips.lerp(j["hips"].position, u)


func _yaw(name: String, t: float) -> float:
	var base := deg_to_rad(Facing8.yaw(facing)) + turn_off()
	var target := deg_to_rad(Facing8.fall_yaw(facing) if fall_side == 0 else 90.0 * fall_side)
	base += _Bow.aim_turn(self, name, t, base)  # 활 쏘기: 앞·뒤로 쏠 때 몸을 3/4으로 틂(당기는 팔이 몸에 묻히지 않게)
	if name == "prone" or name.begins_with("down"):
		return lerp_angle(base, target, clampf(t / 0.3, 0.0, 1.0))
	if name == "rise":  # 누운 방향에서 일어나며 바라보던 쪽으로
		return lerp_angle(target, base, clampf(t / 0.42, 0.0, 1.0))
	var sp: Array = anims().get(name, {}).get("keys", {}).get("spin", [])
	if not sp.is_empty():  # 몸 돌기(휩쓸기 — 키 spin [초, [도, 0, 0]], fps 박자로 끊음)
		var a: Dictionary = anims()[name]
		var tt := minf(t, float(a.get("length", 1.0)))
		if float(a.get("fps", 0.0)) > 0.0:
			tt = floorf(tt * float(a["fps"]) + 0.0001) / float(a["fps"])
		return base + deg_to_rad(_sample3(sp, tt, false).x)
	return base


## 동작: idle · walk(반복) / attack_slash · attack_thrust · attack_blunt · attack_ranged · cast · cast_point · hit · dodge · jump · shove · rise
## (한 번 — 끝나면 idle) / down(쓰러져 누운 채 — hold). attack_melee는 attack_slash와 같은 옛 이름.
func play(name: String) -> void:
	if name == "attack_melee":
		name = "attack_slash"
	if name == anim and bool(anims().get(name, {}).get("loop", true) or anims().get(name, {}).get("hold", false)):
		return
	if smooth and root != null and on_screen:
		_snap_pose()
	anim = name
	anim_t = 0.0
	rate = 1.0


func canvas_px() -> Vector2i:
	var k := _k()
	return Vector2i(int(ceil(CANVAS.x * k * 0.5)) * 2, int(ceil(CANVAS.y * k)))


## 발 자리(창 아래에서 위로, 창 화소)
func foot_px() -> float:
	return roundf(FOOT * _k())


## 발에서 머리 꼭대기까지 — 컷아웃과 같은 단위(그림 px = 창 화소 / dot)
func height_px() -> float:
	var c := deg_to_rad(PITCH)
	var top := (_d("leg", 20) + _d("torso", 15) + _d("neck", 2) + _d("head_r", 8) * 2.0) * cos(c) + _d("head_r", 8) * sin(c) * 0.3
	return top * _k() / dot


func _process(delta: float) -> void:
	if root == null:
		return
	if frozen:
		return
	anim_t += delta * rate
	_turn = move_toward(_turn, 0.0, delta * TURN_RATE)
	if not _from.is_empty():
		_blend_t += delta
		if _blend_t >= BLEND_SEC:
			_from.clear()
	var a: Dictionary = anims().get(anim, {})
	if not bool(a.get("loop", true)) and not bool(a.get("hold", false)) and anim_t > float(a.get("length", 1.0)):
		play(rest_anim if has_anim(rest_anim) else "idle")
	pose(anim, anim_t)


# ---------- 만들기 ----------

func _build() -> void:
	for ch in get_children():
		ch.queue_free()
	j.clear()
	cloth.clear()
	_pose_sig = ""
	var k := _k()
	# 카메라: 남쪽 위 PITCH°에서 내려다보는 직교, 창 1화소 = 세계 1단위. 발(원점)이 창 아래 foot_px 자리에 오게.
	# 몸은 배율 k(크기 — 작은 생물·큰 생물)를 받은 노드 아래, 카메라는 배율 밖.
	var vp := canvas_px()
	var p := deg_to_rad(PITCH)
	cam = Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.keep_aspect = Camera3D.KEEP_HEIGHT
	cam.size = float(vp.y)
	cam.near = 1.0
	var away := maxf(150.0, 95.0 * k)  # 아주 큰 몸(용)이 카메라 앞에서 잘리지 않게
	cam.far = away + 250.0
	var up := Vector3(0, cos(p), -sin(p))
	var back := Vector3(0, sin(p), cos(p))
	cam.transform = Transform3D(Basis(Vector3.RIGHT, -p), up * (float(vp.y) * 0.5 - foot_px()) + back * away)
	add_child(cam)
	var q := QuadMesh.new()
	q.size = Vector2(2, 2)
	# 닿은 그늘 판(머리 → 가슴, 팔 → 옆구리 — doll_contact.gdshader)
	if not classic_tone:
		var mi := MeshInstance3D.new()
		mi.mesh = q
		var lm := ShaderMaterial.new()
		lm.shader = CONTACT_SHADER
		lm.set_shader_parameter("depth_range", cam.far - cam.near)
		lm.set_shader_parameter("px", maxi(1, roundi(k * 0.8)))
		lm.render_priority = 100
		mi.material_override = lm
		mi.extra_cull_margin = 16384.0
		mi.position = Vector3(0, 0, -2)
		cam.add_child(mi)
	# 구멍 메우기 판(팔·몸 사이 1도트 틈 — doll_fill.gdshader, 닿은 그늘 다음)
	var fi := MeshInstance3D.new()
	fi.mesh = q
	var fm := ShaderMaterial.new()
	fm.shader = FILL_SHADER
	fm.render_priority = 101
	fi.material_override = fm
	fi.extra_cull_margin = 16384.0
	fi.position = Vector3(0, 0, -2.1)
	cam.add_child(fi)
	cam.current = true
	root = Node3D.new()
	root.scale = Vector3.ONE * k
	add_child(root)
	_build_body()
	batch = _Batch.make(self) if merged and not classic_tone else null
	set_facing(facing)
	pose(anim, anim_t)


## 재질 종류(doll.gdshader kind — 색 계단·얼룩 결이 다르다)
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }
const MAT_KIND := {"mat_cloth": K.CLOTH, "mat_leather": K.LEATHER, "mat_hide": K.LEATHER, "mat_wood": K.WOOD,
	"mat_chain": K.METAL, "mat_scale": K.METAL, "mat_plate": K.METAL, "mat_steel": K.METAL, "mat_gold": K.METAL}


func _kind_of(look_entry: Dictionary, def: int) -> int:
	return int(MAT_KIND.get(str(look_entry.get("material", "")), def))


## finish·c2 = 날 마감(gear_kit.ribbon — doll.gdshader)
func _mat(c: Color, pattern: int = 0, kind: int = K.SKIN, finish: int = 0, c2 := Color.WHITE) -> ShaderMaterial:
	var key := "%s:%d:%d:%d:%s" % [c.to_html(), pattern, kind, finish, c2.to_html()]
	if not _mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = SHADER_CLASSIC if classic_tone else SHADER
		m.set_shader_parameter("col", c)
		m.set_shader_parameter("pattern", pattern)
		m.set_shader_parameter("kind", kind)
		if finish > 0 and not classic_tone:
			m.set_shader_parameter("finish", finish)
			m.set_shader_parameter("col2", c2)
		_mats[key] = m
	return _mats[key]


func _joint(name: String, parent: Node3D, pos: Vector3) -> Node3D:
	var n := Node3D.new()
	n.name = name
	n.position = pos
	parent.add_child(n)
	j[name] = n
	return n


func _mesh(parent: Node3D, mesh: Mesh, m: Material, pos: Vector3, rot := Vector3.ZERO, scl := Vector3.ONE) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.material_override = m
	mi.position = pos
	mi.rotation_degrees = rot
	mi.scale = scl
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(mi)
	return mi


## 막대(관절에서 아래로 len): 둥근 캡슐
func _limb(parent: Node3D, r: float, len: float, m: Material, r2: float = -1.0) -> void:
	var cm := CapsuleMesh.new()
	cm.radius = r if r2 < 0.0 else maxf(r, r2)
	cm.height = len + cm.radius * 2.0
	cm.radial_segments = 10
	cm.rings = 3
	_mesh(parent, cm, m, Vector3(0, -len * 0.5, 0))


func _ball(parent: Node3D, r: float, m: Material, pos: Vector3, scl := Vector3.ONE) -> MeshInstance3D:
	var sm := SphereMesh.new()
	sm.radius = r
	sm.height = r * 2.0
	sm.radial_segments = 14
	sm.rings = 7
	return _mesh(parent, sm, m, pos, Vector3.ZERO, scl)


func _box(parent: Node3D, size: Vector3, m: Material, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var bm := BoxMesh.new()
	bm.size = size
	return _mesh(parent, bm, m, pos, rot)


func _cone(parent: Node3D, r: float, h: float, m: Material, pos: Vector3, rot := Vector3.ZERO) -> MeshInstance3D:
	var cm := CylinderMesh.new()
	cm.top_radius = 0.0
	cm.bottom_radius = r
	cm.height = h
	cm.radial_segments = 8
	cm.rings = 1
	return _mesh(parent, cm, m, pos, rot)


## 인형 몸: 피부색 몸 + 종족 부위(머리카락·귀·뿔·수염·엄니·주둥이·꼬리). 그 위에 착용 아이템만 관절에 붙인다(_build_gear —
## 아이템을 안 입은 곳은 맨몸 그대로).
func _build_body() -> void:
	var lk := look
	var skin := Color(str(lk.get("skin", "#c99a7a")))
	var hair := Color(str(lk.get("hair", "#4a3222")))
	var sk := int({"metal": K.METAL, "stone": K.CLOTH, "leather": K.LEATHER, "fur": K.HAIR}.get(str(lk.get("skin_kind", "")), K.SKIN))  # 골렘 쇠·돌, 털 짐승
	var m_skin := _mat(skin, 0, sk)
	var m_skin2 := _mat(skin.darkened(0.06), 0, sk)  # 몸통·골반은 팔다리보다 살짝 짙게(겹친 부위가 읽히게)
	var m_hair := _mat(hair, 0, K.HAIR)
	var m_dark := _mat(Color(0.1, 0.08, 0.08), 4)
	var leg := _d("leg", 24)
	var thigh := leg * 0.52
	var shin := leg - thigh - 1.0
	var torso := _d("torso", 17)
	var sh := _d("shoulder", 7.5)
	var waist := _d("waist", 5.5)
	var depth := _d("depth", 4.2)
	var hr := _d("head_r", 6)
	var lr := _d("leg_r", 2.6)
	var ar := _d("arm_r", 2.1)
	var arm := _d("arm", 17)
	# 엉덩이(골반) → 몸통 → 목 → 머리
	var hips := _joint("hips", root, Vector3(0, leg, 0))
	var hip_k := float(lk.get("body_mul", {}).get("hip", 1.0))  # 골반 너비(체형)
	_ball(hips, waist, m_skin2, Vector3(0, -0.5, 0), Vector3(hip_k, 0.7, depth / waist))
	var chest := _joint("chest", hips, Vector3.ZERO)
	var tm := CylinderMesh.new()  # 몸통: 위가 넓은 납작 원기둥(어깨 → 허리)
	tm.top_radius = sh
	tm.bottom_radius = waist
	tm.height = torso
	tm.radial_segments = 14
	tm.rings = 2
	if not Monster.hollow(self):
		_mesh(chest, tm, m_skin2, Vector3(0, torso * 0.5, 0), Vector3.ZERO, Vector3(1, 1, depth / sh))
		_ball(chest, sh, m_skin2, Vector3(0, torso - 0.6, 0), Vector3(1, 0.42, depth / sh))  # 어깨 윗면(위에서 보이는 둥근 어깨)
	if "ribs" in lk.get("extras", []) and not Monster.hollow(self):
		# 갈비뼈(해골): 가슴 앞에 짙은 가로 줄 셋 — 줄 사이 뼈 색이 갈비처럼 읽힌다
		var m_gap := _mat(skin.darkened(0.55), 4)
		for i in 3:
			var fy := torso * (0.5 + 0.15 * float(i))
			var r := lerpf(waist, sh, fy / torso)
			_box(chest, Vector3(r * 1.5, 0.8, 0.8), m_gap, Vector3(0, fy, r * depth / sh - 0.1))
	var neck := _joint("neck", chest, Vector3(0, torso, 0))
	_ball(neck, ar * 0.95, m_skin, Vector3(0, 0.8, 0))
	var head := _joint("head", neck, Vector3(0, _d("neck", 2), 0))
	head.set_meta("rest", Vector3(-deg_to_rad(HEAD_UP), 0, 0))
	var skull := str(Monster.anatomy(self).get("skull", ""))
	if skull != "":
		Monster.Head.build(self, head, hr, skull, skin, hair, sk)
	else:
		Head.build(self, head, hr, hair, m_skin, m_hair, m_dark)
	# 팔: 어깨 → 팔꿈치 → 손 (오른손 = 캐릭터 오른쪽 = -x, 앞 = +z)
	for side: String in ["r", "l"]:
		var sx := -1.0 if side == "r" else 1.0
		var shoulder := _joint("shoulder_" + side, chest, Vector3(sx * (sh - ar * 0.4), torso - ar * 0.9, 0))
		_limb(shoulder, ar, arm * 0.5, m_skin)
		var elbow := _joint("elbow_" + side, shoulder, Vector3(0, -arm * 0.5, 0))
		_limb(elbow, ar * 0.88, arm * 0.45, m_skin)
		var hand := _joint("hand_" + side, elbow, Vector3(0, -arm * 0.48, 0))
		# 손: 손바닥 + 굽은 손가락 + 엄지(몸 안쪽)
		_box(hand, Vector3(ar * 1.45, ar * 1.35, ar * 1.25), m_skin, Vector3(0, -0.4, 0.2))
		_box(hand, Vector3(ar * 1.3, ar * 0.9, ar * 1.1), m_skin2, Vector3(0, -0.4 - ar * 1.0, 0.5), Vector3(-24, 0, 0))
		_box(hand, Vector3(ar * 0.5, ar * 0.9, ar * 0.55), m_skin, Vector3(-sx * ar * 0.85, -0.3, 0.6), Vector3(0, 0, -sx * 18.0))
		Monster.hands(self, hand, sx, ar, m_skin)
		# 다리: 엉덩이 → 무릎 → 발
		var hip := _joint("hip_" + side, hips, Vector3(sx * waist * 0.5, -0.5, 0))
		_limb(hip, lr, thigh, m_skin)
		var knee := _joint("knee_" + side, hip, Vector3(0, -thigh, 0))
		_limb(knee, lr * 0.85, shin, m_skin)
		var foot := _joint("foot_" + side, knee, Vector3(0, -shin, 0))
		if Monster.own_feet(self):
			Monster.feet(self, foot, sx, lr, m_skin, skin)
		else:
			foot_shape(foot, sx, lr, 0.0, m_skin, null)
	if "tail" in lk.get("extras", []):
		var tail := _joint("tail", hips, Vector3(0, 0, -depth * 0.8))
		tail.rotation_degrees = Vector3(55, 0, 0)
		if Monster.anatomy(self).has("tail"):
			Monster.tail(self, tail, m_skin2)
		else:
			_limb(tail, 1.0 * float(lk.get("tail_k", 1.0)), 11.0 * float(lk.get("tail_k", 1.0)), _mat(skin.darkened(0.15)))
	if "wings" in lk.get("extras", []):  # 악마 날개(등)
		_build_wings(j["chest"], Vector3(0, torso * 0.8, -depth * 0.7), float(lk.get("wing_span", 22.0)), Color(str(lk.get("wing_color", skin.darkened(0.25).to_html()))), sh * 0.6)
	_build_gear()
	Monster.build(self)


## 박쥐 날개 둘(사람 인형 악마도 씀): 관절 wing_r·wing_l — 뼈(앞 가장자리) + 뒤로 늘어진 막(두 장, 끝이 좁게)
func _build_wings(parent: Node3D, at: Vector3, span: float, col: Color, base_r: float) -> void:
	var m_bone := _mat(col.darkened(0.25), 0, K.LEATHER)
	var m_web := _mat(col, 0, K.LEATHER)
	for sx: float in [-1.0, 1.0]:
		var nm := "wing_" + ("r" if sx < 0 else "l")
		var w := Node3D.new()
		w.name = nm
		w.position = at + Vector3(sx * base_r * 0.4, 0, 0)
		parent.add_child(w)
		j[nm] = w
		var rest := Vector3(0, deg_to_rad(sx * 52.0), deg_to_rad(sx * 32.0))  # 뒤로 접어 올림 — 옆모습에서도 날개 면이 보이게
		_rest[nm] = rest
		w.set_meta("rest", rest)
		w.rotation = rest
		Monster.wing(self, w, sx, span, col)  # 손가락뼈 사이로 파인 막(2026-12-24 — 옛 판자 두 장 대신)


func _capsule(r: float, len: float) -> CapsuleMesh:
	var cm := CapsuleMesh.new()
	cm.radius = r
	cm.height = len + r * 2.0
	cm.radial_segments = 8
	cm.rings = 2
	return cm



# ---------- 장비(착용 아이템) ----------
# 갑옷·머리·망토·손·발은 doll_gear.gd, 무기는 doll_weapon.gd(모형 부품은 gear_*.gd)

const Gear := preload("res://scenes/battle/doll_gear.gd")


func _head_shape() -> String:
	var hl: Dictionary = look.get("head_look", {})
	if not hl.is_empty():
		return str(hl.get("shape", ""))
	return "helmet" if look.get("helmet", false) else ""


## 머리카락을 덮는 머리 장비(투구·통투구·두건)
func _head_covers() -> bool:
	return _head_shape() in Gear.COVERS_HAIR


## 껍데기 막대(관절에서 아래로 len): 몸 부위보다 조금 굵은 캡슐
func _shell(joint: String, r: float, len: float, m: Material, from := 0.0) -> void:
	if not j.has(joint):
		return
	var cm := CapsuleMesh.new()
	cm.radius = r
	cm.height = len + r * 2.0
	cm.radial_segments = 10
	cm.rings = 3
	_mesh(j[joint], cm, m, Vector3(0, -from - len * 0.5, 0))


## 발·신 모양: 뒤꿈치 + 앞으로 좁아지는 발등 + (신이면) 짙은 밑창. 발끝은 바깥으로 조금 벌어진다. grow = 두께
func foot_shape(foot: Node3D, sx: float, lr: float, grow: float, m: Material, sole: Material) -> void:
	var g := Node3D.new()
	g.rotation_degrees.y = sx * 14.0
	foot.add_child(g)
	var w := lr * 0.72 + grow
	_ball(g, w, m, Vector3(0, -lr * 0.3, lr * 0.05), Vector3(0.95, 0.85, 1.0))
	_ball(g, w, m, Vector3(0, -lr * 0.48, lr * 0.95), Vector3(0.95, 0.62, 1.45))
	if sole != null:
		_box(g, Vector3(w * 1.7, 0.8, w * 3.1), sole, Vector3(0, -lr * 0.85, lr * 0.55))


func _build_gear() -> void:
	Gear.build(self)


# ---------- 동작 ----------

## 동작 키(체형 틀 doll_anims — 없으면 보통 체형 것). 관절 → [[초, [x, y, z 회전 도]]], hips_pos = 엉덩이 자리 이동.
func anims() -> Dictionary:
	var a: Dictionary = tpl.get("doll_anims", {})
	return a if not a.is_empty() else Cutout.template("medium").get("doll_anims", {})


func has_anim(name: String) -> bool:
	return anims().has("attack_slash" if name == "attack_melee" else name)


## 관절 자세를 정한다: 키 사이를 부드럽게 잇되 fps 박자로 끊어(도트 장면처럼 또박또박), interp step이면 다음 키까지 그대로.
## 자세가 지난번과 같으면 관절을 건드리지 않고, 다르면 인형 창을 한 번 다시 그리게 한다(렉 줄이기 2026-11-29 —
## 동작은 fps 박자·step으로 끊기니 창을 매 프레임 그릴 필요가 없다).
var _pose_sig := ""
var aloft := false  # 떠 있다(actor_view — 날갯짓, aloft.gd)


func _pose_key(name: String, t: float) -> String:
	var two: bool = j.has("weapon_r") and j["weapon_r"].has_meta("grip2") and not _pole_carry(name)
	var nm := name + "_2h" if two and anims().has(name + "_2h") else name
	if not anims().has(nm):
		nm = name if anims().has(name) else "idle"
	var a: Dictionary = anims().get(nm, {})
	var length := float(a.get("length", 1.0))
	var tt := fmod(t, length) if bool(a.get("loop", true)) else minf(t, length)
	var fps := float(a.get("fps", 0.0))
	var q := ""
	if fps > 0.0 and tt < length:
		q = str(int(floorf(tt * fps + 0.0001)))
	elif str(a.get("interp", "")) == "step":
		var n := 0
		for id: String in a.get("keys", {}):
			for kf: Array in a["keys"][id]:
				if float(kf[0]) <= tt:
					n += 1
		q = "s%d" % n
	else:
		# fps 없는 동작(2026-12-20 최적화): 프레임마다 자세가 달라 화면 안 인형 창을 매 프레임 다시 그렸다(인형마다 그리기 40~70번) —
		# 15박자로 끊는다(도트 그림이라 그 사이 움직임은 1도트 안). 서 있기는 interp step이라 위에서 끝난다
		# 0.15: 넷째 박자 경계(0.267초)를 타격 순간(Vfx.SWING_HIT 0.26초) 바로 앞으로 당겨 맞는 그 프레임에 무기가 닿아 있다
		q = "f%d" % int(floorf(tt * 15.0 + 0.15))
	return "%s|%s|%s|%.4f|%d|%.2f|%d" % [nm, q, str(t >= length), _yaw(name, t), facing, _blend_u(), Aloft.beat(t) if aloft else -1]


## 화면 밖·안 보이는 캐릭터는 자세를 바꾸지 않고 창도 다시 그리지 않는다(렉 줄이기 3차 — actor_view가 매 프레임 정함).
## 화면에 다시 들어오면 그때 자세로 한 번 그린다(_pose_sig를 그대로 두었으니).
var on_screen := true


func pose(name: String, t: float) -> void:
	if not on_screen:
		return
	var sig := _pose_key(name, t)
	if sig == _pose_sig:
		return
	_pose_sig = sig
	var vp := get_viewport()
	if vp is SubViewport and (vp as SubViewport).render_target_update_mode != SubViewport.UPDATE_ALWAYS:
		(vp as SubViewport).render_target_update_mode = SubViewport.UPDATE_ONCE
	for n: Node3D in j.values():
		if n.has_meta("rest"):
			n.rotation = n.get_meta("rest")  # 무기 쥔 각(키가 있으면 아래에서 덮어씀)
		elif n.name != "tail":
			n.rotation = Vector3.ZERO
	j["hips"].position = Vector3(0, _d("leg", 24), 0)
	_Dots.reset(self)  # <관절>_dot 키로 옮긴 관절을 제자리로
	root.rotation.y = _yaw(name, t)
	var two: bool = j.has("weapon_r") and j["weapon_r"].has_meta("grip2")
	var carry := _pole_carry(name)
	var a: Dictionary = anims().get(name + "_2h", {}) if two and not carry else {}  # 두손 무기면 _2h 변형(서 있기·걷기)
	if a.is_empty():
		a = anims().get(name, anims().get("idle", {}))
	var length := float(a.get("length", 1.0))
	var tt := fmod(t, length) if bool(a.get("loop", true)) else minf(t, length)
	var fps := float(a.get("fps", 0.0))
	if fps > 0.0 and tt < length:  # 끝 장면은 끝 자세 그대로
		tt = floorf(tt * fps + 0.0001) / fps
	var step := str(a.get("interp", "")) == "step"
	var keys: Dictionary = a.get("keys", {})
	for id: String in keys:
		var v := _sample3(keys[id], tt, step)
		if id == "hips_pos":
			j["hips"].position += v * (_d("leg", 24) / 24.0)  # 다리 길이에 맞춘 낮춤(작은 체형이 땅에 묻히지 않게)
		elif id.ends_with("_dot"):
			continue  # 각도를 다 정한 뒤 맨 끝에(아래)
		elif id == "spin":
			continue
		elif j.has(id):
			j[id].rotation = Vector3(deg_to_rad(v.x), deg_to_rad(v.y), deg_to_rad(v.z))
			if id == "head":
				j[id].rotation.x -= deg_to_rad(HEAD_UP)
	if carry:  # 장대: 오른손으로 몸 옆에 곧게 짚고(지팡이처럼), 왼팔은 보통 서 있기·걷기 그대로
		j["shoulder_r"].rotation = Vector3(deg_to_rad(-8.0), 0, deg_to_rad(-10.0))
		j["elbow_r"].rotation = Vector3(deg_to_rad(-40.0), 0, 0)
		_hold_2h(POLE_CARRY_TILT)
	elif two and name in GAITS:
		_hold_2h(IDLE_2H_TILT)
	elif name in CALM:  # 한손 근접 무기: 날을 아래·앞으로 늘어뜨림(옆모습에서 수평으로 뻗지 않게 — doll_weapon.hang)
		_Weapon.hang(self, "r")
		_Weapon.hang(self, "l")
	# 두손 무기: 왼손이 무기 자루(grip2)를 쥐게 왼팔을 맞춘다(서 있기·걷기·근접 공격)
	if two and not carry and (name in GAITS or name.begins_with("attack_") or name.begins_with("wa_")) and not name in ["attack_ranged", "attack_crossbow", "attack_sling"]:
		_ik_arm("l", _rel(j["weapon_r"]) * Vector3(j["weapon_r"].get_meta("grip2")))
	_posture(name)
	Monster.stance(self, name)
	Monster.heft(self, name, tt, length)
	if not _Bow.draw(self, keys, tt, step):  # 활 시위 당기기(동작 키 draw — 오른손 IK·시위 꺾임·화살)
		_Weapon.bow_face(self, name)  # 그 밖엔 휜 면이 화면 쪽으로(앞·뒷모습에서 선 하나로 보이지 않게)
	for id: String in keys:  # 부위 옮기기(서 있기 숨쉬기): 화면 정수 도트만 — 부위 안 도트가 바뀌지 않는다(doll_dots.gd)
		if id.ends_with("_dot"):
			var px := _sample3(keys[id], tt, true)
			_Dots.shift(self, id.trim_suffix("_dot"), Vector2(px.x, px.y))
	if aloft:
		Aloft.pose(self, name, t)
	_apply_blend()
	_Trail.apply(self, name, t)
	Cloth.apply(self, name, tt, length)
	Face.place(self, name)
	if batch != null:
		batch.sync()


## 몬스터 자세(2026-12-05 — 사람과 다르게 보이게): hunch = 상체를 숙이고 고개는 들어 앞을 봄(트롤·구울·좀비), arms_forward = 서 있기·걷기에서 두 팔을 앞으로(좀비)
func _posture(name: String) -> void:
	var hunch := float(look.get("hunch", 0.0))
	if hunch != 0.0 and not name.begins_with("down") and not name in ["rise", "prone"]:
		j["chest"].rotation.x += deg_to_rad(hunch)
		j["neck"].rotation.x -= deg_to_rad(hunch * 0.7)
	if look.get("arms_forward", false) and name in GAITS:
		for sd: String in ["r", "l"]:
			j["shoulder_" + sd].rotation.x = deg_to_rad(-75.0 - hunch)
			j["elbow_" + sd].rotation.x = deg_to_rad(-10.0)


## 두손 무기 서 있기·걷기 자세(2026-12-03): 손목 각이 아니라 몸 기준 방향으로 정한다 — 팔 각과 상관없이 어느 방향에서 봐도 같게.
## 거의 곧추 세우고, 기울기는 늘 화면 평면 안으로만 준다(인형 카메라가 가팔라 카메라 쪽·먼 쪽으로 기울면 무기가 눕거나 짧아 보임):
## 앞·뒤 모습 = 몸 바깥쪽(out), 옆모습 = 앞쪽(fwd), 대각선은 그 사이. 값 = [out, fwd]. 장대는 POLE_CARRY_TILT.
const IDLE_2H_TILT := Vector2(0.6, 0.35)
const POLE_CARRY_TILT := Vector2(0.0, 0.08)  # 장대(지팡이·창·미늘창)는 한 손으로 몸 옆에 곧게 짚는다(2026-12-03 — 두 손으로 앞에 세우면 팔이 앞으로 뻗어 "좀비")


## 장대 무기를 서 있기·걷기에서 한 손으로 짚는가(공격은 두 손 그대로)
func _pole_carry(name: String) -> bool:
	return name in GAITS and j.has("weapon_r") and j["weapon_r"].has_meta("pole") and j["weapon_r"].has_meta("grip2")


## 오른손 무기를 세운다(칼끝 = 무기 +y) — 원하는 방향을 몸 좌표로 정한 뒤 손 관절 아래 무기 각을 거꾸로 셈
func _hold_2h(tilt: Vector2) -> void:
	var rb := _rel(root).basis.orthonormalized()
	var xr := rb.inverse() * Vector3.RIGHT  # 화면 가로(세계 x)를 몸 좌표로
	xr = Vector3(xr.x, 0, xr.z).normalized()
	# 몸 좌표: +z 앞, -x 캐릭터 오른쪽(무기 쪽). 각 기울기를 화면 가로에 투영한 만큼만
	var k := tilt.x * Vector3(-1, 0, 0).dot(xr) + tilt.y * Vector3(0, 0, 1).dot(xr)
	var w0: Node3D = j["weapon_r"]
	if tilt == IDLE_2H_TILT and absf(k) < 0.5:
		var kk := 0.95 if w0.get_meta("shape", "") == "axe" else 0.5
		k = -kk if k <= 0.0 else kk  # 대각선에서 무기가 곧추서 얼굴을 가리지 않게 바깥으로 눕힌다
	var y := (Vector3.UP + xr * k + Vector3(0, 0, 0.05)).normalized()
	var w: Node3D = j["weapon_r"]
	var side := Vector3(0, 0, -1) if w.get_meta("shape", "") == "axe" else Vector3.RIGHT  # 도끼는 머리(-x)를 앞으로(옆으로 펼치면 앞모습에서 얼굴을 가림)
	var x := (side - y * y.dot(side)).normalized()  # 칼은 날 넓은 면이 앞뒤로(쥔 각 그대로 — 빛을 받아 밝게)
	var z := x.cross(y).normalized()
	w.basis = _rel(w.get_parent()).basis.orthonormalized().inverse() * (rb * Basis(x, y, z))


## 인형 안 변환(가장 위 Node3D 조상까지 곱함) — 트리에 붙기 전에도 쓸 수 있다(global_transform은 트리 밖이면 오류).
## 트리 안에서는 global_transform과 같다(인형 위는 SubViewport라 그 위로 3D 변환이 없다).
static func _rel(n: Node3D) -> Transform3D:
	var t := n.transform
	var p := n.get_parent()
	while p is Node3D:
		t = (p as Node3D).transform * t
		p = p.get_parent()
	return t


## 두 마디 팔 맞추기(IK): 어깨 → 팔꿈치 → 손이 target(세계 좌표)에 닿게 어깨·팔꿈치를 돌린다. 팔꿈치는 바깥·아래·뒤로 굽는다.
func _ik_arm(sd: String, target: Vector3, pole_hint := Vector3.ZERO) -> void:  # pole_hint: 팔꿈치가 향할 쪽(몸통 좌표, 바깥 = 그 팔 쪽 x)
	var sh_n: Node3D = j["shoulder_" + sd]
	var el_n: Node3D = j["elbow_" + sd]
	var hd_n: Node3D = j["hand_" + sd]
	var parent: Node3D = sh_n.get_parent()
	var a := absf(el_n.position.y)
	var b := absf(hd_n.position.y) + 0.6
	var inv := _rel(parent).affine_inverse()
	var tl: Vector3 = inv * target  # 어깨 부모(몸통) 좌표
	var to := tl - sh_n.position
	var dist := clampf(to.length(), absf(a - b) + 0.01, a + b - 0.01)
	var dir := to.normalized()
	var side := 1.0 if sd == "l" else -1.0
	var pole := (Vector3(side * 0.6, -0.6, -0.5) if pole_hint == Vector3.ZERO else Vector3(side * absf(pole_hint.x), pole_hint.y, pole_hint.z)).normalized()  # 팔꿈치가 향할 쪽
	var cos_a := clampf((a * a + dist * dist - b * b) / (2.0 * a * dist), -1.0, 1.0)
	var bend_axis := dir.cross(pole - dir * dir.dot(pole)).normalized()
	if bend_axis.length() < 0.01:
		bend_axis = Vector3.RIGHT
	var upper := dir.rotated(bend_axis, acos(cos_a))  # 윗팔 방향: 대상 쪽에서 팔꿈치 쪽으로 기울임
	var y_axis := -upper
	var z_axis := (dir - upper * upper.dot(dir)).normalized()  # 아래팔이 굽는 쪽(+z = 굽힘 방향)
	if z_axis.length() < 0.01:
		z_axis = Vector3.FORWARD
	var x_axis := y_axis.cross(z_axis).normalized()
	z_axis = x_axis.cross(y_axis).normalized()
	sh_n.basis = Basis(x_axis, y_axis, z_axis).scaled(sh_n.scale)
	var cos_e := clampf((a * a + b * b - dist * dist) / (2.0 * a * b), -1.0, 1.0)
	el_n.rotation = Vector3(-(PI - acos(cos_e)), 0, 0)


static func _sample3(k: Array, t: float, step: bool) -> Vector3:
	var v0: Array = k[0][1]
	if k.size() == 1 or t <= float(k[0][0]):
		return Vector3(float(v0[0]), float(v0[1]), float(v0[2]))
	for i in range(1, k.size()):
		var t1 := float(k[i][0])
		if t < t1:
			var a: Array = k[i - 1][1]
			var b: Array = k[i][1]
			var va := Vector3(float(a[0]), float(a[1]), float(a[2]))
			if step:
				return va
			var t0 := float(k[i - 1][0])
			var u := (t - t0) / maxf(t1 - t0, 0.0001)
			u = u * u * (3.0 - 2.0 * u)
			return va.lerp(Vector3(float(b[0]), float(b[1]), float(b[2])), u)
	var e: Array = k[k.size() - 1][1]
	return Vector3(float(e[0]), float(e[1]), float(e[2]))
