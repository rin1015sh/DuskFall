extends RefCounted
## 동굴 구역(맵 art.caves [[x, y, w, h]...] — 2026-12-23 먹선 화풍 5단계): 바닥 재질을 굴 암반(cave)으로, 풀 대신 석순·버섯·뿌리·잔돌.
## 그림만이다 — 막힘·빛 단계·엄폐는 바꾸지 않는다. 그래서 걷는 칸에는 낮은 것만 벽 쪽으로 붙여 두고, 키 큰 석순은 이미 막힌 외톨이 벽 칸에만 세운다.

const Kit3D := preload("res://scenes/kit/kit3d.gd")
const SIDES: Array[Vector2i] = [Vector2i(0, -1), Vector2i(-1, 0), Vector2i(1, 0)]
## 벽 밑동에 붙는 것 [종류, 변형, 무게]
const FOOT := [["stalagmite", "small", 5], ["stalagmite", "cluster", 2], ["stalagmite", "cluster_b", 2], ["stalagmite", "broken", 1], ["mushroom", "cluster_a", 2],
	["mushroom", "pale", 2], ["mushroom", "cluster_c", 1], ["toadstool", "glow_a", 1.4], ["toadstool", "glow_b", 1.2], ["roots", "a", 1.4], ["roots", "c", 1.2]]
const FOOT_K := 0.42


static func on() -> bool:
	return preload("res://scenes/battle/terrain_ruin.gd").tex_dir != ""


static func at(mv, c: Vector2i) -> bool:
	if not on():
		return false
	for r: Array in mv.art().get("caves", []):
		if Rect2i(int(r[0]), int(r[1]), int(r[2]), int(r[3])).has_point(c):
			return true
	return false


static func build(mv, busy: Dictionary) -> void:
	if not on():
		return
	for r: Array in mv.art().get("caves", []):
		for y in range(int(r[1]), int(r[1]) + int(r[3])):
			for x in range(int(r[0]), int(r[0]) + int(r[2])):
				var c := Vector2i(x, y)
				if not mv.grid.in_bounds(c) or busy.has(c):
					continue
				if mv.grid.has_flag(c, "wall"):
					if _alone(mv, c):
						_put(mv, "stalagmite", "tall", c, Vector2(c) + Vector2(0.5, 1.05), 1.25)  # 돌기둥(column_natural)은 천장 없는 시점에서 윗면이 잘려 보인다
					continue
				if mv.grid.surface_id(c) != "" or not mv.grid.object_at(c).is_empty() or not (mv._props_at.get(c, []) as Array).is_empty():
					continue
				_foot(mv, c)


## 둘레 네 칸이 모두 트인 벽 칸
static func _alone(mv, c: Vector2i) -> bool:
	for d: Vector2i in [Vector2i.UP, Vector2i.DOWN, Vector2i.LEFT, Vector2i.RIGHT]:
		if not mv.grid.in_bounds(c + d) or mv.grid.has_flag(c + d, "wall"):
			return false
	return true


static func _foot(mv, c: Vector2i) -> void:
	for d: Vector2i in SIDES:
		if not mv.grid.in_bounds(c + d) or not mv.grid.has_flag(c + d, "wall") or mv._rand(c, d, 313) > FOOT_K:
			continue
		var tot := 0.0
		for f: Array in FOOT:
			tot += float(f[2])
		var t: float = mv._rand(c, d, 317) * tot
		for f: Array in FOOT:
			t -= float(f[2])
			if t <= 0.0:
				_put(mv, f[0], f[1], c, Vector2(c) + Vector2(0.5, 0.62) + Vector2(d) * 0.3 + Vector2(-d.y, d.x) * (mv._rand(c, d, 331) - 0.5) * 0.5, 0.85 + mv._rand(c, d, 337) * 0.25)
				return
		return


static func _put(mv, id: String, v: String, c: Vector2i, at_: Vector2, k: float) -> void:
	var n: Node3D = Kit3D.make(mv.kit, id, v, {"scale": k, "flip": mv._rand(c, Vector2i(3, 1), 347) < 0.5})
	n.position = Vector3(at_.x, float(mv.grid.height(c)), at_.y)
	mv.sorted.add_child(n)
	mv._prop_cells[n] = c
	mv.decor_b._add_prop_at(c, n)
