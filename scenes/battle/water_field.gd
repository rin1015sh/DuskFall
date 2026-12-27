extends RefCounted
## 물 칸 자료(2026-12-27 — 물 표현 전면 개선): 칸마다 수심·흐름, 칸마다 가장 가까운 바위(와 폭포 밑)를 그림 두 장으로 만들어 물 셰이더(water_surface.gdshaderinc)에 준다.
##   field(맵 크기 RGBA8, 이어 읽기): r 수심 0~1 · g,b 흐름 방향 × 세기(0.5 = 없음, 세계 x·z) · a 트임 0~1(넓은 물일수록 1 — 바람 물결이 커진다)
##   rocks(맵 크기 RGBA8, 칸 읽기): r,g 가장 가까운 바위 가운데까지 거리(칸, −2~2) · b 반지름(0 = 없음, 1 = 1칸) · a 1 = 폭포 밑
## 수심: 물가 땅이 물보다 높으면(벼랑·축대) 발밑부터 깊고, 같은 높이면(모래톱·둑) 얕게 시작해 안으로 갈수록 깊어진다. 깊은 물(deep_water)은 언제나 깊다.
## 흐름: 길쭉한 물(강·수로)만. 가장 먼 두 끝 사이의 거리 기울기를 고르게 펴서 물길이 굽는 대로 돈다. 높이가 낮은 쪽으로, 같으면 동쪽·남쪽으로. 좁을수록 빠르다.
## 규칙에는 쓰지 않는다(화면만).

const V8: Array[Vector2i] = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, -1), Vector2i(-1, -1)]
const SHALLOW := 0.1     # 완만한 물가 첫 칸
const STEEP := 0.4       # 벼랑·축대 밑 첫 칸
const STEP := 0.135      # 한 칸 안으로 갈 때마다
const DEEP_MIN := 0.74   # 깊은 물 칸의 가장 얕은 값
const LONG := 4.0        # 길이² / 넓이가 이보다 크면 흐르는 물
const ROCKS := ["rock", "boulder", "boulder_mossy", "rubble", "stump", "headstone", "rune_stone", "column_stump"]


## cells: 물 칸 → 깊은 물인가. height: 칸 → 그림 높이(Callable). rocks: [[Vector2 가운데, 반지름, 폭포인가]…]
static func build(size: Vector2i, cells: Dictionary, height: Callable, rocks: Array) -> Dictionary:
	var depth := _depth(size, cells, height)
	var flow := {}
	var open := {}
	var wide := _shore_dist(size, cells)
	for part: Array in _parts(cells):
		_flow(part, cells, height, wide, flow)
	for c: Vector2i in cells:
		var o := float(wide[c])
		for d: Vector2i in V8:
			o = maxf(o, float(wide.get(c + d * 2, 0.0)))
		open[c] = clampf((o - 0.5) / 4.0, 0.0, 1.0)
	var img := Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	img.fill(Color(0.0, 0.5, 0.5, 0.0))
	for c: Vector2i in cells:
		var f: Vector2 = flow.get(c, Vector2.ZERO)
		img.set_pixelv(c, Color(depth[c], 0.5 + f.x * 0.5, 0.5 + f.y * 0.5, open[c]))
	# 물가 땅 칸: 이웃 물 값으로 채워 이어 읽어도 끊기지 않게(완만한 물가는 더 얕게)
	for c: Vector2i in cells:
		for d: Vector2i in V8:
			var n := c + d
			if cells.has(n) or not Rect2i(Vector2i.ZERO, size).has_point(n) or img.get_pixelv(n).r > 0.0:
				continue
			var col := Color(0, 0, 0, 0)
			var k := 0
			for e: Vector2i in V8:
				if cells.has(n + e):
					col += img.get_pixelv(n + e)
					k += 1
			col /= k
			col.r = maxf(0.01, col.r - (0.0 if float(height.call(n)) > float(height.call(c)) + 0.6 else 0.13))
			img.set_pixelv(n, col)
	return {"field": img, "rocks": _rock_img(size, rocks), "flow": flow, "depth": depth}


static func _depth(size: Vector2i, cells: Dictionary, height: Callable) -> Dictionary:
	var out := {}
	for c: Vector2i in cells:
		var v := 1.0
		var h := float(height.call(c))
		for d: Vector2i in V8:
			var n := c + d
			if cells.has(n) or not Rect2i(Vector2i.ZERO, size).has_point(n):
				continue
			v = minf(v, (STEEP if float(height.call(n)) > h + 0.6 else SHALLOW) + (0.04 if d.x != 0 and d.y != 0 else 0.0))
		out[c] = v
	for pass_i in 7:
		var moved := false
		for c: Vector2i in cells:
			for d: Vector2i in V8:
				if out.has(c + d):
					var v := float(out[c + d]) + STEP * (1.414 if d.x != 0 and d.y != 0 else 1.0)
					if v < float(out[c]) - 0.001:
						out[c] = v
						moved = true
		if not moved:
			break
	for c: Vector2i in cells:
		if bool(cells[c]):
			out[c] = maxf(float(out[c]) + 0.2, DEEP_MIN)
		out[c] = clampf(float(out[c]), 0.02, 1.0)
	return out


## 물가까지 칸 수(가장자리 칸 = 1). 맵 끝은 물가가 아니다
static func _shore_dist(size: Vector2i, cells: Dictionary) -> Dictionary:
	var out := {}
	var q: Array[Vector2i] = []
	for c: Vector2i in cells:
		for d: Vector2i in V8:
			if not cells.has(c + d) and Rect2i(Vector2i.ZERO, size).has_point(c + d):
				out[c] = 1.0
				q.append(c)
				break
	var i := 0
	while i < q.size():
		var c := q[i]
		i += 1
		for d: Vector2i in V8:
			if cells.has(c + d) and not out.has(c + d):
				out[c + d] = float(out[c]) + 1.0
				q.append(c + d)
	for c: Vector2i in cells:
		if not out.has(c):
			out[c] = 8.0
	return out


## 이어진 물 덩어리들
static func _parts(cells: Dictionary) -> Array:
	var seen := {}
	var out := []
	for c: Vector2i in cells:
		if seen.has(c):
			continue
		var q := _bfs([c], cells)
		for k: Vector2i in q:
			seen[k] = true
		out.append(q.keys())
	return out


## 시작 칸에서 물을 따라 간 칸 수
static func _bfs(from: Array, cells: Dictionary) -> Dictionary:
	var out := {}
	var q: Array[Vector2i] = []
	for c: Vector2i in from:
		out[c] = 0
		q.append(c)
	var i := 0
	while i < q.size():
		var c := q[i]
		i += 1
		for d: Vector2i in V8:  # 여덟 쪽 — 네 쪽으로 재면 가로 강의 거리가 비스듬히 기운다
			var n := c + d
			if cells.has(n) and not out.has(n):
				out[n] = int(out[c]) + 1
				q.append(n)
	return out


static func _far(d: Dictionary) -> Vector2i:
	var best: Vector2i = d.keys()[0]
	for c: Vector2i in d:
		if int(d[c]) > int(d[best]):
			best = c
	return best


static func _flow(part: Array, cells: Dictionary, height: Callable, wide: Dictionary, out: Dictionary) -> void:
	if part.size() < 6:
		return
	var a := _far(_bfs([part[0]], cells))
	var da := _bfs([a], cells)
	var b := _far(da)
	var ln := float(da[b])
	if ln * ln / part.size() < LONG:
		return  # 못·웅덩이: 흐르지 않는다
	var ha := float(height.call(a))
	var hb := float(height.call(b))
	if hb > ha + 0.1 or (absf(ha - hb) <= 0.1 and (b.x - a.x) + (b.y - a.y) * 1.2 < 0):
		var t := a
		a = b
		b = t
	# 두 끝은 한 칸이 아니라 물길 폭만큼의 띠 — 한 칸에서 재면 넓은 강이 비스듬히 흐른다
	var girth := 0.0
	for c: Vector2i in part:
		girth = maxf(girth, float(wide[c]))
	da = _bfs([a], cells)
	var db := _bfs([b], cells)
	var ends_a := part.filter(func(c: Vector2i) -> bool: return float(db[c]) >= ln - girth * 2.0)
	var ends_b := part.filter(func(c: Vector2i) -> bool: return float(da[c]) >= ln - girth * 2.0)
	da = _bfs(ends_a, cells)
	db = _bfs(ends_b, cells)
	var cur := {}
	for c: Vector2i in part:
		var g := Vector2.ZERO
		for d: Vector2i in V8:
			if da.has(c + d):
				g += Vector2(d).normalized() * float((int(da[c + d]) - int(db[c + d])) - (int(da[c]) - int(db[c])))
		cur[c] = g.normalized()
	for pass_i in 5:  # 칸 결을 편다
		var nx := {}
		for c: Vector2i in part:
			var g: Vector2 = cur[c] * 1.5
			for d: Vector2i in V8:
				g += cur.get(c + d, Vector2.ZERO)
			nx[c] = g.normalized()
		cur = nx
	for c: Vector2i in part:
		out[c] = cur[c] * clampf(1.15 - 0.17 * float(wide[c]), 0.35, 0.95)


static func _rock_img(size: Vector2i, rocks: Array) -> Image:
	var img := Image.create(size.x, size.y, false, Image.FORMAT_RGBA8)
	img.fill(Color(0.5, 0.5, 0.0, 0.0))
	var best := {}
	for r: Array in rocks:
		var p: Vector2 = r[0]
		var c0 := Vector2i(p.floor())
		for dy in range(-2, 3):
			for dx in range(-2, 3):
				var c := c0 + Vector2i(dx, dy)
				if not Rect2i(Vector2i.ZERO, size).has_point(c):
					continue
				var o := p - (Vector2(c) + Vector2(0.5, 0.5))
				var k := o.length() - float(r[1])
				if absf(o.x) >= 2.0 or absf(o.y) >= 2.0 or (best.has(c) and float(best[c]) <= k):
					continue
				best[c] = k
				img.set_pixelv(c, Color((o.x + 2.0) / 4.0, (o.y + 2.0) / 4.0, clampf(float(r[1]), 0.05, 1.0), 1.0 if bool(r[2]) else 0.0))
	return img


## 물 위에 선 바위·폭포 밑을 모은다(맵 그림 소품 + 유적 짓기의 폭포)
static func find_rocks(art: Dictionary, cells: Dictionary) -> Array:
	var out := []
	for p: Dictionary in art.get("props", []):
		var c := Vector2i(int(p["at"][0]), int(p["at"][1]))
		if cells.has(c) and ROCKS.has(String(p["id"])):
			out.append([Vector2(c) + Vector2(0.5 + float(p.get("dx", 0.0)) / 32.0, 0.95 + float(p.get("dy", 0.0)) / 32.0), _rock_r(String(p.get("v", ""))) * float(p.get("scale", 1.0)), false])
	for r: Dictionary in art.get("ruin_build", []):
		if String(r.get("kind", "")) != "falls":
			continue
		var z := float(r["z"]) + float(r.get("out", 0.4)) + 0.12
		var n := maxi(1, roundi((float(r["x1"]) - float(r["x0"])) / 0.5))
		for i in n:
			out.append([Vector2(lerpf(float(r["x0"]), float(r["x1"]), (i + 0.5) / n), z), 0.3, true])
	return out


## 그림 폭에 맞춘 물 위 반지름(칸)
static func _rock_r(v: String) -> float:
	return 0.7 if v.begins_with("large") or v.begins_with("slab") or v == "mossy" else (0.24 if v.begins_with("small") else 0.42)


static var _noise: ImageTexture


## 물결 잡음 한 장(네 갈래를 한 번에 읽는다 — 셰이더가 해시로 셈하지 않게)
static func noise_tex() -> ImageTexture:
	if _noise == null:
		var rnd := RandomNumberGenerator.new()
		rnd.seed = 61
		var b := PackedByteArray()
		b.resize(64 * 64 * 4)
		for i in b.size():
			b[i] = rnd.randi() & 255
		_noise = ImageTexture.create_from_image(Image.create_from_data(64, 64, false, Image.FORMAT_RGBA8, b))
	return _noise
