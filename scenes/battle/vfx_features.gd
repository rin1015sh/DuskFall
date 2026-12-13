extends RefCounted
## 클래스 기능 사용 효과(2026-12-13 — 효과·동작 빈 곳 채우기 3단계). EventBus.on_feature_use를 vfx가 넘겨준다:
##   start(스크립트 전) = 효과 숫자·상태 글을 몸짓 박자에 맞추게(vfx._text_delay·범위면 _pending_area),
##   done(스크립트 뒤, ok) = 몸짓 + 효과. 기능이 공격·주문을 일으켰으면(그 신호가 이미 동작·효과를 틀었다 — covered) 몸짓은 건너뛰고 겹치지 않게 한다.
## 갈래(THEMES)는 데이터로 고른다: 기능 fx.theme > 문양 glyph(GLYPH_THEME — 단축 막대 아이콘 문양). fx.family(원소 꼬리)·fx.area(둘레 반지름 칸)도 데이터.
## 클래스·기능 이름은 코드에 적지 않는다(룰북 1단계 클래스 확장 원칙) — 새 기능은 glyph만 있어도 효과가 나온다.

const VFX := preload("res://scenes/battle/vfx.gd")
const V := preload("res://scenes/battle/view3d.gd")
const PFX := preload("res://scenes/battle/pixel_fx.gd")

## 갈래 → 효과: fx = pixel_fx 그림(at 대상·자신), anim = 인형 동작, family = 기본 원소 꼬리(빛 색·맞음 효과), tint = 색 입힘, area = 기본 둘레 반지름
const THEMES := {
	"heal": {"fx": "heal", "family": "heal", "anim": "cast"},
	"buff": {"fx": "buff", "family": "holy", "anim": "cast"},
	"guard": {"fx": "buff", "family": "cold", "anim": "wa_set_stance", "tint": Color(0.75, 0.85, 1.0)},
	"rage": {"fx": "buff", "family": "fire", "anim": "wa_gather_strength", "tint": Color(1.0, 0.4, 0.3), "shake": 0.04},
	"surge": {"fx": "buff", "family": "radiant", "anim": "wa_gather_strength", "tint": Color(1.0, 0.85, 0.45), "shake": 0.03},
	"song": {"fx": "charm", "family": "radiant", "anim": "cast", "tint": Color(1.0, 0.85, 0.55)},
	"sense": {"fx": "buff", "family": "cold", "anim": "cast", "tint": Color(0.7, 0.85, 1.0)},
	"shadow": {"fx": "hit_necrotic", "family": "necrotic", "anim": "cast", "tint": Color(0.55, 0.5, 0.65, 0.9), "self": true},
	"arcane": {"fx": "hit_arcane", "family": "arcane", "anim": "cast"},
	"nature": {"fx": "hit_poison", "family": "poison", "anim": "cast_point", "tint": Color(0.7, 1.0, 0.6)},
	"poof": {"fx": "hit_thunder", "family": "thunder", "anim": "cast", "tint": Color(0.85, 0.85, 0.8, 0.9), "scale": 1.4, "shake": 0.03},
	"move": {"fx": "hit_thunder", "family": "thunder", "anim": "", "tint": Color(0.85, 0.9, 1.0, 0.75), "self": true},
	"fear": {"fx": "hex", "family": "necrotic", "anim": "cast_point"},
	"turn": {"fx": "hex", "family": "radiant", "anim": "cast", "area": 6.0},
	"charm": {"fx": "charm", "family": "arcane", "anim": "cast_point"},
	"mark": {"fx": "hex", "family": "necrotic", "anim": "cast_point"},
	"shout": {"fx": "hex", "family": "thunder", "anim": "wa_m_rally", "area": 1.5, "shake": 0.03},
	"strike": {"fx": "blunt", "family": "thunder", "anim": "attack_blunt"},
	"bolt": {"fx": "bolt", "family": "radiant", "anim": "cast_point"},
	"burst": {"fx": "hit", "family": "arcane", "anim": "cast_point"},
	"cone": {"fx": "cone", "family": "radiant", "anim": "cast_point", "area": 3.0},
	"weapon": {"fx": "buff", "family": "radiant", "anim": "wa_gather_strength"},
	"sun": {"fx": "buff", "family": "radiant", "anim": "cast", "area": 6.0, "shake": 0.04},
}
## 문양 → 갈래(문양 목록은 scenes/ui/action_icons.gd)
const GLYPH_THEME := {
	"heart": "heal", "heart_plus": "heal", "hand": "heal", "moon": "heal", "breath": "cone",
	"burst": "burst", "waves": "burst", "eye": "sense", "eye_slash": "shadow", "mask": "shadow",
	"fist": "strike", "axe": "strike", "sweep": "strike", "shove": "strike", "throw": "strike", "bow": "strike",
	"arrow": "bolt", "bolt": "bolt", "flame": "weapon", "sword": "weapon", "leaf": "nature", "vine": "nature", "cloud": "nature",
	"note": "song", "paw": "poof", "run": "move", "wind": "move", "swap": "move",
	"rune": "arcane", "sparkle": "arcane", "star": "arcane", "book": "arcane", "spiral": "charm", "shield": "guard",
	"skull": "fear", "skull_rays": "turn", "sun": "sun", "surge": "surge", "target": "mark", "voice": "shout",
}
const MOVE_TILES := 1.5  # 이만큼 넘게 자리가 바뀌면 순간 이동(떠난 자리·닿은 자리 둘 다)


## 기능 데이터 → {theme, family, area}(fx > glyph > 기본 buff)
static func look(f: Dictionary) -> Dictionary:
	var fx: Dictionary = f.get("fx", {})
	var theme := str(fx.get("theme", GLYPH_THEME.get(str(f.get("glyph", "")), "buff")))
	if not THEMES.has(theme):
		theme = "buff"
	var t: Dictionary = THEMES[theme]
	return {"theme": theme, "family": str(fx.get("family", t["family"])), "area": float(fx.get("area", t.get("area", 0.0)))}


## 효과 그림 이름(꼬리를 따르는 것: hit → hit_<꼬리>, bolt → bolt_<꼬리>)
static func effect_name(theme: String, fam: String) -> String:
	var n := str(THEMES[theme]["fx"])
	if n in ["hit", "bolt"]:
		var k := fam if fam in VFX.FLOOR_STYLE else "arcane"
		return n + "_" + ("acid" if k == "poison" and n == "bolt" else k)
	return n


static func _floor_fam(fam: String) -> String:
	return fam if VFX.FLOOR_STYLE.has(fam) else ("radiant" if fam == "holy" else "arcane")


static func on_use(fx: Node, ctx: Dictionary) -> void:
	var scene: Node = fx.scene
	var c: Variant = ctx.get("creature")
	if not scene.views.has(c):
		return
	var f: Dictionary = ctx.get("feature", {})
	var lk := look(f)
	var view: Node = scene.views[c]
	var rig: bool = view.has_method("has_rig") and view.has_rig()
	var cd: float = VFX.CAST_RELEASE if rig else VFX.MONSTER_HIT
	if str(ctx.get("phase", "")) == "start":
		fx._feat = {"c": c, "covered": false, "from": fx._foot(c)}
		fx._text_delay = maxf(fx._text_delay, cd)
		if float(lk["area"]) > 0.0 and lk["theme"] != "cone":
			fx._pending_area = {"center": fx._foot(c), "rad": float(lk["area"]) + 0.5, "fam": _floor_fam(lk["family"]), "cd": cd}
		return
	var st: Dictionary = fx._feat
	fx._feat = {}
	if not ctx.get("ok", false) or st.get("c") != c:
		return
	var theme: String = lk["theme"]
	var t: Dictionary = THEMES[theme]
	var fam: String = lk["family"]
	var g: Node = scene.world["grid"]
	var tgt: Variant = ctx.get("target")
	var tc: Variant = null  # 대상 생물
	var aim: Vector3 = fx._foot(c)
	if tgt is Node and scene.views.has(tgt):
		tc = tgt
		aim = fx._foot(tgt)
	elif tgt is Vector2i:
		tc = g.creature_at(tgt)
		aim = fx._foot(tc) if scene.views.has(tc) else V.top(g, tgt)
	if tc != null and tc != c and scene.views.has(tc):
		view.face_toward(g.cell_of(tc))
	elif tgt is Vector2i and tgt != g.cell_of(c):
		view.face_toward(tgt)
	var covered: bool = st.get("covered", false)
	var anim := str(t["anim"])
	if anim == "cast" and (tc != null and tc != c):
		anim = "cast_point"
	if not covered and rig and anim != "" and view._has_anim(anim):
		view.play_motion(anim)
	if covered and theme in ["strike", "bolt", "burst"]:
		return  # 공격·주문 신호가 이미 휘두름·탄·맞음을 그렸다
	var opts := {"delay": cd, "light": fam, "power": 0.6}
	if t.has("tint"):
		opts["tint"] = t["tint"]
	if t.has("scale"):
		opts["scale"] = t["scale"]
	var at: Vector3 = fx._foot(c) if t.get("self", false) or (tc == null and not tgt is Vector2i) else aim
	var name := effect_name(theme, fam)
	match theme:
		"move":
			var from: Vector3 = st.get("from", fx._foot(c))
			var moved := Vector2(from.x - fx._foot(c).x, from.z - fx._foot(c).z).length() > MOVE_TILES
			if moved:  # 순간 이동: 떠난 자리·닿은 자리
				fx._play("hit_arcane", from, {"light": "arcane", "power": 0.5})
				fx._play("hit_arcane", fx._foot(c), {"delay": 0.08, "light": "arcane", "power": 0.6})
			else:
				fx._play(name, fx._foot(c), opts)
			return
		"bolt":
			if tc != null and tc != c:
				var fly: float = fx._bolt(name, fx._pos(c), fx._pos(tc), cd)
				fx._play(effect_name("burst", fam), fx._foot(tc), {"delay": cd + fly, "light": fam, "power": 0.7})
				fx._text_delay = maxf(fx._text_delay, cd + fly)
				fx._hold(tc, cd + fly)
			return
		"cone":
			var o: Vector3 = fx._foot(c)
			var dv := Vector2(aim.x - o.x, aim.z - o.z)
			dv = Vector2.RIGHT if dv.length() < 0.01 else dv.normalized()
			var f2 := _floor_fam(fam)
			fx._later(cd, func() -> void: fx.area_burst(f2, o, float(lk["area"]) + 0.5, 1, dv))
			return
	if PFX.has(name):
		fx._play(name, at, opts)
	if float(lk["area"]) > 0.0:
		var f2 := _floor_fam(fam)
		var o2: Vector3 = fx._foot(c)
		var rad := float(lk["area"]) + 0.5
		fx._later(cd, func() -> void:
			Sfx.play(Sfx.damage_key({"arcane": "force", "holy": "radiant", "heal": "radiant"}.get(f2, f2)), {"db": -2.0})
			fx.area_burst(f2, o2, rad))
	elif tc != null and tc != c and scene.views.has(tc) and theme in ["heal", "buff", "song", "guard", "weapon"]:
		fx._play("motes_" + _floor_fam(fam) if PFX.has("motes_" + _floor_fam(fam)) else "buff", fx._foot(c), {"delay": 0.0, "max_life": cd + 0.2})
	if t.has("shake"):
		fx._later(cd, func() -> void: fx.shake(float(t["shake"])))
	if tc != null:
		fx._hold(tc, cd)
