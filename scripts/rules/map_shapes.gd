extends RefCounted
## 맵 굽기: 맵 데이터 → 칸 표(cell table). 규칙(map_loader → GridWorld)과 그림(map_view 바닥 그림·소품)이 같은 표를 읽는다.
## 화면 좌표를 모른다. 같은 맵·같은 seed면 늘 같은 표.
##
## 맵 꼴 두 가지(같이 써도 된다 — 글자 지도가 맨 아래층):
##   글자 지도: "rows"(줄) + "legend"(글자 → material·height·flags·surface) + art.floors(글자 → 키트 바닥)
##   도형 층:   "size": [w, h], "seed", "layers": [층...] — 위에서 아래로 차례로 덮는다
## 그다음 맵 "stamps"(지형 프리셋)를 찍는다(옛 순서 그대로).
##
## 층(type) — 좌표는 칸 단위(소수 가능, 칸 가운데 = x + 0.5):
##   fill    {material, floor, height}                       온 맵
##   terrain {base, noise, features, erode, paint, ...}      자연 지형 높이 밭(봉우리·능선·고원·골짜기 — map_terrain.gd 머리말)
##   region  {points, height, height_mode set|add, wobble, material, floor, edge slope|cliff|none, run, climb: [[x, y]],
##            surface(""면 지움), surface_chance(칸마다 확률 — 거미줄 덩어리 등)}
##           다각형 안(외곽선을 wobble칸 잡음으로 흔듦). edge slope = 바깥으로 run칸마다 1단계씩 내려가는 비탈 띠(걸어서 오른다),
##           cliff = 그대로 끊김(2단계 이상이면 절벽 — climb 칸만 오르기 지점)
##   path    {points, width, material, floor, grade(기본 true), wobble, surface}
##           부드러운 곡선 띠. grade면 높이를 깎고 채워 가운데 줄이 칸마다 1단계 이하(걸어서 간다). 벽·통행 막힘을 지운다.
##           surface = ""면 표면을 지운다(물을 건너는 여울·다리 자리). bridge = "wood"면 물을 건너는 구간이 다리:
##           규칙상 마른 칸, 그림은 그 아래에 원래 물을 그리고 곡선을 따라 이어진 판자 그물을 놓는다(칸 표 bridges·bridge_cells)
##   river   {points, width: n 또는 [시작, 끝], surface(기본 water), material, floor, bank, bank_floor, bank_width,
##            deep_width, deep_surface(기본 deep_water), deep_flags(기본 ["impassable"]), height(물높이 하나 — 띠 전체를 그 높이로)}
##           곡선 띠에 물 표면, 높이는 깎기만(물은 언덕을 오르지 않는다), 둑 재질. deep_width면 가운데 깊은 물길(기본 통행 막힘 —
##           다리·여울 길(path)이 건너는 자리만 지나간다)
##   wall    {points, thick, breaks, material, out}     꺾인 선을 따라 벽(breaks = 무너진 틈 비율 — 다른 길이 된다,
##            out 1·−1 = 진행 오른쪽·왼쪽에 한 줄 더(두께 2, 닫힌 고리는 1 = 바깥), 틈은 두 줄에 같이)
##   stamp   {preset, at, rot, flip, base}              지형 프리셋(map_stamps.gd)
##   flags   {points, flags, remove}                     다각형 안에 플래그(remove면 지움)
##   light   {points, light: bright|dim|dark}            다각형 안 기본 빛
##   mask {at, rows, legend} 글자 그림으로 덮기(떠 있는 섬 — tools/maps/isles.py)
##   scatter {points(없으면 온 맵), props: [[id, 무게, 변형?]...], density, min_gap, block, avoid_floors(이 바닥 칸은 비움)}
##           칸마다 확률 density로 소품(같은 seed면 같은 자리). 벽·표면·길·오르기·생물·물체·이동 칸은 비운다. block이면 통행 막힘.
##
## 칸 표: {"w", "h", "height": PackedInt32Array, "material": PackedStringArray, "floor": PackedStringArray("" = 재질 기본 그림),
##         "flags": {칸 번호: {플래그: true}}, "surface": {칸 번호: 표면 id}, "light": {칸 번호: 빛 단계},
##         "props": [{"id", "v", "at", "flip"}](층이 만든 소품 — 맵 art.props·stamps 소품은 따로)}

const MapStamps := preload("res://scripts/rules/map_stamps.gd")
const MapTerrain := preload("res://scripts/rules/map_terrain.gd")
const HousePlans := preload("res://scripts/rules/house_plans.gd")
const CaveLid = preload("res://scripts/rules/cave_lid.gd")
const RampartCells := preload("res://scripts/rules/rampart_cells.gd")
const LIGHT := {"bright": 2, "dim": 1, "dark": 0}
const DEFAULT_MATERIAL := "stone"

static var _cache := {}


## 맵을 굽는다(같은 맵 데이터는 한 번만 — 해시로 기억).
static func bake(map: Dictionary, presets: Dictionary = {}) -> Dictionary:
	var key := hash(map)
	if presets.is_empty() and _cache.has(key):
		return _cache[key]
	var t := _bake(map, presets)
	if presets.is_empty():
		if _cache.size() > 16:
			_cache.clear()
		_cache[key] = t
	return t


## 맵 크기(굽지 않고)
static func size_of(map: Dictionary) -> Vector2i:
	var rows: Array = map.get("rows", [])
	if not rows.is_empty() and not map.has("houses_open"):
		return Vector2i(String(rows[0]).length(), rows.size())
	var s: Array = map.get("size", [0, 0])
	return Vector2i(int(s[0]), int(s[1]))


static func _bake(map: Dictionary, presets: Dictionary) -> Dictionary:
	if map.has("houses_open"):  # 건물 도면(house_plans.gd): 본 지역을 원래 크기로 구운 뒤(자리·난수 그대로) 넓혀서 도면을 덮는다
		var sub := _inner_map(map)
		var tb := HousePlans.widen(_bake(sub, presets), int(map["size"][0]))
		HousePlans.apply_cells(tb, map)
		return tb
	var sz := size_of(map)
	var n := sz.x * sz.y
	var t := {"w": sz.x, "h": sz.y, "height": PackedInt32Array(), "material": PackedStringArray(), "floor": PackedStringArray(),
		"flags": {}, "surface": {}, "light": {}, "props": [], "seed": int(map.get("seed", 1)),
		"bridges": [], "bridge_cells": {}}
	t["height"].resize(n)
	t["material"].resize(n)
	t["material"].fill(DEFAULT_MATERIAL)
	t["floor"].resize(n)
	_apply_rows(t, map)
	var layers: Array = map.get("layers", [])
	for i in layers.size():
		var layer: Dictionary = layers[i]
		var li := int(layer.get("salt", i))  # 흔들림·흩기 씨 — 층을 끼워도 옛 층 모양이 안 바뀌게 제 번호를 적을 수 있다(2026-12-27)
		match String(layer.get("type", "")):
			"fill":
				_layer_fill(t, layer)
			"terrain":
				MapTerrain.apply(t, layer, li)
			"region":
				_layer_region(t, layer, li)
			"path":
				_layer_path(t, layer, li, false)
			"river":
				_layer_path(t, layer, li, true)
			"wall":
				_layer_wall(t, layer, li)
			"rampart":
				RampartCells.apply(t, layer)
			"stamp":
				_apply_stamps(t, {"stamps": [layer]}, presets, true)
			"flags":
				_layer_flags(t, layer)
			"light":
				_layer_light(t, layer)
			"mask":
				_layer_mask(t, layer)
			"scatter":
				_layer_scatter(t, layer, li, map)
	CaveLid.apply(t, map)
	_apply_stamps(t, map, presets, false)
	return t


## 펴기 전 크기의 맵(위층 구역에 든 물체·연결은 뺀다)
static func _inner_map(map: Dictionary) -> Dictionary:
	var sub := map.duplicate()
	var sz: Array = map["houses_open"]
	sub["size"] = sz
	sub.erase("houses_open")
	sub.erase("houses")
	for key: String in ["spawns", "objects", "transitions", "waypoints"]:
		sub[key] = (map.get(key, []) as Array).filter(func(o: Variant) -> bool: return not (o is Dictionary and (o as Dictionary).has("cell")) or int(o["cell"][0]) < int(sz[0]))
	sub["links"] = (map.get("links", []) as Array).filter(func(l: Dictionary) -> bool: return int(l["a"][0]) < int(sz[0]) and int(l["b"][0]) < int(sz[0]))
	return sub


# ---------- 칸 표 다루기 ----------

static func idx(t: Dictionary, c: Vector2i) -> int:
	return c.y * int(t["w"]) + c.x


static func inside(t: Dictionary, c: Vector2i) -> bool:
	return c.x >= 0 and c.y >= 0 and c.x < int(t["w"]) and c.y < int(t["h"])


static func has_flag(t: Dictionary, i: int, f: String) -> bool:
	return (t["flags"] as Dictionary).has(i) and (t["flags"][i] as Dictionary).has(f)


static func set_flag(t: Dictionary, i: int, f: String, on: bool = true) -> void:
	var fl: Dictionary = t["flags"]
	if on:
		if not fl.has(i):
			fl[i] = {}
		fl[i][f] = true
	elif fl.has(i):
		(fl[i] as Dictionary).erase(f)
		if (fl[i] as Dictionary).is_empty():
			fl.erase(i)


## 칸 재질·바닥 그림(바닥을 주지 않으면 재질 기본 그림)
static func _paint(t: Dictionary, i: int, layer: Dictionary, mat_key := "material", floor_key := "floor") -> void:
	if layer.has(mat_key):
		t["material"][i] = String(layer[mat_key])
		t["floor"][i] = String(layer.get(floor_key, ""))
	elif layer.has(floor_key):
		t["floor"][i] = String(layer[floor_key])


# ---------- 글자 지도·도장 ----------

static func _apply_rows(t: Dictionary, map: Dictionary) -> void:
	var rows: Array = map.get("rows", [])
	if rows.is_empty():
		return
	var legend: Dictionary = map.get("legend", {})
	var floors: Dictionary = map.get("art", {}).get("floors", {})
	for y in rows.size():
		var row := String(rows[y])
		for x in row.length():
			var ch := row[x]
			var i := y * int(t["w"]) + x
			var l: Dictionary = legend.get(ch, {})
			if l.has("material"):
				t["material"][i] = String(l["material"])
			if l.has("height"):
				t["height"][i] = int(l["height"])
			for f: String in l.get("flags", []):
				set_flag(t, i, f)
			if l.has("surface"):
				t["surface"][i] = String(l["surface"])
			if floors.has(ch):
				t["floor"][i] = String(floors[ch])


## 도장: 높이·재질·바닥·플래그·빛. with_props면 도장 소품도 칸 표 소품으로(층 도장 — 맵 stamps 소품은 map_view가 따로 읽는다)
static func _apply_stamps(t: Dictionary, holder: Dictionary, presets: Dictionary, with_props: bool) -> void:
	var cs := MapStamps.cells(holder, presets)
	for cell: Vector2i in cs:
		if not inside(t, cell):
			continue
		var rec: Dictionary = cs[cell]
		var i := idx(t, cell)
		t["height"][i] = int(rec["h"])
		if rec.has("material"):
			t["material"][i] = String(rec["material"])
		if rec.has("floor"):
			t["floor"][i] = String(rec["floor"])
		for f: String in rec["flags"]:
			set_flag(t, i, f)
		if rec.has("light"):
			t["light"][i] = LIGHT[rec["light"]]
	if with_props:
		t["props"].append_array(MapStamps.props(holder, presets))


# ---------- 층 ----------

static func _layer_fill(t: Dictionary, layer: Dictionary) -> void:
	for i in int(t["w"]) * int(t["h"]):
		if layer.has("height"):
			t["height"][i] = int(layer["height"])
		_paint(t, i, layer)


## 다각형 안 칸(외곽선 흔들기 포함): 칸 번호 → true
static func _region_cells(t: Dictionary, pts: PackedVector2Array, wobble: float, salt: int) -> Dictionary:
	var out := {}
	if pts.size() < 3:
		return out
	var lo := pts[0]
	var hi := pts[0]
	for p in pts:
		lo = lo.min(p)
		hi = hi.max(p)
	var m := wobble + 1.0
	for y in range(maxi(0, floori(lo.y - m)), mini(int(t["h"]), ceili(hi.y + m) + 1)):
		for x in range(maxi(0, floori(lo.x - m)), mini(int(t["w"]), ceili(hi.x + m) + 1)):
			var p := Vector2(x + 0.5, y + 0.5)
			var d := signed_distance(pts, p)
			if wobble > 0.0:
				d += (fbm(p * 0.35, int(t["seed"]) + salt) - 0.5) * 2.0 * wobble
			if d <= 0.0:
				out[y * int(t["w"]) + x] = true
	return out


static func _layer_region(t: Dictionary, layer: Dictionary, li: int) -> void:
	var pts := _points(layer.get("points", []))
	var cells := _region_cells(t, pts, float(layer.get("wobble", 0.0)), li * 7919)
	var mode := String(layer.get("height_mode", "set"))
	var has_h := layer.has("height")
	var h := int(layer.get("height", 0))
	var top := {}  # 칸 → 다각형 안 높이
	for i: int in cells:
		if has_h:
			t["height"][i] = h if mode == "set" else int(t["height"][i]) + h
		top[i] = int(t["height"][i])
		_paint(t, i, layer)
		if layer.has("surface"):
			if String(layer["surface"]) == "":
				(t["surface"] as Dictionary).erase(i)
			elif float(layer.get("surface_chance", 1.0)) >= 1.0 or rand(i % int(t["w"]), i / int(t["w"]), int(t["seed"]) + li * 17 + 3) < float(layer["surface_chance"]):
				t["surface"][i] = String(layer["surface"])
	if has_h and String(layer.get("edge", "slope")) == "slope":
		_slope_band(t, cells, maxi(1, int(layer.get("run", 1))), layer)
	for c: Array in layer.get("climb", []):
		var cc := Vector2i(int(c[0]), int(c[1]))
		if inside(t, cc):
			set_flag(t, idx(t, cc), "climb")


## 비탈 띠: 다각형에서 8방향 걸음 수 k(1, 2, ...)인 바깥 칸의 목표 높이 = 이웃 다각형 높이 − ceil(k / run).
## 지금보다 높아질 때만 올린다(낮은 곳만 채움 — 이웃 칸끼리 높이 차 1 이하라 걸어서 오른다).
static func _slope_band(t: Dictionary, cells: Dictionary, run: int, layer: Dictionary) -> void:
	var w := int(t["w"])
	var dist := {}
	var src_h := {}
	var frontier: Array[int] = []
	for i: int in cells:
		dist[i] = 0
		src_h[i] = int(t["height"][i])
		frontier.append(i)
	var paint_slope := bool(layer.get("paint_slope", true))
	while not frontier.is_empty():
		var next: Array[int] = []
		for i in frontier:
			var c := Vector2i(i % w, i / w)
			for d: Vector2i in [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1)]:
				var nc: Vector2i = c + d
				if not inside(t, nc):
					continue
				var ni := idx(t, nc)
				if dist.has(ni):
					continue
				var k: int = int(dist[i]) + 1
				var target: int = int(src_h[i]) - ceili(float(k) / run)
				if target <= int(t["height"][ni]):
					continue
				dist[ni] = k
				src_h[ni] = src_h[i]
				t["height"][ni] = target
				if paint_slope:
					_paint(t, ni, layer)
				next.append(ni)
		frontier = next


## 곡선 띠(길·강)
## 길 높이를 앞뒤 n칸 평균으로 고른다(path "ease") — 들쭉날쭉한 경계 위에서 한 칸씩 오르내려 바둑판처럼 보이던 것. 한 칸에 1단 안은 그대로 지켜진다
static func _ease_prof(cut: PackedInt32Array, fill: PackedInt32Array, n: int) -> PackedInt32Array:
	var out := PackedInt32Array()
	out.resize(cut.size())
	for k in cut.size():
		var sum := 0.0
		for j in range(k - n, k + n + 1):
			var q := clampi(j, 0, cut.size() - 1)
			sum += (cut[q] + fill[q]) * 0.5
		out[k] = floori(sum / (2 * n + 1) + 0.25)
	return out


static func _layer_path(t: Dictionary, layer: Dictionary, li: int, river: bool) -> void:
	var samples := spline(_points(layer.get("points", [])), 4)
	if samples.size() < 2:
		return
	var w := int(t["w"])
	var wv: Variant = layer.get("width", 3 if not river else [2, 4])
	var w0 := float(wv[0]) if wv is Array else float(wv)
	var w1 := float(wv[1]) if wv is Array else float(wv)
	var bank_w := float(layer.get("bank_width", 1.0)) if river else 0.0
	var wob := float(layer.get("wobble", 0.3 if river else 0.15))
	var salt := li * 104729
	# 가운데 줄 칸(차례)과 표본마다 그 칸 번호
	var center: Array[int] = []
	var sample_center := PackedInt32Array()
	sample_center.resize(samples.size())
	for s in samples.size():
		var c := Vector2i(floori(samples[s].x), floori(samples[s].y))
		c = c.clamp(Vector2i.ZERO, Vector2i(w - 1, int(t["h"]) - 1))
		var ci := idx(t, c)
		if center.is_empty() or center[-1] != ci:
			center.append(ci)
		sample_center[s] = center.size() - 1
	# 높이 고르기: 깎기(위로 1씩만 오르는 최소 덮개)와 채우기(최대 덮개)의 평균 — 강은 깎기만
	var prof := PackedInt32Array()
	if bool(layer.get("grade", true)) or river:
		var hs := PackedInt32Array()
		for ci in center:
			hs.append(int(t["height"][ci]))
		var cut := hs.duplicate()
		var fill := hs.duplicate()
		for k in range(1, hs.size()):
			cut[k] = mini(cut[k], cut[k - 1] + 1)
			fill[k] = maxi(fill[k], fill[k - 1] - 1)
		for k in range(hs.size() - 2, -1, -1):
			cut[k] = mini(cut[k], cut[k + 1] + 1)
			fill[k] = maxi(fill[k], fill[k + 1] - 1)
		prof.resize(hs.size())
		for k in hs.size():
			prof[k] = cut[k] if river else floori((cut[k] + fill[k]) / 2.0)
		if not river and int(layer.get("ease", 0)) > 0:
			prof = _ease_prof(cut, fill, int(layer["ease"]))
		if river and layer.has("height"):
			prof.fill(int(layer["height"]))  # 강 물높이 하나(2026-12-19 — 깎기 높이가 오르내리면 물이 계단처럼 보였다)
	# 띠 칸: 가장 가까운 표본까지 거리 ≤ 너비 반(흔들기)
	var lo := samples[0]
	var hi := samples[0]
	for p in samples:
		lo = lo.min(p)
		hi = hi.max(p)
	var m := maxf(w0, w1) * 0.5 + bank_w + wob + 1.0
	var band := {}
	var bank := {}
	var deep := {}
	var deep_half := float(layer.get("deep_width", 0.0)) * 0.5 if river else 0.0
	for y in range(maxi(0, floori(lo.y - m)), mini(int(t["h"]), ceili(hi.y + m) + 1)):
		for x in range(maxi(0, floori(lo.x - m)), mini(w, ceili(hi.x + m) + 1)):
			var p := Vector2(x + 0.5, y + 0.5)
			var best := INF
			var bs := 0
			for s in samples.size():
				var dd := p.distance_squared_to(samples[s])
				if dd < best:
					best = dd
					bs = s
			var half := lerpf(w0, w1, float(bs) / (samples.size() - 1)) * 0.5
			var d := sqrt(best) + (fbm(p * 0.5, int(t["seed"]) + salt) - 0.5) * 2.0 * wob
			var i := y * w + x
			if d <= half:
				band[i] = bs
				if deep_half > 0.0 and d <= deep_half:
					deep[i] = true
			elif river and d <= half + bank_w:
				bank[i] = bs
	if not river and layer.has("bridge"):
		_record_bridge(t, layer, samples, band, w0)
	for i: int in band:
		if not prof.is_empty():
			t["height"][i] = prof[sample_center[int(band[i])]]
		_paint(t, i, layer)
		set_flag(t, i, "wall", false)
		set_flag(t, i, "impassable", false)
		if river:
			t["surface"][i] = String(layer.get("surface", "water"))
			if deep.has(i):
				t["surface"][i] = String(layer.get("deep_surface", "deep_water"))
				for f: String in layer.get("deep_flags", ["impassable"]):
					set_flag(t, i, f)
		elif layer.has("surface"):
			if String(layer["surface"]) == "":
				(t["surface"] as Dictionary).erase(i)
			else:
				t["surface"][i] = String(layer["surface"])
	if not river and not (t["props"] as Array).is_empty():
		# 길 위의 소품은 치운다(앞 층의 흩뿌림)
		var kept: Array = []
		for pr: Dictionary in t["props"]:
			var pi := int(pr["at"][1]) * w + int(pr["at"][0])
			if band.has(pi):
				set_flag(t, pi, "impassable", false)
			else:
				kept.append(pr)
		t["props"] = kept
	for i: int in bank:
		if band.has(i):
			continue
		if layer.has("bank"):
			t["material"][i] = String(layer["bank"])
			t["floor"][i] = String(layer.get("bank_floor", ""))


## 다리: 띠 칸 중 지금 물(표면)이 있던 칸을 다리 칸으로(그림만 물), 곡선 표본 중 그 칸을 지나는 연속 구간마다 다리 하나
## (양 끝을 둑 쪽으로 0.75칸 늘림). {"points": [Vector2...](곡선), "width": 칸, "style"}
static func _record_bridge(t: Dictionary, layer: Dictionary, samples: PackedVector2Array, band: Dictionary, width: float) -> void:
	var w := int(t["w"])
	var bc: Dictionary = t["bridge_cells"]
	for i: int in band:
		if (t["surface"] as Dictionary).has(i):
			bc[i] = String(t["surface"][i])
	var runs: Array = []
	var cur := PackedInt32Array()
	for s in samples.size():
		var c := Vector2i(floori(samples[s].x), floori(samples[s].y))
		if inside(t, c) and bc.has(c.y * w + c.x):
			cur.append(s)
		elif not cur.is_empty():
			runs.append(cur)
			cur = PackedInt32Array()
	if not cur.is_empty():
		runs.append(cur)
	for r: PackedInt32Array in runs:
		var a := maxi(r[0] - 3, 0)
		var b := mini(r[r.size() - 1] + 3, samples.size() - 1)
		t["bridges"].append({"points": samples.slice(a, b + 1), "width": width, "style": String(layer["bridge"])})


static func _layer_wall(t: Dictionary, layer: Dictionary, li: int) -> void:
	var pts := _points(layer.get("points", []))
	var thick := maxf(1.0, float(layer.get("thick", 1)))
	var breaks := float(layer.get("breaks", 0.0))
	var w := int(t["w"])
	# 두께 덧칸(layer.out = 1·−1): 진행 방향 오른쪽(1)·왼쪽(−1)으로 한 줄 더 — 닫힌 고리는 1이면 바깥(돌기 방향을 보고 정함).
	# 같은 칸 차례에 붙여 틈이 두 줄에 같이 난다.
	var out_side := int(layer.get("out", 0))
	if out_side != 0 and pts.size() > 2 and pts[0].distance_to(pts[-1]) < 0.01:
		var area := 0.0
		for k in range(pts.size() - 1):
			area += pts[k].x * pts[k + 1].y - pts[k + 1].x * pts[k].y
		out_side *= -1 if area > 0.0 else 1  # 화면 좌표(y 아래)에서 area > 0 = 시계 방향 → 바깥은 왼쪽
	# 선분을 0.25칸 간격으로 따라가며 칸을 모은다(차례대로)
	var line: Array[int] = []
	var extra := {}  # line 차례 → 덧칸들
	for k in range(pts.size() - 1):
		var a := pts[k]
		var b := pts[k + 1]
		var nrm := Vector2i.ZERO
		if out_side != 0:
			var dv := (b - a).normalized()
			var nv := Vector2(-dv.y, dv.x) * float(out_side)
			nrm = Vector2i(roundi(nv.x), roundi(nv.y))
		var steps := maxi(1, ceili(a.distance_to(b) * 4.0))
		for s in steps + 1:
			var p := a.lerp(b, float(s) / steps)
			var c := Vector2i(floori(p.x), floori(p.y))
			if inside(t, c) and (line.is_empty() or line[-1] != idx(t, c)):
				line.append(idx(t, c))
			if nrm != Vector2i.ZERO and not line.is_empty() and line[-1] == idx(t, c):
				var lst: Array = extra.get(line.size() - 1, [])
				if not lst.has(c + nrm):
					for o: Vector2i in lst.duplicate():
						if (o - c).x * nrm.x + (o - c).y * nrm.y == 0:
							lst.append(o + nrm)  # 꺾인 자리 바깥 모서리
					lst.append(c + nrm)
				extra[line.size() - 1] = lst
	if extra.has(0) and line.size() > 1 and line[0] == line[-1]:  # 닫힌 고리의 시작 = 끝 모서리
		var c0 := Vector2i(line[0] % w, line[0] / w)
		var last: Array = extra.get(line.size() - 1, [])
		for o: Vector2i in extra[0]:
			for o2: Vector2i in last.duplicate():
				if (o - c0).x * (o2 - c0).x + (o - c0).y * (o2 - c0).y == 0:
					last.append(o + o2 - c0)
		extra[line.size() - 1] = last
	# 무너진 틈: 칸마다 정한 난수로 1~2칸
	var gap := 0
	var r := (thick - 1.0) * 0.5
	for k in line.size():
		if gap <= 0 and breaks > 0.0 and rand(k, li, int(t["seed"]) + 31) < breaks * 0.5:
			gap = 1 + int(rand(k, li, int(t["seed"]) + 37) * 2.0)
		if gap > 0:
			gap -= 1
			continue
		var c := Vector2i(line[k] % w, line[k] / w)
		for e: Vector2i in extra.get(k, []):
			if inside(t, e):
				set_flag(t, idx(t, e), "wall")
				if layer.has("material"):
					t["material"][idx(t, e)] = String(layer["material"])
		var ri := ceili(r)
		for dy in range(-ri, ri + 1):
			for dx in range(-ri, ri + 1):
				var nc := c + Vector2i(dx, dy)
				if inside(t, nc) and Vector2(dx, dy).length() <= r + 0.01:
					var i := idx(t, nc)
					set_flag(t, i, "wall")
					if layer.has("material"):
						t["material"][i] = String(layer["material"])


static func _layer_flags(t: Dictionary, layer: Dictionary) -> void:
	var cells := _region_cells(t, _points(layer.get("points", [])), 0.0, 0)
	for i: int in cells:
		for f: String in layer.get("flags", []):
			set_flag(t, i, f, not bool(layer.get("remove", false)))


## 글자 그림으로 덮기(2026-12-24 — 떠 있는 섬처럼 들쭉날쭉한 땅): "at" 왼쪽 위 칸, "rows", "legend" {글자: {material, floor, height, surface, flags, "clear": true(플래그·표면 지움)}}. 빈칸·legend에 없는 글자는 그대로 둔다
static func _layer_mask(t: Dictionary, layer: Dictionary) -> void:
	var at: Array = layer.get("at", [0, 0])
	var legend: Dictionary = layer["legend"]
	var rows: Array = layer["rows"]
	var bare := {}
	for y in rows.size():
		var row := String(rows[y])
		for x in row.length():
			var c := Vector2i(int(at[0]) + x, int(at[1]) + y)
			if not legend.has(row[x]) or not inside(t, c):
				continue
			var l: Dictionary = legend[row[x]]
			var i := idx(t, c)
			_paint(t, i, l)
			if l.has("height"):
				t["height"][i] = int(l["height"])
			if bool(l.get("bare", false)):
				bare[i] = true
			if bool(l.get("clear", false)):
				(t["surface"] as Dictionary).erase(i)
				for f: String in ["wall", "impassable", "climb"]:
					set_flag(t, i, f, false)
			if l.has("surface"):
				t["surface"][i] = String(l["surface"])
			for f: String in l.get("flags", []):
				set_flag(t, i, f)
	if bare.size() > 0:  # 범례 `bare`: 앞 층이 그 칸에 흩은 장식(나무·바위)도 걷는다
		t["props"] = (t["props"] as Array).filter(func(p: Dictionary) -> bool: return not bare.has(idx(t, Vector2i(floori(float(p["at"][0])), floori(float(p["at"][1]))))))


static func _layer_light(t: Dictionary, layer: Dictionary) -> void:
	var cells := _region_cells(t, _points(layer.get("points", [])), 0.0, 0)
	for i: int in cells:
		t["light"][i] = LIGHT.get(String(layer.get("light", "bright")), 2)


static func _layer_scatter(t: Dictionary, layer: Dictionary, li: int, map: Dictionary) -> void:
	var w := int(t["w"])
	var cells: Dictionary
	if layer.has("points"):
		cells = _region_cells(t, _points(layer["points"]), float(layer.get("wobble", 0.0)), li * 7919)
	else:
		cells = {}
		for i in w * int(t["h"]):
			cells[i] = true
	var busy := {}
	for key: String in ["spawns", "objects", "transitions", "waypoints"]:
		for o: Variant in map.get(key, []):
			if o is Dictionary and (o as Dictionary).has("cell"):
				busy[int(o["cell"][1]) * w + int(o["cell"][0])] = true
	for l: Variant in map.get("links", []):
		for k: String in ["a", "b"]:
			busy[int(l[k][1]) * w + int(l[k][0])] = true  # 층 연결 끝(floor_links.gd)
	for pr: Dictionary in t["props"]:
		busy[int(pr["at"][1]) * w + int(pr["at"][0])] = true
	var rows: Array = layer.get("props", [])
	if rows.is_empty():
		return
	var density := float(layer.get("density", 0.1))
	var gap := int(layer.get("min_gap", 1))
	var block := bool(layer.get("block", false))
	var avoid: Array = layer.get("avoid_floors", [])  # 길 바닥 등은 비운다(2026-12-19 — 장식이 길을 막지 않게)
	var placed: Array[Vector2i] = []
	var keys: Array = cells.keys()
	keys.sort()
	for i: int in keys:
		if busy.has(i) or has_flag(t, i, "wall") or has_flag(t, i, "climb") or has_flag(t, i, "impassable") or (t["surface"] as Dictionary).has(i):
			continue
		if not avoid.is_empty() and String(t["floor"][i]) in avoid:
			continue
		var c := Vector2i(i % w, i / w)
		if rand(c.x * 7 + 1, c.y * 13 + li, int(t["seed"]) + 101) >= density:
			continue
		var near := false
		for q in placed:
			if maxi(absi(q.x - c.x), absi(q.y - c.y)) < gap:
				near = true
				break
		if near:
			continue
		var row := _pick(rows, rand(c.x, c.y, int(t["seed"]) + li * 13 + 7))
		var pr2 := {"id": String(row[0]), "at": [c.x, c.y], "flip": rand(c.x, c.y, int(t["seed"]) + 211) < 0.5}
		if row.size() > 2:
			pr2["v"] = String(row[2])
		if not block:
			pr2["scatter"] = true  # 안 막는 흩뿌림(그림만 — 화면이 디테일 위계로 솎을 수 있다, map_decor GROUND_DETAIL)
		t["props"].append(pr2)
		placed.append(c)
		if block:
			set_flag(t, i, "impassable")


# ---------- 도형 도구 ----------

static func _points(a: Array) -> PackedVector2Array:
	var out := PackedVector2Array()
	for p: Variant in a:
		out.append(Vector2(float(p[0]), float(p[1])))
	return out


## 점 p에서 다각형 경계까지 거리(안이면 음수)
static func signed_distance(pts: PackedVector2Array, p: Vector2) -> float:
	var best := INF
	var inside_poly := false
	var n := pts.size()
	for k in n:
		var a := pts[k]
		var b := pts[(k + 1) % n]
		var ab := b - a
		var tt := clampf((p - a).dot(ab) / maxf(ab.length_squared(), 1e-9), 0.0, 1.0)
		best = minf(best, p.distance_to(a + ab * tt))
		if (a.y > p.y) != (b.y > p.y) and p.x < a.x + (p.y - a.y) / (b.y - a.y) * ab.x:
			inside_poly = not inside_poly
	return -best if inside_poly else best


## Catmull-Rom 곡선(끝점을 지난다): 칸마다 per_tile개 표본
static func spline(pts: PackedVector2Array, per_tile: int) -> PackedVector2Array:
	var out := PackedVector2Array()
	var n := pts.size()
	if n < 2:
		return pts
	for k in n - 1:
		var p0 := pts[maxi(k - 1, 0)]
		var p1 := pts[k]
		var p2 := pts[k + 1]
		var p3 := pts[mini(k + 2, n - 1)]
		var steps := maxi(1, ceili(p1.distance_to(p2) * per_tile))
		for s in steps:
			var u := float(s) / steps
			var u2 := u * u
			var u3 := u2 * u
			out.append(0.5 * ((2.0 * p1) + (-p0 + p2) * u + (2.0 * p0 - 5.0 * p1 + 4.0 * p2 - p3) * u2 + (-p0 + 3.0 * p1 - 3.0 * p2 + p3) * u3))
	out.append(pts[n - 1])
	return out


## 정수 해시 난수 0..1(칸·층·seed로 — 같은 입력이면 같은 값)
static func rand(a: int, b: int, s: int) -> float:
	var n := (a * 73856093) ^ (b * 19349663) ^ (s * 83492791)
	n = n & 0x7fffffff
	n = ((n ^ (n >> 13)) * 1274126177) & 0x7fffffff
	n = (n ^ (n >> 16)) & 0x7fffffff
	return float(n % 100003) / 100003.0


## 값 잡음 0..1
static func value_noise(p: Vector2, s: int) -> float:
	var i := Vector2i(floori(p.x), floori(p.y))
	var f := p - Vector2(i)
	var u := f * f * (Vector2(3, 3) - 2.0 * f)
	var a := rand(i.x, i.y, s)
	var b := rand(i.x + 1, i.y, s)
	var c := rand(i.x, i.y + 1, s)
	var d := rand(i.x + 1, i.y + 1, s)
	return lerpf(lerpf(a, b, u.x), lerpf(c, d, u.x), u.y)


## 두 겹 잡음 0..1
static func fbm(p: Vector2, s: int) -> float:
	return value_noise(p, s) * 0.65 + value_noise(p * 2.3 + Vector2(17.0, 5.0), s + 1) * 0.35


static func _pick(rows: Array, r: float) -> Array:
	var total := 0.0
	for e: Array in rows:
		total += float(e[1])
	var acc := 0.0
	for e: Array in rows:
		acc += float(e[1]) / total
		if r < acc:
			return e
	return rows[-1]
