extends "res://scenes/battle/doll_rig.gd"
## 짐승·괴물 인형(2026-12-05): 사람 인형(doll_rig)과 같은 창구·카메라·음영(doll.gdshader)·안쪽 선을 쓰고 몸 모양만 다르다.
## 모습 body(몬스터 데이터 art.doll):
##   quad   — 네발(늑대·곰·고양이·멧돼지·소·말), front_legs "legs"(기본)·"none"(와이번 — 날개가 앞다리)·"arms"(두 발 도마뱀 — 짧은 팔)
##   ooze — 무른 몸(점액·젤라틴·궤짝·도깨비불·촉수 기둥, beast_more.gd)
##   spider — 거미(가슴·배 둘, 다리 여덟)   bird — 새(둥근 몸·날개·부리)   vortex — 정령 소용돌이 기둥   worm — 마디 긴 몸(다리 줄)
## 치수 shape(보통 크기 도트 — 몬스터 크기 배율은 actor_view가 곱한다): 몸 길이 len·굵기 girth·다리 leg·목 neck·머리 head_r·주둥이 snout·꼬리 tail 등.
## 부위 extras: ears_pointed·ears_round·mane·horns·horns_side·tusks·fangs·spines·wings·tail_tuft·beak·tufts·hump·eyes_glow·mandibles.
## 동작은 키 표 대신 코드로(시간 → 관절 각, 12fps로 끊어 도트 장면처럼): idle·walk·attack(물기·덮치기)·attack_ranged(숨결)·cast(앞발 들기)·hit·dodge·jump·down·rise.

const Body := preload("res://scenes/battle/beast_body.gd")  # 몸·머리 모양(종류별)
const BEAST_FPS := 12.0
const BEAST_CANVAS := Vector2(128, 104)
const Dragon := preload("res://scenes/battle/dragon_body.gd")  # 용(2026-12-28)
const Moves := preload("res://scenes/battle/beast_moves.gd")  # 동작(종류별 공격·피격·쓰러짐)
const ANIM_META := Moves.META
const DEFAULTS := {
	"quad": {"len": 22.0, "girth": 5.5, "leg": 11.0, "leg_r": 1.8, "neck": 6.0, "neck_r": 2.6, "neck_tilt": 50.0, "head_r": 4.0, "snout": 4.0,
		"tail": 12.0, "tail_r": 1.2, "tail_tilt": -115.0, "wing": 0.0},
	"spider": {"len": 12.0, "girth": 5.0, "leg": 8.0, "leg_r": 1.2, "head_r": 3.2, "abdomen": 7.0},
	"bird": {"len": 8.0, "girth": 4.0, "leg": 4.0, "leg_r": 0.6, "head_r": 3.2, "wing": 9.0, "tail": 5.0},
	"vortex": {"len": 26.0, "girth": 9.5, "head_r": 4.5, "arm": 11.0, "arm_r": 2.0},
	"worm": {"len": 40.0, "girth": 5.0, "seg": 8.0, "head_r": 5.5, "leg": 3.5, "lift": 8.0},
	"ooze": {"len": 14.0, "girth": 10.0},
	"dragon": {"len": 32.0, "girth": 7.5, "leg": 13.0, "neck": 26.0, "head_r": 4.6, "snout": 9.0, "tail": 42.0, "wing": 40.0, "rise": 9.0},
}

var body_kind := "quad"
var _top := 30.0
var _swings := 0


func _canvas() -> Vector2:
	return Dragon.canvas(self) if body_kind == "dragon" else BEAST_CANVAS


func canvas_px() -> Vector2i:
	var k := _k()
	var c := _canvas()
	return Vector2i(int(ceil(c.x * k * 0.5)) * 2, int(ceil(c.y * k)))


func foot_px() -> float:
	return roundf((58.0 if body_kind == "dragon" else FOOT) * _k())


func height_px() -> float:
	return _top * cos(deg_to_rad(PITCH)) * _k() / dot


func anims() -> Dictionary:
	return ANIM_META


## 용은 똑바로 앞·뒤를 보면 긴 몸이 한 점에 겹친다 — 조금 틀어 목과 꼬리를 보인다
func _yaw(name: String, t: float) -> float:
	return super(name, t) + (0.5 if body_kind == "dragon" and facing in [0, 3] else 0.0)


func has_anim(name: String) -> bool:
	if name == "run" and not body_kind in ["quad", "spider", "dragon"]:
		return false
	return ANIM_META.has(_anim_name(name))


static func _anim_name(name: String) -> String:
	if name.begins_with("attack_") and not name in ["attack_ranged", "attack_heavy"]:
		return "attack"
	if name in ["hit_crit", "hit_back"]:
		return "hit_heavy" if name == "hit_crit" else "hit"
	if name == "shove" or name == "attack_melee":
		return "attack"
	if name == "cast_point":
		return "attack_ranged"
	return name


func play(name: String) -> void:
	var nm := _anim_name(name)
	if nm == "attack":  # 잇달아 때리거나 힘을 실은 한 방(치명타)이면 다른 몸짓
		_swings += 1
		if force > 1.0 or _swings % 3 == 0:
			nm = "attack_heavy"
	super.play(nm)


func apply_look(lk: Dictionary) -> void:
	if not look.is_empty() and str(look.get("key", "")) == str(lk.get("key", "")):
		return
	look = lk
	body_kind = str(lk.get("body", "quad"))
	tpl = {}
	dims = (DEFAULTS.get(body_kind, DEFAULTS["quad"]) as Dictionary).duplicate()
	var sh: Dictionary = lk.get("shape", {})
	for key: String in sh:
		dims[key] = float(sh[key])
	_build()


func _jr(name: String, parent: Node3D, pos: Vector3, rest_deg := Vector3.ZERO) -> Node3D:
	var n := _joint(name, parent, pos)
	var r := Vector3(deg_to_rad(rest_deg.x), deg_to_rad(rest_deg.y), deg_to_rad(rest_deg.z))
	_rest[name] = r
	n.rotation = r
	return n


## 관절 기준 +y로 뻗는 막대(캡슐)
func _up_bar(parent: Node3D, r: float, len: float, m: Material, r_end := -1.0) -> void:
	var cm := CapsuleMesh.new()
	cm.radius = r
	cm.height = len + r * 2.0
	cm.radial_segments = 10
	cm.rings = 3
	var mi := _mesh(parent, cm, m, Vector3(0, len * 0.5, 0))
	if r_end > 0.0:
		mi.scale = Vector3(1.0, 1.0, 1.0)


func _skin_kind() -> int:
	return {"metal": K.METAL, "stone": K.CLOTH, "leather": K.LEATHER, "hair": K.HAIR, "fur": K.HAIR, "wood": K.WOOD}.get(str(look.get("skin_kind", "")), K.SKIN)


# ---------- 만들기 ----------

func _build_body() -> void:
	_rest.clear()
	match body_kind:
		"spider":
			Body.spider(self)
		"bird":
			Body.bird(self)
		"vortex":
			Body.vortex(self)
		"worm":
			Body.worm(self)
		"ooze":
			Body.More.ooze(self)
		"dragon":
			Dragon.build(self)
		_:
			Body.quad(self)


func _cols() -> Array:
	var skin := Color(str(look.get("skin", "#7a6a58")))
	var belly := Color(str(look.get("skin2", skin.lightened(0.18).to_html())))
	var hair := Color(str(look.get("hair", skin.darkened(0.25).to_html())))
	if hair.a < 0.01:
		hair = skin.darkened(0.2)
	return [skin, belly, hair]


# ---------- 동작(코드) ----------

func _pose_key(name: String, t: float) -> String:
	var nm := name if ANIM_META.has(name) else "idle"
	var a: Dictionary = ANIM_META[nm]
	var length := float(a["length"])
	var tt := fmod(t, length) if a["loop"] else minf(t, length)
	var b := _Dots.beat(tt / length) if nm == "idle" and body_kind != "vortex" else int(floorf(tt * BEAST_FPS + 0.0001))
	return "%s|%d|%d|%.2f|%d" % [nm, b, facing, turn_off(), Aloft.beat(t) if aloft else -1]


func pose(name: String, t: float) -> void:
	if not on_screen:  # 화면 밖은 그리지 않는다(doll_rig.on_screen)
		return
	var sig := _pose_key(name, t)
	if sig == _pose_sig:
		return
	_pose_sig = sig
	var vp := get_viewport()
	if vp is SubViewport and (vp as SubViewport).render_target_update_mode != SubViewport.UPDATE_ALWAYS:
		(vp as SubViewport).render_target_update_mode = SubViewport.UPDATE_ONCE
	var nm := name if ANIM_META.has(name) else "idle"
	var a: Dictionary = ANIM_META[nm]
	var length := float(a["length"])
	var tt := fmod(t, length) if a["loop"] else minf(t, length)
	var u0 := tt / length  # 박자로 끊기 전(서 있기 부위 박자용)
	tt = floorf(tt * BEAST_FPS + 0.0001) / BEAST_FPS
	var u := clampf(tt / length, 0.0, 1.0)
	for n: String in j:
		(j[n] as Node3D).rotation = _rest.get(n, Vector3.ZERO)
	_Dots.reset(self)
	root.rotation = Vector3(0, deg_to_rad(Facing8.yaw(facing)) + turn_off(), 0)
	var body: Node3D = j["body"]
	body.position = Vector3(0, body.position.y, 0)
	var base_y := _base_y()
	body.position.y = base_y
	body.scale = Vector3.ONE
	var fr: Dictionary = Moves.frame(self, nm, u, tt, base_y)
	var off: Vector3 = fr["off"]  # 몸 이동(앞 +z·위 +y)
	var rx: float = fr["rx"]  # 몸 기울기(앞이 위로 = 음수)
	var head_x: float = fr["head"]
	var roll: float = fr["roll"]
	var sq: float = fr["squash"]  # 정령이 주저앉아 퍼짐
	body.scale = Vector3(1.0 + sq * 0.6, 1.0 - sq, 1.0 + sq * 0.6)
	body.position += off
	if body_kind == "vortex":
		_vortex_pose(u, nm, rx)
		body.rotation = Vector3(deg_to_rad(-rx * 0.5), 0, deg_to_rad(roll))
	elif body_kind == "ooze":
		Body.More.ooze_pose(self, nm, u, head_x)
		body.rotation = Vector3(deg_to_rad(rx), 0, deg_to_rad(roll))
	elif body_kind == "worm":
		_worm_pose(u, nm, head_x)
		body.rotation.z = deg_to_rad(roll)
	else:
		body.rotation = _rest.get("body", Vector3.ZERO) + Vector3(deg_to_rad(rx), 0, deg_to_rad(roll))
		if j.has("head"):
			j["head"].rotation = _rest.get("head", Vector3.ZERO) + Vector3(deg_to_rad(head_x), 0, 0)
	if body_kind == "dragon":
		Dragon.pose(self, nm, u, aloft)
	if nm == "idle" and body_kind != "vortex":  # 소용돌이 정령은 몸 자체가 도는 기둥이라 그대로 돈다
		_Dots.beast_idle(self, u0)
	if aloft:
		Aloft.pose(self, nm, t)
	Face.place(self, nm)
	if batch != null:
		batch.sync()


func _base_y() -> float:
	match body_kind:
		"spider":
			return _d("leg", 8) * 0.7
		"bird":
			return _d("leg", 4) + _d("girth", 4) * 0.8
		"vortex", "ooze":
			return 0.0
		"worm":
			return _d("girth", 5)
	return _d("leg", 11)


## a~b에서 0 → 1, b~c에서 1 → 0(부드럽게)
static func _bump(u: float, a: float, b: float, c: float) -> float:
	if u <= a or u >= c:
		return 0.0
	if u < b:
		return smoothstep(a, b, u)
	return 1.0 - smoothstep(b, c, u)


func _rot(name: String, dx: float, dy := 0.0, dz := 0.0) -> void:
	if j.has(name):
		j[name].rotation = _rest.get(name, Vector3.ZERO) + Vector3(deg_to_rad(dx), deg_to_rad(dy), deg_to_rad(dz))


func _sway(ph: float, amp: float) -> void:
	_rot("tail", 0, 0, sin(ph) * amp)
	_rot("tail2", 0, 0, sin(ph - 0.8) * amp * 1.3)


func _flap(ph: float, amp: float) -> void:
	if amp <= 0.0:
		return
	for sx: float in [-1.0, 1.0]:
		var nm := "wing_" + ("r" if sx < 0 else "l")
		if j.has(nm):
			var r: Vector3 = _rest[nm]
			j[nm].rotation = r + Vector3(0, 0, deg_to_rad(sx * sin(ph) * amp))


## 걷기: 네발은 대각 다리끼리(앞오른·뒤왼 / 앞왼·뒤오른), 두 발은 번갈아, 거미는 네 쌍이 엇갈리게, 새는 깡충
func _gait(ph: float) -> void:
	match body_kind:
		"spider":
			for side: String in ["r", "l"]:
				for i in 4:
					var p := ph + (PI if (i % 2 == 0) == (side == "r") else 0.0)
					var sgn := -1.0 if side == "r" else 1.0
					_rot("yaw_%s%d" % [side, i], 0, sin(p) * 12.0 * -sgn, 0)
					_rot("up_%s%d" % [side, i], 0, 0, -sgn * maxf(0.0, sin(p + PI * 0.5)) * 14.0)
		"bird":
			j["body"].position.y += absf(sin(ph)) * 1.5
		_:
			var amp := 26.0
			var pairs := {"fr": 0.0, "bl": 0.0, "fl": PI, "br": PI}
			if not j.has("leg_fr"):
				pairs = {"br": 0.0, "bl": PI}
			for leg: String in pairs:
				var p: float = ph + float(pairs[leg])
				_rot("leg_" + leg, sin(p) * amp)
				_rot("knee_" + leg, maxf(0.0, -cos(p)) * -30.0 if leg.begins_with("f") else maxf(0.0, cos(p)) * 30.0)


func _tuck(k: float) -> void:
	for leg: String in ["fr", "fl"]:
		_rot("leg_" + leg, -35.0 * k)
		_rot("knee_" + leg, 60.0 * k)
	for leg: String in ["br", "bl"]:
		_rot("leg_" + leg, 35.0 * k)
		_rot("knee_" + leg, -50.0 * k)


## 정령: 마디가 비틀며 일렁인다(얼굴은 늘 앞을 본다)
func _vortex_pose(u: float, nm: String, rx: float) -> void:
	var ph := u * TAU * (2.0 if nm == "walk" else 1.0)
	for i in 5:
		_rot("seg_%d" % i, sin(ph + float(i) * 0.9) * 5.0 + (rx * 0.15 if i > 2 else 0.0), sin(ph - float(i) * 0.8) * 12.0, cos(ph + float(i) * 0.9) * 4.0)
	var reach := 0.0
	if nm.begins_with("attack") and nm != "attack_ranged":
		reach = _bump(u, 0.15, 0.42, 0.9)
	elif nm in ["attack_ranged", "cast"]:
		reach = _bump(u, 0.1, 0.5, 1.0)
	_rot("arm_r", -70.0 * reach + sin(ph) * 8.0)
	_rot("arm_l", -70.0 * reach - sin(ph) * 8.0)


func _worm_pose(u: float, nm: String, head_x: float) -> void:
	var ph := u * TAU * (2.0 if nm == "walk" else 1.0)
	var amp := 14.0 if nm == "walk" else (0.0 if nm == "idle" else 5.0)
	for i in int(_d("seg", 8)):
		_rot("seg_%d" % i, 0, sin(ph - float(i) * 0.9) * amp, 0)
	_rot("head", head_x * 1.2, sin(ph) * amp * 0.6, 0)
