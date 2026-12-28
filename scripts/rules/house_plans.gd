extends RefCounted
## 건물 도면(맵 `houses`, 2026-12-22 — 사용자: 복층·다층·여러 방): 층마다 글자 평면도 하나 → 벽·방·문·복층·계단·위층 구역·겉모습.
## RulesDB가 맵을 읽을 때 expand()로 펴서 floors·links·objects·art.buildings·art.props에 넣고, 칸 표는 map_shapes가 apply_cells()로 덮는다.
## 규칙은 새로 만들지 않는다: 위층·지하는 floor_links.gd의 떼어 둔 층 구역 + 계단 연결, 복층은 같은 방 안의 높은 칸(높이 규칙 그대로).
##
## houses: [{"id", "at": [x, y](왼위 벽 칸), "base": 바닥 높이, "style": 건물 양식, "material": 벽 재질(wood·stone), "floor": 바닥 그림 재질 키(없으면 양식),
##           "roof": {...}(map_buildings와 같음), "lit", "zone": 위층·지하도 이 구역(무단 침입 등), "storeys": [1층, 2층...], "cellar": 지하 한 층, "note_ko"}]
## 층: {"rows": [...], "level": 이 층 높이 단계(다음 층까지, 기본 3), "wall_h": 그림 벽 높이, "name": {ko, en}(2층부터), "heights": {"U": 2}(글자 자리의 높이),
##      "props": [[id, 변형, x, y, "flip"?, "walk"?]](도면 안 칸, walk·깔개가 아니면 막음), "objects"·"examines"·"light_sources"·"spawns"·"figures"(굳은 사람)·"secrets"(숨은 문 — rows에서는 # 벽 칸): 맵과 같은 꼴(cell은 도면 안 칸)}
##      "hidden": [{"by": [x, y] 숨은 문 칸, "rect": [x, y, 너비, 높이]}] — 그 문을 찾을 때까지 방을 지붕처럼 덮어 그린다(화면만)}
##      "zones": [{"id", "rect": [x, y, 너비, 높이]}] — 도면 안 네모를 구역으로(방 하나가 전투 구역·진입 대화 구역 — 층마다 다르게, 2026-12-23)
##      "open"·"deck": 벽 없는 층(비계·옥상), "collapses"·"arena": 무너지는 바닥·보스 싸움터 장치(도면 안 칸)}
##      "flags": [{"rect": [x, y, 너비, 높이], "flags": ["shadow"]}] — 칸 플래그(그늘진 계단 — 관문 탑)
##      "surfaces": [{"rect", "surface"}] — 도면 안 물길 등 · "style": 이 층만 다른 양식(수레 속 = shed, 하수로 = sewer)
##      장치 연결 {"surface", "cell", "storey": k} — cell이 이 집 k층(0 = 1층, −1 = 지하) 도면 안 칸(천문관 렌즈 → 아래층 계산실)}
## 집의 "outer": [[바닥 높이, 그림 벽 높이]…] — 겉모습 층수를 도면 층수와 다르게(위층은 잠긴 살림집, 2026-12-27)
## 글자: B 책장(막고 시야도 끊는다 — 그림은 props) · # 벽 · . 바닥 · d 방문 자리 · 0~9 바닥보다 그만큼 높은 칸(복층 — 1은 오르는 계단) · U 위층 계단 · N 아래층 계단(위층의 U와 짝, 차례대로)
##       · 빈칸 " " 네모가 아닌 집의 바깥(1층은 밑의 마당 그대로) · O 뚫린 가운데(막지만 보인다 — "well")
## "shape"(집 또는 층)·"well"(층): 둘레 꼴과 뚫린 가운데 — scenes/battle/building_shape.gd 머리말. 칸과 꼴은 tools/plan_shape.py가 같이 만든다.
## 모든 층은 같은 크기 네모 안. 위층 구역은 본 지역 오른쪽 GAP칸 밖에 ROW_GAP칸씩 띄워 놓는다(거리로 재는 효과가 층을 넘지 않게 — 사거리 상한 12칸).

const GAP := 44
const ROW_GAP := 13
const LEVEL := 3
const WALL_HUNG := ["painting", "wall_shelf", "coat_pegs", "kitchen_hangings", "tapestry", "wall_tablet", "rose_window"]
const HANG_UP := 0.3  # 칸
const HANG_DY := -50.0  # 도트(칸 64) — 벽면 바로 앞
const LOCAL_LISTS := ["objects", "examines", "light_sources", "spawns", "secrets", "figures", "movers"]
const UP := {"ko": "위층으로 올라가기", "en": "Go upstairs"}
const DOWN := {"ko": "아래층으로 내려가기", "en": "Go downstairs"}
const TO_CELLAR := {"ko": "지하로 내려가기", "en": "Go down to the cellar"}


static func size_of(h: Dictionary) -> Vector2i:
	var rows: Array = h["storeys"][0]["rows"]
	return Vector2i(String(rows[0]).length(), rows.size())


static func rect_of(h: Dictionary) -> Rect2i:
	return Rect2i(Vector2i(int(h["at"][0]), int(h["at"][1])), size_of(h))


## 집의 층 목록: [{"storey": 데이터, "k": 층 번호(0 = 1층, −1 = 지하), "at": 놓인 왼위 칸, "base": 바닥 높이}]. at은 expand가 정한 "zones"에서.
static func levels(h: Dictionary) -> Array:
	var out: Array = []
	var base := int(h.get("base", 0))
	for k in (h["storeys"] as Array).size():
		var s: Dictionary = h["storeys"][k]
		var at: Array = h["at"] if k == 0 else h.get("zones", {}).get(str(k), h["at"])
		out.append({"storey": s, "k": k, "at": Vector2i(int(at[0]), int(at[1])), "base": base})
		base += int(s.get("level", LEVEL))
	if h.has("cellar"):
		var ca: Array = h.get("zones", {}).get("-1", h["at"])
		out.append({"storey": h["cellar"], "k": -1, "at": Vector2i(int(ca[0]), int(ca[1])), "base": maxi(0, int(h.get("base", 0)) - int((h["cellar"] as Dictionary).get("level", LEVEL)))})
	return out


## 맵 데이터를 편다(원본은 그대로 — 새 사전). houses가 없으면 그대로 돌려준다.
static func expand(map: Dictionary) -> Dictionary:
	if (map.get("houses", []) as Array).is_empty() or map.has("houses_open"):
		return map
	var m := map.duplicate(true)
	if not m.has("size"):  # 글자 지도
		var rw: Array = m["rows"]
		m["size"] = [String(rw[0]).length(), rw.size()]
	var sz: Array = m["size"]
	var w0 := int(sz[0])
	var h0 := int(sz[1])
	var wr: Array = m.get("world_rect", [])
	if wr.is_empty():
		wr = [0, 0, w0, h0]
		m["world_rect"] = wr
	m["houses_open"] = [w0, h0]  # 펴기 전 크기 — map_shapes가 본 지역을 이 크기로 굽는다
	# 위층·지하 자리 잡기
	var x := maxi(int(wr[0]) + int(wr[2]) + GAP, 0)
	for f: Dictionary in m.get("floors", []):  # 이미 있는 층 구역(동굴 등) 옆으로
		x = maxi(x, int(f["rect"][0]) + int(f["rect"][2]) + ROW_GAP)
	var y := 1
	var col_w := 0
	for h: Dictionary in m["houses"]:
		h["zones"] = {}
		var s := size_of(h)
		for lv: Dictionary in levels(h):
			if int(lv["k"]) == 0:
				continue
			if y + s.y + 1 > h0:
				x += col_w + ROW_GAP
				y = 1
				col_w = 0
			h["zones"][str(lv["k"])] = [x, y]
			y += s.y + ROW_GAP
			col_w = maxi(col_w, s.x)
	m["size"] = [maxi(w0, x + col_w + 1), h0]
	for key: String in ["floors", "links"] + LOCAL_LISTS:
		if not m.has(key):
			m[key] = []
	var art: Dictionary = m.get("art", {})
	m["art"] = art
	for key: String in ["buildings", "props"]:
		if not art.has(key):
			art[key] = []
	for h: Dictionary in m["houses"]:
		_open_house(m, art, h)
	return m


static func _open_house(m: Dictionary, art: Dictionary, h: Dictionary) -> void:
	var rc := rect_of(h)
	# 터에 있던 소품·칸 플래그는 도면이 대신한다
	var g: Array = h["storeys"][0]["rows"]
	var in_house := func(c: Vector2i) -> bool: return rc.has_point(c) and String(g[c.y - rc.position.y])[c.x - rc.position.x] != " "
	art["props"] = (art["props"] as Array).filter(func(p: Dictionary) -> bool: return not in_house.call(Vector2i(int(p["at"][0]), int(p["at"][1]))))
	if m.has("flags"):
		m["flags"] = (m["flags"] as Array).filter(func(f: Dictionary) -> bool: return not in_house.call(Vector2i(int(f["cell"][0]), int(f["cell"][1]))))
	var lvs := levels(h)
	var top_n: int = (h["storeys"] as Array).size()
	var outer: Array = []  # 층마다 [바닥 높이, 그림 벽 높이] — 겉모습용
	for k in top_n:
		var s: Dictionary = h["storeys"][k]
		outer.append([int(lvs[k]["base"]), float(s.get("wall_h", float(s.get("level", LEVEL)) if k < top_n - 1 else 2.2))])
	outer = h.get("outer", outer)
	for i in lvs.size():
		var lv: Dictionary = lvs[i]
		var k: int = lv["k"]
		var s: Dictionary = lv["storey"]
		var at: Vector2i = lv["at"]
		var b := {"note_ko": "%s %d층" % [String(h.get("note_ko", h["id"])), k + 1], "rect": [at.x, at.y, at.x + rc.size.x - 1, at.y + rc.size.y - 1],
			"style": s.get("style", h.get("style", "cottage")), "styled": s.has("style"), "house": h["id"], "storey": k, "base": int(lv["base"])}
		for key: String in ["lit", "floor", "wear", "wear_pick"]:
			if h.has(key):
				b[key] = h[key]
			if s.has(key):
				b[key] = s[key]
		for key: String in ["shape", "well"]:  # 둥근·여덟모·꺾인 꼴, 뚫린 가운데(building_shape.gd)
			if s.has(key) or key == "shape" and h.has(key):
				b[key] = s.get(key, h.get(key))
		if bool(s.get("rock", false)):  # 빈칸 " " = 파지 않은 바위(지하 감방): 방도 다락도 아니다 — map_buildings.gd
			b["rock"] = cells_of(s, " ").map(func(q: Vector2i) -> Array: return [at.x + q.x, at.y + q.y])
		if k == 0:
			b["outer"] = outer
			b["roof"] = h.get("roof", {"type": "ew"})
		else:
			b["wall_h"] = float(outer[k][1]) if k > 0 else float(s.get("wall_h", 2.2))
			var fl := {"id": "%s_%s" % [h["id"], "cellar" if k < 0 else "f%d" % (k + 1)], "rect": [at.x, at.y, rc.size.x, rc.size.y],
				"kind": "cellar" if k < 0 else "upper", "name": s.get("name", {"ko": "위층", "en": "Upper Floor"})}
			if k < 0:
				fl["dark"] = true
			else:
				fl["over"] = {"house": h["id"], "storey": k, "dx": at.x - rc.position.x, "dy": at.y - rc.position.y}
			(m["floors"] as Array).append(fl)
			if h.has("zone"):  # 위층·지하도 1층과 같은 구역(무단 침입·구역 이름)
				if not m.has("zones"):
					m["zones"] = []
				(m["zones"] as Array).append({"id": h["zone"], "rect": [at.x, at.y, rc.size.x, rc.size.y]})
		var steps: Array = []
		for ch: String in ["U", "N"]:
			for c: Vector2i in cells_of(s, ch):
				steps.append([at.x + c.x, at.y + c.y, ch])
		b["stairs"] = steps
		if s.has("mood"):  # 층마다 다른 빛(map_mood.gd)
			if not art.has("moods"):
				art["moods"] = []
			(art["moods"] as Array).append((s["mood"] as Dictionary).merged({"rect": [at.x, at.y, rc.size.x, rc.size.y]}))
		for z: Dictionary in s.get("zones", []):
			if not m.has("zones"):
				m["zones"] = []
			(m["zones"] as Array).append({"id": z["id"], "rect": [at.x + int(z["rect"][0]), at.y + int(z["rect"][1]), int(z["rect"][2]), int(z["rect"][3])]})
		if s.has("hidden"):
			b["hidden"] = (s["hidden"] as Array).map(func(q: Dictionary) -> Dictionary:
				return {"by": [at.x + int(q["by"][0]), at.y + int(q["by"][1])], "rect": [at.x + int(q["rect"][0]), at.y + int(q["rect"][1]), int(q["rect"][2]), int(q["rect"][3])]})
		if bool(s.get("open", h.get("open", false))):  # 벽 없는 층(비계 발판·옥상 해시계판) — deck_view.gd가 그린다
			if not art.has("decks"):
				art["decks"] = []
			if k != 0 or s.has("deck"):
				(art["decks"] as Array).append((s.get("deck", {"kind": "planks"}) as Dictionary).merged({"rect": [at.x, at.y, rc.size.x, rc.size.y], "base": int(lv["base"]), "rows": s["rows"], "home": [rc.position.x, rc.position.y, int(h.get("base", 0))]}))
		else:
			(art["buildings"] as Array).append(b)
		for e: Dictionary in s.get("collapses", []):  # 무너지는 위층 바닥: below = 떨어질 층 번호
			if not m.has("collapses"):
				m["collapses"] = []
			var ce := e.duplicate(true)
			ce["cells"] = (e["cells"] as Array).map(func(q: Array) -> Array: return [at.x + int(q[0]), at.y + int(q[1])])
			for to: Dictionary in lvs:
				if int(to["k"]) == int(e["below"]):
					ce["below"] = [int(to["at"].x) - at.x, int(to["at"].y) - at.y]
			(m["collapses"] as Array).append(ce)
		if s.has("arena"):  # 보스 싸움터 장치(arena.gd)
			var ar: Dictionary = (s["arena"] as Dictionary).duplicate(true)
			ar["shade"]["at"] = [at.x + float(ar["shade"]["at"][0]), at.y + float(ar["shade"]["at"][1])]
			if not m.has("arenas"):
				m["arenas"] = []
			(m["arenas"] as Array).append(ar)
		for p: Array in s.get("props", []):
			var q := {"id": p[0], "v": p[1], "at": [at.x + int(p[2]), at.y + int(p[3])], "flip": "flip" in p.slice(4)}
			for extra: Variant in p.slice(4):  # {"dx", "dy", "scale", "rot"} — 비스듬한 집의 가구는 칸 가운데가 아니라 벽을 따라 선다
				if extra is Dictionary:
					q.merge(extra)
			if p[0] in WALL_HUNG and int(p[3]) > 0 and String(s["rows"][int(p[3]) - 1])[int(p[2])] == "#":  # 북쪽 벽면에 건다
				q["up"] = HANG_UP if p[0] != "kitchen_hangings" else 0.0
				q["dy"] = HANG_DY
			(art["props"] as Array).append(q)
		for key: String in LOCAL_LISTS:
			for o: Dictionary in s.get(key, []):
				var q: Dictionary = o.duplicate(true)
				q["cell"] = [at.x + (float(o["cell"][0]) if key == "movers" else int(o["cell"][0])), at.y + (float(o["cell"][1]) if key == "movers" else int(o["cell"][1]))]  # 볼거리는 칸 사이에도 선다
				for link: Dictionary in q.get("lever", {}).get("links", []):
					if link.has("storey"):  # 다른 층의 도면 안 칸 → 맵 칸
						for to: Dictionary in lvs:
							if int(to["k"]) == int(link["storey"]):
								link["cell"] = [int(to["at"].x) + int(link["cell"][0]), int(to["at"].y) + int(link["cell"][1])]
						link.erase("storey")
				(m[key] as Array).append(q)
	# 계단 연결: 아래층 U ↔ 위층 N(차례대로), 지하 U ↔ 1층 N
	for k in range(-1 if h.has("cellar") else 0, top_n - 1):
		var lo: Dictionary = lvs[k] if k >= 0 else lvs[-1]
		var hi: Dictionary = lvs[k + 1]
		var us := cells_of(lo["storey"], "U")
		var ns := cells_of(hi["storey"], "N")
		for j in mini(us.size(), ns.size()):
			var a: Vector2i = (lo["at"] as Vector2i) + us[j]
			var c: Vector2i = (hi["at"] as Vector2i) + ns[j]
			(m["links"] as Array).append({"a": [a.x, a.y], "b": [c.x, c.y], "kind": "stairs", "name": UP, "name_b": TO_CELLAR if k < 0 else DOWN, "art_a": "", "art_b": "ladder.hatch" if bool((hi["storey"] as Dictionary).get("open", false)) else ""})


	for l: Dictionary in h.get("links", []):  # 층을 건너뛰는 연결(승강기·비계 창문)
		var q := l.duplicate(true)
		for e: String in ["a", "b"]:
			for lv: Dictionary in lvs:
				if int(lv["k"]) == int(l[e][0]):
					q[e] = [int(lv["at"].x) + int(l[e][1]), int(lv["at"].y) + int(l[e][2])]
		(m["links"] as Array).append(q)


static func cells_of(s: Dictionary, ch: String) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var rows: Array = s["rows"]
	for y in rows.size():
		for x in String(rows[y]).length():
			if String(rows[y])[x] == ch:
				out.append(Vector2i(x, y))
	return out


## 도면 칸의 바닥보다 높은 단계(복층)
static func rise(s: Dictionary, ch: String) -> int:
	if ch >= "0" and ch <= "9":
		return int(ch)
	return int((s.get("heights", {}) as Dictionary).get(ch, 0))


## 밟고 지나가는 소품(깔개·벽에 걸린 것)
const WALK_PROPS := ["carpet", "wall_shelf", "painting", "kitchen_hangings", "lantern_hanging", "hanging_pot", "books", "wall_tablet", "tapestry", "coat_pegs", "rose_window", "stool", "chair", "straw_scatter"]


## 칸 표(map_shapes)에 도면을 덮는다: 본 지역 밖은 막힌 빈 곳, 집 칸은 높이·재질·바닥·벽. 터에 흩뿌린 소품·표면·플래그는 치운다.
static func apply_cells(t: Dictionary, map: Dictionary) -> void:
	var MS := load("res://scripts/rules/map_shapes.gd")
	for h: Dictionary in map.get("houses", []):
		var rects: Array = levels(h).map(func(lv: Dictionary) -> Rect2i: return Rect2i(lv["at"], size_of(h)))
		t["props"] = (t["props"] as Array).filter(func(p: Dictionary) -> bool:
			var c := Vector2i(int(p["at"][0]), int(p["at"][1]))
			return not rects.any(func(r: Rect2i) -> bool: return r.has_point(c)))
		for lv: Dictionary in levels(h):
			var s: Dictionary = lv["storey"]
			var at: Vector2i = lv["at"]
			var rows: Array = s["rows"]
			for y in rows.size():
				var row := String(rows[y])
				for x in row.length():
					var i: int = MS.idx(t, at + Vector2i(x, y))
					if row[x] == " ":  # 네모가 아닌 집의 바깥(1층은 마당 그대로, 위층은 허공)
						continue
					var wall := row[x] == "#"
					t["height"][i] = int(lv["base"]) + (0 if wall else rise(s, row[x]))
					t["material"][i] = String(h.get("material", "wood")) if wall or int(lv["k"]) >= 0 else "stone"
					t["floor"][i] = "room_wood" if int(lv["k"]) >= 0 else "floor_old"
					(t["flags"] as Dictionary).erase(i)
					(t["surface"] as Dictionary).erase(i)
					if int(lv["k"]) < 0:
						t["light"][i] = 0
					if wall:
						MS.set_flag(t, i, "wall")
					elif row[x] == "O":  # 가운데가 뚫린 층: 못 지나가지만 너머가 보인다
						MS.set_flag(t, i, "impassable")
					elif row[x] == "B":
						MS.set_flag(t, i, "impassable")
						MS.set_flag(t, i, "blocks_sight")
			for fr: Dictionary in s.get("flags", []):
				for y in int(fr["rect"][3]):
					for x in int(fr["rect"][2]):
						var c := Vector2i(int(fr["rect"][0]) + x, int(fr["rect"][1]) + y)
						if String(rows[c.y])[c.x] != "#":
							for f: String in fr["flags"]:
								MS.set_flag(t, MS.idx(t, at + c), f)
			for sr: Dictionary in s.get("surfaces", []):  # 물길 등: [{"rect", "surface"}]
				for y in int(sr["rect"][3]):
					for x in int(sr["rect"][2]):
						var c := Vector2i(int(sr["rect"][0]) + x, int(sr["rect"][1]) + y)
						if not String(rows[c.y])[c.x] in "#BO":
							(t["surface"] as Dictionary)[MS.idx(t, at + c)] = String(sr["surface"])
			for p: Array in s.get("props", []):
				if not String(p[0]) in WALK_PROPS and not "walk" in p.slice(4):
					for c: Vector2i in footprint(p):
						MS.set_flag(t, MS.idx(t, at + c), "impassable")


## 소품이 차지하는 칸(도면 안): 데이터 {"size": [가로, 세로]}면 북서 칸부터 그만큼(큰 침대), 아니면 한 칸
static func footprint(p: Array) -> Array:
	var sz := [1, 1]
	for e: Variant in p.slice(4):
		if e is Dictionary and (e as Dictionary).has("size"):
			sz = e["size"]
	var out := []
	for y in int(sz[1]):
		for x in int(sz[0]):
			out.append(Vector2i(int(p[2]) + x, int(p[3]) + y))
	return out


## 본 지역 크기로 구운 칸 표를 넓힌다(오른쪽에 위층 구역 자리 — 빈 곳은 막고 시야도 끊는다). 본 지역 칸은 그대로다.
static func widen(t: Dictionary, w: int) -> Dictionary:
	var w0 := int(t["w"])
	var h := int(t["h"])
	var out := t.duplicate(true)
	out["w"] = w
	for key: String in ["height", "material", "floor"]:
		var src: Variant = t[key]
		var dst: Variant = PackedInt32Array() if key == "height" else PackedStringArray()
		dst.resize(w * h)
		for y in h:
			for x in w0:
				dst[y * w + x] = src[y * w0 + x]
			for x in range(w0, w):  # 빈 곳은 본 지역 끝 칸을 이어 간다(경계에 절벽·그늘이 생기지 않게)
				dst[y * w + x] = src[y * w0 + w0 - 1]
		out[key] = dst
	for key: String in ["flags", "surface", "light", "bridge_cells"]:
		var d := {}
		for i: Variant in t[key]:
			d[(int(i) / w0) * w + int(i) % w0 if not i is Vector2i else i] = t[key][i]
		out[key] = d
	for y in h:
		for x in range(w0, w):
			out["flags"][y * w + x] = {"impassable": true, "blocks_sight": true}
	return out
