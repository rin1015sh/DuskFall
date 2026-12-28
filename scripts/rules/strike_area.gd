extends RefCounted
## 무기로 여럿을 치는 행동(휩쓸기·소용돌이·관통 화살·일제 사격·장비의 줄 동작)이 닿는 칸과 맞는 적(2026-12-28).
## 미리보기와 실행이 같은 함수를 쓴다 — 화면에 칠한 곳이 곧 맞는 곳이다.

const Combat := preload("res://scripts/rules/combat.gd")


## 겨눈 칸(aim)을 내 도달 안으로 당긴 자리 — 멀리 가리켜도 그쪽으로 휘두르는 모양이 보인다.
static func _aim(grid: Node, me: Vector2i, aim: Vector2i, reach: int) -> Vector2i:
	var v := aim - me
	var d := maxi(absi(v.x), absi(v.y))
	if d <= reach:
		return aim
	return me + Vector2i((Vector2(v) * float(reach) / float(d)).round())


## {"cells": 닿는 칸, "shape": 화면 테두리(highlights._shape_outline), "foes": 맞는 적(차례대로), "max": 최대 수}. 범위가 없는 행동이면 {}.
static func of(world: Dictionary, c: Node, key: String, d: Dictionary, aim: Vector2i) -> Dictionary:
	var grid: Node = world["grid"]
	var me: Vector2i = grid.cell_of(c)
	var kind := str(d.get("kind", ""))
	if int(d.get("cleave_targets", 0)) > 1 or (kind == "sweep" and key.begins_with("wa_")):
		return _sweep(grid, c, d, me, aim)
	if kind == "line":
		return _march(grid, c, me, aim, int(d.get("line_tiles", 7)))
	if kind == "gear" and str(d.get("to", "")).begins_with("line:"):
		return _gear_line(grid, c, me, aim, int(str(d["to"]).get_slice(":", 1)))
	if str(d.get("script", "")) == "volley":
		return _burst(grid, c, me if d.get("whirlwind", false) else aim, 1 if d.get("whirlwind", false) else 2, d.get("whirlwind", false))
	return {}


static func _sweep(grid: Node, c: Node, d: Dictionary, me: Vector2i, aim: Vector2i) -> Dictionary:
	var reach := Combat.reach_of(c)
	var around: bool = d.get("around", false)
	var cleave := int(d.get("cleave_targets", 0)) > 1
	var maxn := int(d.get("cleave_targets", d.get("max_targets", 99)))
	var at := _aim(grid, me, aim, reach)
	var dir := at - me
	var t: Node = grid.creature_at(aim) if grid.in_bounds(aim) else null
	var inside := func(v: Vector2i, near: int) -> bool:
		if around:
			return true
		var dot := v.x * dir.x + v.y * dir.y
		return (near <= 1 and dot >= 0) if cleave else dot > 0
	var cells: Array = []
	var half := 0.0
	for y in range(-reach, reach + 1):
		for x in range(-reach, reach + 1):
			var v := Vector2i(x, y)
			var q := me + v
			if v == Vector2i.ZERO or not grid.in_bounds(q) or grid.has_flag(q, "wall") or grid.creature_at(q) == c:
				continue
			if inside.call(v, grid.distance(q, at)) and (around or dir != Vector2i.ZERO):
				cells.append(q)
				half = maxf(half, absf(Vector2(dir).angle_to(Vector2(v))))
	var foes: Array = []
	if t != null and t != c and not t.dead and grid.distance_between(c, t) <= reach:
		foes.append(t)
	for o: Node in grid.creatures():
		if foes.size() >= maxn:
			break
		if o == c or o in foes or o.dead or not c.is_hostile_to(o) or grid.distance_between(c, o) > reach:
			continue
		if inside.call(grid.cell_of(o) - me, grid.distance_between(o, t) if t != null else grid.distance(grid.cell_of(o), at)):
			foes.append(o)
	var mid := Vector2(me) + Vector2.ONE * 0.5 * float(grid.size_of(c))
	var r := float(reach) + 0.5 * float(grid.size_of(c))
	var shape := {"type": "circle", "center": mid, "r": r} if around else {"type": "cone", "apex": mid, "dir": Vector2(dir), "half": minf(half + 0.25, PI), "len": r}
	return {"cells": cells, "shape": {} if dir == Vector2i.ZERO and not around else shape, "foes": foes, "max": maxn}


## 여덟 방향으로 곧게(관통 화살): 벽에서 멈춘다.
static func _march(grid: Node, c: Node, me: Vector2i, aim: Vector2i, n: int) -> Dictionary:
	var step := Vector2i(signi(aim.x - me.x), signi(aim.y - me.y))
	var cells: Array = []
	var foes: Array = []
	var cur := me
	for i in n:
		cur += step
		if step == Vector2i.ZERO or not grid.in_bounds(cur) or grid.has_flag(cur, "wall"):
			break
		cells.append(cur)
		var o: Node = grid.creature_at(cur)
		if o != null and o != c and not o in foes:
			foes.append(o)
	return {"cells": cells, "shape": _line_shape(me, Vector2(step), cells), "foes": foes, "max": 99}


## 겨눈 쪽으로 곧은 줄(item_fx.gd _in_line과 같은 자)
static func _gear_line(grid: Node, c: Node, me: Vector2i, aim: Vector2i, n: int) -> Dictionary:
	var dir := Vector2(aim - me).normalized()
	var cells: Array = []
	for y in range(-n, n + 1):
		for x in range(-n, n + 1):
			var v := Vector2(x, y)
			var q := me + Vector2i(x, y)
			if v.dot(dir) > 0.0 and absf(v.cross(dir)) <= 0.6 and grid.in_bounds(q) and not grid.has_flag(q, "wall") and grid.has_line_of_sight(me, q):
				cells.append(q)
	var foes: Array = []
	for o: Node in grid.creatures():
		if not o.dead and c.is_hostile_to(o) and grid.cell_of(o) in cells:
			foes.append(o)
	return {"cells": cells, "shape": _line_shape(me, dir, cells), "foes": foes, "max": 99}


static func _line_shape(me: Vector2i, dir: Vector2, cells: Array) -> Dictionary:
	if cells.is_empty():
		return {}
	var far := 0.0
	for q: Vector2i in cells:
		far = maxf(far, Vector2(q - me).dot(dir.normalized()))
	return {"type": "line", "a": Vector2(me) + Vector2(0.5, 0.5), "dir": dir.normalized(), "len": far + 0.5, "half_w": 0.5}


## 칸 둘레 n칸(일제 사격·소용돌이 공격)
static func _burst(grid: Node, c: Node, mid: Vector2i, n: int, body: bool) -> Dictionary:
	var cells: Array = []
	for y in range(-n, n + 1):
		for x in range(-n, n + 1):
			var q := mid + Vector2i(x, y)
			if grid.in_bounds(q) and not grid.has_flag(q, "wall") and not (body and q == mid):
				cells.append(q)
	var foes: Array = []
	for o: Node in grid.creatures():
		if o != c and not o.dead and o.is_hostile_to(c) and (grid.distance_between(c, o) if body else grid.distance(mid, grid.cell_of(o))) <= n:
			foes.append(o)
	return {"cells": cells, "shape": {}, "foes": foes, "max": 99}


## 미리보기에 얹기: 닿는 칸·테두리·맞는 적 이름과 명중률
static func add_preview(world: Dictionary, c: Node, key: String, d: Dictionary, cell: Vector2i, wid: String, out: Dictionary) -> void:
	var a := of(world, c, key, d, cell)
	if a.is_empty():
		return
	out["area"] = a["cells"]
	out["shape"] = a["shape"]
	if (a["foes"] as Array).is_empty():
		return
	out["lines"].append("맞는 대상 %d" % a["foes"].size())
	if wid in ["", "-"] or str(d.get("kind", "")) == "line":
		return
	for o: Node in a["foes"]:
		var p := Combat.preview_attack(world, c, o, {"weapon": wid})
		if p.has("hit_chance"):
			out["lines"].append("%s %d%%" % [o.label(), roundi(float(p["hit_chance"]) * 100)])
