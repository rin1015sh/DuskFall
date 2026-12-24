extends RefCounted
## 맵 장치 2(2026-12-19 사용자 — '엔진 추가도 같이', 결정 기록 docs/rules/changes/4_environment.md):
##   장치 연결(devices.gd apply_link)에 셋을 더한다. 켜질 때만 움직인다(끄기는 아무것도 하지 않음 — 쏟은 물은 주워 담지 못한다).
##     {"surface": "<표면 id>", "cell": [x, y], "radius": N} — 쏟기: 수문·물탱크·기름 홈통. 원형 마스크로 표면을 깐다(SurfaceSystem — 반응 연쇄 그대로).
##     {"roll": "<물체 id>"} — 굴러가는 바위: 그 물체의 "roll" {"dir": [dx, dy], "max": 칸, "damage", "damage_type", "save", "dc"}대로 굴린다.
##     {"collapse": "<무너짐 id>"} — 맵 "collapses"의 그 항목을 무너뜨린다.
##   물체 "on_break": [연결…] — 부서지면 연결을 켠다(SurfaceSystem.break_object — 쐐기를 쏘면 바위가 구르고, 받침을 부수면 다리가 무너진다).
##
##   굴러가는 바위(BG3식): 한 칸씩 dir로. 벽·통행 불가·더 높은 칸(오르막)·맵 끝에서 멈추고, 내리막은 그대로 굴러간다(낙하 없음 — 바위는 땅을 탄다).
##   길을 막는 물체에 부딪히면 그 칸에 피해를 주고(통이면 깨진다 — 기름·화약 연쇄) 멈춘다. 대각선은 벽 모서리를 못 지난다.
##   지나는 칸의 생물: 내성(save·dc) — 실패면 피해 전부 + 넘어짐, 성공이면 절반. 거대(huge·gargantuan) 생물에 부딪히면 그 앞에서 멈춘다.
##   멈춘 칸에 바위가 다시 놓인다("roll"을 뗀 채 — 한 번만 구른다). 굴린 이는 모른다(중립을 쳐도 적대로 돌리지 않음 — 기름통·조각 폭발과 같음).
##
##   무너지는 바닥(맵 "collapses": [{"id", "cells": [[x, y]…], "drop": 단계, "max_kg"?, "surface"?, "done"?}]):
##     max_kg가 있으면 그 칸들 위 생물·물체 무게 합이 넘을 때 무너진다(썩은 바닥·낡은 다리 — Plates.update가 부를 때마다 잰다).
##     무너지면 칸 높이가 drop만큼 내려가고(0 아래로는 아님), 위에 있던 생물은 drop 단계 낙하(Physics.fall), surface가 있으면 그 표면을 깐다.
##     "below": [dx, dy](2026-12-24 — 건물 위층): 그 칸이 뚫려 못 지나가게 되고, 위의 생물은 (칸 + below)의 아래층에 떨어진다(그 자리가 막혔으면 가장 가까운 빈칸). 낙하 피해는 drop 단계.
##     한 번 무너지면 done — 저장된다(world["collapses"]), 불러오면 restore가 높이를 다시 내린다(맵은 JSON에서 새로 지으므로).

const Area := preload("res://scripts/rules/area.gd")
const Resolver := preload("res://scripts/rules/resolver.gd")
const Physics := preload("res://scripts/rules/physics.gd")
const BIG := ["huge", "gargantuan"]
const DEFAULT_KG := 75.0


static func apply_link(world: Dictionary, link: Dictionary, on: bool) -> String:
	if not on:
		return ""
	if link.has("surface"):
		return spill(world, str(link["surface"]), Vector2i(int(link["cell"][0]), int(link["cell"][1])), int(link.get("radius", 1)))
	if link.has("roll"):
		return roll(world, str(link["roll"]))
	if link.has("collapse"):
		return collapse(world, str(link["collapse"]))
	return ""


# ---------- 쏟기 ----------

static func spill(world: Dictionary, id: String, at: Vector2i, radius: int) -> String:
	var surfaces: Variant = world.get("surfaces")
	if surfaces == null:
		return ""
	var cells: Array = Area.circle(world["grid"], at, radius)
	surfaces.place_surface(cells, id)
	if id == "fire":
		Dice.log_text("불이 붙었다(%d칸)" % cells.size())
		return "불이 붙었다"
	Dice.log_text("%s이(가) 쏟아졌다(%d칸)" % [id, cells.size()])
	return "쏟아졌다"


# ---------- 굴러가는 바위 ----------

static func find_object(grid: Node, id: String) -> Vector2i:
	for cell: Vector2i in grid.objects:
		if str(grid.objects[cell].get("id", "")) == id:
			return cell
	return Vector2i(-1, -1)


## 굴린 결과 {"from", "to", "hit": [생물…]}. 이미 굴렀거나 없으면 빈 사전(연결 글은 "").
static func roll_at(world: Dictionary, id: String) -> Dictionary:
	var grid: Node = world["grid"]
	var start := find_object(grid, id)
	if start.x < 0:
		return {}
	var obj: Dictionary = grid.object_at(start)
	if not obj.has("roll"):
		return {}
	var spec: Dictionary = obj["roll"]
	var dir := Vector2i(int(spec["dir"][0]), int(spec["dir"][1]))
	var rest := obj.duplicate(true)
	rest.erase("roll")
	if rest.has("art_rolled"):
		rest["art"] = rest["art_rolled"]
	grid.remove_object(start)
	var pos := start
	var hit: Array = []
	var dmg_roll: Dictionary = Dice.roll(str(spec.get("damage", "3d6")), "굴러가는 바위")
	var amount := int(dmg_roll["total"])
	var dtype := str(spec.get("damage_type", "bludgeoning"))
	for _i in int(spec.get("max", 12)):
		var nxt := pos + dir
		if not grid.in_bounds(nxt) or grid.has_flag(nxt, "wall") or grid.has_flag(nxt, "impassable"):
			break
		if dir.x != 0 and dir.y != 0 and (grid.blocks_movement(pos + Vector2i(dir.x, 0)) or grid.blocks_movement(pos + Vector2i(0, dir.y))):
			break  # 벽 모서리 대각선 통과 불가
		if grid.height(nxt) > grid.height(pos):
			break  # 오르막
		var o2: Dictionary = grid.object_at(nxt)
		if not o2.is_empty() and o2.get("blocks_movement", true):
			if world.get("surfaces") != null:
				world["surfaces"].tile_damage([nxt], dtype, amount)  # 통이면 깨진다
			break
		var c: Node = grid.creature_at(nxt)
		if c != null and not c.dead:
			_crush(c, spec, amount, dtype)
			hit.append(c)
			if str(c.get("size")) in BIG:
				break
		pos = nxt
	if grid.creature_at(pos) != null and pos != start:
		pos -= dir  # 생물 위에 멈추지 않는다(지나간 자리 바로 앞)
	grid.place_object(pos, rest)
	var hit_cells: Array = []
	for c: Node in hit:
		hit_cells.append(grid.cell_of(c))
	EventBus.on_contraption.emit({"kind": "roll", "from": start, "to": pos, "art": str(rest.get("art", "")), "hit_cells": hit_cells})
	Dice.log_text("바위가 굴렀다 — %d칸, %d명" % [maxi(absi(pos.x - start.x), absi(pos.y - start.y)), hit.size()])
	return {"from": start, "to": pos, "hit": hit}


## 굴러갈 칸 미리 보기(생물은 보지 않음 — AI·미리보기용). 바위가 없거나 이미 굴렀으면 빈 배열.
static func roll_path(grid: Node, id: String) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	var pos := find_object(grid, id)
	if pos.x < 0 or not grid.object_at(pos).has("roll"):
		return out
	var spec: Dictionary = grid.object_at(pos)["roll"]
	var dir := Vector2i(int(spec["dir"][0]), int(spec["dir"][1]))
	for _i in int(spec.get("max", 12)):
		var nxt := pos + dir
		if not grid.in_bounds(nxt) or grid.has_flag(nxt, "wall") or grid.has_flag(nxt, "impassable") or grid.height(nxt) > grid.height(pos):
			break
		if dir.x != 0 and dir.y != 0 and (grid.blocks_movement(pos + Vector2i(dir.x, 0)) or grid.blocks_movement(pos + Vector2i(0, dir.y))):
			break
		var o2: Dictionary = grid.object_at(nxt)
		if not o2.is_empty() and o2.get("blocks_movement", true):
			break
		out.append(nxt)
		pos = nxt
	return out


static func roll(world: Dictionary, id: String) -> String:
	var r := roll_at(world, id)
	return "" if r.is_empty() else "바위가 굴러간다"


static func _crush(c: Node, spec: Dictionary, amount: int, dtype: String) -> void:
	var mult := 1.0
	var failed := true
	if spec.has("save"):
		var s := Resolver.saving_throw(c, str(spec["save"]), int(spec.get("dc", 13)))
		if s["success"]:
			mult = 0.5
			failed = false
	Resolver.apply_damage(c, [{"amount": amount, "damage_type": dtype, "multiplier": mult}], {"in_combat": not EventBus.realtime})
	if failed and not c.dead:
		c.apply_condition("prone", -1)


# ---------- 무너지는 바닥 ----------

static func _entry(world: Dictionary, id: String) -> Dictionary:
	for e: Dictionary in world.get("collapses", []):
		if str(e.get("id", "")) == id:
			return e
	return {}


static func _cells(e: Dictionary) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for p: Array in e.get("cells", []):
		out.append(Vector2i(int(p[0]), int(p[1])))
	return out


static func collapse(world: Dictionary, id: String) -> String:
	var e := _entry(world, id)
	if e.is_empty() or e.get("done", false):
		return ""
	var grid: Node = world["grid"]
	e["done"] = true
	if e.has("below"):
		_open_hole(world, e)
		return "무너졌다"
	var before := {}
	for cell in _cells(e):
		before[cell] = grid.height(cell) if grid.in_bounds(cell) else 0
	_lower(grid, e)
	if e.has("surface") and world.get("surfaces") != null:
		world["surfaces"].place_surface(_cells(e), str(e["surface"]))
	EventBus.on_contraption.emit({"kind": "collapse", "cells": _cells(e), "drop": int(e.get("drop", 1))})
	for cell in _cells(e):
		var c: Node = grid.creature_at(cell)
		var fell: int = int(before[cell]) - int(grid.height(cell))  # 칸마다 실제로 내려간 만큼(0 아래로는 안 내려감)
		if c != null and not c.dead and fell > 0:
			Physics.fall(c, fell, str(grid.surface(cell).get("id", "")) if grid.surface(cell) is Dictionary else "")
	Dice.log_text("바닥이 무너졌다")
	return "무너졌다"


## 위층 바닥이 뚫린다: 칸은 막히고 위의 생물은 아래층으로
static func _open_hole(world: Dictionary, e: Dictionary) -> void:
	var grid: Node = world["grid"]
	var cells := _cells(e)
	var fallen: Array = []
	for c: Node in grid.creatures():
		if not c.dead and not c.has_flag("flying") and grid.cell_of(c) in cells:
			fallen.append(c)
	EventBus.on_contraption.emit({"kind": "hole", "id": e["id"], "cells": cells, "drop": int(e["drop"])})
	var off := Vector2i(int(e["below"][0]), int(e["below"][1]))
	for c: Node in fallen:
		var to: Vector2i = grid.cell_of(c) + off
		for r in 8:
			var spot := Vector2i(-1, -1)
			for y in range(-r, r + 1):
				for x in range(-r, r + 1):
					if spot.x < 0 and maxi(absi(x), absi(y)) == r and grid.in_bounds(to + Vector2i(x, y)) and grid.creature_at(to + Vector2i(x, y)) == null \
							and not grid.has_flag(to + Vector2i(x, y), "wall") and not grid.has_flag(to + Vector2i(x, y), "impassable") and not bool(grid.object_at(to + Vector2i(x, y)).get("blocks_movement", false)):
						spot = to + Vector2i(x, y)
			if spot.x >= 0:
				grid.move_creature(c, spot)
				Physics.fall(c, int(e["drop"]))
				break
	_lower(grid, e)
	Dice.log_text("바닥이 무너졌다")


static func _lower(grid: Node, e: Dictionary) -> void:
	if e.has("below"):
		for cell in _cells(e):
			if grid.in_bounds(cell):
				var holes: Dictionary = grid.get_meta("holes", {})  # 그림(terrain_ruin)이 이 칸 땅을 그리지 않는다
				holes[cell] = true
				grid.set_meta("holes", holes)
				grid.set_flag(cell, "impassable")
		return
	var drop := int(e.get("drop", 1))
	for cell in _cells(e):
		if grid.in_bounds(cell):
			grid.set_height(cell, maxi(0, grid.height(cell) - drop))


## 무게 재기(Plates.update가 부른다): max_kg를 넘은 것을 무너뜨린다. 결과 글 목록.
static func update(world: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var grid: Node = world.get("grid")
	if grid == null:
		return out
	for e: Dictionary in world.get("collapses", []):
		if e.get("done", false) or not e.has("max_kg"):
			continue
		var kg := 0.0
		for cell in _cells(e):
			var c: Node = grid.creature_at(cell, true)
			if c != null:
				var w: Variant = c.get("weight_kg")
				kg += float(w) if w != null and float(w) > 0.0 else DEFAULT_KG
			kg += load("res://scripts/rules/plates.gd").object_kg(grid.object_at(cell))
		if kg > float(e["max_kg"]):
			out.append(collapse(world, str(e["id"])))
	return out


## 불러온 뒤: 무너진 바닥 높이를 다시 내린다(낙하 없음)
static func restore(world: Dictionary) -> void:
	for e: Dictionary in world.get("collapses", []):
		if e.get("done", false):
			_lower(world["grid"], e)
