extends RefCounted
## 인물 그림을 화면 도트 격자에 앉힌다(2027-01-02 — 인물만 반 도트씩 어긋나 둘레에 옅은 테가 비쳤다).
## 인형 그림 1화소는 이미 1도트지만 선 자리가 도트 사이에 걸린다 → 그리기 직전에 반 도트 안에서 가장 가까운 도트로 옮긴다.
## 그림·체형·칸 자리는 그대로, 세운 판의 z(앞뒤)도 그대로다(actor_mask가 z로 캐릭터를 알아본다).

const STILL := "still_figure"  # 생물이 아닌 사람 그림(굳은 행인·컷신 대역) — 이 묶음의 Sprite3D도 캐릭터로 다룬다


## sp의 왼쪽 위 모서리를 도트 격자에 맞추는 이동(세계). b = 도트 카메라 기준틀, step = 세계 도트 크기
static func offset(corner: Vector3, b: Basis, step: float) -> Vector3:
	var a := corner.dot(b.x) / step
	var v := corner.dot(b.y) / step
	return Vector3((roundf(a) - a) * step / b.x.x, (roundf(v) - v) * step / b.y.y, 0.0)


static func corner_of(sp: Sprite3D) -> Vector3:
	var r := sp.get_item_rect()
	return sp.global_transform * (Vector3(r.position.x, r.end.y, 0.0) * sp.pixel_size)


## holder(그림 판들의 부모)를 base 자리에서 도트에 맞춰 옮긴다
static func seat(holder: Node3D, base: Vector3, sp: Sprite3D, b: Basis, step: float) -> void:
	if sp.texture == null:
		return
	var moved := holder.position - base
	var off := offset(corner_of(sp) - moved, b, step)
	if off.is_equal_approx(moved):
		return
	holder.position = base + off
	_flush(holder)


## 그리기 직전(frame_pre_draw)에는 엔진이 자리 바뀜을 모아 전하지 않으므로 직접 전한다
static func _flush(n: Node) -> void:
	if n is Node3D:
		(n as Node3D).force_update_transform()
	for c in n.get_children():
		if not c is Viewport:
			_flush(c)


## 보이는 생물 그림 전부 + 굳은 사람
static func apply(views: Dictionary, stills: Array, cam: Camera3D, step: float) -> void:
	var b := cam.transform.basis
	for v: Variant in views.values():
		if is_instance_valid(v) and v._cutout and v.is_visible_in_tree():
			seat(v._body, Vector3(0, float(int(v.creature.altitude)), 0), v.sprite, b, step)
	for s: Sprite3D in stills:
		if s.is_visible_in_tree():
			seat(s.get_parent(), Vector3.ZERO, s, b, step)
