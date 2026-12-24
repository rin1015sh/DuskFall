extends RefCounted
## 피해 없는 주문 효과(효과·동작 빈 곳 채우기 5단계, 2026-12-13) — vfx._spell_fx가 shield·buff·hex·charm 주문을 여기로 넘긴다.
## 고르는 순서: 효과 종류(순간 이동 → 사라짐·나타남 연기, 표면·구름 → 그 표면 색 바닥 고리, 빛 → 광휘 번쩍) > 학파(8개 — 색·번쩍 그림·시전자 발밑 빛).
## 여러 대상 주문은 고른 대상마다(시전 신호 targets). 범위가 있는 주문은 대상 하나에 번쩍 대신 범위 바닥 고리(규칙 범위 반지름 + 0.5칸). 걸린 상태 고리(vfx_status)는 따로 뜬다.
## 주문 데이터 fx {school, family}로 학파 모양·바닥 색을 바꿀 수 있다(학파와 어울리지 않는 주문용).

const VFX := preload("res://scenes/battle/vfx.gd")
const V := preload("res://scenes/battle/view3d.gd")

## 학파 → 대상 번쩍 그림(편한 주문 fx·해로운 주문 foe), 색, 시전자 발밑 빛(st_glow_*), 바닥 고리 꼬리(vVFX.FLOOR_STYLE)
const SCHOOL := {
	"abjuration": {"fx": "shield", "foe": "hex", "tint": Color(0.75, 0.88, 1.0), "glow": "st_glow_cold", "floor": "cold", "light": "cold"},
	"conjuration": {"fx": "hit_arcane", "foe": "hit_arcane", "tint": Color(0.85, 0.75, 1.0), "glow": "st_glow_arcane", "floor": "arcane", "light": "arcane"},
	"divination": {"fx": "buff", "foe": "hex", "tint": Color(1.0, 0.9, 0.55), "glow": "st_glow_holy", "floor": "radiant", "light": "radiant"},
	"enchantment": {"fx": "charm", "foe": "charm", "tint": Color(1.0, 0.7, 0.85), "glow": "st_glow_arcane", "glow_tint": Color(1.0, 0.7, 0.85), "floor": "arcane", "light": "arcane"},
	"evocation": {"fx": "buff", "foe": "hit_radiant", "tint": Color(1.0, 0.97, 0.85), "glow": "st_glow_holy", "floor": "radiant", "light": "radiant"},
	"illusion": {"fx": "charm", "foe": "charm", "tint": Color(0.78, 0.68, 1.0, 0.85), "glow": "st_glow_arcane", "floor": "arcane", "light": "arcane"},
	"necromancy": {"fx": "hex", "foe": "hex", "tint": Color(0.8, 0.95, 0.75), "glow": "st_glow_shadow", "floor": "necrotic", "light": "necrotic"},
	"transmutation": {"fx": "buff", "foe": "hex", "tint": Color(0.85, 1.0, 0.65), "glow": "st_glow_nature", "floor": "poison", "light": "poison"},
}
const DEFAULT_SCHOOL := "evocation"
## 만드는 표면·구름 → 바닥 고리 꼬리(없으면 학파 바닥)
const SURFACE_FLOOR := {
	"web": "thunder", "fog": "thunder", "vines": "poison", "thorns": "poison", "overgrowth": "poison", "grease": "acid",
	"stinking_cloud": "poison", "magical_darkness": "necrotic", "ice": "cold", "sleet": "cold", "water": "cold", "fire": "fire",
}
const WARP_TINT := Color(0.85, 0.85, 0.95, 0.9)
const STEP_UP := 50.0  # vfx._pos가 발에서 올린 화면 px


## 주문 → {kind: warp/cloud/light/area/foe/ally, school, fx, tint, floor, glow} — 피해·회복이 없는 주문만 부른다
static func look(sp: Dictionary) -> Dictionary:
	var types := {}
	var surface := ""
	var stack: Array = [sp.get("effects", {})]
	while not stack.is_empty():
		var e: Variant = stack.pop_back()
		if e is Dictionary:
			var t := str((e as Dictionary).get("type", ""))
			types[t] = true
			if t in ["create_surface", "create_cloud"] and surface == "":
				surface = str(e.get("id", ""))
			for v: Variant in (e as Dictionary).values():
				stack.append(v)
		elif e is Array:
			stack.append_array(e)
	var fx: Dictionary = sp.get("fx", {}) if sp.get("fx") is Dictionary else {}
	var school := str(fx.get("school", sp.get("school", DEFAULT_SCHOOL)))
	if not SCHOOL.has(school):
		school = DEFAULT_SCHOOL
	var s: Dictionary = SCHOOL[school]
	var floor := str(fx.get("family", SURFACE_FLOOR.get(surface, s["floor"])))
	var area: Dictionary = sp.get("area") if sp.get("area") is Dictionary else {}
	var check := str(sp.get("effects", {}).get("check", {}).get("type", "")) if sp.get("effects") is Dictionary else ""
	var kind := "ally"
	if types.has("teleport"):
		kind = "warp"
	elif surface != "":
		kind = "cloud"
	elif str(area.get("shape", "")) != "":
		kind = "area"
	elif types.has("light"):
		kind = "light"
	elif check == "save" or check == "attack":
		kind = "foe"
	var name := str(s["foe"] if kind == "foe" else s["fx"])
	if kind == "light":
		name = "hit_radiant"
	return {"kind": kind, "school": school, "fx": name, "tint": s["tint"], "floor": floor, "glow": s["glow"],
		"glow_tint": s.get("glow_tint", Color.WHITE), "light": s["light"]}


## 시전자 발밑 빛 — 손을 든 순간(cd)부터 잠깐
static func cast_glow(fx: Node, caster: Node, sp: Dictionary, cd: float) -> void:
	if not fx.scene.views.has(caster):
		return
	var lk := look(sp)
	fx._play(str(lk["glow"]), fx._body(caster), {"delay": maxf(cd - 0.15, 0.0), "max_life": 0.9, "tint": lk["glow_tint"], "light": lk["light"], "power": 0.35})


## 효과 — vfx._spell_fx에서 손을 든 순간(cd)에 불린다. from = 시전 신호 때 시전자 몸 가운데, foot = 조준 대상 발(없으면 조준 칸 바닥)
static func play(fx: Node, ctx: Dictionary, sp: Dictionary, from: Vector3, foot: Vector3) -> void:
	var lk := look(sp)
	var caster: Node = ctx.get("caster")
	var aim: Variant = ctx.get("aim")
	var g: Node = fx.scene.world["grid"]
	var area: Dictionary = sp.get("area") if sp.get("area") is Dictionary else {}
	var r := float(area.get("radius_tiles", area.get("size_tiles", area.get("length_tiles", 1))))
	match str(lk["kind"]):
		"warp":
			# 떠난 자리에 연기, 잠깐 뒤 도착한 자리에 연기(규칙은 이미 옮겼다 — 지금 발 자리)
			var gone := from - Vector3(0, STEP_UP / V.STEP_PX, 0)
			fx._play("hit_thunder", gone, {"tint": WARP_TINT, "scale": 1.2})
			var dest: Vector3 = fx._foot(caster) if fx.scene.views.has(caster) else foot
			fx._play("hit_arcane", dest, {"delay": 0.18, "tint": Color(lk["tint"], 0.9), "light": lk["light"], "power": 0.5})
		"cloud", "area":
			var center: Vector3 = V.top(g, aim) if aim is Vector2i else foot
			if str(area.get("shape", "")) == "emanation" or str(sp.get("range", {}).get("type", "")) == "self":
				center = fx._foot(caster) if fx.scene.views.has(caster) else center
			if VFX.FLOOR_STYLE.has(lk["floor"]):
				fx.area_burst(str(lk["floor"]), center, maxf(r, 1.0) + 0.5)
		_:
			# 여러 대상 주문(축복·쌍둥이 등): 고른 대상마다 — 하나씩 살짝 늦게(0.08초). 없으면 조준 대상 발
			var spots: Array = []
			for t: Variant in ctx.get("targets", []):
				if t is Node and fx.scene.views.has(t):
					spots.append(fx._foot(t))
			if spots.is_empty():
				spots = [foot]
			for i in spots.size():
				fx._play(str(lk["fx"]), spots[i], {"delay": 0.08 * i, "tint": lk["tint"], "light": lk["light"], "power": 0.5 if i == 0 else 0.25, "max_life": 1.6})
