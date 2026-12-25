extends RefCounted
## 클래스 기본 복장 덧옷(2026-12-18 사용자 '클래스별 기본 복장을 색만 바꾸지 말고 컨셉에 맞는 개성적 복장'):
## 클래스 데이터 outfit(data/classes/<class>.json — 스키마 class.schema.json)을 Cutout.look이 모습에 넣고(머리·망토·손·발 장비가 없는 칸은
## 그 모양으로 채움, 갑옷이 없으면 로브·맨 윗몸), 여기서는 그 위에 덧옷 부품(outfit.parts)을 붙인다:
##   tabard 앞뒤 늘어진 겉옷 판(+ emblem_sun 해 문장) · strap 어깨띠 하나 · straps_x 가슴 X 끈 · scarf 얼굴 아래 가리개 · leaves 어깨 잎 망토
##   quiver 등 화살통 · pouches 허리 주머니 · fur_mantle 털 어깨 · sash 허리 매듭 끈 · belt 허리띠(맨 윗몸).
## 좌표: 오른쪽 = -x, 앞 = +z. chest 관절 = 허리 높이(위로 torso). 표현 계층(규칙은 모른다).

enum K { SKIN, CLOTH, LEATHER, METAL, HAIR, WOOD, BLADE }  # doll_rig.K와 같은 순서
const Cloth := preload("res://scenes/battle/doll_cloth.gd")
const Extra := preload("res://scenes/battle/doll_extra.gd")
const Armor := preload("res://scenes/battle/doll_armor.gd")


static func build(r: Node3D, dm: Dictionary) -> void:
	var o: Dictionary = r.look.get("outfit", {})
	if o.is_empty():
		return
	var parts: Array = o.get("parts", [])
	var ar: Dictionary = r.look.get("armor", {})
	if int((ar.get("form", {}) as Dictionary).get("rank", 0)) > 0:  # 마법 갑옷은 제 디자인이 보이게 — 등·허리에 다는 것만 남긴다
		parts = parts.filter(func(p: String) -> bool: return p in ["quiver", "pouches"])
	var tunic := Color(str(r.look.get("tunic", "#6b5a48")))
	var accent := Color(str(o.get("accent", "#c9a24a")))
	var armored: bool = not (r.look.get("armor", {}) as Dictionary).get("clothes", false) and not (r.look.get("armor", {}) as Dictionary).is_empty()
	var t := 0.7 + (0.6 if armored else 0.0)  # 갑옷 위면 조금 더 바깥에
	for p: String in parts:
		match p:
			"tabard":
				_tabard(r, dm, tunic, accent, t)
			"emblem_sun":
				_sun(r, dm, accent, t)
			"strap":
				_strap(r, dm, -1.0, Color("#4a3222"), t)
			"straps_x":
				_strap(r, dm, -1.0, Color("#3e2a1c"), t)
				_strap(r, dm, 1.0, Color("#3e2a1c"), t)
			"scarf":
				_scarf(r, dm, tunic.darkened(0.25))
			"leaves":
				_leaves(r, dm, t)
			"quiver":
				_quiver(r, dm)
			"pouches":
				_pouches(r, dm, t)
			"fur_mantle":
				_fur(r, dm)
			"sash":
				_sash(r, dm, accent, t)
			"belt":
				_belt(r, dm, t)
			_:
				Extra.add(r, dm, p, Color(str(o.get("accent", "#c9a24a"))), Color(str(o.get("accent2", o.get("accent", "#c9a24a")))), t)


## 겉옷 판: 가슴 앞뒤로 늘어져 허리 아래까지(갑옷 위에 입는 문장 겉옷) — 가장자리 장식 색 테
static func _tabard(r: Node3D, dm: Dictionary, col: Color, accent: Color, t: float) -> void:
	var j: Dictionary = r.j
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var waist: float = dm["waist"]
	var thigh: float = dm["thigh"]
	var cm: Material = r._mat(col, 0, K.CLOTH)
	var trim: Material = r._mat(accent.darkened(0.15), 0, K.CLOTH)
	var w := sh * 1.05
	for s: float in [1.0, -1.0]:  # 앞(+z)·뒤
		var z := s * (depth + t + 0.35)
		r._box(j["chest"], Vector3(w, torso * 0.92, 0.5), cm, Vector3(0, torso * 0.5, z), Vector3(s * -4.0, 0, 0))
		r._box(j["hips"], Vector3(waist * 1.05, thigh * 0.9, 0.5), Cloth.mat(r, col, 0, K.CLOTH, thigh * 0.9, depth + 1.0, 1.0, s), Vector3(0, -thigh * 0.4, s * (depth + 0.9)), Vector3(s * -6.0, 0, 0))
		r._box(j["hips"], Vector3(waist * 1.05 + 0.3, 0.9, 0.55), Cloth.mat(r, accent.darkened(0.15), 0, K.CLOTH, thigh * 0.9, depth + 1.0, 1.0, s, true), Vector3(0, -thigh * 0.85, s * (depth + 1.0)), Vector3(s * -6.0, 0, 0))
		for x: float in [-1.0, 1.0]:  # 옆 테
			r._box(j["chest"], Vector3(0.7, torso * 0.92, 0.55), trim, Vector3(x * (w * 0.5 - 0.1), torso * 0.5, z + s * 0.05), Vector3(s * -4.0, 0, 0))


## 해 문장(성직자·성기사): 가슴 가운데 둥근 판 + 빛살
static func _sun(r: Node3D, dm: Dictionary, accent: Color, t: float) -> void:
	var chest: Node3D = r.j["chest"]
	var torso: float = dm["torso"]
	var front: float = float(dm["depth"]) + t + 0.75
	var am: Material = r._mat(accent, 4)
	r._ball(chest, 1.5, am, Vector3(0, torso * 0.6, front), Vector3(1, 1, 0.35))
	for k in 4:
		r._box(chest, Vector3(0.6, 4.6, 0.4), r._mat(accent.darkened(0.1), 0, K.CLOTH), Vector3(0, torso * 0.6, front - 0.1), Vector3(0, 0, 45.0 * k))


## 어깨띠: 한쪽 어깨에서 반대 허리로(s = -1 오른 어깨 → 왼 허리) — 앞뒤 두 장
static func _strap(r: Node3D, dm: Dictionary, s: float, col: Color, t: float) -> void:
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var waist: float = dm["waist"]
	var m: Material = r._mat(col, 0, K.LEATHER)
	var a := Vector3(s * sh * 0.75, torso - 0.6, 0)
	var b := Vector3(-s * waist * 0.85, 1.2, 0)
	var ang := rad_to_deg(atan2(a.x - b.x, a.y - b.y))
	var len := (a - b).length()
	for zs: float in [1.0, -1.0]:
		var z := zs * (depth + t + 0.25)
		r._box(chest, Vector3(1.3, len, 0.5), m, Vector3((a.x + b.x) * 0.5, (a.y + b.y) * 0.5, z), Vector3(0, 0, -ang))
	r._box(chest, Vector3(1.6, 1.6, depth * 2.0 + 1.6), m, Vector3(a.x, a.y + 0.3, 0))  # 어깨 위


## 얼굴 아래 가리개(도적): 코 아래 ~ 목까지 감싼 천
static func _scarf(r: Node3D, dm: Dictionary, col: Color) -> void:
	var head: Node3D = r.j["head"]
	var hr: float = dm["hr"]
	var hc := Vector3(0, hr, 0)
	var m: Material = r._mat(col, 0, K.CLOTH)
	r._ball(head, hr * 1.02, m, hc + Vector3(0, -hr * 0.55, hr * 0.12), Vector3(1.0, 0.52, 1.0))
	r._box(head, Vector3(hr * 1.4, hr * 0.5, 0.6), m, hc + Vector3(0, -hr * 0.36, hr * 0.92))  # 코 높이까지 앞 덮개


## 어깨 잎 망토(드루이드): 어깨를 두른 잎 조각 — 두 가지 초록이 번갈아
static func _leaves(r: Node3D, dm: Dictionary, t: float) -> void:
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var g1: Material = r._mat(Color("#5f8a3a"), 0, K.CLOTH)
	var g2: Material = r._mat(Color("#3f6a2e"), 0, K.CLOTH)
	var n := 12
	for k in n:
		var a := TAU * float(k) / float(n)
		var x := sin(a) * (sh + t + 0.6)
		var z := cos(a) * (depth + t + 0.9)
		var mi: MeshInstance3D = r._box(chest, Vector3(2.6, 3.6, 0.5), g1 if k % 2 == 0 else g2, Vector3(x, torso - 1.8 - (k % 2) * 0.6, z))
		mi.rotation = Vector3(deg_to_rad(-18.0), a, deg_to_rad(45.0))
	Armor.ring(r, chest, sh * 0.55, sh + t + 0.4, 1.6, g2, Vector3(0, torso - 0.2, 0), Vector3.ZERO, Vector3(1, 1, (depth + t + 0.6) / (sh + t + 0.4)), 10)


## 등 화살통: 오른 어깨 뒤로 비스듬히 + 깃 달린 화살 끝
static func _quiver(r: Node3D, dm: Dictionary) -> void:
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var qm: Material = r._mat(Color("#5a3a22"), 0, K.LEATHER)
	var q := CylinderMesh.new()
	q.top_radius = 1.5
	q.bottom_radius = 1.2
	q.height = torso * 0.85
	q.radial_segments = 8
	var over_cloak: bool = not (r.look.get("cloak_look", {}) as Dictionary).is_empty()  # 망토 위로 메야 보인다
	var at := Vector3(-sh * 0.35, torso * 0.55, -depth - (4.2 if over_cloak else 1.9))
	r._mesh(chest, q, qm, at, Vector3(0, 0, -22.0))
	var tip := at + Vector3(-sin(deg_to_rad(22.0)) * -1.0, 1.0, 0) * (q.height * 0.5)
	for k in 3:
		r._box(chest, Vector3(0.8, 2.0, 0.8), r._mat(Color("#e8e2d0"), 0, K.CLOTH), tip + Vector3((k - 1) * 0.8, 1.0, 0), Vector3(0, 0, -22.0))


## 허리 주머니 둘(마법사 두루마리·도적 도구)
static func _pouches(r: Node3D, dm: Dictionary, t: float) -> void:
	var hips: Node3D = r.j["hips"]
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	var pm: Material = r._mat(Color("#5a3e26"), 0, K.LEATHER)
	for s: float in [-1.0, 1.0]:
		r._box(hips, Vector3(2.2, 2.4, 1.6), pm, Vector3(s * (waist + t - 0.2), 0.2, depth * 0.45), Vector3(0, s * 30.0, 0))


## 털 어깨(바바리안): 목을 두른 두툼한 털 고리
static func _fur(r: Node3D, dm: Dictionary) -> void:
	var chest: Node3D = r.j["chest"]
	var sh: float = dm["sh"]
	var torso: float = dm["torso"]
	var depth: float = dm["depth"]
	var fm := TorusMesh.new()
	fm.inner_radius = sh * 0.5
	fm.outer_radius = sh * 1.12
	fm.rings = 12
	fm.ring_segments = 6
	r._mesh(chest, fm, r._mat(Color("#8a7458"), 0, K.HAIR), Vector3(0, torso - 0.3, 0), Vector3.ZERO, Vector3(1, 1.9, (depth + 1.4) / sh))


## 허리 매듭 끈(수도승): 띠 + 옆으로 늘어진 두 끈
static func _sash(r: Node3D, dm: Dictionary, accent: Color, t: float) -> void:
	var chest: Node3D = r.j["chest"]
	var hips: Node3D = r.j["hips"]
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	var thigh: float = dm["thigh"]
	var m: Material = r._mat(accent, 0, K.CLOTH)
	r._box(chest, Vector3((waist + t) * 2.0 + 0.6, 2.2, (depth + t) * 2.0 * 0.95 + 0.8), m, Vector3(0, 1.0, 0))
	r._ball(chest, 1.3, m, Vector3(waist * 0.55, 1.0, depth + t + 0.5))
	for k in 2:
		r._box(hips, Vector3(1.1, thigh * (0.75 - k * 0.15), 0.5), m, Vector3(waist * 0.55 + k * 0.9, -thigh * 0.3, depth + t + 0.4), Vector3(-4, 0, 8.0 + k * 10.0))


## 허리띠(맨 윗몸일 때 — 옷 허리띠가 없다)
static func _belt(r: Node3D, dm: Dictionary, t: float) -> void:
	var chest: Node3D = r.j["chest"]
	var waist: float = dm["waist"]
	var depth: float = dm["depth"]
	r._box(chest, Vector3((waist + t) * 2.0 + 0.4, 1.8, (depth + t) * 2.0 * 0.95 + 0.6), r._mat(Color("#3a2a1c"), 0, K.LEATHER), Vector3(0, 1.0, 0))
	r._box(chest, Vector3(2.0, 1.6, 0.6), r._mat(Color("#b89a5a"), 0, K.METAL), Vector3(0, 1.0, depth + t + 0.3))
