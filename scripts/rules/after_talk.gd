extends RefCounted
## 대화 뒤 동료의 한마디(2026-12-24): 대화 데이터 `after` [{who, requires, text}] — who = 동료 이름(생물 이름), requires = 대화 선택지와 같은 문법.
## 파티에 살아 있는 동료만, 대화마다 한 사람 한 번(flags["bark_<대화>_<이름>"]). 화면이 대화 창을 닫을 때 부른다.

const Dialogue := preload("res://scripts/rules/dialogue.gd")


static func lines(world: Dictionary, data: Dictionary) -> Array:
	var out: Array = []
	if not data.has("after"):
		return out
	if not world.has("flags"):
		world["flags"] = {}
	for a: Dictionary in data["after"]:
		var key := "bark_%s_%s" % [str(data["id"]), str(a["who"])]
		if world["flags"].has(key) or not Dialogue.requires_met(world, a.get("requires", [])):
			continue
		for p: Node in world.get("party", []):
			if str(p.name) == str(a["who"]) and not p.dead:
				world["flags"][key] = true
				out.append({"who": p, "text": a["text"]})
				break
	return out
