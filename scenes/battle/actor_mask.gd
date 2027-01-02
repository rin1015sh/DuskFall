extends RefCounted
## 캐릭터 판 자리를 화면 셰이더에 넘긴다(2026-12-23 사용자: 캐릭터 검은 외곽선 빼기 · 빛을 너무 세게 받음).
## 외곽선(pixel_outline)은 캐릭터 둘레를 건너뛰고, 빛 판(pixel_light)은 캐릭터에 더하는 빛을 줄인다.

const MAX := 64  # 셰이더의 actor_box 길이와 같아야 한다(actor_mask.gdshaderinc·pixel_outline)
const NO_FLOOR := Vector4(0.0, 0.0, 1e6, 0.0)  # 눕힌 판이 없다(굳은 사람)


## views: 생물 → actor_view. 화면에 보이는 것만, 카메라 가운데에서 가까운 순으로 MAX개까지. 결과 [세운 판, 눕힌 판](actor_plane.gd)
## cam을 주면 화면에 걸리지 않는 캐릭터는 뺀다(렉 줄이기 6차 — 셰이더가 화소마다 이 목록을 훑는다. 그림은 같다)
static func boxes(views: Dictionary, center: Vector3, cam: Camera3D = null, stills: Array = []) -> Array[PackedVector4Array]:
	var near: Array = []
	for v: Node3D in views.values():
		if not is_instance_valid(v) or not v.is_visible_in_tree() or v.sprite == null or v.sprite.texture == null:
			continue
		var p: Vector3 = v.sprite.global_position
		if cam != null and not _on_screen(cam, v.sprite):
			continue
		var d := Vector2(p.x - center.x, p.z - center.z).length_squared()
		var half: float = v.sprite.pixel_size * v.sprite.get_item_rect().size.x * 0.5
		var pl: Vector3 = v.Plane3.plane_of(v)
		near.append([d, Vector4(p.x, p.z, half, v.global_position.y), Vector4(pl.x, pl.y, pl.z, 0.0)])
	for s: Sprite3D in stills:  # 굳은 사람(dot_seat.STILL)
		if s.texture == null or not s.is_visible_in_tree() or cam != null and not _on_screen(cam, s):
			continue
		var at := s.global_position
		near.append([Vector2(at.x - center.x, at.z - center.z).length_squared() + 1e4, Vector4(at.x, at.z, s.pixel_size * s.get_item_rect().size.x * 0.5, at.y - 9.0), NO_FLOOR])
	if near.size() > MAX:
		near.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	var up := PackedVector4Array()
	var low := PackedVector4Array()
	for e: Array in near.slice(0, MAX):
		up.append(e[1])
		low.append(e[2])
	return [up, low]


## 캐릭터 둘레 가라앉히기가 닿는 데(몸 가운데에서 1.3칸)까지 넉넉히
const REACH := 2.5


static func _on_screen(cam: Camera3D, sp: SpriteBase3D) -> bool:
	var at := cam.transform.affine_inverse() * sp.global_position
	var box: Vector2 = sp.get_item_rect().size * sp.pixel_size
	var half := cam.size * 0.5
	var px: Vector2 = cam.get_viewport().get_visible_rect().size
	return absf(at.x) < half * px.x / maxf(px.y, 1.0) + box.x + REACH and absf(at.y) < half + box.y + REACH


## 외곽선·빛 판 재질(mats)과, 가려진 파티원 실루엣(_xray — 다른 캐릭터가 가린 자리는 비추지 않는다)에 넣는다
static func apply(mats: Array, views: Dictionary, center: Vector3, cam: Camera3D = null, stills: Array = []) -> void:
	var b := boxes(views, center, cam, stills)
	var n := b[0].size()
	var mid := PackedVector3Array()
	if cam != null:
		var inv := cam.transform.affine_inverse()
		for k in n:
			var e := b[0][k]
			mid.append(inv * Vector3(e.x, e.w + 0.8, e.y) if b[1][k] != NO_FLOOR else Vector3(0, 0, -1e6))  # 굳은 사람 둘레 바닥은 가라앉히지 않는다
	mid.resize(MAX)
	b[0].resize(MAX)
	b[1].resize(MAX)
	var all := mats.duplicate()
	for v: Node3D in views.values():
		if is_instance_valid(v) and v._xray != null and v._xray.is_visible_in_tree():
			all.append(v._xray.material_override)
	for m: ShaderMaterial in all:
		if m != null:
			m.set_shader_parameter("actor_box", b[0])
			m.set_shader_parameter("actor_low", b[1])
			m.set_shader_parameter("actor_mid", mid)  # 외곽선 셰이더만 쓴다
			m.set_shader_parameter("actor_n", n)
