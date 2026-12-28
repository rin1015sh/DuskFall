extends RefCounted
## 짐승 동작(2026-12-24 비주얼 개편): 머리 종류(art.doll.anatomy.skull)·몸 모양마다 공격 몸짓이 다르고, 몸집이 클수록 덜 흔들린다.
##   공격: bite 물고 흔들기 · pounce 덮치기 · swipe 일어서 앞발 휘두르기 · gore 들이받기 · hooves 앞발굽 내려찍기 · snap 목을 뻗어 물기 · fangs 앞다리 들고 독니 · peck 쪼기 · reach 정령 팔
##   같은 공격을 잇달아 하거나 치명타면 ALT(크게 하는 몸짓). 맞는 순간은 모두 0.26초(Vfx.SWING_HIT).
##   피격: hit 움찔 · hit_heavy 비틀거리며 물러남 · 쓰러짐: down · down_fly 날아가 구름
## 값은 rig._rot(관절, 도)로 적고, 몸 이동·기울기는 돌려주는 값으로: {off, rx(앞이 아래로 +), head(끄덕 +), roll, squash}

const META := {
	"idle": {"length": 1.6, "loop": true}, "walk": {"length": 0.6, "loop": true}, "run": {"length": 0.46, "loop": true},
	"attack": {"length": 0.62, "loop": false}, "attack_heavy": {"length": 0.8, "loop": false}, "attack_ranged": {"length": 0.85, "loop": false},
	"cast": {"length": 0.7, "loop": false}, "breath": {"length": 1.1, "loop": false},
	"hit": {"length": 0.35, "loop": false}, "hit_heavy": {"length": 0.6, "loop": false}, "dodge": {"length": 0.42, "loop": false},
	"jump": {"length": 0.6, "loop": false}, "down": {"length": 0.5, "loop": false, "hold": true}, "down_fly": {"length": 0.75, "loop": false, "hold": true},
	"rise": {"length": 0.5, "loop": false},
}
const ATTACK := {"canine": "bite", "badger": "bite", "saurian": "bite", "dragon": "snap", "feline": "pounce", "lion": "pounce", "bear": "swipe",
	"boar": "gore", "bovine": "gore", "equine": "hooves", "spider": "fangs", "bird": "peck", "worm": "snap", "vortex": "reach", "ooze": "slam", "frog": "snap", "beak": "peck", "husk": "bite"}
const ALT := {"bite": "pounce", "snap": "swipe", "pounce": "swipe", "swipe": "bite", "gore": "hooves", "hooves": "gore", "fangs": "fangs", "peck": "peck", "reach": "reach", "slam": "slam"}
const HIT_AT := 0.26


static func style(r: Node3D) -> String:
	var kind: String = r.body_kind
	if kind == "dragon":
		return "snap"
	if kind == "quad":
		kind = str((r.look.get("anatomy", {}) as Dictionary).get("skull", "canine"))
	return ATTACK.get(kind, "bite")


## a~b에서 0 → 1, b~c에서 1 → 0
static func bump(u: float, a: float, b: float, c: float) -> float:
	if u <= a or u >= c:
		return 0.0
	return smoothstep(a, b, u) if u < b else 1.0 - smoothstep(b, c, u)


## 뒷다리로 일어섬(deg > 0): 몸은 앞이 들리고 뒷다리는 땅을 디딘 채. 돌려주는 값 = 몸을 올릴 높이
static func _rear(r: Node3D, deg: float) -> float:
	for leg: String in ["leg_br", "leg_bl"]:
		r._rot(leg, deg)
	return r._d("len", 22) * 0.33 * sin(deg_to_rad(deg))


static func frame(r: Node3D, nm: String, u: float, t: float, base_y: float) -> Dictionary:
	var o := {"off": Vector3.ZERO, "rx": 0.0, "head": 0.0, "roll": 0.0, "squash": 0.0}
	# 큰 짐승은 덜 밀린다(보통 1 · 큼 0.7 · 거대 0.5)
	var give := clampf(1.25 / maxf(r._k(), 0.8), 0.45, 1.2)
	match nm:
		"walk":
			var ph := u * TAU
			o["off"].y = absf(sin(ph * 2.0)) * 0.5
			o["roll"] = sin(ph) * (2.5 if r._k() > 1.5 else 1.0)
			o["head"] = sin(ph * 2.0) * 3.0
			r._gait(ph)
			r._sway(ph, 10.0)
			r._flap(ph * 2.0, 14.0)
		"run":
			_run(r, o, u)
		"attack", "attack_heavy":
			var s := style(r)
			if nm == "attack_heavy":
				s = ALT[s]
			_attack(r, o, s, t, float(META[nm]["length"]), 1.35 if nm == "attack_heavy" else 1.0)
		"attack_ranged":
			var k1 := bump(u, 0.0, 0.45, 0.6)
			var k2 := bump(u, 0.5, 0.62, 1.0)
			o["off"].z = -1.5 * k1 + 2.0 * k2
			o["rx"] = 10.0 * k1 - 4.0 * k2
			o["head"] = -35.0 * k1 + 20.0 * k2
			r._flap(u * TAU * 2.0, 30.0 * k1)
		"breath":  # 숨결: 숨을 들이켜 가슴·목을 뒤로 젖혔다가(~0.38초 = vfx_monster.BREATH_RELEASE) 목을 앞으로 뻗어 내뿜으며 버팀
			var k1 := bump(u, 0.0, 0.3, 0.36)
			var k2 := bump(u, 0.3, 0.38, 0.85)
			o["off"] = Vector3(0, 1.0 * k1, -2.0 * k1 + 1.5 * k2)
			o["rx"] = -12.0 * k1 + 5.0 * k2
			o["head"] = -30.0 * k1 + 14.0 * k2 + sin(t * 40.0) * 2.0 * k2
			r._rot("neck", -22.0 * k1 + 24.0 * k2)
			_brace(r, 14.0 * k2)
			r._flap(u * TAU * 2.0, 30.0 * k1 + 10.0 * k2)
		"cast":  # 포효: 고개를 치켜들고 떤다
			var k := bump(u, 0.0, 0.4, 1.0)
			o["rx"] = -14.0 * k
			o["off"].y = 1.5 * k
			o["head"] = -28.0 * k + sin(t * 45.0) * 3.0 * k
			_brace(r, 10.0 * k)
			r._flap(u * TAU * 3.0, 35.0 * k)
		"hit":  # 움찔: 맞은 자리에서 몸이 움츠러들고 고개가 젖혀진다
			var k := bump(u, 0.0, 0.22, 1.0)
			o["off"] = Vector3(0, -0.8 * k, -2.4 * k * give)
			o["rx"] = -7.0 * k * give
			o["head"] = -24.0 * k
			o["roll"] = 6.0 * k * give
			_crouch(r, 10.0 * k)
		"hit_heavy":  # 비틀: 옆으로 크게 밀렸다가 다리를 벌려 버티고 고개를 턴다
			var k := bump(u, 0.0, 0.18, 0.7)
			var k2 := bump(u, 0.4, 0.6, 1.0)
			o["off"] = Vector3(2.0 * k * give, -1.6 * k - 0.8 * k2, -5.0 * bump(u, 0.0, 0.3, 1.0) * give)
			o["rx"] = -14.0 * k * give + 5.0 * k2
			o["roll"] = 18.0 * k * give - 6.0 * k2
			o["head"] = -34.0 * k + 14.0 * k2
			r._rot("neck", -10.0 * k, sin(t * 38.0) * 14.0 * k2)
			_brace(r, 18.0 * k)
			r._sway(t * 14.0, 16.0 * (1.0 - u))
			r._flap(t * 22.0, 30.0 * k)
		"dodge":
			var k := bump(u, 0.0, 0.35, 1.0)
			o["off"] = Vector3(4.0 * k, 1.5 * sin(u * PI), -1.5 * k)
			o["roll"] = -8.0 * k
			_crouch(r, 14.0 * k)
		"jump":
			var k := sin(u * PI)
			o["off"].y = 8.0 * k
			o["rx"] = -10.0 * k * (1.0 - u) + 8.0 * k * u
			r._tuck(k)
			r._flap(u * TAU * 3.0, 40.0 * k)
		"down":
			var pre := bump(u, 0.0, 0.25, 0.6)
			_fallen(r, o, smoothstep(0.1, 0.72, u), base_y)
			o["head"] -= 25.0 * pre
			o["off"].y += 0.8 * bump(u, 0.7, 0.82, 1.0)  # 땅에 닿아 한 번 튐
		"down_fly":  # 큰 한 방: 뒤로 떠올라 날아가 떨어진다
			var arc := sin(clampf(u / 0.55, 0.0, 1.0) * PI)
			_fallen(r, o, smoothstep(0.0, 0.55, u), base_y)
			o["off"] += Vector3(0, 7.0 * arc * give, -7.0 * bump(u, 0.0, 0.4, 1.0) * give)
			o["off"].y += 1.6 * bump(u, 0.58, 0.7, 0.85)
			o["head"] -= 30.0 * arc
		"rise":
			_fallen(r, o, 1.0 - smoothstep(0.0, 0.8, u), base_y)
	return o


## 쓰러진 모습 k(0 서 있음 → 1 누움): 짐승은 옆으로, 거미는 뒤집혀 다리를 오므리고, 정령은 주저앉아 퍼지고, 벌레는 머리를 떨군다
static func _fallen(r: Node3D, o: Dictionary, k: float, base_y: float) -> void:
	match r.body_kind:
		"spider":
			o["roll"] = 172.0 * k
			o["off"].y = -base_y * 0.2 * k + 3.0 * sin(k * PI)
			for side: String in ["r", "l"]:
				var sg := -1.0 if side == "r" else 1.0
				for i in 4:
					r._rot("up_%s%d" % [side, i], 0, 0, sg * 26.0 * k)
					r._rot("kn_%s%d" % [side, i], 0, 0, -sg * 44.0 * k)
		"ooze":
			o["squash"] = 0.6 * k
		"vortex":
			o["squash"] = 0.72 * k
			o["head"] = 30.0 * k
		"worm":
			o["roll"] = 38.0 * k
			o["head"] = 42.0 * k
			o["off"].y = -base_y * 0.3 * k
		_:
			o["roll"] = 84.0 * k
			o["off"].y = -base_y * 0.55 * k
			o["head"] = 14.0 * k
			r._rot("neck", 16.0 * k)
			r._rot("tail", 24.0 * k)
			# 위쪽 다리는 앞으로, 아래쪽 다리는 접혀 엇갈린다
			for q: Array in [["fr", -30.0, 40.0], ["fl", -8.0, 20.0], ["br", 26.0, -24.0], ["bl", 8.0, -10.0]]:
				r._rot("leg_" + q[0], float(q[1]) * k)
				r._rot("knee_" + q[0], float(q[2]) * k)


## 질주: 네발은 앞발·뒷발이 짝지어 모였다 뻗고 등이 출렁인다. 두 발·거미는 걷기를 크게.
static func _run(r: Node3D, o: Dictionary, u: float) -> void:
	var ph := u * TAU
	if not r.j.has("leg_fr"):
		r._gait(ph)
		o["off"].y = absf(sin(ph)) * 1.6
		o["rx"] = 6.0
		r._sway(ph, 14.0)
		return
	var gather := sin(ph)  # +1 다리를 뻗음 · -1 모음
	for q: Array in [["fr", 0.0], ["fl", 0.35]]:
		var g := sin(ph + float(q[1]))
		r._rot("leg_" + q[0], -44.0 * g)
		r._rot("knee_" + q[0], 46.0 * maxf(0.0, -g))
	for q: Array in [["br", 0.0], ["bl", 0.35]]:
		var g := sin(ph + float(q[1]) - 0.25)
		r._rot("leg_" + q[0], 40.0 * g)
		r._rot("knee_" + q[0], -30.0 * maxf(0.0, -g))
	o["off"].y = 1.8 * maxf(0.0, gather) + 0.6
	o["rx"] = 7.0 * cos(ph)
	o["head"] = -8.0 * cos(ph)
	r._rot("neck", 12.0)
	r._rot("tail", 14.0 + 10.0 * sin(ph))
	r._flap(ph, 16.0)


## 다리를 벌려 버팀
static func _brace(r: Node3D, deg: float) -> void:
	for q: Array in [["leg_fr", -1.0, -1.0], ["leg_fl", -1.0, 1.0], ["leg_br", 1.0, -1.0], ["leg_bl", 1.0, 1.0]]:
		r._rot(q[0], deg * float(q[1]) * 0.6, 0, deg * float(q[2]) * 0.5)


## 네 다리를 굽혀 웅크림
static func _crouch(r: Node3D, deg: float) -> void:
	for leg: String in ["fr", "fl"]:
		r._rot("leg_" + leg, deg)
		r._rot("knee_" + leg, -deg * 1.8)
	for leg: String in ["br", "bl"]:
		r._rot("leg_" + leg, -deg)
		r._rot("knee_" + leg, deg * 1.8)


## 공격: 준비(0 → 0.17초) → 내지름(0.17 → 0.26초 접촉) → 버팀·되돌아옴
static func _attack(r: Node3D, o: Dictionary, s: String, t: float, len: float, amp: float) -> void:
	var k1 := bump(t, 0.0, 0.16, 0.25)
	var k2 := bump(t, 0.15, HIT_AT, len)
	var hold := bump(t, HIT_AT - 0.02, HIT_AT + 0.04, len * 0.8)
	r._flap(t * 20.0, 26.0 * k2)
	match s:
		"bite":
			o["off"] = Vector3(0, -1.2 * k1, -2.5 * k1 + 5.0 * k2) * amp
			o["rx"] = 5.0 * k1 - 4.0 * k2
			o["head"] = -26.0 * k1 + 12.0 * k2
			r._rot("neck", -16.0 * k1 + 20.0 * k2, sin(t * 48.0) * 12.0 * hold)  # 물고 좌우로 턴다
			_crouch(r, 12.0 * k1)
			for q: Array in [["leg_fr", -26.0], ["leg_fl", -14.0], ["leg_br", 20.0], ["leg_bl", 12.0]]:
				if k2 > k1:
					r._rot(q[0], float(q[1]) * k2)
			r._rot("arm_r", -30.0 * k2)
			r._rot("arm_l", -30.0 * k2)
			r._rot("tail", -14.0 * k1 + 16.0 * k2)
		"pounce":
			var lift := bump(t, 0.12, 0.2, 0.34)
			o["off"] = Vector3(0, -2.4 * k1 + 3.5 * lift, -3.0 * k1 + 6.5 * k2) * amp
			o["rx"] = 6.0 * k1 - 20.0 * lift + 6.0 * hold
			o["head"] = -10.0 * k1 + 18.0 * k2
			_crouch(r, 20.0 * k1)
			if k2 > k1:
				for leg: String in ["fr", "fl"]:
					r._rot("leg_" + leg, -62.0 * k2 + 26.0 * hold)
					r._rot("knee_" + leg, 24.0 * lift)
				for leg: String in ["br", "bl"]:
					r._rot("leg_" + leg, 34.0 * k2)
			r._rot("tail", 22.0 * k2)
		"swipe":
			var up := bump(t, 0.0, 0.17, 0.34)
			var deg := 34.0 * up * amp
			o["rx"] = -deg + 7.0 * hold
			o["off"] = Vector3(0, _rear(r, deg) - 1.0 * hold, -1.5 * k1 + 3.5 * k2)
			o["head"] = 20.0 * up + 6.0 * hold
			o["roll"] = 10.0 * k1 - 12.0 * k2
			r._rot("leg_fr", -95.0 * k1 - 48.0 * k2, 0, -34.0 * k1 + 40.0 * k2)
			r._rot("knee_fr", 40.0 * k1)
			r._rot("leg_fl", -34.0 * up)
			r._rot("knee_fl", 44.0 * up)
		"gore":
			var toss := bump(t, 0.22, 0.32, len)
			o["off"] = Vector3(0, -0.8 * k1, -3.5 * k1 + 7.0 * k2) * amp
			o["rx"] = 6.0 * k1 + 3.0 * k2 - 9.0 * toss
			o["head"] = 34.0 * k1 + 26.0 * k2 - 58.0 * toss
			r._rot("neck", 22.0 * maxf(k1, k2) - 26.0 * toss)
			r._rot("leg_fr", 30.0 * k1 - 30.0 * k2)
			r._rot("knee_fr", -40.0 * k1)
			r._rot("leg_fl", -20.0 * k2)
			r._rot("leg_br", 30.0 * k2)
			r._rot("leg_bl", 22.0 * k2)
		"hooves":
			var up := bump(t, 0.0, 0.17, 0.29)
			var deg := 40.0 * up * amp
			o["rx"] = -deg + 6.0 * hold
			o["off"] = Vector3(0, _rear(r, deg) - 1.5 * hold, 3.0 * k2)
			o["head"] = 22.0 * up + 10.0 * hold
			for q: Array in [["fr", 1.0], ["fl", 0.7]]:
				r._rot("leg_" + q[0], -58.0 * up * float(q[1]) - 12.0 * hold)
				r._rot("knee_" + q[0], 62.0 * up * float(q[1]))
		"snap":
			o["off"] = Vector3(0, 0.6 * k1, -2.0 * k1 + 4.0 * k2) * amp
			o["rx"] = -8.0 * k1 + 5.0 * k2
			o["head"] = -8.0 * k1 + 4.0 * k2
			r._rot("neck", -36.0 * k1 + 32.0 * k2, 8.0 * sin(t * 30.0) * hold)
			_brace(r, 12.0 * k2)
			r._rot("tail", -10.0 * k1 + 10.0 * k2, 0, 18.0 * k2)
		"fangs":
			o["off"] = Vector3(0, 2.0 * k1 - 1.0 * k2, -2.0 * k1 + 5.0 * k2) * amp
			o["rx"] = -24.0 * k1 + 14.0 * k2
			for side: String in ["r", "l"]:
				var sg := -1.0 if side == "r" else 1.0
				for i in 2:
					r._rot("up_%s%d" % [side, i], 0, 0, sg * (34.0 - i * 14.0) * k1 - sg * 10.0 * k2)
					r._rot("yaw_%s%d" % [side, i], 0, -sg * (18.0 * k1 + 22.0 * k2))
					r._rot("kn_%s%d" % [side, i], 0, 0, sg * 46.0 * k1)
		"slam":  # 무른 몸: 웅크렸다가 앞으로 솟구쳐 덮친다
			o["off"] = Vector3(0, 3.0 * bump(t, 0.1, 0.2, 0.3), -2.0 * k1 + 7.0 * k2) * amp
			o["squash"] = 0.28 * k1 - 0.2 * bump(t, 0.12, 0.2, 0.3) + 0.22 * hold
			o["rx"] = 12.0 * k2
		"peck":
			o["off"] = Vector3(0, 2.0 * k1 + 1.0 * k2, 5.0 * k2)
			o["rx"] = -20.0 * k1 + 34.0 * k2
			o["head"] = -10.0 * k1 + 20.0 * k2
			for sx: float in [-1.0, 1.0]:
				r._rot("wing_" + ("r" if sx < 0 else "l"), 0, 0, sx * (70.0 * maxf(k1, k2) + sin(t * 50.0) * 20.0 * k2))
		_:  # reach: 정령이 몸을 뒤로 젖혔다 두 팔을 내지른다(팔은 _vortex_pose)
			o["off"] = Vector3(0, 0.0, -2.0 * k1 + 4.0 * k2) * amp
			o["rx"] = 12.0 * k1 - 26.0 * k2
