extends RefCounted
## 성벽 층("rampart", 2026-12-27)의 칸: 줄·탑에서 벽 칸을 뽑는다. 그림은 scenes/battle/ramparts.gd가 같은 줄에서 그린다(데이터 모양도 거기 머리말).


static func layers(map: Dictionary) -> Array:
	return (map.get("layers", []) as Array).filter(func(l: Dictionary) -> bool: return String(l.get("type", "")) == "rampart")


## 벽이 되는 칸(규칙·그림 공통)
static func of(l: Dictionary) -> Array[Vector2i]:
	var out := {}
	var half := float(l.get("thick", 2.2)) * 0.5
	var pts := PackedVector2Array()
	for p: Array in l["points"]:
		pts.append(Vector2(float(p[0]), float(p[1])))
	for i in pts.size() - 1:
		var bb := Rect2(pts[i], Vector2.ZERO).expand(pts[i + 1]).grow(half + 1.0)
		for y in range(floori(bb.position.y), ceili(bb.end.y)):
			for x in range(floori(bb.position.x), ceili(bb.end.x)):
				var q := Vector2(x + 0.5, y + 0.5)
				if Geometry2D.get_closest_point_to_segment(q, pts[i], pts[i + 1]).distance_to(q) < half + 0.12:
					out[Vector2i(x, y)] = true
	for t: Dictionary in l.get("towers", []):
		var o := Vector2(float(t["at"][0]), float(t["at"][1]))
		var r := float(t.get("r", 1.9))
		for y in range(floori(o.y - r * 1.5), ceili(o.y + r * 1.5)):
			for x in range(floori(o.x - r * 1.5), ceili(o.x + r * 1.5)):
				var q := (Vector2(x + 0.5, y + 0.5) - o).rotated(-deg_to_rad(float(t.get("turn", 0.0))))
				if (q.length() if String(t.get("kind", "round")) == "round" else maxf(absf(q.x), absf(q.y))) < r + 0.1:
					out[Vector2i(x, y)] = true
	var a: Array[Vector2i] = []
	a.assign(out.keys())
	return a


## 계단 자리 칸(막힘)
static func stairs(l: Dictionary) -> Array[Vector2i]:
	var out: Array[Vector2i] = []
	for s: Dictionary in l.get("stairs", []):
		var x0 := float(s["at"][0])
		for x in range(floori(x0), ceili(x0 + float(s.get("len", 4.0)))):
			out.append(Vector2i(x, floori(float(s["at"][1]))))
	return out


## 칸 표에 벽으로 적는다. 벽 밑·옆에 있던 소품은 치운다
static func apply(t: Dictionary, l: Dictionary) -> void:
	var MS := load("res://scripts/rules/map_shapes.gd")
	var hit := {}
	for c: Vector2i in of(l):
		if MS.inside(t, c):
			var i: int = MS.idx(t, c)
			MS.set_flag(t, i, "wall")
			(t["surface"] as Dictionary).erase(i)
			t["material"][i] = String(l.get("material", "stone"))
			hit[i] = true
	for c: Vector2i in stairs(l):
		if MS.inside(t, c):
			MS.set_flag(t, MS.idx(t, c), "impassable")
			hit[MS.idx(t, c)] = true
	t["props"] = (t["props"] as Array).filter(func(p: Dictionary) -> bool: return not hit.has(int(p["at"][1]) * int(t["w"]) + int(p["at"][0])))
