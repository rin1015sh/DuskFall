extends RefCounted
## 인형 활(2026-12-13 — doll_weapon에서 떼어 냄): 활대·시위·화살 모양과 시위 당기기.
## 좌표: 무기 관절(왼손) 원점 = 줌통(손이 쥐는 자리), +y = 위 끝, +z = 배(과녁 쪽으로 휜 쪽), 시위는 뒤(-z).
## 옛 활은 원점이 시위라 손이 시위를 쥐고 줌통이 손 앞 3에 떠 있었다(손과 활이 어긋나 보임).
## 시위는 위·아래 두 토막 — 당기면 오른손(깍지) 자리로 꺾인다. 당기는 정도는 동작 키 draw [x = 0 시위 제자리 ~ 1 턱밑, y > 0.5 = 놓음].

const K_WOOD := 5  # doll_rig.K.WOOD
const K_LEATHER := 2
const BOW_K := 1.2  # 활 크기 배율(다른 무기보다 크게 — 몸에 묻히지 않게)
const LIMB_W := 2.0  # 활대 굵기(도트 2개 — 1.3·1.6이면 끊겨 보임)
const BELLY := 0.12  # 배 깊이 = 길이 × 이 값(끝이 줌통보다 이만큼 뒤)
const CANT := 14.0  # 쏠 때 활을 바깥으로 눕히는 각(도) — 앞모습에서도 활대 선이 비스듬히 보이게
const SCREEN_CHEAT := 45.0  # 앞·뒤로 쏠 때 활 면을 화면 쪽으로 돌리는 각(도)
const ARROW_K := 0.62  # 화살 길이 = 활 길이 × 이 값
const FOLLOW := 1.3  # 놓은 뒤 손이 따라 빠지는 거리(당김 길이 배) — 동작 키 draw x와 같게
const FOLLOW_OUT := 3.0  # 놓은 뒤 손이 바깥으로 벌어지는 거리(도트)
const FOLLOW_BACK := 3.0  # 놓은 뒤 손이 과녁 반대로 더 빠지는 거리(도트) — 깍지 자리가 가슴이라 앞모습에서 몸 가운데에 머물지 않게
const AIM_TURN := 50.0  # 앞·뒤로 쏠 때 몸을 트는 각(도)
const STRING_PX := 1.0  # 시위 화면 굵기(화소)
const DRAW_K := 0.4  # 가득 당긴 길이 = 활 길이 × 이 값(실제 활 비율 — 더 당기면 손이 어깨 뒤로 가 몸에 묻힌다)
const ELBOW_POLE := Vector3(0.25, 0.0, -1.0)  # 당기는 팔꿈치: 몸 뒤로 곧게(가슴 좌표 — 옆모습에서 팔이 꺾이지 않게)
const ANCHOR_DROP := 3.0  # 깍지 자리: 어깨선에서 아래로(도트) — 가슴
const ANCHOR_KEEP := 0.7  # 깍지 자리가 과녁선에서 떨어진 만큼 남기는 비율(1 = 그대로 가슴, 0 = 과녁선 위)


static func build(r: Node3D, g: Node3D, w: Dictionary, L0: float, m: Dictionary, form: Dictionary, has_trim: bool, c: Color) -> float:
	var L := L0 * BOW_K
	var belly := L * BELLY
	var bm: Material = r._mat(Color(str(w.get("grip", c.darkened(0.1).to_html()))).lightened(0.18), 0, K_WOOD)
	for i in 7:  # 활대 일곱 토막: 가운데(줌통)가 원점, 끝으로 갈수록 뒤(-z)로 휨
		var u := (float(i) - 3.0) / 3.0
		r._box(g, Vector3(LIMB_W, L * 0.18, LIMB_W), bm, Vector3(0, u * L * 0.45, -u * u * belly), Vector3(-rad_to_deg(atan(2.0 * u * belly / (L * 0.45))), 0, 0))  # 토막 기울기 = 곡선 기울기
	r._box(g, Vector3(LIMB_W + 0.4, 2.6, LIMB_W + 0.4), m["trim"] if has_trim else r._mat(Color("#3a2618"), 0, K_LEATHER), Vector3.ZERO)  # 줌통 감개
	var ex := Node3D.new()  # 형태 부품(끝 모양 — 옛 좌표는 시위 = 0, 끝 z 0.4)
	ex.position = Vector3(0, 0, -belly - 0.4)
	g.add_child(ex)
	preload("res://scenes/battle/doll_parts.gd").bow_extras(r, ex, form, L, m, bm)
	var sm: Material = r._mat(Color(0.86, 0.82, 0.74), 4)
	var tip := Vector3(0, L * 0.5, -belly * 1.05)
	var parts := {}
	for nm: String in ["string_a", "string_b"]:
		var n := Node3D.new()
		n.name = nm
		g.add_child(n)
		r._box(n, Vector3(1.0, 1.0, 1.0), sm, Vector3(0, 0.5, 0))  # 1×1×1 — _set_string이 화면 1화소 굵기·길이로 늘림
		parts[nm] = n
	var arrow := Node3D.new()
	arrow.name = "nocked_arrow"
	g.add_child(arrow)
	var al := L * ARROW_K
	r._box(arrow, Vector3(0.9, al, 0.9), r._mat(Color("#c9b08a"), 0, K_WOOD), Vector3(0, al * 0.5, 0))
	r._cone(arrow, 0.9, 2.2, r._mat(Color("#d8dce2"), 0, 3), Vector3(0, al + 1.0, 0))
	r._box(arrow, Vector3(1.6, 2.4, 0.4), r._mat(Color("#e8e0d0"), 0, K_LEATHER), Vector3(0, 1.4, 0))  # 깃
	arrow.visible = false
	parts["arrow"] = arrow
	g.set_meta("bow", {"tip": tip, "nock": Vector3(0, 0, -belly), "arrow_len": al, "parts": parts})
	g.set_meta("len", L)
	return L


## 시위 두 토막을 끝 → 깍지 자리(활 좌표)로. 카메라를 보는 띠로, 화면 굵기는 늘 1화소(인형 창 1화소 = 세계 1단위 —
## 몸 배율로 나눔). 비스듬한 줄은 띠 굵기를 cos만큼 줄여 줄마다 1화소만 칠해지게(45°면 0.71 — 1이면 계단이 2화소로 뭉친다).
static func _set_string(r: Node3D, g: Node3D, nock: Vector3) -> void:
	var b: Dictionary = g.get_meta("bow")
	var tip: Vector3 = b["tip"]
	var gt: Transform3D = r._rel(g)
	var cam: Camera3D = r.get("cam")
	var cb: Basis = r._rel(cam).basis.orthonormalized() if cam != null else Basis.IDENTITY  # 인형 창 카메라(인형 좌표 = 창 화소)
	var cx: Vector3 = cb.x
	var cy: Vector3 = cb.y
	var view: Vector3 = cb.z
	var nw: Vector3 = gt * nock
	var inv := gt.affine_inverse()
	for k in 2:
		var n: Node3D = b["parts"]["string_a" if k == 0 else "string_b"]
		var aw: Vector3 = gt * Vector3(tip.x, tip.y * (1.0 if k == 0 else -1.0), tip.z)
		var d := aw - nw
		var ds := Vector2(d.dot(cx), d.dot(cy))
		var w := STRING_PX * (maxf(absf(ds.x), absf(ds.y)) / maxf(ds.length(), 0.001))  # 화면 굵기 1화소(비스듬하면 cos만큼)
		var across := d.cross(view)
		across = cx if across.length() < 0.001 else across.normalized()
		var t := Transform3D(Basis(across * w, d, view * 0.3), nw)
		n.transform = inv * t


## 활 쏘기 몸 틀기(doll_rig._yaw): 카메라 쪽·먼 쪽으로 쏘면(앞·뒷모습) 당기는 팔이 몸에 가려 안 보인다 —
## draw 키가 있는 동작에서 활을 든 동안 몸을 AIM_TURN만큼 틀어 3/4 모습으로(옆모습은 그대로). 화살은 과녁으로 날아간다(그림만).
static func aim_turn(r: Node3D, name: String, t: float, base: float) -> float:
	var a: Dictionary = r.anims().get(name, {})
	var keys: Dictionary = a.get("keys", {})
	if not keys.has("draw") or bow_node(r) == null:
		return 0.0
	var length := float(a.get("length", 1.0))
	var tt := minf(t, length)
	var w := clampf(minf(tt / 0.15, (length - tt) / 0.15), 0.0, 1.0)  # 들 때 틀고 끝에 돌아옴
	var s2 := sin(2.0 * base)  # 옆모습(±90°) 쪽으로 튼다 — 대각선은 가까운 옆모습으로, 정면·정뒤(0)는 활 쥔 손이 화면 바깥으로(+)
	var sg := 1.0 if absf(s2) < 0.01 else signf(s2)
	return deg_to_rad(AIM_TURN) * w * absf(cos(base)) * sg


## 활 g(왼손 무기 관절 아래 마디 — doll_weapon의 g)
static func bow_node(r: Node3D) -> Node3D:
	var w: Node3D = r.j.get("weapon_l")
	if w == null or str(w.get_meta("shape", "")) != "bow":
		return null
	for ch: Node in w.get_children():
		if ch is Node3D and ch.has_meta("bow"):
			return ch
	return w if w.has_meta("bow") else null


## 시위 당기기(doll_rig.pose 끝 — 동작 키 draw): 활을 과녁 쪽(가슴에서 왼손으로)으로 곧추(CANT만큼 바깥으로 눕혀) 세우고,
## 오른손을 IK로 시위 제자리 → 턱밑(draw 1) → 놓으면 더 뒤로(따라 빠짐). 시위는 손까지 꺾이고 화살은 놓기 전까지 보인다.
## draw 키가 없는 동작이면 시위를 곧게 펴고 화살을 숨긴다. 당기는 중이면 true.
static func draw(r: Node3D, keys: Dictionary, tt: float, step: bool) -> bool:
	var g := bow_node(r)
	if g == null:
		return false
	var b: Dictionary = g.get_meta("bow")
	var arrow: Node3D = b["parts"]["arrow"]
	var nock0: Vector3 = b["nock"]
	if not keys.has("draw"):
		_set_string(r, g, nock0)
		arrow.visible = false
		return false
	var dv: Vector3 = r._sample3(keys["draw"], tt, step)
	var amt := dv.x
	var released := dv.y > 0.5
	if amt <= 0.001 and not released:
		_set_string(r, g, nock0)
		arrow.visible = false
		return false
	var w: Node3D = g.get_parent()
	# 활 방향: 과녁 = 왼손이 뻗은 쪽(가슴 → 왼손), 위는 세계 위에서 바깥으로 CANT
	var grip: Vector3 = r._rel(w).origin
	var chest: Vector3 = r._rel(r.j["chest"]).origin
	var fwd := grip - chest
	fwd.y *= 0.3  # 거의 수평으로 겨눔
	fwd = fwd.normalized()
	# 카메라 쪽·먼 쪽으로 쏠 때는 활이 모로 서 선 하나로 보인다 — 활 면을 화면 쪽으로 최대 SCREEN_CHEAT만큼 돌린다
	# (시위·화살은 손까지 이어지니 어긋나 보이지 않는다)
	var toward := absf(fwd.z) / maxf(Vector2(fwd.x, fwd.z).length(), 0.001)
	var sx := signf(fwd.x) if absf(fwd.x) > 0.05 else (signf(grip.x - chest.x) if absf(grip.x - chest.x) > 0.3 else 1.0)
	var sz := 1.0 if fwd.z >= 0.0 else -1.0
	var cheat := minf(deg_to_rad(SCREEN_CHEAT) * toward, atan2(absf(fwd.z), absf(fwd.x)))  # 화면 가로축을 넘어가지 않게
	fwd = fwd.rotated(Vector3.UP, cheat * sx * sz)  # 늘 화면 가로축(가까운 옆) 쪽으로 — 몸을 튼 뒤에도 되돌리지 않는다
	var up := (Vector3.UP - fwd * fwd.dot(Vector3.UP)).normalized()
	var side := fwd.cross(up).normalized()  # 활 쥔 손 바깥(왼쪽) — 인형 방향과 상관없이 과녁 기준
	up = up.rotated(fwd, deg_to_rad(-CANT))
	var gb := Basis(up.cross(fwd).normalized(), up, fwd)
	var pb: Basis = r._rel(g.get_parent()).basis.orthonormalized()
	g.basis = pb.inverse() * gb  # g의 부모(무기 관절 w 또는 그 아래 마디) 기준
	var gt: Transform3D = r._rel(g)
	var nock_w: Vector3 = gt * nock0
	# 턱밑(깍지 자리): 머리 아래·오른쪽, 활 줄(과녁선) 위로 맞춤
	var head: Vector3 = r._rel(r.j["head"]).origin
	# 깍지 자리 = 가슴(사용자 2026-12-13): 두 어깨 가운데에서 ANCHOR_DROP 아래, 당기는 손 쪽으로 조금 — 팔꿈치가 몸 뒤로 곧게 빠진다
	var sh_mid: Vector3 = (r._rel(r.j["shoulder_l"]).origin + r._rel(r.j["shoulder_r"]).origin) * 0.5
	var anchor := sh_mid + Vector3(0, -ANCHOR_DROP, 0) - side * 1.0
	anchor = grip + fwd * fwd.dot(anchor - grip) + (anchor - grip - fwd * fwd.dot(anchor - grip)) * ANCHOR_KEEP  # 과녁선 쪽으로 조금 당김(시위가 활 면 안에)
	var pull := anchor - nock_w
	var full := minf(pull.length(), float(g.get_meta("len", 30.0)) * DRAW_K)  # 활 크기에 맞는 당김 길이
	var hand: Vector3 = nock_w + pull.normalized() * full * amt  # amt > 1(놓은 뒤 따라 빠짐)도 같은 줄로
	if released:  # 놓은 뒤: 손은 따라 빠진 자리(FOLLOW)에 머물다 amt가 줄며 동작 키 자세로 부드럽게 — 키 자세로 튀면 몸 뒤로 숨어 팔이 사라져 보였다
		# 따라 빠진 손: 턱밑에서 뒤로 조금 + 바깥(활 쥔 손 반대)·아래로 — 머리 뒤로 숨지 않게
		var follow: Vector3 = nock_w + pull.normalized() * full * FOLLOW - fwd * FOLLOW_BACK - side * FOLLOW_OUT + Vector3(0, -FOLLOW_OUT * 0.5, 0)
		var k := clampf(amt / FOLLOW, 0.0, 1.0)
		k = k * k * (3.0 - 2.0 * k)
		if k > 0.01:
			r._ik_arm("r", r._rel(r.j["hand_r"]).origin.lerp(follow, k), ELBOW_POLE)
		_set_string(r, g, nock0)
		arrow.visible = false
		return true
	r._ik_arm("r", hand, ELBOW_POLE)
	var hand_real: Vector3 = r._rel(r.j["hand_r"]).origin
	_set_string(r, g, nock0 if released else gt.affine_inverse() * hand_real)
	arrow.visible = not released and amt > 0.05
	if arrow.visible:
		var tail: Vector3 = gt.affine_inverse() * hand_real
		var dir := (Vector3.ZERO - tail)
		dir = Vector3(0, 0, 1) if dir.length() < 0.1 else dir.normalized()
		var ax := Vector3.RIGHT if absf(dir.x) < 0.9 else Vector3.UP
		ax = (ax - dir * dir.dot(ax)).normalized()
		arrow.transform = Transform3D(Basis(ax, dir, ax.cross(dir)), tail)
	return true
