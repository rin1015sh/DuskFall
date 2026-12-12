extends RefCounted
## 장비 아이콘 무대(2026-12-12 — 소지품 아이콘 32×32를 입은 모습과 같은 외형 데이터로): 인형에 아이템 하나만 입혀 지은 뒤
## 장비 부품("gear" 표시 — doll_rig._mesh)만 남기고 아이콘 자세로 놓은 다음 카메라를 그 부품 둘레에 맞춘다. 굽기는 tools/icon_bake.gd.
##   무기 = 무기 관절을 떼어 45° 돌린 대각선(날이 오른쪽 위) · 방패 = 면을 카메라로 · 갑옷 = 앞모습 몸통(머리·손·무릎 아래 빼고, 팔을 살짝 벌림)
##   머리 = 머리 관절(투구 속은 짙은 그늘, 모자·관은 위에서) · 손 = 오른 팔뚝을 세워 손가락이 위로 · 발 = 오른 정강이 비스듬한 옆모습 · 망토 = 뒷모습
## 음영·안쪽 선·틈 메우기는 인형과 같은 재질·카메라 판(doll.gdshader·doll_line·doll_fill).

## 부품이 창에서 차지하는 비율(바깥 외곽선 1도트 자리를 남긴다)
const FILL := 0.84
## 아이콘 칸 → 인형 모습 열쇠
const LOOK_KEY := {"weapon": "weapon", "shield": "offhand", "armor": "armor", "head": "head_look", "hands": "hands_look", "feet": "feet_look", "cloak": "cloak_look"}
## 칸별 카메라 내려다보는 각(도)·몸 방향·몸 돌림(도)
const VIEW := {
	"weapon": [0.0, 0, 0.0], "shield": [8.0, 0, 0.0], "armor": [14.0, 0, 0.0], "head": [16.0, 0, 28.0],
	"hands": [10.0, 0, 0.0], "feet": [14.0, 2, 30.0], "cloak": [14.0, 3, 0.0],
}


## 아이콘용 모습 한 벌(맨몸 + 아이템 하나)
static func look_for(slot: String, item_look: Dictionary) -> Dictionary:
	var lk := {"template": "medium", "skin": "#c99a7a", "hair": "#4a3222", "extras": [], "bare": true}
	lk[LOOK_KEY[slot]] = item_look
	lk["key"] = "icon:" + str(item_look.get("item", "")) + ":" + slot
	return lk


## d = apply_look·set_facing을 마친 인형(창 안). 부품을 골라 놓고 카메라를 맞춘다.
static func stage(d: Node3D, slot: String) -> void:
	var v: Array = VIEW.get(slot, [10.0, 0, 0.0]).duplicate()
	if slot == "head" and str(d.look.get("head_look", {}).get("shape", "")) in ["hat", "circlet", "headband"]:
		v[0] = 38.0  # 챙·관은 위에서 내려다봐야 둥근 테가 보인다
	var keep: Array = []
	if slot in ["weapon", "shield"]:
		var jw: Node3D = d.j.get("weapon_r", d.j.get("weapon_l")) if slot == "weapon" else d.j.get("weapon_l")
		if jw == null:
			return
		var holder := Node3D.new()
		d.add_child(holder)
		jw.get_parent().remove_child(jw)
		holder.add_child(jw)
		jw.transform = Transform3D.IDENTITY
		if slot == "weapon":
			for ch in jw.get_children():  # 근접 무기 45° 축(doll_weapon YAW)을 풀어 날 면이 카메라를 보게
				if ch is Node3D and not (ch is MeshInstance3D) and absf(absf((ch as Node3D).rotation_degrees.y) - 45.0) < 1.0:
					(ch as Node3D).rotation = Vector3.ZERO
			holder.rotation_degrees = Vector3(0, 0, -45)  # 자루 왼쪽 아래 → 끝 오른쪽 위
			if str(jw.get_meta("shape", "")) == "bow":  # 활은 활대가 옆(z) 쪽으로 휘어 있다 → 옆면을 카메라로
				jw.rotation_degrees = Vector3(0, 90, 0)
		else:
			var f := _shield_face(jw)
			if f != null:
				# 방패 면 노드: 앞 = -y, 위 = -z(doll_parts.shield) → 앞을 카메라(+z)로, 위를 위(+y)로, 살짝 돌려 두께가 보이게
				var sc := f.scale
				f.get_parent().remove_child(f)
				holder.add_child(f)
				f.transform = Transform3D(Basis(Vector3(-1, 0, 0), Vector3(0, 0, -1), Vector3(0, -1, 0)).scaled(sc), Vector3.ZERO)
				holder.rotation_degrees = Vector3(0, -18, 0)
				jw.visible = false
		d.root.visible = false
		keep = _meshes(holder, true)
	else:
		d.root.rotation_degrees.y += float(v[2])
		var sub: Node3D = d.root
		var skip: Array = []
		match slot:
			"armor":
				skip = [d.j.get("head"), d.j.get("knee_r"), d.j.get("knee_l"), d.j.get("hand_r"), d.j.get("hand_l")]
				for sd: String in ["r", "l"]:  # 팔을 살짝 벌려 몸통 옆이 보이게(진열한 갑옷)
					var sj: Node3D = d.j.get("shoulder_" + sd)
					if sj != null:
						sj.rotation_degrees.z += -16.0 if sd == "r" else 16.0
			"head":
				sub = d.j.get("head", d.root)
			"hands":
				sub = d.j.get("elbow_r", d.root)
				# 팔뚝을 세워 주먹이 오른쪽 위로(손목 깃·주먹 장식이 옆에서 보이게)
				sub.global_transform = Transform3D(Basis(Vector3(0, 0, 1), deg_to_rad(180.0)) * Basis(Vector3.UP, deg_to_rad(35.0)), sub.global_position)
			"feet":
				sub = d.j.get("knee_r", d.root)
		for mi: MeshInstance3D in _meshes(d.root, false):
			mi.visible = false
		if slot == "head" and str(d.look.get("head_look", {}).get("shape", "")) in ["helmet", "greathelm", "hood"]:
			# 투구·두건 속: 머리를 짙은 그늘 색으로 남겨 속이 비어 뚫려 보이지 않게
			var void_m: Material = d._mat(Color("#1c161e"), 4)
			for mi: MeshInstance3D in _meshes(sub, false):
				if not mi.has_meta("gear"):
					mi.material_override = void_m
					mi.visible = true
		var top := INF  # 갑옷: 목 위로 솟은 것(등 깃발)은 빼고 — 몸통이 작아지지 않게
		if slot == "armor" and d.j.has("neck"):
			top = (d.j["neck"] as Node3D).global_position.y + 2.0
		for mi: MeshInstance3D in _meshes(sub, true):
			if (mi.global_transform * mi.get_aabb().get_center()).y > top:
				continue
			if not _under_any(mi, skip):
				mi.visible = true
				keep.append(mi)
	_frame(d, keep, deg_to_rad(float(v[0])))


static func _shield_face(jw: Node3D) -> Node3D:
	for a in jw.get_children():
		if a is Node3D and not (a is MeshInstance3D):
			for b in a.get_children():
				if b is Node3D and not (b is MeshInstance3D):
					return b
	return null


## n 아래 메시(gear_only면 장비 부품만)
static func _meshes(n: Node, gear_only: bool) -> Array:
	var out: Array = []
	for ch in n.get_children():
		if ch is MeshInstance3D and (not gear_only or ch.has_meta("gear")):
			out.append(ch)
		out.append_array(_meshes(ch, gear_only))
	return out


static func _under_any(n: Node, parents: Array) -> bool:
	for p in parents:
		if p != null and (p as Node).is_ancestor_of(n):
			return true
	return false


## 카메라: pitch만큼 내려다보는 직교, 남긴 부품의 경계 상자가 창의 FILL만큼 차게
static func _frame(d: Node3D, keep: Array, pitch: float) -> void:
	var cam: Camera3D = d.cam
	if cam == null or keep.is_empty():
		return
	var b := Basis(Vector3.RIGHT, -pitch)
	var inv := b.inverse()
	var lo := Vector3(INF, INF, INF)
	var hi := -lo
	for mi: MeshInstance3D in keep:
		var ab := mi.get_aabb()
		var t := mi.global_transform
		for i in 8:
			var q := inv * (t * ab.get_endpoint(i))
			lo = lo.min(q)
			hi = hi.max(q)
	var w := hi.x - lo.x
	var h := hi.y - lo.y
	cam.size = maxf(maxf(w, h) / FILL, 1.0)
	var c := Vector3((lo.x + hi.x) * 0.5, (lo.y + hi.y) * 0.5, hi.z + 60.0)
	cam.global_transform = Transform3D(b, b * c)


## 아이템 → 아이콘 칸(인형 부품으로 굽는 장비) 또는 ""(icon_paint로 그리는 것)
static func slot_of(id: String) -> String:
	var Eq := preload("res://scripts/rules/equipment.gd")
	match Eq.kind_of(id):
		"weapon":
			return "weapon"
		"armor":
			return "armor"
		"shield":
			return "shield"
	var s := str(RulesDB.get_entry("item", id).get("slot", ""))
	return s if s in ["head", "hands", "feet", "cloak"] else ""
