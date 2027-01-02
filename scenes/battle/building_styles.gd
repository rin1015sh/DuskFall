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
	"dungeon": {"h": 2.0, "wall": "masonry", "inner": "masonry", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "plinth_h": 0.7, "win": "", "step": 3.8, "floor": "paver", "gable": "masonry"},  # 땅속 — 창이 없다
	"sewer": {"h": 3.0, "wall": "greenbrick", "inner": "greenbrick", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "plinth_h": 0.7, "win": "", "step": 3.4, "floor": "cobble", "gable": "greenbrick"},
	"chapel": {"h": 4.0, "wall": "sandstone", "inner": "plaster_in", "trim": "block_top", "cap": "block_top", "plinth": "masonry", "win": "lancet", "step": 2.3, "floor": "paver", "gable": "sandstone", "buttress": 3.4, "quoin": true},
	"spire": {"h": 4.0, "wall": "sandstone", "inner": "sandstone", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "plinth_h": 1.0, "win": "lancet", "step": 3.1, "floor": "paver", "gable": "sandstone", "plain": true},
	"abbey": {"h": 5.4, "wall": "whitestone", "inner": "whitestone", "trim": "block_top", "cap": "block_top", "plinth": "ashlar", "win": "lancet", "step": 2.6, "floor": "", "gable": "whitestone", "buttress": 5.2, "band": true, "quoin": true, "wainscot": true},
}
const Dress := preload("res://scenes/battle/building_dress.gd")
const Relief := preload("res://scenes/battle/building_relief.gd")  # 기둥·띠·그림자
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
		m.panel(st["plinth"], x0 - 0.04, x1 + 0.04, y0, y0 + ph, z, 0.09, Color.WHITE, false)
		m.wall(st["plinth"], x0 - 0.04, x1 + 0.04, y0 + ph - 0.05, y0 + ph, z + 0.094, Color(1.2, 1.2, 1.18), 1.0)
	var n := maxi(1, roundi(w / float(st["step"])))
	var step := w / n
	if bool(st.get("plain", false)):  # 휜 탑: 띠 없이 곧은 벽기둥만(띠가 겹치면 갈비뼈처럼 보인다)
		for k in n:
			m.panel(trim, x0 + step * k - 0.17, x0 + step * k + 0.17, y0 + ph, y1, z, 0.15, Color(0.92, 0.9, 0.86), false)
	elif bool(st.get("frame", false)):
		Relief.frame(m, st, x0, x1, y0, y1, z, ph, n, step)
		Dress.lace(m, x0, x1, y1, z + 0.08)
	elif bool(st.get("posts", false)):
		Relief.posts(m, st, x0, x1, y0, y1, z, ph, n, step)
	else:
		Relief.stone(m, st, x0, x1, y0, y1, z, ph, n, step)
	# 창
	for k in n:
		var cx := x0 + step * (k + 0.5)
		if step < 1.0:
			break
		var r: float = m.h01(roundi(cx * 8.0), roundi(z * 8.0), 5)
		if door_prop(m, cx, z):
			continue  # 문 그림이 걸린 자리(성벽 위로 난 문)
		if String(st["win"]) != "" and (r < 0.72 or n <= 2):
			var hh := y1 - y0
			window(m, String(st["win"]), cx, y0 + maxf(ph + 0.12, hh * 0.3), y1 - maxf(0.3, hh * (0.24 if hh > 3.0 else 0.14)), z, bool(b["data"].get("lit", false)) and r < 0.5, r, String(st["wall"]))
		elif bool(st.get("frame", false)):
			var a := x0 + step * k + 0.08
			var e := x0 + step * (k + 1) - 0.08
			var up: bool = k % 2 == 0
			Relief.brace(m, trim, String(st["wall"]), a, (y0 + ph + 0.1) if up else (y1 - 0.34), e, (y1 - 0.34) if up else (y0 + ph + 0.1), z)


static func door_prop(m, cx: float, z: float) -> bool:
	for p: Dictionary in m.mv.art().get("props", []):
		if String(p["id"]).ends_with("door") and absf(float(p["at"][0]) + 0.5 - cx) < 1.2 and absf(float(p["at"][1]) - z) < 1.5:
			return true
	return false


## 창 하나: 깊은 구멍 → 유리 → 틀 → 창턱(kind casement 덧문 달린 창 · shutter 닫힌 널창 · mullion 돌기둥 창 · lancet 뾰족 아치)
static func window(m, kind: String, cx: float, y0: float, y1: float, z: float, lit: bool, r: float, back := "plaster_in") -> void:
	var glass := "glass_lit" if lit else "glass"
	if m._grp == "front" and m.warp == null and kind != "shutter":
		var hw0 := 0.27 if kind == "casement" else 0.46
		var h0 := clampf((y1 - y0) * 0.62, minf(0.78, y1 - y0), 1.15) if kind == "casement" else minf(1.6, y1 - y0)
		m.panes.append([cx - hw0, cx + hw0, y1 - h0 - 0.08, y1 - 0.08, z, m.face_y0])
	match kind:
		"casement", "shutter":
			var hw := 0.27
			var h := clampf((y1 - y0) * 0.62, minf(0.78, y1 - y0), 1.15)
			var yb := y1 - h - 0.08
			var yt := yb + h
			Relief.frame_cast(m, back, cx - hw - 0.06, cx + hw + 0.06, yb - 0.09, yt + 0.09, z)
			var sc: Color = SHUTTERS[int(r * 397.0) % SHUTTERS.size()]
			if kind == "shutter":
				m.panel("planks", cx - hw, cx + hw, yb, yt, z, 0.03, Color(0.72, 0.72, 0.72))
			else:
				m.wall(glass, cx - hw, cx + hw, yb, yt, z + 0.012, Color.WHITE, 0.8)
				Relief.recess(m, glass, cx - hw, cx + hw, yb, yt, z + 0.016, 0.075)
				m.panel("timber", cx - 0.022, cx + 0.022, yb, yt, z, 0.03, Color.WHITE, false)
				m.panel("timber", cx - hw, cx + hw, (yb + yt) * 0.5 - 0.02, (yb + yt) * 0.5 + 0.03, z, 0.03, Color.WHITE, false)
				if r > 0.2:
					for sd: float in [-1.0, 1.0]:
						var xa := cx + sd * (hw + 0.05) - (0.2 if sd < 0.0 else 0.0)
						m.panel("planks", xa, xa + 0.2, yb - 0.02, yt + 0.02, z, 0.07, sc * 1.25, false)
			for f: Array in [[cx - hw - 0.06, cx + hw + 0.06, yt, yt + 0.09], [cx - hw - 0.06, cx - hw, yb, yt], [cx + hw, cx + hw + 0.06, yb, yt]]:
				m.panel("timber", f[0], f[1], f[2], f[3], z, 0.09, Color(1.08, 1.06, 1.04), false)
			m.panel("timber", cx - hw - 0.12, cx + hw + 0.12, yb - 0.09, yb, z, 0.16, Color(1.12, 1.1, 1.06))
		"mullion":
			var hw2 := 0.52
			var h2 := minf(1.75, y1 - y0)
			var ya := y1 - h2 - 0.05
			Relief.frame_cast(m, back, cx - hw2 - 0.1, cx + hw2 + 0.1, ya - 0.11, ya + h2 + 0.13, z, 0.13)
			m.wall(glass, cx - hw2, cx + hw2, ya, ya + h2, z + 0.012, Color.WHITE, 0.75)
			for gx: float in [cx - hw2, cx + 0.045]:
				Relief.recess(m, glass, gx, gx + hw2 - 0.045, ya, ya + h2, z + 0.016, 0.11)
			m.panel("block_top", cx - hw2 - 0.1, cx + hw2 + 0.1, ya + h2, ya + h2 + 0.13, z, 0.15, Color(1.08, 1.08, 1.05), false)
			m.panel("block_top", cx - hw2 - 0.14, cx + hw2 + 0.14, ya - 0.11, ya, z, 0.19, Color(1.08, 1.08, 1.05), false)
			for xx: float in [cx - hw2 - 0.09, cx - 0.045, cx + hw2]:
				m.panel("block_top", xx, xx + 0.09, ya, ya + h2, z, 0.09, Color.WHITE, false)
			m.panel("block_top", cx - hw2, cx + hw2, ya + h2 * 0.6, ya + h2 * 0.6 + 0.06, z, 0.03, Color.WHITE, false)
		"lancet":
			var hw3 := 0.26 + 0.05 * clampf(y1 - y0 - 1.4, 0.0, 1.5)
			var h3 := minf(2.5, y1 - y0)
			var yl := y1 - h3
			var sp := yl + h3 * 0.66
			_pointed(m, back, cx + 0.11, yl - 0.36, sp - 0.1, hw3 + 0.13, y1 + 0.02, z + 0.012, Color(0.5, 0.5, 0.52))  # 창틀이 벽에 진 그림자
			_pointed(m, "block_top", cx, yl - 0.03, sp, hw3 + 0.14, y1 + 0.16, z + 0.02, Color(1.12, 1.12, 1.08))
			_pointed(m, "block_top", cx, yl, sp, hw3 + 0.05, y1 + 0.05, z + 0.026, Color(0.62, 0.62, 0.62))  # 안으로 꺾인 틀
			_pointed(m, glass, cx, yl, sp, hw3, y1, z + 0.032, Color(0.38, 0.38, 0.42))  # 깊이 그늘
			_pointed(m, glass, cx + 0.035, yl, sp - 0.05, hw3 - 0.035, y1 - 0.14, z + 0.038, Color.WHITE)
			m.panel("block_top", cx - 0.02, cx + 0.02, yl, y1 - 0.2, z + 0.02, 0.025, Color.WHITE, false)
			m.panel("block_top", cx - hw3 - 0.14, cx + hw3 + 0.14, yl - 0.13, yl, z, 0.19, Color(1.1, 1.1, 1.06), false)


## 뾰족 아치 모양 면(아래 네모 + 위 굽은 삼각)
static func _pointed(m, key: String, cx: float, y0: float, sp: float, hw: float, tip: float, z: float, col: Color) -> void:
	m.wall(key, cx - hw, cx + hw, y0, sp, z, col, 0.85)
	var prev := Vector2(hw, sp)
	for k in range(1, 5):
		var t := k / 4.0
		var p := Vector2(hw * cos(t * PI * 0.5), sp + (tip - sp) * pow(t, 0.8))
		m._quad1(key, Vector3(cx - prev.x, prev.y, z), Vector3(cx + prev.x, prev.y, z), Vector3(cx + p.x, p.y, z), Vector3(cx - p.x, p.y, z), Vector3(0, 0, 1), col)
		prev = p
