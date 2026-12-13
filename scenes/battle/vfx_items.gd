extends RefCounted
## 아이템 동작 효과(2026-12-13 — vfx.gd가 800줄을 넘어 떼어 냄). EventBus.on_item_use(비용을 낸 뒤·효과 전)를 vfx가 넘겨준다.
##   마시기(drink) = 몸짓 없이 DRINK_AT에 소리·회복·강화 효과·숫자(사용자 2026-12-13 — 동작 제거),
##   먹이기(feed) = 다가가 병을 내밂 → FEED_AT에 대상 쪽 효과, 바르기(coat) = 왼손 병을 무기 날에 → COAT_AT에 날 반짝,
##   던지기(throw) = 어깨 위로 던짐 → THROW_RELEASE에 손을 떠나 포물선으로 돌며 날아가 떨어진 칸에서 깨짐(반경 → 바닥 판 vfx.area_burst),
##   뿌리기(spread) = 아래로 흩뿌림(toss).
## 던진 무기·물체(공격 굴림 — vfx._on_attack이 thrown·object_art 공격을 넘김)도 화살 대신 같은 포물선으로 돌며 난다(창·투창만 화살 그림).
## 날아가는 그림은 코드로 그린 작은 도트(GLYPHS — 병·단검·도끼·망치·통·상자·자루·돌), 90°씩 돌려 4장으로 빙글빙글.
## 손에 든 병(인형 소품)은 doll_prop.gd, 몸짓 키는 tools/skill_motions.py ITEM_MOTIONS(item_feed·item_coat·item_throw·item_heave·item_toss).

const VFX := preload("res://scenes/battle/vfx.gd")
const V := preload("res://scenes/battle/view3d.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")
const Prop := preload("res://scenes/battle/doll_prop.gd")

## 동작 박자(초 — 몸짓 키와 맞춘다)
const DRINK_AT := 0.15  # 마시기 — 몸짓 없이 짧게(사용자 2026-12-13)
const FEED_AT := 0.55  # 대상 입에 병을 댄 순간
const COAT_AT := 0.6  # 병을 날에 따른 순간
const THROW_RELEASE := 0.3  # 손을 떠나는 순간(item_throw·item_heave·item_toss)
const ANIM_LEN := {"item_feed": 1.0, "item_coat": 1.0, "item_throw": 0.8, "item_heave": 0.9, "item_toss": 0.7}
const TOSS_SPEED := 9.0  # 던진 것 속도(유닛/초 — 화살 14보다 느리게)
const TOSS_ARC := 0.12  # 포물선 높이 = 거리 × 이 값(유닛, 0.35~1.6)
const SPIN_RATE := 12.0  # 1초에 90° 몇 번
const HEAVY_KG := 10.0  # 이보다 무거운 물체는 두 손으로 머리 위에서(item_heave)

## 병·물약 색: 회복은 빨강, 나머지는 id로 고른 색(같은 물약은 늘 같은 색)
const HEAL_COL := Color("#d8403a")
const POTION_COLS := [Color("#4a8ad0"), Color("#8a5ad0"), Color("#5ab05a"), Color("#d0a03a"), Color("#3ab0b0"), Color("#d06aa8")]
## 바닥 효과가 없는 액체(꼬리가 없는 표면)의 튀는 색
const SPLASH_COL := {"oil": Color("#8a6a2a"), "grease": Color("#c8b070"), "web": Color("#e8e8e0"), "water": Color("#5a9ad8")}
## 표면·상태 → 꼬리(피해 종류가 없을 때)
const SURFACE_FAM := {"fire": "fire", "acid": "acid", "poison": "poison", "ice": "cold", "electrified_water": "lightning"}
const COND_FAM := {"burning": "fire", "blinded": "radiant", "poisoned": "poison", "bleeding": "necrotic"}

## 날아가는 그림(도트): o 테두리 · b 몸(색 tint) · h 밝은 몸 · c 마개 · m 쇠 · M 밝은 쇠 · w 나무 · d 어두운 나무 · s 자루 천 · g 돌 · G 밝은 돌
const GLYPHS := {
	"flask": [
		"....cc....",
		"....cc....",
		"....oo....",
		"...obbo...",
		"..obbbbo..",
		".obhbbbbo.",
		".obhbbbbo.",
		".obbbbbbo.",
		"..obbbbo..",
		"...oooo...",
	],
	"dagger": [
		"........oM",
		".......oMm",
		"......oMm.",
		".....oMm..",
		"....oMm...",
		"..domm....",
		"...wd.....",
		"..wd.d....",
		".wd.......",
		"od........",
	],
	"axe": [
		".....oMMo.",
		"....oMmmmo",
		"...wdMmmmo",
		"..wd.ommo.",
		".wd...oo..",
		"wd........",
		"d.........",
	],
	"hammer": [
		"....oMMo..",
		"...oMmmmo.",
		"...omwdmo.",
		"....wdoo..",
		"...wd.....",
		"..wd......",
		".wd.......",
		"wd........",
	],
	"barrel": [
		"...oooooo...",
		"..owwwwwwo..",
		".omMmmmmMmo.",
		".owwdwwdwwo.",
		".owwdwwdwwo.",
		".owwdwwdwwo.",
		".owwdwwdwwo.",
		".omMmmmmMmo.",
		"..owwwwwwo..",
		"...oooooo...",
	],
	"crate": [
		"oooooooooo",
		"owwwwwwwdo",
		"odwwwwwddo",
		"owdwwwdwdo",
		"owwdwdwwdo",
		"owwwdwwwdo",
		"owwdwdwwdo",
		"owdwwwdwdo",
		"oddddddddo",
		"oooooooooo",
	],
	"sack": [
		"....oo....",
		"...oddo...",
		"....oo....",
		"..ossso...",
		".ossssso..",
		"osssssssdo",
		"osssssssdo",
		".ossssddo.",
		"..oooooo..",
	],
	"rock": [
		"..oooo...",
		".oGGggo..",
		"oGgggggo.",
		"oggggggdo",
		"ogggggddo",
		".ogggddo.",
		"..ooooo..",
	],
	"pouch": [
		"...oo...",
		"..oddo..",
		"...oo...",
		".osssso.",
		"ossssssd",
		"osssssdo",
		".oooooo.",
	],
}
const GLYPH_COL := {"o": Color("#1a1410"), "c": Color("#8a6a42"), "m": Color("#8a929c"), "M": Color("#dde2e8"),
	"w": Color("#9a7448"), "d": Color("#5e4228"), "s": Color("#b89a6a"), "g": Color("#7a7670"), "G": Color("#aaa69e")}
static var _tex: Dictionary = {}  # "glyph|색" → [ImageTexture × 4]


## 아이템 → 꼬리(vfx.FAMILY — 바닥 판·맞음 효과, 없으면 "")
static func family(item: Dictionary) -> String:
	var u: Dictionary = item.get("use", {})
	var th: Dictionary = u.get("throw", u.get("coat", {}))
	var effs: Array = th.get("fail", []) + th.get("success", []) + item.get("effects", [])
	for e: Variant in effs:
		if e is Dictionary and VFX.FAMILY.has(str(e.get("damage_type", ""))):
			return VFX.FAMILY[str(e["damage_type"])]
	if SURFACE_FAM.has(str(th.get("surface", ""))):
		return SURFACE_FAM[str(th["surface"])]
	for e: Variant in effs:
		if e is Dictionary and str(e.get("type", "")) == "apply_condition" and COND_FAM.has(str(e.get("id", ""))):
			return COND_FAM[str(e["id"])]
	if is_heal(item):
		return "heal"
	return ""


static func is_heal(item: Dictionary) -> bool:
	return item.get("effects", []).any(func(e: Variant) -> bool: return e is Dictionary and str(e.get("type", "")) == "heal")


## 병 색: 회복 빨강 · 꼬리 색 · 표면 액체 색 · id로 고른 색
static func liquid_color(item: Dictionary) -> Color:
	if is_heal(item):
		return HEAL_COL
	var fam := family(item)
	if fam != "" and VFX.FX_LIGHT.has(fam):
		return (VFX.FX_LIGHT[fam] as Color).darkened(0.15)
	var surf := str(item.get("use", {}).get("throw", {}).get("surface", ""))
	if SPLASH_COL.has(surf):
		return SPLASH_COL[surf]
	return POTION_COLS[absi(hash(str(item.get("id", "")))) % POTION_COLS.size()]


## 던진 무기 그림: 창·투창·삼지창은 화살 그림(""), 도끼·망치·단검
static func weapon_glyph(weapon_id: String) -> String:
	var b := str(load("res://scripts/rules/combat.gd").weapon_data(weapon_id).get("id", weapon_id))
	if b in ["javelin", "spear", "trident", "pike", "lance", "dart"]:
		return ""
	if b.contains("axe"):
		return "axe"
	if b in ["light_hammer", "mace", "warhammer", "club", "maul"]:
		return "hammer"
	return "dagger"


## 던진 물체(맵 물체 art 키 앞부분) 그림
static func object_glyph(art: String) -> String:
	var k := art.get_slice(".", 0)
	if k.contains("barrel"):
		return "barrel"
	if k.contains("crate") or k.contains("chest") or k.contains("box"):
		return "crate"
	if k.contains("sack") or k.contains("bag"):
		return "sack"
	return "rock"


## 그림 4장(90°씩 돈 것). tint는 b·h 칸 색
static func glyph_textures(glyph: String, tint := Color.WHITE) -> Array:
	var key := "%s|%s" % [glyph, tint.to_html()]
	if _tex.has(key):
		return _tex[key]
	var rows: Array = GLYPHS.get(glyph, GLYPHS["rock"])
	var w := 0
	for r: String in rows:
		w = maxi(w, r.length())
	var n := maxi(w, rows.size())
	var img := Image.create(n, n, false, Image.FORMAT_RGBA8)
	img.fill(Color(0, 0, 0, 0))
	var ox := (n - w) / 2
	var oy := (n - rows.size()) / 2
	for y in rows.size():
		var r: String = rows[y]
		for x in r.length():
			var ch := r[x]
			var c: Color
			match ch:
				".":
					continue
				"b":
					c = tint
				"h":
					c = tint.lightened(0.45)
				_:
					c = GLYPH_COL.get(ch, Color.MAGENTA)
			img.set_pixel(ox + x, oy + y, c)
	var out: Array = []
	for i in 4:
		out.append(ImageTexture.create_from_image(img))
		img = img.duplicate()
		img.rotate_90(CLOCKWISE)
	_tex[key] = out
	return out


## 포물선으로 돌며 나는 그림을 띄운다. 닿는 데 걸리는 시간(초). hit = false면 지나쳐 날아가며 옅어진다.
static func toss(fx: Node, glyph: String, tint: Color, a: Vector3, b: Vector3, delay: float, hit := true) -> float:
	var dist := a.distance_to(b)
	var dur := clampf(dist / TOSS_SPEED, 0.2, 1.1)
	var to := b if hit else a + (b - a) * 1.35
	var sp := Sprite3D.new()
	sp.pixel_size = PFX.DOT
	sp.centered = true
	sp.shaded = false
	sp.double_sided = true
	sp.no_depth_test = true
	sp.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED
	sp.texture_filter = BaseMaterial3D.TEXTURE_FILTER_NEAREST
	sp.render_priority = 127
	sp.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	sp.basis = fx._cam_basis()
	sp.position = a
	sp.visible = false
	var texs := glyph_textures(glyph, tint)
	sp.texture = texs[0]
	fx.scene.add_child(sp)
	fx._sp.append({"node": sp, "name": "toss", "t": -delay, "speed": 1.0, "life": dur * (1.0 if hit else 1.35), "light": "", "power": 0.0,
		"radius": 1.0, "at": a, "arrow": true, "from": a, "to": to, "arc": clampf(dist * TOSS_ARC, 0.35, 1.6) * (1.0 if hit else 1.35),
		"dir": -1, "fade": not hit, "spin": texs, "spin_rate": SPIN_RATE * (1.0 if dist > 2.0 else 0.6)})
	return dur


## 던지는 손 자리(머리 위쪽 — 어깨 위로 든 손)
static func _hand(fx: Node, c: Node) -> Vector3:
	return fx._pos(c) + Vector3(0, 0.35, 0)


## on_item_use: 몸짓·손 소품·날아가는 병·떨어지는 효과, 피해·회복 숫자는 효과가 닿는 순간(vfx._text_delay·_pending_area)
static func on_use(fx: Node, ctx: Dictionary) -> void:
	var scene: Node = fx.scene
	var c: Variant = ctx.get("creature")
	if not scene.views.has(c):
		return
	var verb := str(ctx.get("verb", ""))
	var item := RulesDB.get_entry("item", str(ctx.get("item", "")))
	var g: Node = scene.world["grid"]
	var view: Node = scene.views[c]
	var rig: bool = view.has_method("has_rig") and view.has_rig()
	var col := liquid_color(item)
	var fam := family(item)
	var cell: Variant = ctx.get("cell")
	var tgt: Variant = ctx.get("target")
	if cell is Vector2i and cell != g.cell_of(c):
		view.face_toward(cell)
	elif tgt is Node and tgt != c and scene.views.has(tgt):
		view.face_toward(g.cell_of(tgt))
	match verb:
		"drink", "feed":  # 마시기는 몸짓 없이 소리·효과만(사용자 2026-12-13 — 동작 제거), 먹이기는 병을 내밂
			var at := DRINK_AT if verb == "drink" else FEED_AT
			if verb == "feed":
				_motion(view, "item_feed", Prop.FLASK, col, false, at + 0.25)
			var who: Node = tgt if tgt is Node and scene.views.has(tgt) else c
			fx._later(at, func() -> void: Sfx.play("drink"))
			if not is_heal(item):  # 회복은 vfx._on_heal이 같은 박자에(_text_delay)
				fx._play("buff", fx._foot(who), {"delay": at, "tint": Color(col, 0.9), "light": "heal", "power": 0.4})
			fx._text_delay = maxf(fx._text_delay, at if rig else 0.15)
			fx._hold(who, at if rig else 0.15)
		"coat":
			_motion(view, "item_coat", Prop.VIAL, col, true, COAT_AT + 0.2)
			fx._play("hit_" + (fam if fam != "" else "poison"), fx._pos(c) + Vector3(0, -0.1, 0), {"delay": COAT_AT, "tint": Color(col, 0.85), "light": fam if fam != "" else "poison", "power": 0.4, "scale": 0.6})
			fx._text_delay = maxf(fx._text_delay, COAT_AT)
		"throw", "spread":
			var spread := verb == "spread"
			var rel := THROW_RELEASE if rig else VFX.MONSTER_HIT
			_motion(view, "item_toss" if spread else "item_throw", Prop.POUCH if spread else Prop.FLASK, col, false, rel)
			if not cell is Vector2i:
				return
			var land := V.top(g, cell) + Vector3(0, 0.15, 0)
			var glyph := "pouch" if spread or str(item.get("icon", "")).contains("pouch") else "flask"
			fx._later(rel, func() -> void: Sfx.play("throw"))
			var fly := toss(fx, glyph, col, _hand(fx, c), land, rel)
			var at := rel + fly
			_land(fx, item, fam, col, land, at, spread)
			_hold_map(fx, at)
			fx._text_delay = maxf(fx._text_delay, at)
			for o: Variant in scene.views:
				if o is Node and is_instance_valid(o) and not o.get("dead") and g.distance(g.cell_of(o), cell) <= int(item.get("use", {}).get("throw", {}).get("radius", 1)):
					fx._hold(o, at)


## 떨어진 자리: 반경이 있고 꼬리가 바닥 판이 있으면 바닥 판(주문 범위와 같은 그림), 아니면 튀는 자국. 병은 깨지는 소리.
static func _land(fx: Node, item: Dictionary, fam: String, col: Color, land: Vector3, at: float, spread: bool) -> void:
	if spread:
		fx._later(at, func() -> void: Sfx.play("hit_blunt", {"db": -6.0}))
		fx._play("hit", land, {"delay": at, "tint": Color(0.85, 0.85, 0.8, 0.8)})
		return
	var th: Dictionary = item.get("use", {}).get("throw", {})
	var rad := float(th.get("radius", 1)) + 0.5 if not th.is_empty() else 1.5
	var bomb := str(item.get("id", "")).contains("bomb") or str(item.get("id", "")).contains("grenade")
	var f2 := fam
	if bomb and (f2 == "" or f2 == "arcane"):
		f2 = "thunder"  # 화약·충격탄: 회색 충격파
	fx._later(at, func() -> void:
		Sfx.play("glass_break")
		if f2 != "":
			Sfx.play(Sfx.damage_key(_dtype(f2)), {"db": -2.0})
		if bomb:
			fx.shake(0.05 + 0.01 * rad))
	if f2 != "" and VFX.FLOOR_STYLE.has(f2):
		fx._later(at, func() -> void: fx.area_burst(f2, land, rad))
		fx._pending_area = {"center": land, "rad": rad, "fam": f2, "cd": at}
		if PFX.has("hit_" + f2):
			fx._play("hit_" + f2, land, {"delay": at, "light": f2, "power": 0.7})
	else:
		fx._play("hit_thunder", land, {"delay": at, "tint": Color(col, 0.95), "power": 0.0})
		fx._play("hit_acid", land, {"delay": at + 0.04, "tint": Color(col, 0.7), "scale": 0.8})


## 표면(불·기름·거미줄)은 병이 떨어질 때 보이게: 바뀐 칸 그리기를 그때까지 미룬다
static func _hold_map(fx: Node, at: float) -> void:
	var mv: Variant = fx.scene.get("map_view")
	if mv == null or mv.get("held_ms") == null:
		return
	mv.held_ms = Time.get_ticks_msec() + 5000  # 안전장치: 실제 5초가 지나면 저절로 풀림
	fx._later(at, func() -> void:
		if is_instance_valid(mv):
			mv.held_ms = 0
			mv.refresh()
			fx.sync_surfaces())


## 꼬리 → 소리 피해 종류(Sfx.damage_key)
static func _dtype(fam: String) -> String:
	return {"arcane": "force", "heal": "radiant"}.get(fam, fam)


## 몸짓 + 손 소품: 인형이면 item_* 동작을 틀고 병을 쥐여 주고, off초 뒤 소품을 치운다(던지기는 놓는 순간)
static func _motion(view: Node, anim: String, prop: int, col: Color, left: bool, off: float) -> void:
	if not (view.has_method("has_rig") and view.has_rig()):
		return
	view.play_motion(anim)
	var r: Node = view.get("_rig")
	if r == null or not r.has_method("anims") or not r.get("j") is Dictionary:
		return
	Prop.show(r, prop, col, left)
	view.get_tree().create_timer(off).timeout.connect(func() -> void:
		if is_instance_valid(r):
			Prop.clear(r))


## 던진 무기·물체 공격(vfx._on_attack이 부른다): 돌며 나는 그림, 닿는 데 걸리는 시간을 돌려준다(놓는 박자 포함 — fly는 놓는 순간)
static func thrown_attack(fx: Node, a: Node, t: Node, atk: Dictionary, release: float, hit: bool) -> float:
	var glyph := ""
	var tint := Color.WHITE
	if atk.has("object_art"):
		glyph = object_glyph(str(atk["object_art"]))
	else:
		glyph = weapon_glyph(str(atk.get("weapon_id", "")))
	fx._later(release, func() -> void: Sfx.play("throw"))
	if glyph == "":
		return release + fx._arrow(_hand(fx, a), fx._pos(t), release, hit)
	return release + toss(fx, glyph, tint, _hand(fx, a), fx._pos(t), release, hit)


## 던지기 공격 몸짓(actor_view._on_attack_anim): 무거운 물체는 두 손으로 머리 위에서
static func throw_anim(atk: Dictionary) -> String:
	return "item_heave" if float(atk.get("object_kg", 0.0)) >= HEAVY_KG else "item_throw"
