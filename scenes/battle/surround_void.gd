extends RefCounted
## 맵 가장자리 밖으로 이어지는 낭떠러지(2026-12-27 자연 지형 길): 가장자리 칸이 허공이면 그 바깥 둘레도 땅을 깔지 않아
## 허공이 화면 끝까지 이어진다. 둘레 땅과 만나는 남쪽 변에는 암벽 면을 세운다.

const VoidSky := preload("res://scenes/battle/void_sky.gd")
const FOOT := -14.0

var mv: Node3D
var _void := {}
var _rect: Rect2i


func _init(host: Node3D) -> void:
	mv = host
	if mv.art().has("void") and mv.ruin_t != null:
		_void = mv.ruin_t._void
	_rect = VoidSky.rect(mv)


## 둘레 칸 c가 허공인가(가장 가까운 맵 칸이 허공)
func has(c: Vector2i) -> bool:
	return not _void.is_empty() and not _rect.has_point(c) and _void.has(c.clamp(_rect.position, _rect.end - Vector2i.ONE))


## 허공 칸이면 가까운 땅 칸(위아래로 넷 안) — 둘레 땅 높이가 허공 바닥으로 꺼지지 않게
func solid(c: Vector2i) -> Vector2i:
	if _void.has(c):
		for k in range(1, 5):
			for d: Vector2i in [Vector2i(0, -k), Vector2i(0, k)]:
				if _rect.has_point(c + d) and not _void.has(c + d):
					return c + d
	return c


## 둘레 땅 남쪽 변의 암벽
func cliffs(w: int, height: Callable) -> void:
	if _void.is_empty() or not mv._mats.has("rt_rock"):
		return
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	var n := 0
	for y in range(_rect.position.y - w, _rect.end.y + w):
		for x in range(_rect.position.x - w, _rect.end.x + w):
			var c := Vector2i(x, y)
			if _rect.has_point(c) or has(c) or not has(c + Vector2i(0, 1)):
				continue
			var a := Vector3(x - 0.3, height.call(Vector2(x, y + 1)), y + 0.95)  # 양옆으로 조금 겹친다 — 맵 벼랑과 사이에 틈이 비쳤다
			var b := Vector3(x + 1.3, height.call(Vector2(x + 1, y + 1)), y + 0.95)
			for v: Vector3 in [Vector3(a.x, FOOT, a.z), a, b, Vector3(a.x, FOOT, a.z), b, Vector3(b.x, FOOT, b.z)]:
				st.set_normal(Vector3(0, 0, 1))
				st.set_color(Color.WHITE if v.y > FOOT else mv.ruin_t._deep)
				st.set_uv(Vector2(38, 0))
				st.add_vertex(v)
			n += 1
	if n == 0:
		return
	var mi := MeshInstance3D.new()
	mi.name = "surround_cliff"
	mi.mesh = st.commit()
	mi.material_override = mv._mats["rt_rock"]
	mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	mv.add_child(mi)
