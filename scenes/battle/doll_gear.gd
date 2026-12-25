extends RefCounted
## 인형 착용 장비(doll_rig._build_gear에서 떼어 냄 2026-12-12): 갑옷 cover 부위 껍데기·무늬, 투구·두건·모자·관·가면,
## 망토, 장갑·건틀릿·팔찌·감싼 천, 장화·신·각반, 무기(doll_weapon.gd)를 관절에 붙인다. 안 입은 곳은 맨몸.
## 모양은 아이템 디자인(look.design — scripts/rules/gear_design.gd): 갑옷·옷은 gear_suit.gd, 머리·손·발·망토는 gear_wear.gd,
## 무기는 doll_weapon.gd가 부르는 gear_blades·hafts·poles·bows·shields. 원칙 docs/art/GEAR_DESIGN.md. 좌표: 오른쪽 = -x, 앞 = +z.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Weapon := preload("res://scenes/battle/doll_weapon.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")
const Suit := preload("res://scenes/battle/gear_suit.gd")
const Trinkets := preload("res://scenes/battle/gear_trinkets.gd")
const Wear := preload("res://scenes/battle/gear_wear.gd")
const Design := preload("res://scripts/rules/gear_design.gd")
const Outfit := preload("res://scenes/battle/doll_outfit.gd")
enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const PATTERN := {"chain": 1, "scale": 2, "studs": 3, "quilt": 5, "bands": 6}
const UNDER := Color("#454048")  # 갑옷 밑 바지·속옷(가죽·신의 갈색과 갈리게 회색 천 — 옷 색이 조금 섞인다)
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
## 머리카락을 덮는 머리 장비
const COVERS_HAIR := ["helmet", "greathelm", "hood", "hat", "cavalier"]  # 모자도 정수리 머리카락을 덮는다(뒤로 늘어진 머리만)
const SIDES := {"r": -1.0, "l": 1.0}


## 원뿔(밑동 at에서 dir 쪽으로 h) — 3D 방향
static func _spike3(r: Node3D, parent: Node3D, at: Vector3, dir: Vector3, rad: float, h: float, mt: Material) -> void:
	var d := dir.normalized()
	var mi: MeshInstance3D = r._cone(parent, rad, h, mt, at + d * h * 0.5)
	mi.basis = _basis_up(d)


## 상자(at에서 dir 쪽으로 len, 너비 wd·두께 th — 두께는 앞뒤 z 쪽)
static func _bar3(r: Node3D, parent: Node3D, at: Vector3, dir: Vector3, len: float, wd: float, th: float, mt: Material) -> void:
	var d := dir.normalized()
	var mi: MeshInstance3D = r._box(parent, Vector3(wd, len, th), mt, at + d * len * 0.5)
	mi.basis = _basis_up(d)


## +y를 d로 돌리는 기저(옆 축은 되도록 x 쪽 유지)
static func _basis_up(d: Vector3) -> Basis:
	var side := Vector3.FORWARD.cross(d) if absf(d.z) < 0.95 else Vector3.RIGHT
	if side.length() < 0.01:
		side = Vector3.RIGHT
	side = side.normalized()
	if side.x < 0.0:
		side = -side
	var fwd := side.cross(d).normalized()
	return Basis(side, d, fwd)


static func build(r: Node3D) -> void:
	var look: Dictionary = r.look
	var j: Dictionary = r.j
	var leg: float = r._d("leg", 24)
	var thigh := leg * 0.52
	var shin := leg - thigh - 1.0
	var torso: float = r._d("torso", 17)
	var sh: float = r._d("shoulder", 7.5)
	var waist: float = r._d("waist", 5.5)
	var depth: float = r._d("depth", 4.2)
	var hr: float = r._d("head_r", 6)
	var lr: float = r._d("leg_r", 2.6)
	var ar: float = r._d("arm_r", 2.1)
	var arm: float = r._d("arm", 17)
	var dm := {"leg": leg, "thigh": thigh, "shin": shin, "torso": torso, "sh": sh, "waist": waist, "depth": depth, "hr": hr, "lr": lr, "ar": ar, "arm": arm}
	if look.has("photo"):  # 아이콘 사진(tools/gear_camera.gd): 몸은 빼고 장비만 찍는다
		for mi: Node in r.root.find_children("*", "MeshInstance3D", true, false):
			mi.add_to_group("doll_body")
	var armor: Dictionary = look.get("armor", {})
	if not armor.is_empty() or not look.get("bare", false):  # bare = 옷 없음(해골 등 몬스터 인형)
		if not armor.has("design"):  # 갑옷이 없으면 기본 옷(클래스 색 윗옷·로브·맨 윗몸)
			armor = {"design": Design.clothes(armor, look), "clothes": true}
		Suit.build(r, armor, dm)
	Outfit.build(r, dm)  # 클래스 기본 복장 덧옷(doll_outfit.gd — 겉옷 판·끈·가리개·잎·화살통…)
	_head(r, dm)
	_cloak(r, dm)
	var am: Dictionary = look.get("amulet_look", {})
	if not am.is_empty() and not look.has("photo"):  # 갑옷 위로 드리운다(가슴판·흉갑은 더 나와 있다)
		var bd := str((armor.get("design", {}) as Dictionary).get("body", "bare"))
		Trinkets.worn(r, am, dm, 0.4 if armor.is_empty() or bd == "bare" else (2.1 if bd in ["cuirass", "ridge", "muscle", "box", "bark", "ribs"] else 1.35) + (0.5 if "tabard" in (look.get("outfit", {}) as Dictionary).get("parts", []) else 0.0))
	_hands(r, dm)
	_feet(r, dm)
	if look.has("photo"):
		for mi: Node in r.root.find_children("*", "MeshInstance3D", true, false):
			if not mi.is_in_group("doll_body"):
				mi.add_to_group("doll_gear")
	# 무기: 오른손(활은 왼손 — 활 동작이 왼팔로 겨눈다), 보조 손·방패는 왼손
	var w: Dictionary = look.get("weapon", {})
	var o: Dictionary = look.get("offhand", {})
	if not w.is_empty():
		Weapon.build(r, w, j["hand_l"] if str(w.get("shape", "")) == "bow" else j["hand_r"], str(w.get("shape", "")) == "bow")
	if not o.is_empty():
		Weapon.build(r, o, j["hand_l"], true)


# ---------- 머리·망토·손·발(gear_wear.gd) ----------

## 디자인: 아이템이면 그 줄, 그냥 모양·색만 있으면(몬스터·클래스 복장) 바탕 디자인에 그 색
static func _design(lk: Dictionary, slot: String) -> Dictionary:
	return lk["design"] if lk.has("design") else Design.worn(slot, lk)


static func _head(r: Node3D, dm: Dictionary) -> void:
	var hl: Dictionary = r.look.get("head_look", {})
	if hl.is_empty() and r.look.get("helmet", false):
		hl = {"shape": "helmet"}
	if not hl.is_empty():
		Wear.head(r, _design(hl, "head"), dm["hr"])


static func _cloak(r: Node3D, dm: Dictionary) -> void:
	var cl: Dictionary = r.look.get("cloak_look", {})
	if not cl.is_empty() or r.look.get("cloak", false):
		Wear.cloak(r, _design(cl, "cloak"), dm)


static func _hands(r: Node3D, dm: Dictionary) -> void:
	var hd: Dictionary = r.look.get("hands_look", {})
	if not hd.is_empty() or r.look.get("gloves", false):
		Wear.hands(r, _design(hd, "hands"), dm["ar"], dm["arm"])


static func _feet(r: Node3D, dm: Dictionary) -> void:
	var look: Dictionary = r.look
	var lr: float = dm["lr"]
	if (look.get("anatomy", {}) as Dictionary).has("feet") or look.has("photo") and (look.get("feet_look", {}) as Dictionary).is_empty():
		return  # 짐승 발·발굽(monster_body.feet) — 신을 신기지 않는다
	var ft: Dictionary = look.get("feet_look", {})
	if not ft.is_empty() or look.get("boots", false):
		Wear.feet(r, _design(ft, "feet"), lr, dm["shin"])
		return
	var stone: bool = look.get("carved", false)
	var sc := Color(str(look.get("tunic", "#89836f"))).darkened(0.15)
	for sd: String in ["r", "l"]:  # 기본 신(장화 아이템이 없을 때): 발만 덮는 가죽 신
		var foot: Node3D = r.j["foot_" + sd]
		r.foot_shape(foot, SIDES[sd], lr, 0.45, r._mat(sc if stone else Color("#4a3626"), 0, K.LEATHER), r._mat(sc.darkened(0.4) if stone else Color("#231a14"), 0, K.LEATHER))
		Armor.ring(r, foot, lr * 0.85 + 0.8, lr * 0.85 + 0.6, 1.6, r._mat(sc.lightened(0.05) if stone else Color("#5a4330"), 0, K.LEATHER), Vector3(0, 0.9, 0), Vector3.ZERO, Vector3.ONE, 10)
