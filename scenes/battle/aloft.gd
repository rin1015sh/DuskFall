extends RefCounted
## 떠 있는 몸(2026-12-28): 날개를 치고 다리를 접는다. 인형(doll_rig)·짐승(beast_rig)이 자세를 정한 뒤 덧씌운다. 자세 이름은 그대로라 물기·숨결도 날며 한다.
## actor_view가 고도(creature.altitude)로 rig.aloft를 켠다. 날개가 없으면 다리만 늘어뜨리고 천천히 오르내린다.

const FPS := 9.0
const BEATS := 8
## 박자마다 날개 각(+ 위로) — 내려칠 때 빠르고 올릴 때 느리게
const WING := [38.0, 30.0, -4.0, -26.0, -30.0, -12.0, 12.0, 30.0]
const RISE := [-1.0, 0.0, 1.0, 2.0, 2.0, 1.0, 0.0, -1.0]


static func beat(t: float) -> int:
	return int(floorf(t * FPS)) % BEATS


static func pose(r: Node3D, name: String, t: float) -> void:
	if name in ["down", "down_fly", "rise"]:
		return
	var b := beat(t)
	for sx: float in [-1.0, 1.0]:
		var id := "wing_" + ("r" if sx < 0 else "l")
		if r.j.has(id):
			r.j[id].rotation.z += deg_to_rad(sx * WING[b])
	var core: Node3D = r.j.get("body", r.j.get("hips"))
	if core != null:
		core.position.y += RISE[b] * (0.5 if r.j.has("wing_r") else 0.25)
	for id: String in r.j:
		if id.begins_with("leg_") and r.j["leg_" + id.substr(4)].get_parent() == r.j.get("body"):
			r.j[id].rotation.x += deg_to_rad(34.0)
		elif id.begins_with("knee_") and r.j.has("body"):
			r.j[id].rotation.x += deg_to_rad(38.0)
	if r.j.has("hip_r"):  # 사람 몸: 다리를 늘어뜨리고 무릎을 조금 접는다
		r.j["hip_r"].rotation.x += deg_to_rad(8.0)
		r.j["hip_l"].rotation.x += deg_to_rad(-6.0)
		for k: String in ["knee_r", "knee_l"]:
			if r.j.has(k):
				r.j[k].rotation.x += deg_to_rad(24.0)
