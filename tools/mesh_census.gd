extends SceneTree
## 그물 세기: 실제 게임 화면을 띄워 MeshInstance3D·MultiMesh 삼각형 수를 이름(덩어리 종류·재질 키)별로 더해 보여 준다 — 무엇이 삼각형을 먹나.
##   xvfb-run -a godot --path . --rendering-driver opengl3 -s res://tools/mesh_census.gd -- --map=sunken_ruin --create=0
## 게임 인자는 그대로 넘긴다. --mc_frames=<기다릴 프레임>(기본 30), --mc_top=<보일 줄 수>(기본 25)

var _scene: Node
var _n := 0
var _wait := 30
var _top := 25


func _initialize() -> void:
	for a: String in OS.get_cmdline_user_args():
		var kv := a.trim_prefix("--").split("=", true, 1)
		match kv[0]:
			"mc_frames": _wait = int(kv[1])
			"mc_top": _top = int(kv[1])
	_scene = load("res://scenes/battle/battle_scene.tscn").instantiate()
	root.add_child(_scene)


func _tris(m: Mesh) -> int:
	var t := 0
	if m == null:
		return 0
	for s in m.get_surface_count():
		var arr := m.surface_get_arrays(s)
		var idx: Variant = arr[Mesh.ARRAY_INDEX]
		if idx != null and (idx as PackedInt32Array).size() > 0:
			t += (idx as PackedInt32Array).size() / 3
		else:
			t += (arr[Mesh.ARRAY_VERTEX] as PackedVector3Array).size() / 3
	return t


var _inv := {}  # 재질 → map_view._mats 열쇠


func _key(n: Node) -> String:
	var mi := n as GeometryInstance3D
	var mat: Material = mi.material_override
	var k := ""
	if mat != null and _inv.has(mat):
		return "mats|" + String(_inv[mat])
	if mat != null:
		k = mat.resource_name if mat.resource_name != "" else (mat.resource_path.get_file() if mat.resource_path != "" else "")
		if k == "" and mat is ShaderMaterial and (mat as ShaderMaterial).shader != null:
			k = (mat as ShaderMaterial).shader.resource_path.get_file()
	return "%s|%s" % [String(n.get_parent().name).left(18), k if k != "" else String(n.name).left(24)]


func _process(_d: float) -> bool:
	_n += 1
	if _n < _wait:
		return false
	var sums := {}
	var cnt := {}
	var st2: Array[Node] = [root]
	while not st2.is_empty():
		var n2: Node = st2.pop_back()
		for c in n2.get_children():
			st2.append(c)
		if "_mats" in n2 and n2.get("_mats") is Dictionary:
			var d: Dictionary = n2.get("_mats")
			for kk: String in d:
				_inv[d[kk]] = kk
	var stack: Array[Node] = [root]
	var total := 0
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		for c in n.get_children():
			stack.append(c)
		var t := 0
		if n is MeshInstance3D and (n as MeshInstance3D).visible:
			t = _tris((n as MeshInstance3D).mesh)
		elif n is MultiMeshInstance3D and (n as MultiMeshInstance3D).visible and (n as MultiMeshInstance3D).multimesh != null:
			var mm := (n as MultiMeshInstance3D).multimesh
			t = _tris(mm.mesh) * mm.instance_count
		if t > 0:
			var k := _key(n)
			sums[k] = int(sums.get(k, 0)) + t
			cnt[k] = int(cnt.get(k, 0)) + 1
			total += t
	var ks := sums.keys()
	ks.sort_custom(func(a, b): return int(sums[a]) > int(sums[b]))
	print("삼각형 합 %d (보이는 그물 전부 — 화면 밖 포함)" % total)
	for i in mini(_top, ks.size()):
		print("  %8d  ×%-4d %s" % [sums[ks[i]], cnt[ks[i]], ks[i]])
	return true
