extends RefCounted
## 집 안쪽 벽면 꾸미기(2026-12-23 — 사용자: 높인 벽이 밋밋하다). 양식마다 아래(징두리)·가운데(벽지·회벽)·위(도리·처마 돌림)가 갈리고
## 기둥 사이 칸마다 창이나 벽걸이(태피스트리·그림·선반·촛대…)를 건다. 모두 벽 그물의 일부라 벽이 사라질 때 같이 사라진다.
## 벽걸이·벽지는 먹선 화풍 맵만(assets/ink_tex/wallart.png·paper.png — tools/art/make_ink_walls.py). 키 큰 가구·물체가 선 자리에는 걸지 않는다.

const Dress := preload("res://scenes/battle/building_dress.gd")
const V := preload("res://scenes/battle/view3d.gd")
const ART := {"tapestry_red": Rect2(0, 0, 40, 52), "tapestry_blue": Rect2(44, 0, 40, 52), "tapestry_green": Rect2(88, 0, 40, 52),
	"landscape": Rect2(132, 0, 44, 30), "portrait": Rect2(180, 0, 26, 34), "shield": Rect2(210, 0, 36, 32), "antlers": Rect2(132, 36, 38, 28),
	"sconce": Rect2(212, 36, 14, 28), "medallion": Rect2(176, 38, 30, 30), "shelf_jars": Rect2(0, 72, 46, 24), "shelf_books": Rect2(52, 72, 46, 24),
	"herbs": Rect2(104, 72, 46, 24), "tools": Rect2(156, 72, 40, 30), "web": Rect2(200, 72, 26, 20), "chains": Rect2(230, 72, 22, 34)}
const HANGS := {
	"cottage": ["herbs", "shelf_jars", "antlers", "tools", "shelf_books", "landscape"],
	"mill": ["tools", "herbs", "", "shelf_jars", ""],
	"shed": ["tools", ""],
	"manor": ["tapestry_red", "landscape", "shield", "tapestry_blue", "portrait", "antlers", "tapestry_green", "shelf_books"],
	"chapel": ["tapestry_blue", "medallion", "", "shelf_books"],
	"abbey": ["medallion", "tapestry_blue", ""],
	"cellar": ["chains", "", "tools", "", "shelf_jars"]}
const PAPERS := [Color(0.78, 0.5, 0.42), Color(0.6, 0.68, 0.5), Color(0.54, 0.6, 0.68), Color(0.88, 0.75, 0.53)]  # 방마다 벽지 색
const TALL := 1.7  # 이보다 키 큰 가구 뒤에는 걸지 않는다


## 벽걸이를 막는 칸(키 큰 소품·이미 건 소품·물체·계단)
static func busy(m, b: Dictionary) -> Dictionary:
	if b.has("busy"):
		return b["busy"]
	var out := {}
	var rc: Rect2i = b["rect"]
	for p: Dictionary in m.mv.art().get("props", []):
		var c := Vector2i(int(p["at"][0]), int(p["at"][1]))
		if not rc.has_point(c):
			continue
		var id := String(p["id"])
		var o: Vector2 = m.mv.kit.origin(id, m.mv.kit._variant_name(id, String(p.get("v", ""))))
		if float(p.get("dy", 0.0)) < -30.0 or String(m.mv.kit.info(id).get("layer", "")) == "stand" and o.y / V.STEP_PX > TALL:
			# 걸린 소품·키 큰 가구가 차지하는 폭만큼(옷걸이가 벽 장식 천을 덮었다)
			var wb: Rect2 = m.PropOrder.body(m.mv.kit, id, String(p.get("v", "")), bool(p.get("flip", false)))
			for x in range(floori(c.x + 0.5 + wb.position.x / V.T - 0.2), floori(c.x + 0.5 + wb.end.x / V.T + 0.2) + 1):
				out[Vector2i(x, c.y)] = true
	for y in range(rc.position.y, rc.end.y):
		for x in range(rc.position.x, rc.end.x):
			if not (m.grid.object_at(Vector2i(x, y)) as Dictionary).is_empty():
				out[Vector2i(x, y)] = true
	b["busy"] = out
	return out


## 땅속 층(제 양식을 적은 층은 그 양식대로)
static func _dug(b: Dictionary) -> bool:
	return int(b["data"].get("storey", 0)) < 0 and not bool(b["data"].get("styled", false))


static func wall(m, b: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float, row: int) -> void:
	var st: Dictionary = b["style"]
	var cellar := _dug(b)
	var kind := "cellar" if cellar or String(b["data"].get("style", "")) == "sewer" else String(b["data"].get("style", "cottage"))
	var trim: String = "timber" if kind in ["manor", "cellar"] else String(st["trim"])
	var w := x1 - x0
	var h := y1 - y0
	var top := y1 - 0.34   # 처마 돌림 아래
	var low := y0 + 0.2    # 징두리 위
	var key := "masonry" if cellar else String(st["inner"])
	var zone := int(b.get("zone", {}).get(Vector2i(floori((x0 + x1) * 0.5), row + 1), 0))
	if w < 0.9:  # 벽 끝면·짧은 토막: 기둥처럼
		m.wall(String(st["wall"]) if kind == "manor" else key, x0, x1, y0, y1, z, Color(0.92, 0.86, 0.75) if kind == "cottage" else Color(0.9, 0.9, 0.9), 0.72)
		_cornice(m, kind, trim, x0, x1, y1, z)
		return
	_skin(m, b, kind, key, zone, x0, x1, y0, y1, z, 0.8)
	# 기둥 사이 칸
	var n := maxi(1, roundi(w / minf(2.4, float(st["step"]) + 0.3)))
	var step := w / n
	var post := 0.1
	match kind:
		"manor":  # 널 징두리(칸마다 틀) + 허리 도리
			low = y0 + minf(1.3, h * 0.36)
			m.panel("planks", x0, x1, y0, low, z, 0.03, Color(0.82, 0.78, 0.76), false)
			var pn := maxi(1, roundi(w / 0.6))
			for k in pn:
				var a := x0 + w * k / pn + 0.09
				var e := x0 + w * (k + 1) / pn - 0.09
				if e - a > 0.15:
					m.wall("timber", a, e, y0 + 0.3, low - 0.17, z + 0.034, Color(1.12, 1.04, 0.96))
					m.wall("planks", a + 0.05, e - 0.05, y0 + 0.37, low - 0.24, z + 0.036, Color(0.6, 0.56, 0.54))
			m.panel("timber", x0, x1, y0, y0 + 0.18, z, 0.07, Color(0.85, 0.8, 0.78), false)
			m.panel("timber", x0, x1, low - 0.05, low + 0.08, z, 0.09, Color(1.15, 1.08, 1.0))
		"abbey", "chapel":  # 돌 밑단 + 돌띠
			low = y0 + h * 0.24
			m.panel("masonry" if kind == "chapel" else "ashlar", x0, x1, y0, low, z, 0.05, Color(0.92, 0.92, 0.92), false)
			m.panel(trim, x0, x1, low - 0.02, low + 0.12, z, 0.1)
			post = 0.14
		"cellar":
			low = y0 + 0.3
			m.panel("ashlar", x0, x1, y0, low, z, 0.08, Color(0.8, 0.8, 0.8), false)
			post = 0.17
		_:  # 나무집: 돌 밑단 + 널 허리벽
			low = y0 + minf(1.05, h * 0.3)
			if kind == "cottage":
				m.panel("planks", x0, x1, y0, low, z, 0.03, Color(0.86, 0.82, 0.78), false)
			m.panel("masonry", x0, x1, y0, y0 + 0.24, z, 0.06, Color(0.9, 0.9, 0.9), false)
			m.panel("timber", x0, x1, low - 0.05, low + 0.07, z, 0.06)
	_posts(m, kind, trim, key, x0, x1, n, step, post, y0, low, top, z)
	_cornice(m, kind, trim, x0, x1, y1, z)
	if w < 1.3:
		return
	var north: bool = row == (b["rect"] as Rect2i).position.y and not cellar and String(st["win"]) not in ["", "shutter"]
	var hangs: Array = HANGS.get(kind, [])
	for k in n:
		var cx := x0 + step * (k + 0.5)
		if step < 1.15:
			break
		if north and (k % 2 == 1 or n == 1):
			b["style_ref"].window(m, String(st["win"]), cx, low + 0.25, top - 0.16, z, false, 0.1)
			continue
		if kind == "cottage" or kind == "mill":
			if m.h01(roundi(cx * 4.0), row, 61) < 0.14:  # 가끔 가새
				var up: bool = m.h01(roundi(cx * 4.0), row, 63) < 0.5
				var ya := low + 0.1
				var yb := top - 0.24
				m.brace(trim, x0 + step * k + 0.08, ya if up else yb, x0 + step * (k + 1) - 0.08, yb if up else ya, 0.15, z + 0.03, Color(0.9, 0.9, 0.9))
				continue
		if Dress.on() and not hangs.is_empty():
			var pick: String = hangs[(k + zone * 3 + row * 5) % hangs.size()]
			if pick != "":
				_hang(m, b, pick, cx, step - post * 2.0, low, top, z, row)
	if Dress.on() and kind in ["manor", "abbey", "chapel"] and w > 3.0:  # 기둥 하나 걸러 촛대
		for k in range(1, n, 2):
			_hang(m, b, "sconce", x0 + step * k, 1.0, low, top - 0.2, z + 0.09, row)
	elif Dress.on() and kind in ["cellar", "mill", "shed"]:
		_card(m, ART["web"], x0 + 0.03, y1 - 0.36, z + 0.05)


## 벽 바탕: 장원은 방마다 색이 다른 벽지, 나머지는 양식 안벽
static func _skin(m, b: Dictionary, kind: String, key: String, zone: int, x0: float, x1: float, y0: float, y1: float, z: float, foot: float) -> void:
	if kind == "manor" and Dress.on():
		m.wall("paper", x0, x1, y0, y1, z, PAPERS[(zone + (b["rect"] as Rect2i).size.x + int(b["data"].get("storey", 0)) * 2) % PAPERS.size()], foot)
	else:
		m.wall(key, x0, x1, y0, y1, z, Color(1.0, 0.93, 0.8) if kind == "cottage" else Color(0.94, 0.94, 0.94), foot)


## 문 위 인방: 옆 벽과 같은 바탕·돌림 + 문틀 도리
static func lintel(m, b: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float, row: int) -> void:
	var st: Dictionary = b["style"]
	var cellar := _dug(b)
	var kind := "cellar" if cellar or String(b["data"].get("style", "")) == "sewer" else String(b["data"].get("style", "cottage"))
	var trim: String = "timber" if kind in ["manor", "cellar"] else String(st["trim"])
	var zone := int(b.get("zone", {}).get(Vector2i(floori((x0 + x1) * 0.5), row + 1), 0))
	_skin(m, b, kind, "masonry" if cellar else String(st["inner"]), zone, x0, x1, y0, y1, z, 0.9)
	m.panel(trim, x0 - 0.12, x1 + 0.12, y0 - 0.04, y0 + 0.16, z, 0.1, Color(1.12, 1.06, 1.0))
	_cornice(m, kind, trim, x0, x1, y1, z)


## 기둥: 돌집은 굽·몸·머리, 나무집은 통기둥
static func _posts(m, kind: String, trim: String, key: String, x0: float, x1: float, n: int, step: float, hw: float, y0: float, low: float, top: float, z: float) -> void:
	for k in n + 1:
		var x := clampf(x0 + step * k, x0 + hw, x1 - hw)
		match kind:
			"abbey", "chapel", "cellar":
				var body := "ashlar" if kind != "chapel" else "sandstone"
				m.panel(body, x - hw, x + hw, y0, top, z, 0.12, Color(1.02, 1.02, 1.0) if kind != "cellar" else Color(0.86, 0.86, 0.86), false)
				_side(m, x + hw, y0, top, z)
				m.panel("block_top", x - hw - 0.06, x + hw + 0.06, y0, y0 + 0.24, z, 0.17, Color.WHITE, false)
				m.panel("block_top", x - hw - 0.05, x + hw + 0.05, top - 0.24, top - 0.12, z, 0.15)
				m.panel("block_top", x - hw - 0.1, x + hw + 0.1, top - 0.12, top, z, 0.19, Color(1.06, 1.06, 1.04), false)
			"manor":
				m.panel(trim, x - hw, x + hw, y0, top, z, 0.08, Color(1.05, 0.98, 0.92), false)
				_side(m, x + hw, y0, top, z)
				m.panel(trim, x - hw - 0.05, x + hw + 0.05, top - 0.16, top, z, 0.12, Color(1.2, 1.12, 1.04))
			_:
				m.panel(trim, x - hw, x + hw, y0, top, z, 0.07, Color(0.98, 0.96, 0.94), false)
				_side(m, x + hw, y0, top, z)


## 기둥 오른쪽 그늘 띠(해 북서)
static func _side(m, x: float, ya: float, yb: float, z: float) -> void:
	var c := Color(0.0, 0.0, 0.0, 0.26)
	m._quad1("shade", Vector3(x, ya, z + 0.04), Vector3(x + 0.1, ya, z + 0.04), Vector3(x + 0.1, yb, z + 0.04), Vector3(x, yb, z + 0.04), Vector3(0, 0, 1), c)


## 벽 위 돌림: 굵은 도리 + 들보 끝(나무)·이빨 돌(돌)
static func _cornice(m, kind: String, trim: String, x0: float, x1: float, y1: float, z: float) -> void:
	var stone := kind in ["abbey", "chapel"]
	m.panel(trim, x0, x1, y1 - 0.34, y1 - 0.22, z, 0.06, Color(0.92, 0.9, 0.88))
	var gap := 0.4 if stone or kind == "manor" else 0.62
	var hw := 0.06 if gap < 0.5 else 0.09
	var n := maxi(1, roundi((x1 - x0) / gap))
	for k in n:
		var x := x0 + (x1 - x0) * (k + 0.5) / n
		if x1 - x0 > 0.5:
			m.panel(trim, x - hw, x + hw, y1 - 0.23, y1 - 0.1, z, 0.15, Color(1.12, 1.08, 1.04))
	m.panel(trim, x0, x1, y1 - 0.11, y1, z, 0.18 if stone else 0.13, Color(1.1, 1.06, 1.02), false)


static func _hang(m, b: Dictionary, id: String, cx: float, room_w: float, low: float, top: float, z: float, row: int) -> void:
	var r: Rect2 = ART[id]
	var w := r.size.x / 32.0
	var h := r.size.y / Dress.VK
	if w > room_w or h > top - low:
		return
	var bad := busy(m, b)
	for x in range(floori(cx - w * 0.5 + 0.1), floori(cx + w * 0.5 - 0.1) + 1):
		if bad.has(Vector2i(x, row + 1)) or m._own(m.list.find(b), Vector2i(x, row + 1)):
			return
	var y := low + (top - low + h) * 0.5
	var x0 := roundf((cx - w * 0.5) * 32.0) / 32.0
	var s := Color(0, 0, 0, 0.3)  # 벽에 진 그늘
	m._quad1("shade", Vector3(x0 + 0.1, y - h - 0.08, z + 0.045), Vector3(x0 + w + 0.07, y - h - 0.08, z + 0.045), Vector3(x0 + w + 0.07, y - 0.15, z + 0.045), Vector3(x0 + 0.1, y - 0.15, z + 0.045), Vector3(0, 0, 1), s if id in ["landscape", "portrait"] or id.begins_with("tapestry") else Color(0, 0, 0, 0.0))
	_card(m, r, x0, y, z + 0.06)


static func _card(m, r: Rect2, x: float, y: float, z: float) -> void:
	var w := r.size.x / 32.0
	var h := r.size.y / Dress.VK
	m.quad_uv("wallart", [Vector3(x, y - h, z), Vector3(x + w, y - h, z), Vector3(x + w, y, z), Vector3(x, y, z)],
		[Vector2(r.position.x, r.end.y), r.end, Vector2(r.end.x, r.position.y), r.position], Vector3(0, 0, 1), [Color.WHITE, Color.WHITE, Color.WHITE, Color.WHITE])
