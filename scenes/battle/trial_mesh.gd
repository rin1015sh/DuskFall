extends "res://scenes/battle/mover_meshes.gd"
## 「해 없는 시험」의 그림(2026-12-26). map_movers "custom" {"file": "trial_mesh", "fn"}:
##   pool {r} 등불이 바닥에 떨군 빛(규칙의 빛 반지름과 같은 크기 — 끝은 옅은 띠) · lamp {} 매단 등불
##   veil {w, h} 별이 비치는 빈 자리(왼쪽 위 칸이 기준) · step {} 드러난 디딤돌 · chart {w, h, stars, k} 바닥에 새긴 별자리 그림

const VOID := Color(0.006, 0.01, 0.03)
const STAR := Color(0.75, 0.86, 1.0)


## 가운데는 환하고 둘레로 갈수록 옅어진다. 규칙의 빛 끝(반지름)은 옅은 띠로만 남긴다 — 어디까지 닿는지는 읽히되 자로 그은 테두리는 없게(2026-12-28)
func pool(d: Dictionary) -> void:
	var r := float(d.get("r", 2.0)) + 0.35
	var prof := [[0.0, 0.34], [0.35, 0.3], [0.62, 0.2], [0.8, 0.13], [0.9, 0.15], [0.97, 0.1], [1.16, 0.0]]
	var n := 36
	var up := Vector3(0, 0.07, 0)
	for i in n:
		var a := TAU * i / n
		var e := TAU * (i + 1) / n
		var d0 := Vector3(cos(a), 0, sin(a)) * r * (1.0 + 0.025 * sin(a * 5.0 + 0.7))
		var d1 := Vector3(cos(e), 0, sin(e)) * r * (1.0 + 0.025 * sin(e * 5.0 + 0.7))
		for j in prof.size() - 1:
			var c0 := Color(1.0, 0.78, 0.44, prof[j][1])
			var c1 := Color(1.0, 0.74, 0.4, prof[j + 1][1])
			_quad("glow", up + d0 * prof[j][0], up + d1 * prof[j][0], up + d1 * prof[j + 1][0], up + d0 * prof[j + 1][0], Vector3.UP, [c0, c0, c1, c1])


func lamp(_d: Dictionary) -> void:
	bar(Vector3(0, 0.3, 0), Vector3(0, 7.0, 0), 0.03, IRON)
	lantern(1.3, Color(1.0, 0.72, 0.34))
	halo(Vector3(0, 0, 0.1), 1.1, Color(1.0, 0.8, 0.45, 0.45))


func _slab(x0: float, z0: float, x1: float, z1: float, y: float, col: Color) -> void:
	_quad1("m", Vector3(x0, y, z0), Vector3(x1, y, z0), Vector3(x1, y, z1), Vector3(x0, y, z1), Vector3.UP, col)


func _spark(x: float, z: float, y: float, s: float, col: Color) -> void:
	_quad1("m", Vector3(x, y, z - s), Vector3(x + s, y, z), Vector3(x, y, z + s), Vector3(x - s, y, z), Vector3.UP, col)


func veil(d: Dictionary) -> void:
	var w := float(d["w"])
	var h := float(d["h"])
	_slab(-0.5, -0.5, w - 0.5, h - 0.5, 0.05, VOID)
	var rnd := RandomNumberGenerator.new()
	rnd.seed = 417
	for i in int(w * h * 0.9):
		_spark(rnd.randf_range(-0.4, w - 0.6), rnd.randf_range(-0.4, h - 0.6), 0.06, rnd.randf_range(0.02, 0.05), STAR * rnd.randf_range(0.12, 0.5))


func step(_d: Dictionary) -> void:
	_slab(-0.44, -0.44, 0.44, 0.44, 0.07, Color(0.09, 0.12, 0.24))
	_slab(-0.36, -0.36, 0.36, 0.36, 0.08, Color(0.17, 0.22, 0.4))
	_spark(0, 0, 0.09, 0.2, STAR)
	halo(Vector3(0, 0.12, 0), 0.7, Color(0.5, 0.65, 1.0, 0.22))


func chart(d: Dictionary) -> void:
	var k := float(d.get("k", 0.34))
	var w := float(d["w"]) * k
	var h := float(d["h"]) * k
	_slab(-w / 2 - 0.12, -h / 2 - 0.12, w / 2 + 0.12, h / 2 + 0.12, 0.05, Color(0.3, 0.27, 0.2))
	_slab(-w / 2, -h / 2, w / 2, h / 2, 0.06, Color(0.03, 0.045, 0.12))
	var prev := Vector2.INF
	for s: Array in d["stars"]:
		var p := Vector2((float(s[0]) + 0.5) * k - w / 2, (float(s[1]) + 0.5) * k - h / 2)
		if prev != Vector2.INF:
			var side := (p - prev).orthogonal().normalized() * 0.018
			_quad1("m", Vector3(prev.x + side.x, 0.07, prev.y + side.y), Vector3(p.x + side.x, 0.07, p.y + side.y), Vector3(p.x - side.x, 0.07, p.y - side.y), Vector3(prev.x - side.x, 0.07, prev.y - side.y), Vector3.UP, STAR * 0.4)
		_spark(p.x, p.y, 0.08, 0.1, STAR)
		prev = p
