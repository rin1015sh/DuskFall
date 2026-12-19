extends RefCounted
## 자연 지형(맵 데이터 art.terrain = "natural"): 부드러운 언덕 + 둥글고 울퉁불퉁한 바위 절벽. 표현 계층만 — 규칙 높이는 칸마다 정수 그대로.
## 1) 비탈 층(vh): 칸마다 (RES+1)² 점. 걸어서 이어진 칸들(이어짐 = 둘 다 바닥이고 높이 차 1단계 이하 — 3단계 이동 규칙)의 높이를
##    거리·높이 차 가중 평균 — 2칸마다 1단계씩 오르는 길도 곧은 비탈. 절벽(높이 차 2 이상)에서는 끊긴다.
## 2) 지형 그물(격자): 맵 전체를 칸당 LR×LR 점으로. 점 높이 = 위치를 잡음으로 흔든 자리의 비탈 층 높이(절벽 외곽선이 칸 경계가 아닌 곡선),
##    → 그물을 몇 번 고르게 다듬어(라플라스) 절벽이 끊김 없는 가파른 경사가 되고 모서리가 둥글어진다
##    → 가파른 곳은 부드러운 잡음으로 들고 밀어 울퉁불퉁하게. 바닥·절벽이 한 그물이라 틈이 없다.
##    셰이더(floor.gdshader)가 기울기를 보고 가파른 곳에 바위 그림을 입힌다.
## 캐릭터·소품·하이라이트는 ground_at(그려진 면)에 선다. 규칙 판정은 언제나 칸 정수 높이.
## 밝기(입체감): 햇빛 하나(SUN — 서남서 위) — 면 방향 음영(바닥/바위), 드리운 그림자(해 쪽으로 높이를 훑음), 오목한 절벽 발치 그늘 × 빛 단계 어둠.

const V := preload("res://scenes/battle/view3d.gd")
## 햇빛 방향(해 쪽을 가리킴): 서남서 위(2026-12-19 유적 화풍 — 화면 쪽(남쪽) 면이 빛을 받게, ART_DIRECTION 4절).
## 그림자는 동북동(화면 오른쪽 위)으로 드리운다. 해 방향을 쓰는 곳(그림자 굽기·소품 그림자 판·발밑 그림자)은 모두 이 값을 본다.
const SUN := Vector3(-0.6, 0.72, 0.3)
## 바위(가파른 곳) 밝기 = FACE_BASE + FACE_K × (면 방향·햇빛)
const FACE_BASE := 0.74
const FACE_K := 0.42
## 남쪽(카메라 쪽)을 보는 바위 면 채움 빛(하늘·되비침, 2026-12-19) — 해를 등진 면이 화면에서 늘 검은 구멍처럼 보이지 않게
const FILL_K := 0.26
## 바닥: 평지 밝기 FLOOR_BASE(셰이더가 1/FLOOR_BASE배로 되돌려 평지는 블록 지형과 같다), 기울기 음영 FLOOR_K
const FLOOR_K := 0.7
const FLOOR_BASE := 0.88
## 드리운 그림자 밝기·반그림자 폭(유닛)·훑는 간격
const SHADOW := 0.58
const PENUMBRA := 0.35
const SHADOW_STEP := 0.2
## 비탈 층: 칸당 점 간격 수, 거리 가중 반경(칸), 높이 차 가중 폭(단계)
const RES := 2
const SMOOTH_R := 2.0
const HEIGHT_SIGMA := 1.3
## 지형 그물: 칸당 점 간격 수, 외곽선 흔들림(칸), 다듬기 횟수
const LR := 5
const WARP := 0.2
const RELAX := 3
## 가파른 곳 울퉁불퉁함: 높이(유닛)·옆(유닛)
const BUMP_Y := 0.32
const BUMP_XZ := 0.12
## 가장자리 치맛단 깊이(유닛)
const SKIRT := 1.6
## 오목한 곳(절벽 발치) 그늘 세기·최소 밝기
const AO_K := 2.2
const AO_MIN := 0.6

var grid: Node
var _max_h := 0.0
## 칸 → (RES+1)² 비탈 층 높이(줄 = 북→남, 칸 = 서→동)
var vh := {}
## 지형 그물(LW × LH 점): 다듬은 높이·그린 자리·법선·가파름(0..1)·오목 그늘·쓰는 점
var LW := 0
var LH := 0
var _h := PackedFloat32Array()
var _pos := PackedVector3Array()
var _nrm := PackedVector3Array()
var _steep := PackedFloat32Array()
var _ao := PackedFloat32Array()
var _valid := PackedByteArray()
var _shadow := PackedFloat32Array()
## 칸 높이·바닥 여부(격자에서 한 번 베낌 — 큰 맵에서 칸마다 사전을 찾지 않게)
var _gw := 0
var _gh := 0
var _hh := PackedInt32Array()
var _fl := PackedByteArray()
## 고요한 칸: 둘레 5×5칸이 모두 맵 안 바닥이고 평평하게 채워진(_flat_around) 같은 높이 — 그 칸의 격자 점은 계산할 것 없이
## 높이 그대로·가파름 0·법선 위(흔들기·다듬기·울퉁불퉁이 모두 그 높이에서 닫힌다 — 결과는 계산한 것과 똑같다)
var _calm := PackedByteArray()
## 드리운 그림자 빨리 끝내기: 칸마다 해 쪽 상자 안 바닥 칸 높이의 최댓값 — 점 높이 이하면 그림자 0
var _sun_max := PackedInt32Array()
## 빠른 길 끄기(검사용 — 켠 것과 결과가 같아야 한다)
static var fast := true


func _init(g: Node) -> void:
	grid = g
	_gw = grid.size.x
	_gh = grid.size.y
	_hh.resize(_gw * _gh)
	_fl.resize(_gw * _gh)
	for c: Vector2i in grid.all_cells():
		_hh[c.y * _gw + c.x] = grid.height(c)
		_fl[c.y * _gw + c.x] = 0 if grid.has_flag(c, "wall") else 1
	var n := RES + 1
	var key := _cache_key() if cache_on else ""
	var hit: Dictionary = _cache_get(key) if cache_on else {}
	if not hit.is_empty():
		from_cache = true
		_vals = hit["vals"]
		_fill_vh()
		_calm = hit["calm"]
		_sun_max = hit["sun_max"]
		LW = grid.size.x * LR + 1
		LH = grid.size.y * LR + 1
		for k: String in ["_valid", "_h", "_still", "_pos", "_steep", "_ao", "_nrm", "_shadow"]:
			set(k, hit[k])
		return
	# 비탈 층: 칸 줄마다 나눠 여러 스레드로(_par) — 칸마다 (RES+1)² 높이, 평평하게 채운 칸 표시
	var parts: Array = _par(&"_band_vh", _gh)
	_vals = parts[0]
	var flatc: PackedByteArray = parts[1]
	_fill_vh()
	_calm.resize(_gw * _gh)
	for y in _gh:
		for x in _gw:
			var i := y * _gw + x
			if flatc[i] == 0:
				continue
			var ok := true
			for dy in range(-2, 3):
				for dx in range(-2, 3):
					var xx := x + dx
					var yy := y + dy
					# 맵 밖·벽 칸이 가까우면 고요하지 않다(경계 점이 벽 윗면 높이를 읽는 자리가 있다)
					if xx < 0 or yy < 0 or xx >= _gw or yy >= _gh:
						ok = false
						continue
					var j := yy * _gw + xx
					if _fl[j] == 0 or flatc[j] == 0 or _hh[j] != _hh[i]:
						ok = false
			_calm[i] = 1 if ok and fast else 0
	_build_sun_max()
	_build_lattice()
	if cache_on:
		_cache_put(key)


func _fill_vh() -> void:
	var n := RES + 1
	for c: Vector2i in grid.all_cells():
		if _floor(c):
			var i0 := (c.y * _gw + c.x) * n * n
			vh[c] = _vals.slice(i0, i0 + n * n)
			_max_h = maxf(_max_h, float(_hgt(c)))


# ---------- 계산 기억(렉 줄이기 3차 2026-12-07, 미리 굽기 2026-12-13) ----------
# 결과는 칸 높이·벽 배치(그리고 이 스크립트)로만 정해진다 — 같으면 지난 결과를 그대로 쓴다.
# 찾는 순서: 메모리(같은 실행에서 다시 들어온 맵·불러오기) → res://data/terrain_cache(게임에 미리 구워 넣은 것 —
# tools/bake_terrain.gd) → user:// 파일(지난 실행). 열쇠에는 스크립트 소스가 들지 않는다(내보낸 판은 소스를 못 읽는다) —
# 대신 파일에 소스 해시(src)를 적어, 소스를 읽을 수 있는 개발 판에서는 다르면 버린다. 미리 구운 것이 낡으면
# tests/test_terrain_cache.gd가 실패한다(다시 굽기: godot --headless --path . -s res://tools/bake_terrain.gd).
static var cache_on := true
static var disk_cache := true
static var bake_dir := ""  # 굽기 도구가 켬 — 이 폴더에 쓰고 오래된 것 지우기 안 함
const CACHE_DIR := "user://terrain_cache"
const BAKED_DIR := "res://data/terrain_cache"
const CACHE_VER := 2  # 계산·저장 모양이 바뀌면 올린다
const CACHE_KEEP := 6  # 파일은 최근 것 몇 개만
static var _mem := {}  # 열쇠 → 결과(최근 2개)
static var _mem_order: Array = []
static var _src_md5 := "?"
var _vals := PackedFloat32Array()
var from_cache := false  # 기억에서 꺼냈나(시험·측정용)


## 이 스크립트 소스 해시(내보낸 판은 "" — 소스가 없다)
static func src_md5() -> String:
	if _src_md5 == "?":
		var src: String = (load("res://scenes/battle/terrain_natural.gd") as GDScript).source_code
		_src_md5 = src.md5_text() if src != "" else ""
	return _src_md5


## 격자의 칸 높이·벽 배치로 열쇠를 만든다(계산 없이 — 굽기 점검용)
static func key_for(g: Node) -> String:
	var hh := PackedInt32Array()
	var fl := PackedByteArray()
	hh.resize(g.size.x * g.size.y)
	fl.resize(g.size.x * g.size.y)
	for c: Vector2i in g.all_cells():
		hh[c.y * g.size.x + c.x] = g.height(c)
		fl[c.y * g.size.x + c.x] = 0 if g.has_flag(c, "wall") else 1
	return _key_of(g.size.x, g.size.y, hh, fl)


static func _key_of(gw: int, gh: int, hh: PackedInt32Array, fl: PackedByteArray) -> String:
	var hc := HashingContext.new()
	hc.start(HashingContext.HASH_MD5)
	hc.update(("%d,%d,%s,%d|" % [gw, gh, fast, CACHE_VER]).to_utf8_buffer())
	hc.update(hh.to_byte_array())
	hc.update(fl)
	return hc.finish().hex_encode()


func _cache_key() -> String:
	return _key_of(_gw, _gh, _hh, _fl)


func _cache_get(key: String) -> Dictionary:
	if _mem.has(key):
		return _mem[key]
	for dir: String in ([BAKED_DIR, CACHE_DIR] if disk_cache else [BAKED_DIR]):  # disk_cache는 user:// 파일만(시험은 끔)
		var d := _read(dir, key)
		if not d.is_empty():
			_mem_add(key, d)
			return d
	return {}


static func _read(dir: String, key: String) -> Dictionary:
	var path := "%s/%s.bin" % [dir, key]
	if not FileAccess.file_exists(path):
		return {}
	var f := FileAccess.open_compressed(path, FileAccess.READ, FileAccess.COMPRESSION_ZSTD)
	if f == null:
		return {}
	var d: Variant = f.get_var()
	f.close()
	if not (d is Dictionary) or String((d as Dictionary).get("key", "")) != key:
		return {}
	# 개발 판: 계산 코드가 바뀌었으면 버린다(내보낸 판은 소스가 없어 그대로 믿는다 — 낡은 굽기는 시험이 잡는다)
	if src_md5() != "" and String((d as Dictionary).get("src", "")) != src_md5():
		return {}
	return d


func _cache_put(key: String) -> void:
	var d := {"key": key, "src": src_md5(), "vals": _vals, "calm": _calm, "sun_max": _sun_max}
	for k: String in ["_valid", "_h", "_still", "_pos", "_steep", "_ao", "_nrm", "_shadow"]:
		d[k] = get(k)
	_mem_add(key, d)
	if not disk_cache:
		return
	var dir := bake_dir if bake_dir != "" else CACHE_DIR
	DirAccess.make_dir_recursive_absolute(dir)
	var f := FileAccess.open_compressed("%s/%s.bin" % [dir, key], FileAccess.WRITE, FileAccess.COMPRESSION_ZSTD)
	if f == null:
		return
	f.store_var(d)
	f.close()
	if bake_dir != "":
		return
	# 오래된 파일 지우기
	var da := DirAccess.open(CACHE_DIR)
	if da == null:
		return
	var files: Array = []
	for fn: String in da.get_files():
		if fn.ends_with(".bin"):
			files.append([FileAccess.get_modified_time("%s/%s" % [CACHE_DIR, fn]), fn])
	files.sort()
	while files.size() > CACHE_KEEP:
		da.remove(String(files.pop_front()[1]))


static func _mem_add(key: String, d: Dictionary) -> void:
	_mem[key] = d
	_mem_order.erase(key)
	_mem_order.append(key)
	while _mem_order.size() > 2:
		_mem.erase(_mem_order.pop_front())


## 칸 줄 y0..y1의 비탈 층: [칸마다 (RES+1)² 높이(바닥 아니면 0), 평평하게 채운 칸 1]
func _band_vh(y0: int, y1: int) -> Array:
	var n := RES + 1
	var vals := PackedFloat32Array()
	vals.resize((y1 - y0) * _gw * n * n)
	var flatc := PackedByteArray()
	flatc.resize((y1 - y0) * _gw)
	for y in range(y0, y1):
		for x in _gw:
			var c := Vector2i(x, y)
			if not _floor(c):
				continue
			var o := ((y - y0) * _gw + x) * n * n
			if _flat_around(c):
				for m in n * n:
					vals[o + m] = float(_hgt(c))  # 둘레가 모두 같은 높이(바닥·벽)면 계산할 것 없이 평평
				flatc[(y - y0) * _gw + x] = 1
			else:
				var comp := _component(c)
				for iz in n:
					for ix in n:
						vals[o + iz * n + ix] = _smooth_h(c, Vector2(c.x + float(ix) / RES, c.y + float(iz) / RES), comp)
	return [vals, flatc]


## 줄(rows)을 띠 함수 method(j0, j1) → [묶음 배열...]로 계산한다. 띠 함수는 공유 배열을 읽기만 하고 자기 몫 배열을 새로 만든다.
## (GDScript 스레드로 나눠 보았으나 같은 객체 메서드 호출이 서로 막아 더 느렸다 — 한 줄로 돈다)
func _par(method: StringName, rows: int) -> Array:
	return call(method, 0, rows)


func _hgt(c: Vector2i) -> int:
	return _hh[c.y * _gw + c.x]


## 칸 c 둘레(반경 3칸)의 바닥이 모두 c와 같은 높이인가
func _flat_around(c: Vector2i) -> bool:
	var h: int = _hgt(c)
	for dy in range(-3, 4):
		for dx in range(-3, 4):
			var o := c + Vector2i(dx, dy)
			if _floor(o) and _hgt(o) != h:
				return false
	return true


func _floor(c: Vector2i) -> bool:
	return c.x >= 0 and c.y >= 0 and c.x < _gw and c.y < _gh and _fl[c.y * _gw + c.x] == 1


## 걸어서 이어지는 두 칸(바닥이고 높이 차 1 이하)
func linked(a: Vector2i, b: Vector2i) -> bool:
	return _floor(a) and _floor(b) and absi(_hgt(a) - _hgt(b)) <= 1


## 칸마다 해 쪽 상자(해 쪽으로 그림자 길이 + 6칸, 반대로 6칸) 안 바닥 칸 최고 높이. 그려진 면 높이는 둘레 칸 높이의 가중 평균이라
## (다듬기 0.6 + 흔들기 0.27 + 비탈 층 반경 2.71 + 칸 안 간격 — 5칸 안) 상자 최고 높이를 넘지 않는다.
## 행·열로 나눈 미끄럼 창 최댓값.
func _build_sun_max() -> void:
	var l := SUN.normalized()
	var rise := l.y / Vector2(l.x, l.z).length()
	var lo_h := 1 << 30
	for i in _hh.size():
		if _fl[i] == 1:
			lo_h = mini(lo_h, _hh[i])
	var reach := (_max_h - float(mini(lo_h, int(_max_h))) + PENUMBRA) / rise
	var back := ceili(reach) + 6
	var fwd := 6
	# 해 쪽(back)은 해가 있는 방향으로 — x·z 따로
	var bx0 := back if l.x < 0.0 else fwd
	var bx1 := fwd if l.x < 0.0 else back
	var bz0 := back if l.z < 0.0 else fwd
	var bz1 := fwd if l.z < 0.0 else back
	var rowm := PackedInt32Array()
	rowm.resize(_gw * _gh)
	for y in _gh:
		for x in _gw:
			var m := -(1 << 30)
			for xx in range(maxi(x - bx0, 0), mini(x + bx1 + 1, _gw)):
				var j := y * _gw + xx
				if _fl[j] == 1 and _hh[j] > m:
					m = _hh[j]
			rowm[y * _gw + x] = m
	_sun_max.resize(_gw * _gh)
	for y in _gh:
		for x in _gw:
			var m2 := -(1 << 30)
			for yy in range(maxi(y - bz0, 0), mini(y + bz1 + 1, _gh)):
				m2 = maxi(m2, rowm[yy * _gw + x])
			_sun_max[y * _gw + x] = m2


## 칸 c에서 이어짐으로 닿는 칸들(c 가운데에서 SMOOTH_R + 1.2 안, 그 안으로만 이어 감) — 칸마다 한 번
func _component(c: Vector2i) -> Array:
	var reach := SMOOTH_R + 1.2
	var cc := Vector2(c) + Vector2(0.5, 0.5)
	var group := {c: true}
	var queue: Array[Vector2i] = [c]
	while not queue.is_empty():
		var g: Vector2i = queue.pop_back()
		for o: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
			var nb := g + o
			if group.has(nb) or not linked(g, nb) or cc.distance_to(Vector2(nb) + Vector2(0.5, 0.5)) > reach:
				continue
			group[nb] = true
			queue.append(nb)
	return group.keys()


## 점 p(칸 c의 점)의 높이: c와 이어진 칸들(comp) 중 p 둘레 칸의 가중 평균.
## 가중 = 거리 가중 × 기준 높이와의 차 가중(차가 2 이상인 칸은 거의 0 — 비탈로 돌아 이어진 절벽 너머가 끼어들어 절벽을 깎지 않게).
## 기준 높이 = p에 맞닿은 칸 중 c와 변으로 이어진 무리의 평균. (칸 사이 작은 차이는 지형 그물이 다듬는다.)
func _smooth_h(c: Vector2i, p: Vector2, comp: Array) -> float:
	var href := _touch_ref(c, p)
	var reach := SMOOTH_R + 0.71
	var sw := 0.0
	var sh := 0.0
	for g: Vector2i in comp:
		var d := p.distance_to(Vector2(g) + Vector2(0.5, 0.5))
		if d >= reach:
			continue
		var w := 1.0 - d / reach
		var dh := float(_hgt(g)) - href
		w *= w * exp(-dh * dh / (HEIGHT_SIGMA * HEIGHT_SIGMA))
		sw += w
		sh += w * _hgt(g)
	return sh / sw if sw > 0.0 else href


## p에 맞닿은 칸(1·2·4칸) 중 c와 변으로 이어진 무리의 평균 높이
func _touch_ref(c: Vector2i, p: Vector2) -> float:
	var xs := [floori(p.x)] if not is_equal_approx(p.x, roundf(p.x)) else [roundi(p.x) - 1, roundi(p.x)]
	var zs := [floori(p.y)] if not is_equal_approx(p.y, roundf(p.y)) else [roundi(p.y) - 1, roundi(p.y)]
	var touch := []
	for x: int in xs:
		for z: int in zs:
			touch.append(Vector2i(x, z))
	var group := [c]
	var i := 0
	while i < group.size():
		var g: Vector2i = group[i]
		for o: Vector2i in touch:
			if not o in group and absi(o.x - g.x) + absi(o.y - g.y) == 1 and linked(g, o):
				group.append(o)
		i += 1
	var s := 0.0
	for g: Vector2i in group:
		s += _hgt(g)
	return s / group.size()


## 비탈 층 높이(칸 평면 점). 바닥 칸 안에서 쌍선형, 아니면 칸 윗면.
func _cell_ground(p: Vector2) -> float:
	var c := Vector2i(floori(p.x), floori(p.y))
	if not vh.has(c):
		return V.cell_top(grid, c) if grid.in_bounds(c) else 0.0
	var arr: PackedFloat32Array = vh[c]
	var n := RES + 1
	var fx := clampf(p.x - c.x, 0.0, 1.0) * RES
	var fz := clampf(p.y - c.y, 0.0, 1.0) * RES
	var qx := mini(int(fx), RES - 1)
	var qz := mini(int(fz), RES - 1)
	var u := fx - qx
	var v := fz - qz
	return lerpf(lerpf(arr[qz * n + qx], arr[qz * n + qx + 1], u), lerpf(arr[(qz + 1) * n + qx], arr[(qz + 1) * n + qx + 1], u), v)


func _idx(i: int, j: int) -> int:
	return j * LW + i


## 격자 점 (i, j)에 맞닿은 바닥 칸 하나(없으면 (-1, -1)). 칸 경계 위의 점은 양쪽 칸이 맞닿는다.
func _touch_floor(i: int, j: int) -> Vector2i:
	# 찾는 순서: x(작은 쪽 먼저) → z(작은 쪽 먼저) — 바닥 칸 = 비탈 층이 있는 칸
	var x1 := i / LR
	var z1 := j / LR
	var x0 := x1 - 1 if i % LR == 0 else x1
	var z0 := z1 - 1 if j % LR == 0 else z1
	for x in range(x0, x1 + 1):
		for z in range(z0, z1 + 1):
			if x >= 0 and z >= 0 and x < _gw and z < _gh and _fl[z * _gw + x] == 1:
				return Vector2i(x, z)
	return Vector2i(-1, -1)


## 지형 그물: 흔든 자리의 비탈 층 높이 → 고르게 다듬기 → 가파른 곳 울퉁불퉁 → 법선·오목 그늘
func _build_lattice() -> void:
	LW = grid.size.x * LR + 1
	LH = grid.size.y * LR + 1
	var parts: Array = _par(&"_band_lattice", LH)
	_valid = parts[0]
	_h = parts[1]
	_still = parts[2]
	# 고르게 다듬기(쓰는 이웃끼리만): 절벽이 가파른 경사로 이어지고 모서리가 둥글어진다
	for it in RELAX:
		_h = _par(&"_band_relax", LH)[0]
	# 가파름·오목 그늘·울퉁불퉁한 자리
	parts = _par(&"_band_steep", LH)
	_pos = parts[0]
	_steep = parts[1]
	_ao = parts[2]
	_nrm = _par(&"_band_normals", LH)[0]
	_build_shadows()


## 고요한 칸의 점(다듬어도 그대로 — 다듬기·가파름·법선을 건너뛴다)
var _still := PackedByteArray()


## 격자 줄 j0..j1: [쓰는 점, 흔든 자리의 비탈 층 높이, 고요한 점]
func _band_lattice(j0: int, j1: int) -> Array:
	var m := (j1 - j0) * LW
	var valid := PackedByteArray()
	valid.resize(m)
	var hh := PackedFloat32Array()
	hh.resize(m)
	var still := PackedByteArray()
	still.resize(m)
	for j in range(j0, j1):
		for i in LW:
			var k := (j - j0) * LW + i
			var own := _touch_floor(i, j)
			if own.x < 0:
				continue
			valid[k] = 1
			if _calm[own.y * _gw + own.x] == 1:
				hh[k] = float(_hh[own.y * _gw + own.x])
				still[k] = 1
				continue
			var p := Vector2(float(i) / LR, float(j) / LR)
			var w := Vector2(_noise(p * 1.1 + Vector2(11.0, 3.0)), _noise(p * 1.1 + Vector2(47.0, 29.0))) * 2.0 - Vector2.ONE
			w += (Vector2(_noise(p * 3.3 + Vector2(5.0, 71.0)), _noise(p * 3.3 + Vector2(83.0, 17.0))) * 2.0 - Vector2.ONE) * 0.35
			var q := p + w * WARP
			var qc := Vector2i(floori(q.x), floori(q.y))
			if not vh.has(qc):
				# 흔든 자리가 벽·맵 밖이면 맞닿은 바닥 칸 안의 자리로
				q = Vector2(clampf(p.x, own.x, own.x + 1.0), clampf(p.y, own.y, own.y + 1.0))
			hh[k] = _cell_ground(q)
	return [valid, hh, still]


## 다듬기 한 번(격자 줄 j0..j1): [새 높이]
func _band_relax(j0: int, j1: int) -> Array:
	var nh := _h.slice(j0 * LW, j1 * LW)
	for j in range(j0, j1):
		for i in LW:
			var k := _idx(i, j)
			if _valid[k] == 0 or _still[k] == 1:
				continue
			var s := _h[k] * 2.0
			var cnt := 2.0
			# 이웃 순서는 동·서·남·북(합 순서가 같아야 결과가 같다)
			if i + 1 < LW and _valid[k + 1] == 1:
				s += _h[k + 1]
				cnt += 1.0
			if i > 0 and _valid[k - 1] == 1:
				s += _h[k - 1]
				cnt += 1.0
			if j + 1 < LH and _valid[k + LW] == 1:
				s += _h[k + LW]
				cnt += 1.0
			if j > 0 and _valid[k - LW] == 1:
				s += _h[k - LW]
				cnt += 1.0
			nh[k - j0 * LW] = s / cnt
	return [nh]


## 가파름·오목 그늘·울퉁불퉁한 자리(격자 줄 j0..j1): [자리, 가파름, 오목 그늘]
func _band_steep(j0: int, j1: int) -> Array:
	var m := (j1 - j0) * LW
	var pos := PackedVector3Array()
	pos.resize(m)
	var steep := PackedFloat32Array()
	steep.resize(m)
	var ao := PackedFloat32Array()
	ao.resize(m)
	for j in range(j0, j1):
		for i in LW:
			var k := _idx(i, j)
			var o := k - j0 * LW
			var p := Vector2(float(i) / LR, float(j) / LR)
			if _valid[k] == 0:
				pos[o] = Vector3(p.x, 0.0, p.y)
				continue
			if _still[k] == 1:
				ao[o] = 1.0
				pos[o] = Vector3(p.x, _h[k], p.y)
				continue
			var hk := _h[k]
			var he := _h[k + 1] if i + 1 < LW and _valid[k + 1] == 1 else hk
			var hw := _h[k - 1] if i > 0 and _valid[k - 1] == 1 else hk
			var hs := _h[k + LW] if j + 1 < LH and _valid[k + LW] == 1 else hk
			var hn := _h[k - LW] if j > 0 and _valid[k - LW] == 1 else hk
			var gx := (he - hw) * LR * 0.5
			var gz := (hs - hn) * LR * 0.5
			var st := clampf((Vector2(gx, gz).length() - 1.4) / 1.8, 0.0, 1.0)
			steep[o] = st
			var lap := (he + hw + hs + hn) * 0.25 - hk
			ao[o] = clampf(1.0 - maxf(lap, 0.0) * AO_K * LR * 0.25, AO_MIN, 1.0)
			var bump := (_noise(p * 1.8 + Vector2(3.1, 9.7)) - 0.5) * 0.7 + (_noise(p * 4.6 + Vector2(17.0, 2.0)) - 0.5) * 0.3
			var side := Vector2(_noise(p * 2.2 + Vector2(61.0, 7.0)), _noise(p * 2.2 + Vector2(13.0, 91.0))) - Vector2(0.5, 0.5)
			pos[o] = Vector3(p.x + side.x * BUMP_XZ * st, _h[k] + bump * BUMP_Y * st, p.y + side.y * BUMP_XZ * st)
	return [pos, steep, ao]


## 법선(격자 줄 j0..j1)
func _band_normals(j0: int, j1: int) -> Array:
	var nrm := PackedVector3Array()
	nrm.resize((j1 - j0) * LW)
	for j in range(j0, j1):
		for i in LW:
			var k := _idx(i, j)
			var o := k - j0 * LW
			if _valid[k] == 0 or _still[k] == 1:
				nrm[o] = Vector3.UP
				continue
			var pk := _pos[k]
			var pe := _pos[k + 1] if i + 1 < LW and _valid[k + 1] == 1 else pk
			var pw := _pos[k - 1] if i > 0 and _valid[k - 1] == 1 else pk
			var ps := _pos[k + LW] if j + 1 < LH and _valid[k + LW] == 1 else pk
			var pn := _pos[k - LW] if j > 0 and _valid[k - LW] == 1 else pk
			var nn := (ps - pn).cross(pe - pw).normalized()
			nrm[o] = nn if nn.y >= 0.0 else -nn
	return [nrm]


## 이웃 점 높이(쓰지 않는 점이면 자기 높이)
func _hv(i: int, j: int, fallback: int) -> float:
	if i < 0 or j < 0 or i >= LW or j >= LH or _valid[_idx(i, j)] == 0:
		return _h[fallback]
	return _h[_idx(i, j)]


func _pv(i: int, j: int, fallback: int) -> Vector3:
	if i < 0 or j < 0 or i >= LW or j >= LH or _valid[_idx(i, j)] == 0:
		return _pos[fallback]
	return _pos[_idx(i, j)]


## 그려진 바닥 높이(칸 평면 점): 지형 그물 쌍선형(울퉁불퉁 전 높이). 바닥 칸이 아니면 칸 윗면.
func ground_at(p: Vector2) -> float:
	var c := Vector2i(floori(p.x), floori(p.y))
	if not vh.has(c) or LW == 0:
		return V.cell_top(grid, c) if grid.in_bounds(c) else 0.0
	var fx := clampf(p.x * LR, 0.0, LW - 1.001)
	var fz := clampf(p.y * LR, 0.0, LH - 1.001)
	var i := int(fx)
	var j := int(fz)
	var u := fx - i
	var v := fz - j
	return lerpf(lerpf(_hv(i, j, _idx(i, j)), _hv(i + 1, j, _idx(i, j)), u), lerpf(_hv(i, j + 1, _idx(i, j)), _hv(i + 1, j + 1, _idx(i, j)), u), v)


## 가파른 정도(0 평지 … 1 절벽) — 장식·바위 그림
func steep_at(p: Vector2) -> float:
	var i := clampi(roundi(p.x * LR), 0, LW - 1)
	var j := clampi(roundi(p.y * LR), 0, LH - 1)
	return _steep[_idx(i, j)] if _valid[_idx(i, j)] == 1 else 0.0


## 바위 밝기(면 법선)
static func sun_shade(n: Vector3) -> float:
	var nn := n.normalized()
	return clampf(FACE_BASE + FACE_K * nn.dot(SUN.normalized()) + FILL_K * maxf(0.0, nn.z), 0.35, 1.0)


## 바닥 밝기(평지 = FLOOR_BASE)
static func floor_shade(n: Vector3) -> float:
	var l := SUN.normalized()
	var nn := n.normalized()
	return clampf(FLOOR_BASE + FLOOR_K * (nn.dot(l) - l.y) + FILL_K * maxf(0.0, nn.z), 0.45, 1.0)


## 드리운 그림자: 격자 점마다 해 쪽으로 높이를 훑어 빛줄기보다 높으면 그늘(반그림자). 높이만 보므로 한 번만.
func _build_shadows() -> void:
	# 짝수 점만 훑고 사이 점은 이웃 평균(그림자는 부드러워 4배 덜 훑어도 같다)
	_shadow = _par(&"_band_shadow_even", LH)[0]
	_shadow = _par(&"_band_shadow_fill", LH)[0]


const AROUND8: Array[Vector2i] = [Vector2i(-1, -1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(1, 1), Vector2i(-1, 0), Vector2i(1, 0), Vector2i(0, -1), Vector2i(0, 1)]


## 짝수 점 훑기(격자 줄 j0..j1) — 나머지 점은 0
func _band_shadow_even(j0: int, j1: int) -> Array:
	var sh := PackedFloat32Array()
	sh.resize((j1 - j0) * LW)
	for j in range(j0, j1):
		if j % 2 != 0:
			continue
		for i in range(0, LW, 2):
			var k := _idx(i, j)
			if _valid[k] == 1:
				# 해 쪽 둘레에 이 점보다 높은 칸이 없으면 그림자 0(훑어도 같다)
				var cx := mini(i / LR, _gw - 1)
				var cz := mini(j / LR, _gh - 1)
				if float(_sun_max[cz * _gw + cx]) <= _h[k]:
					continue
				sh[k - j0 * LW] = _trace_shadow(i, j)
	return [sh]


## 사이 점 = 둘레 짝수 점 평균(격자 줄 j0..j1)
func _band_shadow_fill(j0: int, j1: int) -> Array:
	var sh := _shadow.slice(j0 * LW, j1 * LW)
	for j in range(j0, j1):
		for i in LW:
			if (i % 2 == 0 and j % 2 == 0) or _valid[_idx(i, j)] == 0:
				continue
			var s := 0.0
			var cnt := 0
			for o: Vector2i in AROUND8:
				var ii := i + o.x
				var jj := j + o.y
				if ii % 2 == 0 and jj % 2 == 0 and ii >= 0 and jj >= 0 and ii < LW and jj < LH and _valid[_idx(ii, jj)] == 1:
					s += _shadow[_idx(ii, jj)]
					cnt += 1
			sh[_idx(i, j) - j0 * LW] = s / cnt if cnt > 0 else 0.0
	return [sh]


func _trace_shadow(i: int, j: int) -> float:
	var l := SUN.normalized()
	var dir := Vector2(l.x, l.z).normalized()
	var rise := l.y / Vector2(l.x, l.z).length()
	var p := Vector2(float(i) / LR, float(j) / LR)
	var y0 := _h[_idx(i, j)]
	var top := _max_h - y0
	var amount := 0.0
	var t := SHADOW_STEP * 1.5
	while t * rise < top + PENUMBRA:
		var q := p + dir * t
		if q.x < 0.0 or q.y < 0.0 or q.x >= grid.size.x or q.y >= grid.size.y:
			break
		var qx := floori(q.x)
		var qz := floori(q.y)
		if _fl[qz * _gw + qx] == 1:
			# ground_at(q)를 그대로 풀어 씀(바닥 칸 안 — 격자 쌍선형, 안 쓰는 점은 기준 점 높이)
			var fx := clampf(q.x * LR, 0.0, LW - 1.001)
			var fz := clampf(q.y * LR, 0.0, LH - 1.001)
			var ii := int(fx)
			var jj := int(fz)
			var u := fx - ii
			var v := fz - jj
			var k0 := jj * LW + ii
			var h00 := _h[k0]
			var h10 := _h[k0 + 1] if _valid[k0 + 1] == 1 else h00
			var h01 := _h[k0 + LW] if _valid[k0 + LW] == 1 else h00
			var h11 := _h[k0 + LW + 1] if _valid[k0 + LW + 1] == 1 else h00
			var over := lerpf(lerpf(h00, h10, u), lerpf(h01, h11, u), v) - (y0 + t * rise)
			amount = maxf(amount, clampf(over / PENUMBRA, 0.0, 1.0))
			if amount >= 1.0:
				break
		t += SHADOW_STEP
	return amount


func shadow_at(p: Vector2) -> float:
	var i := clampi(roundi(p.x * LR), 0, LW - 1)
	var j := clampi(roundi(p.y * LR), 0, LH - 1)
	return _shadow[_idx(i, j)]


## 지형 그물(바닥 + 절벽 한 그물, 점 공유 — 틈 없음)의 칸 묶음 rect 한 덩어리(map_view 덩어리). 덩어리 경계의 점은 이웃 덩어리와 같은 자리라 틈이 없다.
## dark_corner: rect 칸 모서리 어둠((w+1) × (h+1), map_view._corner_grid) — 점마다 쌍선형.
## 정점 색 = (바닥/바위 음영을 가파름으로 섞음) × 드리운 그림자 × 오목 그늘 × 빛 단계. 법선은 셰이더가 바위 그림을 고르는 데 쓴다.
func build_floor(dark_corner: PackedFloat32Array, rect: Rect2i) -> ArrayMesh:
	var map := {}  # 격자 점 → 정점 번호(덩어리 안)
	var verts := PackedVector3Array()
	var cols := PackedColorArray()
	var uvs := PackedVector2Array()  # (가파름, 마루 턱) — 셰이더가 바위 그림·턱 빛에 쓴다
	var nrms := PackedVector3Array()
	var idx := PackedInt32Array()
	var cw := rect.size.x + 1
	var cells: Array[Vector2i] = []
	for cy in range(rect.position.y, rect.end.y):
		for cx in range(rect.position.x, rect.end.x):
			if vh.has(Vector2i(cx, cy)):
				cells.append(Vector2i(cx, cy))
	for c: Vector2i in cells:
		for qj in LR:
			for qi in LR:
				var corner := [Vector2i(qi, qj), Vector2i(qi + 1, qj), Vector2i(qi + 1, qj + 1), Vector2i(qi, qj + 1)]
				var vi := []
				for o: Vector2i in corner:
					var gi := c.x * LR + o.x
					var gj := c.y * LR + o.y
					var k := _idx(gi, gj)
					if not map.has(k):
						map[k] = verts.size()
						verts.append(_pos[k])
						nrms.append(_nrm[k])
						# 모서리 어둠 쌍선형(칸 안 위치) — 덩어리 오른쪽·아래 끝 점은 마지막 칸의 끝(u = 1)
						var fx := float(gi) / LR - rect.position.x
						var fz := float(gj) / LR - rect.position.y
						var ix := mini(int(fx), rect.size.x - 1)
						var iz := mini(int(fz), rect.size.y - 1)
						var u := fx - ix
						var w := fz - iz
						var dk := lerpf(lerpf(dark_corner[iz * cw + ix], dark_corner[iz * cw + ix + 1], u), lerpf(dark_corner[(iz + 1) * cw + ix], dark_corner[(iz + 1) * cw + ix + 1], u), w)
						var st := _steep[k]
						var sh := lerpf(floor_shade(_nrm[k]), sun_shade(_nrm[k]) * FLOOR_BASE, st)
						# 바위 면은 면 방향 음영(sun_shade)이 이미 해를 등진 것을 담는다 — 드리운 그림자·오목 그늘을 겹치면 울퉁불퉁한 자리마다 검은 얼룩(2026-12-19)
						var v: float = (1.0 - dk) * sh * lerpf(1.0, SHADOW, _shadow[k] * (1.0 - st)) * lerpf(_ao[k], 1.0, st * 0.7)
						cols.append(Color(v, v, v))
						uvs.append(Vector2(st, _crest(gi, gj, k)))
					vi.append(map[k])
				idx.append_array(PackedInt32Array([vi[0], vi[1], vi[2], vi[0], vi[2], vi[3]]))
	_add_skirts(verts, nrms, cols, idx, map, cells)
	uvs.resize(verts.size())  # 치맛단 점은 (0, 0) — 법선으로 바위
	var m := ArrayMesh.new()
	if verts.is_empty():
		return m
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = nrms
	arr[Mesh.ARRAY_COLOR] = cols
	arr[Mesh.ARRAY_TEX_UV] = uvs
	arr[Mesh.ARRAY_INDEX] = idx
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return m


## 높이 읽힘 셰이더 값(floor.gdshader — 2026-12-19): 바닥 칸 높이 폭, 높이 색 세기(폭 10단계면 다 — 낮은 맵은 옅게),
## 마루 턱 빛·바위 층리·가림 걷어 내기 반지름. 맵 art.relief {키: 값}로 덮어쓴다.
func relief_params(art: Dictionary) -> Dictionary:
	var lo := 99
	var hi := 0
	for i in _hh.size():
		if _fl[i] == 1:
			lo = mini(lo, _hh[i])
			hi = maxi(hi, _hh[i])
	lo = mini(lo, hi)
	var d := {"h_lo": float(lo), "h_hi": float(maxi(hi, lo + 1)), "elev_k": clampf(float(hi - lo) / 10.0, 0.3, 1.0),
		"crest_k": 1.0, "strata_k": 0.12, "cut_r": 1.6, "rock_post": 6.0}
	d.merge(art.get("relief", {}), true)
	return d


## 마루 턱(0..1): 평평한 점인데 0.4유닛 안 이웃 점이 CREST_DROP보다 낮다 — 절벽·가파른 비탈 위 가장자리(셰이더가 밝은 테로 그린다).
func _crest(gi: int, gj: int, k: int) -> float:
	if _steep[k] > 0.45:
		return 0.0
	var y := _pos[k].y
	var drop := 0.0
	for o: Vector2i in CREST_PROBE:
		var i := gi + o.x
		var j := gj + o.y
		if i < 0 or j < 0 or i >= LW or j >= LH or _valid[_idx(i, j)] == 0:
			continue
		drop = maxf(drop, y - _pos[_idx(i, j)].y)
	return smoothstep(CREST_DROP, CREST_DROP + 0.5, drop) * (1.0 - _steep[k] * 2.0)


const CREST_DROP := 0.45
const CREST_PROBE: Array[Vector2i] = [Vector2i(0, 1), Vector2i(0, 2), Vector2i(1, 1), Vector2i(-1, 1), Vector2i(1, 0), Vector2i(-1, 0),
	Vector2i(2, 0), Vector2i(-2, 0), Vector2i(0, -1), Vector2i(0, -2), Vector2i(1, -1), Vector2i(-1, -1)]


## 가장자리 치맛단: 바닥 칸이 벽·맵 밖과 맞닿은 변에서 그물 끝을 SKIRT만큼 아래로 내린 바위 띠(언덕이 벽 앞에서 끊겨 빈틈이 보이지 않게).
## 법선이 옆을 보므로 셰이더가 바위 그림을 입힌다.
func _add_skirts(verts: PackedVector3Array, nrms: PackedVector3Array, cols: PackedColorArray, idx: PackedInt32Array, map: Dictionary, cells: Array[Vector2i]) -> void:
	for c: Vector2i in cells:
		for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
			var nb := c + d
			if vh.has(nb) or not grid.in_bounds(nb):
				continue  # 맵 밖과 맞닿은 변은 내릴 곳이 없다(아래로 비쳐 보이지 않게)
			var floor_y := V.wall_base(grid, nb) - 0.05  # 벽이 서는 바닥까지만
			var out := Vector3(d.x, 0, d.y)
			for s in LR:
				var a := _side_point(c, d, s)
				var b := _side_point(c, d, s + 1)
				var ka := _idx(a.x, a.y)
				var kb := _idx(b.x, b.y)
				var base := verts.size()
				for k: int in [ka, kb]:
					var top: Vector3 = _pos[k]
					var col: Color = cols[map[k]] * 0.7
					verts.append(top)
					verts.append(Vector3(top.x, clampf(top.y - SKIRT, floor_y, top.y), top.z))
					nrms.append(out)
					nrms.append(out)
					cols.append(col)
					cols.append(col * 0.6)
				idx.append_array(PackedInt32Array([base, base + 2, base + 3, base, base + 3, base + 1]))


## 칸 c의 d쪽 변 위 s번째 격자 점(변을 따라 x 또는 z가 커지는 순서)
func _side_point(c: Vector2i, d: Vector2i, s: int) -> Vector2i:
	var i: int = c.x * LR + (s if d.y != 0 else (0 if d.x < 0 else LR))
	var j: int = c.y * LR + (s if d.x != 0 else (0 if d.y < 0 else LR))
	return Vector2i(i, j)


## 절벽 변 목록(장식·사다리용): [높은 칸, 낮은 칸]
func cliff_edges() -> Array:
	var out := []
	for c: Vector2i in vh:
		for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
			var n := c + d
			if vh.has(n) and not linked(c, n) and _hgt(c) > _hgt(n):
				out.append([c, n])
	return out


## 높은 칸 c → 이웃 n이 절벽(둘 다 바닥, 이어지지 않음, c가 높음)
func _is_cliff(c: Vector2i, n: Vector2i) -> bool:
	return vh.has(c) and vh.has(n) and not linked(c, n) and _hgt(c) > _hgt(n)


## 매끄러운 값 잡음(0..1)
static func _noise(p: Vector2) -> float:
	var i := Vector2(floorf(p.x), floorf(p.y))
	var f := p - i
	var u := f * f * (Vector2(3.0, 3.0) - 2.0 * f)
	var a := _hash2(i)
	var b := _hash2(i + Vector2(1, 0))
	var c := _hash2(i + Vector2(0, 1))
	var d := _hash2(i + Vector2(1, 1))
	return lerpf(lerpf(a, b, u.x), lerpf(c, d, u.x), u.y)


static func _hash2(p: Vector2) -> float:
	var h := sin(p.x * 127.1 + p.y * 311.7) * 43758.5453
	return h - floorf(h)


static func _hash3(p: Vector3) -> float:
	var h := sin(p.x * 12.9898 + p.y * 78.233 + p.z * 37.719) * 43758.5453
	return h - floorf(h)
