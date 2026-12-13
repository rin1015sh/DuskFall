extends RefCounted
## 몬스터 내성 행동 효과(2026-12-13 — vfx.gd가 800줄을 넘어 떼어 냄). EventBus.on_monster_action(판정 전)을 vfx가 넘겨준다.
## 모양은 데이터로 고른다(새 데이터 키 없음):
##   area 원뿔·선 = 숨결 — 몬스터(큰 몬스터는 차지한 칸 가운데 — 규칙 origin)에서 대상 쪽으로 주문과 같은 바닥 판(vfx.area_burst),
##   area 구 = 대상 칸 둘레에 터짐(지옥불·번개 폭풍), area 없음·사거리 2칸 이하 = 꼬리·손 휘두르기(claw 자국 + 원소 맞음),
##   그 중 최대 HP를 깎는 것(reduce_hp_max) = 흡수(대상에서 몬스터로 거슬러 오는 탄), 사거리 3칸↑ = 탄(피해 없으면 거미줄 — 회색 탄).
## 몸짓: 네발 짐승 인형은 숨결 breath(beast_rig — 들이켜 젖혔다 내뿜음), 사람 인형은 한 방향 cast_point·구 cast, 휘두르기는 attack_slash,
## 탄은 attack_ranged. 피해 숫자·피격은 효과가 그 대상에 닿을 때(vfx._pending_area·_text_delay — 주문과 같은 장치).

const VFX := preload("res://scenes/battle/vfx.gd")
const V := preload("res://scenes/battle/view3d.gd")
const BREATH_RELEASE := 0.38  # beast_rig breath에서 목을 앞으로 뻗어 내뿜는 순간(초)


## 행동 → {kind: cone·line·sphere·swing·drain·bolt, family: 피해 꼬리(vfx.FAMILY, 피해 없으면 thunder — 회색)}
static func look(a: Dictionary) -> Dictionary:
	var dtype := ""
	var drain := false
	for e: Dictionary in a.get("fail", []):
		if str(e.get("type", "")) == "damage" and dtype == "":
			dtype = str(e.get("damage_type", ""))
		if e.get("reduce_hp_max", false):
			drain = true
	var fam: String = VFX.FAMILY.get(dtype, "thunder" if dtype == "" else "arcane")
	if a.get("area") is Dictionary:
		var shape := str(a["area"].get("shape", ""))
		return {"kind": shape if shape in ["cone", "line"] else "sphere", "family": fam}
	var rng: Variant = a.get("range_tiles", 1)
	var reach: int = int(rng) if typeof(rng) != TYPE_ARRAY else int(rng[0])
	if drain:
		return {"kind": "drain", "family": fam}
	return {"kind": "swing" if reach <= 2 else "bolt", "family": fam}


static func on_action(fx: Node, ctx: Dictionary) -> void:
	var scene: Node = fx.scene
	var m: Variant = ctx.get("monster")
	var t: Variant = ctx.get("target")
	if not scene.views.has(m):
		return
	var a: Dictionary = ctx.get("action", {})
	var g: Node = scene.world["grid"]
	var view: Node = scene.views[m]
	var d := look(a)
	var fam: String = d["family"]
	var kind: String = d["kind"]
	if t is Node and scene.views.has(t):
		view.face_toward(g.cell_of(t))
	var rig: bool = view.has_method("has_rig") and view.has_rig()
	var breath: bool = rig and view._has_anim("breath")
	var cd := VFX.MONSTER_HIT
	match kind:
		"cone", "line":
			if breath:
				view.play_motion("breath")
				cd = BREATH_RELEASE
			elif rig:
				view.play_motion("cast_point")
				cd = VFX.CAST_RELEASE
		"sphere":
			if rig:
				view.play_motion("cast")
				cd = VFX.CAST_RELEASE
		"swing":
			if rig:
				view.play_motion("attack_slash")
				cd = VFX.SWING_HIT
		"drain":
			if rig:
				view.play_motion("cast_point")
				cd = VFX.CAST_RELEASE
		"bolt":
			if rig:
				view.play_motion("attack_ranged")
				cd = VFX.SHOT_RELEASE
	if not rig and t is Node and scene.views.has(t):
		view.nudge(fx._foot(t) - fx._foot(m), 0.28, 0.08, 0.2)  # 한 장 그림: 대상 쪽으로 내딛기
	var ar: Dictionary = a.get("area") if a.get("area") is Dictionary else {}
	match kind:
		"cone", "line":
			var oc: Vector2i = ctx.get("origin", g.cell_of(m))
			var o := V.pos(oc, 0.0)
			o.y = fx._foot(m).y
			var aim: Vector3 = fx._foot(t) if scene.views.has(t) else o + Vector3(1, 0, 0)
			var dv := Vector2(aim.x - o.x, aim.z - o.z)
			dv = Vector2.RIGHT if dv.length() < 0.01 else dv.normalized()
			var rad := float(ar.get("length_tiles", 1)) + 0.5
			var f2: String = fam if VFX.FLOOR_STYLE.has(fam) else "arcane"
			fx._later(cd, func() -> void:
				Sfx.play(Sfx.damage_key(f2), {"db": 2.0})
				fx.area_burst(f2, o, rad, 1 if kind == "cone" else 2, dv, float(ar.get("width_tiles", 1)) * 0.5)
				if rad >= 6.0:
					fx.shake(0.06))
			_pend(fx, o, rad, f2, cd)
		"sphere":
			var center: Vector3 = V.top(g, g.cell_of(t)) if t is Node else fx._foot(m)
			var rad := float(ar.get("radius_tiles", 1)) + 0.5
			var f2: String = fam if VFX.FLOOR_STYLE.has(fam) else "arcane"
			fx._later(cd, func() -> void:
				Sfx.play(Sfx.damage_key(f2), {"db": 2.0})
				fx.area_burst(f2, center, rad)
				fx.shake(0.04 + 0.01 * rad))
			_pend(fx, center, rad, f2, cd)
		"swing":
			if scene.views.has(t):
				fx._play("claw", fx._foot(t), {"flip": fx._faces_left(m, t), "delay": cd})
				fx._play("hit_" + fam, fx._foot(t), {"delay": cd + 0.05, "light": fam, "power": 0.8})
				scene.views[t].nudge(fx._foot(t) - fx._foot(m), 0.12, 0.05, 0.2, cd)
			fx._text_delay = maxf(fx._text_delay, cd)
		"drain":
			if scene.views.has(t):
				fx._play("hit_" + fam, fx._foot(t), {"delay": cd, "light": fam, "power": 0.8})
				fx._bolt("bolt_" + fam, fx._pos(t), fx._pos(m), cd + 0.15)  # 생명이 몬스터 쪽으로 빨려 감
			fx._text_delay = maxf(fx._text_delay, cd)
		"bolt":
			if scene.views.has(t):
				var fly: float = fx._bolt("bolt_" + ("acid" if fam == "poison" else fam), fx._pos(m), fx._pos(t), cd)
				fx._play("hit_" + fam, fx._foot(t), {"delay": cd + fly, "light": fam, "power": 0.6})
				fx._text_delay = maxf(fx._text_delay, cd + fly)


## 피해 숫자·피격을 고리가 대상에 닿을 때까지 미루게(vfx._delay_for — 주문 범위와 같은 장치)
static func _pend(fx: Node, center: Vector3, rad: float, fam: String, cd: float) -> void:
	fx._pending_area = {"center": center, "rad": rad, "fam": fam, "cd": cd}
	fx._text_delay = maxf(fx._text_delay, cd)
