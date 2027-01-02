extends "res://tests/test_case.gd"
## 입체 소품·큰 구조물 그물(2026-12-29): 맵 데이터가 부르는 갈래가 모두 실제로 그려진다(빈 그물·없는 함수 이름을 잡는다).

const SolidProps := preload("res://scenes/kit/solid_props.gd")
const Grand := preload("res://scenes/battle/monument_mesh.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")
const MapShapes := preload("res://scripts/rules/map_shapes.gd")


func _solid(id: String, v: String, opts: Dictionary) -> int:
	var n: Node3D = SolidProps.make(id, v, opts)
	var tris := 0
	for c: Node in n.get_children():
		if SolidProps.mesh_of(c) != null:
			tris += SolidProps.mesh_of(c).get_faces().size() / 3
	n.free()
	return tris


func _with_props(on_prop: Callable) -> void:
	for m: Dictionary in RulesDB.entries("map"):
		for p: Dictionary in m.get("art", {}).get("props", []):
			on_prop.call(m, str(p["id"]), str(p.get("v", "")), p)
		for h: Dictionary in m.get("houses", []):
			for s: Dictionary in h.get("storeys", []):
				for q: Array in s.get("props", []):
					on_prop.call(m, str(q[0]), str(q[1]), q[-1] if q[-1] is Dictionary else {})


func test_every_solid_prop_in_maps_has_a_body() -> void:
	SolidProps.on = true
	var seen := {}
	_with_props(func(m: Dictionary, id: String, v: String, o: Dictionary) -> void:
		if not SolidProps.has(id):
			return
		SolidProps.theme = str(m.get("art", {}).get("wear", ""))
		var opts := {"seed": 3}
		for k: String in ["size", "style", "col", "alpha", "h", "w"]:
			if o.has(k):
				opts[k] = o[k]
		var key := str([id, v, SolidProps.theme, opts])
		if seen.has(key):
			return
		seen[key] = true
		assert_true(_solid(id, v, opts) > 4, "%s: %s.%s %s" % [m["id"], id, v, opts]))
	for id: String in SolidProps.TABLE:  # 맵이 아직 안 쓰는 것도
		assert_true(_solid(id, "", {"seed": 1}) > 4, id)
	SolidProps.on = false
	SolidProps.theme = ""


## 벽을 걷어 볼 때의 문 밑동은 온전한 문보다 낮다
func test_door_stub_is_low() -> void:
	SolidProps.on = true
	var top := func(o: Dictionary) -> float:
		var n: Node3D = SolidProps.make("locked_door", "closed", o)
		var y := 0.0
		for c: Node in n.get_children():
			y = maxf(y, SolidProps.mesh_of(c).get_aabb().end.y)
		n.free()
		return y
	assert_true(top.call({"stub": true, "h": 0.32}) < 0.7, "밑동")
	assert_true(top.call({}) > 1.2, "온전한 문")
	SolidProps.on = false


func test_every_grand_in_maps_has_a_body() -> void:
	for m: Dictionary in RulesDB.entries("map"):
		var ms: Array = m.get("movers", []).duplicate()
		for h: Dictionary in m.get("houses", []):
			for s: Dictionary in h.get("storeys", []):
				ms.append_array(s.get("movers", []))
		for d: Dictionary in ms:
			if str(d.get("kind", "")) != "grand":
				continue
			var g := Grand.new()
			assert_true(g.has_method(str(d["fn"])), "%s: %s" % [m["id"], d["fn"]])
			g.call(str(d["fn"]), d)
			assert_true(not g.commit_all().is_empty(), "%s: %s 그물" % [m["id"], d["fn"]])


## 맵이 갈아입는 돌결(art.skin)이 실제 그림 파일이다
func test_skins_exist() -> void:
	for m: Dictionary in RulesDB.entries("map"):
		var skin: Dictionary = m.get("art", {}).get("skin", {})
		for k: String in skin:
			var tex: String = str(skin[k]["tex"]) if skin[k] is Dictionary else str(skin[k])
			assert_true(["ink_tex", "ruin_tex", "build_tex"].any(func(d: String) -> bool: return ResourceLoader.exists("res://assets/%s/%s.png" % [d, tex])), "%s: %s → %s" % [m["id"], k, tex])


## 판박이 방: 다른 두 집의 같은 층이 가구 자리까지 거의 똑같으면 안 된다(2026-12-28 — 사용자: 모든 방의 인상이 똑같다)
func test_no_copied_rooms() -> void:
	var seen: Array = []
	for m: Dictionary in RulesDB.entries("map"):
		for h: Dictionary in m.get("houses", []):
			var k := 0
			for s: Dictionary in h.get("storeys", []):
				var own := {}
				for p: Array in s.get("props", []):
					own["%s.%s@%d,%d" % [p[0], p[1], int(p[2]), int(p[3])]] = true
				k += 1
				if own.size() < 5:
					continue
				for o: Array in seen:
					if o[0] == h["id"]:  # 같은 집의 두 때(바르탄 영지와 먹힌 바르탄)
						continue
					var both: int = own.keys().filter(func(q: String) -> bool: return o[2].has(q)).size()
					assert_true(both < 0.7 * (own.size() + o[2].size() - both), "%s %s %d층 = %s %d층" % [m["id"], h["id"], k, o[0], o[1]])
				seen.append([h["id"], k, own])


## 굴 바위 지붕이 남쪽에서 방바닥을 덮지 않는다(cave_lid.gd)
func test_cave_lid_never_hides_floor() -> void:
	var n := 0
	for m: Dictionary in RulesDB.entries("map"):
		var caves: Array = m.get("floors", []).filter(func(f: Dictionary) -> bool: return f.get("kind", "") == "cave")
		if caves.is_empty():
			continue
		var t := MapShapes.bake(m)
		var w: int = t["w"]
		for f: Dictionary in caves:
			var r := Rect2i(int(f["rect"][0]), int(f["rect"][1]), int(f["rect"][2]), int(f["rect"][3]))
			for x in range(r.position.x, r.end.x):
				for y in range(r.position.y + 1, r.end.y - 1):
					if t["floor"][y * w + x] == "cave_roof" and t["floor"][(y - 1) * w + x] != "cave_roof" and t["floor"][(y + 1) * w + x] == "cave_roof":
						n += 1
						assert_true(t["height"][y * w + x] <= t["height"][(y - 1) * w + x], "%s %s (%d, %d)" % [m["id"], f["id"], x, y])
	assert_true(n > 100, "굴 남쪽 턱 %d칸" % n)


## 입체 의자: 보는 쪽마다 모양이 다르고, 낮은 다리가 깔개에 묻히지 않게 눕힌 그림보다 더 당겨져 있고, 바닥 그늘이 있다
func test_chair_faces_and_stands_on_rugs() -> void:
	const Seat := preload("res://scenes/battle/seat_mesh.gd")
	var push := FileAccess.get_file_as_string("res://scenes/kit/flat_push.gdshaderinc").get_slice("FLAT_PUSH = ", 1).to_float()
	assert_true(push > 0.0 and Seat.PULL > push, "눕힌 그림보다 앞")
	SolidProps.on = true
	var seen := {}
	for v: String in ["s", "n", "e", "w", "toppled", "broken"]:
		var n: Node3D = SolidProps.make("chair", v, {"seed": 1})
		var shade := false
		for c: GeometryInstance3D in n.get_children():
			shade = shade or (c.material_override as ShaderMaterial).shader == SolidProps.snapped_shader(SolidProps.SHADE)
		assert_true(shade, v + " 그늘")
		seen[str(SolidProps.mesh_of(n.get_child(0)).get_faces())] = v
		n.free()
	SolidProps.on = false
	assert_eq(seen.size(), 6, "여섯 모양이 모두 다르다")


## 입체 걸상·탁자·술청: 키트 그림과 같은 크기(겹침·상 위 물건 자리가 그 크기를 쓴다), 바닥 그늘, 다리는 깔개보다 앞, 상 위 음식은 합쳐도 먹선이 없다
func test_tables_match_kit_size() -> void:
	const Tables := preload("res://scenes/battle/table_mesh.gd")
	const V := preload("res://scenes/battle/view3d.gd")
	var rects: Dictionary = preload("res://scenes/battle/prop_order.gd").rects()
	assert_true(Tables.LOW > 0.45 and Tables.new()._near(0.0) == Tables.LOW and Tables.new()._near(0.7) == 0.0, "다리만 당긴다")
	SolidProps.on = true
	for key: String in ["stool.base", "table.intact", "table.set", "long_table.empty", "long_table.set", "tavern_table.meal", "round_table.plain", "round_table.cloth", "inn_bar.straight", "bench.base", "kitchen_table.clean", "armchair.s", "armchair.e", "cabinet.closed", "barrel.intact", "inn_keg.plain"]:
		var n: Node3D = SolidProps.make(key.get_slice(".", 0), key.get_slice(".", 1), {"seed": 2})
		var box := Rect2()
		var has := {}
		for c: GeometryInstance3D in n.get_children():
			var m := c.material_override as ShaderMaterial
			has[m.shader] = true
			if m != SolidProps.mat("m"):
				continue
			for p: Vector3 in SolidProps.mesh_of(c).get_faces():
				var q := Vector2(p.x * V.T, (p.z + c.position.z) * V.T * V.SIN_P - p.y * V.STEP_PX)
				box = Rect2(q, Vector2.ZERO) if box == Rect2() else box.expand(q)
		n.free()
		assert_true(has.has(SolidProps.snapped_shader(SolidProps.SHADE)), key + " 그늘")
		var r: Array = rects[key]
		for d: Array in [[box.position.x, r[0]], [box.position.y, r[1]], [box.end.x, r[2]], [box.end.y, r[3]]]:
			assert_true(absf(float(d[0]) - float(d[1])) <= 8.0, "%s 크기 %s ≠ %s" % [key, box, r])
	assert_eq(SolidProps._with_ink(SolidProps.mat("food")).size(), 1, "음식은 먹선 없음")
	assert_eq(SolidProps._with_ink(SolidProps.mat("m")).size(), 2, "몸통은 먹선")
	SolidProps.on = false


## 먹선(2027-01-01 사용자 — 둥근 테두리가 안 맞고 옅은 선이 겹친다): 몸통 벌 4·먹선 벌 16, 먹선은 깊이를 안 남기고(겹선 방지) 껍질로 부풀리지 않는다
func test_ink_is_one_dot() -> void:
	SolidProps.on = true
	var n: Node3D = SolidProps.make("round_table", "plain", {"seed": 2})
	var ink := SolidProps.mat("ink")
	var count := {}
	for c: Node in n.get_children():
		if c is MultiMeshInstance3D:
			count[(c as MultiMeshInstance3D).material_override] = (c as MultiMeshInstance3D).multimesh.instance_count
	n.free()
	SolidProps.on = false
	assert_eq(count.get(SolidProps.mat("m"), 0), 4, "몸통 벌")
	assert_eq(count.get(ink, 0), 16, "먹선 벌")
	assert_true(ink.shader.code.contains("depth_draw_never") and ink.render_priority == SolidProps.INK_PRIO, "먹선 깊이")
	assert_true(not ink.shader.code.contains("NORMAL * width") and not ink.shader.code.contains("SNAP_"), "먹선은 1도트 밀기")
	for k: String in ["m", "shade", "flame"]:
		assert_true(SolidProps.mat(k).shader.code.contains("snap_mine"), k + " 도트 맞춤")
	# 1도트 = 1화소면 벌의 1/4만 그린다(멀리 볼 때의 부담)
	var tree := Engine.get_main_loop() as SceneTree
	SolidProps.set_dot(1, tree)
	var far := SolidProps._node(BoxMesh.new(), ink) as MultiMeshInstance3D
	assert_eq(far.multimesh.visible_instance_count, 4, "멀리")
	tree.root.add_child(far)
	SolidProps.set_dot(2, tree)
	assert_eq(far.multimesh.visible_instance_count, 16, "가까이")
	far.free()


## 재발 방지(2027-01-01 사용자 — 다시는 이런 일 없게): 화면 점검 묶음에 모든 입체 소품이 들어 있고, 점검이 기대는 성질이 살아 있다
func test_prop_check_covers_every_solid_prop() -> void:
	const OFF_LIST := ["tree_foot", "dug_hole"]  # 맵 코드가 짓는 부속(키트 갈래가 없어 진열할 수 없다)
	var sh := FileAccess.get_file_as_string("res://tools/check_props.sh")
	var ids := {}
	for line: String in sh.split("\n"):
		if line.length() > 2 and line[1] == "=" and line[0] in "ABCDEFG":
			for id: String in line.substr(2).split(","):
				ids[id.strip_edges()] = true
	for id: String in SolidProps.TABLE:
		assert_true(ids.has(id) or id in OFF_LIST, id + " — tools/check_props.sh 묶음에 없다")
	var skill := FileAccess.get_file_as_string("res://.claude/skills/verify/SKILL.md")
	assert_true(skill.contains("tools/check_props.sh"), "/verify가 그림 점검을 부른다")


func test_every_solid_material_sits_on_the_dot_grid() -> void:
	for k: String in ["m", "glass", "glow", "shade", "food", "flame"]:
		assert_true(SolidProps.mat(k).shader.code.contains("snap_mine"), k + " 도트 맞춤")
	for k: String in ["m", "food"]:
		assert_eq(SolidProps.mat(k).get_shader_parameter("grain"), 0.0, k + " 도트마다 다른 밝기 없음")
	for k: String in ["m", "food"]:  # 바랜 물건은 구멍(점묘)이 아니라 색으로 — 물방울무늬·외톨이 도트가 됐다(2027-01-02)
		assert_true(not SolidProps.mat(k).shader.code.contains("BAYER") and SolidProps.mat(k).shader.code.contains("WORN"), k + " 바램은 색으로")


## 해는 왼쪽 위: 가구의 왼쪽 면이 오른쪽 면보다 밝다(INK_STYLE 6)
func test_furniture_is_lit_from_the_left() -> void:
	SolidProps.on = true
	for key: String in ["table.intact", "bench.base", "cabinet.closed", "kitchen_table.clean"]:
		var n: Node3D = SolidProps.make(key.get_slice(".", 0), key.get_slice(".", 1), {"seed": 2})
		var sum := {-1: 0.0, 1: 0.0}
		var cnt := {-1: 0, 1: 0}
		for c: GeometryInstance3D in n.get_children():
			if c.material_override != SolidProps.mat("m"):
				continue
			var arr := SolidProps.mesh_of(c).surface_get_arrays(0)
			for i in (arr[Mesh.ARRAY_NORMAL] as PackedVector3Array).size():
				var nx: float = arr[Mesh.ARRAY_NORMAL][i].x
				if absf(nx) > 0.9:
					var side := 1 if nx > 0.0 else -1
					sum[side] += (arr[Mesh.ARRAY_COLOR][i] as Color).get_luminance()
					cnt[side] += 1
		n.free()
		assert_true(cnt[-1] > 0 and cnt[1] > 0 and sum[-1] / maxi(cnt[-1], 1) > 1.2 * sum[1] / maxi(cnt[1], 1), "%s 왼 %s 오른 %s" % [key, sum, cnt])
	SolidProps.on = false


## 큰 구조물(거인·첨탑·배·광장 — 2027-01-02)도 도트에 맞춘 재질로만 그리고, 아주 큰 그물에는 먹선 벌을 겹치지 않는다
func test_big_pieces_sit_on_the_dot_grid() -> void:
	for f: String in ["map_movers", "deck_view"]:
		var code := FileAccess.get_file_as_string("res://scenes/battle/%s.gd" % f)
		assert_true(code.contains("Solid.big(") and not code.contains("mover_ink") and not code.contains("mover.gdshader"), f + "는 Solid.big으로만")
	var rt := ShaderMaterial.new()
	rt.shader = preload("res://scenes/battle/ruin_terrain.gdshader")
	rt.set_shader_parameter("gain", 1.2)
	var mats := {"rt_marble": rt}
	var ns: Array = SolidProps.big(BoxMesh.new(), "marble", mats, true, null, true)
	assert_eq(ns.size(), 2, "몸통과 먹선")
	var m: ShaderMaterial = ns[0].material_override
	assert_true(m == mats.get("rt_snap_marble") and m.shader.code.contains("snap_mine") and m.get_shader_parameter("gain") == 1.2, "돌 재질 사본은 rt_ 이름으로(어둠이 찾는다)")
	assert_true(not m.shader.code.contains("abs(dFdx(VERTEX.x)))"), "점무늬 칸은 도트 단위")
	assert_true(not rt.shader.code.contains("snap_mine"), "지형이 쓰는 원본은 그대로")
	var faces: int = SolidProps.mesh_of(ns[1]).get_faces().size() / 3
	assert_true(faces >= 4 and faces <= 8, "먹선은 카메라를 보는 면만: %d" % faces)
	for n: Node in ns:
		n.free()
	var rug := Grand.new()
	rug.box(Vector3.ZERO, Vector3(3, 0.05, 3), Color.WHITE)
	ns = SolidProps.big(rug.commit_all()["m"], "m", {}, true, null, true)
	assert_eq(ns.size(), 1, "바닥 무늬는 몸통만(먹선이 바닥 밑에 묻힌다)")
	ns[0].free()


## 안쪽 면이 보이는 얇은 판(왕관 살)은 등져 있어도 먹선을 갖고, 닫힌 상자의 뒷면은 뺀다
func test_ink_keeps_open_sheets() -> void:
	var sheet := Grand.new()
	sheet._tri("m", Vector3.ZERO, Vector3.RIGHT, Vector3.UP, Vector3(0, 0, -1), Color.WHITE, Color.WHITE, Color.WHITE)
	sheet._tri("m", Vector3(0, 0, 3), Vector3(1, 0, 3), Vector3(0, 1, 3), Vector3(0, 0, 1), Color.WHITE, Color.WHITE, Color.WHITE)
	assert_eq(SolidProps.facing(sheet.commit_all()["m"]).get_faces().size() / 3, 2, "열린 판은 남는다")
	var bx := Grand.new()
	bx.box(Vector3.ZERO, Vector3.ONE, Color.WHITE)
	var m: Mesh = bx.commit_all()["m"]
	assert_true(SolidProps.facing(m).get_faces().size() < m.get_faces().size(), "닫힌 상자의 뒷면은 뺀다")
	assert_eq(SolidProps.facing(m).get_faces().size() / 3, 4, "먹선: 반듯한 상자는 윗면·앞면만(옆면은 카메라와 나란하다)")
	assert_eq(SolidProps.facing(m, true).get_faces().size() / 3, 6, "몸통: 물에 비치는 밑면까지")
	assert_true(SolidProps.facing(m, true).surface_get_arrays(0)[Mesh.ARRAY_COLOR] != null, "몸통은 색을 잃지 않는다")


## 먹선은 그물을 16번 겹친다 — 삼각형이 많은 구조물은 가볍게 만들거나(꽃송이) map_movers.PLAIN에 넣는다
func test_big_pieces_stay_light() -> void:
	const Movers := preload("res://scenes/battle/map_movers.gd")
	for m: Dictionary in RulesDB.entries("map"):
		for d: Dictionary in m.get("movers", []):
			if str(d["kind"]) != "grand" or Movers.PLAIN.has(d["fn"]):
				continue
			var g := Grand.new()
			g.reseed(hash(d["cell"]) % 97)
			g.call(str(d["fn"]), d)
			var ms: Dictionary = g.commit_all()
			if ms.has("m"):
				var n: int = SolidProps.facing(ms["m"]).get_faces().size() / 3
				assert_true(n < 14000, "%s %s: 카메라 쪽 삼각형 %d" % [m["id"], d["fn"], n])


## 붙박이 구조물은 맵을 열 때마다 같은 모양이다(거인 계단의 돌 배치가 매번 달랐다)
func test_grand_is_the_same_every_time() -> void:
	var d := {"kind": "grand", "fn": "giant_riser", "cell": [30, 62.5]}
	var sizes := {}
	for i in 3:
		var g := Grand.new()
		g.reseed(7)
		g.giant_riser(d)
		sizes[g.commit_all()["m"].get_faces()] = true
	assert_eq(sizes.size(), 1, "같은 씨앗 = 같은 돌")
