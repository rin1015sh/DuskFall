extends RefCounted
## 함정 그림(2026-12-14): world["traps"]의 함정을 키트 그림으로 그린다. 그전에는 함정 그림이 없었다(발견하면 붉은 칸만 — highlights.gd).
##   숨은 함정(armed·발견 안 됨)은 그리지 않는다(들키면 안 된다). 발견했거나 발동·해제된 함정만 보인다.
##   art = 장전된 모습("자산.변형"), art_spent = 발동한 뒤 모습(없으면 art 그대로). 해제된 함정은 art를 흐리게.
## battle_scene._refresh가 매번 부른다 — 서명(id·칸·그림)이 같으면 노드를 그대로 둔다.

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const V := preload("res://scenes/battle/view3d.gd")


static func art_of(t: Dictionary) -> String:
	var state := str(t.get("state", "armed"))
	if state == "armed" and not t.get("found", false):
		return ""
	if state == "spent":
		return str(t.get("art_spent", t.get("art", "")))
	return str(t.get("art", ""))


static func sync(mv: Node3D, traps: Array) -> void:
	if mv == null or mv.get("kit") == null or mv.sorted == null:
		return
	var nodes: Dictionary = mv.get_meta("trap_nodes", {})
	var want := {}
	for t: Dictionary in traps:
		var art := art_of(t)
		if art == "" or not "." in art:
			continue
		var key := "%s|%d,%d|%s|%s" % [str(t.get("id", "")), int(t["cell"][0]), int(t["cell"][1]), art, str(t.get("state", ""))]
		want[key] = t
	for k: String in nodes.keys():
		if not want.has(k):
			if is_instance_valid(nodes[k]):
				nodes[k].queue_free()
			nodes.erase(k)
	for k: String in want:
		if nodes.has(k):
			continue
		var t: Dictionary = want[k]
		var c := Vector2i(int(t["cell"][0]), int(t["cell"][1]))
		var art := art_of(t)
		var n: Node3D = Kit3D.make(mv.kit, art.get_slice(".", 0), art.get_slice(".", 1))
		n.position = V.pos(c, float(mv.grid.height(c)))
		n.position.y = mv.ground_at(Vector2(n.position.x, n.position.z)) + (0.004 if n.rotation.x != 0.0 else 0.0)
		if n.rotation.x != 0.0:
			mv.decor_b._lay_on_ground(n)
		var tint: Color = mv._tint(c)
		if str(t.get("state", "")) == "disarmed":
			tint = tint * Color(0.6, 0.6, 0.6)
		Kit3D.tint(n, tint)
		mv.sorted.add_child(n)
		nodes[k] = n
	mv.set_meta("trap_nodes", nodes)


## 압력판 그림(2026-12-14 — world["plates"], plates.gd art_of: 숨은 판은 그리지 않음, 눌리면 pressed 그림). 서명이 같으면 노드를 그대로 둔다.
static func sync_plates(mv: Node3D, plates: Array) -> void:
	if mv == null or mv.get("kit") == null or mv.sorted == null:
		return
	var P: Variant = load("res://scripts/rules/plates.gd")
	var nodes: Dictionary = mv.get_meta("plate_nodes", {})
	var want := {}
	for p: Dictionary in plates:
		var art: String = P.art_of(p)
		if art == "" or not "." in art:
			continue
		want["%s|%d,%d|%s" % [str(p.get("id", "")), int(p["cell"][0]), int(p["cell"][1]), art]] = [p, art]
	for k: String in nodes.keys():
		if not want.has(k):
			if is_instance_valid(nodes[k]):
				nodes[k].queue_free()
			nodes.erase(k)
	for k: String in want:
		if nodes.has(k):
			continue
		var p: Dictionary = want[k][0]
		var art: String = want[k][1]
		var c := Vector2i(int(p["cell"][0]), int(p["cell"][1]))
		var n: Node3D = Kit3D.make(mv.kit, art.get_slice(".", 0), art.get_slice(".", 1))
		n.position = V.pos(c, float(mv.grid.height(c)))
		n.position.y = mv.ground_at(Vector2(n.position.x, n.position.z)) + (0.003 if n.rotation.x != 0.0 else 0.0)
		if n.rotation.x != 0.0:
			mv.decor_b._lay_on_ground(n)
		Kit3D.tint(n, mv._tint(c))
		mv.sorted.add_child(n)
		nodes[k] = n
	mv.set_meta("plate_nodes", nodes)
