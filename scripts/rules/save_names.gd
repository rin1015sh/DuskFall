extends RefCounted
## 이름이 깨진 저장 되살리기(2026-12-27 저장 점검). save_migrate.gd가 부른다.
##   게임 도중 불러오거나 맵을 옮길 때 옛 세계의 같은 이름 노드가 아직 남아 있어, 새 생물이 "@Node@2378" 같은 이름을 받았다.
##   그 뒤에 한 저장은 파티도 적도 이름으로 짝을 맞출 수 없어 열리지 않았다(지금은 scene_flow._teardown_world가 옛 이름을 비운다).
##   동료는 명세의 이름으로, 주인공은 클래스 자리 이름으로, 맵의 생물은 번호 차례(= 맵에 놓은 차례)로 되돌린다.


static func broken(n: String) -> bool:
	return n.begins_with("@Node@") or n.begins_with("_Node_")


static func _number(n: String) -> int:
	return int(n.trim_prefix("@Node@").trim_prefix("_Node_"))


static func _bad_of(creatures: Dictionary) -> Array:
	var out: Array = creatures.keys().filter(broken)
	out.sort_custom(func(a: String, b: String) -> bool: return _number(a) < _number(b))
	return out


static func apply(snap: Dictionary) -> Dictionary:
	var w: Dictionary = snap["world"]
	var states: Dictionary = w.get("map_states", {})
	var members: Array = snap.get("party", []) + snap.get("roster", [])
	for m: String in states:
		var st: Dictionary = states[m]
		var fix := _map_names(m, st.get("creatures", {}), members, w)
		if not fix.is_empty():
			states[m] = _rename(st, fix)
	var all := _member_names(snap, members)
	all.merge(_map_names(str(w.get("map_id", "")), snap["creatures"], members, w, all.values()))
	return snap if all.is_empty() else _rename(snap, all)


## 파티·쉬는 동료: 깨진 이름 → 제 이름
static func _member_names(snap: Dictionary, members: Array) -> Dictionary:
	var out := {}
	var used: Array = members.filter(func(n: String) -> bool: return not broken(n))
	var ids := {}
	if members.any(broken):
		for m: Dictionary in RulesDB.entries_ro("map"):
			for info: Dictionary in m.get("spawns", []):
				if info.has("companion"):
					ids[str(info["companion"]["name"]["ko"])] = str(info["id"])
	for n: String in members:
		if not broken(n):
			continue
		var spec: Dictionary = snap["creatures"].get(n, {}).get("metas", {}).get("spec", {})
		var to := str(ids.get(str(spec.get("name", {}).get("ko", "")), ""))
		if to == "" or to in used:
			var many: Array = spec.get("classes", [])
			to = str(spec.get("class", "fighter")) if many.is_empty() else str(many[0]["class"])
			while to in used:
				to += "_b"
		used.append(to)
		out[n] = to
	return out


## 맵의 생물: 갓 지은 그 맵에서 짝이 없는 이름을 놓은 차례대로. 수가 안 맞으면 대화가 같은 것끼리만.
static func _map_names(map_id: String, creatures: Dictionary, members: Array, w: Dictionary, taken: Array = []) -> Dictionary:
	var bad := _bad_of(creatures).filter(func(n: String) -> bool:
		return not n in members and str(creatures[n].get("team", "")) != "party" and not creatures[n].has("made"))
	if bad.is_empty() or not RulesDB.has_entry("map", map_id):
		return {}
	var Sp: Variant = load("res://scripts/rules/story_spawns.gd")
	var b: Dictionary = load("res://scripts/rules/world_builder.gd").build(map_id, {"solo": true,
		"story": Sp.story_of(w.get("flags", {}), w.get("dialogue_tags", {}), [], w.get("gone", {}))})
	var free: Array = []
	for c: Node in b["foes"]:
		var n := str(c.name)
		if not creatures.has(n) and not n in members and not n in taken:
			free.append([n, str(c.get_meta("dialogue", ""))])
	for c: Variant in b["nodes"] + Sp.nodes(b["world"]):
		if is_instance_valid(c):
			c.free()
	var out := {}
	for i in bad.size():
		if free.size() == bad.size():
			out[bad[i]] = free[i][0]
			continue
		for f: Array in free:
			if not f[0] in out.values() and f[1] == str(creatures[bad[i]].get("metas", {}).get("dialogue", "")):
				out[bad[i]] = f[0]
				break
	return out


## 저장 안의 그 이름을 모두 바꾼다(생물 칸·파티 줄·주문을 건 이·횃불을 든 이·알아챔)
static func _rename(v: Variant, names: Dictionary) -> Variant:
	if v is Dictionary:
		var d := {}
		for k: Variant in v:
			d[names.get(k, k)] = _rename(v[k], names)
		return d
	if v is Array:
		return v.map(func(x: Variant) -> Variant: return _rename(x, names))
	return names.get(v, v) if v is String else v
