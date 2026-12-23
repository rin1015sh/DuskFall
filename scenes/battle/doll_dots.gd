extends RefCounted
## 인형 부위를 화면 도트 단위로만 옮긴다(2026-12-23 — "서 있을 때 몸의 도트가 계속 바뀐다").
## 인형은 3D를 창 1화소 = 1도트로 찍으므로, 관절을 소수 도트만큼 옮기거나 1~2° 돌리면 음영·윤곽이 매번 다시 찍혀 지글거린다.
## 카메라 화면과 나란하게(깊이는 그대로) 정수 도트만 옮기면 부위 안의 도트는 하나도 바뀌지 않고 부위끼리만 어긋난다.
## 쓰는 곳: 동작 키 `<관절>_dot`(body_templates.json doll_anims — [가로 도트(오른쪽 +), 세로 도트(위 +), 0]), 짐승 서 있기(beast_idle).

## 짐승 서 있기 한 고리의 박자 수와 부위별 자리(도트, 땅 기준) — 머리·날개는 몸보다 한 박 늦게 따라온다
const BEATS := 8
const BODY := [0, 0, 1, 1, 1, 1, 0, 0]
const LATE := [0, 0, 0, 1, 1, 1, 1, 0]
const TAIL := [0, 0, 1, 1, 0, 0, -1, -1]


## 지난 자세에서 옮긴 관절을 제자리로
static func reset(r: Node3D) -> void:
	for n: Node3D in r.j.values():
		if n.has_meta("rest_pos"):
			n.position = n.get_meta("rest_pos")


## 관절(과 그 아래 전부)을 화면에서 px 도트만큼 옮긴다. 각도를 다 정한 뒤에 부른다(부모가 돌면 옮긴 방향도 돈다).
static func shift(r: Node3D, joint: String, px: Vector2) -> void:
	px = px.round()
	if px == Vector2.ZERO or not r.j.has(joint):
		return
	var n: Node3D = r.j[joint]
	if not n.has_meta("rest_pos"):
		n.set_meta("rest_pos", n.position)
	var c: Basis = r.cam.transform.basis
	n.position += r._rel(n.get_parent()).basis.inverse() * (c.x * px.x + c.y * px.y)


static func beat(u: float) -> int:
	return clampi(int(floorf(u * BEATS + 0.0001)), 0, BEATS - 1)


## 짐승 서 있기: 몸이 1도트 오르내리고 발은 땅에 그대로, 머리·날개는 늦게, 꼬리 끝은 좌우로. 마디 몸(worm)은 마디가 물결처럼 옆으로.
static func beast_idle(r: Node3D, u: float) -> void:
	var b := beat(u)
	var side := Vector2.RIGHT if absf(r.root.basis.z.z) >= absf(r.root.basis.z.x) else Vector2.DOWN  # 몸 옆 방향이 화면에서 가는 쪽(DOWN = 위로 +y)
	if r.body_kind == "worm":
		var prev := 0
		var i := 0
		while r.j.has("seg_%d" % i):
			var at: int = TAIL[posmod(b - i, BEATS)]
			shift(r, "seg_%d" % i, side * (at - prev))
			prev = at
			i += 1
		shift(r, "head", Vector2(0, LATE[b]))
		return
	shift(r, "body", Vector2(0, BODY[b]))
	for id: String in r.j:
		if r.j[id].get_parent() == r.j["body"] and (id.begins_with("leg_") or id.begins_with("yaw_")):
			shift(r, id, Vector2(0, -BODY[b]))
	for id: String in ["head", "wing_r", "wing_l"]:
		shift(r, id, Vector2(0, LATE[b] - BODY[b]))
	shift(r, "tail2" if r.j.has("tail2") else "tail", side * TAIL[b])
