extends "res://tests/test_case.gd"
## 바르탄 영지(vartan_march, 2026-12-18 — 황혼낙하 1막 5절): 언덕길과 이어지고, 장원 무단 침입·헌납의 밤·초소 등잔이 맵에 붙어 있다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const Levers := preload("res://scripts/rules/levers.gd")


func _built(story: Dictionary = {}) -> Dictionary:
	var b := WorldBuilder.build("vartan_march", {"story": story})
	for n: Node in b.get("nodes", []):
		own(n)
	own(b["world"]["grid"])
	return b["world"]


func _story(flags: Dictionary) -> Dictionary:
	return {"flags": flags, "dialogue_tags": {}, "party": [], "gone": {}}


func _names(w: Dictionary) -> Array:
	return w["grid"].creatures().map(func(c: Node) -> String: return str(c.name))


func _by_id(w: Dictionary, id: String) -> Node:
	for c: Node in w["grid"].creatures():
		if str(c.name) == id:
			return c
	return null


func test_links_with_ember_road() -> void:
	var vm: Dictionary = RulesDB.get_entry("map", "vartan_march")
	var er: Dictionary = RulesDB.get_entry("map", "ember_road")
	var ids := func(m: Dictionary) -> Array: return m["spawns"].map(func(s: Dictionary) -> String: return str(s["id"]))
	for tr: Dictionary in vm["transitions"]:
		assert_eq(tr["to"], "ember_road")
		assert_true(str(tr["spawn"]) in ids.call(er))
	var back: Array = er["transitions"].filter(func(t: Dictionary) -> bool: return t["to"] == "vartan_march")
	assert_true(back.size() > 0, "언덕길에서 영지로 가는 칸")
	for tr: Dictionary in back:
		assert_true(str(tr["spawn"]) in ids.call(vm))


func test_manor_is_private_and_guards_neutral() -> void:
	var w := _built()
	assert_eq(w["private_zones"].size(), 1)
	assert_eq(w["private_zones"][0]["faction"], "vartan_manor")
	var g := _by_id(w, "manor_guard_0")
	assert_true(g != null and g.team == "neutral" and g.faction == "vartan_manor", "장원 경비는 중립 보초")


func test_tithe_night_cast_and_flags() -> void:
	var w := _built()
	for id in ["odric", "iren", "tithe_monk_0", "tithe_guard_0", "bound_refugee_0"]:
		assert_true(id in _names(w), "%s가 동문에 있다" % id)
	assert_true(_by_id(w, "odric").has_meta("retreat"), "오드릭은 쓰러지기 전에 항복한다")
	assert_eq(_by_id(w, "bound_refugee_0").display_name["ko"], "묶인 피난민", "스폰 이름")
	var given := _built(_story({"act1_refugees_given": true}))
	assert_false("odric" in _names(given), "넘긴 뒤 오드릭은 장원으로")
	assert_false("bound_refugee_0" in _names(given), "넘긴 사람들은 떠났다")
	assert_true("iren" in _names(given), "호송 장면을 위해 이렌은 남는다")
	var withdrew := _built(_story({"iren_withdrew": true}))
	assert_false("iren" in _names(withdrew))
	assert_false("tithe_monk_0" in _names(withdrew))
	assert_true("odric" in _names(withdrew))


func test_orso_only_after_blackmail() -> void:
	assert_false("orso" in _names(_built()))
	assert_true("orso" in _names(_built(_story({"act1_odric_blackmailed": true}))))


func test_watch_lamp_lever_freezes_wraiths() -> void:
	var w := _built()
	var grid: Node = w["grid"]
	var wraith := _by_id(w, "amber_wraith_0")
	assert_true(wraith != null)
	assert_true(grid.light_at(grid.cell_of(wraith)) != grid.Light.BRIGHT, "등잔이 꺼져 있으면 망령 자리는 어둑")
	var hero := make_creature({"team": "party"})
	grid.place(hero, Vector2i(134, 51))
	var r: Dictionary = Levers.pull(w, Vector2i(134, 50), hero)
	assert_true(r.get("ok", false), "초소 등잔 지렛대")
	assert_eq(grid.light_at(grid.cell_of(wraith)), grid.Light.BRIGHT, "등잔을 켜면 망령 자리가 밝다")


## 스테이지 개별화(2026-12-24): 광산 갱도 → 포도주 방, 온실 난로 굴 → 장원 지하, 유물 보관실 바닥 뚜껑문은 위에서만 빗장을 연다.
func test_manor_has_back_ways() -> void:
	var w := _built()
	var m: Dictionary = RulesDB.get_entry("map", "vartan_march")
	assert_true(m["links"].size() >= 3, "맵 연결 셋(집 층계는 따로 더해진다)")
	var r: Dictionary = preload("res://scripts/rules/map_check.gd").run(w["grid"], m)["reached"]
	for l: Dictionary in m["links"]:
		for k: String in ["a", "b"]:
			var c := Vector2i(int(l[k][0]), int(l[k][1]))
			assert_true(r.has(c) or r.has(c + Vector2i(0, 1)) or r.has(c + Vector2i(1, 0)), "이어진 자리에 닿는다 %s" % c)
	var manor: Dictionary = m["houses"].filter(func(h: Dictionary) -> bool: return h["id"] == "vartan_manor")[0]
	assert_eq(manor["links"][0]["bar"]["flag"], "vm_vault_hatch")
	assert_eq(manor["links"][0]["bar"]["end"], "a")
