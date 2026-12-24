extends "res://scenes/battle/mover_meshes.gd"
## 맵마다 하나뿐인 벽 없는 층의 그림(deck_view.gd "deck": {"kind": 함수 이름} — 2026-12-24 스테이지 개별화). 규칙 칸은 도면 글자 그대로, 여기는 그림만.
##   tube 쓰러진 탑 속: 누운 통의 안쪽(바닥 = 옛 벽, 북쪽 벽은 둥글게 말려 오른다). {"r": 반지름, "ribs": 간격, "windows": [x…] 북쪽 벽 창, "floor_windows": [x…] 바닥이 된 창}

const W := Color.WHITE

var rotten := {}
var holes := {}


func deck_tube(d: Dictionary, o: Vector3) -> void:
	var w := float(d["rect"][2])
	var h := float(d["rect"][3])
	var r := float(d.get("r", h * 0.5 - 0.4))
	var zc := o.z + h * 0.5
	var x0 := o.x + 0.2
	var x1 := o.x + w - 0.2
	var flat := r * 0.86  # 바닥은 거의 평평하게(칸이 읽히게), 가장자리만 말려 오른다
	var prof: Array = [[r * 1.02, 0.42], [r * 0.98, 0.16], [flat, 0.0], [-flat, 0.0], [-r * 1.0, 0.24], [-r * 1.1, 0.7], [-r * 1.12, 1.3], [-r * 1.04, 1.9], [-r * 0.86, 2.4]]
	var cols := int(w)
	for i in cols:
		var a := x0 + (x1 - x0) * i / cols
		var b := x0 + (x1 - x0) * (i + 1) / cols
		for j in prof.size() - 1:
			var p: Array = prof[j]
			var q: Array = prof[j + 1]
			var steps := 5 if j == 2 else 1
			for s in steps:
				var za := lerpf(float(p[0]), float(q[0]), float(s) / steps)
				var zb := lerpf(float(p[0]), float(q[0]), float(s + 1) / steps)
				var ya := lerpf(float(p[1]), float(q[1]), float(s) / steps)
				var yb := lerpf(float(p[1]), float(q[1]), float(s + 1) / steps)
				var c := Vector2i(int(a - o.x + 0.3), int(zc + (za + zb) * 0.5 - o.z))
				if holes.has(Vector2i(int(o.x), int(o.z)) + c):
					continue
				var bad: bool = rotten.has(c)
				var k := (0.92 if j == 2 else 1.02 - 0.09 * maxf(0.0, j - 4.0)) * (0.66 if bad else 1.0)
				_quad1("flag" if j in [1, 2, 3] else "ashlar", Vector3(a, o.y + ya, zc + za), Vector3(b, o.y + ya, zc + za), Vector3(b, o.y + yb, zc + zb), Vector3(a, o.y + yb, zc + zb), Vector3(0, 1.0, 0.4), W * k)
				if bad and s % 2 == 0:
					bar(Vector3(a, o.y + 0.02, zc + za), Vector3(b, o.y + 0.02, zc + zb), 0.03, Color(0.08, 0.07, 0.07))
	# 갈비 띠(옛 층 사이 돌띠)
	var gap := float(d.get("ribs", 5.0))
	var x := x0 + gap * 0.6
	while x < x1 - 0.4:
		for j in range(2, prof.size() - 1):
			var p: Array = prof[j]
			var q: Array = prof[j + 1]
			_quad1("carved", Vector3(x - 0.2, o.y + float(p[1]) + 0.03, zc + float(p[0]) + 0.05), Vector3(x + 0.2, o.y + float(p[1]) + 0.03, zc + float(p[0]) + 0.05), Vector3(x + 0.2, o.y + float(q[1]) + 0.03, zc + float(q[0]) + 0.05), Vector3(x - 0.2, o.y + float(q[1]) + 0.03, zc + float(q[0]) + 0.05), Vector3(0, 1.0, 0.4), W * (0.86 if j == 2 else 1.1))
		x += gap
	# 옆으로 누운 나선 계단: 북쪽 벽에서 튀어나온 디딤돌
	for i in int((x1 - x0) / 1.15):
		var t := float(i) / ((x1 - x0) / 1.15)
		var y := 0.7 + 1.3 * absf(sin(t * PI * 2.6))
		box(Vector3(x0 + 0.6 + i * 1.15, o.y + y, zc - r * 0.98), Vector3(0.09, 0.3, 0.3), STONE * 0.86)
	for wx: float in d.get("windows", []):
		var cx := o.x + wx
		var z := zc - r * 1.05
		_quad1("m", Vector3(cx - 0.34, o.y + 0.95, z + 0.06), Vector3(cx + 0.34, o.y + 0.95, z + 0.06), Vector3(cx + 0.34, o.y + 1.85, z + 0.1), Vector3(cx - 0.34, o.y + 1.85, z + 0.1), Vector3(0, 0, 1), Color(1.25, 1.02, 0.7))
		for s: float in [-1.0, 1.0]:
			box(Vector3(cx + 0.42 * s, o.y + 1.4, z + 0.12), Vector3(0.08, 0.52, 0.08), STONE)
		box(Vector3(cx, o.y + 0.9, z + 0.14), Vector3(0.5, 0.07, 0.12), STONE)
		shaft(Vector3(cx, o.y + 1.5, z + 0.12), Vector3(cx + 0.8, o.y + 0.04, zc + r * 0.55), 0.6, 1.3, Color(1.0, 0.8, 0.5, 0.3))
	for wx: float in d.get("floor_windows", []):
		var c := Vector3(o.x + wx, o.y + 0.03, zc - 0.5)
		box(c, Vector3(0.5, 0.05, 0.5), STONE * 0.9)
		box(c + Vector3(0, 0.035, 0), Vector3(0.38, 0.03, 0.38), Color(0.05, 0.07, 0.09))
		for k: float in [-0.18, 0.18]:
			box(c + Vector3(k, 0.07, 0), Vector3(0.025, 0.02, 0.38), IRON)
	# 끊긴 두 끝: 삐죽한 돌
	var rr := RandomNumberGenerator.new()
	rr.seed = 12
	for e: float in [x0, x1]:
		for i in 14:
			var j := rr.randi_range(0, prof.size() - 1)
			box(Vector3(e + rr.randf_range(-0.35, 0.35), o.y + float(prof[j][1]) + 0.08, zc + float(prof[j][0])), Vector3(rr.randf_range(0.12, 0.3), rr.randf_range(0.08, 0.2), 0.2), STONE * rr.randf_range(0.75, 1.05), Basis(Vector3.UP, rr.randf()))
