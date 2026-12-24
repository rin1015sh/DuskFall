extends RefCounted
## 무기 궤적(2026-12-23): 근접 공격에서 날 끝이 지나간 호를 띠로 그린다. 인형 창 안에 그리면 검은 윤곽선이 둘러져 물건처럼 보여서,
## 점은 인형 창(화소)에서 재고(apply) 그림은 캐릭터 판 위 겹(show — 윤곽선 뒤에 그림)으로 띄운다. 몸보다 뒤로 지나간 조각은 그리지 않는다.
## 자세는 15박자로 끊기므로 두 자세 사이는 어깨를 중심으로 돌려 잇는다(호). 휘두르는 구간(FROM~TO)에서 빠르게 움직인 때만.

const FROM := 0.12
const TO := 0.42
const KEEP := 0.13  # 띠가 남는 초
const MIN_STEP := 7.0  # 한 박자에 날 끝이 이만큼(도트) 넘게 움직여야 띠가 생긴다
const SUB := 6
## 둔기는 날이 없어 띠를 붙이면 쇠 조각이 떠 있는 것처럼 보인다 — 무게는 흙먼지·충격 불꽃(vfx_cast.weight)이 맡는다
const NO_TRAIL := ["bow", "crossbow", "sling", "gun", "shield", "club", "hammer", "mace", "staff"]
const Plane3 := preload("res://scenes/battle/actor_plane.gd")
const FRONT := 0.02  # 캐릭터 판보다 이만큼(유닛) 앞
const STEEL := Color("#dfe6f0")


static func wants(r: Node3D, name: String) -> bool:
	if not (name.begins_with("attack_") or name.begins_with("wa_")) or not r.j.has("weapon_r"):
		return false
	return not str(r.j["weapon_r"].get_meta("shape", "")) in NO_TRAIL and float(r.j["weapon_r"].get_meta("len", 0.0)) > 0.0


static func apply(r: Node3D, name: String, t: float) -> void:
	if not r.smooth:
		return
	if not wants(r, name) or t < FROM or t > TO + KEEP:
		r.trail_pts.clear()
		r.trail_quads.clear()
		return
	var w: Node3D = r.j["weapon_r"]
	var tr: Transform3D = r._rel(w)
	var L := float(w.get_meta("len"))
	var piv: Vector3 = r._rel(r.j["shoulder_r"]).origin
	if t <= TO and (r.trail_pts.is_empty() or t > float(r.trail_pts[-1][0])):
		r.trail_pts.append([t, tr * Vector3(0, L, 0), tr * Vector3(0, L * 0.6, 0), piv])
	while not r.trail_pts.is_empty() and t - float(r.trail_pts[0][0]) > KEEP:
		r.trail_pts.pop_front()
	_build(r, t)


## 띠 조각(발 기준 화소 자리 넷 + 색)
static func _build(r: Node3D, t: float) -> void:
	r.trail_quads.clear()
	var lw: Dictionary = r.look.get("weapon", {})
	var col := Color(str(lw["glow"])) if str(lw.get("glow", "")) != "" else STEEL
	var inv: Transform3D = r._rel(r.cam).affine_inverse()
	var up: float = float(r.canvas_px().y) * 0.5 - r.foot_px()
	var body: float = (inv * r._rel(r.j["chest"]).origin).z
	for i in range(1, r.trail_pts.size()):
		var a: Array = r.trail_pts[i - 1]
		var b: Array = r.trail_pts[i]
		if (b[1] as Vector3).distance_to(a[1]) < MIN_STEP:
			continue
		for k in SUB:
			var u0 := float(k) / SUB
			var u1 := float(k + 1) / SUB
			var age: float = (t - lerpf(a[0], b[0], u1)) / KEEP
			if age > 1.0:
				continue
			var thin := clampf(age, 0.0, 0.85)
			var o0 := _arc(a[1], b[1], a[3], b[3], u0)
			var o1 := _arc(a[1], b[1], a[3], b[3], u1)
			var n0 := _arc(a[2], b[2], a[3], b[3], u0).lerp(o0, thin)
			var n1 := _arc(a[2], b[2], a[3], b[3], u1).lerp(o1, thin)
			var pts := PackedVector2Array()
			var z := 0.0
			for p: Vector3 in [o0, o1, n1, n0]:
				var q := inv * p
				pts.append(Vector2(q.x, q.y + up))
				z += q.z * 0.25
			if z < body - 4.0 and absf((pts[2].x + pts[3].x) * 0.5) < 9.0 and (pts[2].y + pts[3].y) * 0.5 < 48.0:
				continue  # 몸 뒤로 지나간 조각
			r.trail_quads.append([pts, col if age < 0.35 else col.darkened(0.25)])


## 캐릭터 판 바로 앞에 겹쳐 그린다(actor_view가 매 프레임). 판과 같은 평면이라(actor_plane) 앞에 선 사람·벽이 가리고, 떠 있으면 같이 뜬다
static func show(v: Node3D) -> void:
	var r: Variant = v._rig
	if r == null or not r.get("trail_quads") is Array:
		return
	var mi: MeshInstance3D = v._trail
	if r.trail_quads.is_empty():
		if mi != null:
			mi.visible = false
		return
	if mi == null:
		mi = MeshInstance3D.new()
		mi.mesh = ImmediateMesh.new()
		var m := StandardMaterial3D.new()
		m.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		m.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		m.vertex_color_use_as_albedo = true
		m.vertex_color_is_srgb = true
		m.cull_mode = BaseMaterial3D.CULL_DISABLED
		m.render_priority = 127  # 윤곽선(126) 뒤에
		mi.material_override = m
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		v._pivot.add_child(mi)
		v._trail = mi
	var k := float(v.sprite.pixel_size)
	var at := Plane3.pull(v, FRONT)
	var low := Plane3.laid(v._plane_n)
	var im: ImmediateMesh = mi.mesh
	im.clear_surfaces()
	im.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	for q: Array in r.trail_quads:
		im.surface_set_color(q[1])
		for i: int in [0, 1, 2, 0, 2, 3]:
			var p: Vector2 = q[0][i]
			im.surface_add_vertex(at + (Vector3(p.x, 0, 0) + (Vector3(0, p.y, 0) if p.y > 0.0 else low.y * p.y)) * k)
	im.surface_end()
	mi.visible = true


## 어깨 둘레로 도는 호의 중간 점(거리는 고르게 섞음)
static func _arc(a: Vector3, b: Vector3, pa: Vector3, pb: Vector3, u: float) -> Vector3:
	var va := a - pa
	var vb := b - pb
	var na := va.normalized()
	var nb := vb.normalized()
	if na.dot(nb) < -0.98 or va.length() < 0.01 or vb.length() < 0.01:
		return a.lerp(b, u)
	return pa.lerp(pb, u) + na.slerp(nb, u) * lerpf(va.length(), vb.length(), u)
