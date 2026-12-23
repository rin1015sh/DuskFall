extends RefCounted
## 건물 양식(map_buildings.gd): 재질 묶음과 벽 꾸미기. 지역·쓰임마다 실루엣과 짜임이 다르다(색만 바꾸지 않는다).
##   cottage 회벽 + 드러난 들보(고요골)   mill 널벽 + 돌 기단(방앗간)   manor 다듬은 돌 + 버팀벽·층 띠(바르탄 장원)
##   chapel 돌 + 뾰족 아치 창·버팀벽(예배당)   abbey 흰 돌 + 줄지은 아치 창(저녁의 집)   keep 성탑 — 두꺼운 돌·드문 좁은 창(관문 탑)   shed 널벽 헛간
## h 벽 높이, wall/inner 바깥·안쪽 벽, trim 들보·띠, cap 자른 면, plinth 기단, frame 드러난 뼈대, win 창 종류, step 칸 사이 간격

const STYLES := {
	"cottage": {"h": 3.4, "wall": "plaster", "inner": "plaster_in", "trim": "timber", "cap": "timber", "plinth": "masonry", "frame": true, "win": "casement", "step": 1.75, "floor": "floorboard", "gable": "plaster", "porch": true},
	"mill": {"h": 3.0, "wall": "planks", "inner": "planks", "trim": "timber", "cap": "timber", "plinth": "masonry", "plinth_h": 0.8, "frame": false, "win": "shutter", "step": 2.6, "floor": "floorboard", "gable": "planks", "posts": true, "porch": true},
	"shed": {"h": 2.2, "wall": "planks", "inner": "planks", "trim": "timber", "cap": "timber", "frame": false, "win": "", "step": 2.0, "floor": "", "gable": "planks", "posts": true},
	"manor": {"h": 4.0, "wall": "masonry", "inner": "plaster_in", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "win": "mullion", "step": 3.0, "floor": "floorboard", "gable": "masonry", "buttress": 6.0, "band": true, "quoin": true, "wainscot": true},
	"keep": {"h": 4.0, "wall": "masonry", "inner": "masonry", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "plinth_h": 0.7, "win": "lancet", "step": 3.8, "floor": "paver", "gable": "masonry", "buttress": 5.6, "band": true, "quoin": true},
	"chapel": {"h": 4.0, "wall": "sandstone", "inner": "plaster_in", "trim": "block_top", "cap": "block_top", "plinth": "masonry", "win": "lancet", "step": 2.3, "floor": "paver", "gable": "sandstone", "buttress": 3.4, "quoin": true},
	"abbey": {"h": 5.4, "wall": "whitestone", "inner": "whitestone", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "win": "lancet", "step": 2.6, "floor": "", "gable": "whitestone", "buttress": 5.2, "band": true, "quoin": true, "wainscot": true},
}
const Dress := preload("res://scenes/battle/building_dress.gd")
const SHUTTERS := [Color(0.62, 0.72, 0.62), Color(0.78, 0.62, 0.5), Color(0.6, 0.68, 0.8), Color(0.85, 0.8, 0.62)]


static func get_style(id: String) -> Dictionary:
	return STYLES.get(id, STYLES["cottage"])


## 바깥벽 한 토막(m = map_buildings)
static func outer_wall(m, b: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float) -> void:
	var st: Dictionary = b["style"]
	var trim: String = st["trim"]
	m.wall(st["wall"], x0, x1, y0, y1, z)
	var w := x1 - x0
	var ph := float(st.get("plinth_h", 0.32)) if st.has("plinth") else 0.0
	if ph > 0.0:
		m.panel(st["plinth"], x0 - 0.04, x1 + 0.04, y0, y0 + ph, z, 0.07, Color.WHITE, false)
	var n := maxi(1, roundi(w / float(st["step"])))
	var step := w / n
	if bool(st.get("frame", false)):
		# 드러난 들보: 도리·중방·기둥·가새
		m.panel(trim, x0, x1, y1 - 0.17, y1, z, 0.05)
		Dress.lace(m, x0, x1, y1, z)
		m.panel(trim, x0, x1, y0 + ph, y0 + ph + 0.12, z, 0.045, Color.WHITE, false)
		if y1 - y0 > 3.0:  # 높은 벽: 허리 도리 하나 더
			m.panel(trim, x0, x1, y0 + (y1 - y0) * 0.33, y0 + (y1 - y0) * 0.33 + 0.12, z, 0.045)
		for k in n + 1:
			var x := clampf(x0 + step * k, x0 + 0.08, x1 - 0.08)
			m.panel(trim, x - 0.075, x + 0.075, y0 + ph, y1 - 0.17, z, 0.045, Color.WHITE, false)
	elif bool(st.get("posts", false)):
		m.panel(trim, x0, x1, y1 - 0.2, y1, z, 0.06)
		for x: float in [x0 + 0.1, x1 - 0.1]:
			m.panel(trim, x - 0.1, x + 0.1, y0 + ph, y1 - 0.2, z, 0.055, Color.WHITE, false)
	else:
		m.panel(trim, x0 - 0.05, x1 + 0.05, y1 - 0.16, y1, z, 0.1)
		if bool(st.get("band", false)) and w > 2.0:
			m.panel(trim, x0, x1, y0 + 0.98, y0 + 1.07, z, 0.05, Color(0.95, 0.95, 0.95))
		if w > 1.0:  # 처마 밑 이빨 돌
			var tn := maxi(1, roundi(w / 0.42))
			for k in tn:
				var tx := x0 + w * (k + 0.5) / tn
				m.panel(trim, tx - 0.07, tx + 0.07, y1 - 0.3, y1 - 0.15, z, 0.08, Color(0.98, 0.98, 0.98))
	if bool(st.get("quoin", false)):
		for sd: float in [-1.0, 1.0]:  # 모서리 돌: 긴 것·짧은 것 번갈아
			var y := y0 + ph
			var j := 0
			while y < y1 - 0.3:
				var ln := 0.34 if j % 2 == 0 else 0.22
				var xa := x0 if sd < 0.0 else x1 - ln
				m.panel(trim, xa, xa + ln, y + 0.015, y + 0.255, z, 0.035, Color(1.04, 1.04, 1.02), false)
				y += 0.27
				j += 1
	if st.has("buttress") and w > 3.0:
		var bn := maxi(1, roundi(w / float(st["buttress"])))
		for k in range(1, bn):
			_buttress(m, st, x0 + w * k / bn, y0, y1, z)
	# 창
	for k in n:
		var cx := x0 + step * (k + 0.5)
		if step < 1.0:
			break
		if st.has("buttress") and w > 3.0:
			var bs := w / maxi(1, roundi(w / float(st["buttress"])))
			var bd := absf(fposmod(cx - x0 + bs * 0.5, bs) - bs * 0.5)
			if bd < 0.6 and cx - x0 > bs * 0.5 and x1 - cx > bs * 0.5:
				continue
		var r: float = m.h01(roundi(cx * 8.0), roundi(z * 8.0), 5)
		if String(st["win"]) != "" and (r < 0.72 or n <= 2):
			var hh := y1 - y0
			window(m, String(st["win"]), cx, y0 + maxf(ph + 0.12, hh * 0.3), y1 - maxf(0.3, hh * (0.24 if hh > 3.0 else 0.14)), z, bool(b["data"].get("lit", false)) and r < 0.5, r)
		elif bool(st.get("frame", false)):
			var a := x0 + step * k + 0.08
			var e := x0 + step * (k + 1) - 0.08
			var up: bool = k % 2 == 0
			m.brace(trim, a, (y0 + ph + 0.1) if up else (y1 - 0.34), e, (y1 - 0.34) if up else (y0 + ph + 0.1), 0.15, z + 0.03)


static func _buttress(m, st: Dictionary, x: float, y0: float, y1: float, z: float) -> void:
	var key: String = st["wall"]
	var top := y1 - 0.55
	for s: Array in [[0.24, 0.0, 0.55, 0.42], [0.18, 0.55, 1.0, 0.24]]:  # 아래가 두꺼운 두 단
		var hw: float = s[0]
		var ya := y0 + (top - y0) * float(s[1])
		var yb := y0 + (top - y0) * float(s[2])
		var d: float = s[3]
		m.wall(key, x - hw, x + hw, ya, yb, z + d, Color(1.02, 1.02, 1.02), 0.85)
		m._quad1("block_top", Vector3(x - hw, yb + 0.2, z), Vector3(x + hw, yb + 0.2, z), Vector3(x + hw, yb, z + d), Vector3(x - hw, yb, z + d), Vector3(0, 1, 0.4), Color.WHITE)


## 창 하나: 깊은 구멍 → 유리 → 틀 → 창턱(kind casement 덧문 달린 창 · shutter 닫힌 널창 · mullion 돌기둥 창 · lancet 뾰족 아치)
static func window(m, kind: String, cx: float, y0: float, y1: float, z: float, lit: bool, r: float) -> void:
	var glass := "glass_lit" if lit else "glass"
	match kind:
		"casement", "shutter":
			var hw := 0.27
			var h := clampf((y1 - y0) * 0.62, minf(0.78, y1 - y0), 1.15)
			var yb := y1 - h - 0.08
			var yt := yb + h
			var sc: Color = SHUTTERS[int(r * 397.0) % SHUTTERS.size()]
			if kind == "shutter":
				m.panel("planks", cx - hw, cx + hw, yb, yt, z, 0.03, Color(0.72, 0.72, 0.72))
			else:
				m.wall(glass, cx - hw, cx + hw, yb, yt, z + 0.012, Color.WHITE, 0.8)
				m.panel("timber", cx - 0.022, cx + 0.022, yb, yt, z, 0.03, Color.WHITE, false)
				m.panel("timber", cx - hw, cx + hw, (yb + yt) * 0.5 - 0.02, (yb + yt) * 0.5 + 0.03, z, 0.03, Color.WHITE, false)
				if r > 0.2:
					for sd: float in [-1.0, 1.0]:
						var xa := cx + sd * (hw + 0.05) - (0.2 if sd < 0.0 else 0.0)
						m.panel("planks", xa, xa + 0.2, yb - 0.02, yt + 0.02, z, 0.05, sc * 1.25, false)
			for f: Array in [[cx - hw - 0.06, cx + hw + 0.06, yt, yt + 0.09], [cx - hw - 0.06, cx - hw, yb, yt], [cx + hw, cx + hw + 0.06, yb, yt]]:
				m.panel("timber", f[0], f[1], f[2], f[3], z, 0.04, Color.WHITE, false)
			m.panel("timber", cx - hw - 0.12, cx + hw + 0.12, yb - 0.09, yb, z, 0.11)
		"mullion":
			var hw2 := 0.52
			var h2 := minf(1.75, y1 - y0)
			var ya := y1 - h2 - 0.05
			m.wall(glass, cx - hw2, cx + hw2, ya, ya + h2, z + 0.012, Color.WHITE, 0.75)
			m.panel("block_top", cx - hw2 - 0.1, cx + hw2 + 0.1, ya + h2, ya + h2 + 0.13, z, 0.07)
			m.panel("block_top", cx - hw2 - 0.14, cx + hw2 + 0.14, ya - 0.11, ya, z, 0.12)
			for xx: float in [cx - hw2 - 0.09, cx - 0.045, cx + hw2]:
				m.panel("block_top", xx, xx + 0.09, ya, ya + h2, z, 0.045, Color.WHITE, false)
			m.panel("block_top", cx - hw2, cx + hw2, ya + h2 * 0.6, ya + h2 * 0.6 + 0.06, z, 0.03, Color.WHITE, false)
		"lancet":
			var hw3 := 0.26 + 0.05 * clampf(y1 - y0 - 1.4, 0.0, 1.5)
			var h3 := minf(2.5, y1 - y0)
			var yl := y1 - h3
			var sp := yl + h3 * 0.66
			_pointed(m, "block_top", cx, yl - 0.03, sp, hw3 + 0.11, y1 + 0.12, z + 0.02, Color(1.03, 1.03, 1.0))
			_pointed(m, glass, cx, yl, sp, hw3, y1, z + 0.035, Color.WHITE)
			m.panel("block_top", cx - 0.02, cx + 0.02, yl, y1 - 0.12, z + 0.02, 0.025, Color.WHITE, false)
			m.panel("block_top", cx - hw3 - 0.14, cx + hw3 + 0.14, yl - 0.13, yl, z, 0.12)


## 뾰족 아치 모양 면(아래 네모 + 위 굽은 삼각)
static func _pointed(m, key: String, cx: float, y0: float, sp: float, hw: float, tip: float, z: float, col: Color) -> void:
	m.wall(key, cx - hw, cx + hw, y0, sp, z, col, 0.85)
	var prev := Vector2(hw, sp)
	for k in range(1, 5):
		var t := k / 4.0
		var p := Vector2(hw * cos(t * PI * 0.5), sp + (tip - sp) * pow(t, 0.8))
		m._quad1(key, Vector3(cx - prev.x, prev.y, z), Vector3(cx + prev.x, prev.y, z), Vector3(cx + p.x, p.y, z), Vector3(cx - p.x, p.y, z), Vector3(0, 0, 1), col)
		prev = p
