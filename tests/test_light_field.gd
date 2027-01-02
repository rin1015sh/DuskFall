extends "res://tests/test_case.gd"
## 빛 3단계(2027-01-02 — docs/art/rework/log/L1_light.md): 불이 드리우는 그림자·재질 결·창 빛·발자리·막음 연출.

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const LampField := preload("res://scenes/battle/lamp_field.gd")
const StepField := preload("res://scenes/battle/step_field.gd")
const WindowLight := preload("res://scenes/battle/window_light.gd")
const LightField := preload("res://scenes/battle/light_field.gd")
const Guard := preload("res://scenes/battle/vfx_guard.gd")
const Ruin := preload("res://scenes/battle/terrain_ruin.gd")


## 그림자 판의 셋째 축(x·z)은 판 가운데에서 발까지 — 셰이더가 발을 축으로 불 반대쪽에 눕힌다. 어긋나면 그림자가 발에서 떨어진다
func test_cast_axis_points_at_foot() -> void:
	for flip: bool in [false, true]:
		var sh := Sprite3D.new()
		sh.set_meta("cast_len", 0.5)
		Kit3D.set_cast_transform(sh, Vector2(20, 60), Vector2(48, 64), 1.0 / 32.0, flip)
		var foot := sh.transform.origin + sh.transform.basis.z
		assert_true(Vector2(foot.x, foot.z).length() < 0.0001, "발은 원점 %s" % foot)
		sh.free()


## 인스턴스 셰이더 값은 4,096개가 한도(GL Compatibility) — 소품마다 쓰면 큰 맵에서 모자라 그림자가 틀어졌다
func test_no_instance_uniforms() -> void:
	for dir: String in ["res://scenes/kit", "res://scenes/battle"]:
		for f: String in DirAccess.get_files_at(dir):
			if f.ends_with(".gdshader") or f.ends_with(".gdshaderinc"):
				assert_false("\ninstance uniform" in FileAccess.get_file_as_string(dir + "/" + f), f)


func test_flicker_by_kind() -> void:
	assert_true(LampField.flicker_of("campfire") > LampField.flicker_of("lantern_post"), "모닥불이 등불보다 일렁인다")
	assert_true(LampField.flicker_of("lantern_post") > LampField.flicker_of("moon_shaft"), "등불이 달빛보다")
	assert_true(LampField.flicker_of("evening_lamp") < 0.3, "저녁 등은 고르다")


## 결 세기: 돌 > 나무 > 풀. 표의 키는 겹치지 않는다
func test_grain_table() -> void:
	var seen := {}
	var last := 9.0
	for row: Array in Ruin.GRAIN:
		assert_true(float(row[0]) < last, "센 것부터")
		last = float(row[0])
		for k: String in row[1]:
			assert_false(seen.has(k), "겹친 키 " + k)
			seen[k] = float(row[0])
	assert_true(seen["masonry"] > seen["planks"] and seen["planks"] > seen["grass"], "돌 > 나무 > 풀")


class FakeWho extends Node:
	var dead := false
	var altitude := 0


## 걸으면 자국이 남고, 멈춰 있으면 RISE초 뒤 사라진다
func test_step_marks_fade() -> void:
	StepField.clear()
	var who := FakeWho.new()
	var v := Node3D.new()
	Engine.get_main_loop().root.add_child(v)
	var views := {who: v}
	StepField.update(views, Vector3.ZERO, 0.1)
	assert_eq(StepField._marks.size(), 0, "선 자리만")
	v.position.x = 0.6
	StepField.update(views, Vector3.ZERO, 0.1)
	assert_eq(StepField._marks.size(), 1, "걸은 자국 하나")
	for k in 40:
		v.position.x += 0.5
		StepField.update(views, Vector3.ZERO, 0.01)
	assert_true(StepField._marks.size() <= StepField.MAX / 2, "많아도 표를 넘지 않는다")
	StepField.update(views, Vector3.ZERO, StepField.RISE + 0.1)
	assert_eq(StepField._marks.size(), 0, "다 일어났다")
	who.altitude = 2
	StepField.update(views, Vector3.ZERO, 0.1)
	assert_eq(StepField._last.size(), 0, "떠 있으면 밟지 않는다")
	StepField.clear()
	v.free()
	who.free()


class FakeBuildings:
	const HT := 0.27
	var list: Array = []
	var walls := {}
	func _own(_i: int, c: Vector2i) -> bool: return walls.has(c)
	func _base(_c: Vector2i) -> float: return 0.0


## 창 빛은 창 안쪽 바닥에만: 벽에 걸리면 버리고, 집 밖으로 나가지 않는다
func test_window_light_on_floor() -> void:
	var m := FakeBuildings.new()
	var b := {"rect": Rect2i(0, 0, 8, 6)}
	m.list.append(b)
	for x in 8:
		m.walls[Vector2i(x, 5)] = true
	var pane := [2.2, 2.8, 1.0, 1.8, 5.77, 0.0]
	var mi := WindowLight.build(m, b, [pane])
	assert_true(mi != null, "창 하나 = 조각 하나")
	if mi != null:
		var box := mi.mesh.get_aabb()
		assert_true(box.end.z < 5.0 and box.position.x > 2.2, "방 안, 해 반대쪽(동북)으로")
		mi.free()
	m.walls[Vector2i(3, 4)] = true
	assert_true(WindowLight.build(m, b, [pane]) == null, "벽에 걸리면 없다")


## 막음은 연출만 고른다: 갑옷·방패 몫이 없었으면 맞았을 굴림
func test_guard_blocked() -> void:
	var t := Node.new()
	var res := {"target": t, "hit": false, "natural": 9, "total": 14, "ac": 18, "ac_bonus": 0}
	assert_false(Guard.blocked(res), "맨몸은 피한다")
	t.set_meta("armor", "chain_mail")
	assert_true(Guard.blocked(res), "사슬 갑옷에 막혔다")
	res["total"] = 9
	assert_false(Guard.blocked(res), "크게 빗나가면 막은 것이 아니다")
	res["total"] = 16
	t.set_meta("armor", "leather_armor")
	assert_false(Guard.blocked(res), "가죽은 쇳소리가 없다")
	t.set_meta("shield", true)
	assert_true(Guard.blocked(res), "방패 2점")
	res["natural"] = 1
	assert_false(Guard.blocked(res), "대실패는 막음이 아니다")
	t.free()


## 창 열림·장비 반짝임은 그림만: 어떤 창에 거는지와 '바뀐 칸' 판단
func test_ui_motion() -> void:
	var M := preload("res://scenes/ui/ui_motion.gd")
	var sheet: Control = preload("res://scenes/ui/character_sheet.gd").new()
	var roll: Node = preload("res://scenes/ui/roll_window.gd").new()
	assert_true(M.is_window(sheet), "캐릭터 창")
	assert_false(M.is_window(roll), "판정 창은 제 연출")
	var memo := {}
	assert_false(M.changed(memo, sheet, "main", "longsword"), "처음 보는 것은 반짝이지 않는다")
	assert_false(M.changed(memo, sheet, "main", "longsword"), "그대로")
	assert_true(M.changed(memo, sheet, "main", "mace"), "바꿔 낌")
	assert_false(M.changed(memo, sheet, "main", ""), "벗은 칸은 조용히")
	sheet.free()
	roll.free()


## 든 횃불의 빛은 걷는 동안 칸을 넘을 때마다 따라온다
func test_bearer_light_follows() -> void:
	var G := preload("res://scripts/rules/grid_world.gd")
	var g: Node = G.new()
	g.setup(12, 12)
	var c: Node = preload("res://scripts/rules/creature.gd").new()
	g.place(c, Vector2i(2, 2))
	g.light_sources.append({"id": "carried_x", "creature": c, "bright": 2, "dim": 2})
	var mv := FakeMap.new()
	mv.grid = g
	mv._src_snap = LightField.source_snapshot(g)
	assert_false(LightField.bearer_moved(mv), "제자리")
	g.move_creature(c, Vector2i(3, 2))
	assert_true(LightField.bearer_moved(mv), "한 칸 걸음")
	# 기억해 둔 시야선으로 잰 빛 단계는 바로 잰 것과 같다
	g.set_flag(Vector2i(5, 2), "wall", true)
	var sight := LightField.Sight.new(g)
	for pass_i in 2:
		for cell: Vector2i in g.all_cells():
			assert_eq(g.light_at(cell, sight.sees), g.light_at(cell), "빛 단계 %s" % cell)
	mv.free()
	c.free()
	g.free()


## 불빛이 겹쳐 상한을 넘어도 색은 그대로(한가운데가 초록으로 뜨지 않게)
func test_glow_keeps_hue() -> void:
	var c: Color = preload("res://scenes/battle/map_light.gd").keep_hue(Color(1.6, 1.2, 0.64))
	assert_true(absf(c.r - 1.0) < 0.001 and absf(c.g - 0.75) < 0.001 and absf(c.b - 0.4) < 0.001, "비율 그대로 %s" % c)


class FakeMap extends Node:
	var grid: Node
	var _src_snap := {}
