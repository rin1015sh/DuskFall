extends RefCounted
## 사물의 위아래·앞뒤를 분명히(2026-12-23 사용자: "뭐가 위이고 아래인지 확실히"). 그림 자리만 다룬다 — 칸·막힘·규칙은 그대로.
##  1) plan(): 뭉친 소품을 제 칸 둘레에서 조금 비켜 놓고, 상에 올릴 물건(음식·책·초)은 상 위에 올린다.
##  2) sync(): 서 있는 벽 뒤로 몸이 거의 가린 가구는 감춘다(윗동만 벽 위로 삐져나와 벽에 얹힌 것처럼 보였다). 사라진 벽의 문은 밑동만.
##  3) hang(): 천장에 매단 물건은 위로 이어지는 줄과 바로 밑 바닥 그늘.

const V := preload("res://scenes/battle/view3d.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const RECTS := "res://assets/dungeon_kit/solid_rects.json"
## 자연물·잇는 담: 겹쳐 자라거나 줄지어 서는 것이 제 모습이라 옮기지 않는다
const LOOSE := ["tree", "bush", "grass", "weeds", "flowers", "rock", "boulder", "crystal", "fern", "mushroom", "toadstool", "log", "stump", "reed",
	"cattail", "hedge", "fence", "palisade", "iron_fence", "vines", "roots", "wall", "wood_railing", "railing", "bars", "crows", "rubble", "mine_track",
	"pillar", "temple_column", "bridge", "ladder", "stair", "rope_crossing", "street_tree", "skull", "bones", "house", "road", "clump", "tuft"]
## 상 위에 올릴 것 / 올려 둘 상
const TOPS := ["served_food", "dishes", "books", "papers", "scrolls", "candles", "ledger", "bottles"]
const TABLES := ["long_table", "table", "kitchen_table", "round_table", "desk", "altar", "shrine_altar", "counter"]
const CROWD := 0.2      # 작은 쪽이 이만큼 넘게 겹치면 비켜 놓는다
const HIDE := 0.5       # 벽이 이만큼 넘게 가리면 감춘다
const MOVES_X := [0, 10, -10, 20, -20, 28, -28]
const MOVES_Y := [0, 12, -12, 22, -22]
const STUB := 0.14      # 사라진 벽의 문 밑동 높이(높이 단계)

const GRAVE := Rect2(-22, -52, 44, 58)
static var _rects := {}
static var version := 0  # 물체 그림이 다시 만들어질 때마다 +1(map_surfaces) — 감추기를 다시 고른다


static func rects() -> Dictionary:
	if _rects.is_empty():
		_rects = JSON.parse_string(FileAccess.get_file_as_string(RECTS))
	return _rects


## 발밑이 앞쪽 턱·담 윗면에 가려 일직선으로 잘리지 않게(2026-12-27 — 통나무·바위 밑동이 자로 자른 듯 끊겼다): 판을 카메라 쪽으로 당긴다(화면 자리는 그대로).
## 낮은 턱(LIP 이하)만 — 진짜 벽 뒤에 선 물건은 그대로 가린다.
const LIP := 1.35


static func clear_front(mv, node: Node3D) -> void:
	var sp: Variant = node.get_meta("sprite") if node.has_meta("sprite") else null
	if not (sp is SpriteBase3D) or String(node.get_meta("kit_layer", "stand")) != "stand":
		return
	var s := sp as SpriteBase3D
	var at := node.position + Vector3(0.0, 0.0, s.position.z * node.scale.z)
	var half := s.get_item_rect().size.x * s.pixel_size * node.scale.x * 0.4
	var cx := at.x + s.position.x * node.scale.x
	var pull := 0.0
	for i in 5:
		var x := cx + half * (i - 2) / 2.0
		for j in 5:
			var t := j * 0.22
			var up: float = mv.ground_at(Vector2(x, at.z + t * V.COS_P)) - node.position.y
			if up > 0.02 and up <= LIP:
				pull = maxf(pull, up / V.SIN_P + 0.03)
	if pull > 0.0:
		s.position += Vector3(0.0, pull * V.SIN_P / node.scale.y, pull * V.COS_P / node.scale.z)


static func body(kit: RefCounted, id: String, v: String, flip := false) -> Rect2:
	var r: Variant = rects().get("%s.%s" % [id, kit._variant_name(id, v)], null)
	if r == null:
		return GRAVE if id == "grave" else Rect2()  # 입체로만 있는 비석(furniture_mesh)
	var x0 := float(r[0])
	var x1 := float(r[2])
	return Rect2(-x1 if flip else x0, float(r[1]), x1 - x0, float(r[3]) - float(r[1]))


static func _loose(id: String) -> bool:
	return LOOSE.any(func(p: String) -> bool: return id.begins_with(p))


## 소품 목록(맵 art.props 꼴) → {번호: Vector3(dx, dy 도트 1칸 = 64, 올릴 높이 단계)}. 물체(object)는 자리를 지키고 소품만 비킨다.
static func plan(mv, props: Array) -> Dictionary:
	var items: Array[Dictionary] = []
	for i in props.size():
		var p: Dictionary = props[i]
		var id := String(p["id"])
		if _loose(id) or p.has("alpha") or float(p.get("dy", 0.0)) < -30.0 or float(p.get("up", 0.0)) != 0.0 or String(mv.kit.info(id).get("layer", "stand")) == "decal":
			continue
		_item(mv, items, i, id, String(p.get("v", "")), Vector2i(int(p["at"][0]), int(p["at"][1])), Vector2(float(p.get("dx", 0.0)), float(p.get("dy", 0.0))), bool(p.get("flip", false)), float(p.get("scale", 1.0)))
	for o: Dictionary in mv.map.get("objects", []):
		var a := String(o.get("art", ""))
		if a != "" and not o.has("art_up") and not o.has("door"):
			_item(mv, items, -1, a.get_slice(".", 0), a.get_slice(".", 1), Vector2i(int(o["cell"][0]), int(o["cell"][1])), Vector2.ZERO, false, 1.0)
	var near := {}  # 4칸 덩이 → 번호들
	for k in items.size():
		var g := Vector2i(items[k]["cell"]) / 4
		if not near.has(g):
			near[g] = []
		near[g].append(k)
	var out := {}
	for k in items.size():
		var it := items[k]
		if it["i"] < 0:
			continue
		var others: Array = []
		var g := Vector2i(it["cell"]) / 4
		for gy in range(g.y - 1, g.y + 2):
			for gx in range(g.x - 1, g.x + 2):
				for q: int in near.get(Vector2i(gx, gy), []):
					if q != k and not items[q].has("on"):
						others.append(items[q])
		if String(it["id"]) in TOPS:
			var t := _table_for(it, others)
			if not t.is_empty():
				var tr: Rect2 = t["r"]
				var x := clampf(float(it["at"].x), tr.position.x + tr.size.x * 0.22, tr.end.x - tr.size.x * 0.22)
				# 발이 상판 가운데에: 상판은 상 그림 위쪽 약 45%
				var y := tr.position.y + tr.size.y * 0.3
				var z: float = t["at"].y + 3.0  # 상 판보다 살짝 앞
				out[it["i"]] = Vector3(x - it["home"].x, z - it["home"].y, (z * V.SIN_P - (y + float(it["h"]) * V.STEP_PX)) / V.STEP_PX)
				it["on"] = true
				continue
		var now := _crowd(it["r"], others)
		if now <= CROWD:
			continue
		var best := Vector2.ZERO
		var cost := now
		for dy: int in MOVES_Y:
			for dx: int in MOVES_X:
				if not _room(mv, it, dx, dy):
					continue
				var c := _crowd(Rect2(it["r"].position + Vector2(dx, dy * V.SIN_P), it["r"].size), others) + (absf(dx) + absf(dy)) * 0.0015
				if c < cost - 0.02:
					cost = c
					best = Vector2(dx, dy)
		if best != Vector2.ZERO:
			it["r"] = Rect2(it["r"].position + Vector2(best.x, best.y * V.SIN_P), it["r"].size)
			it["at"] += best
			out[it["i"]] = Vector3(best.x, best.y, 0.0)
	_settle(mv, props, out)
	return out


static func _item(mv, items: Array[Dictionary], i: int, id: String, v: String, cell: Vector2i, off: Vector2, flip: bool, k: float, loose := false) -> void:
	if not mv.grid.in_bounds(cell) or mv.grid.has_flag(cell, "wall") or not loose and _loose(id):
		return
	var b := body(mv.kit, id, v, flip)
	if b.size == Vector2.ZERO:
		return
	var h: float = mv.grid.height(cell)
	var at := Vector2((cell.x + 0.5) * V.T + off.x, (cell.y + 0.8) * V.T + off.y)
	var scr := Vector2(at.x, at.y * V.SIN_P - h * V.STEP_PX)
	items.append({"i": i, "id": id, "cell": cell, "h": h, "at": at, "home": at, "r": Rect2(scr + b.position * k, b.size * k)})


## 비켜 갈 쪽이 벽·다른 높이면 안 된다
static func _room(mv, it: Dictionary, dx: int, dy: int) -> bool:
	var c: Vector2i = it["cell"]
	for d: Vector2i in [Vector2i(signi(dx), 0), Vector2i(0, signi(dy))]:
		if d == Vector2i.ZERO:
			continue
		var n := c + d
		if not mv.grid.in_bounds(n) or mv.grid.has_flag(n, "wall") or mv.grid.height(n) != mv.grid.height(c):
			return false
	return true


## 겹친 몫의 합(작은 쪽 넓이 기준)
static func _crowd(r: Rect2, others: Array) -> float:
	var s := 0.0
	for o: Dictionary in others:
		var x := r.intersection(o["r"])
		if x.size.x > 0.0 and x.size.y > 0.0:
			s += x.get_area() / maxf(1.0, minf(r.get_area(), (o["r"] as Rect2).get_area()))
	return s


## 발밑 상자끼리 서로 파고든 쌍(점검 도구 tools/prop_overlap.gd). moved = plan()의 결과
const FOOT := 26.0  # 발밑으로 보는 높이(도트)
const CLASH := 0.3  # 작은 쪽 발밑이 이만큼 넘게 겹치면 파고든 것
const GROWN := ["tree", "bush", "grass", "weeds", "flowers", "fern", "reed", "cattail", "hedge", "vines", "roots", "clump", "tuft", "crows", "fence", "palisade", "iron_fence",
	"wall", "wood_railing", "railing", "bars", "mine_track", "bridge", "ladder", "stair", "rope_crossing", "house", "road", "mushroom", "toadstool", "banner", "clothesline"]


static func foot(r: Rect2) -> Rect2:
	var h := minf(r.size.y, FOOT)
	return Rect2(r.position.x + r.size.x * 0.1, r.end.y - h, r.size.x * 0.8, h)


static func _grown(id: String) -> bool:
	return GROWN.any(func(p: String) -> bool: return id.begins_with(p))


static func solid_items(mv, props: Array, moved: Dictionary) -> Array[Dictionary]:
	var items: Array[Dictionary] = []
	for i in props.size():
		var p: Dictionary = props[i]
		var id := String(p["id"])
		var by: Variant = moved.get(i, Vector3.ZERO)
		if by == null or by == DROP or _grown(id) or p.has("alpha") or float(p.get("dy", 0.0)) < -30.0 or float(p.get("up", 0.0)) != 0.0 or (by as Vector3).z != 0.0 or String(mv.kit.info(id).get("layer", "stand")) != "stand":
			continue
		_item(mv, items, i, id, String(p.get("v", "")), Vector2i(int(p["at"][0]), int(p["at"][1])), Vector2(float(p.get("dx", 0.0)) + by.x, float(p.get("dy", 0.0)) + by.y), bool(p.get("flip", false)), float(p.get("scale", 1.0)), true)
	for o: Dictionary in mv.map.get("objects", []):
		var a := String(o.get("art", ""))
		if a != "" and not o.has("art_up") and not o.has("door") and not _grown(a) and String(mv.kit.info(a.get_slice(".", 0)).get("layer", "stand")) == "stand":
			_item(mv, items, -1, a.get_slice(".", 0), a.get_slice(".", 1), Vector2i(int(o["cell"][0]), int(o["cell"][1])), Vector2.ZERO, false, 1.0, true)
	return items


static func clashes(mv, props: Array, moved: Dictionary) -> Array:
	var items := solid_items(mv, props, moved)
	items.sort_custom(func(x: Dictionary, y: Dictionary) -> bool: return x["r"].position.x < y["r"].position.x)
	var out: Array = []
	for i in items.size():
		var a := foot(items[i]["r"])
		for j in range(i + 1, items.size()):
			if (items[j]["r"] as Rect2).position.x > (items[i]["r"] as Rect2).end.x:
				break
			var b := foot(items[j]["r"])
			var x := a.intersection(b)
			if items[i]["h"] != items[j]["h"] or x.size.x <= 0.0 or x.size.y <= 0.0:
				continue
			var k := x.get_area() / minf(a.get_area(), b.get_area())
			if k > CLASH:
				var sc := [items[i]["i"], items[j]["i"]].filter(func(n: int) -> bool: return n >= 0 and bool((props[n] as Dictionary).get("scatter", false)))
				out.append({"a": items[i]["id"], "b": items[j]["id"], "ia": items[i]["i"], "ib": items[j]["i"], "cell": items[i]["cell"], "k": k, "scatter": not sc.is_empty()})
	return out


## 몸통끼리 많이 겹친 쌍(덤불·바위·잔해까지, 나무·울타리·벽 장식은 뺀다). 앞뒤로 선 것은 겹쳐 보여도 되므로 깊이가 한 칸 안일 때만
const HEAP := 0.42
const TALL := ["tree", "fence", "palisade", "iron_fence", "wall", "wood_railing", "railing", "bars", "mine_track", "bridge", "ladder", "stair", "rope_crossing", "house",
	"road", "banner", "clothesline", "grass", "weeds", "flowers", "reed", "cattail", "clump", "tuft", "crows", "vines", "roots", "tent", "street_tree", "hedge"]


static func heap_items(mv, props: Array, moved: Dictionary) -> Array[Dictionary]:
	var items: Array[Dictionary] = []
	for i in props.size():
		var p: Dictionary = props[i]
		var id := String(p["id"])
		var by: Vector3 = moved.get(i, Vector3.ZERO)
		if by == DROP:
			continue
		if TALL.any(func(q: String) -> bool: return id.begins_with(q)) or p.has("alpha") or p.has("up") or float(p.get("dy", 0.0)) < -30.0 or by.z != 0.0 or String(mv.kit.info(id).get("layer", "stand")) != "stand":
			continue
		_item(mv, items, i, id, String(p.get("v", "")), Vector2i(int(p["at"][0]), int(p["at"][1])), Vector2(float(p.get("dx", 0.0)) + by.x, float(p.get("dy", 0.0)) + by.y), bool(p.get("flip", false)), float(p.get("scale", 1.0)), true)
	for o: Dictionary in mv.map.get("objects", []):
		var a := String(o.get("art", ""))
		if a != "" and not o.has("art_up") and not o.has("door") and String(mv.kit.info(a.get_slice(".", 0)).get("layer", "stand")) == "stand" and not TALL.any(func(q: String) -> bool: return a.begins_with(q)):
			_item(mv, items, -1, a.get_slice(".", 0), a.get_slice(".", 1), Vector2i(int(o["cell"][0]), int(o["cell"][1])), Vector2.ZERO, false, 1.0, true)
	return items


static func heaps(mv, props: Array, moved: Dictionary) -> Array:
	var items := heap_items(mv, props, moved)
	items.sort_custom(func(x: Dictionary, y: Dictionary) -> bool: return x["r"].position.x < y["r"].position.x)
	var out: Array = []
	for i in items.size():
		for j in range(i + 1, items.size()):
			if (items[j]["r"] as Rect2).position.x > (items[i]["r"] as Rect2).end.x:
				break
			if absf(items[i]["at"].y - items[j]["at"].y) > V.T * 1.05:
				continue
			var k := _crowd(items[i]["r"], [items[j]])
			if k > HEAP:
				out.append({"a": items[i]["id"], "b": items[j]["id"], "ia": items[i]["i"], "ib": items[j]["i"], "cell": items[i]["cell"], "k": k,
					"scatter": [items[i]["i"], items[j]["i"]].any(func(n: int) -> bool: return n >= 0 and bool((props[n] as Dictionary).get("scatter", false)))})
	return out


## 그래도 몸통이 겹친 쌍 정리(2026-12-29): 흩뿌린 장식은 빼고, 똑같은 것이 한 자리에 둘이면 하나만, 직접 놓은 것은 더 멀리 비켜 놓는다.
## 잇대어 놓는 것(책장·술청)과 물체끼리(바위를 괸 버팀목)는 그대로.
const DROP := Vector3(INF, INF, INF)
const JOIN := ["bookshelf", "inn_bar", "counter"]
const FAR := [0, 16, -16, 28, -28, 40, -40, 52, -52]


static func _settle(mv, props: Array, moved: Dictionary) -> void:
	for turn in 3:
		for q: Dictionary in heaps(mv, props, moved):
			var pair: Array = [q["ia"], q["ib"]]
			if pair.any(func(n: int) -> bool: return n >= 0 and moved.get(n, Vector3.ZERO) == DROP) or q["a"] == q["b"] and JOIN.any(func(j: String) -> bool: return String(q["a"]).begins_with(j)):
				continue
			var own: Array = pair.filter(func(n: int) -> bool: return n >= 0)
			var loose: Array = own.filter(func(n: int) -> bool: return bool((props[n] as Dictionary).get("scatter", false)))
			if not loose.is_empty():
				var wild: Array = loose.filter(func(n: int) -> bool: return _loose(String((props[n] as Dictionary)["id"])))
				moved[(wild if not wild.is_empty() else loose)[-1]] = DROP  # 살림살이보다 덤불·버섯을 뺀다
			elif q["a"] == q["b"] and float(q["k"]) > 0.95 and not own.is_empty():
				moved[own[-1]] = DROP
			elif not own.is_empty():
				_push(mv, props, moved, own)


## 직접 놓은 소품 하나를 가장 덜 겹치는 가까운 자리로(두 소품이면 덜 움직이는 쪽)
static func _push(mv, props: Array, moved: Dictionary, own: Array) -> void:
	var items := heap_items(mv, props, moved)
	var best: Array = [INF, -1, Vector2.ZERO]
	for it: Dictionary in items:
		if not it["i"] in own:
			continue
		var others := items.filter(func(o: Dictionary) -> bool: return o["i"] != it["i"] and absi(o["cell"].x - it["cell"].x) <= 3 and absi(o["cell"].y - it["cell"].y) <= 3)
		for dy: int in MOVES_Y:
			for dx: int in FAR:
				if (dx != 0 or dy != 0) and _room(mv, it, dx, dy):
					var c := _crowd(Rect2(it["r"].position + Vector2(dx, dy * V.SIN_P), it["r"].size), others) + (absf(dx) + absf(dy)) * 0.002
					if c < best[0]:
						best = [c, it["i"], Vector2(dx, dy)]
	if best[1] >= 0:
		moved[best[1]] = (moved.get(best[1], Vector3.ZERO) as Vector3) + Vector3(best[2].x, best[2].y, 0.0)


static func _table_for(it: Dictionary, others: Array) -> Dictionary:
	for o: Dictionary in others:
		var d: Vector2i = o["cell"] - it["cell"]
		if String(o["id"]) in TABLES and absi(d.y) <= 1 and absi(d.x) <= 1 and (o["r"] as Rect2).intersects(it["r"]):
			return o
	return {}


# ── 벽 뒤 가구·사라진 벽의 문 ───────────────────────
## 벽이 바뀔 때만 다시 고른다(m = map_buildings). 감추기는 판(자식)만 — 노드의 visible은 지붕·숨은 방·벽걸이가 쓴다.
static func sync(m, b: Dictionary, i: int) -> void:
	var low: Dictionary = b.get("low", {})
	var sig := [bool(b["open"]), bool(b.get("front_down", false)), low.hash(), version]
	if sig == b.get("order_sig", []):
		return
	b["order_sig"] = sig
	var rc: Rect2i = b["rect"]
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			for n: Node3D in m.mv._props_at.get(c, []):
				if is_instance_valid(n):
					_show(n, not bool(b["open"]) or not _behind(m, b, i, c, n))
			for n: Node in m.mv._surf_nodes.get(c, []):
				if is_instance_valid(n) and n.has_meta("map_object"):
					if n.has_meta("door_obj"):
						_stub(m, n as Node3D, bool(b["open"]) and _door_down(m, b, i, c))
					else:
						_show(n as Node3D, not bool(b["open"]) or not _behind(m, b, i, c, n as Node3D))


static func _show(n: Node3D, on: bool) -> void:
	for ch: Node in n.get_children():
		if ch is Node3D:
			(ch as Node3D).visible = on


## 남쪽에 선 벽이 몸통의 HIDE 넘게 가리나
static func _behind(m, b: Dictionary, i: int, c: Vector2i, n: Node3D) -> bool:
	if String(n.get_meta("kit_layer", "stand")) == "decal":
		return false
	var r := body(m.mv.kit, String(n.get_meta("kit_id", "")), String(n.get_meta("kit_variant", "")))
	var tall := maxf(-r.position.y / V.STEP_PX * n.scale.x, 0.1)
	var lift: float = n.position.y - m._base(c)  # 벽에 걸거나 상에 올린 높이
	for k in range(1, 7):
		var w := c + Vector2i(0, k)
		if not m._own(i, w):
			continue
		var top: float = m._wall_vis.get(w, m.wall_top(w)) - m._base(c)
		var hid: float = top - (w.y + 0.5 - m.HT - n.position.z) * V.SIN_P * V.T / V.STEP_PX - lift  # 벽 윗면 뒷변이 이 물건 자리에서 가리는 높이
		if hid > tall * HIDE:
			return true
	return false


static func _door_down(m, b: Dictionary, i: int, c: Vector2i) -> bool:
	if c.y == int(b["front_y"]):
		return bool(b.get("front_down", false))
	var low: Dictionary = b.get("low", {})
	for d: Vector2i in [Vector2i.LEFT, Vector2i.UP]:
		if m._own(i, c + d) and m._own(i, c - d):
			return low.has(c + d) and low.has(c - d)
	return false


## 문이 선 벽이 사라졌다: 문짝 밑동만 남긴다(허공에 문짝 하나가 서 있었다)
static func _stub(m, n: Node3D, down: bool) -> void:
	var st: Node3D = n.get_node_or_null("Stub")
	if down and st == null:
		var solid := bool(n.get_meta("solid", false))
		var s := Kit3D.make(m.mv.kit, String(n.get_meta("kit_id")), String(n.get_meta("kit_variant")),
			(n.get_meta("solid_opts", {}) as Dictionary).merged({"stub": true, "h": 0.32}, true) if solid else {"clip_up": STUB * V.STEP_PX})
		st = Node3D.new()
		st.name = "Stub"
		n.add_child(st)
		st.add_child(s)
		if not solid:
			s.scale.y = V.UPRIGHT / n.scale.y * n.scale.x  # 부모 배율이 한 번 더 곱해진다
		s.scale.x = 1.0
		var tint: Variant = n.get_meta("sprite") if n.has_meta("sprite") else null
		if tint is SpriteBase3D and (s.get_meta("sprite") if s.has_meta("sprite") else null) is SpriteBase3D:
			(s.get_meta("sprite") as SpriteBase3D).modulate = (tint as SpriteBase3D).modulate
	_show(n, not down)
	if st != null:
		st.visible = down


## 바위를 괸 버팀목(부수면 on_break roll로 이웃 바위가 구른다): 바위보다 한 칸 뒤라 온 크기로 그리면 바위에 꽂힌 표지판처럼 보인다 — 짧게, 바위 옆으로
const WEDGE_K := 0.6
const WEDGE_X := -0.4

static func wedge(obj: Dictionary) -> bool:
	return (obj.get("on_break", []) as Array).any(func(e: Variant) -> bool: return e is Dictionary and (e as Dictionary).has("roll"))


# ── 매단 물건 ───────────────────────────────────────
## 줄(위로 ROPE만큼, 끝은 어둠으로 사라짐)과 바닥 그늘. n의 발 = 매단 자리 바로 밑 바닥.
const ROPE := 2.2

static func hang(mv, n: Node3D, up: float) -> Node3D:
	var r := body(mv.kit, String(n.get_meta("kit_id", "")), String(n.get_meta("kit_variant", "")))
	var holder := Node3D.new()
	holder.name = "Hang"
	var y0: float = up * mv.kit.px / V.STEP_PX - r.position.y / V.STEP_PX - 0.06
	var mesh := ImmediateMesh.new()
	mesh.surface_begin(Mesh.PRIMITIVE_TRIANGLES)
	for q: Array in [[-1.5, 1.5, Color(0.05, 0.04, 0.03)], [-0.5, 0.5, Color(0.62, 0.52, 0.36)]]:  # 줄: 먹선 바탕 + 밝은 가운데
		var a := float(q[0]) / 32.0
		var e := float(q[1]) / 32.0
		var z := 0.0 if q[1] > 0.6 else 0.004
		var c0: Color = q[2]
		var c1 := Color(c0, 0.0)
		for t: Array in [[a, y0, c0], [e, y0, c0], [e, y0 + ROPE, c1], [a, y0, c0], [e, y0 + ROPE, c1], [a, y0 + ROPE, c1]]:
			mesh.surface_set_color(t[2])
			mesh.surface_add_vertex(Vector3(t[0], t[1], z))
	mesh.surface_end()
	var mi := MeshInstance3D.new()
	mi.mesh = mesh
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true
	mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	mi.material_override = mat
	holder.add_child(mi)
	var sh := Sprite3D.new()
	sh.texture = mv.decor_b.blob_tex()
	sh.pixel_size = clampf(r.size.x / V.T * 0.95, 0.4, 1.6) / 64.0
	sh.shaded = false
	sh.render_priority = 2
	sh.rotation.x = -PI / 2.0
	sh.scale = Vector3(1.0, 0.8, 1.0)
	sh.position.y = 0.014
	holder.add_child(sh)
	holder.position = n.position
	return holder
