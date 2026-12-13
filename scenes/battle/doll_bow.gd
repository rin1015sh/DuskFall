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
		r._box(n, Vector3(1.0, 1.0, 1.0), sm, Vector3(0, 0.5, 0))  # 길이 1 — 마디 크기로 늘림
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
	_set_string(g, Vector3(0, 0, -belly))
	return L


## 시위 두 토막을 끝 → 깍지 자리(활 좌표)로
static func _set_string(g: Node3D, nock: Vector3) -> void:
	var b: Dictionary = g.get_meta("bow")
	var tip: Vector3 = b["tip"]
	for k in 2:
		var n: Node3D = b["parts"]["string_a" if k == 0 else "string_b"]
		var a := Vector3(tip.x, tip.y * (1.0 if k == 0 else -1.0), tip.z)
		var d := a - nock
		var y := d.normalized()
		var x := Vector3.RIGHT if absf(y.dot(Vector3.RIGHT)) < 0.9 else Vector3.FORWARD
		x = (x - y * y.dot(x)).normalized()
		n.transform = Transform3D(Basis(x, y * d.length(), x.cross(y)), nock)  # 자기 y축만 늘림(Basis.scaled는 부모 축으로 늘린다)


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
		_set_string(g, nock0)
		arrow.visible = false
		return false
	var dv: Vector3 = r._sample3(keys["draw"], tt, step)
	var amt := dv.x
	var released := dv.y > 0.5
	if amt <= 0.001 and not released:
		_set_string(g, nock0)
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
	var sx := signf(grip.x - chest.x) if absf(grip.x - chest.x) > 0.3 else 1.0
	fwd = fwd.rotated(Vector3.UP, -deg_to_rad(SCREEN_CHEAT) * toward * sx)  # 앞·뒷모습 모두 같은 쪽(활 쥔 손 바깥)으로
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
	var anchor := head + Vector3(0, -2.5, 0) - side * 1.2
	anchor = grip + fwd * fwd.dot(anchor - grip) + (anchor - grip - fwd * fwd.dot(anchor - grip)) * 0.25  # 과녁선 가까이(시위가 활 면 안에)
	if released and amt < 1.0:  # 놓은 뒤 팔이 동작 키로 돌아오는 동안: 활은 겨눈 채, 시위는 곧게
		_set_string(g, nock0)
		arrow.visible = false
		return true
	var hand: Vector3 = nock_w.lerp(anchor, minf(amt, 1.0))
	if amt > 1.0:
		hand = anchor + (anchor - nock_w).normalized() * (amt - 1.0) * nock_w.distance_to(anchor)
	r._ik_arm("r", hand)
	var hand_real: Vector3 = r._rel(r.j["hand_r"]).origin
	_set_string(g, nock0 if released else gt.affine_inverse() * hand_real)
	arrow.visible = not released and amt > 0.05
	if arrow.visible:
		var tail: Vector3 = gt.affine_inverse() * hand_real
		var dir := (Vector3.ZERO - tail)
		dir = Vector3(0, 0, 1) if dir.length() < 0.1 else dir.normalized()
		var ax := Vector3.RIGHT if absf(dir.x) < 0.9 else Vector3.UP
		ax = (ax - dir * dir.dot(ax)).normalized()
		arrow.transform = Transform3D(Basis(ax, dir, ax.cross(dir)), tail)
	return true
