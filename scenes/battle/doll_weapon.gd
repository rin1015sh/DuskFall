extends RefCounted
## 인형 무기(doll_rig._build_gear에서 떼어 냄 2026-12-12): 손 관절에 무기 하나를 붙인다.
## 부품 틀은 무기 종류의 shape, 모습은 아이템 외형 값(Cutout.item_look — blade·trim·grip·rune·glow·width·guard·curve·head),
## 형태 부품은 form(scripts/rules/gear_form.gd — 등급·주제로 고른 날 모양·코등이·자루 끝·장식·크기)으로 — 색만이 아니라 실루엣이 바뀐다.
## 좌표: 무기 관절 g의 +y = 칼끝, x = 칼 면(몸 바깥 out), z = 두께. 실루엣이 보이는 면은 x-y.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Parts := preload("res://scenes/battle/doll_parts.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서

## 쥔 각(손 관절 x 회전 도 — 손의 +y는 팔꿈치 쪽, +z는 손등 앞): 120 = 칼끝이 앞으로 살짝 아래(편하게 든 칼),
## 180 = 팔을 곧게 이은 방향(휘두를 때 동작 키 weapon_r·weapon_l로), 0~12 = 팔 따라 곧추선 활·지팡이·창.
const GRIP := {"default": 120.0, "bow": 0.0, "staff": 10.0, "spear": 10.0, "sling": 170.0}
## 무기 크기(무기 길이 px → 인형 단위) — 몸에 비해 작대기처럼 보이지 않게
const WEAPON_K := 0.42
## 자기 축으로 돌려 붙이는 무기(도) — 활·석궁·총·방패는 제 면 그대로
const YAWED := ["sword", "dagger", "axe", "hammer", "mace", "club", "spear", "staff"]
const YAW := -45.0
## 날 재질(doll.gdshader kind 6 — 깨끗한 두 단 + 날 선)을 쓰는 무기
const EDGED := ["sword", "dagger", "axe", "spear"]
## 마법 무기 등급 보석 색
const RARITY_GEM := preload("res://scenes/ui/ui_style.gd").RARITY_COL  # 단일 출처(검토 P2-12)


static func build(r: Node3D, w: Dictionary, hand: Node3D, left: bool) -> void:
	var shape := str(w.get("shape", ""))
	var form: Dictionary = w.get("form", {})
	var fs := float(form.get("scale", 1.0))
	var c := Color(str(w.get("color", "#c8ccd2")))
	var L := float(w.get("length", 40)) * WEAPON_K * fs
	var wd := float(w.get("width", 1.0)) * (1.0 + (fs - 1.0) * 0.8)
	var jw: Node3D = r._joint("weapon_l" if left else "weapon_r", hand, Vector3((1.0 if left else -1.0) * 0.6, -0.8, 0.8))
	# 근접 무기는 자기 축으로 45° 돌려 붙인다 — 날 면(x-y)이 앞모습·옆모습 모두에서 보이게(형태 부품이 한 방향에서만 보이지 않게)
	var g := jw
	if shape in YAWED:
		g = Node3D.new()
		g.rotation_degrees = Vector3(0, YAW * (1.0 if left else -1.0), 0)
		jw.add_child(g)
	# 두손 쥐기: 두손 무기, 또는 양손 겸용인데 보조 손이 비었을 때(활·석궁·총은 제 동작). 왼손이 쥘 자리 = grip2(무기 좌표)
	var two: bool = not left and shape not in ["bow", "crossbow", "gun", "sling"] and (bool(w.get("two_handed", false)) or (bool(w.get("versatile", false)) and r.look.get("offhand", {}).is_empty()))
	if shape != "shield":
		jw.rotation_degrees = Vector3(float(GRIP.get(shape, GRIP["default"])), 0, 0)
	jw.set_meta("rest", jw.rotation)
	jw.set_meta("shape", shape)
	jw.set_meta("len", L)
	var out := 1.0 if left else -1.0  # 몸 바깥쪽(x)
	var steel_c := Color(Cutout.material_color("mat_steel")).darkened(0.12)
	var glow := str(w.get("glow", ""))
	# 날 색: 아이템 외형 blade > 등급 날 쇠(gear_form BLADE_TINT) > 강철
	var blade_c := Color(glow) if glow != "" else Color(str(w.get("blade", form.get("blade_tint", steel_c.to_html()))))
	var rune := str(w.get("rune", ""))
	if rune == "" and int(form.get("rank", 0)) >= 4:
		rune = Color(str(form.get("accent", "#d8e0ea"))).darkened(0.1).to_html(false)  # 전설: 날 가운데 은은한 빛줄
	var accent := Color(str(form.get("accent", rune if rune != "" else "#d8e0ea")))
	var m := {
		"blade": r._mat(blade_c, 0, (K.BLADE if shape in EDGED else K.METAL) if glow == "" else K.SKIN),  # 날은 깨끗한 두 단(잡음 없음)
		"trim": r._mat(Color(str(w.get("trim", form.get("trim", "#6a5a48")))), 0, K.METAL),  # 코등이·쇠붙이: 아이템 > 등급 테(청동·금) > 검은 쇠
		"dark": r._mat(blade_c.darkened(0.4), 0, K.METAL),
		"fuller": r._mat(blade_c.darkened(0.25), 0, K.METAL),
		"glow": r._mat(Color(rune) if rune != "" else accent, 4),
		"accent": r._mat(accent, 4),
		"bone": r._mat(Color("#d8ccb0"), 0, K.SKIN),
		"hole": r._mat(Color("#1a1418"), 0, K.SKIN),
	}
	var grip_c := Color(str(w.get("grip", "#5e4028" if shape in ["axe", "hammer", "spear", "staff", "mace"] else "#3a2618")))
	m["grip"] = r._mat(grip_c, 0, K.WOOD if shape in ["axe", "hammer", "spear", "staff", "club"] else K.LEATHER)
	var has_trim := w.has("trim") or form.has("trim")
	match shape:
		"shield":
			Parts.shield(r, g, c, has_trim, m, form, w)
		"sword", "dagger":
			var bw := 3.0 * wd
			var bl := L * (0.75 if shape == "dagger" else 1.0)
			var hilt := (5.6 if two else 3.0) * (1.0 + (fs - 1.0) * 0.5)
			_rod(r, g, -hilt + 1.2, 1.2, 1.0, m["grip"])  # 손잡이
			Parts.pommel(r, g, str(form.get("pommel", "ball")), Vector3(0, -hilt + 1.0, 0), m)
			if two:
				jw.set_meta("grip2", Vector3(0, -hilt + 2.2, 0))
			Parts.guard(r, g, str(form.get("guard", w.get("guard", "cross"))), bw, out, m)
			Parts.blade(r, g, str(form.get("blade", "straight")), bl, bw, float(w.get("curve", 0.0)), out, rune != "", m)
			for ad: String in ["adorn", "adorn2"]:
				if form.has(ad):
					Parts.adorn(r, g, str(form[ad]), 3.0, 1.9 + bl, bw, out, m)
		"axe", "hammer", "mace":
			var butt := -(L * 0.32 if two else L * 0.12)
			_rod(r, g, butt, L * 0.95, 1.2 * clampf(wd, 0.8, 1.3), m["grip"])  # 자루
			Parts.pommel(r, g, str(form.get("pommel", "ball")), Vector3(0, butt, 0), m)
			var head := str(form.get("head", w.get("head", "single" if shape == "axe" else ("hammer" if shape == "hammer" else "flanged"))))
			var y := L * 0.88
			Parts.blunt_head(r, g, head, L, wd, y, out, has_trim, rune, m)
			if form.has("spike"):
				r._cone(g, 1.0 * wd, 4.0 * wd, m["blade"], Vector3(0, y + 4.0 * wd, 0))  # 머리 위 가시
			for ad: String in ["adorn", "adorn2"]:
				if form.has(ad):
					Parts.adorn(r, g, str(form[ad]), L * 0.35, L * 0.8, 3.0 * wd, out, m)
			if two:
				jw.set_meta("grip2", Vector3(0, -L * 0.26, 0))
		"club":
			var top_r := (1.9 + L * 0.04) * wd
			var cm2 := CylinderMesh.new()  # 곤봉: 끝으로 갈수록 굵은 나무 + 옹이
			cm2.top_radius = top_r
			cm2.bottom_radius = 0.8
			cm2.height = L * 1.05
			cm2.radial_segments = 8
			r._mesh(g, cm2, r._mat(Color(str(w.get("grip", "#6a4a2e"))), 0, K.WOOD), Vector3(0, L * 0.42 - (L * 0.3 if two else 0.0), 0))
			r._ball(g, top_r * 0.5, r._mat(Color("#4e3420"), 0, K.WOOD), Vector3(out * top_r * 0.8, L * 0.7, 0.4))
			Parts.club_head(r, g, str(form.get("head", "")), L, top_r, out, m)
			for ad: String in ["adorn", "adorn2"]:
				if form.has(ad):
					Parts.adorn(r, g, str(form[ad]), L * 0.3, L * 0.85, top_r * 1.5, out, m)
			if two:
				jw.set_meta("grip2", Vector3(0, -L * 0.28, 0))
		"spear":
			var head2 := str(w.get("head", "leaf"))
			var len := L * ({"spike": 1.5, "cone": 1.4}.get(head2, 1.25 if two else 1.1) as float)
			var butt2 := -len * 0.42  # 손은 자루 중간쯤
			var top := len * 0.58
			_rod(r, g, butt2, top, 1.0 if head2 != "cone" else 1.4, m["grip"])
			Parts.pommel(r, g, str(form.get("pommel", "ball")), Vector3(0, butt2, 0), m)
			if two:
				jw.set_meta("grip2", Vector3(0, butt2 * 0.6, 0))
			Parts.pole_head(r, g, str(form.get("head", head2)), top, wd, out, rune, m)
			r._box(g, Vector3(1.0, 1.2, 1.0), m["trim"] if has_trim else m["dark"], Vector3(0, top + 0.1, 0))
			if form.has("lugs"):
				Parts.lugs(r, g, top - 0.6, wd, m)
			for ad: String in ["adorn", "adorn2"]:
				if form.has(ad):
					Parts.adorn(r, g, str(form[ad]), top - 4.0, top + 6.0, 2.6 * wd, out, m)
		"staff":
			_rod(r, g, -L * 0.45, L * 1.0, 1.2, r._mat(Color(str(w.get("grip", "#6a4a2e"))), 0, K.WOOD))
			for y2: float in [-L * 0.45, L * 0.98]:
				_rod(r, g, y2 - 0.6, y2 + 0.6, 1.55, m["trim"] if has_trim else r._mat(Color("#7a6a50"), 0, K.METAL))  # 쇠 테
			if form.has("top"):
				Parts.staff_top(r, g, str(form["top"]), L * 1.0, out, m)
			elif rune != "":
				r._ball(g, 1.2, m["glow"], Vector3(0, L * 1.05, 0))
			if form.has("lugs"):
				Parts.lugs(r, g, L * 0.85, 1.0, m)
			if form.get("pommel", "") != "":
				Parts.pommel(r, g, str(form["pommel"]), Vector3(0, -L * 0.45, 0), m)
			for ad: String in ["adorn", "adorn2"]:
				if form.has(ad):
					Parts.adorn(r, g, str(form[ad]), L * 0.55, L * 1.05, 3.4, out, m)
			if two:
				jw.set_meta("grip2", Vector3(0, L * 0.35, 0))
		"bow":
			# 활대: 옷(가죽·천 갈색)에 묻히지 않게 조금 밝은 나무, 굵기 1.6(2026-12-13 — 1.3이면 도트 1개로 끊겨 보임)
			var bm: Material = r._mat(Color(str(w.get("grip", c.darkened(0.1).to_html()))).lightened(0.18), 0, K.WOOD)
			for i in 7:
				var u := (float(i) - 3.0) / 3.0
				r._box(g, Vector3(1.6, L * 0.18, 1.6), bm, Vector3(0, u * L * 0.45, (1.0 - u * u) * 3.4), Vector3(-u * 38.0, 0, 0))
			r._box(g, Vector3(1.6, 2.0, 1.6), m["trim"] if has_trim else r._mat(Color("#3a2618"), 0, K.LEATHER), Vector3(0, 0, 3.0))
			r._box(g, Vector3(1.0, L * 0.92, 1.0), r._mat(Color(0.82, 0.78, 0.7), 4), Vector3(0, 0, 0))  # 시위: 1도트 굵기(더 가늘면 점선처럼 끊김)
			Parts.bow_extras(r, g, form, L, m, bm)
		"crossbow":
			r._box(g, Vector3(1.6, L * 0.75, 1.8), r._mat(Color(str(w.get("grip", c.to_html()))), 0, K.WOOD), Vector3(0, L * 0.3, 0))
			r._box(g, Vector3(L * 0.75, 1.2, 1.2), m["trim"] if has_trim else m["dark"], Vector3(0, L * 0.6, 0))
			r._box(g, Vector3(L * 0.75, 1.0, 1.0), r._mat(Color(0.82, 0.78, 0.7), 4), Vector3(0, L * 0.5, -0.6))
			Parts.crossbow_extras(r, g, form, L, m)
		"gun":
			_rod(r, g, 0.0, L * 0.95, 0.8, m["dark"])
			r._box(g, Vector3(1.8, 5.0, 2.2), r._mat(Color("#5e4028"), 0, K.WOOD), Vector3(0, 0.0, -0.6))
			Parts.crossbow_extras(r, g, form, L, m)
		"sling":
			_rod(r, g, -L * 0.35, 0.0, 0.5, m["grip"])
			r._ball(g, 1.0, m["grip"], Vector3(0, -L * 0.35, 0))
		_:
			_rod(r, g, 0.0, L * 0.6, 0.9, r._mat(c))
	if two and shape in ["spear", "staff"]:
		jw.set_meta("pole", true)  # 두손 장대 무기: 서 있기·걷기에서 곧추세워 든다
	if two and not jw.has_meta("grip2"):
		jw.set_meta("grip2", Vector3(0, -L * 0.26, 0))
	var rar := str(w.get("rarity", "common"))
	if RARITY_GEM.has(rar) and rar != "common" and shape not in ["shield", "bow", "crossbow", "gun", "sling"]:
		r._ball(g, 0.9, r._mat(RARITY_GEM[rar], 4), Vector3(0, 0.0, 1.0))  # 마법 무기: 등급 색 보석(손잡이 앞)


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


static func bow_face(r: Node3D, name: String) -> void:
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
