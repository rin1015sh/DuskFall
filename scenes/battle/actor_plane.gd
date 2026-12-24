extends RefCounted
## 캐릭터 판을 땅에 맞춘다(2026-12-24 — 겹침 검사): 그림 한 장을 발 금에서 둘로 나눠 'ㄴ' 모양으로 세운다.
##   · 발 금 위 = 세운 판(sprite)
##   · 발 금 아래(카메라 쪽으로 내디딘 발·내려친 무기·큰 짐승의 앞발·누운 몸의 앞쪽) = 땅에 나란히 눕힌 판(low).
##     전에는 통째로 세운 판이라 발 금에서 4도트 아래부터 바닥에 묻혀 잘렸다.
## 눕힌 판은 시선(RAY)을 따라 옮긴 것이라 화면 그림은 도트 하나 달라지지 않는다 — 앞뒤(깊이)만 바뀐다.
## 화면 셰이더(외곽선·빛 판·실루엣)는 actor_mask가 넘긴 이 평면으로 '캐릭터 도트'를 알아본다.

const V := preload("res://scenes/battle/view3d.gd")
const Kit3D := preload("res://scenes/kit/kit3d.gd")
const Motion := preload("res://scenes/battle/actor_motion.gd")
const RAY := Vector3(0, -V.SIN_P, -V.COS_P)  # 카메라가 보는 쪽
const LIFT := 4.0  # 서 있는 판을 카메라 쪽으로 당기는 양(그림 px — 밑창이 바닥에 묻히지 않게)
const LIE_LIFT := 3.0  # 누운 몸은 덜 당긴다(같은 칸을 밟고 선 사람보다 뒤)
const LIE_AT := 0.3  # 쓰러지는 동작에서 몸이 땅에 닿는 초
const TIE := 0.0025  # 같은 줄에 선 두 판은 같은 평면이라 겹친 자리가 줄무늬로 얼룩진다 — 캐릭터마다 이만큼씩(유닛) 앞뒤를 벌린다
const TIES := 16  # 벌리는 칸 수(다 합쳐도 LIFT − LIE_LIFT보다 작게)
const STRIKE := 0.1  # 치는 쪽은 옆 상대보다 앞(무기가 상대 몸 뒤로 들어가지 않게)
const OVER_MARKS := 3  # 비치는 몸(투명·주검)은 깊이를 안 써서 물 판·바닥 무늬(1)·그림자·고리(2)가 위로 올라온다(물 위에서는 아예 사라졌다) — 그 뒤에 그린다


## 누워 있나(그림이 이미 땅에 닿은 뒤)
static func is_lying(rig: Variant) -> bool:
	return rig != null and (str(rig.anim) == "prone" or Motion.lying(rig) and float(rig.anim_t) >= LIE_AT)


## 지금 자세가 판에 요구하는 것: 0 선 몸 · 1 누운 몸 · 2 치는 몸 — 바뀌면 판을 다시 놓는다
static func stance(rig: Variant) -> int:
	if is_lying(rig):
		return 1
	return 2 if rig != null and (String(rig.anim).begins_with("attack") or String(rig.anim).begins_with("wa_")) else 0


## 카메라 쪽으로 당기는 이동(_pivot 좌표, 유닛)
static func pull(v: Node3D, more := 0.0) -> Vector3:
	var tie: float = float(v.get_index() % TIES) * TIE + (STRIKE if v._stance == 2 else 0.0) + more
	return Kit3D.footprint_shift(LIE_LIFT if v._stance == 1 else LIFT) * (v._k / V.T) + Vector3(0, V.SIN_P / V.UPRIGHT, V.COS_P) * tie


## 세운 판의 벡터 v를 시선을 따라 밀어 법선 n인 평면 위로(화면 자리는 그대로)
static func slide(v: Vector3, n: Vector3) -> Vector3:
	return v - RAY * (v.dot(n) / RAY.dot(n))


## 판을 맞출 땅 법선: 턱을 넘는 순간의 가파른 값(칸 높이 차)이나 북쪽으로 내려가는 경사를 그대로 쓰면
## 판이 시선과 나란해져 몇 칸이나 늘어난다 — 완만한 데까지만 따르고, 떠 있으면 수평
static func tame(n: Vector3, aloft: bool) -> Vector3:
	if aloft:
		return Vector3.UP
	var flat := Vector2(n.x, maxf(n.z, -0.3)).limit_length(0.6)
	return Vector3(flat.x, sqrt(1.0 - flat.length_squared()), flat.y)


## 땅에 눕힌 판의 기준틀(_pivot 좌표 — 부모 _body가 세로를 UPRIGHT배 하므로 나눠 둔다)
static func laid(n: Vector3) -> Basis:
	var x := slide(Vector3.RIGHT, n)
	var y := slide(Vector3(0, V.UPRIGHT, 0), n)
	return Basis(Vector3(x.x, x.y / V.UPRIGHT, x.z), Vector3(y.x, y.y / V.UPRIGHT, y.z), Vector3.UP)


## 판 놓기: size = 그림 크기, foot_px = 발 금(그림 아래에서). v = actor_view
static func place(v: Node3D, size: Vector2, foot_px: float) -> void:
	var ps: float = v._k / V.T
	var sp: Sprite3D = v.sprite
	if not v._cutout:
		sp.position = (Vector3(0, size.y * 0.5 - foot_px, 0) + Kit3D.footprint_shift(LIFT)) * ps
		return
	v._plane_n = tame(v._ground_n, int(v.creature.altitude) > 0)
	var flat := laid(v._plane_n)
	if v._low == null:
		v._low = _make_low(sp)
		sp.get_parent().add_child(v._low)
	var low: Sprite3D = v._low
	var toward := pull(v)
	sp.region_enabled = true
	# 비치는 몸은 두 판이 겹치면 짙어지니 발 금에서 딱 나누고, 불투명하면 밑창까지 세운 판에도 둔다(물 반사 거울은 세운 판만 본다)
	var up := size.y - foot_px + (0.0 if sp.alpha_cut == SpriteBase3D.ALPHA_CUT_DISABLED else LIFT)
	sp.region_rect = Rect2(0, 0, size.x, up)
	sp.position = Vector3(0, size.y - foot_px - up * 0.5, 0) * ps + toward
	low.texture = sp.texture
	low.pixel_size = sp.pixel_size
	low.modulate = sp.modulate
	low.alpha_cut = sp.alpha_cut
	low.render_priority = sp.render_priority
	low.region_rect = Rect2(0, size.y - foot_px, size.x, foot_px)
	low.basis = flat
	low.position = flat * Vector3(0, -foot_px * 0.5, 0) * ps + toward


static func _make_low(sp: Sprite3D) -> Sprite3D:
	var s := Sprite3D.new()
	s.name = "Low"
	Kit3D.setup_sprite(s, sp.pixel_size)
	s.region_enabled = true
	s.layers = preload("res://scenes/battle/pixel_view.gd").MAIN_ONLY_LAYER  # 물 반사 거울은 눕힌 판을 밑에서 봐 뒤집혀 보인다
	return s


## 색·투명을 두 판에 같이
static func tint(v: Node3D, col: Color) -> void:
	var see_through := col.a < 0.99
	var cut_was: int = v.sprite.alpha_cut
	for s: Sprite3D in [v.sprite, v._low]:
		if s == null:
			continue
		s.modulate = col
		s.alpha_cut = SpriteBase3D.ALPHA_CUT_DISABLED if see_through else SpriteBase3D.ALPHA_CUT_OPAQUE_PREPASS
		s.render_priority = OVER_MARKS if see_through else 0
	if v._low != null and v.sprite.alpha_cut != cut_was:
		v._place_sprite()  # 두 판이 겹치는 줄 수가 달라진다


## 화면 셰이더에 넘길 눕힌 판 평면 [법선 x, 법선 z, 원점 거리] (actor_mask.gdshaderinc)
static func plane_of(v: Node3D) -> Vector3:
	var n: Vector3 = v._plane_n
	var at: Vector3 = v._pivot.global_transform * pull(v)
	return Vector3(n.x, n.z, n.dot(at))
