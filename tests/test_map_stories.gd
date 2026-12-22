extends "res://tests/test_case.gd"
## 이야기 흔적·들풀·바위 봉우리(2026-12-22 그래픽 전면 개선) — 모두 그림만: 걷는 칸을 막거나 막힌 것처럼 보이면 안 된다.

const WorldBuilder := preload("res://scripts/rules/world_builder.gd")
const MapView := preload("res://scenes/battle/map_view.gd")
const Stories := preload("res://scenes/battle/map_stories.gd")
const Meadow := preload("res://scenes/battle/map_meadow.gd")
const Crags := preload("res://scenes/battle/ruin_crags.gd")
const DungeonKit := preload("res://scenes/kit/dungeon_kit.gd")
const MAPS := ["ashbrook_vale", "vartan_march", "amber_fields", "house_of_evening"]


func _ruin_view(rows: Array, art: Dictionary) -> Array:
	var g := make_grid(rows, "grass")
	var root: Node3D = own(Node3D.new())
	var view: Node3D = MapView.new()
	root.add_child(view)
	var sorted := Node3D.new()
	root.add_child(sorted)
	var a := {"terrain": "ruin", "surround": false}
	a.merge(art, true)
	view.build(g, sorted, {"art": a})
	return [g, view]


## 묶음에 쓰는 그림은 키트에 있고, 서 있는 것은 허리 아래(1칸 높이 = 64px 미만)거나 땅에 꽂힌 칼뿐
func test_scene_art_low() -> void:
	var kit: RefCounted = DungeonKit.open()
	for sid: String in Stories.SCENES:
		for it: Array in Stories.SCENES[sid]:
			assert_true(kit.has(it[0]), "%s 그림 %s" % [sid, it[0]])
			if it[1] != "":
				assert_true(kit.variants(it[0]).has(it[1]), "%s %s.%s" % [sid, it[0], it[1]])
			if String(kit.info(it[0]).get("layer", "")) == "stand" and it[0] != "planted_sword":
				assert_true(kit.origin(it[0], it[1]).y <= 72.0, "%s %s.%s 낮은 것만" % [sid, it[0], it[1]])


## 맵의 이야기 자리는 걷는 땅 위, 이야기 종류·조건이 맞다
func test_story_places() -> void:
	for id: String in MAPS:
		var b := WorldBuilder.build(id, {})
		for n: Node in b.get("nodes", []):
			own(n)
		var g: Node = own(b["world"]["grid"])
		var list: Array = RulesDB.get_entry("map", id)["art"].get("stories", [])
		assert_true(list.size() >= 5, "%s 이야기 자리" % id)
		for d: Dictionary in list:
			var c := Vector2i(int(d["at"][0]), int(d["at"][1]))
			assert_true(Stories.SCENES.has(d["scene"]), "%s %s" % [id, d["scene"]])
			assert_true(g.in_bounds(c) and not g.has_flag(c, "wall") and not g.has_flag(c, "impassable"), "%s %s 걷는 땅" % [id, c])


## 깃발에 따라 나타나고 사라진다, 전투 흔적은 한 칸에 두 겹까지
func test_flags_and_traces() -> void:
	var gv := _ruin_view(["........", "........", "........", "........"], {"stories": [
		{"scene": "settled_in", "at": [3, 2], "when": ["saved"]}, {"scene": "family_fled", "at": [3, 2], "when": ["!saved"]}]})
	var w := {"grid": gv[0], "flags": {}}
	var st: Node = Stories.new()
	gv[1].add_child(st)
	st.setup(gv[1], w)
	assert_true(st._made.has(1) and not st._made.has(0), "구하기 전")
	w["flags"]["saved"] = true
	st.refresh()
	assert_true(st._made.has(0) and not st._made.has(1), "구한 뒤")
	for i in 5:
		st._trace("blood_splat", "drops", Vector2i(5, 1), 0.5)
	assert_eq(st._traces.size(), 2, "한 칸 두 겹까지")
	for i in Stories.MAX_TRACES + 20:
		st._trace("scorch", "a", Vector2i(i % 8, (i / 8) % 4), 0.5)
	assert_true(st._traces.size() <= Stories.MAX_TRACES, "모두 60개까지")


## 들풀 무리 표의 그림이 모두 있고, 넓은 바닥 얼룩은 그림만(바닥 종류·높이 그대로)
func test_meadow_and_ground() -> void:
	var dk: RefCounted = DungeonKit.open("res://assets/pixel_decor/kit.json")
	for gr: String in Meadow.GROUPS:
		for r: Array in Meadow.GROUPS[gr]:
			assert_true(dk.variants(r[0]).has(r[1]), "%s %s.%s" % [gr, r[0], r[1]])
	assert_eq(dk.variants("stones").size(), 4)
	var gv := _ruin_view(["....", "....", "....", "...."], {"ground_vary": false})
	for c: Vector2i in gv[0].all_cells():
		assert_eq(gv[1].ruin_t.top_key(c), "grass", "끄면 얼룩 없음")


## 바위 봉우리는 바위 벽 칸에만 선다
func test_crags_on_rock_only() -> void:
	var gv := _ruin_view(["..........", ".########.", ".########.", ".########.", ".########.", ".########.", "..........", "..........", "..........", ".........."], {"ruin_walls": "rock"})
	var cr: RefCounted = Crags.new(gv[1])
	var n := 0
	for c: Vector2i in gv[0].all_cells():
		if cr.spot(c, 1.0):
			n += 1
			assert_true(gv[0].has_flag(c, "wall"), "벽 칸 %s" % c)
	assert_true(n > 0, "설 자리")
