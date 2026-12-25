extends RefCounted
## 일곱 번의 종(2026-12-25, 룰북 5단계 — 이 게임만의 시간): 시계가 아니라 내가 한 큰일이 해를 내린다. 휴식은 종을 울리지 않는다.
## data/content/bells.json 순서대로 1~7. 조건(when — 대화 requires와 같은 문법, left = 그 맵을 다녀온 뒤 다른 맵)이 맞으면 울린다.
## 울리면: world.bell = n, 깃발 bell_<n>(인물 when·빛 대본·대화가 이것을 본다) · 수배가 한 단계 식고 · 소문이 이웃 공동체로 번지고 ·
##   상점의 마법 진열과 되사기가 바뀌고(shop.gd가 bell을 본다) · 세상의 소식이 일지에 남는다 · EventBus.on_bell.
## 뜻은 2막 끝에 점등인이 말한다. 그때까지 화면은 종소리와 소식만 보여 준다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")
const LAST := 7


static func now(world: Dictionary) -> int:
	return int(world.get("bell", 1))


## 이야기 깃발·맵이 바뀐 뒤(quests.apply_flags). 앞 종을 건너뛰어 맞으면(옛 저장) 조용히 거기까지 센다. 결과: 울린 수
static func sync(world: Dictionary) -> int:
	if not world.has("flags") or not world.has("map_id"):
		return 0
	var top := now(world)
	for b: Dictionary in RulesDB.entries_ro("bell"):
		if int(b["n"]) > top and _due(world, b):
			top = int(b["n"])
	var from := now(world)
	for n in range(from + 1, top + 1):
		_ring(world, n, top - from > 1 and n < top)
	return top - from


static func _due(world: Dictionary, b: Dictionary) -> bool:
	if b.has("left"):
		var been: Dictionary = world.get("map_states", {})
		if str(world["map_id"]) == str(b["left"]) or not been.has(str(b["left"])):
			return false
	return Dialogue.requires_met(world, b.get("when", []))


static func _ring(world: Dictionary, n: int, quiet: bool) -> void:
	world["bell"] = n
	world["flags"]["bell_%d" % n] = true
	load("res://scripts/rules/law.gd").cool(world)
	spread(world)
	world.erase("shop_buyback")
	var lines := news_of(world, n)
	world.get_or_add("news", []).append_array(lines.map(func(l: Dictionary) -> Dictionary: return {"bell": n, "text": l}))
	if not quiet:
		Dice.log_text("종이 울린다(%d)" % n)
		EventBus.on_bell.emit({"n": n, "news": lines})


## 이 선택지를 고르면 종이 울리나(대화 창이 미리 알린다 — 숨은 시간 제한이 되지 않게). 그 자리에서 이어지는 노드까지만 본다
static func weighs(world: Dictionary, nodes: Array, o: Dictionary) -> bool:
	var fx: Array = (o.get("effects", []) as Array).duplicate()
	for nd: Dictionary in nodes:
		if str(nd["id"]) == str(o.get("goto", "")):
			fx.append_array(nd.get("effects", []))
	var sets: Array = fx.filter(func(e: Dictionary) -> bool: return str(e["type"]) == "set_flag").map(func(e: Dictionary) -> String: return str(e["flag"]))
	if sets.is_empty():
		return false
	for b: Dictionary in RulesDB.entries_ro("bell"):
		if int(b["n"]) <= now(world) or b.has("left"):
			continue
		for w: String in b.get("when", []):
			if sets.any(func(f: String) -> bool: return f in w.split("|")):
				return true
	return false


## 이 종의 소식 가운데 조건이 맞는 것(세 줄까지)
static func news_of(world: Dictionary, n: int) -> Array:
	var out: Array = []
	for b: Dictionary in RulesDB.entries_ro("bell"):
		if int(b["n"]) != n:
			continue
		for l: Dictionary in b.get("news", []):
			if out.size() < 3 and Dialogue.requires_met(world, l.get("when", [])):
				out.append(l["text"])
	return out


## 소문: 마음이 뚜렷한 공동체(±2 넘게)의 이웃이 같은 쪽으로 한 걸음 기운다. 한 공동체가 같은 마음을 두 번 퍼뜨리지 않는다(told).
static func spread(world: Dictionary) -> void:
	var st: Dictionary = world.get("standing", {})
	var add := {}
	for com: Dictionary in RulesDB.entries_ro("community"):
		var row: Dictionary = st.get(str(com["id"]), {})
		var v := int(row.get("value", 0))
		if absi(v) < 2 or int(row.get("told", 0)) == signi(v):
			continue
		row["told"] = signi(v)
		for nb: String in com.get("neighbors", []):
			add[nb] = int(add.get(nb, 0)) + signi(v)
	for nb: String in add:
		load("res://scripts/rules/deeds.gd").shift(world, nb, signi(int(add[nb])), {"ko": "떠도는 소문을 들었다", "en": "They heard what people are saying"})
