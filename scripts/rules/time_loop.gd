extends RefCounted
## 되풀이하는 싸움(2026-12-27 사용자 승인 「세 라운드의 배」 — 결정 기록 docs/rules/changes/3_combat.md). 조우 데이터(encounters.json) "loop":
##   {"keeper": 되풀이를 붙든 이(스폰 id), "rounds": 몇 라운드마다, "wear": 셋째 판부터 판마다 닳는 HP 비율, "floor": 그 아래로는 안 닳는다,
##    "strikes": [{"round": 그 라운드가 끝날 때, "name", "text", "rect": [x0, y0, x1, y1], "save", "dc", "damage"}],
##    "back": [되감길 때 글(판마다, 마지막 것은 계속)], "free": 풀릴 때 글, "last": 다 닳은 마지막 판을 여는 글}
## 전투를 여는 순간을 통째로 찍어 두고(rehearsal.gd), 붙든 이가 선 채로 그 라운드가 끝나거나 파티가 모두 쓰러지면 그때로 되감는다:
##   자리·HP·주문 슬롯·소지품·불러낸 것·부서진 것·주사위까지 처음과 같다(똑같이 하면 똑같이 된다). 남는 것은 겪은 포격의 기억뿐 —
##   한 번 맞아 본 포격은 다음 판부터 그 라운드 내내 칸이 보인다(memory_cells). 포격은 편을 가리지 않고, 적은 기억하지 못해 피하지 않는다.
## 붙든 이가 쓰러지면 되풀이가 풀리고 나머지 싸움은 보통대로. 적이 하한까지 닳은 판이 마지막이다 — 그 판은 되감기지 않는 보통 싸움이다.
## 상태 world["loop"] {"pass": 몇째 판, "seen": [겪은 포격], "open", "tape"} — 전투 중에는 저장할 수 없어 저장하지 않는다.

const Rehearsal := preload("res://scripts/rules/rehearsal.gd")
const Difficulty := preload("res://scripts/rules/difficulty.gd")


## 되감을 순간의 기록. 물건(객체)이라 반응 묻기 리허설이 세계를 복사해도 통째로 베끼지 않는다.
## 정적 변수에 두면 안 된다: 신호 연결이 들어 있어, 싸우는 중에 게임을 끄면 엔진이 정리되는 차례가 꼬여 죽는다(2026-12-27)
class Tape extends RefCounted:
	var snap := {}
	var gone: Array = []  # 되감기로 없던 일이 된 생물 — 화면이 아직 볼 수 있어 싸움이 끝나면 지운다


static func def(world: Dictionary) -> Dictionary:
	var tm: Variant = world.get("turns")
	if tm == null or tm.mode != "combat":
		return {}
	for e: Dictionary in load("res://scripts/rules/encounters.gd").for_map(str(world.get("map_id", ""))):
		if e.has("loop") and str(e["zone"]) == str(tm.zone):
			return e["loop"]
	return {}


static func is_open(world: Dictionary) -> bool:
	return bool(world.get("loop", {}).get("open", false))


static func keeper(world: Dictionary) -> Node:
	var id := str(def(world).get("keeper", ""))
	for c: Node in world["turns"].order:
		if str(c.name) == id and c.team == "enemy" and not c.dead and not c.is_down():
			return c
	return null


## 싸움이 시작될 때(첫 턴 바로 앞)
static func begin(world: Dictionary) -> void:
	finish(world)
	if def(world).is_empty() or keeper(world) == null:
		return
	var tape := Tape.new()
	tape.snap = Rehearsal.take(world)
	world["loop"] = {"pass": 1, "seen": [], "open": true, "tape": tape}


static func finish(world: Dictionary) -> void:
	if not world.has("loop"):
		return
	var gone: Array = world["loop"]["tape"].gone
	world.erase("loop")
	var here := Rehearsal._objects(world)  # 미리 돌리기 안에서 되감겼던 증원은 진짜 싸움에 아직 있다
	for n: Variant in gone:
		if is_instance_valid(n) and not here.has(n):
			n.queue_free()


## 턴이 바뀔 때: 붙든 이가 쓰러졌으면 풀린다
static func update(world: Dictionary) -> void:
	if is_open(world) and keeper(world) == null:
		world["loop"]["open"] = false
		_say(world, "text", def(world)["free"])


## 라운드가 끝날 때(TurnManager._end_round). 되감았거나 싸움이 끝났으면 true
static func round_end(world: Dictionary) -> bool:
	update(world)
	if not is_open(world):
		return false
	var d := def(world)
	var tm: Node = world["turns"]
	var strikes: Array = d.get("strikes", [])
	for i in strikes.size():
		if int(strikes[i]["round"]) == int(tm.round_number):
			_strike(world, strikes[i])
			if not i in world["loop"]["seen"]:
				world["loop"]["seen"].append(i)
	update(world)
	if tm.check_end():
		return true  # 포격에 마지막 적이 쓰러졌거나, 파티가 모두 쓰러져 이미 되감았다
	if not is_open(world) or int(tm.round_number) < int(d["rounds"]):
		return false
	rewind(world)
	return true


static func rewind(world: Dictionary) -> void:
	var l: Dictionary = world["loop"].duplicate(true)
	EventBus.on_contraption.emit({"kind": "rewind", "creature": keeper(world), "cells": []})
	l["tape"].gone.append_array(Rehearsal.restore(world, l["tape"].snap, true))
	l["pass"] = int(l["pass"]) + 1
	world["loop"] = l
	var d := def(world)
	var tm: Node = world["turns"]
	for c: Node in tm.order:
		if c.team == "enemy":
			c.hp = maxi(1, roundi(c.hp * worn(d, int(l["pass"]))))
	load("res://scripts/rules/arena.gd").refresh(world)
	var back: Array = d["back"]
	if worn(d, int(l["pass"])) <= float(d.get("floor", 0.25)):
		l["open"] = false  # 다 닳았다: 마지막 판은 되감기지 않는다(주사위까지 같아서, 똑같이 하는 파티는 영원히 돌 수 있다)
		_say(world, "text", d["last"])
	else:
		_say(world, "text", back[mini(int(l["pass"]) - 2, back.size() - 1)])
	EventBus.on_round_start.emit()
	tm.group_index = 0
	tm._begin_group()


## 이 판에 적이 지니고 시작하는 HP 비율(둘째 판까지는 온전하다)
static func worn(d: Dictionary, pass_n: int) -> float:
	return clampf(1.0 - float(d.get("wear", 0.15)) * maxi(0, pass_n - 2), float(d.get("floor", 0.25)), 1.0)


static func cells_of(world: Dictionary, s: Dictionary) -> Array:
	var g: Node = world["grid"]
	var out: Array = []
	for y in range(int(s["rect"][1]), int(s["rect"][3]) + 1):
		for x in range(int(s["rect"][0]), int(s["rect"][2]) + 1):
			var c := Vector2i(x, y)
			if g.in_bounds(c) and not g.blocks_movement(c):
				out.append(c)
	return out


## 기억나는 포격: 이번 라운드가 끝날 때 떨어질 칸 {칸: true}(겪어 본 것만)
static func memory_cells(world: Dictionary) -> Dictionary:
	var out := {}
	if not is_open(world):
		return out
	var strikes: Array = def(world).get("strikes", [])
	for i: int in world["loop"]["seen"]:
		if int(strikes[i]["round"]) == int(world["turns"].round_number):
			for c: Vector2i in cells_of(world, strikes[i]):
				out[c] = true
	return out


static func _strike(world: Dictionary, s: Dictionary) -> void:
	var g: Node = world["grid"]
	var cells := cells_of(world, s)
	Dice.log_text("%s — %s" % [s["name"]["ko"], s["text"]["ko"]])
	var k := keeper(world)
	EventBus.on_bark.emit(k, s["text"])
	EventBus.on_contraption.emit({"kind": "omen_land", "creature": k, "cells": cells, "types": s["damage"].map(func(x: Dictionary) -> String: return str(x["damage_type"]))})
	var hit: Array = g.creatures().filter(func(c: Node) -> bool: return not c.dead and g.occupied_cells(c).any(func(q: Vector2i) -> bool: return q in cells))
	if hit.is_empty():
		return
	var fail: Array = s["damage"].map(func(x: Dictionary) -> Dictionary: return {"type": "damage", "dice": str(x["dice"]), "damage_type": str(x["damage_type"])})
	var half: Array = fail.map(func(x: Dictionary) -> Dictionary: return x.merged({"scale": 0.5}))
	load("res://scripts/rules/resolver.gd").save_effect(hit, {"ability": str(s["save"]), "dc": int(s["dc"]) + int(Difficulty.of(world)["foe_hit"])}, fail, half, {})


## 화면 라운드 글({} = 되풀이가 아니다)
static func label(world: Dictionary) -> Dictionary:
	if not is_open(world):
		return {}
	var r := [int(world["turns"].round_number), int(def(world)["rounds"])]
	var n := int(world["loop"]["pass"])
	if n == 1:
		return {}  # 첫 판에는 아직 모른다
	return {"ko": "%d번째 같은 시간 · 라운드 %d/%d" % [n, r[0], r[1]], "en": "Same Hour, Time %d · Round %d/%d" % [n, r[0], r[1]]}


static func _say(world: Dictionary, kind: String, text: Dictionary) -> void:
	Dice.log_text(str(text["ko"]))
	EventBus.on_wave.emit({"kind": kind, "text": text, "round": int(world["turns"].round_number) + 10 * int(world.get("loop", {}).get("pass", 0))})
