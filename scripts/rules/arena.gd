extends RefCounted
## 보스 싸움터 장치(2026-12-24 사용자 승인 — 해시계탑 꼭대기, 결정 기록 docs/rules/changes/4_environment.md). 맵 `arenas`(집 층의 "arena"도 펴서 여기로 온다):
##   {"id", "of": 주인 스폰 id(또는 "faction": 무리),
##    "shade": {"at": [x, y] 바늘 칸, "len": 칸, "half": 반너비, "from": 도(0 = 북, 시계 방향), "step": 라운드마다 도는 도, "action": 막는 행동 id}
##      — 바늘 그림자가 라운드마다 돈다. 그 안에 선 생물은 주인의 그 행동(해의 살) 과녁이 되지 않는다.
##    "break": {"collapse": 무너짐 id, "hp": 0.5, "count": {"id", "need"}, "now": 싸움이 시작되자마자, "round": 그 라운드부터, "flag": 깃발, "text": 기록 글}}
##      — 주인 HP가 그 비율 이하이거나 장치 셈이 차면 깃발이 서고(예고 — 컷신), 한 라운드를 다 지낸 뒤 라운드가 시작될 때 collapses의 그 바닥이 무너진다.
## 무너지는 바닥·낙하는 contraptions.gd 그대로. 상태는 world["arena"] {id: 예고한 라운드} — 저장한다.

const Contraptions := preload("res://scripts/rules/contraptions.gd")


## 지금 싸우고 있는 싸움터들(주인이 적으로 살아 있을 때)
static func active(world: Dictionary) -> Array:
	var all: Array = world.get("arenas", [])
	if all.is_empty() or world.get("turns") == null or not world["turns"].in_combat:
		return []
	return all.filter(func(a: Dictionary) -> bool:
		if a.has("faction"):  # 무리가 주인(호박 정원의 석상들)
			return world["grid"].creatures().any(func(c: Node) -> bool: return c.faction == str(a["faction"]) and c.team == "enemy" and not c.dead)
		var m := owner(world, a)
		return m != null and m.team == "enemy" and not m.dead)


static func owner(world: Dictionary, a: Dictionary) -> Node:
	for c: Node in world["grid"].creatures():
		if str(c.name) == str(a.get("of", "")):
			return c
	return null


## 이번 라운드 그림자 방향(칸 단위 벡터, 북 = 위)
static func shade_dir(world: Dictionary, a: Dictionary) -> Vector2:
	var s: Dictionary = a["shade"]
	var deg := float(s["from"]) + float(s["step"]) * (maxi(1, int(world["turns"].round_number)) - 1)
	return Vector2(sin(deg_to_rad(deg)), -cos(deg_to_rad(deg)))


static func shaded(world: Dictionary, a: Dictionary, c: Vector2i) -> bool:
	var s: Dictionary = a["shade"]
	var p := Vector2(c) - Vector2(float(s["at"][0]), float(s["at"][1]))
	var d := shade_dir(world, a)
	var t := p.dot(d)
	return t > 0.3 and t <= float(s["len"]) + 0.5 and absf(p.dot(Vector2(-d.y, d.x))) <= float(s["half"])


## 이 공격이 그림자에 막히나(combat.attack_context)
static func blocks(world: Dictionary, attacker: Node, target: Node, action: String) -> bool:
	for a: Dictionary in active(world):
		if a.has("shade") and str(attacker.name) == str(a.get("of", "")) and str(a["shade"]["action"]) == action and shaded(world, a, world["grid"].cell_of(target)):
			return true
	return false


## 무너지겠다고 예고한 칸(AI가 피하고, 화면이 금을 그린다)
static func warned_cells(world: Dictionary) -> Dictionary:
	var out := {}
	for a: Dictionary in active(world):
		if world.get("arena", {}).has(a["id"]) and a.has("break"):
			var e := Contraptions._entry(world, str(a["break"]["collapse"]))
			if not e.get("done", false):
				for c: Vector2i in Contraptions._cells(e):
					out[c] = true
	return out


## 턴이 바뀔 때: 주인이 몰렸으면 예고한다
static func update(world: Dictionary) -> void:
	for a: Dictionary in active(world):
		if not a.has("break") or world.get("arena", {}).has(a["id"]):
			continue
		var b: Dictionary = a["break"]
		var m := owner(world, a)
		var hit: bool = bool(b.get("now", false)) or b.has("round") and int(world["turns"].round_number) >= int(b["round"]) or m != null and m.hp <= m.hp_max * float(b.get("hp", 0.0))
		if b.has("count"):
			hit = hit or (world.get("counters", {}).get(str(b["count"]["id"]), {}) as Dictionary).size() >= int(b["count"]["need"])
		if not hit:
			continue
		if not world.has("arena"):
			world["arena"] = {}
		world["arena"][a["id"]] = int(world["turns"].round_number)
		if not world.has("flags"):
			world["flags"] = {}
		world["flags"][str(b["flag"])] = true
		EventBus.on_contraption.emit({"kind": "warn", "cells": Contraptions._cells(Contraptions._entry(world, str(b["collapse"])))})
		Dice.log_text("%s — 한 라운드 뒤 무너진다" % str(b.get("text", {"ko": "바깥 바닥이 떨린다"})["ko"]))
	refresh(world)


## AI가 피할 칸(grid 메타 "warned") = 무너지겠다고 예고한 바닥 + 우두머리의 예고 공격(boss.gd)
static func refresh(world: Dictionary) -> void:
	var cells := warned_cells(world)
	cells.merge(load("res://scripts/rules/boss.gd").omen_cells(world))
	cells.merge(load("res://scripts/rules/cave_in.gd").omen_cells(world))
	if not cells.is_empty():
		world["grid"].set_meta("warned", cells)
	elif world["grid"].has_meta("warned"):
		world["grid"].remove_meta("warned")


## 라운드가 시작될 때(예고 뒤 한 라운드를 다 지냈으면 무너뜨린다)
static func round_start(world: Dictionary) -> void:
	for a: Dictionary in active(world):
		if a.has("shade") and int(world["turns"].round_number) > 1:
			Dice.log_text("해시계 바늘의 그림자가 움직였다")
		if a.has("break") and world.get("arena", {}).has(a["id"]) and int(world["turns"].round_number) >= int(world["arena"][a["id"]]) + 2:
			Contraptions.collapse(world, str(a["break"]["collapse"]))
	update(world)
