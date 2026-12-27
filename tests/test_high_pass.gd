extends "res://tests/region_case.gd"
## 고갯길(2026-12-27)과 자연 지형 길: 두 길이 모두 이어지고, 좁은 길에서 떨어져도 8단을 넘지 않으며, 맵 사이 높이가 맞고, 늦은 편지 퀘스트가 돈다.

const MAP := "high_pass"
const DIRS: Array[Vector2i] = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]


## start에서 걸어서(높이 차 1까지) 닿는 칸. shut 칸은 막힌 것으로 친다.
func _reach(g: Node, start: Vector2i, shut: Dictionary = {}) -> Dictionary:
	var seen := {start: true}
	var todo: Array[Vector2i] = [start]
	while not todo.is_empty():
		var c: Vector2i = todo.pop_back()
		for d: Vector2i in DIRS:
			var n := c + d
			if seen.has(n) or shut.has(n) or not g.in_bounds(n) or g.blocks_movement(n) or absi(g.height(n) - g.height(c)) > 1:
				continue
			seen[n] = true
			todo.append(n)
	return seen


func test_two_ways_across() -> void:
	var g: Node = built(MAP)["grid"]
	assert_true(_reach(g, Vector2i(4, 12)).has(Vector2i(54, 67)), "들머리에서 관문 쪽까지")
	var arch := {}
	for y in range(20, 27):
		arch[Vector2i(38, y)] = true
	assert_true(_reach(g, Vector2i(4, 12), arch).has(Vector2i(54, 67)), "돌다리 없이 염소길로")
	var goat := {}
	for x in range(40, 62):
		goat[Vector2i(x, 32)] = true
	assert_true(_reach(g, Vector2i(4, 12), goat).has(Vector2i(54, 67)), "염소길 없이 돌다리와 능선으로")


func test_falls_are_survivable() -> void:
	for m: Array in [[MAP, Vector2i(4, 12)], ["ember_road", Vector2i(-1, -1)], ["ashbrook_vale", Vector2i(-1, -1)], ["amber_fields", Vector2i(8, 70)], ["vartan_march", Vector2i(6, 132)]]:
		var w := built(m[0])
		var g: Node = w["grid"]
		var start: Vector2i = m[1] if m[1].x >= 0 else g.cell_of(who(w, "fighter"))
		var worst := 0
		for c: Vector2i in _reach(g, start):
			for d: Vector2i in DIRS:
				if g.in_bounds(c + d) and not g.blocks_movement(c + d):
					worst = maxi(worst, g.height(c) - g.height(c + d))
		assert_true(worst <= 8, "%s 가장 깊은 낙차 %d단" % [m[0], worst])


## 맵이 바뀌는 자리: 떠나는 칸과 도착 칸의 높이가 두 단 안에서 같다(언덕길–바르탄 / 호박 평원–고갯길–관문)
func test_seams_match() -> void:
	for pair: Array in [["ember_road", "vartan_march"], ["vartan_march", "ember_road"], ["amber_fields", MAP], [MAP, "amber_fields"], [MAP, "seventh_gate"], ["seventh_gate", MAP]]:
		var a: Node = built(pair[0])["grid"]
		var b: Node = built(pair[1])["grid"]
		var seen := 0
		for t: Dictionary in RulesDB.get_entry("map", pair[0])["transitions"]:
			if t["to"] != pair[1]:
				continue
			for s: Dictionary in RulesDB.get_entry("map", pair[1])["spawns"]:
				if s["id"] == t["spawn"]:
					seen += 1
					var gap := absi(a.height(Vector2i(int(t["cell"][0]), int(t["cell"][1]))) - b.height(Vector2i(int(s["cell"][0]), int(s["cell"][1]))))
					assert_true(gap <= 2, "%s → %s 높이 차 %d" % [pair[0], pair[1], gap])
		assert_true(seen > 0, "%s → %s 이동 칸이 있다" % pair)


func test_late_mail() -> void:
	var w := built(MAP)
	talk(w, "hp_dorrin", "dorrin", ["bag", "promise"])
	assert_true(flag(w, "hp_asked"))
	w["dialogue_tags"]["hp_bag"] = true
	talk(w, "hp_dorrin", "dorrin", ["send"])
	assert_true(flag(w, "hp_bag_back") and flag(w, "hp_sent"), "자루를 돌려주었다")
	var again: RefCounted = Dialogue.start(w, "hp_dorrin", w["party"][0], who(w, "dorrin"))
	assert_eq(again.node_id, "sent", "다시 만나면 또 부탁하지 않는다")


## 갈 수 없는 벼랑 위를 눌러도 멈추지 않는다: 뛰어 볼 자리마다 온 맵을 뒤지지 않고, 답은 칸마다 뒤진 것과 같다
func test_jump_spot_same_answer_and_quick() -> void:
	var w := built(MAP)
	var ex: Node = w["explore"]
	var g: Node = w["grid"]
	var o: Node = who(w, "rogue")
	for t: Array in [[Vector2i(6, 14), Vector2i(15, 19)], [Vector2i(16, 20), Vector2i(25, 24)], [Vector2i(50, 20), Vector2i(57, 40)], [Vector2i(50, 26), Vector2i(4, 14)]]:
		g.move_creature(o, t[0])
		var slow := _slow_spot(g, ex, o, t[1])
		assert_eq(ex._jump_spot(o, t[1], []), slow, "%s → %s" % t)
	g.move_creature(o, Vector2i(6, 14))
	var t0 := Time.get_ticks_msec()
	ex._jump_spot(o, Vector2i(15, 19), [])
	assert_true(Time.get_ticks_msec() - t0 < 400, "빨리 끝난다 %dms" % (Time.get_ticks_msec() - t0))


func _slow_spot(g: Node, ex: Node, o: Node, to: Vector2i) -> Vector2i:
	var from: Vector2i = g.cell_of(o)
	var reach: int = ex.Combat.jump_distance(o)
	var best := Vector2i(-1, -1)
	var key := Vector2i(1 << 20, 1 << 20)
	for dy in range(-reach, reach + 1):
		for dx in range(-reach, reach + 1):
			var n := from + Vector2i(dx, dy)
			if n == from or not g.in_bounds(n) or g.blocks_movement(n) or g.creature_at(n) != null or g.height(n) - g.height(from) > 1 or not g.has_line_of_sight(from, n, true):
				continue
			g._placement[o]["cell"] = n
			var ok: bool = n == to or not g.find_path(o, to).is_empty()
			g._placement[o]["cell"] = from
			var k := Vector2i(maxi(0, g.height(from) - g.height(n)), g.distance(n, to))
			if ok and (k.x < key.x or (k.x == key.x and k.y < key.y)):
				best = n
				key = k
	return best
