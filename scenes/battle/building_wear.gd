extends RefCounted
## 지역 옷(2026-12-28 — 사용자: 지붕이 다 빨강·파랑·갈색이고 외벽은 색만 바뀐다): 같은 양식의 집도 지역마다 벽·지붕 재질과 색이 다르고, 왕도에는 뾰족탑과 금 장식이 선다.
## 맵 `art.wear` = WEARS 이름. 집은 양식(style)마다 적힌 옷 가운데 하나를 id로 골라 입는다(늘 같은 집은 같은 옷). 집 데이터 `"wear": {...}`가 있으면 그것을 덧입는다.
##   옷 = {양식 값 덮어쓰기(wall·inner·trim·plinth·gable·win…), "roof": 지붕 재질, "tint": {"wall"|"trim"|"roof"|"plinth": [r, g, b]}, "crown": 지붕 장식 {"spires": 반지름, "at": [모서리 "nw"·"ne"·"sw"·"se"], "wall": 처마 위 몸통 높이, "h": 뾰족 높이, "crest": 금 용마루}}

const GOLD := Color(2.0, 1.45, 0.6)
const WEARS := {
	"royal": {  # 왕도 칼레단: 흰 돌 + 푸른 비늘·녹청 지붕 + 금
		"manor": [
			{"wall": "whitestone", "gable": "whitestone", "win": "lancet", "roof": "scale", "tint": {"roof": [0.62, 0.86, 1.3], "wall": [1.0, 0.97, 0.9]}, "crown": {"spires": 0.85, "wall": 1.5, "h": 3.4, "crest": true}},
			{"wall": "whitestone", "gable": "whitestone", "roof": "verdigris", "tint": {"wall": [1.02, 0.98, 0.9]}, "crown": {"spires": 0.7, "wall": 1.1, "h": 2.8, "at": ["sw", "se"], "crest": true}},
			{"wall": "sandstone", "gable": "sandstone", "win": "lancet", "roof": "scale", "tint": {"roof": [0.95, 0.72, 1.12], "wall": [1.08, 1.04, 0.98]}, "crown": {"crest": true}},
		],
		"cottage": [
			{"plinth": "whitestone", "plinth_h": 0.9, "roof": "scale", "tint": {"wall": [1.14, 1.12, 1.06], "trim": [0.55, 0.62, 0.8], "roof": [0.6, 0.82, 1.25]}, "crown": {"crest": true}},
			{"plinth": "whitestone", "plinth_h": 0.9, "roof": "verdigris", "tint": {"wall": [1.16, 1.08, 0.94], "trim": [0.66, 0.56, 0.5]}},
			{"wall": "whitestone", "gable": "whitestone", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "frame": false, "win": "mullion", "step": 2.4, "quoin": true, "roof": "scale", "tint": {"roof": [0.92, 0.74, 1.08]}},
		],
		"abbey": [{"roof": "scale", "tint": {"roof": [0.62, 0.9, 1.35], "wall": [1.05, 1.02, 0.96]}, "crown": {"spires": 1.0, "wall": 2.2, "h": 4.6, "crest": true}}],
		"keep": [{"wall": "whitestone", "gable": "whitestone", "roof": "scale", "tint": {"roof": [0.62, 0.86, 1.3]}}],
	},
	"amber": {  # 호박 평원: 굴림돌 밑단 + 황토 벽 + 짚·바랜 너와
		"cottage": [
			{"plinth": "fieldstone", "plinth_h": 1.0, "roof": "thatch", "tint": {"wall": [1.12, 0.95, 0.7], "roof": [1.12, 0.98, 0.74]}},
			{"plinth": "fieldstone", "plinth_h": 1.3, "roof": "thatch", "tint": {"wall": [1.08, 0.84, 0.66], "roof": [0.92, 0.86, 0.76]}},
			{"wall": "fieldstone", "gable": "planks", "frame": false, "posts": true, "roof": "shingle", "tint": {"roof": [1.05, 1.06, 1.0], "wall": [1.12, 1.02, 0.86]}},
			{"plinth": "fieldstone", "plinth_h": 0.8, "roof": "shingle", "tint": {"wall": [0.98, 1.0, 0.8], "roof": [1.18, 0.98, 0.68]}},
		],
		"mill": [{"plinth": "fieldstone", "plinth_h": 1.4, "roof": "thatch", "tint": {"wall": [1.05, 0.98, 0.86]}}],
		"chapel": [{"wall": "fieldstone", "gable": "fieldstone", "roof": "verdigris", "tint": {"wall": [1.15, 1.06, 0.92]}}],
	},
	"gate": {  # 일곱째 관문: 그을린 널과 성벽 돌, 쇠빛 지붕
		"cottage": [
			{"wall": "logwall", "gable": "logwall", "frame": false, "posts": true, "roof": "slate", "tint": {"wall": [0.84, 0.86, 0.9], "roof": [0.78, 0.8, 0.86]}},
			{"plinth": "masonry", "plinth_h": 1.4, "roof": "shingle", "tint": {"wall": [0.86, 0.84, 0.8], "roof": [0.66, 0.68, 0.74]}},
			{"wall": "masonry", "gable": "planks", "frame": false, "posts": true, "roof": "verdigris", "tint": {"roof": [0.86, 0.8, 0.72], "wall": [0.92, 0.94, 1.0]}},
		],
	},
	"marsh": {  # 종골: 물바람에 바랜 널집, 이끼 앉은 너와
		"cottage": [
			{"wall": "planks", "inner": "planks", "gable": "planks", "frame": false, "posts": true, "plinth": "fieldstone", "plinth_h": 1.0, "roof": "shingle", "tint": {"wall": [0.86, 1.02, 1.04], "roof": [0.7, 0.92, 0.72], "plinth": [0.8, 0.95, 0.95]}},
			{"plinth": "fieldstone", "plinth_h": 1.2, "roof": "scale", "tint": {"wall": [0.9, 1.02, 1.02], "roof": [0.66, 0.96, 0.98], "trim": [0.8, 0.86, 0.9]}},
			{"wall": "logwall", "gable": "planks", "frame": false, "posts": true, "roof": "thatch", "tint": {"wall": [0.86, 0.96, 0.98], "roof": [0.76, 0.9, 0.72]}},
		],
		"keep": [{"wall": "fieldstone", "gable": "fieldstone", "roof": "scale", "tint": {"wall": [0.86, 0.96, 0.98], "roof": [0.62, 0.86, 0.9]}}],
	},
	"bazaar": {  # 하루장터: 벽마다 다른 물감, 알록달록한 비늘 지붕
		"cottage": [
			{"roof": "scale", "tint": {"wall": [0.72, 1.02, 1.02], "roof": [1.3, 0.78, 0.86], "trim": [0.8, 0.7, 0.66]}},
			{"roof": "scale", "tint": {"wall": [1.24, 0.96, 0.56], "roof": [0.66, 1.06, 1.02]}},
			{"roof": "scale", "tint": {"wall": [1.14, 0.78, 0.74], "roof": [1.36, 1.12, 0.6]}},
			{"roof": "scale", "tint": {"wall": [0.94, 0.82, 1.1], "roof": [0.86, 0.72, 1.24]}},
		],
		"keep": [{"wall": "brick", "gable": "brick", "roof": "scale", "tint": {"roof": [0.98, 0.74, 1.12]}}],
	},
	"evening": {  # 저녁의 집: 흰 돌 + 저녁 하늘빛 지붕
		"abbey": [
			{"roof": "scale", "tint": {"roof": [0.98, 0.84, 1.24], "wall": [1.02, 0.99, 1.0]}, "crown": {"crest": true}},
			{"roof": "scale", "tint": {"roof": [0.82, 0.8, 1.22], "wall": [1.03, 0.99, 0.96]}, "crown": {"spires": 0.8, "wall": 1.2, "h": 3.2, "at": ["sw", "se"]}},
		],
	},
	"debt": {  # 바르탄: 검은 비늘 지붕에 금박, 크림빛 벽
		"manor": [{"wall": "sandstone", "gable": "sandstone", "roof": "scale", "tint": {"roof": [0.62, 0.55, 0.68], "wall": [1.1, 1.02, 0.94], "trim": [1.25, 1.06, 0.72]}, "crown": {"spires": 0.75, "wall": 1.0, "h": 3.0, "at": ["sw", "se"], "crest": true}}],
	},
	"noon": {"keep": [{"wall": "sandstone", "gable": "sandstone", "inner": "sandstone", "roof": "gilt", "tint": {"wall": [1.16, 1.04, 0.82], "roof": [1.0, 0.92, 0.78]}, "crown": {"crest": true}}]},
	"tide": {  # 올루네 사원: 물때 앉은 흰 돌, 녹청 지붕
		"abbey": [{"roof": "verdigris", "tint": {"wall": [0.92, 1.0, 1.0]}, "crown": {"spires": 0.8, "wall": 1.4, "h": 3.4, "at": ["sw", "se"]}}],
		"keep": [{"wall": "whitestone", "gable": "whitestone", "roof": "verdigris", "tint": {"wall": [0.86, 0.96, 0.98]}}],
	},
	"snow": {"timber": [{"wall": "logwall", "gable": "logwall", "frame": false, "posts": true, "roof": "shingle", "tint": {"roof": [1.5, 1.62, 1.8]}}]},
	"gnomon": {"spire": [{"wall": "whitestone", "gable": "whitestone", "inner": "whitestone", "tint": {"wall": [1.04, 0.97, 0.84]}}]},
}


## 집 하나의 옷(없으면 빈 표)
static func pick(art: Dictionary, d: Dictionary) -> Dictionary:
	var set_: Dictionary = WEARS.get(String(art.get("wear", "")), {})
	var opts: Array = set_.get(String(d.get("style", "cottage")), [])
	var out: Dictionary = {}
	if not opts.is_empty():
		var id := String(d.get("house", "")) if d.has("house") else str(d.get("rect", []))
		out = (opts[int(d.get("wear_pick", hash(id) % 997)) % opts.size()] as Dictionary).duplicate(true)
	if d.has("wear"):
		out.merge(d["wear"], true)
	return out


## 양식 + 옷
static func dressed(style: Dictionary, wear: Dictionary) -> Dictionary:
	if wear.is_empty():
		return style
	var st := style.duplicate()
	for k: String in wear:
		if not k in ["roof", "tint", "crown"]:
			st[k] = wear[k]
	return st


## 재질 키 → 색(벽·들보·지붕·밑단)
static func tints(st: Dictionary, wear: Dictionary) -> Dictionary:
	var out := {}
	var t: Dictionary = wear.get("tint", {})
	for role: String in ["plinth", "trim", "wall", "gable", "roof"]:
		var v: Variant = t.get("wall" if role == "gable" else role)
		var key := String(wear.get("roof", "")) if role == "roof" else String(st.get(role, ""))
		if v != null and key != "":
			out[key] = Color(float(v[0]), float(v[1]), float(v[2]))
	return out


## 지붕 위 장식: 모서리 뾰족탑 + 금 용마루
static func crown(m, st: Dictionary, wear: Dictionary, r: Dictionary, x0: float, x1: float, z0: float, z1: float, y: float, pitch: float) -> void:
	var c: Dictionary = wear.get("crown", {})
	if c.is_empty():
		return
	var key := String(wear.get("roof", "slate"))
	if bool(c.get("crest", false)) and String(r.get("type", "ew")) != "flat":
		var ns := String(r.get("type", "ew")) == "ns"
		var top := y + (x1 - x0 if ns else z1 - z0) * 0.5 * pitch + 0.2
		var a := Vector3((x0 + x1) * 0.5, top, z0) if ns else Vector3(x0, top, (z0 + z1) * 0.5)
		var e := Vector3((x0 + x1) * 0.5, top, z1) if ns else Vector3(x1, top, (z0 + z1) * 0.5)
		var n := maxi(3, roundi(a.distance_to(e) / 0.62))
		m._box("block_top", (a + e) * 0.5 + Vector3(0, 0.08, 0), (e - a).abs() * 0.5 + Vector3(0.05, 0.05, 0.05), Basis(), GOLD * 0.8, "block_top")
		for i in n + 1:
			var p := a.lerp(e, float(i) / n)
			var big := i % 4 == 0
			m._box("block_top", p + Vector3(0, 0.36 if big else 0.25, 0), Vector3(0.05, 0.28 if big else 0.16, 0.05), Basis(), GOLD, "block_top")
			if big:
				m._box("block_top", p + Vector3(0, 0.5, 0), Vector3(0.14, 0.045, 0.045), Basis(), GOLD, "block_top")
	if c.has("spires"):
		var rad := float(c["spires"])
		var q := rad * 0.55
		var at := {"nw": Vector2(x0 + q, z0 + q), "ne": Vector2(x1 - q, z0 + q), "sw": Vector2(x0 + q, z1 - q), "se": Vector2(x1 - q, z1 - q)}
		for k: String in c.get("at", ["nw", "ne", "sw", "se"]):
			var p: Vector2 = at[k]
			spire(m, Vector3(p.x, y - 0.35, p.y), rad, float(c.get("wall", 1.4)) + 0.35, float(c.get("h", 3.0)), String(st["wall"]), key if key in ["scale", "slate", "verdigris", "gilt", "tile", "shingle"] else "slate")


## 둥근 뾰족탑: 몸통(좁은 창) + 내민 돌띠 + 원뿔 지붕 + 금 구슬. c = 몸통 밑 한가운데
static func spire(m, c: Vector3, r: float, wall_h: float, cone_h: float, wall: String, roof: String) -> void:
	var n := 16
	var rim := func(i: int, rad: float, y: float) -> Vector3: return c + Vector3(cos(TAU * i / n) * rad, y, sin(TAU * i / n) * rad)
	for i in n:
		var a := TAU * (i + 0.5) / n
		var nm := Vector3(cos(a), 0, sin(a))
		if nm.z < -0.35:
			continue
		var k := 0.98 - 0.26 * nm.x
		var col := Color(k, k, k)
		m._quad(wall, rim.call(i, r, 0.0), rim.call(i + 1, r, 0.0), rim.call(i + 1, r, wall_h), rim.call(i, r, wall_h), nm, [col * 0.8, col * 0.8, col, col])
		for b: Array in [[-0.02, 0.16, 0.1], [wall_h - 0.2, wall_h, 0.17]]:
			var g := GOLD * (0.62 * k) if b[0] > 0.0 else col
			m._quad1("block_top", rim.call(i, r + b[2], b[0]), rim.call(i + 1, r + b[2], b[0]), rim.call(i + 1, r + b[2], b[1]), rim.call(i, r + b[2], b[1]), nm, g)
			m._quad1("block_top", rim.call(i, r - 0.05, b[1]), rim.call(i + 1, r - 0.05, b[1]), rim.call(i + 1, r + b[2], b[1]), rim.call(i, r + b[2], b[1]), Vector3.UP, col * 1.15)
	if wall_h > 1.0:
		for a: float in [PI * 0.5, PI * 0.5 + 0.95, PI * 0.5 - 0.95]:  # 좁은 창
			var nm := Vector3(cos(a), 0, sin(a))
			var t := Vector3(-nm.z, 0, nm.x)
			var o := c + nm * (r + 0.015) + Vector3(0, wall_h * 0.52, 0)
			m._quad1("block_top", o - t * 0.15 - Vector3(0, 0.36, 0), o + t * 0.15 - Vector3(0, 0.36, 0), o + t * 0.15 + Vector3(0, 0.4, 0), o - t * 0.15 + Vector3(0, 0.4, 0), nm, Color(1.1, 1.1, 1.05))
			m._quad1("glass_lit", o + nm * 0.01 - t * 0.09 - Vector3(0, 0.3, 0), o + nm * 0.01 + t * 0.09 - Vector3(0, 0.3, 0), o + nm * 0.01 + t * 0.09 + Vector3(0, 0.33, 0), o + nm * 0.01 - t * 0.09 + Vector3(0, 0.33, 0), nm, Color.WHITE)
	cone(m, c + Vector3(0, wall_h, 0), r + 0.26, cone_h, roof, n)
	finial(m, c + Vector3(0, wall_h + cone_h, 0), 0.13 + r * 0.05)


## 원뿔 지붕(단마다 턱) — UV는 화면 도트
static func cone(m, c: Vector3, r: float, h: float, key: String, n := 16, bell := 0.16) -> void:
	var tiers := maxi(2, roundi(h / 0.95))
	var at := func(i: int, t: float, up: float) -> Vector3:
		var q := r * (1.0 - t) * (1.0 + bell * 4.0 * t * (t - 1.0))  # 살짝 오목하게
		return c + Vector3(cos(TAU * i / n) * q, h * t + up, sin(TAU * i / n) * q)
	for i in n:
		var a := TAU * (i + 0.5) / n
		var nm := Vector3(cos(a), 0.35, sin(a))
		if nm.z < -0.55:
			continue
		var k := 0.98 - 0.34 * nm.x + 0.04 * nm.z
		var u0 := r * TAU * i / n * 32.0
		var u1 := r * TAU * (i + 1) / n * 32.0
		for j in tiers:
			var t0 := float(j) / tiers
			var t1 := float(j + 1) / tiers
			var p: Array = [at.call(i, t0, 0.08 if j > 0 else 0.0), at.call(i + 1, t0, 0.08 if j > 0 else 0.0), at.call(i + 1, t1, 0.0), at.call(i, t1, 0.0)]
			var v0 := (p[0] as Vector3).z * 25.0 - (p[0] as Vector3).y * 20.0
			var v1 := (p[2] as Vector3).z * 25.0 - (p[2] as Vector3).y * 20.0
			var c0 := Color(k, k, k) * 0.9
			var c1 := Color(k, k, k) * 1.08
			m.quad_uv(key, p, [Vector2(u0, v0), Vector2(u1, v0), Vector2(u1, v1), Vector2(u0, v1)], nm, [c0, c0, c1, c1])
			var dn := Vector3(0, -0.1, 0)
			m.quad_uv(key, [p[0], p[1], p[1] + dn, p[0] + dn], [Vector2(u0, v0), Vector2(u1, v0), Vector2(u1, v0 + 2.0), Vector2(u0, v0 + 2.0)], Vector3(nm.x, 0, nm.z), [c0 * 0.45, c0 * 0.45, c0 * 0.45, c0 * 0.45])


## 금 구슬과 창끝
static func finial(m, c: Vector3, s: float) -> void:
	m._blob("block_top", c + Vector3(0, s, 0), Vector3.ONE * s, 1, 0.0, 5, 8, GOLD)
	m._box("block_top", c + Vector3(0, s * 3.4, 0), Vector3(s * 0.24, s * 2.0, s * 0.24), Basis(), GOLD * 1.1, "block_top")
	m._blob("block_top", c + Vector3(0, s * 3.0, 0), Vector3.ONE * s * 0.5, 1, 0.0, 4, 6, GOLD)
