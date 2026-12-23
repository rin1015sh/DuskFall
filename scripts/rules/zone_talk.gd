extends RefCounted
## 구역 진입 대화(2026-12-16 — 스토리보드 엔진 요구 H6).
##   대화 데이터 `on_enter {map, zone, requires, priority, npc, once}`: 파티가 그 맵의 구역에 '새로' 들어서면(파티원 아무도 없던 구역에
##   누군가 발을 들이면) 대화를 연다. 맞는 것 중 priority가 가장 큰 하나. requires는 대화 선택지와 같은 문법.
##   구역이 여럿이면 on_enter를 목록으로(이세른의 편지 — 몰아붙였으면 부원장실, 아니면 관측대. 2026-12-23). once는 대화 하나에 한 번.
##   npc = 상대 생물의 스폰 id(그 생물이 살아 있어야 열림 — 카메라·적대·영입 효과의 상대). 비우면 상대 없는 장면(표지·문턱).
##   once(기본 true): 연 대화는 flags["seen_<대화 id>"]를 켜 다시 열지 않는다. 문턱처럼 '기다린다'가 있는 대화는 false —
##   그때는 requires로 끝(예: "!act2_started")을 건다. 구역에서 나갔다 다시 들어오면 다시 열린다.
##   맵에 들어선 첫 걸음은 기준만 잡는다(불러오기·맵 이동 직후 이미 서 있는 구역은 '들어섬'이 아니다).

const Dialogue := preload("res://scripts/rules/dialogue.gd")

static var _cache := {}  # map_id → [{"id": 대화 id, "on_enter": {...}}]


static func candidates(map_id: String) -> Array:
	if not _cache.has(map_id):
		var out: Array = []
		for d: Dictionary in RulesDB.entries("dialogue"):
			var oe: Variant = d.get("on_enter", [])
			for e: Dictionary in (oe if oe is Array else [oe]):
				if str(e.get("map", "")) == map_id:
					out.append({"id": d["id"], "on_enter": e})
		_cache[map_id] = out
	return _cache[map_id]


## 파티원 c가 cell에 들어선 뒤(exploration._on_enter_tile). 열 대화가 있으면 world.pending_dialogue를 채운다.
static func on_party_enter(world: Dictionary, c: Node, _cell: Vector2i) -> void:
	var cands := candidates(str(world.get("map_id", "")))
	if cands.is_empty():
		return
	var grid: Node = world["grid"]
	var now := {}
	for p: Node in world.get("party", []):
		if is_instance_valid(p) and not p.dead and grid.has_creature(p):
			for z: String in grid.zones(grid.cell_of(p)):
				now[z] = true
	var first := not world.has("zone_talk_inside")
	var before: Dictionary = world.get("zone_talk_inside", {})
	world["zone_talk_inside"] = now
	if first or world.has("pending_dialogue"):
		return
	var best: Dictionary = {}
	var best_p := -2147483648
	var best_npc: Node = null
	for d: Dictionary in cands:
		var oe: Dictionary = d["on_enter"]
		var z := str(oe.get("zone", ""))
		if not now.has(z) or before.has(z):
			continue
		if bool(oe.get("once", true)) and world.get("flags", {}).has("seen_" + str(d["id"])):
			continue
		var p := int(oe.get("priority", 0))
		if p <= best_p or not Dialogue.requires_met(world, oe.get("requires", [])):
			continue
		var npc: Node = null
		if oe.has("npc"):
			npc = _find(grid, str(oe["npc"]))
			if npc == null:
				continue  # 상대가 없거나 죽었다
		best = d
		best_p = p
		best_npc = npc
	if best.is_empty():
		return
	var speaker: Node = c
	if speaker == best_npc:
		# 동료가 상대인 장면(토르방과 리네): 다른 파티원이 말한다
		for p: Node in world.get("party", []):
			if p != best_npc and not p.dead:
				speaker = p
				break
	if bool(best["on_enter"].get("once", true)):
		if not world.has("flags"):
			world["flags"] = {}
		world["flags"]["seen_" + str(best["id"])] = true
	world["pending_dialogue"] = {"id": str(best["id"]), "npc": best_npc, "reason": "zone", "speaker": speaker}


static func _find(grid: Node, id: String) -> Node:
	for o: Node in grid.creatures():
		if str(o.name) == id and not o.dead:
			return o
	return null
