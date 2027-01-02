extends "res://scenes/battle/ruin_mesh.gd"
## 건물 층(맵 `art.buildings`, 2026-12-22 그래픽 전면 개선): 벽 칸으로 된 방을 '집'으로 그린다 — 얇은 벽·양식별 재질·창·문틀·지붕.
## 규칙은 그대로(벽 칸 = 막힘·시야·엄폐). 여기는 그림만: 이 층이 맡은 벽 칸은 terrain_ruin이 돌 상자로 그리지 않는다.
## 데이터: {"rect": [x0, y0, x1, y1](벽 칸까지, 끝 포함), "style": STYLES 키, "roof": {...} 또는 없음(지붕 없는 폐가), "floor": 재질 키, "lit": 창에 불}
##   roof: {"type": "ew"(용마루 동서)|"ns"(용마루 남북 — 앞에 박공)|"flat"(성가퀴 옥상), "key": 지붕 재질, "rise": 물매(칸당 높이), "eave": 처마,
##          "sag": 처짐, "holes": [[x, z, 반지름]...], "cross": [[x, 폭]...] 앞 박공, "dormers": [x...], "chimneys": [[x, z]...], "turret": [x, z, 폭, 높이], "dome": [x, z, 반지름, 몸통 높이], "belfry": [창 수, 창 높이]}
##   "closed": true = 들어갈 수 없는 집(지붕을 걷지 않는다). 여러 층 겉모습은 도면 집과 같은 "house"·"storey": 0·"base"·"outer": [[바닥, 벽 높이]...]
## 지붕 걷기: 파티(전투 중이면 싸우는 이 모두)가 안에 있거나 마우스가 올라가면 지붕과 앞벽 위쪽이 점무늬로 걷힌다(update).
## 카메라는 남쪽 위에서만 보므로 남쪽 면·윗면만 만든다(동서·북쪽 면은 화면에 안 나온다).

const V := preload("res://scenes/battle/view3d.gd")
const Style := preload("res://scenes/battle/building_styles.gd")
const Dress := preload("res://scenes/battle/building_dress.gd")  # 담쟁이·장작·처마 무늬(먹선 화풍)
const Roofs := preload("res://scenes/battle/building_roofs.gd")
const Floors := preload("res://scenes/battle/building_floors.gd")
const Inner := preload("res://scenes/battle/building_inner.gd")
const Walls := preload("res://scenes/battle/building_walls.gd")
const Wear := preload("res://scenes/battle/building_wear.gd")  # 지역 옷
const Shape := preload("res://scenes/battle/building_shape.gd")  # 둥근 탑·여덟모·ㄷ자(2026-12-24)
const PropOrder := preload("res://scenes/battle/prop_order.gd")
const WindowLight := preload("res://scenes/battle/window_light.gd")
var face_y0 := 0.0
var panes: Array = []  # 지금 쌓는 집 앞벽의 창 자리(building_styles.window가 적는다)
const HT := 0.27        # 벽 반 두께(칸) — 규칙은 한 칸 전부 막힘
const CUT_H := 0.1      # 사라진 벽이 바닥에 남기는 자취(여기 벽이 있다)
const FADE_SEC := 0.22
const HOLD_SEC := 1.6   # 나가거나 마우스가 벗어난 뒤 이만큼 있다가 닫는다(깜빡임 방지)
const CAP_K := Color(0.6, 0.57, 0.55)  # 자른 면은 어둡게 — 마루와 갈리게
const DOOR_H := 2.9     # 문 구멍은 이보다 높지 않게(높은 방앗간 1층)
const DOOR_LO := Color(0.24, 0.22, 0.2)
const DOOR_HI := Color(0.07, 0.07, 0.08)
const GROUPS := ["base", "inner", "front", "cut", "up1", "up2", "up3", "up4", "up5", "up6", "up7", "roof"]

var mv
var grid: Node
var list: Array[Dictionary] = []
var owner := {}   # 벽 칸 → 건물 번호
var room := {}    # 안쪽 바닥 칸 → 건물 번호
var wells := {}   # 가운데가 뚫린 층의 구멍 칸(바닥을 그리지 않는다)
var void_cells := {}  # 위층의 꼴 밖·벽 없는 층(deck_view) — 지형을 그리지 않는다
var smokes: Array[Vector3] = []  # 불 땐 집 굴뚝 끝(map_air가 연기를 피운다)
var steps := {}   # 복층으로 오르는 디딤 칸(집 바닥 + 1단계) → 오르는 쪽
var houses := {}  # 도면 집 id → 1층 건물 번호
var view := {}    # 지금 보는 위층 {house, storey}(battle_scene) — 비면 바깥·1층
var forced := ""  # "open"·"closed" — 캡처용(--roofs)
var _grp := "base"
var warp: Shape.Bend = null  # 켜져 있으면 곧은 벽 좌표를 이 둘레로 휜다(building_shape)
var _wall_vis := {}  # 칸 → 고르기 광선용 벽 높이(view3d.cell_top)


var _tint := {}  # 짓는 집의 옷 색(building_wear.gd)


## 걷힌 벽의 단면 색: 마루보다 어둡게. 어둑한 맵에서는 그늘이 한 번 더 곱해져 새까만 판이 되므로 두 단 올린다(2027-01-02 B1)
func cut_col() -> Color:
	return Color(0.34, 0.31, 0.29) if str(mv.map.get("light", "bright")) == "bright" else Color(0.56, 0.52, 0.49)


func _init(host) -> void:
	mv = host
	grid = mv.grid
	for k: Dictionary in mv.art().get("decks", []):
		for y in int(k["rect"][3]):
			for x in int(k["rect"][2]):
				void_cells[Vector2i(int(k["rect"][0]) + x, int(k["rect"][1]) + y)] = true
	for d: Dictionary in mv.art().get("buildings", []):
		var r: Array = d["rect"]
		var b := {"data": d, "rect": Rect2i(int(r[0]), int(r[1]), int(r[2]) - int(r[0]) + 1, int(r[3]) - int(r[1]) + 1),
			"style": Style.get_style(String(d.get("style", "cottage"))), "wear": Wear.pick(mv.art(), d), "style_ref": Style, "fade": 1.0, "hold": 0.0, "open": false, "nodes": {}, "mats": []}
		var i := list.size()
		b["style"] = Wear.dressed(b["style"], b["wear"])
		b["tint"] = Wear.tints(b["style"], b["wear"])
		list.append(b)
		var rc: Rect2i = b["rect"]
		b["eave_y"] = V.wall_base(grid, Vector2i(rc.position.x, rc.end.y - 1)) + float(b["style"]["h"]) if d.has("roof") else INF
		b["wall_h"] = float(b["style"]["h"])
		if d.has("house"):  # 도면 집(house_plans.gd): 층 높이는 데이터에서
			var o: Array = d.get("outer", [])
			b["wall_h"] = float(o[0][1]) if not o.is_empty() else float(d["wall_h"])
			b["eave_y"] = float(o[-1][0]) + float(o[-1][1]) if not o.is_empty() else INF
			if int(d["storey"]) == 0:
				houses[String(d["house"])] = i
		var rock := {}
		for q: Array in d.get("rock", []):  # 파지 않은 바위(house_plans.gd)
			rock[Vector2i(q[0], q[1])] = true
		for y in range(rc.position.y, rc.end.y):
			for x in range(rc.position.x, rc.end.x):
				var c := Vector2i(x, y)
				if not grid.in_bounds(c):
					continue
				if grid.has_flag(c, "wall"):
					owner[c] = i
					_wall_vis[c] = _wall_y(b, c)
				elif not rock.has(c):
					room[c] = i
		if d.has("shape"):
			Shape.prepare(self, b)
			var pit := {}  # 뚫린 칸(O): 막지만 너머가 보인다
			for y in range(rc.position.y, rc.end.y):
				for x in range(rc.position.x, rc.end.x):
					var c := Vector2i(x, y)
					if room.get(c, -1) == i and not Shape.inside(b, c):
						room.erase(c)  # 꼴 밖
						if int(d.get("storey", 0)) != 0:
							void_cells[c] = true
			if d.has("well"):
				var w: Dictionary = d["well"]
				for y in range(rc.position.y, rc.end.y):
					for x in range(rc.position.x, rc.end.x):
						if room.get(Vector2i(x, y), -1) == i and (bool(w.get("span", false)) or grid.has_flag(Vector2i(x, y), "impassable")) and (Vector2(x, y) + Vector2(0.5, 0.5)).distance_to(Vector2(rc.position) + Vector2(float(w["at"][0]), float(w["at"][1]))) < float(w["r"]) + 0.6:
							pit[Vector2i(x, y)] = true
							wells[Vector2i(x, y)] = true
			b["pit"] = pit
			Shape.sort_rim(self, b, i)
		var hi := 0.0
		for c: Vector2i in owner:
			if owner[c] == i:
				hi = maxf(hi, float(_wall_vis[c]))
		b["y_top"] = hi
	if not list.is_empty():
		grid.set_meta("wall_vis", _wall_vis)
	_find_steps()


func shaped(c: Vector2i) -> Dictionary:
	var i: int = owner.get(c, -1)
	return list[i] if i >= 0 and (list[i] as Dictionary).has("outline") else {}


func owns(c: Vector2i) -> bool:
	return owner.has(c)


## 그림 벽 높이(드리운 그림자·문 맞춤·이웃 음영이 같은 값을 본다)
func wall_top(c: Vector2i) -> float:
	var b := list[owner[c]]
	if (b["data"].get("outer", []) as Array).size() > 1 and _rim(b, c):
		return float(b["eave_y"])  # 여러 층 집: 바깥에서는 처마까지(드리운 그림자)
	return _top_of(b, _base(c)) if _rim(b, c) else _wall_y(b, c)


## 벽 칸이 집 테두리(바깥벽)인가 — 아니면 칸막이
func _rim(b: Dictionary, c: Vector2i) -> bool:
	if b.has("rim"):
		return (b["rim"] as Dictionary).has(c)
	var rc: Rect2i = b["rect"]
	return c.x == rc.position.x or c.y == rc.position.y or c.x == rc.end.x - 1 or c.y == rc.end.y - 1


## 안쪽 벽이 서는 높이(앞벽과 같다)
func in_h(b: Dictionary) -> float:
	return float(b["wall_h"])


## 벽 칸의 그림 윗높이(지붕을 걷었을 때 — 누가 있는 방을 가리는 칸은 낮게)
func _wall_y(b: Dictionary, c: Vector2i) -> float:
	var y0 := _base(c)
	var y := _top_of(b, y0)
	if not _indoor(b) or is_front(b, c):
		return y
	return y0 + CUT_H if (b.get("low", {}) as Dictionary).has(c) else minf(y, y0 + in_h(b))


## 방 안 소품의 배율: 벽보다 높은 가구(벽난로 굴뚝·높은 책장)는 벽 밑으로 줄인다
func fit_scale(id: String, vname: String, c: Vector2i) -> float:
	if not room.has(c) or not _indoor(list[room[c]]) or String(mv.kit.info(id).get("layer", "")) != "stand":
		return 1.0
	var o: Vector2 = mv.kit.origin(id, mv.kit._variant_name(id, vname))
	var h := (in_h(list[room[c]]) - 0.15) * V.STEP_PX
	return clampf(h / o.y, 0.5, 1.0) if o.y > h else 1.0


## 실내 그림을 쓰는 건물(지붕이 있거나 도면 집의 위층·지하)
func _indoor(b: Dictionary) -> bool:
	return b["data"].has("roof") or b["data"].has("house")


## 바닥 높이 y0에 선 벽의 윗높이. 지붕 있는 집은 처마 높이까지만 — 바닥이 한 단 높은 방의 벽이 지붕을 뚫고 나왔다(2026-12-22)
func _top_of(b: Dictionary, y0: float) -> float:
	return minf(y0 + float(b["wall_h"]), maxf(float(b["eave_y"]), y0 + 0.6))


## 안쪽 바닥 재질("" = 맵 바닥 그대로)
func floor_key(c: Vector2i) -> String:
	if house_room(c) and not steps.has(c) and grid.height(c) >= int(list[room[c]]["data"]["base"]) + 2:
		return "floorboard"  # 복층 마루는 늘 널(돌바닥 예배당에서도 높은 곳이 갈린다)
	return String(list[room[c]]["data"].get("floor", list[room[c]]["style"].get("floor", ""))) if room.has(c) else ""


## 빛 판이 읽는 지붕 값: 벽 높이/32(0.5 미만), 방 안 바닥 칸이면 0.5를 더한다(pixel_light.gdshader)
## p = 둥글거나 비스듬한 집 벽 칸 안의 한 점(벽 안면 안쪽이면 방으로 친다)
func roof_code(c: Vector2i, p := Vector2.INF) -> float:
	var y := minf(roof_y(c) / 32.0, 0.49)
	var indoor := room.has(c) or p != Vector2.INF and Geometry2D.is_point_in_polygon(p, shaped(c)["inline"])
	return y + 0.5 if y > 0.001 and indoor else y


## 지붕 덮인 집 칸의 벽 윗높이(빛 판이 이보다 높은 면을 지붕으로 본다), 아니면 0
func roof_y(c: Vector2i) -> float:
	var i: int = owner.get(c, room.get(c, -1))
	if i < 0 or not list[i]["data"].has("roof"):
		return 0.0
	return float(list[i]["y_top"])


func roofed(c: Vector2i) -> bool:
	return room.has(c) and _indoor(list[room[c]])


## 도면 집의 방 칸(복층 앞면·디딤은 building_floors가 그린다)
func house_room(c: Vector2i) -> bool:
	return room.has(c) and list[room[c]]["data"].has("house")


## 고른 칸이 계단 그림이 기댄 북쪽 벽이면 그 계단 칸, 아니면 그대로
func stair_at(c: Vector2i) -> Vector2i:
	var s := c + Vector2i.DOWN
	if owner.has(c) and house_room(s) and grid.object_at(s).has("stair") and [s.x, s.y, "U"] in list[room[s]]["data"].get("stairs", []):
		return s
	return c


## 디딤 칸에 선 높이(오르는 쪽으로 기운 비탈)
func step_y(p: Vector2, c: Vector2i) -> float:
	var d: Vector2i = steps[c]
	var t := (p - Vector2(c) - Vector2(0.5, 0.5)).dot(Vector2(d)) + 0.5
	return lerpf(float(grid.height(c - d)), float(grid.height(c + d)), clampf(t, 0.0, 1.0))


func _st(key: String) -> SurfaceTool:
	return super._st(_grp + "|" + key)


## 앞벽(남쪽 바깥벽) 칸인가
func is_front(b: Dictionary, c: Vector2i) -> bool:
	return (b["south"] as Dictionary).has(c) if b.has("south") else c.y == (b["rect"] as Rect2i).end.y - 1


func _tri(key: String, a: Vector3, b: Vector3, c: Vector3, hint: Vector3, ca: Color, cb: Color, cc: Color, ua := Vector2.ZERO, ub := Vector2.ZERO, uc := Vector2.ZERO) -> void:
	if _tint.has(key):
		ca = _tinted(key, ca)
		cb = _tinted(key, cb)
		cc = _tinted(key, cc)
	if warp != null:
		hint = warp.dir((a.x + b.x + c.x) / 3.0, hint)
		ca = _dim(ca, warp.shade(a.x))
		cb = _dim(cb, warp.shade(b.x))
		cc = _dim(cc, warp.shade(c.x))
		a = warp.put(a)
		b = warp.put(b)
		c = warp.put(c)
	super._tri(key, a, b, c, hint, ca, cb, cc, ua, ub, uc)


## 지역 옷의 색(building_wear.tints): 재질 키 → 색
func _tinted(key: String, c: Color) -> Color:
	var t: Color = _tint[key]
	return Color(c.r * t.r, c.g * t.g, c.b * t.b, c.a)


static func _dim(c: Color, k: float) -> Color:
	return Color(c.r * k, c.g * k, c.b * k, c.a)


## 휜 벽에서는 긴 면을 잘라 굽는다(a-b, d-c가 벽을 따라간 변)
func _quad(key: String, a: Vector3, b: Vector3, c: Vector3, d: Vector3, hint: Vector3, col: Array) -> void:
	var n := 1 if warp == null or warp.pts.size() < 3 else ceili(maxf(absf(b.x - a.x), absf(c.x - d.x)) / Shape.SPLIT)
	if n <= 1:
		super._quad(key, a, b, c, d, hint, col)
		return
	for i in n:
		var t := float(i) / n
		var e := float(i + 1) / n
		super._quad(key, a.lerp(b, t), a.lerp(b, e), d.lerp(c, e), d.lerp(c, t), hint, [(col[0] as Color).lerp(col[1], t), (col[0] as Color).lerp(col[1], e), (col[3] as Color).lerp(col[2], e), (col[3] as Color).lerp(col[2], t)])


# ── 쌓기 ───────────────────────────────────────────
func build(parent: Node3D) -> void:
	for i in list.size():
		_build_one(i, parent)


## 벽이 걷힌 칸(숨은 문을 찾았다 — secrets.gd): 그 집을 다시 쌓는다. 걷힌 정도(fades)는 그대로 잇는다
func walls_opened(cells: Dictionary) -> void:
	var hit := {}
	for c: Vector2i in cells:
		if owner.has(c) and not grid.has_flag(c, "wall"):
			hit[owner[c]] = true
			room[c] = owner[c]
			owner.erase(c)
			_wall_vis.erase(c)
	for i: int in hit:
		var b := list[i]
		var old: Node = (b["nodes"]["base"] as Node).get_parent()
		var parent := old.get_parent()
		old.free()
		b["nodes"] = {}
		b["mats"] = []
		b.erase("by")
		for k: String in ["low", "zones", "ghosts", "front_down", "busy", "order_sig"]:  # 방이 이어졌다 — 가리는 벽을 다시 고른다
			b.erase(k)
		_build_one(i, parent)
		for c: Vector2i in owner:
			if owner[c] == i and not is_front(b, c):
				_wall_vis[c] = _wall_y(b, c)
		(b["nodes"]["inner"] as Node3D).visible = _inner_seen(b)
		(b["nodes"]["cut"] as Node3D).visible = bool(b["open"]) and bool(b.get("front_low", true))
		for g: String in b.get("fades", {}):
			(b["nodes"][g] as Node3D).visible = float(b["fades"][g]) > 0.0
			for m: ShaderMaterial in b.get("by", {}).get(g, []):
				m.set_shader_parameter("fade", b["fades"][g])


## 복층으로 오르는 디딤 칸 찾기: 한쪽 이웃이 1단계 높고 반대쪽이 1단계 낮은 방 칸
func _find_steps() -> void:
	for c: Vector2i in room:
		if not house_room(c):
			continue
		var h: int = grid.height(c)
		for d: Vector2i in [Vector2i.UP, Vector2i.LEFT, Vector2i.RIGHT, Vector2i.DOWN]:
			if room.get(c + d, -1) == room[c] and room.get(c - d, -1) == room[c] and grid.height(c + d) == h + 1 and grid.height(c - d) == h - 1:
				steps[c] = d
				break


func _build_one(i: int, parent: Node3D) -> void:
	var b := list[i]
	var rc: Rect2i = b["rect"]
	b["front_y"] = rc.end.y - 1
	_tint = b["tint"]
	_grp = "base"
	var inside := _indoor(b)
	var shaped := b.has("outline")
	if shaped:
		Shape.build(self, b, i)
	for y in range(rc.position.y, rc.end.y):
		if shaped:
			for x in range(rc.position.x, rc.end.x):
				if owner.get(Vector2i(x, y), -1) == i and not b["rim"].has(Vector2i(x, y)):
					_foot(Vector2i(x, y))
			continue
		var front := y == rc.end.y - 1
		if front or not inside:
			_row(i, b, y)
		for x in range(rc.position.x, rc.end.x):
			var c := Vector2i(x, y)
			if owner.get(c, -1) == i:
				_foot(c)
				if front or not inside:
					_cap(i, b, c)
	if inside:
		Walls.find_rooms(self, b, i)
		Walls.build(self, b, i)
	if b["data"].has("house"):
		Floors.lofts(self, b, i)
		Floors.stairs(self, b)
		if shaped:
			pass  # 위층 바깥벽은 Shape.build가 했다
		elif int(b["data"]["storey"]) == 0:
			Floors.facade(self, b)
		elif int(b["data"]["storey"]) > 0:
			Floors.slab(self, b)
		Floors.hidden_rooms(self, b)
	if b["data"].has("roof") and not shaped:
		_grp = "roof"
		Roofs.new(self, b).build()
	_grp = "base"
	var meshes := commit_all()
	var sun: MeshInstance3D = WindowLight.build(self, b, panes) if int(b["data"].get("storey", 0)) >= 0 else null
	panes.clear()
	var root := Node3D.new()
	root.name = "building_%d" % i
	parent.add_child(root)
	for g: String in GROUPS:
		var n := Node3D.new()
		n.name = g
		root.add_child(n)
		b["nodes"][g] = n
	for k: String in meshes:
		var g := k.get_slice("|", 0)
		var key := k.get_slice("|", 1)
		var mi := MeshInstance3D.new()
		mi.mesh = meshes[k]
		mi.name = key
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		if key == "shade":
			mi.material_override = mv._mats["shade_veil"]
			(b["nodes"][g] as Node3D).add_child(mi)
			continue
		var mat: ShaderMaterial = mv._mats["rt_" + key]
		if g == "front" or g == "roof" or g.begins_with("up"):
			mat = mat.duplicate()
			if g != "front":
				mat.set_shader_parameter("dark_on", false)  # 지붕은 바깥 빛
			mv._mats["rt_b%d_%s_%s" % [i, "roof" if g != "front" else g, key + "_" + g]] = mat  # 어둠 텍스처(map_light._dark_mats)가 이름으로 찾는다
			b["mats"].append(mat)
			if not b.has("by"):
				b["by"] = {}
			if not b["by"].has(g):
				b["by"][g] = []
			b["by"][g].append(mat)
		mi.material_override = mat
		(b["nodes"][g] as Node3D).add_child(mi)
	if sun != null:
		var hold := Node3D.new()  # 벽을 다시 쌓을 때(building_walls._rebuild) 지워지지 않게 한 겹 안에
		hold.add_child(sun)
		(b["nodes"]["inner"] as Node3D).add_child(hold)
	(b["nodes"]["cut"] as Node3D).visible = false
	(b["nodes"]["inner"] as Node3D).visible = _inner_seen(b)


## 안쪽 벽을 그리나: 지붕이 다 닫혔으면 안 보인다(구멍 난 지붕은 빼고)
func _inner_seen(b: Dictionary) -> bool:
	return not b["data"].has("roof") or bool(b["open"]) or (b["data"]["roof"] as Dictionary).has("holes") or not b.has("up") and float(b.get("fades", {}).get("roof", 1.0)) < 1.0


func _base(c: Vector2i) -> float:
	var i: int = owner.get(c, room.get(c, -1))
	if i >= 0 and list[i]["data"].has("house"):
		return float(list[i]["data"]["base"])  # 도면 집: 층 바닥(복층 옆 벽도 아래에서)
	return V.wall_base(grid, c)


## 벽 밑 바닥: 벽이 얇아져 드러나는 땅을 이웃 바닥 재질로(네 귀퉁이마다)
func _foot(c: Vector2i) -> void:
	var air := int(list[owner[c]]["data"].get("storey", 0)) != 0
	var up := {}  # 북쪽 반 칸 땅 높이(왼·오른) — 남쪽 반 칸이 낮으면 옆면을 막는다
	for q in 4:
		var d := Vector2i(-1 if q % 2 == 0 else 1, -1 if q < 2 else 1)
		var k := ""
		var yard := false  # 바깥 땅에 닿은 조각
		var h := _base(c)
		for n: Vector2i in [c + Vector2i(0, d.y), c + Vector2i(d.x, 0), c + d]:
			if grid.in_bounds(n) and not grid.has_flag(n, "wall"):
				k = mv.ruin_t.top_key(n)
				yard = not room.has(n)
				if yard and air:
					k = ""
					continue  # 위층 구역 밖은 허공
				h = float(list[room[n]]["data"]["base"]) if steps.has(n) else mv.ruin_t.floor_h(n)
				break
		if k == "" and not air:
			k = "cobble"  # 바깥 담·바위와 맞붙은 집: 벽이 얇아져 드러난 틈
			var side := c + Vector2i(d.x, 0)
			if not owner.has(side) and grid.in_bounds(side) and not is_front(list[owner[c]], c):  # 두 벽 사이가 검은 틈으로 갈라지지 않게 윗면을 잇는다(2026-12-29)
				k = "block_top"
				h = maxf(h, minf(_top_of(list[owner[c]], h), mv.ruin_t.top_h(side)) - 0.012)
		if k == "":
			continue
		var x0 := c.x + (0.0 if d.x < 0 else 0.5)
		var z0 := c.y + (0.0 if d.y < 0 else 0.5)
		var w := Color(0.8, 0.8, 0.8)
		_quad1(k, Vector3(x0, h, z0), Vector3(x0 + 0.5, h, z0), Vector3(x0 + 0.5, h, z0 + 0.5), Vector3(x0, h, z0 + 0.5), Vector3.UP, w)
		if d.y < 0:
			if yard:
				up[d.x] = h
		elif float(up.get(d.x, h)) > h + 0.01:
			wall(k, x0, x0 + 0.5, h, up[d.x], z0, Color(0.6, 0.6, 0.62))


func _own(i: int, c: Vector2i) -> bool:
	return owner.get(c, -1) == i


## 벽 윗면(지붕을 걷으면 보이는 자른 면): 가운데 + 이웃 쪽 팔
func _cap(i: int, b: Dictionary, c: Vector2i) -> void:
	var st: Dictionary = b["style"]
	var y := _top_of(b, _base(c))
	var front: bool = c.y == int(b["front_y"])
	var rects: Array[Rect2] = [Rect2(c.x + 0.5 - HT, c.y + 0.5 - HT, HT * 2.0, HT * 2.0)]
	if _own(i, c + Vector2i.LEFT): rects.append(Rect2(c.x, c.y + 0.5 - HT, 0.5 - HT, HT * 2.0))
	if _own(i, c + Vector2i.RIGHT): rects.append(Rect2(c.x + 0.5 + HT, c.y + 0.5 - HT, 0.5 - HT, HT * 2.0))
	if _own(i, c + Vector2i.UP): rects.append(Rect2(c.x + 0.5 - HT, c.y, HT * 2.0, 0.5 - HT))
	if _own(i, c + Vector2i.DOWN): rects.append(Rect2(c.x + 0.5 - HT, c.y + 0.5 + HT, HT * 2.0, 0.5 - HT))
	var arm := [_own(i, c + Vector2i.LEFT), _own(i, c + Vector2i.RIGHT), _own(i, c + Vector2i.UP), _own(i, c + Vector2i.DOWN)]
	for r: Rect2 in rects:
		# 갓돌 테가 도는 변: 가운데는 팔이 없는 쪽, 팔은 긴 두 변
		var open := arm.map(func(v: bool) -> bool: return not v) if r == rects[0] else ([true, true, false, false] if r.size.x > r.size.y * 0.99 and r.position.x > c.x + 0.01 and r.end.x < c.x + 0.99 else [false, false, true, true])
		for g: Array in ([["front", y], ["cut", _base(c) + CUT_H]] if front else [["base", y]]):
			_grp = g[0]
			_top(String(st["cap"]), r, g[1], CAP_K if g[0] != "cut" else cut_col())
			if g[0] != "cut":
				_coping(String(st["cap"]), r, g[1], open, 0.07)
		_grp = "base"


func _top(key: String, r: Rect2, y: float, col: Color) -> void:
	_quad1(key, Vector3(r.position.x, y, r.position.y), Vector3(r.end.x, y, r.position.y), Vector3(r.end.x, y, r.end.y), Vector3(r.position.x, y, r.end.y), Vector3.UP, col)


## 가로 한 줄의 남쪽 벽면: 이어진 토막마다 한 번에 꾸민다. 끊긴 틈(1~5칸)은 문 — 문틀 인방을 건넨다.
func _row(i: int, b: Dictionary, y: int) -> void:
	var rc: Rect2i = b["rect"]
	var x := rc.position.x
	var last := -99  # 앞 토막 끝 칸(다음 칸 x)
	while x < rc.end.x:
		var c := Vector2i(x, y)
		if not _own(i, c) or _own(i, c + Vector2i.DOWN) and not (_own(i, c + Vector2i.LEFT) or _own(i, c + Vector2i.RIGHT)):
			x += 1
			continue
		var e := x
		while e + 1 < rc.end.x and _own(i, Vector2i(e + 1, y)) and is_equal_approx(_base(Vector2i(e + 1, y)), _base(c)):
			e += 1
		var x0 := x + (0.0 if _own(i, c + Vector2i.LEFT) else 0.5 - HT)
		var x1 := e + (1.0 if _own(i, Vector2i(e + 1, y)) else 0.5 + HT)
		var outer := y == rc.end.y - 1
		# 남쪽으로 이어진 세로 벽 자리는 면이 없다 — 그 사이 토막만
		var a := x0
		for xx in range(x, e + 2):
			var stem := xx <= e and _own(i, Vector2i(xx, y + 1))
			if stem or xx == e + 1:
				var z_end := x1 if xx == e + 1 else xx + 0.5 - HT
				if z_end - a > 0.05:
					_face(b, a, z_end, y + 0.5 + HT, _base(c), outer, y)
				a = xx + 0.5 + HT
		if last > 0 and x - last >= 1 and x - last <= 5 and (outer or not _indoor(b)):
			_lintel(b, last - 0.5 + HT, x + 0.5 - HT, y + 0.5 + HT, _base(c), outer)
		last = e + 1
		x = e + 1


func _face(b: Dictionary, x0: float, x1: float, z: float, y0: float, outer: bool, row: int) -> void:
	var st: Dictionary = b["style"]
	var y1 := _top_of(b, y0)
	if outer:
		_grp = "front"
		face_y0 = y0
		Style.outer_wall(self, b, x0, x1, y0, y1, z)
		if bool(st.get("porch", false)):
			Dress.logs(self, x0, x1, y0, z, row)
		_grp = "cut"
		wall(String(st["wall"]), x0, x1, y0, y0 + CUT_H, z)
		if st.has("plinth") and int(b["data"].get("storey", 0)) <= 0:
			panel(String(st["plinth"]), x0, x1, y0, y0 + minf(CUT_H, 0.32), z, 0.06)
		_grp = "base"
	else:
		Inner.wall(self, b, x0, x1, y0, y1, z, row)


func _lintel(b: Dictionary, x0: float, x1: float, z: float, y0: float, outer: bool) -> void:
	var st: Dictionary = b["style"]
	var y1 := _top_of(b, y0)
	_grp = "front" if outer else "base"
	var yo := minf(y1 - 0.5, y0 + DOOR_H)  # 문 구멍 윗높이
	wall(String(st["wall" if outer else "inner"]), x0, x1, yo + 0.08, y1, z, Color(0.92, 0.92, 0.92))
	if outer:
		Style.Relief.band(self, String(st["trim"]), String(st["wall"]), x0 - 0.16, x1 + 0.16, yo, yo + 0.2, z, 0.17)
	else:
		panel(String(st["trim"]), x0 - 0.12, x1 + 0.12, yo, yo + 0.18, z, 0.07)
	_top(String(st["cap"]), Rect2(x0, z - HT * 2.0, x1 - x0, HT * 2.0), y1, CAP_K)
	if outer:
		_doorway(st, x0, x1, y0, yo, z)
	if outer and x1 - x0 < 1.6 and y1 - y0 > 2.4 and bool(st.get("porch", false)):
		# 문 위 작은 차양
		var ya := yo + 0.14
		_quad1(String(st["trim"]), Vector3(x0 - 0.25, ya + 0.22, z), Vector3(x1 + 0.25, ya + 0.22, z), Vector3(x1 + 0.3, ya - 0.08, z + 0.5), Vector3(x0 - 0.3, ya - 0.08, z + 0.5), Vector3(0, 1, 0.5), Color.WHITE)
		wall(String(st["trim"]), x0 - 0.3, x1 + 0.3, ya - 0.17, ya - 0.08, z + 0.5, Color(0.7, 0.7, 0.7))
	_grp = "base"


## 지붕 덮인 집의 문 자리: 어두운 안쪽 + 문설주 + 활짝 연 문짝(넓은 틈이면 양쪽). front 묶음이라 다가가면 같이 걷힌다.
func _doorway(st: Dictionary, x0: float, x1: float, y0: float, y1: float, z: float) -> void:
	_quad(String(st["inner"]), Vector3(x0, y0, z - 0.1), Vector3(x1, y0, z - 0.1), Vector3(x1, y1, z - 0.1), Vector3(x0, y1, z - 0.1), Vector3(0, 0, 1), [DOOR_LO, DOOR_LO, DOOR_HI, DOOR_HI])
	var trim := String(st["trim"])
	var w := x1 - x0
	if Dress.on() and w <= 1.6:  # 반쯤 연 두 짝 문: 새까만 구멍 대신 문짝 사이로 어둠이 보인다
		var lf := w * 0.31
		for s: Array in [[x0 + 0.06, x0 + lf], [x1 - lf, x1 - 0.06]]:
			wall("planks", s[0], s[1], y0, y1, z - 0.03, Color(0.8, 0.76, 0.72), 0.7)
			for yy: float in [y0 + 0.4, y1 - 0.5]:
				panel("iron", s[0], s[1], yy, yy + 0.09, z - 0.03, 0.02, Color.WHITE, false)
	if w > 1.6:  # 넓은 틈: 벽널로 좁혀 문 하나 폭(1.2칸)만 어둡게 — 칸은 그대로 지나간다
		var leaf := (w - 1.2) * 0.5
		for s: Array in [[x0, x0 + leaf], [x1 - leaf, x1]]:
			wall("planks", s[0], s[1], y0, y1, z - 0.02, Color(0.82, 0.8, 0.78))
			for yy: float in [y0 + 0.3, y1 - 0.35]:
				panel("iron", s[0] + 0.05, s[1] - 0.05, yy, yy + 0.07, z - 0.02, 0.02, Color.WHITE, false)
	for px: float in [x0, x1 - 0.12]:
		Style.Relief.post(self, trim, String(st["inner"]), px + 0.06, 0.06, y0, y1, z, 0.13, Color(1.05, 1.05, 1.03), x1 - 0.12)


# ── 조각(양식·지붕이 같이 씀) ──────────────────────
## 남쪽을 보는 면(아래로 조금 어둡게)
func wall(key: String, x0: float, x1: float, y0: float, y1: float, z: float, col := Color.WHITE, foot := 0.78) -> void:
	var lo := Color(col.r * foot, col.g * foot, col.b * foot)
	_quad(key, Vector3(x0, y0, z), Vector3(x1, y0, z), Vector3(x1, y1, z), Vector3(x0, y1, z), Vector3(0, 0, 1), [lo, lo, col, col])


## 벽에서 out만큼 튀어나온 판(앞면 + 윗면 + 아래 드리운 그늘 띠)
func panel(key: String, x0: float, x1: float, y0: float, y1: float, z: float, out: float, col := Color.WHITE, shadow := true) -> void:
	_quad1(key, Vector3(x0, y0, z + out), Vector3(x1, y0, z + out), Vector3(x1, y1, z + out), Vector3(x0, y1, z + out), Vector3(0, 0, 1), col)
	_quad1(key, Vector3(x0, y1, z), Vector3(x1, y1, z), Vector3(x1, y1, z + out), Vector3(x0, y1, z + out), Vector3.UP, col)
	if shadow:
		var s := Color(0.42, 0.42, 0.45)
		_quad1(key, Vector3(x0, y0 - 0.07, z + 0.004), Vector3(x1, y0 - 0.07, z + 0.004), Vector3(x1, y0, z + 0.004), Vector3(x0, y0, z + 0.004), Vector3(0, 0, 1), s)


## 비스듬한 가새: (xa, ya) → (xb, yb), 세로 두께 t
func brace(key: String, xa: float, ya: float, xb: float, yb: float, t: float, z: float, col := Color.WHITE) -> void:
	_quad1(key, Vector3(xa, ya, z), Vector3(xb, yb, z), Vector3(xb, yb + t, z), Vector3(xa, ya + t, z), Vector3(0, 0, 1), col)


## 그림 UV를 도트 단위로 준 네모(지붕 — ruin_terrain uv_mode 1, 재질 256도트)
func quad_uv(key: String, p: Array, uv: Array, hint: Vector3, col: Array) -> void:
	var u := []
	for t: Vector2 in uv:
		u.append(t / 256.0)
	_tri(key, p[0], p[1], p[2], hint, col[0], col[1], col[2], u[0], u[1], u[2])
	_tri(key, p[0], p[2], p[3], hint, col[0], col[2], col[3], u[0], u[2], u[3])


static func h01(a: int, b: int, c: int) -> float:
	return float(hash(Vector3i(a, b, c)) % 100003) / 100003.0


## 광선이 어느 건물 바닥에 닿나 → 그 칸(없으면 -1,-1). 맵 전체 칸을 훑는 V.pick은 큰 맵에서 한 번에 50ms라 쓰지 않는다
func hover_cell(origin: Vector3, dir: Vector3) -> Vector2i:
	if absf(dir.y) < 0.001:
		return Vector2i(-1, -1)
	for b in list:
		if not b["data"].has("roof"):
			continue
		var rc: Rect2i = b["rect"]
		var p := origin + dir * ((_base(rc.get_center()) - origin.y) / dir.y)
		var c := Vector2i(floori(p.x), floori(p.z))
		if rc.has_point(c):
			return c
	return Vector2i(-1, -1)


# ── 지붕 걷기 ───────────────────────────────────────
## cells = 지붕을 걷게 하는 사람들 칸, hover = 마우스 칸(없으면 (-1, -1))
func update(delta: float, cells: Array, hover: Vector2i) -> void:
	for b in list:
		if not b["data"].has("roof"):
			_set_open(b, true, 0.0)
			if _indoor(b):
				Walls.update(self, b, list.find(b), delta, cells, hover)
				PropOrder.sync(self, b, list.find(b))
			continue
		var up := int(view.get("storey", 0)) if String(view.get("house", "")) == String(b["data"].get("house", "?")) else 0
		if up > 0:  # 위층에 있다: 아래층 앞벽은 세우고 지붕과 위층 벽만 걷는다(위층 그림이 그 자리에 겹쳐진다)
			b["hold"] = 0.0
			b["up"] = true
			_set_open(b, false, delta, up)
			(b["nodes"]["inner"] as Node3D).visible = false
			continue
		b.erase("up")
		var rc: Rect2i = b["rect"]
		var want := false
		var back := ceili((float(b["eave_y"]) - _base(rc.position)) * 0.8) if (b["data"].get("outer", []) as Array).size() > 1 else 0  # 높은 집 뒤에 가려지는 줄 수
		for c: Vector2i in cells:
			if rc.grow(1).has_point(c) or c.y < rc.position.y and Rect2i(rc.position - Vector2i(0, back), Vector2i(rc.size.x, back)).has_point(c):
				want = true
				break
		b["over_t"] = float(b.get("over_t", 0.0)) + delta if rc.has_point(hover) else 0.0
		if float(b["over_t"]) >= Walls.HOVER_SEC:  # 스치는 마우스로는 지붕을 걷지 않는다
			want = true
		if forced != "":
			want = forced == "open"
		if bool(b["data"].get("closed", false)):
			want = false  # 들어갈 수 없는 집은 걷지 않는다(칼레단 — 뒤의 인물은 윤곽으로 보인다)
		if want:
			b["hold"] = HOLD_SEC
		else:
			b["hold"] = maxf(0.0, float(b["hold"]) - delta)
			want = float(b["hold"]) > 0.0
		if want:
			Walls.update(self, b, list.find(b), delta, cells, hover)
		_set_open(b, want, delta)
		PropOrder.sync(self, b, list.find(b))
		(b["nodes"]["inner"] as Node3D).visible = _inner_seen(b)


## 벽보다 키 큰 안쪽 소품(벽난로 굴뚝 등)은 지붕이 닫혀 있을 때 숨긴다 — 지붕을 뚫고 보인다
func _tall_inside(b: Dictionary) -> Array:
	if not b.has("tall"):
		var out: Array = []
		var rc: Rect2i = b["rect"]
		for c: Vector2i in mv._props_at:
			if not rc.has_point(c) or not b["data"].has("roof"):
				continue
			for n: Node3D in mv._props_at[c]:
				var o: Vector2 = mv.kit.origin(String(n.get_meta("kit_id", "")), String(n.get_meta("kit_variant", "")))
				if String(n.get_meta("kit_layer", "")) == "stand" and o.y / V.STEP_PX > 1.6:
					out.append(n)
		b["tall"] = out
	return b["tall"]


## up > 0: 위층을 보는 중(1층은 닫힌 채, up층부터 위의 벽과 지붕은 걷음)
func _set_open(b: Dictionary, open: bool, delta: float, up := 0) -> void:
	if not b.has("tall") or open != bool(b["open"]):
		for n: Node3D in _tall_inside(b):
			if is_instance_valid(n):
				n.visible = open
	b["open"] = open
	var down := open and bool(b.get("front_low", true))  # 앞벽도 누가 있는 방을 가릴 때만 사라진다
	if down != bool(b.get("front_down", false)):
		b["front_down"] = down
		(b["nodes"]["cut"] as Node3D).visible = down
		var rc: Rect2i = b["rect"]
		var fronts: Array = b["south"].keys() if b.has("south") else range(rc.position.x, rc.end.x).map(func(x: int) -> Vector2i: return Vector2i(x, rc.end.y - 1))
		for c: Vector2i in fronts:  # 고르기 광선도 보이는 높이로
			if owner.has(c):
				_wall_vis[c] = _base(c) + (CUT_H if down else wall_top(c) - _base(c))
	if not b.has("fades"):
		b["fades"] = {}
	for g: String in GROUPS:
		if g in ["base", "inner", "cut"] or not b["nodes"].has(g):
			continue
		var goal := 0.0 if (down if g == "front" else open) else 1.0
		if up > 0 and (g == "roof" or g.begins_with("up") and int(g.substr(2)) >= up):
			goal = 0.0
		var f := float(b["fades"].get(g, 1.0))
		if f == goal:
			continue
		f = goal if delta <= 0.0 or forced != "" or up > 0 else move_toward(f, goal, delta / FADE_SEC)  # 층을 오르면 바로
		b["fades"][g] = f
		(b["nodes"][g] as Node3D).visible = f > 0.0
		for m: ShaderMaterial in b.get("by", {}).get(g, []):
			m.set_shader_parameter("fade", f)
	b["fade"] = float(b["fades"].get("roof", 1.0))
