extends RefCounted
## 장비 사진(2026-12-25): 인형이 입는 모형을 그대로 찍어 48×48 도트 아이콘으로 — 아이콘과 입은 모습이 저절로 같다(tools/icon_bake.gd가 부름).
## 4배로 찍어 칸마다 가장 많은 색 하나를 고른다(번짐 없이 또렷하게). 외곽은 아이콘 규칙대로 그늘 쪽에만 제 색 선(icon_tone.outline).
## 구도: 무기 = 왼쪽 아래 → 오른쪽 위 대각선(긴 자루는 머리가 크게 보이게 자루 끝을 칸 밖으로), 옷 = 몸통·머리·손·발만 살짝 돌려 정면.

const Doll := preload("res://scenes/battle/doll_rig.gd")
const Cutout := preload("res://scripts/rules/cutout.gd")
const Eq := preload("res://scripts/rules/equipment.gd")
const Tone := preload("res://scenes/ui/icon_tone.gd")
const CELL := 48
const SS := 4
const BATCH := 24
const HIDE := "#ff00ff"  # 이 색(피부·머리카락)은 찍지 않는다
const LOOK_KEY := {"armor": "armor", "head": "head_look", "hands": "hands_look", "feet": "feet_look", "cloak": "cloak_look"}


static func slot_of(id: String) -> String:
	var e := Eq.entry(id)
	if e.has("slot"):
		return str(e["slot"])
	if RulesDB.has_entry("weapon", id):
		return "weapon"
	return "shield" if id == "shield" else ("armor" if RulesDB.has_entry("armor", id) else "")


## 아이템마다 사진 한 장(CELL×CELL). host = 트리에 있는 노드
static func shoot(host: Node, ids: Array) -> Dictionary:
	var out := {}
	for at in range(0, ids.size(), BATCH):
		var part := ids.slice(at, at + BATCH)
		var vps := []
		for id: String in part:
			vps.append(_stage(host, id))
		for i in 3:
			await host.get_tree().process_frame
		await RenderingServer.frame_post_draw
		for i in part.size():
			out[part[i]] = _shrink((vps[i] as SubViewport).get_texture().get_image())
			vps[i].queue_free()
	return out


static func _stage(host: Node, id: String) -> SubViewport:
	var vp := SubViewport.new()
	vp.transparent_bg = true
	vp.own_world_3d = true
	vp.msaa_3d = Viewport.MSAA_DISABLED
	vp.size = Vector2i(CELL * SS, CELL * SS)
	vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	host.add_child(vp)
	var d: Node3D = Doll.new()
	vp.add_child(d)
	d.set_process(false)
	var slot := slot_of(id)
	var it := Cutout.item_look(id)
	var pivot := Node3D.new()
	vp.add_child(pivot)
	var lk := {"template": "medium", "skin": HIDE, "hair": HIDE, "bare": true, "photo": true, "key": id}
	var rect := Rect2()
	match slot:
		"weapon", "shield":
			lk["offhand" if slot == "shield" else "weapon"] = it
			d.apply_look(lk)
			rect = _pose_weapon(d, pivot, it)
		"ring", "amulet":
			d.apply_look(lk)
			preload("res://scenes/battle/gear_trinkets.gd").build(d, pivot, id, slot)
			d.root.visible = false
			rect = _bounds(pivot)
		_:
			lk[LOOK_KEY.get(slot, "armor")] = it
			d.apply_look(lk)
			d.root.set_meta("doll_root", true)
			rect = _pose_worn(d, slot)
	_hide_skin(d)
	d.cam.current = false
	var cam := Camera3D.new()
	cam.projection = Camera3D.PROJECTION_ORTHOGONAL
	cam.far = 400
	vp.add_child(cam)
	cam.size = maxf(rect.size.x, rect.size.y) * CELL / (CELL - 3.0)
	cam.position = Vector3(rect.get_center().x, rect.get_center().y, 150)
	cam.current = true
	return vp


static func _pose_weapon(d: Node3D, pivot: Node3D, it: Dictionary) -> Rect2:
	var shape := str(it.get("shape", ""))
	var w: Node3D = d.j.get("weapon_l", d.j.get("weapon_r"))
	if shape == "shield":
		w = w.find_child("shield_face", true, false)
	d.root.visible = false
	var g := Node3D.new()
	pivot.add_child(g)
	for ch: Node in (w.get_children() if shape in ["shield", "bow", "crossbow", "gun", "sling"] else w.get_child(0).get_children()):
		ch.get_parent().remove_child(ch)
		g.add_child(ch)
	for a: Node in g.find_children("nocked_arrow", "", true, false):
		(a as Node3D).visible = false
	match shape:
		"shield":
			pivot.rotation_degrees = Vector3(0, -14, 0)
		"bow":  # 활은 배가 왼쪽 위로
			g.rotation_degrees.y = -90
			pivot.rotation_degrees = Vector3(0, 0, -45)
			g.set_meta("bow", w.get_meta("bow", {}))
			_bow_string(g)
		_:
			g.rotation_degrees.y = 18
			pivot.rotation_degrees = Vector3(0, 0, -45 if shape != "sling" else 0)
	var b := _bounds(pivot)
	var crop: float = {"spear": 0.6, "staff": 0.5, "axe": 0.78, "hammer": 0.78, "mace": 0.78}.get(shape, 1.0)
	if crop < 1.0 and b.size.x > 14.0:  # 긴 자루: 머리 쪽만(자루가 왼쪽 아래 구석으로 빠져나간다)
		var s := maxf(b.size.x * crop, 14.0)
		return Rect2(b.end.x - s, b.end.y - s, s, s)
	var small := 18.0 if shape in ["sword", "axe", "hammer", "mace", "club"] else (14.0 if shape == "dagger" else 1.0)  # 작은 무기는 칸에서도 작게
	var side := maxf(maxf(b.size.x, b.size.y), small)
	return Rect2(b.get_center() - Vector2.ONE * side * 0.5, Vector2.ONE * side)


## 활시위는 자세(doll_bow)가 카메라에 맞춰 그린다 — 사진에서는 끝과 끝을 곧은 실로
static func _bow_string(g: Node3D) -> void:
	for nm: String in ["string_a", "string_b"]:
		for n: Node in g.find_children(nm, "", true, false):
			(n as Node3D).visible = false
	for b: Node3D in g.find_children("*", "Node3D", true, false):
		if b.has_meta("bow"):
			_string(b)
	if g.get_child_count() > 0:
		_string(g)


static func _string(b: Node3D) -> void:
	var info: Dictionary = b.get_meta("bow", {})
	if info.is_empty():
		return
	var cm := CylinderMesh.new()
	var tip: Vector3 = info["tip"]
	cm.top_radius = 0.34
	cm.bottom_radius = 0.34
	cm.height = tip.y * 2.0
	var mi := MeshInstance3D.new()
	mi.mesh = cm
	var m := ShaderMaterial.new()
	m.shader = Doll.SHADER
	m.set_shader_parameter("col", Color(0.86, 0.82, 0.74))
	m.set_shader_parameter("pattern", 4)
	mi.material_override = m
	mi.position = Vector3(0, 0, tip.z)
	b.add_child(mi)


static func _pose_worn(d: Node3D, slot: String) -> Rect2:
	d.pose("idle", 0.0)
	var j: Dictionary = d.j
	for sd: String in ["r", "l"]:
		var s := -1.0 if sd == "r" else 1.0
		(j["shoulder_" + sd] as Node3D).rotation_degrees = Vector3(0, 0, s * 16.0)
		(j["elbow_" + sd] as Node3D).rotation_degrees = Vector3.ZERO
		(j["hand_" + sd] as Node3D).rotation_degrees = Vector3.ZERO
	d.root.rotation_degrees.y = -24
	match slot:
		"head":
			d.root.rotation_degrees.x = 30 if str(d.look["head_look"].get("shape", "")) in ["crown", "circlet", "headband"] else 16
			return _bounds(j["head"]).grow(0.2)
		"hands":  # 오른손 하나를 세워 손끝이 위로 — 왼손은 숨김
			(j["shoulder_l"] as Node3D).visible = false
			d.root.rotation_degrees.y = 0
			(j["shoulder_r"] as Node3D).rotation_degrees = Vector3(0, 24, 166)
			var hb := _bounds(j["shoulder_r"]).grow(0.2)
			var hs := maxf(maxf(hb.size.x, hb.size.y), 11.0)  # 팔찌처럼 짧은 것은 칸에서도 작게
			return Rect2(hb.get_center() - Vector2.ONE * hs * 0.5, Vector2.ONE * hs)
		"feet":  # 두 짝을 옆으로 비껴
			d.root.rotation_degrees = Vector3(12, 58, 0)
			(j["hip_l"] as Node3D).position += Vector3(2.4, 0, -1.6)
			(j["hip_r"] as Node3D).position += Vector3(-2.4, 0, 1.6)
			return _bounds(j["hips"]).grow(0.2)
		"cloak":  # 등 쪽에서
			d.root.rotation_degrees.y = 156
			d.root.scale.x = 1.35
			return _bounds(d.root).grow(0.2)
	var b := _bounds(d.root)
	var side := minf(b.size.y, maxf(b.size.x, 27.0) + 1.0)  # 갑옷: 목깃에서 허벅지까지 — 재단·가슴·어깨가 칸을 채우게
	return Rect2(b.get_center().x - side * 0.5, b.end.y - side, side, side)


static func _hide_skin(d: Node3D) -> void:
	for mi: MeshInstance3D in d.root.find_children("*", "MeshInstance3D", true, false):
		if _skin(mi):
			mi.visible = false


## 몸·얼굴 그물인가(인형 뿌리 아래에서 장비 무리에 들지 않은 것)
static func d_photo(mi: Node) -> bool:
	var q := mi
	while q != null:
		if q.has_meta("doll_root"):
			return true
		q = q.get_parent()
	return false


static func _skin(mi: MeshInstance3D) -> bool:
	return d_photo(mi) and not mi.is_in_group("doll_gear")


## 보이는 그물의 화면(x-y) 범위
static func _bounds(n: Node3D) -> Rect2:
	var lo := Vector2(INF, INF)
	var hi := -lo
	for mi: MeshInstance3D in n.find_children("*", "MeshInstance3D", true, false):
		if _skin(mi) or not mi.is_visible_in_tree() and n.is_visible_in_tree():
			continue
		var vis := true
		var q: Node = mi
		while q != null and q != n:
			if q is Node3D and not (q as Node3D).visible:
				vis = false
			q = q.get_parent()
		if not vis:
			continue
		var t := mi.global_transform
		for s in mi.mesh.get_surface_count():
			for v: Vector3 in mi.mesh.surface_get_arrays(s)[Mesh.ARRAY_VERTEX]:
				var p := t * v
				lo = lo.min(Vector2(p.x, p.y))
				hi = hi.max(Vector2(p.x, p.y))
	return Rect2(lo, hi - lo) if lo.x < hi.x else Rect2(-10, -10, 20, 20)


## 4×4 화소 → 1도트: 반 가까이 덮였으면 가장 많은 색 무리(가까운 색끼리 한 표). 그다음 외톨이 도트를 지운다(_despeckle)
static func _shrink(im: Image) -> Image:
	im.convert(Image.FORMAT_RGBA8)
	var data := im.get_data()
	var w := CELL * SS
	var out := Image.create(CELL, CELL, false, Image.FORMAT_RGBA8)
	for y in CELL:
		for x in CELL:
			var n := {}
			var cov := 0
			for sy in SS:
				var o := ((y * SS + sy) * w + x * SS) * 4
				for sx in SS:
					if data[o + 3] > 127:
						cov += 1
						var key := (data[o] << 16) | (data[o + 1] << 8) | data[o + 2]
						n[key] = int(n.get(key, 0)) + 1
					o += 4
			if cov < 6:
				continue
			var best := -1
			var top := -1.0
			for a: int in n:
				var v := float(n[a])
				for b: int in n:
					if b != a and _gap(a, b) < 60:
						v += float(n[b]) * 0.6
				if v > top:
					top = v
					best = a
			out.set_pixel(x, y, Color8(best >> 16, (best >> 8) & 255, best & 255))
	for i in 2:
		_despeckle(out)
	Tone.outline(out, "soft")
	return out


static func _gap(a: int, b: int) -> int:
	return absi((a >> 16) - (b >> 16)) + absi(((a >> 8) & 255) - ((b >> 8) & 255)) + absi((a & 255) - (b & 255))


## 외톨이 도트: 둘레 여덟 칸 어디에도 비슷한 색이 없는 한 도트 = 뜻 없는 점 → 둘레에서 가장 흔한 색으로.
## 떠 있는 부스러기(이웃이 하나도 없는 도트)는 지운다. 알아볼 무늬(눈·보석·못)는 두 도트 이상으로 짓는다.
static func _despeckle(im: Image) -> void:
	var src := im.duplicate() as Image
	for y in CELL:
		for x in CELL:
			if src.get_pixel(x, y).a < 0.5:
				continue
			var me := src.get_pixel(x, y).to_rgba32() >> 8
			var near: Array[int] = []
			var alone := true
			for dy in range(-1, 2):
				for dx in range(-1, 2):
					var q := Vector2i(x + dx, y + dy)
					if (dx == 0 and dy == 0) or q.x < 0 or q.y < 0 or q.x >= CELL or q.y >= CELL or src.get_pixelv(q).a < 0.5:
						continue
					var c := src.get_pixelv(q).to_rgba32() >> 8
					near.append(c)
					if _gap(me, c) < 64:
						alone = false
			if near.size() < 2:
				im.set_pixel(x, y, Color(0, 0, 0, 0))
			elif alone and near.size() >= 5:
				var best := near[0]
				var top := -1
				for a in near:
					var v := 0
					for b in near:
						v += 1 if _gap(a, b) < 40 else 0
					if v > top:
						top = v
						best = a
				im.set_pixel(x, y, Color8(best >> 16, (best >> 8) & 255, best & 255))


## 32칸 도트 그림(옷·무기 말고 나머지 종류 틀)을 48칸으로: 3배 도트 늘리기(모서리 잇기) → 절반
static func upscale(im: Image) -> Image:
	if im.get_width() == CELL:
		return im
	var n := im.get_width()
	var big := Image.create(n * 3, n * 3, false, Image.FORMAT_RGBA8)
	var px := func(x: int, y: int) -> Color:
		return im.get_pixel(clampi(x, 0, n - 1), clampi(y, 0, n - 1))
	for y in n:
		for x in n:
			var e: Color = px.call(x, y)
			var b: Color = px.call(x, y - 1)
			var d: Color = px.call(x - 1, y)
			var f: Color = px.call(x + 1, y)
			var h: Color = px.call(x, y + 1)
			var a: Color = px.call(x - 1, y - 1)
			var c: Color = px.call(x + 1, y - 1)
			var g: Color = px.call(x - 1, y + 1)
			var i: Color = px.call(x + 1, y + 1)
			var o := [e, e, e, e, e, e, e, e, e]
			if b != h and d != f:
				o[0] = d if d == b else e
				o[1] = b if (d == b and e != c) or (b == f and e != a) else e
				o[2] = f if b == f else e
				o[3] = d if (d == b and e != g) or (d == h and e != a) else e
				o[5] = f if (b == f and e != i) or (h == f and e != c) else e
				o[6] = d if d == h else e
				o[7] = h if (d == h and e != i) or (h == f and e != g) else e
				o[8] = f if h == f else e
			for k in 9:
				big.set_pixel(x * 3 + k % 3, y * 3 + k / 3, o[k])
	var out := Image.create(CELL, CELL, false, Image.FORMAT_RGBA8)
	for y in CELL:
		for x in CELL:
			out.set_pixel(x, y, big.get_pixel(x * 2 + (1 if x % 3 == 1 else 0), y * 2 + (1 if y % 3 == 1 else 0)))
	return out
