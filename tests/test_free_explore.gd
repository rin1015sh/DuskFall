extends "res://tests/test_case.gd"
## 자유 탐험 걷기(2026-11-29, Exploration live): 탐험 이동은 시간에 따라 걷고, 규칙 칸은 발이 칸 경계를 넘을 때 바뀐다.
## 함정·대화는 실제로 그 자리에 닿았을 때, 전투·대화가 열리면 그 자리에서 멈춘다. 묶인 파티원은 발자국을 따라 걷는다.

const ExplorationScript := preload("res://scripts/rules/exploration.gd")


func _ex(w: Dictionary, party: Array) -> Node:
	var ex: Node = own(ExplorationScript.new().setup(w, party))
	ex.live = true
	return ex


func _run(ex: Node, secs: float, dt: float = 1.0 / 30.0) -> void:
	var t := 0.0
	while t < secs:
		ex.advance(dt)
		t += dt


func _pc(extra: Dictionary = {}) -> Node:
	var v := {"team": "party", "hp_max": 30, "abilities": {"wis": 10, "dex": 10}}
	v.merge(extra, true)
	return make_creature(v)


## 바로 옮기지 않고 시간에 따라: 걷는 동안 칸이 하나씩 바뀌고, 끝나면 찍은 점에 선다
func test_walk_takes_time_and_stops_at_point() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	var arrived := [false]
	assert_true(ex.walk_to(p, Vector2i(6, 0), Vector2(6.8, 0.3), func() -> void: arrived[0] = true))
	assert_eq(g.cell_of(p), Vector2i(0, 0), "아직 출발 전")
	_run(ex, 0.5)
	var mid: Vector2i = g.cell_of(p)
	assert_true(mid.x > 0 and mid.x < 6, "걷는 중 %s" % mid)
	assert_true(absf(ex.pos_of(p).x - (float(mid.x) + 0.5)) <= 0.55, "규칙 칸 = 발 밑 칸")
	_run(ex, 2.0)
	assert_eq(g.cell_of(p), Vector2i(6, 0))
	assert_true(arrived[0], "도착 알림")
	assert_true(ex.pos_of(p).distance_to(Vector2(6.8, 0.3)) < 0.01, "찍은 점에 선다")
	assert_false(ex.is_walking(p))


## 함정은 실제로 그 칸에 닿을 때 발동한다(클릭한 순간이 아니라)
func test_trap_fires_when_reached() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var trap := {"id": "dart", "cell": [5, 0], "dc_find": 30, "dc_disarm": 12, "save": {"ability": "dex", "dc": 13},
		"effects": [{"type": "damage", "dice": "2d4", "damage_type": "piercing"}], "state": "armed"}
	w["traps"] = [trap]
	var ex := _ex(w, [p])
	Dice.force([1, 1, 1, 1, 1, 1, 1, 1, 4, 4])
	ex.walk_to(p, Vector2i(8, 0))
	_run(ex, 0.3)
	assert_eq(trap["state"], "armed", "아직 닿지 않음")
	_run(ex, 3.0)
	assert_eq(trap["state"], "spent", "닿으면 발동")


## 대화(또는 전투)가 열리면 그 자리에서 멈춘다
func test_walk_stops_where_interrupted() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	ex.walk_to(p, Vector2i(9, 0))
	_run(ex, 0.5)
	var at: Vector2i = g.cell_of(p)
	w["pending_dialogue"] = {"id": "", "npc": null}
	_run(ex, 2.0)
	assert_eq(g.cell_of(p), at, "멈춘 자리 그대로")
	assert_false(ex.is_walking(p))


## 전투가 시작되면 화면 위치는 칸 가운데로(연속 위치를 버린다)
func test_combat_snaps_to_cell_center() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	ex.walk_to(p, Vector2i(3, 0), Vector2(3.8, 0.8))
	_run(ex, 2.0)
	assert_true(ex.pos_of(p).distance_to(Vector2(3.8, 0.8)) < 0.01)
	w["turns"].in_combat = true
	ex.advance(0.03)
	assert_eq(ex.pos_of(p), Vector2(3.5, 0.5), "칸 가운데")
	w["turns"].in_combat = false


## 묶인 파티원은 리더 발자국을 따라 이어 걷는다(간격 FOLLOW_GAP 안팎)
func test_followers_trail_leader() -> void:
	var rows: Array = []
	for i in 3:
		rows.append("....................")
	var w := make_world(rows)
	var g: Node = w["grid"]
	var a := _pc()
	var b := _pc()
	g.place(a, Vector2i(2, 1))
	g.place(b, Vector2i(1, 1))
	var ex := _ex(w, [a, b])
	ex.walk_to(a, Vector2i(16, 1))
	_run(ex, 1.5)
	var gap: float = ex.pos_of(a).distance_to(ex.pos_of(b))
	assert_true(g.cell_of(b).x > 3, "따라 걷는 중 %s" % g.cell_of(b))
	assert_true(gap < ExplorationScript.FOLLOW_GAP * 2.2, "멀어지지 않음 %.2f" % gap)
	_run(ex, 4.0)
	assert_true(g.distance(g.cell_of(a), g.cell_of(b)) <= 2, "다 와서 곁에 %s %s" % [g.cell_of(a), g.cell_of(b)])
	assert_true(g.cell_of(a) != g.cell_of(b))


## 방향 걷기: 누르고 있는 동안 멈추지 않고 이어 걷고, 벽이면 옆으로 미끄러진다
func test_push_dir_keeps_walking() -> void:
	var w := make_world([
		"..........",
		"..........",
		"#########.",
	])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	var t := 0.0
	while t < 1.0:
		ex.push_dir(p, Vector2i(1, 0))
		ex.advance(1.0 / 30.0)
		t += 1.0 / 30.0
	var x: int = g.cell_of(p).x
	assert_true(x >= 3 and x <= 6, "1초에 4칸 남짓 %d" % x)
	# 오른쪽 아래(대각선)로 누르면 아래가 벽이라 오른쪽으로 미끄러진다
	g.move_creature(p, Vector2i(2, 1))
	ex.stop_all()
	ex.pos.erase(p)
	t = 0.0
	while t < 0.6:
		ex.push_dir(p, Vector2i(1, 1))
		ex.advance(1.0 / 30.0)
		t += 1.0 / 30.0
	assert_eq(g.cell_of(p).y, 1, "벽으로 들어가지 않음")
	assert_true(g.cell_of(p).x > 2, "옆으로 미끄러져 나아감")


## 순찰: 지점을 차례로 돌며, 의심하면 멈춘다
func test_patrol_walks_points() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(9, 0))
	var o := make_creature({"team": "enemy", "hp_max": 10})
	o.set_meta("patrol", [Vector2i(5, 0), Vector2i(0, 0)])
	g.place(o, Vector2i(0, 0))
	p.facing = Vector2i(1, 0)
	var ex := _ex(w, [p])
	_run(ex, 5.0)
	var seen: Vector2i = g.cell_of(o)
	assert_true(seen.x > 0, "순찰 지점으로 걸어감 %s" % seen)
	o.awareness[p] = {"state": "suspicious", "turns": 0}
	ex.stop_walk(o)
	var stay: Vector2i = g.cell_of(o)
	_run(ex, 3.0)
	assert_eq(g.cell_of(o), stay, "의심하면 순찰을 멈춘다")


## live가 아니면(테스트·시뮬레이션) walk_to도 즉시 옮긴다 — 옛 길 그대로
func test_not_live_is_instant() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex: Node = own(ExplorationScript.new().setup(w, [p]))
	assert_true(ex.walk_to(p, Vector2i(5, 0)))
	assert_eq(g.cell_of(p), Vector2i(5, 0))


## 걷기 밖에서 칸이 바뀌면(불러오기·순간이동) 옛 화면 자리를 버린다
func test_teleport_drops_old_position() -> void:
	var w := make_world([".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	ex.walk_to(p, Vector2i(5, 0))
	_run(ex, 0.4)
	g.move_creature(p, Vector2i(9, 0))
	_run(ex, 0.1)
	assert_false(ex.is_walking(p), "걷기를 그만둔다")
	assert_eq(ex.pos_of(p), Vector2(9.5, 0.5))


## 걷던 중 도약하면 옛 길을 이어 걷지 않고 착지 칸에 선다(연속 위치도 착지 칸 — 2026-12-01)
func test_jump_while_walking_stops_old_walk() -> void:
	var w := make_world(["..........", ".........."])
	var g: Node = w["grid"]
	var p := _pc()
	g.place(p, Vector2i(0, 0))
	var ex := _ex(w, [p])
	assert_true(ex.walk_to(p, Vector2i(9, 0)))
	_run(ex, 0.3)
	var at: Vector2i = g.cell_of(p)
	var land := at + Vector2i(0, 1) + Vector2i(1, 0)
	assert_true(ex.jump(p, land), "도약")
	assert_false(ex.is_walking(p), "옛 걷기 멈춤")
	assert_eq(ex.pos_of(p), ex.center_of(p, land), "연속 위치 = 착지 칸")
	_run(ex, 1.0)
	assert_eq(g.cell_of(p), land, "그 자리에 그대로")
