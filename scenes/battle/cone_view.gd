extends RefCounted
## 적 시야 원뿔을 화면에 그릴지(표현 계층 — 2026-12-12 사용자: 적 본체가 안 보이면 원뿔도 안 보이게).
## 파티가 그 적을 볼 수 있고(GridWorld.can_see — 어둠·시야선·투명) 적 그림이 화면 안에 있을 때만 그린다.
## 그림만 숨긴다: 적의 발견·은신 판정(Stealth)은 그대로 돈다.

static var _last_sig := ""


static func shown(scene: Node, o: Node) -> bool:
	if not scene._party_sees(o):
		return false
	var v: Node3D = scene.views.get(o)
	var cam: Camera3D = scene.camera
	if v == null or cam == null or not v.is_inside_tree() or cam.is_position_behind(v.global_position):
		return false
	var vs: Vector2 = cam.get_viewport().get_visible_rect().size
	var sp := cam.unproject_position(v.global_position + Vector3(0, 0.6, 0))  # 몸 가운데
	return sp.x >= 0.0 and sp.y >= 0.0 and sp.x <= vs.x and sp.y <= vs.y


## 은신 중 탐험에서, 원뿔을 그릴 적 묶음이 바뀌었나(카메라 이동·적 걸음) — 바뀌면 바닥 표시를 다시 그린다
static func changed(scene: Node) -> bool:
	if not scene.exploring:
		return false
	var sneaking := false
	for p: Node in scene.party:
		sneaking = sneaking or p.sneaking
	if not sneaking:
		return false
	var sig := ""
	for o: Node in scene.world["grid"].creatures():
		if not o.dead and o.team != "party" and shown(scene, o):
			sig += str(o.get_instance_id()) + ","
	if sig == _last_sig:
		return false
	_last_sig = sig
	return true
