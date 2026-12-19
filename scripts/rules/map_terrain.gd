extends RefCounted
## 자연 지형 층(map_v2 layers의 "terrain" — 2026-12-19 맵 전면 개편): 실수 높이 밭을 지형 요소로 쌓고 다듬어 칸 정수 높이(0~16)로 굽는다.
## 규칙·그림이 같은 칸 표를 읽는다(map_shapes._bake가 부른다). 화면 좌표를 모른다. 같은 seed면 늘 같은 결과.
##
## 층 {type: "terrain", base, max(기본 16), mode set|add, warp(요소 좌표를 흔드는 칸 수 — 곧은 선·둥근 원이 드러나지 않게),
##      noise {amp, scale} 기복, features: [요소...], erode {passes, talus} 무너져 쌓임(가파른 곳이 talus보다 가파르면 깎아 아래로),
##      paint {ground, steep, scree, high {above}, low {below}} 경사·높이별 재질·바닥, climb [[x, y]] 오르기 지점}
## 요소(kind) — 높이는 단계(1 = 5피트):
##   peak    {at, height, radius, shape(기본 1.4 — 클수록 뾰족)}        봉우리. 겹치면 큰 쪽(max)
##   ridge   {points, height: n 또는 [시작, 끝], width, shape}           능선 — 꺾인 선을 따라 솟고, 마루 높이가 잡음으로 오르내린다
##   plateau {points, height, soft(기본 0.7 — 작을수록 절벽), wobble}   고원·대지: 평평한 윗면 + 가장자리 비탈·절벽(올리기만)
##   flat    {points, height, soft}                                     터 닦기(마을·밭·건물 터): 안을 그 높이로 고른다(올리고 내림), 침식 안 받음
##   valley  {points, height: n 또는 [시작, 끝], width, soft}           골짜기: 가운데 줄 높이로 내림(물이 흐르게 시작 → 끝으로 낮게)
##   basin   {points, height, soft}                                     분지·웅덩이: 안을 그 높이로 내림
## 길(path grade)·강(river)은 이 층 뒤에 두면 지형을 깎고 메워 걸을 수 있게 한다(갈지자 길은 꺾인 점으로).

const DIRS8: Array[Vector2i] = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1),
	Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1)]
const MAX_H := 16


static func apply(t: Dictionary, layer: Dictionary, li: int) -> void:
	var S: GDScript = load("res://scripts/rules/map_shapes.gd")
	var w := int(t["w"])
	var h := int(t["h"])
	var salt := int(t["seed"]) + li * 7919
	var base := float(layer.get("base", 2.0))
	var noise: Dictionary = layer.get("noise", {})
	var amp := float(noise.get("amp", 0.8))
	var scale := maxf(1.0, float(noise.get("scale", 10.0)))
	var warp := float(layer.get("warp", 2.5))
	var f := PackedFloat32Array()
	f.resize(w * h)
	var q := PackedVector2Array()
	q.resize(w * h)
	for y in h:
		for x in w:
			var p := Vector2(x + 0.5, y + 0.5)
			var i := y * w + x
			q[i] = p + Vector2(S.fbm(p / 9.0, salt + 11) - 0.5, S.fbm(p / 9.0, salt + 23) - 0.5) * 2.0 * warp
			var n: float = S.fbm(p / scale, salt + 3) * 0.7 + S.fbm(p / (scale * 0.37), salt + 5) * 0.3
			f[i] = base + amp * (n - 0.5) * 2.0
	var lock := PackedByteArray()
	lock.resize(w * h)
	var feats: Array = layer.get("features", [])
	for fi in feats.size():
		_feature(S, f, q, lock, w, h, feats[fi], salt + fi * 131)
	var er: Dictionary = layer.get("erode", {})
	_erode(f, lock, w, h, int(er.get("passes", 0)), float(er.get("talus", 1.6)))
	var top := mini(int(layer.get("max", MAX_H)), MAX_H)
	var add := String(layer.get("mode", "set")) == "add"
	for i in w * h:
		var v := clampi(roundi(f[i]), 0, top)
		t["height"][i] = clampi(int(t["height"][i]) + v, 0, MAX_H) if add else v
	_paint_by_slope(S, t, layer.get("paint", {}))
	for c: Array in layer.get("climb", []):
		var cc := Vector2i(int(c[0]), int(c[1]))
		if S.inside(t, cc):
			S.set_flag(t, S.idx(t, cc), "climb")


static func _feature(S: GDScript, f: PackedFloat32Array, q: PackedVector2Array, lock: PackedByteArray, w: int, h: int, ft: Dictionary, s: int) -> void:
	var kind := String(ft.get("kind", ""))
	var pts: PackedVector2Array = S._points(ft.get("points", [ft.get("at", [0, 0])]))
	var hv: Variant = ft.get("height", 0)
	var h0 := float(hv[0]) if hv is Array else float(hv)
	var h1 := float(hv[1]) if hv is Array else float(hv)
	var shape := float(ft.get("shape", 1.4))
	var soft := maxf(0.15, float(ft.get("soft", 0.7)))
	var reach := float(ft.get("radius", ft.get("width", 6.0)))
	# 영향 상자(빨리 건너뛰기)
	var lo := pts[0]
	var hi := pts[0]
	for p in pts:
		lo = lo.min(p)
		hi = hi.max(p)
	var m := reach + soft + 4.0
	for y in range(maxi(0, floori(lo.y - m)), mini(h, ceili(hi.y + m) + 1)):
		for x in range(maxi(0, floori(lo.x - m)), mini(w, ceili(hi.x + m) + 1)):
			var i := y * w + x
			var p := q[i]
			match kind:
				"peak":
					var d := p.distance_to(pts[0]) / maxf(1.0, reach)
					if d < 1.0:
						var bump: float = (S.fbm(p / 4.0, s) - 0.5) * 0.12 * h0
						f[i] = maxf(f[i], h0 * pow(1.0 - d, shape) + bump * (1.0 - d))
				"ridge":
					var r := _polyline(pts, p)
					var d := r.x / maxf(1.0, reach)
					if d < 1.0:
						var crest: float = lerpf(h0, h1, r.y) * (0.8 + 0.4 * S.fbm(Vector2(r.y * 6.0, 0.5), s))
						f[i] = maxf(f[i], crest * pow(1.0 - d, shape))
				"plateau", "flat", "basin":
					if pts.size() < 3:
						continue
					var sd: float = S.signed_distance(pts, p)
					var wob := float(ft.get("wobble", 0.0))
					if wob > 0.0:
						sd += (S.fbm(p * 0.35, s) - 0.5) * 2.0 * wob
					var k := 1.0 - smoothstep(-soft, soft, sd)
					if k <= 0.0:
						continue
					if kind == "plateau":
						f[i] = maxf(f[i], lerpf(f[i], h0, k))
					elif kind == "basin":
						f[i] = minf(f[i], lerpf(f[i], h0, k))
					else:
						f[i] = lerpf(f[i], h0, k)
						if k > 0.5:
							lock[i] = 1
				"valley":
					var r := _polyline(pts, p)
					var half := reach * 0.5
					var k := 1.0 - smoothstep(half * 0.35, half + soft, r.x)
					if k > 0.0:
						f[i] = minf(f[i], lerpf(f[i], lerpf(h0, h1, r.y), k))


## 꺾인 선까지 거리와 선을 따라간 비율(0 = 시작, 1 = 끝) — Vector2(거리, 비율)
static func _polyline(pts: PackedVector2Array, p: Vector2) -> Vector2:
	if pts.size() == 1:
		return Vector2(p.distance_to(pts[0]), 0.0)
	var total := 0.0
	for k in pts.size() - 1:
		total += pts[k].distance_to(pts[k + 1])
	var best := INF
	var along := 0.0
	var acc := 0.0
	for k in pts.size() - 1:
		var a := pts[k]
		var b := pts[k + 1]
		var ab := b - a
		var len2 := maxf(ab.length_squared(), 0.0001)
		var tt := clampf((p - a).dot(ab) / len2, 0.0, 1.0)
		var d := p.distance_to(a + ab * tt)
		if d < best:
			best = d
			along = (acc + sqrt(len2) * tt) / maxf(total, 0.0001)
		acc += sqrt(len2)
	return Vector2(best, along)


## 무너져 쌓임(열 침식): 이웃보다 talus 넘게 높으면 넘친 몫의 1/4을 가장 낮은 이웃으로. 터 닦은 곳(lock)은 그대로.
static func _erode(f: PackedFloat32Array, lock: PackedByteArray, w: int, h: int, passes: int, talus: float) -> void:
	for _p in passes:
		for y in range(1, h - 1):
			for x in range(1, w - 1):
				var i := y * w + x
				if lock[i] == 1:
					continue
				var low := i
				var dmax := 0.0
				for d: Vector2i in DIRS8:
					var j := (y + d.y) * w + x + d.x
					var dd := (f[i] - f[j]) / (1.41 if d.x != 0 and d.y != 0 else 1.0)
					if dd > dmax:
						dmax = dd
						low = j
				if dmax > talus and lock[low] == 0:
					var mv := (dmax - talus) * 0.25
					f[i] -= mv
					f[low] += mv


## 경사·높이별 재질: steep = 이웃보다 2단계↑ 높은 칸(절벽 마루·바위 비탈), scree = 그 발치(2단계↑ 높은 이웃),
## high {above} = 그 높이 이상, low {below} = 그 높이 이하, 나머지 ground. 준 것만 칠한다.
static func _paint_by_slope(S: GDScript, t: Dictionary, paint: Dictionary) -> void:
	if paint.is_empty():
		return
	var w := int(t["w"])
	var h := int(t["h"])
	var hs: PackedInt32Array = t["height"]
	for y in h:
		for x in w:
			var i := y * w + x
			var up := 0
			var down := 0
			for d: Vector2i in DIRS8:
				var c := Vector2i(x + d.x, y + d.y)
				if c.x < 0 or c.y < 0 or c.x >= w or c.y >= h:
					continue
				var dh := hs[c.y * w + c.x] - hs[i]
				up = maxi(up, dh)
				down = maxi(down, -dh)
			var key := "ground"
			if down >= 2 and paint.has("steep"):
				key = "steep"
			elif up >= 2 and paint.has("scree"):
				key = "scree"
			elif paint.has("high") and hs[i] >= int(paint["high"].get("above", 99)):
				key = "high"
			elif paint.has("low") and hs[i] <= int(paint["low"].get("below", -1)):
				key = "low"
			if paint.has(key):
				S._paint(t, i, paint[key])
