extends RefCounted
## 정점·UV·색을 모아 ArrayMesh로.
## map_view.gd 안쪽 클래스에서 떼어 냄(2026-12-12).


var verts := PackedVector3Array()
var uvs := PackedVector2Array()
var uv2s := PackedVector2Array()
var cols := PackedColorArray()
var idx := PackedInt32Array()

## p: 네 모서리(왼위·오른위·오른아래·왼아래 — 그림 기준), uv: 그림 네모(px), size: 그림 판 크기(px), c: 네 모서리 색
## src2: 두 번째 그림 조각(바닥 변형 b). 쓰면 모든 네모에 준다.
func quad(p: Array, src: Rect2, size: Vector2, c: Array, src2 := Rect2()) -> void:
	var n := verts.size()
	var uv := _corners(src, size)
	var uv2 := _corners(src2, size) if src2.size.x > 0.0 else []
	for i in 4:
		verts.append(p[i])
		uvs.append(uv[i])
		if not uv2.is_empty():
			uv2s.append(uv2[i])
		cols.append(c[i])
	idx.append_array(PackedInt32Array([n, n + 1, n + 2, n, n + 2, n + 3]))

func _corners(src: Rect2, size: Vector2) -> Array:
	var inset := Vector2(0.25, 0.25)
	var a := (src.position + inset) / size
	var b := (src.end - inset) / size
	return [a, Vector2(b.x, a.y), b, Vector2(a.x, b.y)]

func mesh() -> ArrayMesh:
	var m := ArrayMesh.new()
	if verts.is_empty():
		return m
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_TEX_UV] = uvs
	if uv2s.size() == verts.size():
		arr[Mesh.ARRAY_TEX_UV2] = uv2s
	arr[Mesh.ARRAY_COLOR] = cols
	arr[Mesh.ARRAY_INDEX] = idx
	m.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr)
	return m
