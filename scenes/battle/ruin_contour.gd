extends RefCounted
## 유적 지형 경계선(2026-12-22 — 사용자: 울퉁불퉁하게 각진 테두리). 규칙 칸은 그대로, 그림 경계만 한 줄로 이어 편다.
## 전에는 칸 꼭짓점마다 모서리만 깎고(0.3) 1칸보다 짧은 잡음(±0.18)을 더해 비스듬한 절벽이 톱니로, 길·풀 경계가 칸 계단으로 보였다.
## 지금: 칸을 S로 나눈 격자점 중 높이·재질이 갈리는 변 위의 점을 모두 이어(맵 전체 한 번) 이웃 가운데로 PASSES번 편 뒤,
## 넓게 줄어든 만큼 되돌린다(두 번 거르기 — 작은 둔덕이 쪼그라들지 않게). 거기에 긴 물결(2~3칸)만 조금.
## 쌓은 돌 절벽·계단·맵 가장자리에 닿은 점은 움직이지 않는다(상자·디딤판이 곧다).
## 그림 전용 — 처음 지을 때 한 번 재고 굳힌다(칸이 바뀌어도 점 자리는 그대로라 덩어리 사이 틈이 없다).

const Blend := preload("res://scenes/battle/terrain_blend.gd")
const Cave := preload("res://scenes/battle/map_cave.gd")
const VoidSky := preload("res://scenes/battle/void_sky.gd")
const PASSES := 10     # 펴기
const SNAP := 0.95      # 타원에 붙이는 거리(칸)
const BACK := 7        # 넓은 줄어듦 되돌리기(작을수록 둔덕 크기를 더 지키고 계단이 더 남는다)
const NORMAL_PASSES := 4
const WAVE := 0.09      # 긴 물결 크기(칸)
const MAX_D := 0.42     # 칸 가운데(캐릭터 자리)는 넘지 않는다
const DIRS := [Vector2i(1, 0), Vector2i(0, 1), Vector2i(-1, 0), Vector2i(0, -1)]

var s := 3
var w := 0  # 격자점 가로 수
var h := 0
var ovals: Array = []
var rim := Rect2i()  # 본 지역 네모
var _d := PackedVector2Array()  # 경계점 어긋남(그 밖 0)
var _on := PackedByteArray()    # 1 = 경계점
var _n := {}                    # 점 번호 → 절벽 바깥 법선(Vector2, 높은 쪽 → 낮은 쪽)


## t = terrain_ruin(floor_h·top_key·cliff_kind·is_stair)
func _init(t: RefCounted, grid: Node, sub: int) -> void:
	s = sub
	rim = VoidSky.rect(t.mv)
	ovals = t.ovals()
	var gw: int = grid.size.x
	var gh: int = grid.size.y
	w = gw * s + 1
	h = gh * s + 1
	_d.resize(w * h)
	_on.resize(w * h)
	var fh := PackedFloat32Array()
	var key := PackedInt32Array()
	var stiff := PackedByteArray()  # 1 = 계단, 2 = 쌓은 돌
	var gap := PackedByteArray()  # 1 = 허공, 2 = 벽·건물이 선 칸(허공 쪽 변도 곧다)
	gap.resize(gw * gh)
	fh.resize(gw * gh)
	key.resize(gw * gh)
	stiff.resize(gw * gh)
	var ids := {}
	for y in gh:
		for x in gw:
			var c := Vector2i(x, y)
			var i := y * gw + x
			fh[i] = t.floor_h(c)
			var k: String = Blend.mat_key(t.top_key(c))  # 풀끼리는 경계선이 없다
			if not ids.has(k):
				ids[k] = ids.size()
			key[i] = ids[k]
			gap[i] = 1 if t.is_void(c) else (2 if grid.has_flag(c, "wall") and not t.is_rock(c) or t.mv.bld_b != null and (t.mv.bld_b.owns(c) or t.mv.bld_b.house_room(c)) else 0)
			stiff[i] = 1 if t.is_stair(c) else (2 if t.cliff_kind(c) == "m" and not t.round_at(c) or k == "caveroof" and not Cave.at(t.mv, c) else 0)  # 지은 지하의 검은 천장 판은 벽에 딱 맞는 네모(구석으로 밑돌이 샜다)
	# 점마다 이어진 방향(비트) — 절벽 선·재질 선 따로
	var cliff := PackedByteArray()
	var soft := PackedByteArray()
	var fixed := PackedByteArray()
	cliff.resize(w * h)
	soft.resize(w * h)
	fixed.resize(w * h)
	var pts := PackedInt32Array()
	var edges: Array = []  # 절벽 토막 [점 a, 점 b, 바깥 방향]
	for y in gh:
		for x in gw:
			var i := y * gw + x
			for e in 2:  # 0 = 오른쪽 이웃(세로 변), 1 = 아래 이웃(가로 변)
				if (e == 0 and x + 1 >= gw) or (e == 1 and y + 1 >= gh):
					continue
				var j := i + (1 if e == 0 else gw)
				var stair := stiff[i] == 1 or stiff[j] == 1
				var step := absf(fh[i] - fh[j]) > 0.01
				if t.mv.bld_b != null and t.mv.bld_b.house_room(Vector2i(x, y)) and t.mv.bld_b.house_room(Vector2i(x + (1 if e == 0 else 0), y + (0 if e == 0 else 1))):
					continue  # 도면 집 안(복층 가장자리)은 곧다
				var brink := (gap[i] == 1) != (gap[j] == 1)  # 허공에 닿은 변: 칸 높이·재질이 같아도 벼랑이다(2027-01-02 — 포장 바닥만 네모 계단으로 끊겼다)
				if not step and key[i] == key[j] and not stair and not brink:
					continue
				var hold := stair or (step and stiff[i if fh[i] > fh[j] else j] == 2)
				if brink:
					hold = stair or gap[i] == 2 or gap[j] == 2
				var px := (x + 1) * s if e == 0 else x * s
				var py := y * s if e == 0 else (y + 1) * s
				var stride := w if e == 0 else 1
				var fwd := 2 if e == 0 else 1  # DIRS 비트(아래 1 << 1, 오른쪽 1 << 0)
				var back := 8 if e == 0 else 4
				var p := py * w + px
				for q in s + 1:
					var a := p + q * stride
					if _on[a] == 0:
						_on[a] = 1
						pts.append(a)
					if hold:
						fixed[a] = 1
					var bits := (fwd if q < s else 0) | (back if q > 0 else 0)
					if step or brink:
						cliff[a] |= bits
					else:
						soft[a] |= bits
					if (step or brink) and q < s:
						var o := Vector2(1, 0) if e == 0 else Vector2(0, 1)
						edges.append([a, a + stride, o if (gap[j] == 1 if brink else fh[i] > fh[j]) else -o])
	_relax(pts, cliff, soft, fixed)
	for ed: Array in edges:
		var a: int = ed[0]
		var b: int = ed[1]
		var seg := (_pos(b) - _pos(a)).normalized()
		var nn := Vector2(-seg.y, seg.x)
		if nn.dot(ed[2]) < 0.0:
			nn = -nn
		_n[a] = (_n.get(a, Vector2.ZERO) as Vector2) + nn
		_n[b] = (_n.get(b, Vector2.ZERO) as Vector2) + nn
	# 법선도 선을 따라 고르게 — 남은 잔굴곡이 세로 줄무늬 명암이 되지 않게
	for pass_i in NORMAL_PASSES:
		var nxt := {}
		for i: int in _n:
			nxt[i] = (_n[i] as Vector2).normalized()
		for ed: Array in edges:
			nxt[ed[0]] = (nxt[ed[0]] as Vector2) + (_n[ed[1]] as Vector2).normalized() * 0.5
			nxt[ed[1]] = (nxt[ed[1]] as Vector2) + (_n[ed[0]] as Vector2).normalized() * 0.5
		_n = nxt


## 본 지역(world_rect) 가장자리 — 둘레 이음 땅과 맞닿으니 움직이지 않는다
func _on_rim(x: int, y: int) -> bool:
	return rim.size != Vector2i.ZERO and (x == rim.position.x * s or x == rim.end.x * s or y == rim.position.y * s or y == rim.end.y * s)


func _pos(i: int) -> Vector2:
	return Vector2(i % w, i / w) / float(s) + _d[i]


func _relax(pts: PackedInt32Array, cliff: PackedByteArray, soft: PackedByteArray, fixed: PackedByteArray) -> void:
	# 움직이는 점의 이웃 표(4칸씩, 없으면 −1) + 이웃 방향 평균(격자 자리 몫)
	var free := PackedInt32Array()
	var nb := PackedInt32Array()
	var lat := PackedVector2Array()
	var inv := PackedFloat32Array()
	var steps := [1, w, -1, -w]
	for i in pts:
		var x := i % w
		var y := i / w
		if fixed[i] == 1 or x == 0 or y == 0 or x == w - 1 or y == h - 1 or _on_rim(x, y):
			continue
		var bits := cliff[i] if cliff[i] != 0 else soft[i]  # 절벽 점은 절벽 선만 따른다(길 경계가 당기지 않게)
		var sum := Vector2.ZERO
		var n := 0
		for k in 4:
			if bits & (1 << k):
				nb.append(i + int(steps[k]))
				sum += Vector2(DIRS[k])
				n += 1
			else:
				nb.append(-1)
		free.append(i)
		lat.append(sum / float(maxi(n, 1)) / float(s))
		inv.append(1.0 / float(maxi(n, 1)))
	var one := _smooth(free, nb, lat, inv, _d, PASSES)
	var zero := PackedVector2Array()
	zero.resize(lat.size())
	var low := _smooth(free, nb, zero, inv, one, BACK)
	var nx := FastNoiseLite.new()
	var nz := FastNoiseLite.new()
	nx.seed = 7
	nz.seed = 19
	nx.frequency = 0.38
	nz.frequency = 0.38
	for i in free:
		var p := Vector2(i % w, i / w) / float(s)
		var d := one[i] - low[i] + Vector2(nx.get_noise_2dv(p), nz.get_noise_2dv(p)) * WAVE * 2.0
		_d[i] = d.limit_length(MAX_D)
		var best := SNAP
		for o: Array in ovals:  # 둥근 돌단: 가장 가까운 타원 위로
			var cen := Vector2(float(o[0]), float(o[1]))
			var rad := Vector2(float(o[2]), float(o[3]))
			var u := (p - cen) / rad
			if u.length() < 0.2 or p.y > float(o[4]) - 0.05:
				continue
			var q := cen + u.normalized() * rad
			if p.distance_to(q) < best:
				best = p.distance_to(q)
				_d[i] = q - p


## 이웃 가운데로 passes번(lat = 이웃 격자 자리 평균 — 0이면 값만 고르게)
func _smooth(free: PackedInt32Array, nb: PackedInt32Array, lat: PackedVector2Array, inv: PackedFloat32Array, from: PackedVector2Array, passes: int) -> PackedVector2Array:
	var cur := from.duplicate()
	for pass_i in passes:
		var nxt := cur.duplicate()
		for f in free.size():
			var sum := Vector2.ZERO
			for k in range(f * 4, f * 4 + 4):
				var j := nb[k]
				if j >= 0:
					sum += cur[j]
			nxt[free[f]] = sum * inv[f] + lat[f]
		cur = nxt
	return cur


## 격자점(1/S 칸 단위)의 어긋남. 경계점이 아니면 칸 둘레에서 고르게 이어 받아(쿤스 면) 겹쳐 접히지 않는다.
func at(kx: int, ky: int) -> Vector2:
	if kx < 0 or ky < 0 or kx >= w or ky >= h:
		return Vector2.ZERO
	var i := ky * w + kx
	if _on[i] == 1:
		return _d[i]
	var mx := kx % s
	var my := ky % s
	if mx == 0 and my == 0:
		return Vector2.ZERO
	var x0 := kx - mx
	var y0 := ky - my
	var u := float(mx) / s
	var v := float(my) / s
	if my == 0:
		return at(x0, ky).lerp(at(x0 + s, ky), u)
	if mx == 0:
		return at(kx, y0).lerp(at(kx, y0 + s), v)
	var a := at(x0, y0)
	var b := at(x0 + s, y0)
	var c := at(x0, y0 + s)
	var d := at(x0 + s, y0 + s)
	return at(x0, ky).lerp(at(x0 + s, ky), u) + at(kx, y0).lerp(at(kx, y0 + s), v) - a.lerp(b, u).lerp(c.lerp(d, u), v)


## 네 꼭짓점이 경계에 안 닿은 칸(네모 하나로 그려도 이웃과 틈이 없다)
func is_flat(c: Vector2i) -> bool:
	if c.x < 0 or c.y < 0 or (c.x + 1) * s >= w or (c.y + 1) * s >= h:
		return false
	var i := c.y * s * w + c.x * s
	var j := i + s * w
	return _on[i] == 0 and _on[i + s] == 0 and _on[j] == 0 and _on[j + s] == 0


## 절벽 바깥 법선(경계점), 없으면 zero
func normal(kx: int, ky: int) -> Vector2:
	return (_n.get(ky * w + kx, Vector2.ZERO) as Vector2).normalized()
