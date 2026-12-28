extends "res://tests/test_case.gd"
## 플래그로 나타나고 사라지는 인물(2026-12-16): 맵 스폰 when — 지을 때, 플래그가 바뀔 때, 동료·전투는 건드리지 않음.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const StorySpawns := preload("res://scripts/rules/story_spawns.gd")
const Quests := preload("res://scripts/rules/quests.gd")
const MapLoader := preload("res://scripts/rules/map_loader.gd")


func _build(map_id: String, flags: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build(map_id, {"story": StorySpawns.story_of(flags, {}, [])})
	for n: Node in b["nodes"]:
		own(n)
	return b["world"]


func _named(w: Dictionary, id: String) -> Node:
	return w["held_spawns"][id]["c"]


func test_camp_sayra_only_after_truce_and_saved() -> void:
	var w := _build("camp")
	var sayra := _named(w, "sayra")
	assert_false(w["grid"].has_creature(sayra), "조건 전에는 캠프에 없다")
	var w2 := _build("camp", {"act1_refugees_saved": true, "ashcloak_truce": true})
	var s2 := _named(w2, "sayra")
	assert_true(w2["grid"].has_creature(s2), "선 루트 + 휴전이면 있다")
	assert_eq(str(s2.get_meta("dialogue", "")), "recruit_sayra")


func test_flag_change_places_and_removes_live() -> void:
	var w := _build("ashbrook_vale")
	var g: Node = w["grid"]
	var gob := _named(w, "farm_settler_a")
	assert_false(g.has_creature(gob))
	w["flags"] = {"goblins_resettled": true}
	Quests.apply_flags(w)
	assert_true(g.has_creature(gob), "플래그가 켜지면 나타난다")
	assert_eq(gob.team, "neutral")
	assert_eq(g.cell_of(gob), Vector2i(22, 112))
	w["flags"].erase("goblins_resettled")
	Quests.apply_flags(w)
	assert_false(g.has_creature(gob), "조건이 깨지면 사라진다")


func test_recruited_and_combat_untouched() -> void:
	var w := _build("camp", {"act1_refugees_saved": true, "ashcloak_truce": true})
	var g: Node = w["grid"]
	var sayra := _named(w, "sayra")
	sayra.team = "party"
	w["flags"] = {}
	Quests.apply_flags(w)
	assert_true(g.has_creature(sayra), "영입한 동료는 조건이 깨져도 남는다")
	var w2 := _build("ashbrook_vale")
	var gob := _named(w2, "farm_settler_b")
	w2["turns"].in_combat = true
	w2["flags"] = {"goblins_resettled": true}
	assert_eq(StorySpawns.sync(w2), 0, "전투 중에는 바꾸지 않는다")
	assert_false(w2["grid"].has_creature(gob))


func test_loader_passes_when() -> void:
	# 맵 로더가 스폰 정보에 when을 넘긴다(story_id·death_flags도 같은 목록 — 예전엔 빠져 사망 플래그가 맵에서 안 켜졌다)
	var w := make_world(["."])
	var loaded := MapLoader.load_into(w["grid"], w["surfaces"], MapLoader.load_map("camp"))
	assert_eq(loaded["spawn_info"]["sayra"].get("when", []), ["act1_refugees_saved", "ashcloak_truce"])


## 동료를 들이는 모든 대화: 깃발이 합류보다 먼저 켜져도 동료가 그 자리에 서 있다(2026-12-28 — 넷이 다음 맵까지 보이지 않던 버그)
func test_recruits_stay_on_the_map() -> void:
	var tried := 0
	for d: Dictionary in RulesDB.entries("dialogue"):
		for lists: Array in _effect_lists(d):
			if not lists.any(func(e: Dictionary) -> bool: return e.get("type", "") == "recruit"):
				continue
			for m: Dictionary in RulesDB.entries("map"):
				for s: Dictionary in m.get("spawns", []):
					var talks: Array = [s.get("dialogue", "")] + s.get("posts", []).map(func(p: Dictionary) -> String: return str(p.get("dialogue", "")))
					if not str(d["id"]) in talks or not s.has("when") or str(m["id"]).begins_with("camp"):
						continue
					var w := _build(str(m["id"]))
					var c := _named(w, str(s["id"]))
					if not w["grid"].has_creature(c):
						continue
					var hero: Node = w["party"][0]
					w["party"] = [hero]  # 빈자리가 있을 때
					var talk: RefCounted = load("res://scripts/rules/dialogue.gd").start(w, str(d["id"]), hero, c)
					talk._apply(lists)
					tried += 1
					assert_true(c in w["party"], "%s 합류" % d["id"])
					assert_true(w["grid"].has_creature(c), "%s: 합류한 %s가 %s에 서 있다" % [d["id"], s["id"], m["id"]])
	assert_true(tried >= 4, "살펴본 합류 %d" % tried)


func _effect_lists(o: Variant) -> Array:
	var out: Array = []
	if o is Dictionary:
		for k: String in o:
			if o[k] is Array and k in ["effects", "on_enter"]:
				out.append(o[k])
			out.append_array(_effect_lists(o[k]))
	elif o is Array:
		for x: Variant in o:
			out.append_array(_effect_lists(x))
	return out
