extends "res://tests/test_case.gd"
## 인형 묶어 그리기(doll_batch.gd — 렉 줄이기 6차): 부품을 합친 그물이 모든 동작에서 낱개 부품과 같은 자리에 있는지.
## 자세 코드가 관절(j)·활 마디·얼굴 도트 말고 다른 노드를 움직이기 시작하면 여기서 걸린다.

const Cutout := preload("res://scripts/rules/cutout.gd")
const Doll := preload("res://scenes/battle/doll_rig.gd")
const Beast := preload("res://scenes/battle/beast_rig.gd")
const Batch := preload("res://scenes/battle/doll_batch.gd")
const Prop := preload("res://scenes/battle/doll_prop.gd")


func _pair(lk: Dictionary) -> Array:
	var out := []
	for merged: bool in [false, true]:
		var r: Node3D = (Beast if Cutout.is_beast(lk) else Doll).new()
		r.merged = merged
		tree.root.add_child(r)
		own(r)
		r.set_process(false)
		r.apply_look(lk)
		out.append(r)
	return out


## 낱개 인형의 부품(만든 차례 그대로) → [노드, 꼭짓점, 옷자락인가 — 셰이더가 꼭짓점을 밀어 자리를 견주지 않는다]
func _loose_parts(r: Node3D) -> Array:
	var out := []
	var all: Array = r.root.find_children("*", "MeshInstance3D", true, false)
	for e: Dictionary in r.face:
		for st: Array in e["sets"].values():
			for d: Array in st[0]:
				all.append(d[0])
	for mi: MeshInstance3D in all:
		var m := mi.material_override as ShaderMaterial
		if m != null and m.shader == Doll.SHADER:
			out.append([mi, mi.mesh.surface_get_arrays(0)[Mesh.ARRAY_VERTEX], Batch._param(m, "cloth_h") > 0.0])
	return out


## 지금 자세에서 가장 크게 어긋난 꼭짓점 거리(부품마다 셋씩 본다)
func _worst(a: Node3D, parts: Array, b: Node3D) -> float:
	var arr: Array = b.batch.mesh.mesh.surface_get_arrays(0)
	var v: PackedVector3Array = arr[Mesh.ARRAY_VERTEX]
	var tag: PackedColorArray = arr[Mesh.ARRAY_COLOR]
	var rows: PackedVector4Array = b.batch.mat.get_shader_parameter("bone_rows")
	var inv := a.global_transform.affine_inverse()
	var at := 0
	var worst := 0.0
	for p: Array in parts:
		var mi: MeshInstance3D = p[0]
		var src: PackedVector3Array = p[1]
		var t := inv * mi.global_transform
		for i: int in [] if p[2] else [0, src.size() / 3, src.size() - 1]:
			var bn := tag[at + i].r8 * 3
			var q := Vector4(v[at + i].x, v[at + i].y, v[at + i].z, 1.0)
			var got := Vector3(rows[bn].dot(q), rows[bn + 1].dot(q), rows[bn + 2].dot(q))
			worst = maxf(worst, got.distance_to(t * src[i] if mi.is_visible_in_tree() else Vector3.ZERO))
		at += src.size()
	return worst if at == v.size() else INF


func _looks() -> Dictionary:
	var out := {}
	for id: String in ["goblin_warrior", "skeleton", "cultist", "mage", "wolf", "giant_spider", "owl", "ogre"]:
		var e := RulesDB.get_entry("monster", id)
		for st: String in ["", "ranged"]:
			if e.is_empty() or st != "" and str(e.get("art", {}).get("doll", {}).get("ranged", "")) == "":
				continue
			var c := make_creature({"team": "enemy"})
			c.set_meta("monster", e)
			c.set_meta("art", e["art"])
			c.set_meta("doll_set", st)
			out[id + st] = Cutout.monster_look(c)
	return out


func test_batched_doll_matches_parts_in_every_pose() -> void:
	var looks := _looks()
	assert_true(looks.size() >= 5, "사람형·활·짐승을 고루 본다: %s" % str(looks.keys()))
	for id: String in looks:
		var pr := _pair(looks[id])
		var a: Node3D = pr[0]
		var b: Node3D = pr[1]
		assert_true(b.batch != null and a.batch == null, "%s: 켠 인형만 묶는다" % id)
		if b.batch == null:
			continue
		var parts := _loose_parts(a)
		var names: Array = a.ANIM_META.keys() if Cutout.is_beast(looks[id]) else a.anims().keys()
		var bad := []
		for i in names.size():
			for r: Node3D in pr:
				r.set_facing(i % 8)
				r.pose(names[i], 0.1 + 0.13 * float(i % 4))
			if _worst(a, parts, b) > 0.02:
				bad.append(names[i])
		assert_true(bad.is_empty(), "%s: 부품이 어긋난 동작 %s" % [id, str(bad)])
		var left: int = b.find_children("*", "MeshInstance3D", true, false).filter(func(m: MeshInstance3D) -> bool: return m.mesh != null and m != b.batch.mesh and m.get_parent() != b.cam).size()
		assert_eq(left, 0, "%s: 낱개로 남은 부품" % id)
		assert_true(b.batch.bones.size() < Batch.BONE_MAX, "%s: 마디 수가 셰이더 배열 안" % id)


## 무기를 놓으면(던지기·손 소품) 묶은 그물에서도 사라지고, 되돌리면 다시 보인다
func test_batched_weapon_hides_with_prop() -> void:
	var pr := _pair(_looks()["goblin_warrior"])
	var a: Node3D = pr[0]
	var b: Node3D = pr[1]
	var parts := _loose_parts(a)
	for r: Node3D in pr:
		Prop.show(r, Prop.FLASK, Color.RED)
		r.pose("idle", 0.0)
	assert_false(a.j["weapon_r"].is_visible_in_tree(), "무기를 숨겼다")
	assert_true(_worst(a, parts, b) < 0.02, "묶은 그물의 무기도 접힌다")
	for r: Node3D in pr:
		Prop.clear(r)
		r.pose("idle", 0.0)
	assert_true(_worst(a, parts, b) < 0.02, "되돌리면 다시 보인다")


## 셰이더는 doll.gdshader를 고쳐 쓴다 — 바꿀 자리가 하나라도 사라지면 색·날 무늬가 조용히 틀어진다
func test_batch_shader_takes_values_from_table() -> void:
	var c: String = Batch._shader().code
	for bad: String in ["uniform vec3 col ", "uniform int pattern", "uniform int kind", "uniform int finish", "uniform vec3 col2", "MODEL_MATRIX", "uniform float cloth_h"]:
		assert_false(c.contains(bad), "남은 낱개 값: " + bad)
	for need: String in ["v_c.xyz;", "vec3 col = v_a.rgb;", "bone_rows[%d]" % (Batch.BONE_MAX * 3)]:
		assert_true(c.contains(need), "표에서 읽는다: " + need)
