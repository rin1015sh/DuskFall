extends RefCounted
## 들풀 군락(2026-12-22 그래픽 전면 개선 — 유적 지형 맵): 같은 짚단·자갈 판을 고르게 흩던 자리를 종류가 다른 풀 무리로.
## 원칙: 고르게 뿌리지 않는다 — 넓은 자리 잡음으로 '무리'를 만들고 무리마다 자라는 종류가 정해진다(사이의 걷는 바닥은 비운다).
## 그림은 assets/pixel_decor/meadow.png(tools/art/make_meadow.py), 놓기는 map_decor._decor(묶어 그리기).

const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const GROUPS := {
	"wet": [["clump", "arch_a", 4], ["clump", "fan_a", 2], ["clump", "seed_a", 1], ["bloom", "spike_violet", 1]],
	"rich": [["clump", "fan_a", 4], ["clump", "tall_a", 2], ["clump", "low_a", 2], ["bloom", "umbel_white", 1.4], ["bloom", "daisy_white", 1]],
	"sage": [["clump", "fan_b", 3], ["clump", "low_b", 3], ["clump", "arch_b", 2], ["bloom", "spike_rose", 1.4]],
	"gold": [["clump", "seed_a", 3], ["clump", "fan_a", 2], ["bloom", "umbel_gold", 1.4], ["bloom", "daisy_gold", 1.2]],
	"shade": [["clump", "fern_a", 4], ["clump", "fern_b", 3], ["clump", "dock_a", 2], ["clump", "low_a", 1]],
	"dry": [["clump", "tall_dry", 2], ["clump", "arch_dry", 3], ["clump", "seed_b", 2], ["clump", "low_dry", 3]],
	"weed": [["clump", "low_dry", 3], ["clump", "low_b", 2], ["clump", "dock_b", 1]],
}
## 솎아 놓던 바닥 디테일 가운데 새 그림으로 바꾸는 것(맵 도형 층 scatter만 — 손으로 놓은 소품은 그대로)
const SWAP := {"grass_tall": "", "weeds": "", "flowers": ""}
## 유적 재질 위에서 겉도는 옛 바닥 판(회색 자갈 원반·흙 조각): 손으로 놓은 것도 묻힌 돌 무리로, 흙 조각은 셋에 하나만
const STONY := {"gravel": 1.0, "road_patch": 0.34}
## 손으로 놓은 꽃·버섯의 다른 그림(먹선, 2027-01-01 N2): 자리마다 변형 여섯 가운데 하나 [들풀 시트 이름 앞머리]
const ALT := {"flowers": {"white": "white", "violet": "violet", "yellow": "yellow", "red": "red", "mixed_a": "mixed_a", "mixed_b": "mixed_b"},
	"mushroom": {"cluster_a": "brown", "cluster_b": "brown", "cluster_c": "brown", "pale": "pale"}}
const SHAPES := 6  # 변형 수(make_ink_ground WILD·BED·MUSH)
const EDGE := 0.6  # 무리 문턱(높을수록 드묾)
const OPEN_EDGE := 0.13  # 먹선: 트인 땅(길가·들 한가운데 — 나무·벽·바위·턱·물이 바로 곁에 없는 칸)의 문턱을 이만큼 올린다. 무리의 가운데만 남아 덩어리로 읽힌다(2027-01-01)

var mv
var dk: RefCounted
var wheat := false  # 맵 art.meadow_look "wheat": 풀이 모두 마른 금빛 이삭(호박 평원)
var ash := false  # "ash": 탄 땅 — 마른 풀이 아주 드물다(언덕길)
var ink := false  # 먹선 화풍(화면 마감 kit_dir) — 새 풀 그림, 무리를 더 촘촘히, 땅 경계에 풀 술


func _init(host) -> void:
	mv = host
	ink = DungeonKit.look_dir != ""
	ash = str(mv.art().get("meadow_look", "")) == "ash"
	wheat = ash or str(mv.art().get("meadow_look", "")) == "wheat"
	dk = DungeonKit.open(DungeonKit.look_dir.path_join("meadow_kit.json") if ink else "res://assets/pixel_decor/kit.json")


## 넓은 값 잡음(크기 s칸)
static func noise(p: Vector2, s: float, salt: float) -> float:
	var q := p / s + Vector2(salt, salt * 1.7)
	var i := q.floor()
	var f := q - i
	f = f * f * (Vector2(3, 3) - 2.0 * f)
	var h := func(v: Vector2) -> float: return fposmod(sin(v.x * 12.9898 + v.y * 78.233) * 43758.5453, 1.0)
	return lerpf(lerpf(h.call(i), h.call(i + Vector2(1, 0)), f.x), lerpf(h.call(i + Vector2(0, 1)), h.call(i + Vector2(1, 1)), f.x), f.y)


## 이 칸에 자라는 무리 종류
func group(c: Vector2i) -> String:
	var key: String = mv.ruin_t.top_key(c)
	if wheat:
		return "dry" if key in ["grass", "grass_dry", "moss"] else "weed"
	if key == "moss" or _shaded(c):
		return "shade"
	if key == "grass_dry":
		return "dry"
	if key != "grass":
		return "weed"
	for d: Vector2i in [Vector2i(2, 0), Vector2i(-2, 0), Vector2i(0, 2), Vector2i(0, -2)]:
		if mv.grid.in_bounds(c + d) and mv.grid.surface_id(c + d).contains("water"):
			return "wet"
	return ["rich", "sage", "gold"][clampi(int(noise(Vector2(c), 13.0, 5.0) * 3.0), 0, 2)]


## 기댈 것(나무·소품·벽·바위·두 단 넘는 턱·물)이 바로 곁(1칸)에 있나 — 풀은 여기에 모이고, 트인 땅은 조용하다.
## 걸어 오르는 한 단 언덕은 치지 않는다(바깥 맵 풀밭의 절반이 걸린다). 2칸까지 보아도 마찬가지로 거의 모두가 '곁'이 된다.
func _sheltered(c: Vector2i) -> bool:
	var h: int = mv.grid.height(c)
	for y in range(-1, 2):
		for x in range(-1, 2):
			var n := c + Vector2i(x, y)
			if not mv.grid.in_bounds(n):
				continue
			if mv.grid.has_flag(n, "wall") or absi(mv.grid.height(n) - h) > 1 or not mv.grid.object_at(n).is_empty() or mv.grid.surface_id(n).contains("water"):
				return true
			for p: Node3D in mv._props_at.get(n, []):
				if String(p.get_meta("kit_layer", "stand")) == "stand":
					return true
	return false


func _shaded(c: Vector2i) -> bool:
	for d: Vector2i in [Vector2i(0, -1), Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1)]:
		for n: Node3D in mv._props_at.get(c + d, []):
			if String(n.get_meta("kit_id", "")).begins_with("tree"):
				return true
	return false


func _pick(c: Vector2i, i: int) -> Array:
	var rows: Array = GROUPS[group(c)]
	var tot := 0.0
	for r: Array in rows:
		tot += float(r[2])
	# 무리 안에서도 가까운 것끼리 같은 종류가 이어지게: 자리 잡음 + 조금의 난수
	var t := fposmod(noise(Vector2(c), 3.5, 21.0) * 1.6 + mv._rand(c, Vector2i(i, 41), 71) * 0.35, 1.0) * tot
	for r: Array in rows:
		t -= float(r[2])
		if t <= 0.0:
			return r
	return rows[0]


## 맵 도형 층이 흩은 소품을 새 그림으로(노드 없이 묶음 재료로) — 바꿨으면 참
func swap(p: Dictionary, c: Vector2i) -> bool:
	if not mv.grid.in_bounds(c):
		return false
	var id := String(p["id"])
	var alt := String((ALT.get(id, {}) as Dictionary).get(String(p.get("v", "")), "")) if ink else ""
	if alt != "" and not (bool(p.get("scatter", false)) and SWAP.has(id)):
		# 칸 안에서 자리를 흩는다 — 맵 데이터가 같은 간격으로 놓아도 줄지어 보이지 않게
		var q: Vector3 = mv._prop_pos(c, float(p.get("dx", 0.0)), float(p.get("dy", 0.0)))
		var off := Vector2(mv._rand(c, Vector2i(3, 5), 109) - 0.5, mv._rand(c, Vector2i(3, 6), 113) - 0.8) * 0.64
		_put(id, alt, c, Vector2(q.x, q.z) + off, 5)
		return true
	if not STONY.has(id) and not (bool(p.get("scatter", false)) and SWAP.has(id)):
		return false
	var at := Vector2(c) + Vector2(0.5 + float(p.get("dx", 0.0)), 0.5 + float(p.get("dy", 0.0)))
	if STONY.has(id):
		if mv._rand(c, Vector2i(3, 2), 75) < float(STONY[id]):
			_put("stones", ["a", "b", "c", "d"][int(mv._rand(c, Vector2i(3, 1), 73) * 4.0) % 4], c, at)
	else:
		var r := _pick(c, 0)
		_put(r[0], r[1], c, at)
	return true


## 풀 무리 심기
func build(busy: Dictionary) -> void:
	if mv.natural != null or dk.data.is_empty():
		return
	for c: Vector2i in mv.grid.all_cells():
		if busy.has(c) or mv.grid.has_flag(c, "wall") or mv.grid.has_flag(c, "climb") or not mv.grid.object_at(c).is_empty() or mv.grid.surface_id(c).contains("water"):
			continue
		var key: String = mv.ruin_t.top_key(c)
		if not key in ["grass", "grass_dry", "moss"]:
			continue
		var f := noise(Vector2(c), 6.5, 11.0) * 0.72 + noise(Vector2(c), 2.6, 31.0) * 0.28
		if ink:
			_fringe(c, key)
		var want := maxf(0.0, f - (EDGE - 0.08 if ink else EDGE) + (-0.22 if ash else 0.14 if wheat else 0.0)) * 7.0
		if want <= 0.0:
			continue
		if ink and not wheat and not _sheltered(c):
			want -= OPEN_EDGE * 7.0
			if want <= 0.0:
				continue
		var n := int(want) + (1 if mv._rand(c, Vector2i(0, 43), 79) < want - floorf(want) else 0)
		for i in mini(n, 3):
			var r := _pick(c, i + 1)
			_put(r[0], r[1], c, Vector2(c) + Vector2(mv._rand(c, Vector2i(i, 44), 83), mv._rand(c, Vector2i(i, 45), 89)) * 0.9 + Vector2(0.05, 0.05))


## 변형 번호. 이웃 칸끼리 다른 번호가 되게 자리로 먼저 돌리고 난수로 흩는다.
func _shape(c: Vector2i, salt: int) -> int:
	return (c.x + c.y * 3 + int(mv._rand(c, Vector2i(salt, 48), 103) * 3.0)) % SHAPES


## 한 화면 안(VIEW)에서 가장 덜 쓴 그림(변형 × 좌우)을 고른다 — 같은 꽃이 한 화면에 여러 번 보이지 않게(2027-01-02: 3회 이하).
## 비기면 이웃과 다르게 돌린 번호(_shape)부터.
const VIEW := Vector2i(20, 14)
var _used := {}  # "이름_번호" → [[칸, 좌우], …]


func _fresh(name: String, c: Vector2i, salt: int, flip: bool) -> Array:
	var first := _shape(c, salt)
	var best := [name + "_%d" % first, flip]
	var low := 1 << 20
	for i in SHAPES * 2:
		var v := "%s_%d" % [name, (first + i) % SHAPES]
		var f := flip != (i >= SHAPES)
		var n := 0
		for u: Array in _used.get(v, []):
			var d: Vector2i = (u[0] - c).abs()
			if u[1] == f and d.x < VIEW.x and d.y < VIEW.y:
				n += 1
		if n < low:
			low = n
			best = [v, f]
	if not _used.has(best[0]):
		_used[best[0]] = []
	_used[best[0]].append([c, best[1]])
	return best


## salt ≥ 0 = 이름 뒤에 변형 번호를 붙이는 그림
func _put(id: String, v: String, c: Vector2i, at: Vector2, salt := -1) -> void:
	var flip: bool = mv._rand(c, Vector2i(int(at.x * 32.0), 46), 97) < 0.5
	if ink and (id == "bloom" or salt >= 0):
		var pick := _fresh(v, c, salt if salt >= 0 else int(at.x * 32.0), flip)
		v = pick[0]
		flip = pick[1]
	mv.decor_b._decor(dk, id, v, flip, Vector3(at.x, float(mv.grid.height(c)), at.y), mv._tint(c), true, true)


## 땅 경계 풀 술(먹선): 풀 칸이 풀 아닌 바닥과 맞닿은 변마다 낮은 풀을 걸친다 — 흙이 풀 밑으로 들어가 보이게. 풀밭 안에도 드문드문.
func _fringe(c: Vector2i, key: String) -> void:
	var col := "d" if key == "grass_dry" or wheat else "g" if key == "grass" else "s"
	var h: int = mv.grid.height(c)
	for i in 4:
		var d: Vector2i = [Vector2i(0, 1), Vector2i(0, -1), Vector2i(1, 0), Vector2i(-1, 0)][i]
		var n := c + d
		if not mv.grid.in_bounds(n) or mv.grid.has_flag(n, "wall") or mv.grid.height(n) != h or mv.grid.surface_id(n).contains("water"):
			continue
		if mv.ruin_t.top_key(n) in ["grass", "grass_dry", "moss"] or mv._rand(c, d, 151) > (0.25 if ash else 0.62):
			continue
		var at: Vector2 = Vector2(c) + Vector2(0.5, 0.5) + Vector2(d) * 0.46 + Vector2(-d.y, d.x) * (mv._rand(c, d, 157) - 0.5) * 0.7
		_put("clump", "edge_%s%d" % [col, int(mv._rand(c, d, 163) * 3.0) % 3], c, at)
	var r: float = mv._rand(c, Vector2i(7, 7), 167)
	if r < (0.03 if ash else 0.14) and (wheat or r < 0.03 or _sheltered(c)):
		_put("clump", "edge_%s%d" % [col, int(r * 100.0) % 3], c, Vector2(c) + Vector2(0.5, 0.5))
	elif r > 0.985:
		_put("clump", "twig_a" if r > 0.993 else "twig_b", c, Vector2(c) + Vector2(0.5, 0.5))
