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

const Cutout := preload("res://scripts/rules/cutout.gd")
const SHADER := preload("res://scenes/battle/doll.gdshader")
const LINE_SHADER := preload("res://scenes/battle/doll_line.gdshader")
const FILL_SHADER := preload("res://scenes/battle/doll_fill.gdshader")
## 인형 카메라가 내려다보는 각(도). 맵 카메라(51.3°)보다 조금 눕혀 얼굴·몸이 읽히게.
const PITCH := 40.0
## 보통 크기 캐릭터의 dot(actor_view CUT_K / PIXEL_DOT_PX) — 체형 치수가 이 크기 기준 도트
const BASE_DOT := 0.28
## 창 크기(보통 크기 도트)와 발 자리(창 아래에서 위로)
const CANVAS := Vector2(104, 104)  # 동작 중 무기·팔다리가 잘리지 않게(2026-12-04 측정: 발에서 좌우 51·위 73·아래 28 도트)
const FOOT := 30.0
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


## 방향: facing 0 아래(카메라 쪽)·1 왼·2 오른·3 위 → 인형을 돌린다(반전 없음)
func set_facing(f: int) -> void:
	facing = f
	if root != null:
		root.rotation.y = _yaw(anim, anim_t)


const FACING_YAW := [0.0, -90.0, 90.0, 180.0]


## 몸 방향(라디안): 바라보는 쪽. 쓰러질 때만 화면 가로로 눕게(앞·뒷모습에서 뒤로 넘어지면 세로로 짧게 눌려 보인다) 넘어지며 돌고, 일어나며 되돈다.
func _yaw(name: String, t: float) -> float:
	var base := deg_to_rad(FACING_YAW[clampi(facing, 0, 3)])
	var target := deg_to_rad(90.0 if facing in [0, 2] else -90.0)
	if name == "down":
		return lerp_angle(base, target, clampf(t / 0.3, 0.0, 1.0))
	if name == "rise":  # 누운 방향에서 일어나며 바라보던 쪽으로
		return lerp_angle(target, base, clampf(t / 0.42, 0.0, 1.0))
	return base


## 동작: idle · walk(반복) / attack_slash · attack_thrust · attack_blunt · attack_ranged · cast · cast_point · hit · dodge · jump · shove · rise
## (한 번 — 끝나면 idle) / down(쓰러져 누운 채 — hold). attack_melee는 attack_slash와 같은 옛 이름.
func play(name: String) -> void:
	if name == "attack_melee":
		name = "attack_slash"
	if name == anim and bool(anims().get(name, {}).get("loop", true) or anims().get(name, {}).get("hold", false)):
		return
	anim = name
	anim_t = 0.0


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
	anim_t += delta
	var a: Dictionary = anims().get(anim, {})
	if not bool(a.get("loop", true)) and not bool(a.get("hold", false)) and anim_t > float(a.get("length", 1.0)):
		play("idle")
	pose(anim, anim_t)


# ---------- 만들기 ----------

func _build() -> void:
	for ch in get_children():
		ch.queue_free()
	j.clear()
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
	cam.far = 400.0
	var up := Vector3(0, cos(p), -sin(p))
	var back := Vector3(0, sin(p), cos(p))
	cam.transform = Transform3D(Basis(Vector3.RIGHT, -p), up * (float(vp.y) * 0.5 - foot_px()) + back * 150.0)
	add_child(cam)
	# 안쪽 선 판(겹친 부위 가장자리 — doll_line.gdshader)
	var mi := MeshInstance3D.new()
	var q := QuadMesh.new()
	q.size = Vector2(2, 2)
	mi.mesh = q
	var lm := ShaderMaterial.new()
	lm.shader = LINE_SHADER
	lm.set_shader_parameter("depth_range", cam.far - cam.near)
	lm.render_priority = 100
	mi.material_override = lm
	mi.extra_cull_margin = 16384.0
	mi.position = Vector3(0, 0, -2)
	cam.add_child(mi)
	# 구멍 메우기 판(팔·몸 사이 1도트 틈 — doll_fill.gdshader, 안쪽 선 다음)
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
	set_facing(facing)
	pose(anim, anim_t)


## 재질 종류(doll.gdshader kind — 색 계단·얼룩 결이 다르다)
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD }
const MAT_KIND := {"mat_cloth": K.CLOTH, "mat_leather": K.LEATHER, "mat_hide": K.LEATHER, "mat_wood": K.WOOD,
	"mat_chain": K.METAL, "mat_scale": K.METAL, "mat_plate": K.METAL, "mat_steel": K.METAL, "mat_gold": K.METAL}


func _kind_of(look_entry: Dictionary, def: int) -> int:
	return int(MAT_KIND.get(str(look_entry.get("material", "")), def))


func _mat(c: Color, pattern: int = 0, kind: int = K.SKIN) -> ShaderMaterial:
	var key := "%s:%d:%d" % [c.to_html(), pattern, kind]
	if not _mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = SHADER
		m.set_shader_parameter("col", c)
		m.set_shader_parameter("pattern", pattern)
		m.set_shader_parameter("kind", kind)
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
	_mesh(chest, tm, m_skin2, Vector3(0, torso * 0.5, 0), Vector3.ZERO, Vector3(1, 1, depth / sh))
	_ball(chest, sh, m_skin2, Vector3(0, torso - 0.6, 0), Vector3(1, 0.42, depth / sh))  # 어깨 윗면(위에서 보이는 둥근 어깨)
	if "ribs" in lk.get("extras", []):
		# 갈비뼈(해골): 가슴 앞에 짙은 가로 줄 셋 — 줄 사이 뼈 색이 갈비처럼 읽힌다
		var m_gap := _mat(skin.darkened(0.55), 4)
		for i in 3:
			var fy := torso * (0.5 + 0.15 * float(i))
			var r := lerpf(waist, sh, fy / torso)
			_box(chest, Vector3(r * 1.5, 0.8, 0.8), m_gap, Vector3(0, fy, r * depth / sh - 0.1))
	var neck := _joint("neck", chest, Vector3(0, torso, 0))
	_ball(neck, ar * 0.95, m_skin, Vector3(0, 0.8, 0))
	var head := _joint("head", neck, Vector3(0, _d("neck", 2), 0))
	_build_head(head, hr, hair, m_skin, m_hair, m_dark)
	# 팔: 어깨 → 팔꿈치 → 손 (오른손 = 캐릭터 오른쪽 = -x, 앞 = +z)
	for side: String in ["r", "l"]:
		var sx := -1.0 if side == "r" else 1.0
		var shoulder := _joint("shoulder_" + side, chest, Vector3(sx * (sh - ar * 0.4), torso - ar * 0.9, 0))
		_limb(shoulder, ar, arm * 0.5, m_skin)
		var elbow := _joint("elbow_" + side, shoulder, Vector3(0, -arm * 0.5, 0))
		_limb(elbow, ar * 0.88, arm * 0.45, m_skin)
		var hand := _joint("hand_" + side, elbow, Vector3(0, -arm * 0.48, 0))
		_ball(hand, ar * 1.05, m_skin, Vector3(0, -0.6, 0.2))
		# 다리: 엉덩이 → 무릎 → 발
		var hip := _joint("hip_" + side, hips, Vector3(sx * waist * 0.5, -0.5, 0))
		_limb(hip, lr, thigh, m_skin)
		var knee := _joint("knee_" + side, hip, Vector3(0, -thigh, 0))
		_limb(knee, lr * 0.85, shin, m_skin)
		var foot := _joint("foot_" + side, knee, Vector3(0, -shin, 0))
		_box(foot, Vector3(lr * 1.6, lr * 0.9, lr * 2.6), m_skin, Vector3(0, -lr * 0.45, lr * 0.6))
	if "tail" in lk.get("extras", []):
		var tail := _joint("tail", hips, Vector3(0, 0, -depth * 0.8))
		tail.rotation_degrees = Vector3(55, 0, 0)
		_limb(tail, 1.0 * float(lk.get("tail_k", 1.0)), 11.0 * float(lk.get("tail_k", 1.0)), _mat(skin.darkened(0.15)))
	if "wings" in lk.get("extras", []):  # 악마 날개(등)
		_build_wings(j["chest"], Vector3(0, torso * 0.8, -depth * 0.7), float(lk.get("wing_span", 22.0)), Color(str(lk.get("wing_color", skin.darkened(0.25).to_html()))), sh * 0.6)
	_build_gear()


func _build_head(head: Node3D, hr: float, hair: Color, m_skin: Material, m_hair: Material, m_dark: Material) -> void:
	var extras: Array = look.get("extras", [])
	var c := Vector3(0, hr, 0)
	_ball(head, hr, m_skin, c, Vector3(0.95, 1.0, 0.95))
	# 눈: 앞쪽 두 점(창 1화소) — 외형 눈 색이 있으면 그 색의 짙은 쪽(도트 1화소에서 검정과 구별되게)
	var m_eye := m_dark
	if look.has("eye_color"):
		m_eye = _mat(Color(str(look["eye_color"])).darkened(0.25), 4)
	_build_eyes(head, hr, c, m_eye, hair)
	if look.has("hair_parts"):
		if hair.a > 0.01:
			_build_hair(head, hr, c, hair, m_hair, _head_shape() == "helmet")
	elif hair.a > 0.01 and _head_shape() != "helmet":
		# 머리카락: 정수리·뒤통수를 덮는 반구(앞은 이마까지) + 뒷머리
		var hm := SphereMesh.new()
		hm.radius = hr * 1.07
		hm.height = hr * 1.07
		hm.is_hemisphere = true
		hm.radial_segments = 14
		hm.rings = 5
		_mesh(head, hm, m_hair, c + Vector3(0, hr * 0.24, -hr * 0.06), Vector3(-32, 0, 0))  # 이마·눈이 보이게 앞을 들어 올림
		_ball(head, hr * 0.9, m_hair, c + Vector3(0, -hr * 0.1, -hr * 0.3), Vector3(1.05, 0.9, 0.85))
	if "ears_pointed" in extras:
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.28, hr * 0.9, m_skin, c + Vector3(sx * hr * 1.05, hr * 0.1, -hr * 0.1), Vector3(0, 0, -sx * 70.0))
	if "horns" in extras:
		var hc := _mat(Color(str(look.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.3, hr * 1.1, hc, c + Vector3(sx * hr * 0.55, hr * 1.25, hr * 0.05), Vector3(-25, 0, -sx * 28.0))
	if "beard" in extras:
		_ball(head, hr * 0.7, m_hair, c + Vector3(0, -hr * 0.62, hr * 0.48), Vector3(1.0, 1.0, 0.6))
	if look.has("beard_parts") and hair.a > 0.01:
		_build_beard(head, hr, c, hair, Color(str(look.get("skin", "#c99a7a"))))
	if "tusks" in extras:
		var tc := _mat(Color("#ece2cc"))
		for sx: float in [-0.4, 0.4]:
			_cone(head, 0.6, 1.5, tc, c + Vector3(hr * sx, -hr * 0.4, hr * 0.85))
	if "beak" in extras:  # 아울베어 부리
		_cone(head, hr * 0.45, hr * 1.1, _mat(Color(str(look.get("horn_color", "#c8a860"))), 0, K.WOOD), c + Vector3(0, -hr * 0.15, hr * 1.2), Vector3(110, 0, 0))
	if "horns_big" in extras:  # 큰 뿔(악마): 옆으로 뻗었다 위로
		var hb := _mat(Color(str(look.get("horn_color", "#3a2e2a"))), 0, K.WOOD)
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.38, hr * 1.9, hb, c + Vector3(sx * hr * 0.9, hr * 0.9, -hr * 0.1), Vector3(-15, 0, -sx * 50.0))
	if "ears_big" in extras:  # 큰 귀(고블린): 옆으로 길게
		for sx: float in [-1.0, 1.0]:
			_cone(head, hr * 0.32, hr * 1.5, m_skin, c + Vector3(sx * hr * 1.25, hr * 0.15, -hr * 0.1), Vector3(0, 0, -sx * 95.0))
	if "snout" in extras:
		var sl := float(look.get("snout_len", 1.0))  # 놀·코볼트는 길게
		_box(head, Vector3(hr * 0.9, hr * 0.6, hr * 0.9 * sl), m_skin, c + Vector3(0, -hr * 0.25, hr * (0.55 + 0.45 * sl)))
		_box(head, Vector3(hr * 0.4, hr * 0.3, hr * 0.3), m_dark, c + Vector3(0, -hr * 0.05, hr * (0.55 + 0.9 * sl)))


## 눈(외형 eye_style → appearance.json eye_styles doll → 모습 eye_doll): 눈동자 상자 iris [가로, 세로] 도트, white = 바깥쪽 흰자 1도트(기본 켬, false = 끔),
## lash = 위 속눈썹, lid = 내려온 눈꺼풀(졸린 눈), tilt = 바깥 끝 올림(도), brow = 눈썹 기울기(도, 안쪽이 내려감 — 0이면 눈썹 없음), y = 높이 보정(도트).
func _build_eyes(head: Node3D, hr: float, c: Vector3, m_eye: Material, hair: Color) -> void:
	var dv: Dictionary = look.get("eye_doll", {})
	var iris: Array = dv.get("iris", [1.0, 1.4])
	var ey := hr * 0.14 + float(dv.get("y", 0.0))
	var skin := Color(str(look.get("skin", "#c99a7a")))
	var m_white := _mat(Color("#fbf8f0"), 4)
	var m_lash := _mat(skin.darkened(0.7), 4)
	var m_lid := _mat(skin.darkened(0.18), 0, K.SKIN)
	var m_brow := _mat((hair if hair.a > 0.01 else skin).darkened(0.35), 4)
	for sx: float in [-1.0, 1.0]:
		var ex := sx * hr * 0.36
		var ez := sqrt(maxf(0.0, 1.0 - pow(ey / hr, 2) - pow(ex / hr, 2))) * hr * 0.95  # 머리 겉면
		var tilt := sx * float(dv.get("tilt", 0.0))
		var p := c + Vector3(ex, ey, ez - 0.1)
		var w := float(iris[0])
		var h := float(iris[1])
		_box(head, Vector3(w, h, 1.0), m_eye, p, Vector3(0, 0, tilt))
		if bool(dv.get("white", true)):  # 흰자 1도트(바깥쪽) — 모든 눈 모양 기본
			var wx := ex + sx * (w * 0.5 + 0.4)
			var wz := sqrt(maxf(0.0, 1.0 - pow(ey / hr, 2) - pow(wx / hr, 2))) * hr * 0.95  # 머리 겉면(옆모습에서 튀어나오지 않게)
			_box(head, Vector3(0.8, 0.8, 0.8), m_white, c + Vector3(wx, ey - minf(h, 1.2) * 0.2, wz - 0.25), Vector3(0, 0, tilt))
		if bool(dv.get("lash", false)):
			_box(head, Vector3(w + 1.0, 0.6, 1.0), m_lash, p + Vector3(sx * 0.3, h * 0.5 + 0.25, 0.05), Vector3(0, 0, tilt + sx * 10.0))
		if bool(dv.get("lid", false)):
			_box(head, Vector3(w + 0.6, 0.6, 1.05), m_lid, p + Vector3(0, h * 0.5 + 0.3, 0.05))
		var bw := float(dv.get("brow", 0.0))
		if bw != 0.0:
			_box(head, Vector3(w + 1.0, 0.6, 1.0), m_brow, p + Vector3(sx * 0.2, h * 0.5 + 1.0, 0.0), Vector3(0, 0, sx * bw))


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
		_mesh(w, _capsule(0.7, span), m_bone, Vector3(sx * span * 0.5, 0, 0), Vector3(0, 0, 90))
		var chord := span * 0.55
		# 막: 뼈 아래로 늘어진 판(뼈와 같은 세로 면 — 앞·옆 어디서나 면이 보이게), 끝으로 갈수록 좁게
		_box(w, Vector3(span * 0.55, chord, 0.5), m_web, Vector3(sx * span * 0.3, -chord * 0.5, 0), Vector3(0, 0, sx * -8.0))
		_box(w, Vector3(span * 0.45, chord * 0.65, 0.5), m_web, Vector3(sx * span * 0.75, -chord * 0.32, 0), Vector3(0, 0, sx * -14.0))


func _capsule(r: float, len: float) -> CapsuleMesh:
	var cm := CapsuleMesh.new()
	cm.radius = r
	cm.height = len + r * 2.0
	cm.radial_segments = 8
	cm.rings = 2
	return cm



# ---------- 외형: 머리 모양·수염(appearance.json parts — 길이 단위 = 머리 반지름 hr) ----------
## 머리 기준 좌표: c = 머리 가운데, +z 앞, +y 위, 캐릭터 오른쪽 = -x. 투구를 쓰면 정수리 부품은 숨기고 뒤로 늘어진 부품만 남긴다.

const HAIR_UNDER_HELMET := ["back", "long", "side_locks", "drape", "tail", "braid"]


func _build_hair(head: Node3D, hr: float, c: Vector3, hair: Color, m: Material, helmet: bool) -> void:
	var m_tie := _mat(hair.darkened(0.45), 0, K.LEATHER)
	for part: Dictionary in look.get("hair_parts", []):
		var kind := str(part.get("part", ""))
		if helmet and not kind in HAIR_UNDER_HELMET:
			continue
		if helmet and kind in ["tail", "braid"] and str(part.get("at", "back")) == "top":
			continue
		var ln := float(part.get("len", 1.0))
		match kind:
			"crown":
				var hm := SphereMesh.new()
				var thin := bool(part.get("thin", false))
				hm.radius = hr * (1.015 if thin else 1.07)
				hm.height = hm.radius
				hm.is_hemisphere = true
				hm.radial_segments = 14
				hm.rings = 5
				var fr := float(part.get("fringe", 0.3))
				# 앞머리 선(fringe): 0 = 이마가 훤히, 0.3 = 보통, 0.45 = 눈썹 위까지 — 눈은 늘 보이게 반구 앞을 들어 올린다
				_mesh(head, hm, _mat(hair.lerp(Color(str(look.get("skin", "#c99a7a"))), 0.55), 0, K.HAIR) if thin else m,
					c + Vector3(0, hr * (0.12 if thin else 0.24), -hr * 0.06), Vector3(-32.0 - (0.3 - fr) * 60.0, 0, 0))
				var pt := str(part.get("parting", ""))
				if pt != "" and not thin:
					# 가르마: 정수리에서 이마로 내려오는 어두운 홈(앞에서 보이는 머리 결)
					var px := 0.0 if pt == "center" else hr * 0.32
					var m_pt := _mat(hair.darkened(0.4), 0, K.HAIR)
					for i in 3:
						var a := deg_to_rad(10.0 + i * 16.0)
						_box(head, Vector3(0.7, 0.6, hr * 0.32), m_pt, c + Vector3(px, cos(a) * hr * 1.08 + hr * 0.2, sin(a) * hr * 1.08 - hr * 0.06), Vector3(-rad_to_deg(a), 0, 0))
			"back":
				_ball(head, hr * 0.9, m, c + Vector3(0, -hr * (0.1 + (ln - 0.9) * 0.35), -hr * 0.3), Vector3(1.05, ln, 0.85))
			"long":
				var half := ln * 0.5
				_ball(head, hr, m, c + Vector3(0, -hr * (half - 0.25), -hr * 0.5), Vector3(0.98, half, 0.55))
				if bool(part.get("wavy", false)):
					for i in 3:
						for sx: float in [-1.0, 1.0]:
							_ball(head, hr * 0.32, m, c + Vector3(sx * hr * 0.82, -hr * (0.6 + i * ln * 0.28), -hr * 0.35))
			"side_locks":
				for sx: float in [-1.0, 1.0]:
					_ball(head, hr, m, c + Vector3(sx * hr * 0.84, -hr * (ln * 0.5 - 0.2), -hr * 0.12), Vector3(0.28, ln * 0.5, 0.36))
			"bangs":
				# 앞머리 모양: straight 일자, side 한쪽으로 쓸어 넘김, part 가운데 갈라 양옆, short 짧은 일자
				match str(part.get("style", "straight")):
					"side":
						_ball(head, hr, m, c + Vector3(-hr * 0.2, hr * 0.74, hr * 0.56), Vector3(0.72, 0.22, 0.3))
						_ball(head, hr * 0.5, m, c + Vector3(-hr * 0.7, hr * 0.5, hr * 0.6), Vector3(0.6, 0.8, 0.5))
					"part":
						for sx: float in [-1.0, 1.0]:
							_ball(head, hr, m, c + Vector3(sx * hr * 0.5, hr * 0.66, hr * 0.6), Vector3(0.42, 0.28, 0.3))
					"short":
						_ball(head, hr, m, c + Vector3(0, hr * 0.74, hr * 0.56), Vector3(0.86, 0.18, 0.36))
					_:
						_ball(head, hr, m, c + Vector3(0, hr * 0.74, hr * 0.56), Vector3(0.86, 0.22, 0.32))
			"drape":
				# 얼굴 옆에서 어깨 앞으로 늘어진 머리 다발(앞모습에서 긴 머리가 보이게)
				var wv := bool(part.get("wavy", false))
				for sx: float in [-1.0, 1.0]:
					var p0 := c + Vector3(sx * hr * 0.86, hr * 0.15, hr * 0.15)
					var n := maxi(3, int(ceil(ln / 0.3)))
					for i in n:
						var t := float(i) / float(n - 1)
						var w := hr * 0.12 * sin(t * PI * 3.0) if wv else 0.0
						var pos := p0 + Vector3(sx * (hr * 0.12 * t + w), -hr * ln * t, hr * 0.35 * t)
						_ball(head, hr * (0.34 - t * 0.1) * (1.15 if wv else 1.0), m, pos, Vector3(0.9, 1.2, 0.8))
			"tuft":
				_ball(head, hr, m, c + Vector3(0, hr * 0.82, -hr * 0.3), Vector3(0.86, 0.42, 0.95))
			"tail", "braid":
				var braid := kind == "braid"
				var at := str(part.get("at", "back"))
				var starts: Array = []
				var sw := float(part.get("swing", 0.0))  # 옆으로 흘러 앞에서도 끝이 보이게
				match at:
					"top": starts = [[Vector3(0, hr * 1.05, -hr * 0.45), Vector3(sw, 0.2, -1.0)]]
					"sides": starts = [[Vector3(hr * 0.95, hr * 0.35, -hr * 0.25), Vector3(0.35, -1.0, -0.2)], [Vector3(-hr * 0.95, hr * 0.35, -hr * 0.25), Vector3(-0.35, -1.0, -0.2)]]
					"shoulder": starts = [[Vector3(hr * 0.8, hr * 0.0, -hr * 0.3), Vector3(0.45, -0.6, 0.9)]]  # 한쪽 어깨 앞으로
					"front_sides": starts = [[Vector3(hr * 0.88, hr * 0.05, -hr * 0.1), Vector3(0.2, -0.7, 0.75)], [Vector3(-hr * 0.88, hr * 0.05, -hr * 0.1), Vector3(-0.2, -0.7, 0.75)]]
					_: starts = [[Vector3(0, hr * 0.15, -hr * 0.95), Vector3(sw, -0.85, -0.5)]]
				var fwd := at in ["shoulder", "front_sides"]
				for st: Array in starts:
					var p: Vector3 = c + (st[0] as Vector3)
					var dir: Vector3 = (st[1] as Vector3).normalized()
					_ball(head, hr * 0.24, m_tie, p)  # 묶은 끈
					var n := maxi(2, int(ceil(ln / (0.34 if braid else 0.42))))
					for i in n:
						var t := float(i) / float(n)
						dir = dir.lerp(Vector3(dir.x * 0.4 + sw * 0.6, -1.0, 0.35 if fwd else -0.1), 0.5 if not fwd else 0.3).normalized()  # 늘어지며 아래로
						p += dir * hr * (0.34 if braid else 0.42)
						var r := hr * (0.27 if braid else 0.4) * (1.0 - t * 0.35)
						var off := Vector3(hr * 0.1 * (1.0 if i % 2 == 0 else -1.0), 0, 0) if braid else Vector3.ZERO
						_ball(head, r, m, p + off, Vector3(1.0, 1.15, 0.9))
					if braid:
						_ball(head, hr * 0.17, m_tie, p + dir * hr * 0.3)
			"bun":
				var r2 := hr * float(part.get("r", 0.5))
				match str(part.get("at", "back")):
					"top": _ball(head, r2, m, c + Vector3(0, hr * 1.15, -hr * 0.15))
					"sides":
						for sx: float in [-1.0, 1.0]:
							_ball(head, r2, m, c + Vector3(sx * hr * 0.78, hr * 0.85, -hr * 0.2))
					"back_high":
						_ball(head, r2, m, c + Vector3(0, hr * 0.95, -hr * 0.78))  # 정수리 너머로 보이는 높은 쪽머리
						_ball(head, r2 * 0.5, m_tie, c + Vector3(0, hr * 0.62, -hr * 0.62))
					_: _ball(head, r2, m, c + Vector3(0, hr * 0.4, -hr * 1.0))
			"spikes":
				var n2 := int(part.get("n", 7))
				for i in n2:
					var a := TAU * float(i) / float(n2) + 0.3
					var pos := Vector3(cos(a) * hr * 0.55, hr * 0.85, sin(a) * hr * 0.55 - hr * 0.1)
					var tilt := Vector3(rad_to_deg(sin(a)) * 0.6, 0, -rad_to_deg(cos(a)) * 0.6)
					_cone(head, hr * 0.28, hr * ln, m, c + pos, tilt)
				for i in int(part.get("front", 0)):
					# 이마 위로 삐친 앞머리 뾰족 다발(앞모습)
					var fx := lerpf(-0.55, 0.55, float(i) / float(maxi(int(part["front"]) - 1, 1)))
					_cone(head, hr * 0.26, hr * ln * 0.9, m, c + Vector3(fx * hr, hr * 0.62, hr * 0.62), Vector3(70.0, 0, -fx * 50.0))
			"ridge":
				var n3 := int(part.get("n", 6))
				for i in n3:
					# 머리 둘레 위 점: 각 a2를 정수리에서 앞(+)·뒤(-)로 잰다(이마 50° → 뒤통수 -110°)
					var a2 := deg_to_rad(lerpf(50.0, -110.0, float(i) / float(maxi(n3 - 1, 1))))
					var nrm := Vector3(0, cos(a2), sin(a2))
					_cone(head, hr * 0.34, hr * ln * (1.0 - absf(a2 + 0.5) * 0.25), m, c + nrm * hr * (0.95 + ln * 0.3), Vector3(rad_to_deg(a2), 0, 0))
			"curls":
				var n4 := int(part.get("n", 8))
				var rr := hr * float(part.get("r", 0.45))
				var ring := hr * float(part.get("ring", 1.0))
				for i in n4:
					var a3 := TAU * float(i) / float(n4)
					var y := hr * (0.35 if i % 2 == 0 else 0.7)
					var rad := ring * (0.95 if i % 2 == 0 else 0.7)
					_ball(head, rr, m, c + Vector3(cos(a3) * rad, y, sin(a3) * rad - hr * 0.1))
				_ball(head, rr * 1.2, m, c + Vector3(0, hr * 1.0, -hr * 0.1))
			"puff":
				var rp := hr * float(part.get("r", 1.5))
				_ball(head, rp, m, c + Vector3(0, hr * 0.35, -hr * 0.25), Vector3(1.0, 0.85, 0.95))
				for i in 6:
					var a4 := TAU * float(i) / 6.0
					_ball(head, rp * 0.4, m, c + Vector3(cos(a4) * rp * 0.8, hr * 0.5 + (i % 2) * hr * 0.4, sin(a4) * rp * 0.75 - hr * 0.25))


func _build_beard(head: Node3D, hr: float, c: Vector3, hair: Color, skin: Color) -> void:
	var m := _mat(hair, 0, K.HAIR)
	for part: Dictionary in look.get("beard_parts", []):
		var ln := float(part.get("len", 1.0))
		match str(part.get("part", "")):
			"jaw":
				if bool(part.get("thin", false)):
					_ball(head, hr, _mat(hair.lerp(skin, 0.45), 0, K.SKIN), c + Vector3(0, -hr * 0.42, hr * 0.36), Vector3(0.97, 0.52, 0.66))
				else:
					_ball(head, hr, m, c + Vector3(0, -hr * 0.45, hr * 0.42), Vector3(0.93, 0.56, 0.62))
			"chin":
				_ball(head, hr, m, c + Vector3(0, -hr * (0.72 + ln * 0.3), hr * 0.6), Vector3(0.55, 0.28 + ln * 0.42, 0.42))
			"chin_braid":
				var xs: Array = [0.0] if int(part.get("n", 1)) < 2 else [-0.28, 0.28]
				for bx: float in xs:
					var p := c + Vector3(hr * bx, -hr * 1.2, hr * 0.7)
					var n := maxi(2, int(ceil(ln / 0.32)))
					for i in n:
						p += Vector3(hr * bx * 0.1, -hr * 0.3, hr * 0.03)
						_ball(head, hr * 0.2 * (1.0 - float(i) / float(n) * 0.3), m, p + Vector3(hr * 0.06 * (1.0 if i % 2 == 0 else -1.0), 0, 0))
					_ball(head, hr * 0.15, _mat(Color("#8a6a3a"), 0, K.METAL), p + Vector3(0, -hr * 0.22, 0))  # 수염 고리
			"fork":
				# 두 갈래 턱수염
				for sx: float in [-1.0, 1.0]:
					_ball(head, hr, m, c + Vector3(sx * hr * 0.24, -hr * (0.8 + ln * 0.35), hr * 0.62), Vector3(0.26, 0.24 + ln * 0.4, 0.3))
			"mustache":
				# 콧수염: thin 가는·thick 두툼·handlebar 끝이 말려 올라감·walrus 입을 덮고 처짐
				var st := str(part.get("style", "thick"))
				var my := -hr * 0.24
				var mz := sqrt(maxf(0.0, 1.0 - 0.06)) * hr * 0.95 + 0.2
				match st:
					"thin": _box(head, Vector3(hr * 0.5, 0.6, 0.9), m, c + Vector3(0, my, mz))
					"walrus": _ball(head, hr, m, c + Vector3(0, my - hr * 0.08, mz - hr * 0.1), Vector3(0.42, 0.2, 0.22))
					_: _box(head, Vector3(hr * 0.62, 1.0, 1.0), m, c + Vector3(0, my, mz))
				if st == "handlebar":
					for sx: float in [-1.0, 1.0]:
						_box(head, Vector3(1.0, 1.4, 0.9), m, c + Vector3(sx * hr * 0.4, my + 0.8, mz - 0.4), Vector3(0, 0, sx * 30.0))
			"soul_patch":
				_box(head, Vector3(1.0, 1.4, 1.0), m, c + Vector3(0, -hr * 0.58, hr * 0.84))
			"chin_strap":
				# 귀밑에서 턱 끝까지 가는 띠
				for i in 9:
					var a := deg_to_rad(lerpf(-75.0, 75.0, float(i) / 8.0))
					_box(head, Vector3(1.1, 1.1, 1.0), m, c + Vector3(sin(a) * hr * 0.86, -hr * (0.15 + cos(a) * 0.62), cos(a) * hr * 0.62 + hr * 0.08))
			"sideburns":
				for sx: float in [-1.0, 1.0]:
					_box(head, Vector3(1.2, hr * 0.42 * ln, 1.2), m, c + Vector3(sx * hr * 0.9, -hr * 0.1 * ln, hr * 0.22))
			"chops":
				# 구레나룻이 볼까지 넓게(턱 끝은 맨살)
				for sx: float in [-1.0, 1.0]:
					_ball(head, hr, m, c + Vector3(sx * hr * 0.62, -hr * 0.36, hr * 0.52), Vector3(0.36, 0.42, 0.34))


# ---------- 장비(착용 아이템) ----------

const PATTERN := {"chain": 1, "scale": 2, "studs": 3, "quilt": 5, "bands": 6}
const UNDER := Color("#4a3a2c")  # 갑옷 밑 바지·속옷


func _head_shape() -> String:
	var hl: Dictionary = look.get("head_look", {})
	if not hl.is_empty():
		return str(hl.get("shape", ""))
	return "helmet" if look.get("helmet", false) else ""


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


func _build_gear() -> void:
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
	var t := 0.7  # 껍데기 두께
	# 갑옷: 덮는 부위마다 껍데기, 나머지 다리는 바지
	var armor: Dictionary = look.get("armor", {})
	if armor.is_empty() and not look.get("bare", false):  # bare = 옷 없음(해골 등 몬스터 인형)
		# 기본 옷(갑옷이 없을 때): 클래스 색 윗옷(몸통·반소매·짧은 자락) + 바지 — 갑옷과 같은 길로 그린다
		armor = {"cover": ["torso", "upper_arm", "skirt"], "color": str(look.get("tunic", "#6b5a48")), "material": "mat_cloth", "clothes": true}
	if not armor.is_empty():
		var cover: Array = armor.get("cover", ["torso"])
		var col := Color(str(armor.get("color", "#808080")))
		var pat: int = PATTERN.get(str(armor.get("pattern", "")), 0)
		var ak := _kind_of(armor, K.CLOTH)
		var m := _mat(col, pat, ak)
		var m_plain := _mat(col.darkened(0.08), 0, ak)
		var m_under := _mat(UNDER, 0, K.CLOTH)
		if "torso" in cover:
			var tm := CylinderMesh.new()
			tm.top_radius = sh + t
			tm.bottom_radius = waist + t
			tm.height = torso + 0.6
			tm.radial_segments = 14
			tm.rings = 2
			_mesh(j["chest"], tm, m, Vector3(0, torso * 0.5 - 0.2, 0), Vector3.ZERO, Vector3(1, 1, (depth + t) / (sh + t)))
			_ball(j["chest"], sh + t, m, Vector3(0, torso - 0.6, 0), Vector3(1, 0.42, (depth + t) / (sh + t)))
			# 허리띠: 갑옷을 입으면 클래스 색 천 띠(2026-11-29 — 멀리서도 누가 누군지 보이게), 기본 옷이면 가죽 띠
			var sash: bool = not armor.get("clothes", false) and look.has("tunic")
			var belt_m := _mat(Color(str(look.get("tunic", "#3a2a1c"))).lightened(0.1), 0, K.CLOTH) if sash else _mat(Color("#3a2a1c"), 0, K.LEATHER)
			_box(j["chest"], Vector3((waist + t) * 2.0 + 0.4, 1.9 if sash else 1.4, (depth + t) * 2.0 * waist / sh + 0.6), belt_m, Vector3(0, 1.0, 0))
		# 골반·다리: 바지(갑옷이 넓적다리를 덮으면 그 위에 갑옷)
		_ball(j["hips"], waist + t * 0.6, m_under, Vector3(0, -0.5, 0), Vector3(1.0, 0.72, (depth + t) / (waist + t)))
		for sd: String in ["r", "l"]:
			_shell("hip_" + sd, lr + t * 0.5, thigh, m_under)
			_shell("knee_" + sd, lr * 0.85 + t * 0.5, shin * 0.85, m_under)
			if "upper_arm" in cover:
				_shell("shoulder_" + sd, ar + t, arm * (0.3 if armor.get("clothes", false) else 0.5), m)
			if "forearm" in cover:
				_shell("elbow_" + sd, ar * 0.88 + t, arm * 0.42, m_plain)
			if "thigh" in cover:
				_shell("hip_" + sd, lr + t, thigh * 0.95, m)
			if "shin" in cover:
				_shell("knee_" + sd, lr * 0.85 + t, shin * 0.8, m_plain)
			if "pauldron" in cover:
				_ball(j["shoulder_" + sd], ar * 1.7, _mat(col.lightened(0.06), 0, ak), Vector3(0, 0.2, 0), Vector3(1.1, 0.8, 1.1))
		if "skirt" in cover:
			var skm := CylinderMesh.new()  # 허리에서 넓적다리 중간까지 퍼지는 자락
			skm.top_radius = waist + t
			skm.bottom_radius = waist + t + 2.2
			skm.height = thigh * 0.55
			skm.radial_segments = 14
			_mesh(j["hips"], skm, m, Vector3(0, -skm.height * 0.5, 0), Vector3.ZERO, Vector3(1, 1, (depth + t) / (waist + t)))
	# 머리: 투구(정수리 덮는 반구 + 테) · 머리띠(이마 고리)
	var hl: Dictionary = look.get("head_look", {})
	var hshape := _head_shape()
	var hcol := Color(str(hl.get("color", Cutout.material_color("mat_steel"))))
	var hc := Vector3(0, hr, 0)
	if hshape == "helmet":
		var hm := SphereMesh.new()
		hm.radius = hr * 1.07
		hm.height = hr * 1.07
		hm.is_hemisphere = true
		hm.radial_segments = 14
		hm.rings = 5
		# 앞을 들어 올려 이마까지만(얼굴이 보이게), 쇠는 살짝 어둡게(밝은 단이 하얗게 날지 않게)
		_mesh(j["head"], hm, _mat(hcol.darkened(0.18), 0, K.METAL), hc + Vector3(0, hr * 0.2, -hr * 0.08), Vector3(-24, 0, 0))
		var rim := CylinderMesh.new()
		rim.top_radius = hr * 1.1
		rim.bottom_radius = hr * 1.12
		rim.height = 1.0
		rim.radial_segments = 14
		_mesh(j["head"], rim, _mat(hcol.darkened(0.4), 0, K.METAL), hc + Vector3(0, hr * 0.2, -hr * 0.08), Vector3(-24, 0, 0))
	elif hshape == "headband":
		var tm2 := TorusMesh.new()
		tm2.inner_radius = hr * 0.98
		tm2.outer_radius = hr * 1.12
		tm2.rings = 16
		tm2.ring_segments = 4
		_mesh(j["head"], tm2, _mat(hcol, 0, _kind_of(hl, K.METAL)), hc + Vector3(0, hr * 0.32, 0), Vector3(-8, 0, 0))
	# 망토: 어깨에서 등 뒤로 퍼져 무릎 위까지
	var cl: Dictionary = look.get("cloak_look", {})
	if not cl.is_empty() or look.get("cloak", false):
		var ccol := Color(str(cl.get("color", "#3e2f4a")))
		var cm := CylinderMesh.new()
		cm.top_radius = sh * 0.95
		cm.bottom_radius = sh * 1.35
		cm.height = torso + leg * 0.5
		cm.radial_segments = 12
		var cmi := _mesh(j["chest"], cm, _mat(ccol, 0, K.CLOTH), Vector3(0, torso - cm.height * 0.5, -depth - 0.6), Vector3(-7, 0, 0), Vector3(1, 1, 0.3))
		cmi.name = "cloak"
		_box(j["chest"], Vector3(sh * 2.0, 1.2, depth * 2.0 + 1.0), _mat(ccol.darkened(0.12), 0, K.CLOTH), Vector3(0, torso - 0.4, 0))  # 어깨 덮개 깃
	# 손: 장갑(손 덮개) · 건틀릿(크고 쇠, 팔뚝 끝까지) · 팔찌(팔뚝 띠)
	var hd: Dictionary = look.get("hands_look", {})
	var hshape2 := str(hd.get("shape", "gloves" if look.get("gloves", false) else ""))
	if hshape2 != "":
		var gcol := Color(str(hd.get("color", "#4a3424")))
		var gk := _kind_of(hd, K.LEATHER)
		for sd: String in ["r", "l"]:
			if hshape2 == "bracers":
				_shell("elbow_" + sd, ar * 0.88 + 0.6, arm * 0.2, _mat(gcol, 0, gk), arm * 0.18)
			else:
				_ball(j["hand_" + sd], ar * (1.3 if hshape2 == "gauntlets" else 1.15), _mat(gcol, 0, gk), Vector3(0, -0.6, 0.2))
				if hshape2 == "gauntlets":
					_shell("elbow_" + sd, ar * 0.88 + 0.8, arm * 0.16, _mat(gcol.darkened(0.08), 0, gk), arm * 0.28)
	# 발: 장화(정강이 아래 반 + 발)
	var ft: Dictionary = look.get("feet_look", {})
	if not ft.is_empty() or look.get("boots", false):
		var bcol := Color(str(ft.get("color", "#3a2a1e")))
		for sd: String in ["r", "l"]:
			_shell("knee_" + sd, lr * 0.85 + 0.8, shin * 0.45, _mat(bcol, 0, K.LEATHER), shin * 0.5)
			_box(j["foot_" + sd], Vector3(lr * 1.6 + 1.0, lr * 0.9 + 0.8, lr * 2.6 + 1.0), _mat(bcol.darkened(0.1), 0, K.LEATHER), Vector3(0, -lr * 0.45, lr * 0.6))
	else:
		for sd: String in ["r", "l"]:  # 기본 신(장화 아이템이 없을 때): 발만 덮는 가죽 신
			_box(j["foot_" + sd], Vector3(lr * 1.6 + 0.6, lr * 0.9 + 0.5, lr * 2.6 + 0.6), _mat(Color("#2e241c"), 0, K.LEATHER), Vector3(0, -lr * 0.45, lr * 0.6))
	# 무기: 오른손(활은 왼손 — 활 동작이 왼팔로 겨눈다), 보조 손·방패는 왼손
	var w: Dictionary = look.get("weapon", {})
	var o: Dictionary = look.get("offhand", {})
	if not w.is_empty():
		_build_weapon(w, j["hand_l"] if str(w.get("shape", "")) == "bow" else j["hand_r"], str(w.get("shape", "")) == "bow")
	if not o.is_empty():
		_build_weapon(o, j["hand_l"], true)


## 쥔 각(손 관절 x 회전 도 — 손의 +y는 팔꿈치 쪽, +z는 손등 앞): 120 = 칼끝이 앞으로 살짝 아래(편하게 든 칼),
## 180 = 팔을 곧게 이은 방향(휘두를 때 동작 키 weapon_r·weapon_l로), 0~12 = 팔 따라 곧추선 활·지팡이·창.
const GRIP := {"default": 120.0, "bow": 0.0, "staff": 10.0, "spear": 10.0, "sling": 170.0}


## 무기 하나: 손 관절에 붙인다. 축(+y)이 칼끝, 쥔 각은 GRIP(동작이 weapon_r·weapon_l 키로 손목을 꺾는다).
## 부품 틀은 무기 종류의 shape(칼·도끼·둔기·망치·곤봉·창·지팡이·활·석궁·총·투석구·방패), 모습은 아이템 외형 값(Cutout.item_look —
## blade 날·머리 색, trim 코등이·쇠붙이, grip 손잡이·자루, rune 날 빛줄, glow, width 굵기, guard, curve, head)으로 — 같은 종류라도 아이템마다 다르게 보인다.
func _build_weapon(w: Dictionary, hand: Node3D, left: bool) -> void:
	var shape := str(w.get("shape", ""))
	var c := Color(str(w.get("color", "#c8ccd2")))
	var L := float(w.get("length", 40)) * WEAPON_K
	var wd := float(w.get("width", 1.0))
	var g := _joint("weapon_l" if left else "weapon_r", hand, Vector3((1.0 if left else -1.0) * 0.6, -0.8, 0.8))
	# 두손 쥐기: 두손 무기, 또는 양손 겸용인데 보조 손이 비었을 때(활·석궁·총은 제 동작). 왼손이 쥘 자리 = grip2(무기 좌표)
	var two: bool = not left and shape not in ["bow", "crossbow", "gun", "sling"] and (bool(w.get("two_handed", false)) or (bool(w.get("versatile", false)) and look.get("offhand", {}).is_empty()))
	if shape != "shield":
		g.rotation_degrees = Vector3(float(GRIP.get(shape, GRIP["default"])), 0, 0)
	g.set_meta("rest", g.rotation)
	g.set_meta("shape", shape)
	var out := 1.0 if left else -1.0  # 몸 바깥쪽(x)
	var steel_c := Color(Cutout.material_color("mat_steel")).darkened(0.12)
	var glow := str(w.get("glow", ""))
	var blade_c := Color(glow) if glow != "" else Color(str(w.get("blade", steel_c.to_html())))
	var blade := _mat(blade_c, 0, K.METAL if glow == "" else K.SKIN)
	var trim := _mat(Color(str(w.get("trim", "#8a6a3a"))), 0, K.METAL)
	var dark := _mat(blade_c.darkened(0.4), 0, K.METAL)
	var grip_c := Color(str(w.get("grip", "#5e4028" if shape in ["axe", "hammer", "spear", "staff", "mace"] else "#3a2618")))
	var grip := _mat(grip_c, 0, K.WOOD if shape in ["axe", "hammer", "spear", "staff", "club"] else K.LEATHER)
	var rune := str(w.get("rune", ""))
	match shape:
		"shield":
			var sm := CylinderMesh.new()  # 둥근 방패: 팔뚝 바깥에 세워 앞을 막는다
			sm.top_radius = 5.6
			sm.bottom_radius = 5.6
			sm.height = 1.0
			sm.radial_segments = 16
			_mesh(g, sm, _mat(c, 0, _kind_of(w, K.WOOD)), Vector3(1.4, 2.6, 0.6), Vector3(90, 0, 75))
			_ball(g, 1.4, trim if w.has("trim") else _mat(steel_c, 0, K.METAL), Vector3(2.0, 2.6, 0.8))
			var rim := TorusMesh.new()
			rim.inner_radius = 5.2
			rim.outer_radius = 6.0
			rim.rings = 16
			rim.ring_segments = 4
			_mesh(g, rim, trim if w.has("trim") else _mat(steel_c.darkened(0.35), 0, K.METAL), Vector3(1.4, 2.6, 0.6), Vector3(90, 0, 75))
		"sword", "dagger":
			var bw := 3.0 * wd
			var bl := L * (0.75 if shape == "dagger" else 1.0)
			var hilt := 5.6 if two else 3.0
			_rod(g, -hilt + 1.2, 1.2, 1.0, grip)  # 손잡이
			_ball(g, 0.95, trim, Vector3(0, -hilt + 1.0, 0))  # 칼자루 끝
			if two:
				g.set_meta("grip2", Vector3(0, -hilt + 2.2, 0))
			match str(w.get("guard", "cross")):
				"cup":
					var cup := SphereMesh.new()
					cup.radius = 1.9
					cup.height = 1.9
					cup.is_hemisphere = true
					_mesh(g, cup, trim, Vector3(0, 1.4, 0), Vector3(180, 0, 0))
				"bar":
					_box(g, Vector3(2.6, 1.0, 1.5), trim, Vector3(0, 1.4, 0))
				"wide":
					_box(g, Vector3(bw * 2.6, 1.3, 1.8), trim, Vector3(0, 1.4, 0))
					_ball(g, 0.8, trim, Vector3(bw * 1.3, 1.4, 0))
					_ball(g, 0.8, trim, Vector3(-bw * 1.3, 1.4, 0))
				"none":
					pass
				_:
					_box(g, Vector3(bw * 2.0, 1.3, 1.8), trim, Vector3(0, 1.4, 0))
			var curve := float(w.get("curve", 0.0))
			var segs := 5 if curve > 0.0 else 1
			var p := Vector3(0, 1.9, 0)
			var ang := 0.0
			for i in segs:
				var seg := bl / float(segs)
				ang += curve * (6.0 + i * 8.0) * out
				var dir := Vector3(-sin(deg_to_rad(ang)), cos(deg_to_rad(ang)), 0)
				_box(g, Vector3(bw * (1.0 - i * 0.06 * curve), seg + (0.4 if segs > 1 else 0.0), 1.3), blade, p + dir * seg * 0.5, Vector3(0, 0, ang))
				if rune != "" or segs == 1:
					_box(g, Vector3(0.6, seg * 0.85, 1.45), _mat(Color(rune), 4) if rune != "" else _mat(blade_c.darkened(0.25), 0, K.METAL), p + dir * seg * 0.45, Vector3(0, 0, ang))  # 피홈·날 빛줄
				p += dir * seg
			_cone(g, bw * 0.55, bw * 1.1, blade, p + Vector3(0, bw * 0.5, 0) if segs == 1 else p, Vector3(0, 0, ang))  # 칼끝
		"axe", "hammer", "mace":
			_rod(g, -(L * 0.32 if two else L * 0.12), L * 0.95, 1.2 * clampf(wd, 0.8, 1.3), grip)  # 자루
			_ball(g, 0.95, dark, Vector3(0, -(L * 0.32 if two else L * 0.12), 0))
			var head := str(w.get("head", "single" if shape == "axe" else ("hammer" if shape == "hammer" else "flanged")))
			var y := L * 0.88
			match head:
				"single", "double":
					var bw2 := (L * 0.36 + 1.6) * wd
					var bh := (L * 0.32 + 1.4) * wd
					_axe_head(g, bw2, bh, y, out, blade, dark, rune)
					if head == "double":
						_axe_head(g, bw2, bh, y, -out, blade, dark, rune)
					_box(g, Vector3(1.9, 1.7, 1.7), trim if w.has("trim") else dark, Vector3(0, y, 0))
				"pick":
					_box(g, Vector3(L * 0.5, 1.3, 1.3), blade, Vector3(out * L * 0.22, y, 0), Vector3(0, 0, out * 12.0))
					_box(g, Vector3(1.8, 1.8, 1.8), dark, Vector3(-out * 1.0, y, 0))
				"hammer", "maul":
					var hw := (2.8 + L * 0.06) * wd
					_box(g, Vector3(hw * (1.6 if head == "maul" else 1.2), hw, hw), blade, Vector3(out * hw * 0.3, y, 0))
					if head != "maul":
						_cone(g, hw * 0.4, hw * 1.1, dark, Vector3(-out * hw * 0.85, y, 0), Vector3(0, 0, -out * 90.0))
					_box(g, Vector3(hw * 1.3, 0.5, hw * 1.1), trim if w.has("trim") else dark, Vector3(out * hw * 0.3, y + hw * 0.5, 0))
				"spiked", "flail":
					var mr := (2.8 + L * 0.09) * wd
					var hc := Vector3(0, y, 0)
					if head == "flail":
						for i in 3:
							_ball(g, 0.6, dark, Vector3(out * (0.6 + i * 0.9), L * 0.95 - i * 1.2, 0))
						hc = Vector3(out * 3.2, L * 0.95 - 4.4, 0)
					_ball(g, mr, blade, hc)
					for k3: Vector3 in [Vector3.RIGHT, Vector3.LEFT, Vector3.UP, Vector3.DOWN, Vector3.BACK, Vector3.FORWARD]:
						_cone(g, 0.6, 1.8, dark, hc + k3 * mr * 0.95, _cone_rot(k3))
				_:  # 철퇴: 쇠뭉치 + 날개
					var mr2 := (2.8 + L * 0.09) * wd
					_ball(g, mr2, blade, Vector3(0, y, 0))
					for a2: float in [0.0, 45.0, 90.0, 135.0]:
						_box(g, Vector3(mr2 * 2.6, mr2 * 1.5, 0.9), blade, Vector3(0, y, 0), Vector3(0, a2, 0))
					if rune != "":
						_box(g, Vector3(mr2 * 2.1, 0.6, mr2 * 2.1), _mat(Color(rune), 4), Vector3(0, y, 0))
			if two:
				g.set_meta("grip2", Vector3(0, -L * 0.26, 0))
		"club":
			var cm2 := CylinderMesh.new()  # 곤봉: 끝으로 갈수록 굵은 나무 + 옹이
			cm2.top_radius = (1.9 + L * 0.04) * wd
			cm2.bottom_radius = 0.8
			cm2.height = L * 1.05
			cm2.radial_segments = 8
			_mesh(g, cm2, _mat(Color(str(w.get("grip", "#6a4a2e"))), 0, K.WOOD), Vector3(0, L * 0.42 - (L * 0.3 if two else 0.0), 0))
			_ball(g, cm2.top_radius * 0.5, _mat(Color("#4e3420"), 0, K.WOOD), Vector3(out * cm2.top_radius * 0.8, L * 0.7, 0.4))
			if two:
				g.set_meta("grip2", Vector3(0, -L * 0.28, 0))
		"spear":
			var head2 := str(w.get("head", "leaf"))
			var len := L * {"spike": 1.5, "cone": 1.4}.get(head2, 1.25 if two else 1.1) as float
			var butt := -len * 0.42  # 손은 자루 중간쯤
			var top := len * 0.58
			_rod(g, butt, top, 1.0 if head2 != "cone" else 1.4, grip)
			_ball(g, 0.8, dark, Vector3(0, butt, 0))
			if two:
				g.set_meta("grip2", Vector3(0, butt * 0.6, 0))
			match head2:
				"glaive":
					_box(g, Vector3(2.6 * wd, 6.0, 1.0), blade, Vector3(out * 0.6, top + 3.0, 0), Vector3(0, 0, out * 10.0))
					_cone(g, 1.3, 2.4, blade, Vector3(out * 1.0, top + 6.8, 0), Vector3(0, 0, out * 10.0))
				"halberd":
					_cone(g, 0.9, 4.0, blade, Vector3(0, top + 2.0, 0))
					_axe_head(g, 3.6 * wd, 4.0 * wd, top - 0.5, out, blade, dark, rune)
					_cone(g, 0.6, 2.2, dark, Vector3(-out * 1.4, top - 0.5, 0), Vector3(0, 0, out * 90.0))
				"cone":
					_cone(g, 1.9, 7.0, blade, Vector3(0, top + 3.5, 0))
					var gd := CylinderMesh.new()
					gd.top_radius = 0.9
					gd.bottom_radius = 2.4
					gd.height = 2.4
					_mesh(g, gd, trim, Vector3(0, 1.6, 0))
				"spike":
					_cone(g, 0.9, 4.0, blade, Vector3(0, top + 2.0, 0))
				"trident":
					for x: float in [-1.6, 0.0, 1.6]:
						_cone(g, 0.55, 3.4 if x == 0.0 else 2.8, blade, Vector3(x, top + 2.0, 0))
					_box(g, Vector3(4.0, 0.9, 0.9), blade, Vector3(0, top + 0.4, 0))
				_:  # 나뭇잎 날
					var lw := 2.4 * wd
					_box(g, Vector3(lw, 5.0, 1.1), blade, Vector3(0, top + 2.5, 0))
					_cone(g, lw * 0.55, 2.4, blade, Vector3(0, top + 6.2, 0))
					if rune != "":
						_box(g, Vector3(0.5, 4.2, 1.25), _mat(Color(rune), 4), Vector3(0, top + 2.5, 0))
			_box(g, Vector3(1.0, 1.2, 1.0), trim if w.has("trim") else dark, Vector3(0, top + 0.1, 0))
		"staff":
			_rod(g, -L * 0.45, L * 1.0, 1.2, _mat(Color(str(w.get("grip", "#6a4a2e"))), 0, K.WOOD))
			for y2: float in [-L * 0.45, L * 0.98]:
				_rod(g, y2 - 0.6, y2 + 0.6, 1.55, trim if w.has("trim") else _mat(Color("#7a6a50"), 0, K.METAL))  # 쇠 테
			if rune != "":
				_ball(g, 1.2, _mat(Color(rune), 4), Vector3(0, L * 1.05, 0))
			if two:
				g.set_meta("grip2", Vector3(0, L * 0.35, 0))
		"bow":
			var bm := _mat(Color(str(w.get("grip", c.darkened(0.1).to_html()))), 0, K.WOOD)
			for i in 7:
				var u := (float(i) - 3.0) / 3.0
				_box(g, Vector3(1.3, L * 0.18, 1.3), bm, Vector3(0, u * L * 0.45, (1.0 - u * u) * 3.0), Vector3(-u * 38.0, 0, 0))
			_box(g, Vector3(1.6, 2.0, 1.6), trim if w.has("trim") else _mat(Color("#3a2618"), 0, K.LEATHER), Vector3(0, 0, 3.0))
			_box(g, Vector3(1.0, L * 0.92, 1.0), _mat(Color(0.82, 0.78, 0.7), 4), Vector3(0, 0, 0))  # 시위: 1도트 굵기(더 가늘면 점선처럼 끊김)
		"crossbow":
			_box(g, Vector3(1.6, L * 0.75, 1.8), _mat(Color(str(w.get("grip", c.to_html()))), 0, K.WOOD), Vector3(0, L * 0.3, 0))
			_box(g, Vector3(L * 0.75, 1.2, 1.2), trim if w.has("trim") else dark, Vector3(0, L * 0.6, 0))
			_box(g, Vector3(L * 0.75, 1.0, 1.0), _mat(Color(0.82, 0.78, 0.7), 4), Vector3(0, L * 0.5, -0.6))
		"gun":
			_rod(g, 0.0, L * 0.95, 0.8, dark)
			_box(g, Vector3(1.8, 5.0, 2.2), _mat(Color("#5e4028"), 0, K.WOOD), Vector3(0, 0.0, -0.6))
		"sling":
			_rod(g, -L * 0.35, 0.0, 0.5, grip)
			_ball(g, 1.0, grip, Vector3(0, -L * 0.35, 0))
		_:
			_rod(g, 0.0, L * 0.6, 0.9, _mat(c))
	if two and shape in ["spear", "staff"]:
		g.set_meta("pole", true)  # 두손 장대 무기: 서 있기·걷기에서 곧추세워 든다
	if two and not g.has_meta("grip2"):
		g.set_meta("grip2", Vector3(0, -L * 0.26, 0))
	var rar := str(w.get("rarity", "common"))
	if RARITY_GEM.has(rar) and rar != "common" and shape not in ["shield", "bow", "crossbow", "gun", "sling"]:
		_ball(g, 0.9, _mat(RARITY_GEM[rar], 4), Vector3(0, 0.0, 1.0))  # 마법 무기: 등급 색 보석(손잡이 앞)


## 무기 크기(무기 길이 px → 인형 단위) — 몸에 비해 작대기처럼 보이지 않게
const WEAPON_K := 0.42
## 마법 무기 등급 보석 색
const RARITY_GEM := preload("res://scenes/ui/ui_style.gd").RARITY_COL  # 단일 출처(검토 P2-12)


func _rod(g: Node3D, y0: float, y1: float, r: float, m: Material) -> void:
	var cm := CylinderMesh.new()
	cm.top_radius = r
	cm.bottom_radius = r
	cm.height = absf(y1 - y0)
	cm.radial_segments = 8
	cm.rings = 1
	_mesh(g, cm, m, Vector3(0, (y0 + y1) * 0.5, 0))


func _cone_rot(dir: Vector3) -> Vector3:
	if dir == Vector3.UP:
		return Vector3.ZERO
	if dir == Vector3.DOWN:
		return Vector3(180, 0, 0)
	if dir == Vector3.RIGHT:
		return Vector3(0, 0, -90)
	if dir == Vector3.LEFT:
		return Vector3(0, 0, 90)
	return Vector3(90 if dir == Vector3.BACK else -90, 0, 0)


## 도끼날: 자루에서 바깥쪽으로 넓어지는 쐐기 + 벼린 날 끝(rune이면 날 끝이 빛 색)
func _axe_head(g: Node3D, bw: float, bh: float, y: float, side: float, blade: Material, dark: Material, rune: String) -> void:
	_box(g, Vector3(bw, bh * 0.7, 1.5), blade, Vector3(side * bw * 0.5, y, 0))
	_box(g, Vector3(bw * 0.4, bh, 1.4), blade, Vector3(side * bw * 0.85, y, 0))
	_box(g, Vector3(0.7, bh * 1.02, 1.55), _mat(Color(rune), 4) if rune != "" else _mat(Color(0.86, 0.86, 0.84), 0, K.METAL), Vector3(side * (bw + 0.1), y, 0))
	_box(g, Vector3(bw * 0.5, 0.5, 1.6), dark, Vector3(side * bw * 0.3, y - bh * 0.32, 0))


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
		q = str(tt)
	return "%s|%s|%s|%.4f|%d" % [nm, q, str(t >= length), _yaw(name, t), facing]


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
			j["hips"].position += v
		elif j.has(id):
			j[id].rotation = Vector3(deg_to_rad(v.x), deg_to_rad(v.y), deg_to_rad(v.z))
	if carry:  # 장대: 오른손으로 몸 옆에 곧게 짚고(지팡이처럼), 왼팔은 보통 서 있기·걷기 그대로
		j["shoulder_r"].rotation = Vector3(deg_to_rad(-8.0), 0, deg_to_rad(-10.0))
		j["elbow_r"].rotation = Vector3(deg_to_rad(-40.0), 0, 0)
		_hold_2h(POLE_CARRY_TILT)
	elif two and name in ["idle", "walk"]:
		_hold_2h(IDLE_2H_TILT)
	# 두손 무기: 왼손이 무기 자루(grip2)를 쥐게 왼팔을 맞춘다(서 있기·걷기·근접 공격)
	if two and not carry and (name in ["idle", "walk"] or name.begins_with("attack_")) and name != "attack_ranged":
		_ik_arm("l", _rel(j["weapon_r"]) * Vector3(j["weapon_r"].get_meta("grip2")))
	_posture(name)


## 몬스터 자세(2026-12-05 — 사람과 다르게 보이게): hunch = 상체를 숙이고 고개는 들어 앞을 봄(트롤·구울·좀비), arms_forward = 서 있기·걷기에서 두 팔을 앞으로(좀비)
func _posture(name: String) -> void:
	var hunch := float(look.get("hunch", 0.0))
	if hunch != 0.0 and name != "down" and name != "rise":
		j["chest"].rotation.x += deg_to_rad(hunch)
		j["neck"].rotation.x -= deg_to_rad(hunch * 0.7)
	if look.get("arms_forward", false) and name in ["idle", "walk"]:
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
	return name in ["idle", "walk"] and j.has("weapon_r") and j["weapon_r"].has_meta("pole") and j["weapon_r"].has_meta("grip2")


## 오른손 무기를 세운다(칼끝 = 무기 +y) — 원하는 방향을 몸 좌표로 정한 뒤 손 관절 아래 무기 각을 거꾸로 셈
func _hold_2h(tilt: Vector2) -> void:
	var rb := _rel(root).basis.orthonormalized()
	var xr := rb.inverse() * Vector3.RIGHT  # 화면 가로(세계 x)를 몸 좌표로
	xr = Vector3(xr.x, 0, xr.z).normalized()
	# 몸 좌표: +z 앞, -x 캐릭터 오른쪽(무기 쪽). 각 기울기를 화면 가로에 투영한 만큼만
	var k := tilt.x * Vector3(-1, 0, 0).dot(xr) + tilt.y * Vector3(0, 0, 1).dot(xr)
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
func _ik_arm(sd: String, target: Vector3) -> void:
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
	var pole := Vector3(side * 0.6, -0.6, -0.5).normalized()  # 팔꿈치가 향할 쪽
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
