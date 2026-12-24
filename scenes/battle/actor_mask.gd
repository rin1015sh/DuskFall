extends RefCounted
## 캐릭터 판 자리를 화면 셰이더에 넘긴다(2026-12-23 사용자: 캐릭터 검은 외곽선 빼기 · 빛을 너무 세게 받음).
## 외곽선(pixel_outline)은 캐릭터 둘레를 건너뛰고, 빛 판(pixel_light)은 캐릭터에 더하는 빛을 줄인다.

const MAX := 32


## views: 생물 → actor_view. 화면에 보이는 것만, 카메라 가운데에서 가까운 순으로 MAX개까지. 결과 [세운 판, 눕힌 판](actor_plane.gd)
static func boxes(views: Dictionary, center: Vector3) -> Array[PackedVector4Array]:
	var near: Array = []
	for v: Node3D in views.values():
		if not is_instance_valid(v) or not v.is_visible_in_tree() or v.sprite == null or v.sprite.texture == null:
			continue
		var p: Vector3 = v.sprite.global_position
		var d := Vector2(p.x - center.x, p.z - center.z).length_squared()
		var half: float = v.sprite.pixel_size * v.sprite.get_item_rect().size.x * 0.5
		var pl: Vector3 = v.Plane3.plane_of(v)
		near.append([d, Vector4(p.x, p.z, half, v.global_position.y), Vector4(pl.x, pl.y, pl.z, 0.0)])
	if near.size() > MAX:
		near.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	var up := PackedVector4Array()
	var low := PackedVector4Array()
	for e: Array in near.slice(0, MAX):
		up.append(e[1])
		low.append(e[2])
	return [up, low]


## 외곽선·빛 판 재질(mats)과, 가려진 파티원 실루엣(_xray — 다른 캐릭터가 가린 자리는 비추지 않는다)에 넣는다
static func apply(mats: Array, views: Dictionary, center: Vector3) -> void:
	var b := boxes(views, center)
	var n := b[0].size()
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
			m.set_shader_parameter("actor_n", n)
