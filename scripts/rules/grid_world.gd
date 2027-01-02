extends Node
## 격자 세계(칸 데이터만). 룰북 8단계 'Godot 구조', 3단계 이동, 4단계 태그·높은 곳·빛.
## 화면 좌표를 모른다. 칸 좌표는 Vector2i(x, y)다.
##
## 칸 레이어: 높이(정수 단계), 재질, 표면 1개, 구름 1개, 기본 빛, 플래그, 구역.
## 플래그: "wall"(통행·시야 차단), "impassable"(통행만 차단), "blocks_sight"(시야만 차단),
##        "difficult"(어려운 지형), "climb"(오르기 지점), 그 밖의 태그(예: "no_camp")
## 물체 층: 칸마다 물체 하나 {"id", "material", "hp", "ac", "weight_kg", "contents": {"surface", "radius"}}

enum Light { DARK, DIM, BRIGHT }

const Doors := preload("res://scripts/rules/doors.gd")
const DIRS_8: Array[Vector2i] = [
	Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1),
	Vector2i(1, 1), Vector2i(1, -1), Vector2i(-1, 1), Vector2i(-1, -1)]
const DIRS_4: Array[Vector2i] = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]
## 암시야 거리 60피트 = 12칸(SRD 종족·몬스터 기본값).
const DARKVISION_TILES := 12

var size := Vector2i.ZERO
var _height := PackedInt32Array()
var _material: Array[String] = []
var _flags: Array[Dictionary] = []
var _surface: Array = []  # null 또는 {"id", "turns_left", "source", "dc"}
var _cloud: Array = []
## 표면이나 구름이 있는 칸 번호(라운드 끝 처리가 맵 전체를 훑지 않게 — layer_cells)
var _layered := {}
var _light := PackedInt32Array()
var _zones: Array[PackedStringArray] = []
## 칸 → 물체
var objects: Dictionary = {}
## 광원: {"id", "cell", "bright", "dim"} (반경은 칸, 원형 마스크)
var light_sources: Array[Dictionary] = []
## 빛을 내는 표면 칸(불 — 표면 데이터 light) → {"cell", "bright", "dim"}. set_surface가 고친다.
var lit_surfaces: Dictionary = {}
## 생물 → {"cell": 기준 칸(왼쪽 위), "size": 1 또는 2}
var _placement: Dictionary = {}
## 바뀐 칸 기록(표현 계층이 바뀐 곳만 다시 그리게 — 규칙 판정에는 쓰지 않는다): 칸 → Change 비트 묶음.
## 칸 데이터는 아래 set_* · place_object · remove_object로만 바꾼다(직접 고치면 화면이 모른다).
enum Change { HEIGHT = 1, MATERIAL = 2, FLAG = 4, SURFACE = 8, CLOUD = 16, LIGHT = 32, OBJECT = 64 }
var _changes: Dictionary = {}
## 생물 자리·칸 데이터가 바뀔 때마다 +1(걸어서 닿는 칸 기억 — reachable_from)
var _place_rev := 0
var _terrain_rev := 0
var _reach_cache := {}


func setup(w: int, h: int, material: String = "stone", light: int = Light.BRIGHT) -> Node:
	size = Vector2i(w, h)
	var n := w * h
	_step_v = PackedByteArray()  # 걸음 기억은 처음부터
	_cow = false
	_material = []  # 리허설이 같이 쓰던 배열을 지우지 않게 새 배열로
	_flags = []
	_zones = []
	_height.resize(n)
	_height.fill(0)
	_light.resize(n)
	_light.fill(light)
	_material.clear()
	_flags.clear()
	_surface.clear()
	_cloud.clear()
	_layered.clear()
	_zones.clear()
	for i in n:
		_material.append(material)
		_flags.append({})
		_surface.append(null)
		_cloud.append(null)
		_zones.append(PackedStringArray())
	objects.clear()
	light_sources.clear()
	lit_surfaces.clear()
	_placement.clear()
	_changes.clear()
	return self


## 글자 지도로 빠르게 만든다(테스트용). '#' 벽, '.' 바닥, 숫자 = 높이.
func setup_from_rows(rows: Array, material: String = "stone") -> Node:
	setup(rows[0].length(), rows.size(), material)
	for y in rows.size():
		for x in rows[y].length():
			var ch: String = rows[y][x]
			var c := Vector2i(x, y)
			if ch == "#":
				set_flag(c, "wall")
			elif ch.is_valid_int():
				set_height(c, ch.to_int())
	return self


# ---------- 칸 레이어 ----------

func in_bounds(c: Vector2i) -> bool:
	return c.x >= 0 and c.y >= 0 and c.x < size.x and c.y < size.y


func _i(c: Vector2i) -> int:
	return c.y * size.x + c.x


func height(c: Vector2i) -> int:
	return _height[_i(c)] if in_bounds(c) else 0


func set_height(c: Vector2i, h: int) -> void:
	if _height[_i(c)] != h:
		_height[_i(c)] = h
		_mark(c, Change.HEIGHT)


func material(c: Vector2i) -> String:
	return _material[_i(c)] if in_bounds(c) else ""


func set_material(c: Vector2i, m: String) -> void:
	if _material[_i(c)] != m:
		_own()
		_material[_i(c)] = m
		_mark(c, Change.MATERIAL)


func has_flag(c: Vector2i, f: String) -> bool:
	return in_bounds(c) and _flags[_i(c)].has(f)


func set_flag(c: Vector2i, f: String, on: bool = true) -> void:
	if _flags[_i(c)].has(f) == on:
		return
	_own()
	if on:
		_flags[_i(c)][f] = true
	else:
		_flags[_i(c)].erase(f)
	_mark(c, Change.FLAG)


func zones(c: Vector2i) -> PackedStringArray:
	return _zones[_i(c)] if in_bounds(c) else PackedStringArray()


func add_zone(c: Vector2i, zone: String) -> void:
	if not _zones[_i(c)].has(zone):
		_own()
		_zones[_i(c)].append(zone)


# ---------- 리허설 나눠 쓰기(렉 줄이기 2026-12-07) ----------
# 리허설(scripts/rules/rehearsal.gd)이 상태를 찍을 때 칸마다 사전·글자인 큰 배열(재질·플래그·구역)은 복사하지 않고 같이 쓴다.
# 찍은 뒤 처음 고칠 때 _own()이 새 복사본을 만들어 고친다(찍어 둔 원본은 그대로). 이 배열들은 이 파일의 set_*로만 고친다.
var _cow := false


func rehearsal_shared() -> PackedStringArray:
	return PackedStringArray(["_material", "_flags", "_zones"])


func rehearsal_volatile() -> PackedStringArray:
	return PackedStringArray(["_reach_cache"])  # 찍지 않고 되돌릴 때 비운다(기억일 뿐)


func rehearsal_hold() -> void:
	_cow = true


func _own() -> void:
	if not _cow:
		return
	_cow = false
	_material = _material.duplicate()
	_flags = _flags.duplicate(true)
	_zones = _zones.duplicate(true)


## 표면 인스턴스(없으면 null).
func surface(c: Vector2i) -> Variant:
	return _surface[_i(c)] if in_bounds(c) else null


func surface_id(c: Vector2i) -> String:
	var s: Variant = surface(c)
	return s["id"] if s != null else ""


func set_surface(c: Vector2i, inst: Variant) -> void:
	var i := _i(c)
	_surface[i] = inst
	_note_layer(i)
	_mark(c, Change.SURFACE)
	var lt: Dictionary = RulesDB.get_entry("surface", str(inst["id"])).get("light", {}) if inst != null else {}
	var had: Dictionary = lit_surfaces.get(c, {})
	if had.is_empty() and lt.is_empty() or not had.is_empty() and not lt.is_empty() and int(had["bright"]) == int(lt["bright"]):
		return
	var old_r: int = int(had.get("bright", 0)) + int(had.get("dim", 0))
	if lt.is_empty():
		lit_surfaces.erase(c)
	else:
		lit_surfaces[c] = {"cell": c, "bright": int(lt["bright"]), "dim": int(lt.get("dim", 0))}
	var r := maxi(old_r, int(lt.get("bright", 0)) + int(lt.get("dim", 0)))
	for y in range(c.y - r, c.y + r + 1):
		for x in range(c.x - r, c.x + r + 1):
			if in_bounds(Vector2i(x, y)):
				_mark(Vector2i(x, y), Change.LIGHT)  # 화면이 빛 단계를 다시 잰다


func cloud(c: Vector2i) -> Variant:
	return _cloud[_i(c)] if in_bounds(c) else null


func cloud_id(c: Vector2i) -> String:
	var s: Variant = cloud(c)
	return s["id"] if s != null else ""


func set_cloud(c: Vector2i, inst: Variant) -> void:
	var i := _i(c)
	_cloud[i] = inst
	_note_layer(i)
	_mark(c, Change.CLOUD)


func base_light(c: Vector2i) -> int:
	return _light[_i(c)] if in_bounds(c) else Light.DARK


func set_base_light(c: Vector2i, level: int) -> void:
	if _light[_i(c)] != level:
		_light[_i(c)] = level
		_mark(c, Change.LIGHT)


func _note_layer(i: int) -> void:
	if _surface[i] != null or _cloud[i] != null:
		_layered[i] = true
	else:
		_layered.erase(i)


## 표면이나 구름이 있는 칸(all_cells와 같은 줄 순서)
func layer_cells() -> Array[Vector2i]:
	var ids: Array = _layered.keys()
	ids.sort()
	var out: Array[Vector2i] = []
	for i: int in ids:
		out.append(Vector2i(i % size.x, i / size.x))
	return out


func all_cells() -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for y in size.y:
		for x in size.x:
			out.append(Vector2i(x, y))
	return out


# ---------- 물체 ----------

func place_object(c: Vector2i, obj: Dictionary) -> void:
	objects[c] = obj.duplicate(true)
	_mark(c, Change.OBJECT)


func object_at(c: Vector2i) -> Dictionary:
	return objects.get(c, {})


func remove_object(c: Vector2i) -> void:
	if objects.erase(c):
		_mark(c, Change.OBJECT)


func _mark(c: Vector2i, bit: int) -> void:
	_changes[c] = int(_changes.get(c, 0)) | bit
	_terrain_rev += 1
	if bit & (Change.HEIGHT | Change.FLAG | Change.SURFACE | Change.OBJECT | Change.MATERIAL) and not _step_v.is_empty():
		# 걸음 기억: 이 칸을 둘레(모서리·높이)로 보는 3×3 칸을 지운다
		for y in range(maxi(c.y - 1, 0), mini(c.y + 2, size.y)):
			for x in range(maxi(c.x - 1, 0), mini(c.x + 2, size.x)):
				_step_v[y * size.x + x] = 0


# ---------- 걸음 기억(렉 줄이기 2026-12-07) ----------
# 길찾기(find_path·path_costs·reachable_from)가 칸마다 부르는 can_step·_step_cost를 칸별로 기억한다.
# 칸 c의 8방향 걸음 가능(오르는 이·짐 무거움이 아닌 보통 걸음) 비트와 들어가는 비용(어려운 지형·표면, 높이 뺌).
# 칸이 바뀌면(_mark) 둘레 3×3을 지워 다음에 다시 잰다 — 결과는 기억 없이 잰 것과 같다(tests/test_big_map.gd).
var _step_v := PackedByteArray()  # 1 = 기억 있음
var _step_m := PackedByteArray()  # DIRS_8 순서 비트
var _step_c := PackedByteArray()  # 들어가는 비용(easy 아님, 높이 뺌)
const _DIR_BIT := [7, 3, 5, 1, -1, 0, 6, 2, 4]  # (d.y + 1) * 3 + (d.x + 1) → DIRS_8 번호


func _step_entry(i: int, c: Vector2i) -> void:
	if _step_v.size() != size.x * size.y:
		warm_steps()  # 처음엔 맵 전체를 한꺼번에(칸마다보다 훨씬 빠르다)
		return
	var m := 0
	for k in 8:
		if _can_step_raw(c, c + DIRS_8[k], false, false):
			m |= 1 << k
	_step_m[i] = m
	var cost := 2 if is_difficult(c) else 1
	if surface_id(c) != "":
		cost = maxi(cost, int(RulesDB.get_entry("surface", surface_id(c)).get("move_cost", 0)))
	_step_c[i] = clampi(cost, 0, 255)
	_step_v[i] = 1


## 걸음 기억을 맵 전체에 한꺼번에 채운다(맵 로딩 때 — 첫 길찾기가 칸마다 _step_entry를 부르며 멈칫하지 않게).
## 결과는 _step_entry를 칸마다 부른 것과 같다(tests/test_big_map.gd). 이미 채워진 칸은 그대로 둔다.
func warm_steps() -> void:
	var w := size.x
	var hgt := size.y
	var n := w * hgt
	if n == 0:
		return
	if _step_v.size() != n:
		_step_v.resize(n)
		_step_v.fill(0)
		_step_m.resize(n)
		_step_c.resize(n)
	var solid := PackedByteArray()  # blocks_movement
	solid.resize(n)
	var corner := PackedByteArray()  # _corner_blocks
	corner.resize(n)
	var climb := PackedByteArray()
	climb.resize(n)
	for i in n:
		var f: Dictionary = _flags[i]
		if f.is_empty():
			continue
		if f.has("wall") or f.has("impassable"):
			solid[i] = 1
			corner[i] = 1
		if f.has("climb"):
			climb[i] = 1
	for oc: Vector2i in objects:
		if in_bounds(oc) and (objects[oc] as Dictionary).get("blocks_movement", true):
			solid[oc.y * w + oc.x] = 1
	for y in hgt:
		for x in w:
			var i := y * w + x
			if _step_v[i] != 0:
				continue
			var m := 0
			var h0 := _height[i]
			for k in 8:
				var d: Vector2i = DIRS_8[k]
				var nx := x + d.x
				var ny := y + d.y
				if nx < 0 or ny < 0 or nx >= w or ny >= hgt:
					continue
				var ni := ny * w + nx
				if solid[ni] == 1:
					continue
				if d.x != 0 and d.y != 0:
					if corner[y * w + nx] == 1 or corner[ny * w + x] == 1:
						continue
				var dh := _height[ni] - h0
				if dh >= 2 and climb[i] == 0 and climb[ni] == 0:
					continue
				if dh <= -2:
					continue
				m |= 1 << k
			_step_m[i] = m
			var cost := 1
			var f: Dictionary = _flags[i]
			if not f.is_empty() and f.has("difficult"):
				cost = 2
			var sv: Variant = _surface[i]
			if sv != null and String(sv["id"]) != "":
				var se: Dictionary = RulesDB.get_entry("surface", sv["id"])
				if se.get("difficult", false):
					cost = 2
				cost = maxi(cost, int(se.get("move_cost", 0)))
			_step_c[i] = clampi(cost, 0, 255)
			_step_v[i] = 1


## 지난번 이후 바뀐 칸(칸 → Change 비트)을 돌려주고 비운다. 표현 계층(map_view.refresh)이 부른다.
func take_changes() -> Dictionary:
	var out := _changes
	_changes = {}
	return out


# ---------- 생물 배치 ----------

func place(creature: Node, cell: Vector2i, creature_size: int = 1) -> void:
	_placement[creature] = {"cell": cell, "size": creature_size}
	_place_rev += 1


func remove(creature: Node) -> void:
	_placement.erase(creature)
	_place_rev += 1


func cell_of(creature: Node) -> Vector2i:
	return _placement[creature]["cell"] if _placement.has(creature) else Vector2i(-1, -1)


func size_of(creature: Node) -> int:
	return _placement[creature]["size"] if _placement.has(creature) else 1


func creatures() -> Array:
	return _placement.keys()


## 맵에 놓인 생물인가(렉 줄이기 5차 — creatures().has()는 부를 때마다 배열을 새로 만들고 처음부터 찾았다)
func has_creature(creature: Variant) -> bool:
	return _placement.has(creature)


## 생물이 차지한 칸(큰 생물 2×2는 4칸).
func occupied_cells(creature: Node) -> Array[Vector2i]:
	return footprint(cell_of(creature), size_of(creature))


static func footprint(anchor: Vector2i, creature_size: int) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for dy in creature_size:
		for dx in creature_size:
			out.append(anchor + Vector2i(dx, dy))
	return out


## 칸의 산 생물(시체는 이동·자리를 막지 않는다 — changes.md 2026-11-30). with_dead면 산 생물이 없을 때 시체도.
func creature_at(c: Vector2i, with_dead: bool = false) -> Node:
	var corpse: Node = null
	for cr: Node in _placement.keys():
		if c in occupied_cells(cr):
			if not cr.dead:
				return cr
			if corpse == null:
				corpse = cr
	return corpse if with_dead else null


## 칸의 시체(죽은 생물 — 되살리기·시체 일으키기·전리품).
func corpse_at(c: Vector2i) -> Node:
	for cr: Node in _placement.keys():
		if cr.dead and c in occupied_cells(cr):
			return cr
	return null


## 생물을 옮긴다. on_leave_tile·on_enter_tile을 보낸다(강제 이동 포함).
func move_creature(creature: Node, to: Vector2i) -> void:
	var from := cell_of(creature)
	EventBus.on_leave_tile.emit(creature, from)
	_placement[creature]["cell"] = to
	_place_rev += 1
	for oc: Vector2i in occupied_cells(creature):
		if objects.has(oc) and objects[oc].has("door"):
			Doors.on_enter(self, oc)  # 잠기지 않은 닫힌 문은 들어서면 열린다(BG3 — doors.gd)
	EventBus.on_enter_tile.emit(creature, to)


# ---------- 거리 ----------

## 거리 = max(|dx|, |dy|)(3단계).
static func distance(a: Vector2i, b: Vector2i) -> int:
	return maxi(absi(a.x - b.x), absi(a.y - b.y))


## 두 생물 사이 거리. 큰 생물은 점유 칸 둘레 전체에서 센다(9단계 충돌 E).
func distance_between(a: Node, b: Node) -> int:
	var best := 1 << 30
	for ca in occupied_cells(a):
		for cb in occupied_cells(b):
			best = mini(best, distance(ca, cb))
	return best


# ---------- 이동 ----------

func blocks_movement(c: Vector2i) -> bool:
	if not in_bounds(c):
		return true
	if has_flag(c, "wall") or has_flag(c, "impassable"):
		return true
	return not object_at(c).is_empty() and object_at(c).get("blocks_movement", true)


## 한 칸 걸음이 가능한가(지형만, 생물은 보지 않는다).
## 대각선: 양옆 직교 칸 중 하나라도 벽·통행 불가면 불가(생물은 모서리로 치지 않는다).
## 높이: 1단계는 그냥 걷고, 2단계 이상 오르기는 오르기 지점에서만, 2단계 이상 내려가기는 불가
## (점프·낙하로만, changes.md 2026-11-22).
func can_step(from: Vector2i, to: Vector2i, climber: bool = false, no_climb: bool = false) -> bool:
	if not climber and not no_climb and in_bounds(from):
		var d0 := to - from
		if absi(d0.x) > 1 or absi(d0.y) > 1 or d0 == Vector2i.ZERO:
			return false
		var i := from.y * size.x + from.x
		if i >= _step_v.size() or _step_v[i] == 0:
			_step_entry(i, from)
		return (_step_m[i] >> int(_DIR_BIT[(d0.y + 1) * 3 + d0.x + 1])) & 1 == 1
	return _can_step_raw(from, to, climber, no_climb)


func _can_step_raw(from: Vector2i, to: Vector2i, climber: bool = false, no_climb: bool = false) -> bool:
	var d := to - from
	if absi(d.x) > 1 or absi(d.y) > 1 or d == Vector2i.ZERO:
		return false
	if blocks_movement(to):
		return false
	if d.x != 0 and d.y != 0:
		if _corner_blocks(from + Vector2i(d.x, 0)) or _corner_blocks(from + Vector2i(0, d.y)):
			return false
	var dh := height(to) - height(from)
	if climber and absi(dh) >= 2:
		return true  # 등반 속도(로그 2층 작업): 오르기 지점이 아니어도 오르내린다
	if dh >= 2:
		return not no_climb and (has_flag(from, "climb") or has_flag(to, "climb"))  # 짐 매우 무거움: 오르기 불가
	if dh <= -2:
		return false
	return true


func _corner_blocks(c: Vector2i) -> bool:
	return not in_bounds(c) or has_flag(c, "wall") or has_flag(c, "impassable")


## 들어가는 칸의 이동 비용. 어려운 지형 2배, 오르기는 높이 1단계마다 +1칸(3단계).
## mover가 질주한 턴에 능력 태그 dash_ignores_difficult(날랜 발)면 어려운 지형을 1배로.
func step_cost(from: Vector2i, to: Vector2i, mover: Node = null) -> int:
	return _step_cost(from, to, _ignores_difficult(mover) or _vine_walk(to, mover))


func _ignores_difficult(mover: Node) -> bool:
	return mover != null and ((mover.has_cap("dash_ignores_difficult") and mover.turn.get("dashed", false)) or mover.has_cap("ignore_difficult_terrain"))


## 덩굴 표면만은 걸림 없이(능력 태그 vine_walker)
func _vine_walk(to: Vector2i, mover: Node) -> bool:
	return mover != null and surface_id(to) in ["vines", "overgrowth"] and mover.has_cap("vine_walker")


func _step_cost(from: Vector2i, to: Vector2i, easy: bool) -> int:
	if not easy and in_bounds(to):
		var i := to.y * size.x + to.x
		if i >= _step_v.size() or _step_v[i] == 0:
			_step_entry(i, to)
		var dh0 := height(to) - height(from)
		return int(_step_c[i]) + (dh0 if dh0 >= 2 else 0)
	var cost := 2 if is_difficult(to) and not easy else 1
	if not easy and surface_id(to) != "":
		cost = maxi(cost, int(RulesDB.get_entry("surface", surface_id(to)).get("move_cost", 0)))  # 무성한 풀(식물 성장 — BG3 속도 1/4): 1칸 4
	var dh := height(to) - height(from)
	if dh >= 2:
		cost += dh
	return cost


func is_difficult(c: Vector2i) -> bool:
	if has_flag(c, "difficult"):
		return true
	var sid := surface_id(c)
	return sid != "" and RulesDB.get_entry("surface", sid).get("difficult", false)


## 큰 생물까지 한 걸음 가능한지(점유 칸 모두가 같은 방향으로 걸을 수 있어야 한다).
func can_step_sized(from_anchor: Vector2i, to_anchor: Vector2i, creature_size: int, mover: Node = null,
		ignore: Array = []) -> bool:
	var d := to_anchor - from_anchor
	var climber: bool = mover != null and mover.is_climber() and not mover.has_flag("no_climb")
	var no_climb: bool = mover != null and mover.has_flag("no_climb")
	for c in footprint(from_anchor, creature_size):
		if not can_step(c, c + d, climber, no_climb):
			return false
	for c in footprint(to_anchor, creature_size):
		var other := creature_at(c)
		if other != null and other != mover and not ignore.has(other):
			return false
	return true


## 시험용: true면 find_path가 빠른 판(_find_path_1)을 쓰지 않는다(같은 결과인지 비교)
var slow_paths := false


## 경로 탐색(A*). 결과: {"path": [칸...](출발 제외), "cost": int}. 길이 없으면 빈 Dictionary.
## max_cost를 넘는 길은 찾지 않는다(-1 = 제한 없음). 다른 생물 칸은 지나갈 수 없다(ignore로 예외).
## penalty: {칸: 추가 가중치} — AI가 위험한 표면을 돌아가게(실제 이동 비용 cost에는 넣지 않는다).
func find_path(mover: Node, to: Vector2i, max_cost: int = -1, ignore: Array = [], penalty: Dictionary = {}) -> Dictionary:
	var start := cell_of(mover)
	var sz := size_of(mover)
	if start == to:
		return {"path": [], "cost": 0}
	# 도착 칸이 막혔으면(벽·통행 막힘·막는 물체·맵 밖) 길이 없다 — 큰 맵에서 온 맵을 훑지 않게(결과는 훑은 것과 같다)
	for fc in footprint(to, sz):
		if blocks_movement(fc):
			return {}
	if sz == 1 and not slow_paths and not mover.is_climber() and not mover.has_flag("no_climb") and in_bounds(start):
		return _find_path_1(mover, start, to, max_cost, ignore, penalty)
	# 열린 목록 = 사전(칸 → 추정 비용, 넣은 순번) + 이진 힙(추정 비용, 순번). 같은 비용이면 먼저 넣은 칸
	# (옛 사전 훑기와 같은 순서 — 같은 비용의 길이 여럿일 때 고르는 길이 같다). 힙의 낡은 항목은 꺼낼 때 버린다.
	var open := {start: 0}
	var seq := {start: 0}
	var next_seq := 1
	var heap := _Heap.new()
	heap.push(0, 0, start)
	var came := {}
	var g := {start: 0}
	var wg := {start: 0}  # 가중 비용(실제 비용 + 위험 가중치)
	# 걷는 이 성질·생물 자리는 찾는 동안 그대로 — 한 번만 잰다(can_step_sized·step_cost와 같은 판단)
	var climber: bool = mover.is_climber() and not mover.has_flag("no_climb")
	var no_climb: bool = mover.has_flag("no_climb")
	var easy := _ignores_difficult(mover)
	var occ := {}  # 칸 → 그 칸을 차지한 첫 산 생물(creature_at과 같은 순서 — 시체는 막지 않는다)
	for cr: Node in _placement.keys():
		if cr.dead:
			continue
		for oc in occupied_cells(cr):
			if not occ.has(oc):
				occ[oc] = cr
	while not heap.empty():
		var top: Array = heap.pop()
		var cur: Vector2i = top[2]
		if not open.has(cur) or int(open[cur]) != int(top[0]) or int(seq[cur]) != int(top[1]):
			continue
		if cur == to:
			var path: Array[Vector2i] = []
			var c := cur
			while c != start:
				path.push_front(c)
				c = came[c]
			return {"path": path, "cost": g[to]}
		open.erase(cur)
		for d in DIRS_8:
			var nxt := cur + d
			var ok := true
			if sz == 1:
				ok = can_step(cur, nxt, climber, no_climb)
				if ok:
					var other: Node = occ.get(nxt)
					ok = other == null or other == mover or ignore.has(other)
			else:
				for c in footprint(cur, sz):
					if not can_step(c, c + d, climber, no_climb):
						ok = false
						break
				if ok:
					for c in footprint(nxt, sz):
						var other2: Node = occ.get(c)
						if other2 != null and other2 != mover and not ignore.has(other2):
							ok = false
							break
			if not ok:
				continue
			var cost: int = g[cur]
			if sz == 1:
				cost = maxi(cost, g[cur] + _step_cost(cur, nxt, easy))
			else:
				for c in footprint(nxt, sz):
					cost = maxi(cost, g[cur] + _step_cost(c - d, c, easy))
			if max_cost >= 0 and cost > max_cost:
				continue
			var wcost: int = int(wg[cur]) + (cost - int(g[cur])) + int(penalty.get(nxt, 0))
			if not wg.has(nxt) or wcost < int(wg[nxt]):
				g[nxt] = cost
				wg[nxt] = wcost
				came[nxt] = cur
				if not open.has(nxt):
					seq[nxt] = next_seq
					next_seq += 1
				open[nxt] = wcost + distance(nxt, to)
				heap.push(int(open[nxt]), int(seq[nxt]), nxt)
	return {}


## find_path의 보통 걸음 1칸 생물 판(렉 줄이기 3차 2026-12-07): 사전 대신 칸 번호 배열·64비트 열쇠 힙.
## 걷는 판단·비용·같은 비용일 때 고르는 순서(추정 비용 → 넣은 순번)·다시 여는 규칙까지 아래 일반 판과 똑같다(tests/test_big_map.gd).
func _find_path_1(mover: Node, start: Vector2i, to: Vector2i, max_cost: int, ignore: Array, penalty: Dictionary) -> Dictionary:
	var w := size.x
	var n := w * size.y
	if _step_v.size() != n:
		_step_entry(start.y * w + start.x, start)
	var easy := _ignores_difficult(mover)
	var blocked := PackedByteArray()  # 지나갈 수 없는 생물 칸
	blocked.resize(n)
	var seen_occ := {}
	for cr: Node in _placement.keys():
		if cr.dead:
			continue
		for oc in occupied_cells(cr):
			if seen_occ.has(oc) or not in_bounds(oc):
				continue
			seen_occ[oc] = true
			if cr != mover and not ignore.has(cr):
				blocked[oc.y * w + oc.x] = 1
	var g := PackedInt32Array()
	g.resize(n)
	var wg := PackedInt32Array()
	wg.resize(n)
	wg.fill(-1)
	var came := PackedInt32Array()
	came.resize(n)
	var open_f := PackedInt32Array()  # -1 = 열린 목록에 없음
	open_f.resize(n)
	open_f.fill(-1)
	var seq := PackedInt32Array()
	seq.resize(n)
	var has_pen := not penalty.is_empty()
	var si := start.y * w + start.x
	var ti := to.y * w + to.x
	wg[si] = 0
	open_f[si] = 0
	var heap := _Heap64.new()
	heap.push(0, si)
	var next_seq := 1
	var dxs := PackedInt32Array([1, -1, 0, 0, 1, 1, -1, -1])
	var dys := PackedInt32Array([0, 0, 1, -1, 1, -1, 1, -1])
	while heap.size > 0:
		var key := heap.pop()
		var cur := heap.out_i
		var cf := key >> 31
		if open_f[cur] != cf or seq[cur] != (key & 0x7fffffff):
			continue
		if cur == ti:
			var path: Array[Vector2i] = []
			var c := cur
			while c != si:
				path.push_front(Vector2i(c % w, c / w))
				c = came[c]
			return {"path": path, "cost": g[ti]}
		open_f[cur] = -1
		if _step_v[cur] == 0:
			_step_entry(cur, Vector2i(cur % w, cur / w))
		var m := _step_m[cur]
		if m == 0:
			continue
		var cx := cur % w
		var cy := cur / w
		var gc := g[cur]
		var hc := _height[cur]
		for k in 8:
			if (m >> k) & 1 == 0:
				continue
			var nx := cx + dxs[k]
			var ny := cy + dys[k]
			var ni := ny * w + nx
			if blocked[ni] == 1:
				continue
			var cost: int
			if easy:
				cost = gc + _step_cost(Vector2i(cx, cy), Vector2i(nx, ny), true)
			else:
				if _step_v[ni] == 0:
					_step_entry(ni, Vector2i(nx, ny))
				var dh := _height[ni] - hc
				cost = gc + int(_step_c[ni]) + (dh if dh >= 2 else 0)
			if max_cost >= 0 and cost > max_cost:
				continue
			var wcost := wg[cur] + (cost - gc)
			if has_pen:
				wcost += int(penalty.get(Vector2i(nx, ny), 0))
			if wg[ni] < 0 or wcost < wg[ni]:
				g[ni] = cost
				wg[ni] = wcost
				came[ni] = cur
				if open_f[ni] < 0:
					seq[ni] = next_seq
					next_seq += 1
				var f := wcost + maxi(absi(nx - to.x), absi(ny - to.y))
				open_f[ni] = f
				heap.push((f << 31) | seq[ni], ni)
	return {}


## 한 번의 다익스트라로 mover 자리에서 모든 칸까지의 길(렉 줄이기 2026-12-07 — AI가 후보 칸마다 find_path를 돌리던 것).
## 걸음 판단·비용·위험 가중치(penalty)·비용 상한(max_cost)은 find_path와 같다. 결과 {"g": 칸 → 실제 비용, "came": 칸 → 앞 칸}.
## 칸 n까지의 길 = path_to(결과, n). g에 없는 칸은 find_path(mover, n, max_cost, ignore, penalty)도 길이 없다.
## goals(칸 → true)를 주면 그 칸들이 다 정해지는 대로 멈춘다(닿지 않는 목표가 있으면 끝까지 훑으니 reachable_from으로 먼저 거른다).
func path_costs(mover: Node, ignore: Array = [], penalty: Dictionary = {}, max_cost: int = -1, goals: Dictionary = {}) -> Dictionary:
	var start := cell_of(mover)
	var sz := size_of(mover)
	var climber: bool = mover.is_climber() and not mover.has_flag("no_climb")
	var no_climb: bool = mover.has_flag("no_climb")
	var easy := _ignores_difficult(mover)
	var occ := {}
	for cr: Node in _placement.keys():
		if cr.dead:
			continue
		for oc in occupied_cells(cr):
			if not occ.has(oc):
				occ[oc] = cr
	var g := {start: 0}
	var wg := {start: 0}
	var came := {}
	var done := {}
	var heap := _Heap.new()
	var next_seq := 1
	var left := goals.size()
	heap.push(0, 0, start)
	while not heap.empty():
		var top: Array = heap.pop()
		var cur: Vector2i = top[2]
		if done.has(cur) or int(wg[cur]) != int(top[0]):
			continue
		done[cur] = true
		if goals.has(cur):
			left -= 1
			if left <= 0:
				break
		for d in DIRS_8:
			var nxt := cur + d
			if done.has(nxt):
				continue
			var ok := true
			if sz == 1:
				ok = can_step(cur, nxt, climber, no_climb)
				if ok:
					var other: Node = occ.get(nxt)
					ok = other == null or other == mover or ignore.has(other)
			else:
				for c in footprint(cur, sz):
					if not can_step(c, c + d, climber, no_climb):
						ok = false
						break
				if ok:
					for c in footprint(nxt, sz):
						var other2: Node = occ.get(c)
						if other2 != null and other2 != mover and not ignore.has(other2):
							ok = false
							break
			if not ok:
				continue
			var cost: int = g[cur]
			if sz == 1:
				cost = maxi(cost, g[cur] + _step_cost(cur, nxt, easy))
			else:
				for c in footprint(nxt, sz):
					cost = maxi(cost, g[cur] + _step_cost(c - d, c, easy))
			if max_cost >= 0 and cost > max_cost:
				continue
			var wcost: int = int(wg[cur]) + (cost - int(g[cur])) + int(penalty.get(nxt, 0))
			if not wg.has(nxt) or wcost < int(wg[nxt]):
				g[nxt] = cost
				wg[nxt] = wcost
				came[nxt] = cur
				heap.push(wcost, next_seq, nxt)
				next_seq += 1
	return {"g": g, "came": came}


## path_costs 결과에서 칸 to까지의 길(find_path와 같은 모양 {"path", "cost"} — 없으면 빈 사전)
static func path_to(pc: Dictionary, to: Vector2i) -> Dictionary:
	var g: Dictionary = pc["g"]
	if not g.has(to):
		return {}
	var came: Dictionary = pc["came"]
	var path: Array[Vector2i] = []
	var c := to
	while came.has(c):
		path.push_front(c)
		c = came[c]
	return {"path": path, "cost": int(g[to])}


## 걸어서 닿는 칸(비용 제한 없음): find_path(mover, 칸, -1, ignore)가 길을 찾는 칸과 같다(같은 걸음 판단 — 칸 하나를 한 번만 훑는 넓히기).
## 큰 맵에서 닿지 않는 목표마다 find_path가 온 맵을 훑지 않게 먼저 거른다(AI 다가가기).
## 같은 생물·같은 자리·같은 무시 목록이고 그 뒤 생물 자리·칸 데이터가 그대로면 지난 결과를 돌려준다(읽기만 할 것).
func reachable_from(mover: Node, ignore: Array = []) -> Dictionary:
	var start := cell_of(mover)
	var sz := size_of(mover)
	var climber: bool = mover.is_climber() and not mover.has_flag("no_climb")
	var no_climb: bool = mover.has_flag("no_climb")
	var ids: Array = ignore.map(func(o: Object) -> int: return o.get_instance_id())
	ids.sort()
	var dead_n := 0  # 죽으면 자리가 비므로(시체는 막지 않는다) 죽은 수도 열쇠에
	for cr: Node in _placement.keys():
		if cr.dead:
			dead_n += 1
	var key := [mover.get_instance_id(), start, sz, climber, no_climb, ids, _place_rev, _terrain_rev, dead_n]
	if _reach_cache.has(key):
		return _reach_cache[key]
	var occ := {}
	for cr: Node in _placement.keys():
		if cr.dead:
			continue
		for oc in occupied_cells(cr):
			if not occ.has(oc):
				occ[oc] = cr
	var seen := {start: true}
	var queue: Array[Vector2i] = [start]
	var head := 0
	while head < queue.size():
		var cur: Vector2i = queue[head]
		head += 1
		for d in DIRS_8:
			var nxt := cur + d
			if seen.has(nxt):
				continue
			var ok := true
			for c in footprint(cur, sz):
				if not can_step(c, c + d, climber, no_climb):
					ok = false
					break
			if ok:
				for c in footprint(nxt, sz):
					var other: Node = occ.get(c)
					if other != null and other != mover and not ignore.has(other):
						ok = false
						break
			if ok:
				seen[nxt] = true
				queue.append(nxt)
	if _reach_cache.size() > 32:
		_reach_cache.clear()
	_reach_cache[key] = seen
	return seen


## 길찾기 열린 목록 힙(칸 번호판): 열쇠 = 추정 비용 << 31 | 순번, 작은 것부터. pop은 열쇠를 돌려주고 칸 번호는 out_i에.
class _Heap64:
	var k := PackedInt64Array()
	var v := PackedInt32Array()
	var size := 0
	var out_i := 0

	func push(key: int, idx: int) -> void:
		var i := size
		size += 1
		if k.size() < size:
			k.resize(maxi(64, size * 2))
			v.resize(k.size())
		while i > 0:
			var p := (i - 1) >> 1
			if k[p] <= key:
				break
			k[i] = k[p]
			v[i] = v[p]
			i = p
		k[i] = key
		v[i] = idx

	func pop() -> int:
		var top := k[0]
		out_i = v[0]
		size -= 1
		if size > 0:
			var key := k[size]
			var idx := v[size]
			var i := 0
			while true:
				var l := i * 2 + 1
				if l >= size:
					break
				var r := l + 1
				if r < size and k[r] < k[l]:
					l = r
				if k[l] >= key:
					break
				k[i] = k[l]
				v[i] = v[l]
				i = l
			k[i] = key
			v[i] = idx
		return top


## 길찾기 열린 목록 힙: (비용, 순번) 작은 것부터
class _Heap:
	var f := PackedInt32Array()
	var s := PackedInt32Array()
	var c: Array[Vector2i] = []

	func empty() -> bool:
		return f.is_empty()

	func _less(i: int, j: int) -> bool:
		return f[i] < f[j] or (f[i] == f[j] and s[i] < s[j])

	func _swap(i: int, j: int) -> void:
		var tf := f[i]
		f[i] = f[j]
		f[j] = tf
		var ts := s[i]
		s[i] = s[j]
		s[j] = ts
		var tc := c[i]
		c[i] = c[j]
		c[j] = tc

	func push(fv: int, sv: int, cv: Vector2i) -> void:
		f.append(fv)
		s.append(sv)
		c.append(cv)
		var i := f.size() - 1
		while i > 0:
			var p := (i - 1) / 2
			if not _less(i, p):
				break
			_swap(i, p)
			i = p

	func pop() -> Array:
		var out := [f[0], s[0], c[0]]
		var last := f.size() - 1
		_swap(0, last)
		f.resize(last)
		s.resize(last)
		c.resize(last)
		var i := 0
		while true:
			var l := i * 2 + 1
			var r := l + 1
			var m := i
			if l < last and _less(l, m):
				m = l
			if r < last and _less(r, m):
				m = r
			if m == i:
				break
			_swap(i, m)
			i = m
		return out


# ---------- 시야 ----------

## 두 칸 사이를 지나는 칸(양 끝 제외). 선이 칸 모서리를 정확히 지나면 양옆 두 칸을 짝으로 넣는다.
## 결과 항목: Vector2i 또는 [Vector2i, Vector2i](모서리 짝)
static func line_between(a: Vector2i, b: Vector2i) -> Array:
	var out: Array = []
	var dx := b.x - a.x
	var dy := b.y - a.y
	var nx := absi(dx)
	var ny := absi(dy)
	var sx := signi(dx)
	var sy := signi(dy)
	var p := a
	var ix := 0
	var iy := 0
	while ix < nx or iy < ny:
		var decision := (1 + 2 * ix) * ny - (1 + 2 * iy) * nx
		if decision == 0:
			out.append([p + Vector2i(sx, 0), p + Vector2i(0, sy)])
			p += Vector2i(sx, sy)
			ix += 1
			iy += 1
		elif decision < 0:
			p += Vector2i(sx, 0)
			ix += 1
		else:
			p += Vector2i(0, sy)
			iy += 1
		if p != b:
			out.append(p)
	return out


func _blocks_sight(c: Vector2i, walls_only: bool, through_magic_dark: bool = false) -> bool:
	if not in_bounds(c) or has_flag(c, "wall") or has_flag(c, "blocks_sight"):
		return true
	if walls_only:
		return false
	var cid := cloud_id(c)
	if cid == "":
		return false
	var cdef := RulesDB.get_entry("surface", cid)
	if through_magic_dark and dark_sight_cloud(cdef):
		return false  # 악마의 시야: 마법 어둠·안개 구름은 시야를 끊지 않는다
	return cdef.get("blocks_sight", false)


## 시야선: 사이에 벽·시야 차단 칸, 시야를 끊는 구름이 없는가. 높이는 막지 않는다(changes.md).
## 모서리 짝은 둘 다 막혀야 막힌다. walls_only면 구름은 보지 않는다(범위 판정용).
## through_magic_dark: 마법 어둠 구름은 막지 않는다(악마의 시야로 보는 관찰자 — can_see).
func has_line_of_sight(a: Vector2i, b: Vector2i, walls_only: bool = false, through_magic_dark: bool = false) -> bool:
	for item: Variant in line_between(a, b):
		if item is Array:
			if _blocks_sight(item[0], walls_only, through_magic_dark) and _blocks_sight(item[1], walls_only, through_magic_dark):
				return false
		elif _blocks_sight(item, walls_only, through_magic_dark):
			return false
	return true


# ---------- 빛·가려짐 ----------

## 칸의 빛 단계: 기본 빛과 광원(원형 마스크, 시야선이 닿는 칸) 중 밝은 쪽. 마법 어둠은 늘 어둠.
## los(광원 칸, 칸) → bool: 그림 쪽이 기억해 둔 시야선을 쓸 때(LightField.Sight). 없으면 그 자리에서 잰다
func light_at(c: Vector2i, los := Callable()) -> int:
	if cloud_id(c) != "" and RulesDB.get_entry("surface", cloud_id(c)).get("ignores_darkvision", false):
		return Light.DARK
	var level := base_light(c)
	for src in light_sources + lit_surfaces.values() if not lit_surfaces.is_empty() else light_sources:
		if level == Light.BRIGHT:
			break
		if src.get("off", false):
			continue  # 꺼진 광원(소마법·장치 연결 — 2026-12-18)
		var src_cell: Vector2i = cell_of(src["creature"]) if src.get("creature") != null and _placement.has(src["creature"]) else src["cell"]
		var d: Vector2i = c - src_cell
		var r2 := d.x * d.x + d.y * d.y
		var bright: int = src["bright"]
		var dim: int = bright + int(src.get("dim", 0))
		if r2 <= bright * bright + bright and (los.call(src_cell, c) if los.is_valid() else has_line_of_sight(src_cell, c, true)):
			level = Light.BRIGHT
		elif r2 <= dim * dim + dim and (los.call(src_cell, c) if los.is_valid() else has_line_of_sight(src_cell, c, true)):
			level = maxi(level, Light.DIM)
	return level


## 관찰자가 칸을 볼 때의 가려짐: 0 없음, 1 가볍게, 2 심하게(4단계 빛, SRD Obscured).
## 암시야는 12칸 안에서 가려짐을 한 단계 낮춘다(마법 어둠 제외).
func obscurity_for(observer: Node, c: Vector2i) -> int:
	var cid := cloud_id(c)
	var cdef: Dictionary = RulesDB.get_entry("surface", cid) if cid != "" else {}
	var dv: int = observer.darkvision_tiles if observer.darkvision_tiles > 0 else DARKVISION_TILES
	if dark_sight_cloud(cdef) and sees_magical_darkness(observer):
		return 0 if distance(cell_of(observer), c) <= dv else 1  # 악마의 시야(BG3, B20): 마법 어둠·안개 속도 거리 안이면 그대로, 밖은 가볍게 가려짐
	if cdef.get("ignores_darkvision", false):
		return 2
	var level := 0
	match light_at(c):
		Light.DARK:
			level = 2
		Light.DIM:
			level = 1
	if level > 0 and observer.senses.has("darkvision") and distance(cell_of(observer), c) <= dv:
		level -= 1
	match cdef.get("obscurity", ""):
		"heavy":
			level = 2
		"light":
			level = maxi(level, 1)
	return level


## 악마의 시야가 꿰뚫는 구름(마법 어둠 ignores_darkvision·표면 데이터 devils_sight — BG3 안개 구름).
static func dark_sight_cloud(cdef: Dictionary) -> bool:
	return cdef.get("ignores_darkvision", false) or cdef.get("devils_sight", false)


## 마법 어둠을 보는가(능력 태그 see_magical_darkness — 악마의 시야, BG3). 거리는 그 생물의 암시야 거리.
static func sees_magical_darkness(observer: Node) -> bool:
	return observer.has_method("has_cap") and observer.has_cap("see_magical_darkness")


## 관찰자가 생물을 볼 수 있는가: 실명이 아니고, 시야선이 있고, 대상이 심하게 가려지지 않았다.
## 투명 상태는 여기서 보지 않는다(상태 수정치가 따로 처리).
func can_see(observer: Node, target: Node) -> bool:
	if observer.has_condition("blinded"):
		return false
	var from := cell_of(observer)
	if cloud_id(from) != "" and RulesDB.get_entry("surface", cloud_id(from)).get("obscurity", "") == "heavy" \
			and not (dark_sight_cloud(RulesDB.get_entry("surface", cloud_id(from))) and sees_magical_darkness(observer)):
		return false  # 심하게 가려진 곳 안에서는 밖을 볼 수 없다(마법 어둠 속 악마의 시야는 예외)
	var dark_sight := sees_magical_darkness(observer)
	for c in occupied_cells(target):
		if has_line_of_sight(from, c, false, dark_sight) and obscurity_for(observer, c) < 2:
			return true
	return false


# ---------- 판정 연결 ----------

## 생물의 높이 = 칸 높이 + 고도(비행·부양).
func elevation(c: Node) -> int:
	return height(cell_of(c)) + int(c.altitude)


## Resolver.attack에 넘길 상황(ctx)을 격자에서 계산한다.
## 거리, 높이 차, 볼 수 없는 대상·공격자(SRD Unseen Attackers and Targets), 공포 원인 시야.
func attack_context(attacker: Node, target: Node) -> Dictionary:
	var ctx := {"distance_tiles": distance_between(attacker, target),
		"height_diff": elevation(attacker) - elevation(target),
		"advantage": [], "disadvantage": []}
	if not can_see(attacker, target):
		ctx["disadvantage"].append("보이지 않는 대상")
	if not can_see(target, attacker):
		ctx["advantage"].append("대상이 공격자를 못 봄")
	var fear: Dictionary = attacker.condition_instance("frightened")
	if not fear.is_empty() and fear["source"] is Node and _placement.has(fear["source"]):
		ctx["source_in_sight"] = can_see(attacker, fear["source"])
	return ctx


## 사거리: 낮은 대상에게 높이 1단계마다 +1칸(4단계 높은 곳). 공격자 높이는 명중 ±2와 같게 고도(비행·부양)까지(2026-12-05).
func effective_range(attacker: Node, target_cell: Vector2i, base_range: int) -> int:
	return base_range + maxi(elevation(attacker) - height(target_cell), 0)


func in_range(attacker: Node, target: Node, base_range: int) -> bool:
	return distance_between(attacker, target) <= effective_range(attacker, cell_of(target), base_range)
