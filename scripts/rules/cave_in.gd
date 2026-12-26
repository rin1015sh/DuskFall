extends RefCounted
## 줄마다 내려앉는 천장(2026-12-26 — 감방의 긴 복도, 결정 기록 docs/rules/changes/4_environment.md): 맵 `cave_ins` [{id, zone, strips, dice, dc, sign, text}].
##   그 구역에서 전투가 시작되면 strips[0]이 예고되고, 라운드가 시작될 때마다 예고한 줄이 떨어지고 다음 줄이 예고된다.
##   떨어지는 칸의 생물: 민첩 내성(dc) — 실패면 dice 타격 피해, 성공이면 절반. 그 칸은 어려운 지형이 되고 잔해가 놓인다(길은 막지 않는다).
##   전투가 끝나면(다 이겼든 빠져나왔든 — zone_escape.gd) 멈춘다. 빠져나왔으면 남은 적은 달아난 것으로 친다.
##   상태는 world["cave_in"] {id: 떨어진 줄 수} — 저장한다. 예고 칸은 arena.gd warned_cells에 합쳐져 AI가 피하고 화면이 붉게 칠한다.

const Resolver := preload("res://scripts/rules/resolver.gd")


static func _of_zone(world: Dictionary) -> Array:
	var tm: Variant = world.get("turns")
	if tm == null or tm.mode != "combat" or not world.has("map_id"):
		return []
	return RulesDB.get_entry("map", str(world["map_id"])).get("cave_ins", []).filter(func(e: Dictionary) -> bool: return str(e["zone"]) == tm.zone)


static func _cells(strip: Array) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for c: Array in strip:
		out.append(Vector2i(int(c[0]), int(c[1])))
	return out


## 다음에 떨어질 칸 {칸: true}
static func omen_cells(world: Dictionary) -> Dictionary:
	var out := {}
	for e: Dictionary in _of_zone(world):
		var n := int(world.get("cave_in", {}).get(e["id"], 0))
		if n < e["strips"].size():
			for c: Vector2i in _cells(e["strips"][n]):
				out[c] = true
	return out


## 라운드가 시작될 때(첫 라운드는 예고만)
static func round_start(world: Dictionary) -> void:
	for e: Dictionary in _of_zone(world):
		var st: Dictionary = world.get_or_add("cave_in", {})
		if int(world["turns"].round_number) <= 1:
			EventBus.on_wave.emit({"kind": "sign", "text": e["sign"], "round": 1})
			Dice.log_text(str(e["sign"]["ko"]))
		else:
			_fall(world, e, int(st.get(e["id"], 0)))
			st[e["id"]] = int(st.get(e["id"], 0)) + 1
		var next := omen_cells(world)
		if not next.is_empty():
			EventBus.on_contraption.emit({"kind": "warn", "cells": next.keys()})


static func _fall(world: Dictionary, e: Dictionary, n: int) -> void:
	if n >= e["strips"].size():
		return
	var cells := _cells(e["strips"][n])
	_rubble(world["grid"], cells)
	EventBus.on_contraption.emit({"kind": "cave_in", "cells": cells})
	Dice.log_text(str(e["text"]["ko"]))
	var hit: Array = []
	for cell: Vector2i in cells:
		var c: Node = world["grid"].creature_at(cell)
		if c != null and not c.dead and not c in hit:
			hit.append(c)
	var dmg := int(Dice.roll(str(e["dice"]), "떨어지는 천장")["total"])
	for c: Node in hit:
		var s := Resolver.saving_throw(c, "dex", int(e["dc"]))
		load("res://scripts/rules/tutor.gd").did(world, "save")
		Resolver.apply_damage(c, [{"amount": dmg / 2 if s["success"] else dmg, "damage_type": "bludgeoning"}], {"in_combat": true})


static func _rubble(grid: Node, cells: Array[Vector2i]) -> void:
	for cell: Vector2i in cells:
		grid.set_flag(cell, "difficult")
		if (cell.x * 3 + cell.y * 5) % 4 == 0 and grid.object_at(cell).is_empty():
			grid.place_object(cell, {"id": "fallen_%d_%d" % [cell.x, cell.y], "material": "stone", "hp": 30, "ac": 17, "blocks_movement": false,
				"art": "rubble.large" if cell.x % 2 == 0 else "ceiling_block.dust"})


## 전투가 끝났다. 빠져나왔으면(fled) 구역에 남은 적은 온 길로 달아난다.
static func finish(world: Dictionary, outcome: String) -> void:
	if outcome != "fled" or not world.has("map_id"):
		return
	for e: Dictionary in RulesDB.get_entry("map", str(world["map_id"])).get("cave_ins", []):
		if str(e["zone"]) != str(world["turns"].zone):
			continue
		for c: Node in world["grid"].creatures().duplicate():
			if c.team == "enemy" and not c.dead and str(e["zone"]) in world["grid"].zones(world["grid"].cell_of(c)):
				load("res://scripts/rules/retreat.gd").retreat(world, c)


## 불러온 뒤: 떨어진 줄의 잔해를 다시 놓는다
static func restore(world: Dictionary) -> void:
	for e: Dictionary in RulesDB.get_entry("map", str(world.get("map_id", ""))).get("cave_ins", []):
		for i in int(world.get("cave_in", {}).get(e["id"], 0)):
			if i < e["strips"].size():
				_rubble(world["grid"], _cells(e["strips"][i]))
