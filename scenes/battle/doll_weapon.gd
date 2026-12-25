extends RefCounted
## 인형 무기(doll_rig._build_gear에서 떼어 냄 2026-12-12): 손 관절에 무기 하나를 붙인다.
## 종류(shape·length·동작)는 cutout_looks, 모양·재질·색은 디자인(Cutout.item_look의 design ← data/rules/gear_designs.json)이 정한다.
## 모형은 gear_blades(칼)·gear_hafts(도끼·둔기)·gear_poles(장대·지팡이)·gear_bows(활·쇠뇌)·gear_shields(방패) — 도구 gear_kit.
## 좌표: 무기 관절 g의 +y = 칼끝, x = 칼 면(날은 -x), z = 두께. 실루엣이 보이는 면은 x-y.
## 떠 있는 장식·등급 보석·등급별 크기 배율은 없앴다(2026-12-25) — 등급은 디자인으로만 드러난다.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Design := preload("res://scripts/rules/gear_design.gd")
const Kit := preload("res://scenes/battle/gear_kit.gd")
const Blades := preload("res://scenes/battle/gear_blades.gd")
const Hafts := preload("res://scenes/battle/gear_hafts.gd")
const Poles := preload("res://scenes/battle/gear_poles.gd")
const Bows := preload("res://scenes/battle/gear_bows.gd")
const Shields := preload("res://scenes/battle/gear_shields.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서

## 쥔 각(손 관절 x 회전 도 — 손의 +y는 팔꿈치 쪽, +z는 손등 앞): 120 = 칼끝이 앞으로 살짝 아래(편하게 든 칼),
## 180 = 팔을 곧게 이은 방향(휘두를 때 동작 키 weapon_r·weapon_l로), 0~12 = 팔 따라 곧추선 활·지팡이·창.
const GRIP := {"default": 120.0, "bow": 0.0, "staff": 10.0, "spear": 10.0, "sling": 170.0}
## 무기 크기(무기 길이 px → 인형 단위) — 몸에 비해 작대기처럼 보이지 않게
const WEAPON_K := 0.42
## 도끼·둔기·창 머리 크기(인형 52도트 키에서 머리 모양이 읽히는 만큼)
const HEAD_K := 1.18
## 자기 축으로 돌려 붙이는 무기(도) — 활·석궁·총·방패는 제 면 그대로
const YAWED := ["sword", "dagger", "axe", "hammer", "mace", "club", "spear", "staff"]
const YAW := -45.0
## 날 재질(doll.gdshader kind 6 — 깨끗한 두 단 + 날 선)을 쓰는 무기
const EDGED := ["sword", "dagger", "axe", "spear"]

## 무기 재질 한 벌(디자인 색 → 인형 재질). gear_* 모형 파일들이 이 이름으로 꺼내 쓴다
static func materials(r: Node3D, d: Dictionary, wooden: bool, edged: bool) -> Dictionary:
	var c: Dictionary = d.get("c", {})
	var col := func(k: String, def: String) -> Color: return Design.color(str(c.get(k, def)))
	var blade: Color = col.call("blade", "steel")
	var fin := str(d.get("finish", "1"))
	var gem: Color = col.call("gem", "iron")
	var glow: Color = Design.color(str(c.get("glow", c.get("gem", "amber"))))
	var grip: Color = col.call("grip", "leather")
	return {
		"blade": r._mat(glow, 4) if fin == "glow" else (r._mat(blade, 0, K.BLADE, maxi(1, int(fin)), col.call("c2", "white")) if edged else r._mat(blade, 0, K.METAL)),
		"trim": r._mat(col.call("trim", "iron"), 0, K.METAL),
		"trim2": r._mat(Design.color(str(c.get("trim2", c.get("c2", c.get("trim", "iron"))))), 0, K.METAL),
		"dark": r._mat(Color("#2a2428"), 0, K.LEATHER),
		"grip": r._mat(grip, 0, K.WOOD if wooden else K.LEATHER),
		"wood": r._mat(grip, 0, K.WOOD),
		"cloth": r._mat(Design.color(str(c.get("cloth", c.get("c2", "maroon")))), 0, K.CLOTH),
		"gem": r._mat(gem, 0, K.METAL),
		"gem2": r._mat(col.call("gem2", "ruby"), 0, K.METAL), "gem3": r._mat(col.call("gem3", "amber"), 0, K.METAL), "gem4": r._mat(col.call("gem4", "aqua"), 0, K.METAL),
		"glow": r._mat(glow, 4),
		"bone": r._mat(col.call("bone", "bone"), 0, K.SKIN),
		"hole": r._mat(Color("#1a1418"), 4),
		"face": r._mat(blade, 0, K.METAL if str(d.get("facek", "")) == "metal" else K.WOOD),
		"riser": str(d.get("riser", "")),
	}


static func build(r: Node3D, w: Dictionary, hand: Node3D, left: bool) -> void:
	var shape := str(w.get("shape", ""))
	var d: Dictionary = w["design"] if w.has("design") else Design.from_look(w)
	var L := float(w.get("length", 40)) * WEAPON_K * float(d.get("len", 1.0))
	var wd := float(w.get("width", 1.0)) * float(d.get("w", 1.0))
	var hk := float(d.get("hk", 1.0)) * float(w.get("width", 1.0)) * HEAD_K
	var jw: Node3D = r._joint("weapon_l" if left else "weapon_r", hand, Vector3((1.0 if left else -1.0) * 0.6, -0.8, 0.8))
	# 근접 무기는 자기 축으로 45° 돌려 붙인다 — 날 면(x-y)이 앞모습·옆모습 모두에서 보이게. 왼손은 거울(날이 몸 바깥)
	var g := jw
	if shape in YAWED:
		g = Node3D.new()
		g.rotation_degrees = Vector3(0, YAW if not left else 180.0 - YAW, 0)
		jw.add_child(g)
	# 두손 쥐기: 두손 무기, 또는 양손 겸용인데 보조 손이 비었을 때(활·석궁·총은 제 동작). 왼손이 쥘 자리 = grip2(무기 좌표)
	var two: bool = not left and shape not in ["bow", "crossbow", "gun", "sling"] and (bool(w.get("two_handed", false)) or (bool(w.get("versatile", false)) and r.look.get("offhand", {}).is_empty()))
	if shape != "shield":
		jw.rotation_degrees = Vector3(float(GRIP.get(shape, GRIP["default"])), 0, 0)
	jw.set_meta("rest", jw.rotation)
	jw.set_meta("shape", shape)
	jw.set_meta("len", L)
	var m := materials(r, d, shape in ["axe", "hammer", "spear", "staff", "club"], shape in EDGED or shape in ["staff", "bow"])
	var pom := str(d.get("pommel", "ball"))
	match shape:
		"shield":
			_shield(r, g, d, m)
		"sword", "dagger":
			var bw := 3.0 * wd
			var bl := L * (0.75 if shape == "dagger" else 1.0)
			var hilt := 5.6 if two or bool(w.get("two_handed", false)) else 3.4
			Kit.rod(r, g, -hilt + 1.0, 1.4, 0.95, 0.9, m["grip"])  # 손잡이
			if hilt > 4.0:
				Kit.wraps(r, g, -hilt + 1.4, 0.8, 1.12, 3, m["trim2"] if d.has("wrap") else m["dark"])
			Blades.pommel(r, g, pom, -hilt + 0.9, m)
			Blades.blade(r, g, str(d.get("blade", "straight")), bl, bw, float(d.get("curve", 0.0)), m)
			Blades.guard(r, g, str(d.get("guard", "cross")), maxf(bw * 1.05, 2.5) * float(d.get("gw", 1.0)), m)
			if two:
				jw.set_meta("grip2", Vector3(0, -hilt + 2.2, 0))
		"axe", "hammer", "mace":
			var big: bool = bool(w.get("two_handed", false))
			var butt := -(L * 0.32 if two or big else L * 0.14)
			var y := L * 0.88
			Kit.rod(r, g, butt, y + 1.0, 1.0 * clampf(hk, 0.85, 1.25), 0.95 * clampf(hk, 0.85, 1.25), m["wood"] if shape != "mace" else m["dark"])  # 자루
			Kit.wraps(r, g, butt + 0.6, butt + (7.0 if big else 4.2), 1.2 * clampf(hk, 0.85, 1.2), 3, m["dark"] if shape != "mace" else m["grip"])
			Blades.pommel(r, g, pom, butt, m)
			if d.has("ball"):
				Hafts.flail(r, g, str(d["ball"]), y - 2.0, hk, m)
			elif shape == "axe":
				Hafts.axe_head(r, g, str(d.get("head", "bit")), y, hk, m)
			elif shape == "hammer":
				Hafts.hammer_head(r, g, str(d.get("head", "plain")), y, hk, m)
			else:
				Hafts.blunt_head(r, g, str(d.get("head", "flanged")), y, hk, m)
			if two:
				jw.set_meta("grip2", Vector3(0, -L * 0.26, 0))
		"club":
			var off := L * 0.3 if bool(w.get("two_handed", false)) else 0.0
			Hafts.club(r, g, str(d.get("head", "plain")), -L * 0.12 - off, L * 0.92 - off * 0.6, hk, m)
			if two:
				jw.set_meta("grip2", Vector3(0, -L * 0.28, 0))
		"spear":
			var long := bool(w.get("two_handed", false))
			var len := L * (1.12 if long else 1.1)
			var top := len * 0.58
			Kit.rod(r, g, -len * 0.42, top, 0.85, 0.85, m["wood"])
			Kit.wraps(r, g, -2.4, 2.4, 1.05, 3, m["dark"])
			Blades.pommel(r, g, pom, -len * 0.42, m)
			Poles.head(r, g, str(d.get("head", "leaf")), top, hk, m)
			if two:
				jw.set_meta("grip2", Vector3(0, -len * 0.25, 0))
		"staff":
			Kit.rod(r, g, -L * 0.45, L * 0.96, 0.95, 1.1, m["wood"])
			Kit.rod(r, g, -L * 0.45 - 0.8, -L * 0.45 + 1.0, 1.1, 1.35, m["trim"])  # 바닥 쇠
			Kit.wraps(r, g, -1.8, 1.8, 1.25, 3, m["dark"])
			Poles.top(r, g, str(d.get("top", "cap")), L * 0.96, m)
			if two:
				jw.set_meta("grip2", Vector3(0, L * 0.35, 0))
		"bow":
			jw.set_meta("len", preload("res://scenes/battle/doll_bow.gd").build(r, g, d, L, m))  # 활대·시위 두 토막·화살(doll_bow)
		"crossbow", "gun":
			Bows.crossbow(r, g, str(d.get("prod", "wood")), str(d.get("stock", "plain")), L, m)
		"sling":
			Kit.bend(r, g, [[0, 0, 0.45], [0.6, -L * 0.18, 0.4], [0.2, -L * 0.36, 0.45]], m["grip"])
			Kit.plate(r, g, Kit.pts([-1.4, -L * 0.36, 1.6, -L * 0.36, 1.2, -L * 0.44, -1.0, -L * 0.44]), m["grip"], 1.2)
			Kit.ball(r, g, 0.95, r._mat(Color("#8a8378"), 0, K.CLOTH), Vector3(0.1, -L * 0.37, 0))
		_:
			Kit.rod(r, g, 0.0, L * 0.6, 0.9, 0.9, r._mat(Color(str(w.get("color", "#c8ccd2")))))
	if two and shape in ["spear", "staff"]:
		jw.set_meta("pole", true)  # 두손 장대 무기: 서 있기·걷기에서 곧추세워 든다
	if two and not jw.has_meta("grip2"):
		jw.set_meta("grip2", Vector3(0, -L * 0.26, 0))


## 방패: 팔뚝에 붙은 면(앞모습에서도 면이 보이게 돌림)
const SHIELD_YAW := -75.0


static func _shield(r: Node3D, g: Node3D, d: Dictionary, m: Dictionary) -> void:
	var yaw := Node3D.new()
	yaw.rotation_degrees = Vector3(0, SHIELD_YAW, 0)
	g.add_child(yaw)
	var f := Node3D.new()
	f.position = Vector3(1.4, 2.6, 0.6)
	f.rotation_degrees = Vector3(90, 0, 75)
	f.scale = Vector3.ONE * float(d.get("scale", 1.0))
	yaw.add_child(f)
	var n := Node3D.new()  # 옛 면(-y가 바깥, -z가 위) → 새 모형 좌표(+z 바깥, +y 위)
	n.name = "shield_face"
	n.basis = Basis(Vector3(-1, 0, 0), Vector3(0, 0, -1), Vector3(0, -1, 0))
	f.add_child(n)
	Shields.build(r, n, d, m)


## 한손 근접 무기 서 있기·걷기(2026-12-13): 쥔 각(GRIP 120 — 칼끝이 앞으로)대로면 옆모습·대각선에서 날이 수평으로 길게 뻗는다.
## 몸 기준 방향으로 칼끝을 아래로 늘어뜨리고, 기울기는 _hold_2h처럼 화면 평면 안으로만 준다(카메라 쪽으로 기울면 앞모습에서
## 날이 발 아래까지 내려와 보인다): 앞·뒤 모습 = 몸 바깥, 옆모습 = 앞, 대각선은 그 사이 — 8방향 어디서 봐도 같게.
## 기울기는 땅에 닿지 않을 만큼(긴 날일수록 더), 걷기 팔 흔들림(어깨 x 각)만큼 같이 흔든다.
const HANG := ["sword", "dagger", "axe", "hammer", "mace", "club"]
const HANG_MIN := 22.0  # 수직에서 기울기(도) — 짧은 무기
const HANG_MAX := 60.0  # 아주 긴 날(전설 크기)
const HANG_LEAN := Vector2(0.7, 1.0)  # [바깥, 앞] — 화면 가로에 투영한 쪽으로 기울임
const HANG_SWING := 0.6  # 팔 흔들림을 날에 얼마나 옮기나


static func hang(r: Node3D, sd: String) -> void:
	var w: Node3D = r.j.get("weapon_" + sd)
	if w == null or w.has_meta("grip2") or str(w.get_meta("shape", "")) not in HANG:
		return
	var rt: Transform3D = r._rel(r.root)
	var rb := rt.basis.orthonormalized()
	var h: float = (rt.affine_inverse() * r._rel(w).origin).y  # 땅(root 원점 = 발바닥) 위 쥔 자리 높이
	var L := float(w.get_meta("len", 16.0))
	var th := deg_to_rad(clampf(rad_to_deg(acos(clampf((h - 2.0) / maxf(L, 0.1), 0.0, 1.0))), HANG_MIN, HANG_MAX))
	var out := Vector3(1.0 if sd == "l" else -1.0, 0, 0)  # 몸 좌표: +z 앞, -x 캐릭터 오른쪽
	var xr := rb.inverse() * Vector3.RIGHT  # 화면 가로(세계 x)를 몸 좌표로
	xr = Vector3(xr.x, 0, xr.z).normalized()
	var k := HANG_LEAN.x * out.dot(xr) + HANG_LEAN.y * Vector3(0, 0, 1).dot(xr)
	var lean := xr * (1.0 if k >= 0.0 else -1.0)
	var y := (Vector3.DOWN * cos(th) + lean * sin(th) + out * 0.08).normalized()
	y = y.rotated(Vector3.RIGHT, (r.j["shoulder_" + sd] as Node3D).rotation.x * HANG_SWING)
	var side := Vector3(0, 0, -1) if w.get_meta("shape", "") == "axe" else Vector3.RIGHT
	var x := (side - y * y.dot(side)).normalized()
	var z := x.cross(y).normalized()
	w.basis = r._rel(w.get_parent()).basis.orthonormalized().inverse() * (rb * Basis(x, y, z))


## 활(2026-12-13): 활대는 무기 y-z 면(z = 배 — 앞으로 휜 쪽)에 있어 앞·뒷모습에서 모로 서 선 하나로 보였다.
## 서 있기·걷기: 손에 곧추(위로, 화면 평면 안으로 살짝 기울여) 들고, 어느 동작이든 배(z)를 화면 가로 쪽으로 돌려 휜 모양이 보이게.
const BOW_TILT := 16.0  # 서 있기·걷기에서 수직에서 기울기(도)
const BOW_FACE := 0.85  # 동작 중 배를 화면 가로 쪽으로 돌리는 정도(0 = 그대로, 1 = 완전히)


static func bow_face(r: Node3D, name: String) -> void:  # 당기는 동작(draw 키)은 doll_bow.draw가 맡는다
	var w: Node3D = r.j.get("weapon_l")  # 활은 왼손(doll_gear)
	if w == null or str(w.get_meta("shape", "")) != "bow":
		return
	var out := 1.0  # 왼손 = 몸 +x 바깥
	var rt: Transform3D = r._rel(r.root)
	var rb := rt.basis.orthonormalized()
	var pb: Basis = r._rel(w.get_parent()).basis.orthonormalized()
	var cur: Basis = pb * w.basis.orthonormalized()  # 인형 세계 좌표
	var y: Vector3 = cur.y
	var z: Vector3 = cur.z
	if name in ["idle", "walk"]:
		var xr := rb.inverse() * Vector3.RIGHT
		xr = Vector3(xr.x, 0, xr.z).normalized()
		var k := 0.7 * Vector3(out, 0, 0).dot(xr) + Vector3(0, 0, 1).dot(xr)  # 몸 바깥(왼쪽)·앞 중 화면 가로로 보이는 쪽
		var lean := xr * (1.0 if k >= 0.0 else -1.0)
		var h: float = (rt.affine_inverse() * r._rel(w).origin).y
		var half := float(w.get_meta("len", 30.0)) * 0.5
		var th := deg_to_rad(maxf(BOW_TILT, rad_to_deg(acos(clampf((h - 1.0) / maxf(half, 0.1), 0.0, 1.0)))))  # 아래 끝이 땅에 닿지 않게
		y = rb * (Vector3.UP * cos(th) + lean * sin(th)).normalized()
		z = rb * lean
	var scr := Vector3.RIGHT if z.x >= 0.0 else Vector3.LEFT  # 화면 가로(세계 x) 중 배가 향한 쪽
	var zt: Vector3 = z.lerp(scr, BOW_FACE if name not in ["idle", "walk"] else 1.0)
	zt = (zt - y * y.dot(zt))
	if zt.length() < 0.05:
		return
	zt = zt.normalized()
	var x: Vector3 = y.cross(zt).normalized()
	w.basis = pb.inverse() * Basis(x, y, zt)


static func _rod(r: Node3D, g: Node3D, y0: float, y1: float, rad: float, mt: Material) -> void:
	var cm := CylinderMesh.new()
	cm.top_radius = rad
	cm.bottom_radius = rad
	cm.height = absf(y1 - y0)
	cm.radial_segments = 8
	cm.rings = 1
	r._mesh(g, cm, mt, Vector3(0, (y0 + y1) * 0.5, 0))
