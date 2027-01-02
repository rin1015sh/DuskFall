extends RefCounted
## 던전 에셋 키트 그림을 3D 공간에 놓는 창구(표현 계층). DungeonKit(dungeon_kit.gd)의 그림 표를 그대로 쓴다.
##   var n := Kit3D.make(kit, "brazier", "lit")   # 발 = 노드 위치. 서 있는 물건은 세운 판, 바닥 무늬(decal)는 눕힌 판.
## 서 있는 판은 세로를 View3D.UPRIGHT배 늘려(부모 노드 scale) 화면 크기가 옛 2D 그림과 같다.
## 노드 안 좌표: 그림 1px = 1/px 유닛(가로·화면 세로 모두).

const Solid := preload("res://scenes/kit/solid_props.gd")  # 그물로 세우는 소품
const V := preload("res://scenes/battle/view3d.gd")
const TerrainNatural := preload("res://scenes/battle/terrain_natural.gd")  # 해 방향(SUN)
const PROP_SHADER := preload("res://scenes/kit/prop.gdshader")
const GLOW_SHADER := preload("res://scenes/kit/glow_prop.gdshader")
const CAST_SHADER := preload("res://scenes/kit/cast_shadow.gdshader")
## 드리운 그림자(도트 화면, 맵 빛이 밝음·어스름일 때 — map_view가 정한다): 세기(0 = 끔). 해는 TerrainNatural.SUN 쪽 → 그림자는 반대쪽으로 길이 CAST_LEN × 그림 키.
static var cast_strength := 0.0
const CAST_ALONE := 1.5  # 구워진 발밑 그늘을 뺀 판(shade_cut)은 드리운 그림자 하나로 서니 그만큼 진하게 — 입체 소품 그늘(prop_shade)과 비슷한 밝기
const CAST_TINT := Vector3(0.11, 0.1, 0.19)
static var cast_tint := CAST_TINT  # 화면 마감이 바꾸는 값 셋(screen_look.apply_static): 색·세기 배율·길이 배율
static var cast_k := 1.0
static var cast_len_k := 1.0
const CAST_LEN := 1.1  # 해질녘 낮은 해(2026-11-30 — 0.7에서 늘림)
const CAST_LEN_TREE := 0.8  # 나무는 수관 그늘이 있어 조금 짧게
const CUT_SKIP := {"seal_wall": true, "seal_barrier": true, "gas_vent": true}  # 비치는 것이 그림자가 아니라 몸인 판
const CAST_SKIP := {"clump": true, "bloom": true, "stones": true, "tuft": true, "flowers": true, "pebble": true, "leaf": true}
## 깊이 외곽선을 붙이지 않을 잔장식(깊이를 쓰지 않는 판 — 작은 풀·꽃·돌이 검은 가시처럼 보이지 않게)
const NO_OUTLINE := {"clump": true, "bloom": true, "stones": true, "tuft": true, "flowers": true, "pebble": true}
## 빛을 내는 물건(불·초·등·빛 룬·수정): 외곽선을 두르지 않는다 — 빛은 어두운 테 없이 번져 보여야 한다
const GLOWING := {"street_lamp": true, "flame": true, "candle_flame": true, "torch_flame": true, "torch_wall": true,
	"torch_stand": true, "candlestick": true, "candles": true, "lantern": true, "lantern_hanging": true, "brazier": true,
	"firepit": true, "magic_lamp": true, "glow_rune": true, "glow_crack": true, "fireplace": true, "torch_bin": true,
	"crystal": true, "rock_crystal": true, "flame_nozzle": true, "flame_jet": true, "wall_flame": true}
static var _mats: Dictionary = {}
## 칸에 맞추지 않는 바닥 무늬(세로를 펴서 도트 1:1로 — make)
const FREE_DECALS := ["straw_scatter", "fallen_leaves", "papers", "food_scraps", "flotsam", "moss_patch", "puddle", "ground_crack", "gravel",
	"crater", "blood_splat", "blood_pool", "blood_trail", "footprints", "rot_stain", "scratches", "drag_marks", "dust", "water_stain", "black_slime",
	"scorch", "bottle_shards", "mud_stain", "handprints", "spill_stain", "wax_drips", "window_shards", "floor_debris", "scorch_mark", "cart_ruts", "road_patch"]

## opts: flip(false) · up(벽을 따라 올릴 칸 — 옛 make와 같다) · flat(층과 상관없이 눕힘) · playing(true) · scale(1.0)
## 약한 바람(2026-12-22): 꼭대기가 밀리는 도트 수 — 여기 적힌 것만 움직인다(prop.gdshader wind_dots). 끄기 --wind=0
const SWAY := {"tuft": 1.0, "flowers": 1.0, "grass_tall": 2.0, "cattail": 2.0, "bush": 1.0, "fringe_grass": 1.0,
	"tree_broadleaf": 1.0, "tree_russet": 1.0, "tree_pine": 1.0, "street_tree": 1.0, "clothesline": 1.0, "clump": 1.0, "bloom": 1.0}
static var wind := true


static func make(kit: RefCounted, id: String, variant: String = "", opts: Dictionary = {}) -> Node3D:
	if Solid.has(id):
		return Solid.make(id, variant, opts)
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
		var cut := o.y - float(opts.get("clip_up", INF))
		if cut > 0.0:
			# 발 위 clip_up px까지만(벽 틈 문 — 그림 위 돌 덩이가 벽보다 높이 솟지 않게, MapView 문 맞춤)
			cut = roundf(cut)
			sp.region_enabled = true
			sp.region_rect = Rect2(0.0, cut, w, h - cut)
			h -= cut
			o.y -= cut
	else:
		return holder
	setup_sprite(sprite, ps, flat)
	sprite.flip_h = flip
	var casts := not flat and cast_strength > 0.0 and sprite is Sprite3D and not GLOWING.has(id) and not CAST_SKIP.has(id) and h - o.y < h * 0.6
	var no_line := NO_OUTLINE.has(id) or GLOWING.has(id)
	if no_line and not flat:
		sprite.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED  # 반투명 패스 — 깊이를 쓰지 않아 화면 외곽선이 붙지 않는다(잘라 내기는 깊이를 쓴다)
	if GLOWING.has(id) and not flat:
		_add_glow(sprite)
	else:
		var sw := float(SWAY.get(id, 0.0)) if wind and not flat else 0.0
		if sw > 0.0:
			sprite.set_meta("sway", sw)
		_add_stand(sprite, no_line or flat, 1 if flat else 0, sw, casts and not CUT_SKIP.has(id))
	# 가운데 정렬한 판을 옮겨 원점(발) 픽셀이 노드 위치에 오게 한다
	var cx := (o.x - w * 0.5) if flip else (w * 0.5 - o.x)
	sprite.position = Vector3(cx, o.y - h * 0.5 + float(opts.get("up", 0.0)) * kit.px, 0.0) * ps
	if not flat:
		sprite.position += footprint_shift(h - o.y) * ps
		sprite.set_meta("foot_lift", footprint_shift(h - o.y) * ps)  # 물 반사 짝(map_view._build_refl_doubles)이 되돌린다
		if casts:
			var tree := id.begins_with("tree_")
			holder.add_child(make_cast_shadow(sprite as Sprite3D, o, Vector2(w, h), ps, flip, cast_strength * (0.7 if tree else 1.0) * (1.0 if CUT_SKIP.has(id) else CAST_ALONE), CAST_LEN_TREE if tree else CAST_LEN))
	sprite.name = "Sprite"
	holder.add_child(sprite)
	holder.set_meta("sprite", sprite)
	var k := float(opts.get("scale", 1.0))
	if flat:
		holder.rotation.x = -PI / 2.0
		# 칸에 맞춰 놓지 않는 바닥 무늬(발자국·그을음·낙엽 등)는 세로를 1/sin P배 — 그림 1도트 = 화면 1도트(눌러 그리면 32줄이 25줄로 줄이 빠졌다, 2026-12-20).
		# 깔개·가죽처럼 가구·칸에 맞춘 판은 그대로(칸보다 길어지면 안 된다)
		holder.scale = Vector3(k, k / V.SIN_P if FREE_DECALS.has(id) else k, k)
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


## 드리운 그림자 판: src 그림(같은 조각)을 바닥에 눕혀 발(그림 px foot)을 축으로 해 반대쪽으로 늘인다. 부모 = 발이 원점인 노드.
## 나무는 수관 그늘(map_view._build_canopy)이 발밑을 맡아 짧고 옅게(strength·length).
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
	var st := (cast_strength if strength < 0.0 else strength) * cast_k
	var key := "cast:%d:%.2f:%s" % [tex.get_rid().get_id(), st, cast_tint]
	if not _mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = CAST_SHADER
		m.set_shader_parameter("texture_albedo", tex)
		m.set_shader_parameter("strength", st)
		m.set_shader_parameter("tint", cast_tint)
		m.render_priority = 2  # 바닥(반투명 패스)·바닥 무늬(1) 위에
		_mats[key] = m
	sh.material_override = _mats[key]
	sh.set_meta("cast_len", length * cast_len_k)
	set_cast_transform(sh, foot, size, ps, flip)
	return sh


## 그림자 판 자세: 눕히고(위 → 북) 해 반대쪽으로 돌려 CAST_LEN만큼 늘이고, 발 픽셀이 원점에 오게 민다
static func set_cast_transform(sh: Sprite3D, foot: Vector2, size: Vector2, ps: float, flip: bool) -> void:
	var away := -Vector2(TerrainNatural.SUN.x, TerrainNatural.SUN.z).normalized()  # 해 반대쪽
	var b := Basis(Vector3.UP, atan2(-away.x, -away.y)) * Basis(Vector3.RIGHT, -PI / 2.0) * Basis.from_scale(Vector3(1.0, float(sh.get_meta("cast_len", CAST_LEN)), 1.0))
	var fx := (foot.x - size.x * 0.5) * (-1.0 if flip else 1.0)
	var local := Vector3(-fx, -(size.y * 0.5 - foot.y), 0.0) * ps
	var to := -(b * local)  # 판 가운데에서 발까지: 안 쓰는 셋째 축에 담는다 — 셰이더가 발을 축으로 불 반대쪽에 눕힌다
	sh.transform = Transform3D(Basis(b.x, b.y, Vector3(to.x, 1.0, to.z)), Vector3(0, 0.012, 0) - to)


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
	if not _mats.has(key):
		var m := ShaderMaterial.new()
		m.shader = GLOW_SHADER
		m.set_shader_parameter("texture_albedo", tex)
		_mats[key] = m
	sp.material_override = _mats[key]


## 서 있는 판 재질(prop.gdshader — 키트 판 색 맞춤 kit_tone이 든 판 셰이더, 2026-12-20): 표준 재질로는 화면 마감 묶음에 따라 판 색을 맞출 수 없었다.
## 잘라 내기 판(외곽선 붙음)은 불투명 부분 깊이(depth_prepass_alpha), 외곽선 없는 판은 깊이 안 씀.
static var _never_shader: Shader


static func _add_stand(sp: SpriteBase3D, no_line: bool, prio: int = 0, sway: float = 0.0, cut: bool = false) -> void:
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
	var kind := "never" if no_line else "prepass"
	var key := "stand:%d:%s:%d:%.1f:%s" % [tex.get_rid().get_id(), kind, prio, sway, cut]
	if not _mats.has(key):
		if _never_shader == null:
			_never_shader = Shader.new()
			_never_shader.code = PROP_SHADER.code.replace("depth_prepass_alpha", "depth_draw_never")
		var m := ShaderMaterial.new()
		m.shader = _never_shader if no_line else PROP_SHADER
		m.set_shader_parameter("texture_albedo", tex)
		m.set_shader_parameter("sway", sway)
		m.set_shader_parameter("shade_cut", cut)
		m.set_meta("stand_kind", kind)
		m.render_priority = prio  # 눕힌 판(바닥 그림)은 바닥 위(1)
		_mats[key] = m
	sp.material_override = _mats[key]


## 배경 판(2026-12-20 그래픽 재정립 D): 서 있는 판 재질을 flat_k가 든 사본으로(재질마다 한 벌) — 명암 폭 줄이기(prop.gdshader)
static func flatten(holder: Node3D, k: float) -> void:
	var s: Variant = holder.get_meta("sprite") if holder.has_meta("sprite") else null
	if not (s is GeometryInstance3D):
		return
	var m := (s as GeometryInstance3D).material_override as ShaderMaterial
	if m == null or not m.has_meta("stand_kind"):
		return
	var key := "flat:%d:%.2f" % [m.get_instance_id(), k]
	if not _mats.has(key):
		var f := m.duplicate() as ShaderMaterial
		f.set_shader_parameter("flat_k", k)
		_mats[key] = f
	(s as GeometryInstance3D).material_override = _mats[key]


## 빛 단계 어둠·색 입히기(그림 판에) — 맵 소품 투명도(meta "alpha", 2026-12-19)는 지킨다
static func tint(holder: Node3D, col: Color) -> void:
	var s: Variant = holder.get_meta("sprite") if holder.has_meta("sprite") else null
	if s is SpriteBase3D:
		col.a *= float(holder.get_meta("alpha", 1.0))
		(s as SpriteBase3D).modulate = col


# ======================================================================
# 작은 장식 묶어 그리기(렉 줄이기 2026-11-29): 잔풀·꽃·돌멩이·낙엽 판 수만 개를 덩어리마다 MultiMesh 하나로.
# 그림은 원래 판과 같다 — 기본 판 셰이더(prop.gdshader)를 그대로 쓰되, 판마다 다르던 값(그림 조각·뒤집기)은
# 재질의 조각 표(frames)에서 번호로 찾는다(INSTANCE_CUSTOM.x = 번호, .y = 뒤집기). 판 색(빛 단계)은 인스턴스 색.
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
	SWAY_LINE
	VERTEX.xy *= fr_b.zw * pixel_size;
	UV = (fr_b.xy + vec2(fl_b > 0.5 ? 1.0 - UV.x : UV.x, UV.y) * fr_b.zw) / sheet_px;"""
	var tbl := "uniform vec4 frames[%d];\nuniform float pixel_size = 0.03125;\n" % BATCH_TABLE
	var code: String
	if kind == "cast":
		expand = expand.replace("SWAY_LINE", "")
		code = CAST_SHADER.code.replace("uniform float strength = 0.3;", "uniform float strength = 0.3;\nuniform vec2 sheet_px = vec2(1.0);\n" + tbl)
		code = code.replace("\t// BATCH_EXPAND", expand)
	else:
		expand = expand.replace("SWAY_LINE", "sw = INSTANCE_CUSTOM.z;")
		code = PROP_SHADER.code
		if kind == "never":
			code = code.replace("depth_prepass_alpha", "depth_draw_never")
		code = code.replace("uniform vec2 sheet_px = vec2(1.0);", "uniform vec2 sheet_px = vec2(1.0);\n" + tbl)
		code = code.replace("\t// BATCH_EXPAND", expand)
	var sh := Shader.new()
	sh.code = code
	_batch_shaders[kind] = sh
	return sh


## 판 하나를 묶음 재료로: {tkey, kind, strength} 또는 {}(묶을 수 없음)
static func _batch_info(s: Sprite3D) -> Dictionary:
	var tex := s.texture as AtlasTexture
	if tex == null or tex.atlas == null or tex.margin != Rect2() or s.billboard != BaseMaterial3D.BILLBOARD_DISABLED:
		return {}
	var m := s.material_override as ShaderMaterial
	var out := {"kind": "never", "strength": 0.0, "cut": false}
	if m != null:
		if m.shader == CAST_SHADER:
			out["kind"] = "cast"
			out["strength"] = float(m.get_shader_parameter("strength"))
		elif m.has_meta("stand_kind"):
			out["cut"] = bool(m.get_shader_parameter("shade_cut"))
			out["kind"] = String(m.get_meta("stand_kind"))  # 서 있는 판 재질(_add_stand) — 묶음 셰이더도 같은 판 셰이더
		else:
			return {}
	elif s.alpha_cut == SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS:
		out["kind"] = "prepass"  # 불투명 부분 깊이(외곽선 붙음) — 나무·덤불·풀
	elif s.alpha_cut != SpriteBase3D.ALPHA_CUT_DISABLED:
		return {}  # 그 밖 잘라 내기 판은 표준 재질 그대로(드묾)
	out["tkey"] = "%d|%s|%d|%.5f|%.3f|%s" % [tex.atlas.get_rid().get_id(), out["kind"], s.render_priority, s.pixel_size, float(out["strength"]), out["cut"]]
	return out


## holders(Kit3D.make 결과, parent 바로 아래 — 판 Sprite와 드리운 그림자 CastShadow만 든 것)를 chunk칸 덩어리마다
## MultiMeshInstance3D로 바꾼다. 묶은 노드는 지운다. 돌려줌: 묶은 holder 수(묶을 수 없는 것은 그대로).
## split_layers = [본 화면만 층, 거울만 층]이면 서 있는 판은 두 벌(거울 짝은 발 들림 foot_lift를 뺀 자리 — map_view._build_refl_doubles와 같음),
## 드리운 그림자는 한 벌(두 카메라 다).
static func batch(holders: Array, parent: Node3D, chunk: int = 8, split_layers: Array = [], virtual: Array = []) -> int:
	var plan := batch_plan(holders, chunk, split_layers, virtual)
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
			mm.set_instance_custom_data(i, Color(float(it[2]), float(it[3]), float(it[5]), 0.0))
		var mi := MultiMeshInstance3D.new()
		mi.name = "DecorBatch"
		mi.multimesh = mm
		mi.material_override = g["tb"]["mat"]
		mi.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
		mi.custom_aabb = (g["aabb"] as AABB).grow(0.25)
		mi.layers = int(g["layers"])
		parent.add_child(mi)
	return (plan["done"] as Array).size()


## 판 묶음 재료: holder(Kit3D.make 결과)의 판 조각들 — 묶을 수 없으면 [](판 Sprite·드리운 그림자 CastShadow만 든 것, 모두 보이고 표 셰이더로 묶일 것).
static func batch_parts(h: Node3D) -> Array:
	if h.get_child_count() == 0:
		return []
	var parts: Array = []
	for ch: Node in h.get_children():
		var info: Dictionary = _batch_info(ch as Sprite3D) if ch is Sprite3D and (ch.name == "Sprite" or ch.name == "CastShadow") else {}
		if info.is_empty() or not (ch as Sprite3D).visible:
			return []
		var s := ch as Sprite3D
		parts.append({"name": String(s.name), "info": info, "tex": s.texture, "local": s.transform, "flip": s.flip_h, "mod": s.modulate,
			"lift": s.get_meta("foot_lift", Vector3.ZERO), "sway": float(s.get_meta("sway", 0.0)), "ps": s.pixel_size,
			"prio": (s.material_override as ShaderMaterial).render_priority if s.material_override != null else s.render_priority})
	return parts


## 묶음 원형(렉 줄이기 3차 2026-12-07): 같은 (꾸러미, id, 변형, 뒤집기, 드리운 그림자 세기)의 판은 모양이 같다 — 한 번만 만들어 묶음 재료만 기억한다.
## 돌려줌 {basis: holder 기울기·크기, layer, flat, parts} 또는 {}(묶을 수 없음 — 움직이는 그림 등). 수만 개 잔풀을 노드 없이 묶는 데 쓴다(map_view._decor).
static var _protos := {}


static func batch_proto(kit: RefCounted, id: String, variant: String, flip: bool) -> Dictionary:
	var key := "%d|%s|%s|%s|%.4f|%s" % [kit.get_instance_id(), id, variant, flip, cast_strength, wind]
	if _protos.has(key):
		return _protos[key]
	var h := make(kit, id, variant, {"flip": flip})
	var parts := batch_parts(h)
	var out := {} if parts.is_empty() else {"basis": h.basis, "layer": String(h.get_meta("kit_layer", "")), "flat": h.rotation.x != 0.0, "parts": parts}
	h.free()
	_protos[key] = out
	return out


## 묶음 계획(노드는 건드리지 않음 — 테스트가 본다): {done: 묶을 holder들, groups: [{tb: {mat, frames}, items: [[깊이, xform, 조각 번호, 뒤집기, 색]] (먼 것부터), aabb, layers}]}
## virtual = 노드 없는 묶음 재료 [{xform: holder 변환, parts: batch_parts 결과(batch_proto), tint: 판 색 또는 null}] — 노드로 만든 것과 같은 묶음이 된다.
static func batch_plan(holders: Array, chunk: int = 8, split_layers: Array = [], virtual: Array = []) -> Dictionary:
	var st := {"groups": {}, "tables": {}, "chunk": chunk, "split": split_layers, "cos": cos(V.PITCH), "sin": V.SIN_P}
	var done_list: Array = []
	for h: Node3D in holders:
		var parts := batch_parts(h)
		if parts.is_empty():
			continue
		_plan_add(st, h.transform, parts, null)
		done_list.append(h)
	for vr: Dictionary in virtual:
		_plan_add(st, vr["xform"], vr["parts"], vr.get("tint"))
	for tb: Dictionary in (st["tables"] as Dictionary).values():
		var fr := PackedVector4Array(tb["frames"])
		fr.resize(BATCH_TABLE)
		(tb["mat"] as ShaderMaterial).set_shader_parameter("frames", fr)
		tb["frames"] = fr
	var out: Array = []
	var groups: Dictionary = st["groups"]
	for gkey: String in groups:
		var g: Dictionary = groups[gkey]
		(g["items"] as Array).sort_custom(func(a: Array, b: Array) -> bool: return a[0] < b[0])  # 먼 것(깊이 작음)부터
		out.append(g)
	return {"done": done_list, "groups": out}


static func _plan_add(st: Dictionary, hxf: Transform3D, parts: Array, tint: Variant) -> void:
	var groups: Dictionary = st["groups"]
	var tables: Dictionary = st["tables"]
	var chunk: int = st["chunk"]
	var split_layers: Array = st["split"]
	var cos_p: float = st["cos"]
	var sin_p: float = st["sin"]
	for pr: Dictionary in parts:
		var info: Dictionary = pr["info"]
		var tex := pr["tex"] as AtlasTexture
		var tkey: String = info["tkey"]
		while tables.has(tkey) and (tables[tkey]["keys"] as Dictionary).size() >= BATCH_TABLE and not (tables[tkey]["keys"] as Dictionary).has(_frame_key(tex.region, info)):
			tkey += "+"
		if not tables.has(tkey):
			var mat := ShaderMaterial.new()
			mat.shader = _batch_shader(info["kind"])
			mat.render_priority = int(pr["prio"])
			mat.set_shader_parameter("texture_albedo", tex.atlas)
			mat.set_shader_parameter("sheet_px", tex.atlas.get_size())
			mat.set_shader_parameter("pixel_size", pr["ps"])
			if info["cut"]:
				mat.set_shader_parameter("shade_cut", true)
			if info["kind"] == "cast":
				mat.set_shader_parameter("strength", info["strength"])
				mat.set_shader_parameter("tint", cast_tint)
			tables[tkey] = {"mat": mat, "keys": {}, "frames": []}
		var tb: Dictionary = tables[tkey]
		var r := tex.region
		var fkey := _frame_key(r, info)
		if not (tb["keys"] as Dictionary).has(fkey):
			tb["keys"][fkey] = (tb["frames"] as Array).size()
			(tb["frames"] as Array).append(Vector4(r.position.x, r.position.y, r.size.x, r.size.y))
		var ck := Vector2i(floori(hxf.origin.x / chunk), floori(hxf.origin.z / chunk))
		var local: Transform3D = pr["local"]
		var copies: Array = [[1, hxf * local]]
		if not split_layers.is_empty() and pr["name"] == "Sprite":
			var lt := local
			lt.origin -= pr["lift"]
			copies = [[int(split_layers[0]), hxf * local], [int(split_layers[1]), hxf * lt]]
		var col: Color = tint if tint != null and pr["name"] == "Sprite" else pr["mod"]
		var half := Vector3(r.size.x, r.size.y, 0.0) * float(pr["ps"]) * 0.5
		for cp: Array in copies:
			var xf: Transform3D = cp[1]
			var gkey := "%s#%s#%d" % [tkey, ck, cp[0]]
			if not groups.has(gkey):
				groups[gkey] = {"tb": tb, "items": [], "aabb": AABB(xf.origin, Vector3.ZERO), "layers": cp[0]}
			var g: Dictionary = groups[gkey]
			g["items"].append([xf.origin.y * sin_p + xf.origin.z * cos_p, xf, int(tb["keys"][fkey]), 1.0 if pr["flip"] else 0.0, col, float(pr.get("sway", 0.0))])
			var ab: AABB = g["aabb"]
			for cx: float in [-1.0, 1.0]:
				for cy: float in [-1.0, 1.0]:
					ab = ab.expand(xf * Vector3(half.x * cx, half.y * cy, 0.0))
			g["aabb"] = ab.grow(2.0) if info["kind"] == "cast" and not g.has("wide") else ab  # 불 반대쪽으로 도는 만큼
			g["wide"] = true


static func _frame_key(r: Rect2, _info: Dictionary) -> String:
	return str(r)
