extends RefCounted
## 던전 에셋 키트 그림을 3D 공간에 놓는 창구(표현 계층). DungeonKit(dungeon_kit.gd)의 그림 표를 그대로 쓴다.
##   var n := Kit3D.make(kit, "brazier", "lit")   # 발 = 노드 위치. 서 있는 물건은 세운 판, 바닥 무늬(decal)는 눕힌 판.
## 서 있는 판은 세로를 View3D.UPRIGHT배 늘려(부모 노드 scale) 화면 크기가 옛 2D 그림과 같다.
## 노드 안 좌표: 그림 1px = 1/px 유닛(가로·화면 세로 모두).

const V := preload("res://scenes/battle/view3d.gd")
const SWAY_SHADER := preload("res://scenes/kit/sway.gdshader")
const GLOW_SHADER := preload("res://scenes/kit/glow_prop.gdshader")
const CAST_SHADER := preload("res://scenes/kit/cast_shadow.gdshader")
## 드리운 그림자(도트 화면, 맵 빛이 밝음·어스름일 때 — map_view가 정한다): 세기(0 = 끔). 해는 북서쪽 → 그림자는 남동쪽으로 길이 CAST_LEN × 그림 키.
static var cast_strength := 0.0
const CAST_LEN := 1.1  # 해질녘 낮은 해(2026-11-30 — 0.7에서 늘림)
const CAST_LEN_TREE := 0.8  # 나무는 수관 그늘이 있어 조금 짧게
const CAST_SKIP := {"tuft": true, "flowers": true, "pebble": true, "leaf": true}
## 바람에 흔들리는 그림(키트 id → 판 위 끝 흔들림 도트, 1도트 = 그림 2px). 나무는 살짝, 풀은 크게.
const SWAY := {"tree_broadleaf": 1.6, "tree_pine": 1.2, "tree_thorn": 1.4, "tree_giant": 1.8, "bush": 1.2,
	"grass_tall": 1.6, "flowers": 1.4, "reed_thorn": 1.6, "cattail": 1.8, "weeds": 1.4,
	"tuft": 1.3, }
## 구운 잎(sway.gdshader leaf 4 — 도트 변환이 잎을 다시 찍고 잎마다 바람 정보를 <시트>_leaf.png에 구웠다, tools/pixelize_kit.py LEAF_C와 같은 목록)
const LEAFY := {"tree_broadleaf": true, "tree_thorn": true, "tree_giant": true, "bush": true, "tree_pine": true}
## 풀(leaf 3 — 원래 그림 모양 그대로 2도트 줄마다 따로 흔들림, 끝이 밝고 밑동이 어둡다)
const BLADE := {"grass_tall": true, "weeds": true, "reed_thorn": true, "cattail": true, "tuft": true, "flowers": true}
## 잎이 없는 변형(죽은·헐벗은 나무 — 굽지 않았다)과 초록이 아닌 풀(마른 풀)
const LEAF_SKIP := ["dead", "bare"]
const LEAF_ANY := ["autumn", "dry"]
## 눈 덮인 풀(+0.25): 흰·푸른 회색 눈 덩이도 잎으로
const LEAF_SNOW := ["snowy"]


## 잎 방식: 0 없음, 3 풀(+0.5 초록 아닌 풀, +0.25 눈), 4 구운 잎(나무·덤불)
static func leaf_mode(id: String, variant: String) -> float:
	if not LEAFY.has(id) and not BLADE.has(id):
		return 0.0
	for k: String in LEAF_SKIP:
		if variant.contains(k):
			return 0.0
	if LEAFY.has(id):
		return 4.0
	var m := 3.0
	for k: String in LEAF_ANY:
		if variant.contains(k):
			m += 0.5
	for k: String in LEAF_SNOW:
		if variant.contains(k):
			m += 0.25
	return m


## 깊이 외곽선을 붙이지 않을 잔장식(깊이를 쓰지 않는 판 — 작은 풀·꽃·돌이 검은 가시처럼 보이지 않게)
const NO_OUTLINE := {"tuft": true, "flowers": true, "pebble": true}
## 빛을 내는 물건(불·초·등·빛 룬·수정): 외곽선을 두르지 않는다 — 빛은 어두운 테 없이 번져 보여야 한다
const GLOWING := {"street_lamp": true, "flame": true, "candle_flame": true, "torch_flame": true, "torch_wall": true,
	"torch_stand": true, "candlestick": true, "candles": true, "lantern": true, "lantern_hanging": true, "brazier": true,
	"firepit": true, "magic_lamp": true, "glow_rune": true, "glow_crack": true, "fireplace": true, "torch_bin": true,
	"crystal": true, "rock_crystal": true, "flame_nozzle": true, "flame_jet": true, "wall_flame": true}
static var _sway_shader_nodepth: Shader
## 바람 켜기(도트 화면이 켜질 때 battle_scene이 정한다)
static var wind := false
static var _sway_mats: Dictionary = {}


## opts: flip(false) · up(벽을 따라 올릴 칸 — 옛 make와 같다) · flat(층과 상관없이 눕힘) · playing(true) · scale(1.0)
##       sway(흔들림 도트 — 없으면 SWAY 표, wind가 꺼져 있으면 흔들지 않음)
static func make(kit: RefCounted, id: String, variant: String = "", opts: Dictionary = {}) -> Node3D:
	var holder := Node3D.new()
	holder.name = id
	var a: Dictionary = kit.info(id)
	if a.is_empty():
		return holder
	var vname: String = kit._variant_name(id, variant)
	var layer := String(a.get("layer", "stand"))
	var flat: bool = bool(opts.get("flat", layer == "decal"))
	holder.set_meta("kit_id", id)
	holder.set_meta("kit_variant", vname)
	holder.set_meta("kit_layer", layer)
	var flip := bool(opts.get("flip", false))
	var ps := 1.0 / float(kit.px)
	var fr: Array = kit._frames(id, vname)
	var sprite: SpriteBase3D
	var w := 0.0
	var h := 0.0
	var o := Vector2.ZERO
	if fr.size() > 1:
		var left := 0.0
		var top := 0.0
		var right := 0.0
		var bottom := 0.0
		for f: Array in fr:
			left = maxf(left, float(f[4]))
			top = maxf(top, float(f[5]))
			right = maxf(right, float(f[2]) - float(f[4]))
			bottom = maxf(bottom, float(f[3]) - float(f[5]))
		var frames := SpriteFrames.new()
		frames.set_animation_speed(&"default", float(kit._variants(id)[vname].get("fps", 8)))
		frames.set_animation_loop(&"default", true)
		for i in fr.size():
			var f: Array = fr[i]
			var t := kit.texture(id, vname, i).duplicate() as AtlasTexture
			t.margin = Rect2(left - float(f[4]), top - float(f[5]), left + right - float(f[2]), top + bottom - float(f[3]))
			frames.add_frame(&"default", t)
		var an := AnimatedSprite3D.new()
		an.sprite_frames = frames
		if bool(opts.get("playing", true)):
			an.play(&"default")
			# 같은 물건이 한꺼번에 일렁이지 않게 시작 프레임을 흩는다
			an.frame = randi() % fr.size()
		sprite = an
		w = left + right
		h = top + bottom
		o = Vector2(left, top)
	elif fr.size() == 1:
		var sp := Sprite3D.new()
		sp.texture = kit.texture(id, vname)
		sprite = sp
		w = float(fr[0][2])
		h = float(fr[0][3])
		o = kit.origin(id, vname)
	else:
		return holder
	setup_sprite(sprite, ps, flat)
	sprite.flip_h = flip
	var no_line := NO_OUTLINE.has(id) or GLOWING.has(id)
	if no_line and not flat:
		sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED  # 반투명 패스 — 깊이를 쓰지 않아 화면 외곽선이 붙지 않는다(잘라 내기는 깊이를 쓴다)
	if GLOWING.has(id) and not flat:
		_add_glow(sprite)
	var sway := float(opts.get("sway", SWAY.get(id, 0.0)))
	if wind and sway > 0.0 and not flat and sprite is Sprite3D:
		_add_sway(sprite as Sprite3D, sway * 2.0 * ps, leaf_mode(id, vname), no_line)
	# 가운데 정렬한 판을 옮겨 원점(발) 픽셀이 노드 위치에 오게 한다
	var cx := (o.x - w * 0.5) if flip else (w * 0.5 - o.x)
	sprite.position = Vector3(cx, o.y - h * 0.5 + float(opts.get("up", 0.0)) * kit.px, 0.0) * ps
	if not flat:
		sprite.position += footprint_shift(h - o.y) * ps
		sprite.set_meta("foot_lift", footprint_shift(h - o.y) * ps)  # 물 반사 짝(map_view._build_refl_doubles)이 되돌린다
		if cast_strength > 0.0 and sprite is Sprite3D and not GLOWING.has(id) and not CAST_SKIP.has(id) and h - o.y < h * 0.6:
			var tree := id.begins_with("tree_")
			holder.add_child(make_cast_shadow(sprite as Sprite3D, o, Vector2(w, h), ps, flip, cast_strength * (0.7 if tree else 1.0), CAST_LEN_TREE if tree else CAST_LEN))
	sprite.name = "Sprite"
	holder.add_child(sprite)
	holder.set_meta("sprite", sprite)
	var k := float(opts.get("scale", 1.0))
	if flat:
		holder.rotation.x = -PI / 2.0
		holder.scale = Vector3(k, k, k)
	else:
		holder.scale = Vector3(k, k * V.UPRIGHT, k)
	return holder


## 3/4 그림은 발(원점) 아래에도 밑면이 그려져 있다. 세운 판이면 그 부분이 바닥 밑에 묻히므로
## 판을 below px만큼 올리고 같은 화면 거리만큼 남쪽(카메라 쪽)으로 옮긴다 — 화면 위치는 그대로(그림 px 단위로 돌려줌).
static func footprint_shift(below: float) -> Vector3:
	if below <= 0.0:
		return Vector3.ZERO
	return Vector3(0.0, below, below / V.SIN_P)


## 판 공통 설정: 그림자 없음(그림에 그려져 있다), 양면, 서 있는 판은 불투명 부분 깊이 쓰기.
static func setup_sprite(s: SpriteBase3D, pixel_size: float, flat: bool = false) -> void:
	s.pixel_size = pixel_size
	s.centered = true
	s.shaded = false
	s.double_sided = true
	s.texture_filter = V.TEX_FILTER
	s.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED if flat else SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
	s.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	if flat:
		s.render_priority = 1


## 흔들림 재질(그림 시트·세기마다 하나씩 나눠 쓴다). 판의 그림은 시트 좌표 UV 그대로 쓴다.
static func _add_sway(sp: Sprite3D, amp: float, leaf: float = 0.0, no_line: bool = false) -> void:
	var tex: Texture2D = sp.texture
	var region := Rect2()
	if tex is AtlasTexture:
		region = (tex as AtlasTexture).region
		tex = (tex as AtlasTexture).atlas
	if tex == null:
		return
	var ldata: Texture2D = leaf_data(tex) if leaf >= 4.0 else null
	if leaf >= 4.0 and ldata == null:
		leaf = 0.0  # 구운 잎 정보가 없는 그림(원본 키트 --pixel_art=0)은 판만 흔든다
	# 잎(leaf > 0)은 조각 안 좌표가 필요해 조각마다 재질을 나눈다
	var key := "%d:%.4f:%.1f:%s:%s:%s" % [tex.get_rid().get_id(), amp, leaf, no_line, str(region) if leaf > 0.0 else "", sp.flip_h and leaf > 0.0]
	if not _sway_mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = SWAY_SHADER
		if no_line:
			if _sway_shader_nodepth == null:
				_sway_shader_nodepth = Shader.new()
				_sway_shader_nodepth.code = SWAY_SHADER.code.replace("depth_prepass_alpha", "depth_draw_never")
			m.shader = _sway_shader_nodepth
		m.set_shader_parameter("texture_albedo", tex)
		m.set_shader_parameter("amp", amp)
		m.set_shader_parameter("leaf", leaf)
		if leaf > 0.0:
			m.set_shader_parameter("sheet_px", tex.get_size())
			m.set_shader_parameter("frame_rect", Vector4(region.position.x, region.position.y, region.size.x, region.size.y))
			m.set_shader_parameter("flip_x", sp.flip_h)  # 뒤집힌 판: 바람 방향을 화면 기준으로 되돌린다
			if ldata != null:
				m.set_shader_parameter("leaf_data", ldata)
		_sway_mats[key] = m
	sp.material_override = _sway_mats[key]


## 드리운 그림자 판: src 그림(같은 조각)을 바닥에 눕혀 발(그림 px foot)을 축으로 남동쪽으로 늘인다. 부모 = 발이 원점인 노드.
## 나무는 수관 그늘(map_view._build_canopy)이 발밑을 맡아 짧고 옅게(strength·length).
## 시트 그림의 구운 잎 바람 정보(같은 폴더 <시트>_leaf.png — tools/pixelize_kit.py), 없으면 null
static var _leaf_data := {}
static func leaf_data(sheet: Texture2D) -> Texture2D:
	var path := sheet.resource_path
	if path == "":
		return null
	if not _leaf_data.has(path):
		var lp := path.get_basename() + "_leaf.png"
		_leaf_data[path] = load(lp) as Texture2D if ResourceLoader.exists(lp) else null
	return _leaf_data[path]


static func make_cast_shadow(src: Sprite3D, foot: Vector2, size: Vector2, ps: float, flip: bool, strength := -1.0, length := CAST_LEN) -> Sprite3D:
	var sh := Sprite3D.new()
	sh.name = "CastShadow"
	sh.texture = src.texture
	sh.pixel_size = ps
	sh.centered = true
	sh.shaded = false
	sh.double_sided = true
	sh.flip_h = flip
	sh.texture_filter = V.TEX_FILTER
	sh.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	sh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	var tex: Texture2D = src.texture
	if tex is AtlasTexture:
		tex = (tex as AtlasTexture).atlas
	var st := cast_strength if strength < 0.0 else strength
	var key := "cast:%d:%.2f" % [tex.get_rid().get_id(), st]
	if not _sway_mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = CAST_SHADER
		m.set_shader_parameter("texture_albedo", tex)
		m.set_shader_parameter("strength", st)
		m.render_priority = 2  # 바닥(반투명 패스)·바닥 무늬(1) 위에
		_sway_mats[key] = m
	sh.material_override = _sway_mats[key]
	sh.set_meta("cast_len", length)
	set_cast_transform(sh, foot, size, ps, flip)
	return sh


## 그림자 판 자세: 눕히고(위 → 북) 남동쪽으로 돌려 CAST_LEN만큼 늘이고, 발 픽셀이 원점에 오게 민다
static func set_cast_transform(sh: Sprite3D, foot: Vector2, size: Vector2, ps: float, flip: bool) -> void:
	var b := Basis(Vector3.UP, -3.0 * PI / 4.0) * Basis(Vector3.RIGHT, -PI / 2.0) * Basis.from_scale(Vector3(1.0, float(sh.get_meta("cast_len", CAST_LEN)), 1.0))
	var fx := (foot.x - size.x * 0.5) * (-1.0 if flip else 1.0)
	var local := Vector3(-fx, -(size.y * 0.5 - foot.y), 0.0) * ps
	sh.transform = Transform3D(b, b * local + Vector3(0, 0.012, 0))


## 빛을 내는 물건 재질(glow_prop.gdshader — 불꽃은 그대로, 몸통은 어둡게, 깊이 안 씀). 시트마다 하나.
static func _add_glow(sp: SpriteBase3D) -> void:
	var tex: Texture2D = null
	if sp is Sprite3D:
		tex = (sp as Sprite3D).texture
	elif sp is AnimatedSprite3D:
		var sf := (sp as AnimatedSprite3D).sprite_frames
		if sf != null and sf.get_frame_count(&"default") > 0:
			tex = sf.get_frame_texture(&"default", 0)
	if tex is AtlasTexture:
		tex = (tex as AtlasTexture).atlas
	if tex == null:
		return
	var key := "glow:%d" % tex.get_rid().get_id()
	if not _sway_mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = GLOW_SHADER
		m.set_shader_parameter("texture_albedo", tex)
		_sway_mats[key] = m
	sp.material_override = _sway_mats[key]


## 빛 단계 어둠·색 입히기(그림 판에)
static func tint(holder: Node3D, col: Color) -> void:
	var s: Variant = holder.get_meta("sprite", null)
	if s is SpriteBase3D:
		(s as SpriteBase3D).modulate = col


# ======================================================================
# 작은 장식 묶어 그리기(렉 줄이기 2026-11-29): 잔풀·꽃·돌멩이·낙엽 판 수만 개를 덩어리마다 MultiMesh 하나로.
# 그림·흔들림은 원래 판과 같다 — 흔들림 셰이더를 그대로 쓰되, 판마다 다르던 값(그림 조각·뒤집기·세기·잎 방식)은
# 재질의 조각 표(frames·params)에서 번호로 찾는다(INSTANCE_CUSTOM.x = 번호, .y = 뒤집기). 판 색(빛 단계)은 인스턴스 색.
# 반투명이라 덩어리 안 순서는 카메라에서 먼 것부터(카메라는 돌지 않는다).
# ======================================================================

const BATCH_TABLE := 64
static var _batch_shaders := {}
## 묶지 않는 것: 사다리(맵 장치)·빛 내는 물건(재질이 따로)
const BATCH_SKIP := {"ladder": true}


## 묶음 셰이더: kind = "prepass"(흔들림, 불투명 부분 깊이 — 외곽선 붙음) | "never"(흔들림, 반투명 패스) | "cast"(드리운 그림자)
static func _batch_shader(kind: String) -> Shader:
	if _batch_shaders.has(kind):
		return _batch_shaders[kind]
	var expand := """
	int fi = int(INSTANCE_CUSTOM.x + 0.5);
	vec4 fr_b = frames[fi];
	float fl_b = INSTANCE_CUSTOM.y;
	VERTEX.xy *= fr_b.zw * pixel_size;
	UV = (fr_b.xy + vec2(fl_b > 0.5 ? 1.0 - UV.x : UV.x, UV.y) * fr_b.zw) / sheet_px;"""
	var tbl := "uniform vec4 frames[%d];\nuniform vec4 params[%d];\nuniform float pixel_size = 0.03125;\n" % [BATCH_TABLE, BATCH_TABLE]
	var code: String
	if kind == "cast":
		code = CAST_SHADER.code.replace("uniform float strength = 0.3;", "uniform float strength = 0.3;\nuniform vec2 sheet_px = vec2(1.0);\n" + tbl)
		code = code.replace("void fragment() {", "void vertex() {" + expand + "\n}\n\nvoid fragment() {")
	else:
		code = SWAY_SHADER.code
		if kind == "never":
			code = code.replace("depth_prepass_alpha", "depth_draw_never")
		code = code.replace("uniform float amp = 0.03;", "varying flat float amp;")
		code = code.replace("uniform float leaf = 0.0;", "varying flat float leaf;")
		code = code.replace("uniform vec4 frame_rect = vec4(0.0, 0.0, 1.0, 1.0);", "varying flat vec4 frame_rect;")
		code = code.replace("uniform bool flip_x = false;", "varying flat float flip_f;\n" + tbl)
		code = code.replace("flip_x", "(flip_f > 0.5)")
		code = code.replace("void vertex() {", "void vertex() {" + expand + """
	frame_rect = fr_b;
	flip_f = fl_b;
	amp = params[fi].x;
	leaf = params[fi].y;""")
	var sh := Shader.new()
	sh.code = code
	_batch_shaders[kind] = sh
	return sh


## 판 하나를 묶음 재료로: {tkey, kind, amp, leaf, leaf_data, strength} 또는 {}(묶을 수 없음)
static func _batch_info(s: Sprite3D) -> Dictionary:
	var tex := s.texture as AtlasTexture
	if tex == null or tex.atlas == null or tex.margin != Rect2() or s.billboard != BaseMaterial3D.BILLBOARD_DISABLED:
		return {}
	var m := s.material_override as ShaderMaterial
	var out := {"kind": "never", "amp": 0.0, "leaf": 0.0, "strength": 0.0}
	if m != null:
		if m.shader == CAST_SHADER:
			out["kind"] = "cast"
			out["strength"] = float(m.get_shader_parameter("strength"))
		elif m.shader == SWAY_SHADER or m.shader == _sway_shader_nodepth:
			out["kind"] = "prepass" if m.shader == SWAY_SHADER else "never"
			out["amp"] = float(m.get_shader_parameter("amp"))
			out["leaf"] = float(m.get_shader_parameter("leaf"))
			out["leaf_data"] = m.get_shader_parameter("leaf_data")
		else:
			return {}
	elif s.alpha_cut != SpriteBase3D.ALPHA_CUT_DISABLED:
		return {}  # 재질 없는 불투명 잘라 내기 판은 표준 재질 그대로(드묾)
	out["tkey"] = "%d|%s|%d|%.5f|%.3f" % [tex.atlas.get_rid().get_id(), out["kind"], s.render_priority, s.pixel_size, float(out["strength"])]
	return out


## holders(Kit3D.make 결과, parent 바로 아래 — 판 Sprite와 드리운 그림자 CastShadow만 든 것)를 chunk칸 덩어리마다
## MultiMeshInstance3D로 바꾼다. 묶은 노드는 지운다. 돌려줌: 묶은 holder 수(묶을 수 없는 것은 그대로).
## split_layers = [본 화면만 층, 거울만 층]이면 서 있는 판은 두 벌(거울 짝은 발 들림 foot_lift를 뺀 자리 — map_view._build_refl_doubles와 같음),
## 드리운 그림자는 한 벌(두 카메라 다).
static func batch(holders: Array, parent: Node3D, chunk: int = 8, split_layers: Array = []) -> int:
	var plan := batch_plan(holders, chunk, split_layers)
	for h: Node3D in plan["done"]:
		h.get_parent().remove_child(h)
		h.free()
	var q := QuadMesh.new()
	q.size = Vector2.ONE
	for g: Dictionary in plan["groups"]:
		var items: Array = g["items"]
		var mm := MultiMesh.new()
		mm.transform_format = MultiMesh.TRANSFORM_3D
		mm.use_colors = true
		mm.use_custom_data = true
		mm.mesh = q
		mm.instance_count = items.size()
		for i in items.size():
			var it: Array = items[i]
			mm.set_instance_transform(i, it[1])
			mm.set_instance_color(i, it[4])
			mm.set_instance_custom_data(i, Color(float(it[2]), float(it[3]), 0.0, 0.0))
		var mi := MultiMeshInstance3D.new()
		mi.name = "DecorBatch"
		mi.multimesh = mm
		mi.material_override = g["tb"]["mat"]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.custom_aabb = (g["aabb"] as AABB).grow(0.25)
		mi.layers = int(g["layers"])
		parent.add_child(mi)
	return (plan["done"] as Array).size()


## 묶음 계획(노드는 건드리지 않음 — 테스트가 본다): {done: 묶을 holder들, groups: [{tb: {mat, frames, params}, items: [[깊이, xform, 조각 번호, 뒤집기, 색]] (먼 것부터), aabb, layers}]}
static func batch_plan(holders: Array, chunk: int = 8, split_layers: Array = []) -> Dictionary:
	var groups := {}  # 키 → {tb, items: [[깊이, xform, idx, flip, color]], aabb}
	var tables := {}  # 재질 키 → {mat, keys, frames, params}
	var cos_p := cos(V.PITCH)
	var sin_p := V.SIN_P
	var done_list: Array = []
	for h: Node3D in holders:
		var parts: Array = []
		var ok := h.get_child_count() > 0
		for ch: Node in h.get_children():
			var info: Dictionary = _batch_info(ch as Sprite3D) if ch is Sprite3D and (ch.name == "Sprite" or ch.name == "CastShadow") else {}
			if info.is_empty() or not (ch as Sprite3D).visible:
				ok = false
				break
			parts.append([ch, info])
		if not ok:
			continue
		for pr: Array in parts:
			var s: Sprite3D = pr[0]
			var info: Dictionary = pr[1]
			var tex := s.texture as AtlasTexture
			var tkey: String = info["tkey"]
			while tables.has(tkey) and (tables[tkey]["keys"] as Dictionary).size() >= BATCH_TABLE and not (tables[tkey]["keys"] as Dictionary).has(_frame_key(tex.region, info)):
				tkey += "+"
			if not tables.has(tkey):
				var mat := ShaderMaterial.new()
				mat.shader = _batch_shader(info["kind"])
				mat.render_priority = (s.material_override as ShaderMaterial).render_priority if s.material_override != null else s.render_priority
				mat.set_shader_parameter("texture_albedo", tex.atlas)
				mat.set_shader_parameter("sheet_px", tex.atlas.get_size())
				mat.set_shader_parameter("pixel_size", s.pixel_size)
				if info["kind"] == "cast":
					mat.set_shader_parameter("strength", info["strength"])
				tables[tkey] = {"mat": mat, "keys": {}, "frames": [], "params": []}
			var tb: Dictionary = tables[tkey]
			var r := tex.region
			var fkey := _frame_key(r, info)
			if not (tb["keys"] as Dictionary).has(fkey):
				tb["keys"][fkey] = (tb["frames"] as Array).size()
				(tb["frames"] as Array).append(Vector4(r.position.x, r.position.y, r.size.x, r.size.y))
				(tb["params"] as Array).append(Vector4(info["amp"], info["leaf"], 0.0, 0.0))
			if info.get("leaf_data") != null:
				(tb["mat"] as ShaderMaterial).set_shader_parameter("leaf_data", info["leaf_data"])  # 같은 시트 = 같은 바람 정보
			var ck := Vector2i(floori(h.position.x / chunk), floori(h.position.z / chunk))
			var copies: Array = [[1, h.transform * s.transform]]
			if not split_layers.is_empty() and s.name == "Sprite":
				var lift: Vector3 = s.get_meta("foot_lift", Vector3.ZERO)
				var st := s.transform
				st.origin -= lift
				copies = [[int(split_layers[0]), h.transform * s.transform], [int(split_layers[1]), h.transform * st]]
			for cp: Array in copies:
				var xf: Transform3D = cp[1]
				var gkey := "%s#%s#%d" % [tkey, ck, cp[0]]
				if not groups.has(gkey):
					groups[gkey] = {"tb": tb, "items": [], "aabb": AABB(xf.origin, Vector3.ZERO), "layers": cp[0]}
				var g: Dictionary = groups[gkey]
				g["items"].append([xf.origin.y * sin_p + xf.origin.z * cos_p, xf, int(tb["keys"][fkey]), 1.0 if s.flip_h else 0.0, s.modulate])
				var half := Vector3(r.size.x, r.size.y, 0.0) * s.pixel_size * 0.5
				var ab: AABB = g["aabb"]
				for cx: float in [-1.0, 1.0]:
					for cy: float in [-1.0, 1.0]:
						ab = ab.expand(xf * Vector3(half.x * cx, half.y * cy, 0.0))
				g["aabb"] = ab
		done_list.append(h)
	for tb: Dictionary in tables.values():
		var fr := PackedVector4Array(tb["frames"])
		var pa := PackedVector4Array(tb["params"])
		fr.resize(BATCH_TABLE)
		pa.resize(BATCH_TABLE)
		(tb["mat"] as ShaderMaterial).set_shader_parameter("frames", fr)
		(tb["mat"] as ShaderMaterial).set_shader_parameter("params", pa)
		tb["frames"] = fr
		tb["params"] = pa
	var out: Array = []
	for gkey: String in groups:
		var g: Dictionary = groups[gkey]
		(g["items"] as Array).sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])  # 먼 것(깊이 작음)부터
		out.append(g)
	return {"done": done_list, "groups": out}


static func _frame_key(r: Rect2, info: Dictionary) -> String:
	return "%s|%.5f|%.2f" % [r, float(info["amp"]), float(info["leaf"])]
