extends RefCounted
## 돌담·성벽(건물이 아닌 벽 칸) 남쪽 면 입체(2026-12-24): 갓 밑 돌띠 + 다섯 칸마다 버팀 기둥. 그림만 — 0.3칸 안쪽이라 앞 칸을 막지 않는다.
## 소품이 기댄 칸, 유적 조각(art.ruin_build — 아치·벽감 등)이 있는 칸은 비운다.

const GAP := 5
const MIN_H := 1.4

var t: RefCounted  # terrain_ruin
var _busy := {}


func _init(terrain: RefCounted) -> void:
	t = terrain
	var art: Dictionary = t.mv.art()
	for p: Dictionary in art.get("props", []):
		_mark(float(p["at"][0]) + 0.5, float(p["at"][1]) + 0.5, 0.6)
	for p: Variant in art.get("ruin_build", []):
		if p is Dictionary and String(p.get("kind", "")) != "merlons":  # 성가퀴는 벽 위 — 면은 비어 있다
			if String(p.get("kind", "")) == "pier":  # 이미 선 기둥 옆에는 더 세우지 않는다
				_mark(float(p.get("x", 0.0)), float(p.get("z", 0.0)), 2.4)
			elif p.has("x0") and p.has("x1"):
				_mark((float(p["x0"]) + float(p["x1"])) * 0.5, float(p.get("z", p.get("z0", 0.0))), (float(p["x1"]) - float(p["x0"])) * 0.5 + 0.5)
			elif p.has("cx") or p.has("x"):
				_mark(float(p.get("cx", p.get("x", 0.0))), float(p.get("z", 0.0)), float(p.get("r", 0.3)) + 0.7)


func _mark(x: float, z: float, r: float) -> void:
	for cx in range(floori(x - r), floori(x + r) + 1):
		for cz in range(floori(z) - 1, floori(z) + 2):
			_busy[Vector2i(cx, cz)] = true


func _same(c: Vector2i, d: Vector2i) -> bool:
	var n := c + d
	return t.grid.in_bounds(n) and t.grid.has_flag(n, "wall") and not (t.mv.bld_b != null and t.mv.bld_b.owns(n)) \
		and is_equal_approx(t.top_h(n), t.top_h(c)) and is_equal_approx(t.top_h(n + Vector2i.DOWN), t.top_h(c + Vector2i.DOWN))


## 벽 칸 c의 남쪽 면(y0 땅 ~ y1 벽 위)
func face(c: Vector2i, y0: float, y1: float) -> void:
	if y1 - y0 < MIN_H or not t.grid.has_flag(c, "wall") or _busy.has(c) or not (t.grid.object_at(c + Vector2i.DOWN) as Dictionary).is_empty():
		return
	var z := float(c.y + 1)
	var bas := Basis.IDENTITY
	t._box("block_top", Vector3(c.x + 0.5, y1 - 0.06, z + 0.1), Vector3(0.5, 0.07, 0.1), bas, Color(0.94, 0.94, 0.92), "block_top")  # 앞으로 나온 갓(윗면 앞에서 시작하고 쌓은 돌보다 0.01 높다 — 같은 높이로 겹치면 점선이 깜빡인다)
	_veil(c.x, c.x + 1.0, y1 - 0.5, y1 - 0.14, z + 0.14, 0.42)
	if posmod(c.x, GAP) != 2 or not _same(c, Vector2i.LEFT) or not _same(c, Vector2i.RIGHT):
		return
	var x := c.x + 0.5
	var top := y1 - 0.34
	var mid := y0 + (top - y0) * 0.45
	for s: Array in [[0.27, y0, mid, 0.32, 0.18], [0.21, mid, top, 0.2, 0.1]]:
		var d: float = s[3]
		_veil(x + float(s[0]), x + float(s[0]) + 0.1 + d * 0.7, s[1], s[2], z + 0.145, 0.45)
		t._box("ashlar", Vector3(x, (float(s[1]) + float(s[2])) * 0.5, z + d * 0.5), Vector3(s[0], (float(s[2]) - float(s[1])) * 0.5, d * 0.5), bas, Color(1.02, 1.02, 1.0), "block_top")
		# 비스듬한 갓돌
		var a: float = float(s[0]) + 0.03
		var y: float = s[2]
		t._quad1("block_top", Vector3(x - a, y + (0.12 if mid == y else 0.22), z + float(s[4])), Vector3(x + a, y + (0.12 if mid == y else 0.22), z + float(s[4])), Vector3(x + a, y, z + d + 0.03), Vector3(x - a, y, z + d + 0.03), Vector3(0, 1, 0.4), Color(1.08, 1.08, 1.05))
		_veil(x - float(s[0]), x + float(s[0]), y - 0.1, y, z + d + 0.006, 0.4)
		_veil(x + float(s[0]) - 0.07, x + float(s[0]), s[1], y, z + d + 0.007, 0.3)


func _veil(x0: float, x1: float, y0: float, y1: float, z: float, a: float) -> void:
	t._quad1("shade", Vector3(x0, y0, z), Vector3(x1, y0, z), Vector3(x1, y1, z), Vector3(x0, y1, z), Vector3(0, 0, 1), Color(0, 0, 0, a))
