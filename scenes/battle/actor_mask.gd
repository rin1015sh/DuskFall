extends RefCounted
## 캐릭터 판 자리를 화면 셰이더에 넘긴다(2026-12-23 사용자: 캐릭터 검은 외곽선 빼기 · 빛을 너무 세게 받음).
## 외곽선(pixel_outline)은 캐릭터 둘레를 건너뛰고, 빛 판(pixel_light)은 캐릭터에 더하는 빛을 줄인다.

const MAX := 32


## views: 생물 → actor_view. 화면에 보이는 것만, 카메라 가운데에서 가까운 순으로 MAX개까지.
static func boxes(views: Dictionary, center: Vector3) -> PackedVector4Array:
	var near: Array = []
	for v: Node3D in views.values():
		if not is_instance_valid(v) or not v.is_visible_in_tree() or v.sprite == null or v.sprite.texture == null:
			continue
		var p: Vector3 = v.sprite.global_position
		var d := Vector2(p.x - center.x, p.z - center.z).length_squared()
		near.append([d, Vector4(p.x, p.z, v.sprite.pixel_size * v.sprite.get_item_rect().size.x * 0.5, v.global_position.y)])
	if near.size() > MAX:
		near.sort_custom(func(a: Array, b: Array) -> bool: return float(a[0]) < float(b[0]))
	var out := PackedVector4Array()
	for e: Array in near.slice(0, MAX):
		out.append(e[1])
	return out


static func apply(mats: Array, views: Dictionary, center: Vector3) -> void:
	var b := boxes(views, center)
	var n := b.size()
	b.resize(MAX)
	for m: ShaderMaterial in mats:
		if m != null:
			m.set_shader_parameter("actor_box", b)
			m.set_shader_parameter("actor_n", n)
