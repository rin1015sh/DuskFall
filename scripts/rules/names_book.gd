extends RefCounted
## 이름의 책(2026-12-25, 룰북 5단계 — 기획서 6-9 ②). 우리 손에 끝난 이름이 적힌다.
## 새로 저장하는 것은 읽어 준 이름뿐이다(world.names_read) — 나머지는 이미 있는 깃발 dead_<id>·spared_<id>에서 읽는다.
## 한 줄 글은 data/content/name_lines.json(id = 스폰 story_id). 대화 조건 names:none · names:unread · names:read, 효과 {"type": "names_rite"}.


## 적힌 이름들(데이터 차례대로): [{"id", "name", "text", "read"}]
static func written(world: Dictionary) -> Array:
	var flags: Dictionary = world.get("flags", {})
	var done: Dictionary = world.get("names_read", {})
	var out: Array = []
	for n: Dictionary in RulesDB.entries_ro("name_line"):
		var id := str(n["id"])
		if flags.has("dead_" + id) and not flags.has("spared_" + id):
			out.append({"id": id, "name": n["name"], "text": n["text"], "read": done.has(id)})
	return out


static func met(world: Dictionary, v: String) -> bool:
	var all := written(world)
	match v:
		"none":
			return all.is_empty()
		"unread":
			return all.any(func(n: Dictionary) -> bool: return not n["read"])
		"read":
			return not all.is_empty() and all.all(func(n: Dictionary) -> bool: return n["read"])
	return false


## 소리 내 읽는다: 적힌 이름 모두에 줄이 그어진다
static func rite(world: Dictionary) -> int:
	var done: Dictionary = world.get_or_add("names_read", {})
	var n := 0
	for e: Dictionary in written(world):
		if not e["read"]:
			done[e["id"]] = true
			n += 1
	if n > 0:
		Dice.log_text("이름 %d개를 소리 내 읽었다" % n)
	return n
