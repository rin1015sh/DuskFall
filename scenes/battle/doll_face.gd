extends RefCounted
## 인형 얼굴 도트(2026-12-23): 눈·눈썹·코·입·흉터를 3D 상자 대신 화면 도트에 딱 맞춘 네모로 찍는다.
## 상자로 만들면 방향마다 도트 경계에 걸려 눈이 뭉개지거나 사라졌다 — 머리 겉면의 자리만 3D로 구하고(가려짐·방향은 그대로) 모양은 도트 표로 정한다.
## 도트 표(rows): 위에서 아래로, 각 줄은 안쪽(코 쪽) → 바깥쪽. 글자 = 색: B 눈썹 · L 짙은 선 · D 동자 · I 눈 색 · W 흰자 · G 반짝임 · S 눈꺼풀 · E 빛나는 눈
##   · M 입 · N 코 그늘 · R 흉터 · X 표시 색(face_marks color) · 빈칸(.) 없음
## 눈 모양은 외형 데이터(appearance.json eye_styles doll.dots), 없으면 white = false(빛나는 눈)·기본 둥근 눈.
## 표정: 쓰러짐·맞는 순간은 눈을 감고, 기합 넣는 동작은 눈썹을 내린다(pose가 place를 부를 때 동작 이름으로).

const EYE := ["BB", "LL", "IW"]
const CLOSED := [".", "LL"]
const GLOW := ["EE"]
const HIDE_EYES := ["greathelm", "mask"]
const HIDE_DECO := ["visor_full", "blind", "snout"]  # 투구 덧부품(gear_wear) 가운데 눈을 가리는 것


static func _cols(r: Node3D, hair: Color) -> Dictionary:
	var skin := Color(str(r.look.get("skin", "#c99a7a")))
	var eye := Color(str(r.look.get("eye_color", "#3a2a20")))
	var red := Color("#8a2f34") if r.look.get("body_mul", {}).has("hip") else Color("#5a2626")
	return {"B": (hair if hair.a > 0.01 else skin).darkened(0.4), "L": skin.darkened(0.8), "D": eye.darkened(0.55), "I": eye.lightened(0.08), "E": eye,
		"W": Color("#f2ede2"), "G": Color("#ffffff"), "S": skin.darkened(0.22), "M": skin.darkened(0.45).lerp(red, 0.4), "N": skin.darkened(0.26),
		"R": skin.lerp(Color("#b8584a"), 0.55)}


## 머리(가운데 c, 반지름 hr)에 얼굴 부품을 등록한다
static func setup(r: Node3D, hr: float, c: Vector3, hair: Color) -> void:
	var old: Node = r.get_node_or_null("face")
	if old != null:
		old.free()
	var holder := Node3D.new()
	holder.name = "face"
	r.add_child(holder)
	r.face = []
	var ex: Array = r.look.get("extras", [])
	var hs: String = r._head_shape()
	var cols := _cols(r, hair)
	var dv: Dictionary = r.look.get("eye_doll", {})
	var hd: Dictionary = r.look.get("head_look", {}) if r.look.get("head_look") is Dictionary else {}
	var deco := str((hd.get("design", {}) as Dictionary).get("deco", "")).split("+")
	var blind: bool = r.look.has("photo") or hs in HIDE_EYES or HIDE_DECO.any(func(e: String) -> bool: return e in deco)
	if not blind:
		var rows: Array = dv.get("dots", [])
		if rows.is_empty():
			rows = EYE.duplicate()
			if not bool(dv.get("white", true)):
				rows = GLOW.duplicate()
				if float(dv.get("iris", [1, 1])[1]) > 1.5:
					rows.append("EE")
			elif hair.a <= 0.01:
				rows[0] = "."
		var ey := hr * (0.2 + float(dv.get("lift", 0.0)))
		for sx: float in [-1.0, 1.0]:
			_part(r, holder, "eye", rows, _on(hr, sx * 0.27, ey, c), Vector3(sx * 0.9, 0, -0.44), cols)
	var parts: Array = (r.look.get("beard_parts", []) as Array).map(func(p: Dictionary) -> String: return str(p.get("part", "")) if not bool(p.get("thin", false)) else "")
	var outfit: Array = (r.look.get("outfit", {}) as Dictionary).get("parts", [])
	var covered: bool = "snout" in ex or "beak" in ex or "beard" in ex or "scarf" in outfit or hs in HIDE_EYES or parts.has("jaw") or parts.has("mustache")
	if not covered and not bool(r.look.get("bare", false)):
		_part(r, holder, "nose", ["N"], _on(hr, 0.0, -hr * 0.12, c), Vector3.RIGHT, cols)
		_part(r, holder, "mouth", ["MM"], _on(hr, 0.0, -hr * 0.52, c), Vector3.RIGHT, cols)
	for mk: Dictionary in r.look.get("face_marks", []):  # 흉터·칠·주름: {"x": 가로(-1 오른쪽 볼 ~ 1), "y": 높이(-1~1), "rows": [...], "color"}
		var mc := cols.duplicate()
		mc["X"] = Color(str(mk.get("color", "#a04038")))
		var x := float(mk.get("x", 0.5))
		_part(r, holder, "mark", mk.get("rows", ["R"]), _on(hr, x, hr * float(mk.get("y", 0.0)), c), Vector3(signf(x) if x != 0.0 else 1.0, 0, 0), mc)


## 머리 겉면의 점(x = 반지름 비율, y = 가운데 기준 높이) → [자리, 바깥 방향]
static func _on(hr: float, xk: float, y: float, c: Vector3) -> Array:
	var yk := clampf(y / hr, -0.95, 0.95)
	var z := sqrt(maxf(0.0, 1.0 - xk * xk - yk * yk))
	return [c + Vector3(xk * hr, y, z * hr * 0.95), Vector3(xk, yk * 0.4, z).normalized()]


static func _part(r: Node3D, holder: Node3D, kind: String, rows: Array, at: Array, out: Vector3, cols: Dictionary) -> void:
	var e := {"kind": kind, "at": at[0], "n": at[1], "out": out, "sets": {}}
	for set_name: String in (["open", "closed"] if kind == "eye" else ["open"]):
		var dots: Array = []
		var rr: Array = rows if set_name == "open" else CLOSED
		for y in rr.size():
			var line := str(rr[y])
			for x in line.length():
				if not cols.has(line[x]):
					continue
				var q := QuadMesh.new()
				q.size = Vector2(0.98, 0.98)
				var mi := MeshInstance3D.new()
				mi.mesh = q
				mi.material_override = r._mat(cols[line[x]], 4)
				mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
				mi.visible = false
				holder.add_child(mi)
				dots.append([mi, x, rr.size() - 1 - y])
		var w := 1
		for l: Variant in rr:
			w = maxi(w, str(l).length())
		e["sets"][set_name] = [dots, w]
	r.face.append(e)


## 지금 자세의 머리에 맞춰 도트 자리를 정한다(pose 끝에서)
static func place(r: Node3D, anim: String) -> void:
	if r.face.is_empty() or not r.j.has("head"):
		return
	var t: Transform3D = r._rel(r.j["head"])
	var ct: Transform3D = r.cam.transform
	var ci := ct.affine_inverse()
	var vp: Vector2i = r.canvas_px()
	var half := Vector2(vp) * 0.5
	var unit := maxi(1, roundi(r._k()))  # 큰 생물은 얼굴 도트도 크게(몬스터 얼굴은 1도트 그대로 더 촘촘히 그린다 — e.u)
	var b := ci.basis * t.basis.orthonormalized()
	var upv: Vector3 = b * Vector3.UP
	var up := Vector2(0, signf(upv.y)) if absf(upv.y) >= absf(upv.x) else Vector2(signf(upv.x), 0)
	var profile := absf((b * Vector3(0, 0, 1)).x) > 0.9
	var closed := anim.begins_with("down") or anim.begins_with("hit") or anim in ["rise", "stunned"]
	for e: Dictionary in r.face:
		var u := int(e.get("u", unit))
		var use: String = "closed" if closed and e["sets"].has("closed") else "open"
		for s: String in e["sets"]:
			if s != use:
				for d: Array in e["sets"][s][0]:
					(d[0] as Node3D).visible = false
		var w: int = e["sets"][use][1]
		var nz: float = (b * (e["n"] as Vector3)).z
		var p: Vector3 = ci * (t * (e["at"] as Vector3))
		var o3: Vector3 = b * (e["out"] as Vector3)
		var perp := Vector2(absf(up.y), absf(up.x))  # 화면에서 얼굴 가로축
		var sgn := signf(Vector2(o3.x, o3.y).dot(perp))
		if absf(Vector2(o3.x, o3.y).dot(perp)) < 0.05 and e["kind"] != "eye":
			sgn = 1.0
		var side := perp * (sgn if sgn != 0.0 else 1.0)
		var show := w
		if nz < 0.12:
			show = 0
		elif nz < 0.55 and w > 1:
			show = mini(w, 2) if profile and e["kind"] == "eye" else maxi(1, w - 1 if e["kind"] == "eye" and w > 2 else 1)
		var pxy := Vector2(p.x, p.y) + half
		var base: Vector2
		if e["kind"] in ["mouth", "nose"]:  # 가운데 맞춤
			base = (pxy + side * 0.01 - perp * float(show * u) * 0.5).round()
			if side.dot(perp) < 0.0:
				side = -side
			base -= Vector2(absf(up.x), absf(up.y)) * 0.0
			base = Vector2(base.x, floorf(pxy.y)) if up.x == 0.0 else Vector2(floorf(pxy.x), base.y)
		else:
			base = pxy.floor()
			if profile:  # 옆모습: 눈이 콧날 바깥으로 나가지 않게 한 칸 안으로
				base += side * float(u)
		for d: Array in e["sets"][use][0]:
			var mi: Node3D = d[0]
			var col: int = d[1]
			mi.visible = col < show
			if not mi.visible:
				continue
			var at := base + side * float(col * u) + up * float(int(d[2]) * u) + Vector2.ONE * 0.5 * float(u) - half
			mi.transform = Transform3D(ct.basis * Basis.from_scale(Vector3(u, u, 1)), ct * Vector3(at.x, at.y, p.z + (4.0 if profile else 1.3) * r._k()))
