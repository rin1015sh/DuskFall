extends RefCounted
## 시험의 방(2026-12-26 — 「해 없는 시험」, 결정 기록 docs/rules/changes/5_exploration.md): 맵 `trials` [{kind, id, back: [x, y], text, …}].
##   lamp  움직이는 등불 {path: [[x, y]…] 오가는 길, cps 초당 칸, r 빛 반지름(칸), out [꺼짐 깃발…]}: 탐험 중 앞장선 사람(또는 따로 걷는 사람)에게 빛이 닿으면
##         back으로 돌려보낸다(피해 없음). 벽 뒤, 투명, 어둠 구름 속은 닿지 않는다. 등불이 어둠 구름에 들어가도 가려진다. out 깃발 하나라도 서면 꺼진 것(veil도 같다 — 별이 다 켜져 바닥이 된다).
##   veil  보이지 않는 다리 {cells: 빈 자리 전부, path: 디딜 칸, dice}: path 밖을 밟으면 떨어져 back으로 — 낙하 피해 dice(쓰러지지는 않는다),
##         깃털 낙하·낙하 면역이면 피해 없음, 날고 있으면 떨어지지 않는다. 디딘 칸은 깃발 veil_<id>_<x>_<y>로 남아 빛난다.
##         던지거나 내려놓은 물건도 같다: 길이면 그 칸이 드러나고, 아니면 떨어져 back 곁으로 돌아온다.
##   앞사람을 따라 걷는 일행은 재지 않는다(앞사람과 한 그림자). 앞사람이 돌아가면 함께 돌아간다.
##   mirrored 능력 태그(거울 속의 나): 입은 피해를 때린 이에게 그대로 돌려준다(Resolver.apply_damage). 한 라운드 동안 아무도 다치게 하지 않으면
##         싸움이 끝난다(그 세력이 중립 — 처치 경험치). 끝나면 스폰의 death_flags가 켜진다.
## 돌려보내기는 걸음 중간에 일어나므로 world["trial_back"]에 적어 두고 Exploration.advance·move_to가 settle로 처리한다.

const FloorLinks := preload("res://scripts/rules/floor_links.gd")


static func _list(world: Dictionary) -> Array:
	return RulesDB.get_entry("map", str(world.get("map_id", ""))).get("trials", []) if world.has("map_id") else []


static func _v(a: Array) -> Vector2i:
	return Vector2i(int(a[0]), int(a[1]))


## 등불 e의 지금 자리(칸 단위 실수). 시계는 world["trial_clock"] — 탐험이 흐를 때만 간다.
static func lamp_at(world: Dictionary, e: Dictionary) -> Vector2:
	var pts: Array = e["path"].map(func(a: Array) -> Vector2: return Vector2(float(a[0]), float(a[1])))
	var total := 0.0
	for i in range(1, pts.size()):
		total += pts[i].distance_to(pts[i - 1])
	if total <= 0.0:
		return pts[0]
	var s := pingpong(float(world.get("trial_clock", 0.0)) * float(e.get("cps", 1.5)) + float(e.get("start", 0.0)), total)
	for i in range(1, pts.size()):
		var seg: float = pts[i].distance_to(pts[i - 1])
		if s <= seg:
			return (pts[i - 1] as Vector2).lerp(pts[i], s / maxf(seg, 0.001))
		s -= seg
	return pts[-1]


static func find(world: Dictionary, id: String) -> Dictionary:
	for e: Dictionary in _list(world):
		if str(e["id"]) == id:
			return e
	return {}


static func is_out(world: Dictionary, e: Dictionary) -> bool:
	return e.get("out", []).any(func(f: String) -> bool: return world.get("flags", {}).has(f))


## 길 찾기: 아직 디뎌 보지 않은 허공은 멀리 돌아간다(드러난 칸으로 먼저 걷는다)
static func penalty(world: Dictionary) -> Dictionary:
	var out := {}
	for e: Dictionary in _list(world):
		if str(e["kind"]) == "veil" and not is_out(world, e):
			for a: Array in _cells(e, "cells"):
				if not world.get("flags", {}).has("veil_%s_%d_%d" % [e["id"], a[0], a[1]]):
					out[_v(a)] = 60
	return out


## 그 칸에 등불 e의 빛이 닿는가
static func lit(world: Dictionary, e: Dictionary, cell: Vector2i) -> bool:
	if is_out(world, e):
		return false
	var at := lamp_at(world, e)
	if at.distance_to(Vector2(cell)) > float(e["r"]):
		return false
	var grid: Node = world["grid"]
	var lc := Vector2i(at.round())
	for c: Vector2i in [lc, cell]:
		if grid.cloud_id(c) != "" and RulesDB.get_entry("surface", grid.cloud_id(c)).get("obscurity", "") == "heavy":
			return false
	return grid.has_line_of_sight(lc, cell)


## 프레임마다(Exploration.advance)
static func advance(ex: Node, delta: float) -> void:
	var w: Dictionary = ex.world
	if w.has("trial_back"):
		settle(ex)
	var lamps := _list(w).filter(func(e: Dictionary) -> bool: return str(e["kind"]) == "lamp")
	if lamps.is_empty():
		return
	w["trial_clock"] = float(w.get("trial_clock", 0.0)) + delta
	for c: Node in _walkers(ex):
		if c.has_condition("invisible"):
			continue
		for e: Dictionary in lamps:
			if lit(w, e, w["grid"].cell_of(c)):
				_send(w, c, e)
				settle(ex)
				break


static func _walkers(ex: Node) -> Array:
	return ex.party.filter(func(c: Node) -> bool: return (c == ex.leader or not ex.linked.get(c, false)) and not c.dead and not c.is_down() and ex.world["grid"].has_creature(c))


## 칸에 들어섰다(Exploration._on_enter_tile — 탐험 중 파티원)
static func step(ex: Node, c: Node, cell: Vector2i) -> void:
	var w: Dictionary = ex.world
	if w.has("trial_back") or not c in _walkers(ex):
		return
	for e: Dictionary in _list(w):
		if str(e["kind"]) != "veil" or is_out(w, e) or not [cell.x, cell.y] in _cells(e, "cells") or c.has_flag("flying"):
			continue
		if [cell.x, cell.y] in _cells(e, "path"):
			_show(w, e, cell)
			return
		var soft: bool = c.has_condition("feather_fall") or c.has_cap("fall_immune")
		if not soft:
			c.hp = maxi(1, c.hp - int(Dice.roll(str(e.get("dice", "1d6")), "떨어짐")["total"]))
		_send(w, c, e)


static func _cells(e: Dictionary, k: String) -> Array:
	return e[k].map(func(a: Array) -> Array: return [int(a[0]), int(a[1])])


static func _show(w: Dictionary, e: Dictionary, cell: Vector2i) -> bool:
	var f := "veil_%s_%d_%d" % [e["id"], cell.x, cell.y]
	if (w.get_or_add("flags", {}) as Dictionary).has(f):
		return false
	w["flags"][f] = true
	return true


static func _send(w: Dictionary, c: Node, e: Dictionary) -> void:
	w["trial_back"] = {"who": c, "to": _v(e["back"])}
	EventBus.on_wave.emit({"kind": "sign", "text": e["text"], "round": 0})
	EventBus.on_contraption.emit({"kind": "trial_back", "cells": [w["grid"].cell_of(c)]})
	Dice.log_text(str(e["text"]["ko"]))


## 돌려보낸다: 앞장선 사람이면 묶인 일행도 함께
static func settle(ex: Node) -> void:
	var w: Dictionary = ex.world
	var b: Dictionary = w.get("trial_back", {})
	w.erase("trial_back")
	if b.is_empty() or not is_instance_valid(b["who"]):
		return
	var grid: Node = w["grid"]
	var who: Node = b["who"]
	var all: Array = [who]
	if who == ex.leader:
		all += ex.party.filter(func(o: Node) -> bool: return o != who and ex.linked.get(o, false) and not o.dead and grid.has_creature(o))
	ex.stop_all()
	var taken: Array = []
	for c: Node in all:
		var to: Vector2i = FloorLinks.free_near(grid, b["to"], taken)
		if to.x < 0:
			continue
		taken.append(to)
		ex.pos.erase(c)
		grid.move_creature(c, to)
	w.erase("trial_back")


## 물건이 놓였다(Plates.update가 부른다 — 던지기·내려놓기)
static func update(world: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var grid: Node = world["grid"]
	for e: Dictionary in _list(world):
		if str(e["kind"]) != "veil" or is_out(world, e):
			continue
		var path := _cells(e, "path")
		for a: Array in _cells(e, "cells"):
			var cell := _v(a)
			var obj: Dictionary = grid.object_at(cell)
			if obj.is_empty():
				continue
			if a in path:
				if _show(world, e, cell):
					out.append("물건이 허공에 멈췄다. 그 자리는 디딜 수 있다")
				continue
			var to := _spot(grid, _v(e["back"]))
			if to.x < 0:
				continue
			grid.remove_object(cell)
			grid.place_object(to, obj)
			out.append("물건이 소리 없이 떨어졌다가 들머리에 돌아왔다")
	for t: String in out:
		Dice.log_text(t)
	return out


static func _spot(grid: Node, at: Vector2i) -> Vector2i:
	for r in range(1, 5):
		for y in range(-r, r + 1):
			for x in range(-r, r + 1):
				var c := at + Vector2i(x, y)
				if maxi(absi(x), absi(y)) == r and grid.in_bounds(c) and grid.object_at(c).is_empty() and not grid.blocks_movement(c) and grid.height(c) == grid.height(at) and grid.has_line_of_sight(at, c):
					return c
	return Vector2i(-1, -1)


## 라운드가 시작될 때(TurnManager): 거울 속의 나를 한 라운드 동안 다치게 하지 않았으면 끝
static func round_start(world: Dictionary) -> void:
	for c: Node in world["grid"].creatures().duplicate():
		if c.dead or c.team != "enemy" or not c.has_cap("mirrored"):
			continue
		if world["turns"].round_number > 1 and int(c.get_meta("mirror_hp", -1)) == c.hp:
			load("res://scripts/rules/dialogue.gd").pacify(world, c.faction, c)
			for f: String in c.get_meta("death_flags", []):
				world["flags"][f] = true
			load("res://scripts/rules/quests.gd").apply_flags(world)
			return
		c.set_meta("mirror_hp", c.hp)
