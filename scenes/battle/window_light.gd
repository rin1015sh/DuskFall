extends RefCounted
## 창으로 드는 바닥 빛(2027-01-02): 남쪽 바깥벽의 창마다 방바닥에 해 방향으로 누운 창 모양 조각. 집 안이 보일 때만(inner 묶음 밑) 나온다.
## 자리는 창 그림(building_styles.window)에서 그대로 받는다 — 창이 없는 곳에 빛이 들지 않는다.

const KX := 0.8    # 높이 1칸당 동쪽으로 밀림(해가 서쪽 — terrain_natural.SUN과 같은 쪽)
const KZ := 0.7    # 높이 1칸당 북쪽으로 밀림
const LIFT := 0.02

static var _mat: ShaderMaterial


## panes = [[x0, x1, 아래 높이, 위 높이, 벽 바깥면 z, 바닥 높이]]. 벽 칸에 걸리는 조각은 버린다
static func build(m, b: Dictionary, panes: Array) -> MeshInstance3D:
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var n := 0
	var rc: Rect2i = b["rect"]
	for p: Array in panes:
		var z := float(p[4]) - float(m.HT) * 2.0
		var y := float(p[5])
		var q: Array[Vector3] = []
		for e: Array in [[p[0], p[2]], [p[1], p[2]], [p[1], p[3]], [p[0], p[3]]]:
			var h := float(e[1]) - y
			q.append(Vector3(float(e[0]) + h * KX, y + LIFT, z - h * KZ))
		var ok := true
		for v: Vector3 in q:
			var c := Vector2i(floori(v.x), floori(v.z))
			if not rc.has_point(c) or m._own(m.list.find(b), c) or absf(float(m._base(c)) - y) > 0.05:
				ok = false
		if not ok:
			continue
		var uv := [Vector2(0, 0), Vector2(1, 0), Vector2(1, 1), Vector2(0, 1)]
		for k: int in [0, 1, 2, 0, 2, 3]:
			st.set_color(Color.WHITE)
			st.set_uv(uv[k])
			st.add_vertex(q[k])
		n += 1
	if n == 0:
		return null
	if _mat == null:
		_mat = ShaderMaterial.new()
		_mat.shader = preload("res://scenes/battle/window_light.gdshader")
	var mi := MeshInstance3D.new()
	mi.name = "window_light"
	mi.mesh = st.commit()
	mi.material_override = _mat
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	return mi
