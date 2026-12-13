extends RefCounted
## 인형 손 소품(2026-12-13 — 아이템 동작): 마시기·먹이기·던지기 동안 손에 병·자루를 쥐여 준다(vfx_items가 켜고 끈다).
## 소품을 쥔 손의 무기는 잠깐 숨기고(clear가 되돌림), 바르기는 왼손에 작은 병 — 오른손 무기는 그대로(날에 바른다).
## 병 축은 손 +z(아래팔을 앞으로 들면 위쪽) — 손을 입으로 올리면 병목이 얼굴 쪽으로 자연히 기운다.

const Rig := preload("res://scenes/battle/doll_rig.gd")
enum { FLASK, VIAL, POUCH }
const NODE := "item_prop"


static func show(r: Node, kind: int, col: Color, left := false) -> void:
	var side := "l" if left else "r"
	if not r.j.has("hand_" + side):
		return  # 짐승 몸(beast_rig)은 손이 없다
	clear(r)
	var hand: Node3D = r.j["hand_" + side]
	var p := Node3D.new()
	p.name = NODE
	p.position = Vector3((1.0 if left else -1.0) * 0.3, -2.4, 0.4)  # 손가락 너머(손 공 반지름 ≈ 2.2 — 안에 묻히지 않게)
	hand.add_child(p)
	r.set_meta("prop_hand", side)
	var cork: Material = r._mat(Color("#8a6a42"), 0, Rig.K.WOOD)
	var dark: Material = r._mat(Color("#3a2a1a"), 0, Rig.K.LEATHER)
	match kind:
		FLASK, VIAL:
			var s := 1.0 if kind == FLASK else 0.75
			var liquid: Material = r._mat(col, 0, Rig.K.SKIN)
			var glass: Material = r._mat(col.lightened(0.45), 0, Rig.K.METAL)
			r._ball(p, 2.0 * s, liquid, Vector3(0, 0, 0))
			r._box(p, Vector3(1.0, 1.0, 2.0) * s, glass, Vector3(0, 0, 2.6 * s))
			r._box(p, Vector3(1.3, 1.3, 0.8) * s, cork, Vector3(0, 0, 3.9 * s))
		POUCH:
			r._ball(p, 1.9, r._mat(Color("#9a7a4e"), 0, Rig.K.LEATHER), Vector3(0, 0, 0), Vector3(1.0, 0.85, 1.0))
			r._box(p, Vector3(1.0, 1.0, 0.7), dark, Vector3(0, 0, 1.9))
	var w: Variant = r.j.get("weapon_" + side)
	if w is Node3D:
		(w as Node3D).visible = false
	r.set("_pose_sig", "")  # 다음 자세에서 인형 창을 다시 그리게


static func clear(r: Node) -> void:
	if not r.has_meta("prop_hand"):
		return
	var side := str(r.get_meta("prop_hand"))
	r.remove_meta("prop_hand")
	var hand: Variant = r.j.get("hand_" + side)
	if hand is Node3D and (hand as Node3D).has_node(NODE):
		var n := (hand as Node3D).get_node(NODE)
		(hand as Node3D).remove_child(n)
		n.queue_free()
	var w: Variant = r.j.get("weapon_" + side)
	if w is Node3D:
		(w as Node3D).visible = true
	r.set("_pose_sig", "")


static func has_prop(r: Node) -> bool:
	return r.has_meta("prop_hand")
