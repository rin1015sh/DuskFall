extends RefCounted
## 길 곡선을 따라 이어진 다리 판자 그물.
## map_view.gd에서 떼어 냄(2026-12-12) — 상태는 mv(MapView3D)에 있다.

const V := preload("res://scenes/battle/view3d.gd")
const SURFACE_ART := {
	"water": ["tile", "ground_water"], "deep_water": ["tile", "ground_water"], "ice": ["tile", "ground_ice"],
	"mud": ["tile", "ground_mud"], "electrified_water": ["tile", "ground_water"], "blood": ["tile", "ground_mud"],
	"oil": ["tile", "ground_mud"], "acid": ["tile", "ground_mud"], "poison": ["tile", "ground_mud"], "grease": ["tile", "ground_mud"],
	"fire": ["prop", "flame", "medium"], "burning_web": ["prop", "flame", "small"], "web": ["prop", "cobweb", "floor"],
	"thorns": ["prop", "weeds", "dead_bush"]}
const BRIDGE_LIFT := 0.08  # 둑 높이보다 위로
const BRIDGE_BEAM := 0.13  # 양옆 보 너비(칸)
const BRIDGE_POST_EVERY := 1.6  # 기둥 간격(칸)
const BRIDGE_POST_H := 0.32

var mv: MapView3D


func _init(host_node: MapView3D) -> void:
	mv = host_node


func _build_bridges() -> void:
	if mv._table.is_empty() or (mv._table.get("bridges", []) as Array).is_empty():
		return
	var w: int = mv._table["w"]
	for i: int in mv._table["bridge_cells"]:
		mv._bridge_vis[Vector2i(i % w, i / w)] = mv._table["bridge_cells"][i]
	var deck := ArrayMesh.new()
	var mat := StandardMaterial3D.new()
	mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	mat.vertex_color_use_as_albedo = true
	mat.albedo_texture = MapView3D.plank_texture()
	mat.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	mat.texture_repeat = true
	mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	var beam_mat := StandardMaterial3D.new()
	beam_mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	beam_mat.vertex_color_use_as_albedo = true
	beam_mat.cull_mode = BaseMaterial3D.CULL_DISABLED
	for br: Dictionary in mv._table["bridges"]:
		var pts: PackedVector2Array = br["points"]
		if pts.size() < 2:
			continue
		var hw := float(br["width"]) * 0.42
		# 높이: 두 둑 높이 사이를 곧게 + 띄움(물 판 위)
		var ya := mv.ground_at(pts[0])
		var yb := mv.ground_at(pts[pts.size() - 1])
		var ys := PackedFloat32Array()
		var dist := PackedFloat32Array()
		var total := 0.0
		for k in pts.size():
			if k > 0:
				total += pts[k].distance_to(pts[k - 1])
			dist.append(total)
		for k in pts.size():
			ys.append(maxf(lerpf(ya, yb, dist[k] / maxf(total, 0.001)), mv.ground_at(pts[k]) + 0.05) + BRIDGE_LIFT)
		var dv := PackedVector3Array()
		var duv := PackedVector2Array()
		var dcol := PackedColorArray()
		var bv := PackedVector3Array()
		var bcol := PackedColorArray()
		var next_post := BRIDGE_POST_EVERY * 0.5
		for k in pts.size() - 1:
			var a := pts[k]
			var b := pts[k + 1]
			var na := MapView3D._bridge_normal(pts, k) * hw
			var nb := MapView3D._bridge_normal(pts, k + 1) * hw
			var ta := mv._tint(Vector2i(floori(a.x), floori(a.y)))
			var tb := mv._tint(Vector2i(floori(b.x), floori(b.y)))
			var quad := [Vector3(a.x + na.x, ys[k], a.y + na.y), Vector3(a.x - na.x, ys[k], a.y - na.y),
				Vector3(b.x - nb.x, ys[k + 1], b.y - nb.y), Vector3(b.x + nb.x, ys[k + 1], b.y + nb.y)]
			var uvs := [Vector2(0, dist[k]), Vector2(hw * 2.0, dist[k]), Vector2(hw * 2.0, dist[k + 1]), Vector2(0, dist[k + 1])]
			var cols := [ta, ta, tb, tb]
			for q in [0, 1, 2, 0, 2, 3]:
				dv.append(quad[q])
				duv.append(uvs[q])
				dcol.append(cols[q])
			# 양옆 보(어두운 나무, 판보다 조금 높게)
			for side: float in [1.0, -1.0]:
				var o1 := na * side
				var o2 := nb * side
				var i1 := na.normalized() * side * BRIDGE_BEAM
				var i2 := nb.normalized() * side * BRIDGE_BEAM
				var bq := [Vector3(a.x + o1.x, ys[k] + 0.04, a.y + o1.y), Vector3(a.x + o1.x - i1.x, ys[k] + 0.04, a.y + o1.y - i1.y),
					Vector3(b.x + o2.x - i2.x, ys[k + 1] + 0.04, b.y + o2.y - i2.y), Vector3(b.x + o2.x, ys[k + 1] + 0.04, b.y + o2.y)]
				var bc := Color(0.2, 0.13, 0.08) * ta
				bc.a = 1.0
				for q in [0, 1, 2, 0, 2, 3]:
					bv.append(bq[q])
					bcol.append(bc)
			# 기둥: 카메라 쪽을 보는 세운 판(양옆)
			while next_post <= dist[k + 1]:
				var f := (next_post - dist[k]) / maxf(dist[k + 1] - dist[k], 0.001)
				var pc := a.lerp(b, f)
				var py := lerpf(ys[k], ys[k + 1], f)
				var pn := na.lerp(nb, f)
				for side2: float in [1.0, -1.0]:
					var pp := pc + pn * side2
					var pw := 0.07
					var top := Color(0.36, 0.25, 0.16) * ta
					var low := Color(0.16, 0.1, 0.06) * ta
					top.a = 1.0
					low.a = 1.0
					var pq := [Vector3(pp.x - pw, py + BRIDGE_POST_H, pp.y + 0.01), Vector3(pp.x + pw, py + BRIDGE_POST_H, pp.y + 0.01),
						Vector3(pp.x + pw, py - 0.25, pp.y + 0.01), Vector3(pp.x - pw, py - 0.25, pp.y + 0.01)]
					var pcs := [top, top, low, low]
					for q in [0, 1, 2, 0, 2, 3]:
						bv.append(pq[q])
						bcol.append(pcs[q])
				next_post += BRIDGE_POST_EVERY
		var arr := []
		arr.resize(Mesh.ARRAY_MAX)
		arr[Mesh.ARRAY_VERTEX] = dv
		arr[Mesh.ARRAY_TEX_UV] = duv
		arr[Mesh.ARRAY_COLOR] = dcol
		deck.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
		deck.surface_set_material(deck.get_surface_count() - 1, mat)
		var arr2 := []
		arr2.resize(Mesh.ARRAY_MAX)
		arr2[Mesh.ARRAY_VERTEX] = bv
		arr2[Mesh.ARRAY_COLOR] = bcol
		deck.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr2)
		deck.surface_set_material(deck.get_surface_count() - 1, beam_mat)
		# 다리 판 위 칸: 캐릭터가 판 높이에 선다
		for cell: Vector2i in mv._bridge_vis:
			var cp := Vector2(cell) + Vector2(0.5, 0.5)
			var best := INF
			var bk := 0
			for k in pts.size():
				var d2 := cp.distance_squared_to(pts[k])
				if d2 < best:
					best = d2
					bk = k
			if sqrt(best) <= hw + 0.35:
				mv._bridge_h[cell] = ys[bk]
	var mi := MeshInstance3D.new()
	mi.mesh = deck
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(mi)
	mv._bridge_mi = mi


## 판 표면 묶음이 8종을 넘으면: 지금 맵에 있는 것만 남기고 칸 그림을 다시 칠한다
func _compact_palette() -> void:
	var seen: Array[String] = []
	for c: Vector2i in mv.grid.all_cells():
		var sid: String = mv.grid.surface_id(c)
		if sid != "" and SURFACE_ART.has(sid) and SURFACE_ART[sid][0] == "tile" and not sid in seen and seen.size() < 8:
			seen.append(sid)
	mv._palette = seen
	for c: Vector2i in mv.grid.all_cells():
		var sid: String = mv.grid.surface_id(c)
		if sid in mv._palette:
			var f: Array = mv.kit.info(SURFACE_ART[sid][1]).get("variants", {}).values()[0]["frames"][0]
			mv._surf_img.set_pixel(c.x, c.y, Color8(int(f[0]) / V.T, int(f[1]) / V.T, mv._palette.find(sid) + 1, 0))
