extends "res://tests/test_case.gd"
## 입체 소품·큰 구조물 그물(2026-12-29): 맵 데이터가 부르는 갈래가 모두 실제로 그려진다(빈 그물·없는 함수 이름을 잡는다).

const SolidProps := preload("res://scenes/kit/solid_props.gd")
const Grand := preload("res://scenes/battle/monument_mesh.gd")
const TerrainRuin := preload("res://scenes/battle/terrain_ruin.gd")


func _solid(id: String, v: String, opts: Dictionary) -> int:
	var n: Node3D = SolidProps.make(id, v, opts)
	var tris := 0
	for c: Node in n.get_children():
		if c is MeshInstance3D and c.mesh != null:
			tris += (c.mesh as Mesh).get_faces().size() / 3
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
			y = maxf(y, (c as MeshInstance3D).mesh.get_aabb().end.y)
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
