extends RefCounted
## 천연 돌다리(맵 `art.ruin_build` kind "rock_arch", 2026-12-27 — 자연 지형 길): 동서로 걸친 바위 아치 한 덩이.
## {"x0", "x1": 걸친 구간, "z0", "z1": 남북 폭, "deck": 윗면 높이, "legs": [바위 다리 x…], "foot": 다리 밑 높이, "ends": [서쪽, 동쪽 끝 두께]}
## 윗면 가장자리와 밑면은 잡음으로 울퉁불퉁하다(칸 모양이 안 보이게). 다리 칸 판 높이(mv._bridge_h)를 채워 캐릭터가 위에 선다.
## 규칙 높이·막힘은 맵 데이터(mask 층)가 정한다. 밑으로 지나가는 길은 맵 links(kind cave)로 잇는다.

const STEP := 0.25
const THIN := 0.95  # 아치 꼭대기 두께


static func build(m: RefCounted, p: Dictionary) -> void:
	var x0 := float(p["x0"])
	var x1 := float(p["x1"])
	var z0 := float(p["z0"])
	var z1 := float(p["z1"])
	var deck := float(p["deck"])
	var ends: Array = p.get("ends", [5.0, 5.0])
	var n := maxi(4, roundi((x1 - x0) / STEP))
	var prev := {}
	for i in n + 1:
		var x := lerpf(x0, x1, float(i) / n)
		var e := minf(1.0, minf(x - x0, x1 - x) / 1.2)  # 두 끝은 땅 가장자리에 딱 맞춘다
		var s := {
			"n": z0 + (_wave(x, 3.0) * 0.32 - 0.04) * e,
			"s": z1 - (_wave(x, 11.0) * 0.36 - 0.06) * e,
			"u": _under(x, x0, x1, deck, p, ends),
			"x": x,
		}
		if not prev.is_empty():
			_slice(m, prev, s, deck)
		prev = s
	for cx in range(floori(x0), ceili(x1)):
		for cz in range(floori(z0), ceili(z1)):
			var c := Vector2i(cx, cz)
			if m.mv.grid.in_bounds(c) and float(m.mv.grid.height(c)) >= deck - 0.01:
				m.mv._bridge_h[c] = deck


## 밑면 높이: 받침(두 끝·다리)에 가까울수록 아래로 흘러내린다
static func _under(x: float, x0: float, x1: float, deck: float, p: Dictionary, ends: Array) -> float:
	var foot := float(p.get("foot", -9.0))
	var stops := [[x0, deck - float(ends[0]), 0.0], [x1, deck - float(ends[1]), 0.0]]
	for lx: float in p.get("legs", []):
		stops.append([lx, foot, 0.8])
	var y := deck - THIN
	for s: Array in stops:
		var d := maxf(0.0, absf(x - float(s[0])) - float(s[2]))
		var reach := 2.6 if float(s[2]) > 0.0 else 3.4
		var k := clampf(1.0 - d / reach, 0.0, 1.0)
		y = minf(y, lerpf(deck - THIN, float(s[1]), pow(k, 2.6)))
	return y + _wave(x * 1.7, 29.0) * 0.4 - 0.2


static func _wave(x: float, salt: float) -> float:
	return 0.5 + 0.28 * sin(x * 1.31 + salt) + 0.16 * sin(x * 2.9 + salt * 2.3) + 0.06 * sin(x * 7.1 + salt * 5.1)


static func _slice(m: RefCounted, a: Dictionary, b: Dictionary, deck: float) -> void:
	var w := Color.WHITE
	var xa := float(a["x"])
	var xb := float(b["x"])
	var top := deck - 0.012  # 두 끝이 땅과 겹치는 곳은 땅이 위
	var an := Vector3(xa, top, a["n"])
	var bn := Vector3(xb, top, b["n"])
	var bs := Vector3(xb, top, b["s"])
	var az := Vector3(xa, top, a["s"])
	m._quad1("rock_top", an, bn, bs, az, Vector3.UP, w)
	# 가장자리 빛 테(terrain_ruin._rim과 같은 구실)
	var up := Vector3(0, 0.006, 0)
	var lit := Color(1.16, 1.16, 1.16)
	m._quad1("rock_top", an + up, bn + up, bn + up + Vector3(0, 0, 0.075), an + up + Vector3(0, 0, 0.075), Vector3.UP, lit)
	# 앞면: 밑으로 갈수록 안으로 들어간다. 깊이마다 어두워진다
	var pid := Vector2(float(posmod(roundi(deck * 4.0) * 7 + 3, 997)), 0.0)
	var fa := Vector3(xa, a["u"], float(a["s"]) - 0.3)
	var fb := Vector3(xb, b["u"], float(b["s"]) - 0.3)
	var hint := Vector3(0, -0.1, 1)
	var ca := _deep(m, deck - fa.y)
	var cb := _deep(m, deck - fb.y)
	m._tri("rock", az, bs, fb, hint, w, w, cb, pid, pid, pid)
	m._tri("rock", az, fb, fa, hint, w, cb, ca, pid, pid, pid)


## 깊이에 따른 어둠(art.void "deep" 색 쪽으로)
static func _deep(m: RefCounted, d: float) -> Color:
	var v: Dictionary = m.mv.art().get("void", {})
	var to := Color.html(str(v.get("deep", "#8a8a8a")))
	return Color(0.86, 0.86, 0.86).lerp(to, clampf(d / 16.0, 0.0, 1.0))
