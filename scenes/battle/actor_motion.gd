extends RefCounted
## 인형 동작 고르기(2026-12-23 캐릭터 개편 — actor_view에서 떼어 냄). 규칙 결과(판정 신호·상태)를 받아 알맞은 동작 이름만 정한다 — 규칙 판단·시간은 바꾸지 않는다.
##   이동: 실제로 움직인 빠르기로 걷기·달리기를 고르고 재생 속도를 보폭에 맞춘다(발이 미끄러지지 않게)
##   공격: 무기 종류마다(도끼·단검·맨손·할퀴기·석궁·투석), 두 번째 공격은 되베기 · 시전: 갈래마다 · 피격: 세기·종류·방향마다 · 쓰러짐: 맞은 모양대로
##   상태: 넘어짐·기절·공포·중독이면 서 있는 자세가 바뀐다. 동작 데이터 = tools/base_motions.py

const GAITS := ["walk", "run", "sneak", "walk_carry"]
const RUN_FROM := 3.0  # 이 빠르기(칸/초, 보통 체형)부터 달린다
const WALK_BELOW := 2.4
## 맞을 때 끊어도 되는 동작(공격·시전 중에는 피격 동작으로 끊지 않는다)
const CALM := ["idle", "walk", "run", "sneak", "sneak_idle", "stop", "weary", "stunned", "frightened"]
## 피해 종류 → 피격 몸짓
const HIT_BY_TYPE := {"lightning": "hit_shock", "fire": "hit_burn", "cold": "hit_chill", "poison": "hit_retch", "acid": "hit_burn", "necrotic": "hit_retch",
	"psychic": "hit_mind", "thunder": "hit_heavy", "force": "hit_heavy"}
const HEAVY := 0.25  # 최대 HP의 이만큼 넘게 잃으면 크게 휘청
const FLY := 0.5  # 이만큼 넘는 한 방에 쓰러지면 날아간다
const EQUIP_SWAP := 0.24  # 무기 바꿔 들기에서 그림이 바뀌는 순간(equip 동작)
## 상태 → 서 있는 자세(위가 먼저)
const STATE_POSE := [["prone", ["prone"]], ["stunned", ["stunned", "incapacitated", "hypnotized", "dazed"]], ["frightened", ["frightened", "abjured", "phantasm"]],
	["weary", ["poisoned", "bleeding", "enfeebled", "contagion_poisoned", "pit_fiend_poison", "infernal_wound", "winded"]]]
const FROZEN := ["paralyzed", "petrified", "frozen"]  # 굳음: 지금 자세 그대로 멈춘다
const SLEEP := ["asleep", "unconscious"]
## 무기 모양 → 공격 동작(없으면 cutout_looks motion)
const BY_SHAPE := {"axe": "attack_chop", "dagger": "attack_stab"}


static func is_calm(rig: Node) -> bool:
	return rig != null and rig.anim in CALM


static func lying(rig: Node) -> bool:
	return rig != null and str(rig.anim).begins_with("down")


# ---------- 이동 ----------

## 한 걸음 고리(length)에 나아가는 거리(칸, 보통 체형) — 디딘 발이 지나가는 거리에서 셈. 다리 길이·생물 크기에 비례
const STRIDE := {"walk": 1.27, "run": 2.57, "sneak": 1.1, "walk_carry": 1.27}


static func leg_scale(rig: Node) -> float:
	return (rig._d("leg", 24) / 24.0 * rig._k()) if rig.has_method("_k") and not rig.get("dims").is_empty() else 1.0


## 이번 프레임에 간 거리로 걸음 고르기·재생 속도. v = actor_view
static func gait(v: Node3D, moved: float, delta: float) -> void:
	if v._rig == null or delta <= 0.0:
		return
	var now := moved / delta
	v._move_speed = now if v._move_speed <= 0.0 else lerpf(v._move_speed, now, clampf(delta * 14.0, 0.0, 1.0))
	if v._rig.anim in GAITS and "rate" in v._rig:
		v._rig.rate = rate_for(v._rig, str(v._rig.anim), v._move_speed)


static func gait_name(v: Node3D) -> String:
	var rig: Node = v._rig
	if not rig.has_method("has_anim") or not rig.has_anim("run"):
		return "walk"
	if bool(v.creature.get("sneaking")):
		return "sneak"
	if rig.has_meta("hauling"):
		return "walk_carry"
	var k := maxf(leg_scale(rig), 0.4)
	var lim := (WALK_BELOW if rig.anim == "run" else RUN_FROM) * k
	return "run" if v._move_speed > lim else "walk"


static func rate_for(rig: Node, name: String, speed: float) -> float:
	var a: Dictionary = rig.anims().get(name, {}) if rig.has_method("anims") else {}
	var length := float(a.get("length", 0.8))
	return clampf(speed * length / (float(STRIDE.get(name, 1.27)) * maxf(leg_scale(rig), 0.3)), 0.6, 3.0)


# ---------- 상태 ----------

## 지금 상태에 맞는 서 있는 자세("" = 보통)
static func state_pose(c: Node) -> String:
	for e: Array in STATE_POSE:
		for id: String in e[1]:
			if c.has_condition(id):
				return e[0]
	return ""


static func is_frozen(c: Node) -> bool:
	return FROZEN.any(func(id: String) -> bool: return c.has_condition(id))


static func is_asleep(c: Node) -> bool:
	return SLEEP.any(func(id: String) -> bool: return c.has_condition(id))


# ---------- 공격 ----------

static func attack_name(v: Node3D, atk: Dictionary) -> String:
	var rig: Node = v._rig
	var w: Dictionary = rig.look.get("weapon", {}) if rig.get("look") is Dictionary else {}
	var shape := str(w.get("shape", ""))
	if str(atk.get("kind", "melee")) == "ranged":
		var shot: String = {"crossbow": "attack_crossbow", "sling": "attack_sling"}.get(shape, "attack_ranged")
		return shot if v._has_anim(shot) else "attack_ranged"
	var name := str(BY_SHAPE.get(shape, ""))
	if w.is_empty():
		name = "attack_claw" if v.creature.has_meta("monster") else "attack_unarmed"
	if name == "" or not v._has_anim(name):
		var motion := str(w.get("motion", ""))
		if motion == "":
			motion = preload("res://scenes/battle/vfx.gd").melee_style(atk, v.creature).replace("claw", "slash")
		name = "attack_" + motion
	# 곧바로 이어지는 공격은 다른 몸짓으로(되베기·차기) — 같은 그림이 되풀이되지 않게
	var now := Time.get_ticks_msec()
	var again: bool = now - int(v._last_attack_ms) < 2500 and v._last_attack == name
	v._last_attack_ms = now
	var alt: String = {"attack_slash": "attack_slash_b", "attack_unarmed": "attack_kick"}.get(name, "")
	if again and alt != "" and v._has_anim(alt):
		name = alt
	v._last_attack = name
	return name if v._has_anim(name) else "attack_melee"


# ---------- 시전 ----------

const CAST_HEX := ["enchantment", "illusion", "necromancy"]


static func cast_name(v: Node3D, sp: Dictionary) -> String:
	var lk: Dictionary = preload("res://scenes/battle/vfx.gd").spell_look(sp) if not sp.is_empty() else {}
	var kind := str(lk.get("kind", ""))
	var school := str(sp.get("school", ""))
	var name := "cast"
	if kind in ["cone", "line"]:
		name = "cast_sweep"
	elif kind in ["bolt", "hit"]:
		name = "cast_hex" if school in CAST_HEX and kind == "hit" else "cast_point"
	elif kind == "heal" or str(lk.get("element", "")) in ["radiant", "heal"]:
		name = "cast_raise"
	elif school == "abjuration" or kind in ["buff", "ward", "shield"]:
		name = "cast_ward"
	elif school in CAST_HEX:
		name = "cast_hex"
	elif kind == "area":  # 피해 주문의 구·원기둥·둘레
		name = "cast_slam"
	return name if v._has_anim(name) else ("cast_point" if name in ["cast_sweep", "cast_hex"] and v._has_anim("cast_point") else "cast")


## 주문을 쥔 손의 세계 자리(그림 판 위): 인형 손을 창 화소로 비춰 발에서 잰다. 인형이 아니면 몸 가운데
static func hand_at(v: Node3D, sd := "r") -> Vector3:
	var rig: Variant = v.get("_rig")
	var foot := v.global_position + Vector3(0, float(int(v.creature.altitude)), 0)
	if rig == null or not rig.has_method("canvas_px") or rig.get("j") == null or not rig.j.has("hand_" + sd) or rig.get("cam") == null:
		return foot + Vector3(0, 0.9, 0)
	var p: Vector3 = rig._rel(rig.cam).affine_inverse() * rig._rel(rig.j["hand_" + sd]).origin
	var up: float = p.y + float(rig.canvas_px().y) * 0.5 - rig.foot_px()
	var cam: Camera3D = v.get_viewport().get_camera_3d()
	var b := cam.global_transform.basis if cam != null else Basis.IDENTITY
	return foot + (b.x * p.x + b.y * up) * float(v.sprite.pixel_size)


# ---------- 피격·쓰러짐 ----------

## 때린 쪽이 화면에서 어디인가: [등을 맞았나, 왼쪽에서 왔으면 -1 · 오른쪽 1 · 모름 0]
static func hit_side(v: Node3D, info: Dictionary) -> Array:
	var a: Variant = (info.get("opts", {}) as Dictionary).get("attacker")
	if not a is Node or a == v.creature or v.grid == null:
		return [false, 0]
	var d: Vector2i = v.grid.cell_of(a) - v.grid.cell_of(v.creature)
	if d == Vector2i.ZERO:
		return [false, 0]
	var f := Vector2(preload("res://scenes/battle/facing8.gd").dir(v.facing)).normalized()
	return [f.dot(Vector2(d).normalized()) < -0.35, signi(d.x)]


static func main_type(info: Dictionary) -> String:
	var best := ""
	var most := 0
	var bt: Dictionary = (info.get("result", {}) as Dictionary).get("by_type", {})
	for t: String in bt:
		if int(bt[t]) > most:
			most = int(bt[t])
			best = t
	return best


static func hit_name(v: Node3D, info: Dictionary) -> String:
	var share := float(info.get("amount", 0)) / maxf(float(v.creature.hp_max), 1.0)
	var name: String = HIT_BY_TYPE.get(main_type(info), "")
	if bool((info.get("opts", {}) as Dictionary).get("crit", false)):
		name = "hit_crit"
	elif name == "":
		name = "hit_heavy" if share >= HEAVY else ("hit_back" if hit_side(v, info)[0] else "hit")
	return name if v._has_anim(name) else "hit"


## 쓰러지는 모양: 큰 한 방·치명타 = 날아감, 등을 맞음 = 앞으로, 지속 피해·작은 상처 = 무릎부터, 그 밖엔 뒤로
static func down_name(v: Node3D, info: Dictionary) -> String:
	var name := "down"
	if not info.is_empty():
		var o: Dictionary = info.get("opts", {})
		var share := float(info.get("amount", 0)) / maxf(float(v.creature.hp_max), 1.0)
		var type := main_type(info)
		if bool(o.get("crit", false)) or share >= FLY or type in ["thunder", "force"]:
			name = "down_fly"
		elif hit_side(v, info)[0]:
			name = "down_fwd"
		elif not o.get("attacker") is Node or type in ["poison", "necrotic", "psychic", "cold"]:
			name = "down_kneel"
	return name if v._has_anim(name) else "down"


## 쓰러질 때 돌아 눕는 쪽(인형 _yaw — 1 = 오른쪽을 보고, -1 = 왼쪽, 0 = 바라보던 쪽대로): 때린 쪽에서 멀어지게 넘어진다
static func fall_side(v: Node3D, info: Dictionary, name: String) -> int:
	if info.is_empty():
		return 0
	var side: int = hit_side(v, info)[1]
	return side if name in ["down", "down_fly"] else -side  # 뒤로 넘어지면 때린 쪽을 보고, 앞으로 넘어지면 등지고
