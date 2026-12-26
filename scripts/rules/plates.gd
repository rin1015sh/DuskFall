extends RefCounted
## 압력판(2026-12-14 사용자 결정 — BG3식, 결정 기록 'docs/rules/changes/5_exploration.md'):
##   압력판 = world["plates"]의 항목 {"id", "cell", "hold": bool, "down": bool, "links": [...], "dc_find"?, "found"?, "art_up"?, "art_down"?}.
##   물체가 아니라 목록이라 같은 칸에 상자·통·떨어진 물건 무더기가 올라갈 수 있다(칸에 물체는 하나 — GridWorld.objects).
##   누르는 것: 그 칸의 생물(파티·적·중립·시체 모두 — BG3) 또는 무거운 물체(PLATE_KG 이상: 물체 weight_kg, 길을 막는 큰 물체, 떨어진 물건 무더기 무게 합).
##   눌리면 links를 켜짐으로 적용(devices.gd — 레버와 같은 연결). hold = 올라가 있는 동안만(내려오면 꺼짐으로 되돌림), hold false = 한 번 눌리면 고정.
##   dc_find가 있으면 숨은 압력판: 함정처럼 자동 지각(3칸 안, 캐릭터마다 1회)으로 찾기 전엔 그리지 않는다. 숨었든 찾았든 밟으면 눌린다.
##   update(world)를 생물이 칸에 들어설 때(Exploration._on_enter_tile — 전투 중에도)·물건을 버리고 줍고 던질 때 부른다(모든 판을 다시 봄 — 판은 몇 개뿐).

const Devices := preload("res://scripts/rules/devices.gd")
const PLATE_KG := 5.0


static func cell_of(p: Dictionary) -> Vector2i:
	return Vector2i(int(p["cell"][0]), int(p["cell"][1]))


## 칸이 눌려 있나(생물·시체 또는 무거운 물체)
static func pressed_at(grid: Node, c: Vector2i) -> bool:
	if grid.creature_at(c, true) != null:
		return true
	return object_kg(grid.object_at(c)) >= PLATE_KG


static func object_kg(obj: Dictionary) -> float:
	if obj.is_empty():
		return 0.0
	if obj.has("weight_kg"):
		return float(obj["weight_kg"])
	if obj.get("blocks_movement", true):  # 기본값은 막음(GridWorld.blocks_movement와 같게)
		return PLATE_KG  # 상자·통·석상처럼 길을 막는 큰 물체는 무겁다고 본다
	var kg := 0.0
	var I: Variant = load("res://scripts/rules/interact.gd")
	for item: String in obj.get("loot", {}):
		kg += I._item_kg(item) * int(obj["loot"][item])
	return kg


## 모든 판을 칸 상태에 맞춘다. 바뀐 판의 결과 글 목록.
static func update(world: Dictionary) -> Array[String]:
	var out: Array[String] = []
	if not world.has("grid"):
		return out
	var grid: Node = world["grid"]
	for p: Dictionary in world.get("plates", []):
		var now := pressed_at(grid, cell_of(p))
		var down := bool(p.get("down", false))
		if now == down or (not now and not p.get("hold", true)):
			continue
		p["down"] = now
		var notes := Devices.apply_links(world, p.get("links", []), now, "plate:%s" % str(p.get("id", cell_of(p))))
		var msg := ("압력판이 눌렸다" if now else "압력판이 올라왔다") + ("" if notes.is_empty() else " — " + ", ".join(notes))
		Dice.log_text(msg)
		out.append(msg)
	out.append_array(load("res://scripts/rules/contraptions.gd").update(world))  # 무게로 무너지는 바닥(2026-12-19)
	out.append_array(load("res://scripts/rules/trials.gd").update(world))  # 보이지 않는 다리에 놓인 물건(2026-12-26)
	return out


## 파티원 c가 칸에 들어섰다: 숨은 판 자동 지각
static func on_party_enter(world: Dictionary, c: Node) -> void:
	for p: Dictionary in world.get("plates", []):
		Devices.perceive(world, c, p, "압력판")


## 그림(map_plates.gd): 숨은 판은 그리지 않는다
static func art_of(p: Dictionary) -> String:
	if Devices.is_hidden(p):
		return ""
	return str(p.get("art_down", "pressure_plate.pressed") if p.get("down", false) else p.get("art_up", "pressure_plate.up"))
