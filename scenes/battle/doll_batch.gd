extends RefCounted
## 인형 묶어 그리기(렉 줄이기 6차, 2026-12-26): 장비 개편 뒤 인형 하나가 부품 그물 약 110개 = 그리기 호출 110번이었다
## (자세가 바뀔 때마다, 화면 안 캐릭터 수만큼). 다 지은 인형의 부품을 그물 하나로 합치고 움직이는 마디(관절·얼굴 도트·시위)의 자리만
## 셰이더에 행렬 배열로 넘긴다 → 인형 하나가 그리기 한 번. 마디 노드는 그대로라 자세 코드(pose·IK·얼굴·활)는 모른다.
## 맵 위 캐릭터(actor_view)만 켠다(doll_rig.merged) — 초상·아이콘 사진·인형 창은 부품 그대로.
## 옷자락(doll_cloth)·주름 무늬(pattern 7)는 꼭짓점을 부품 자기 좌표에서 밀어서 부품마다 마디 하나로 두고, 자세마다 바뀌는 자락 값은 재질 표(mat_d)로 넘긴다.
## 따로 두는 것: 합친 뒤에 붙는 손 소품(doll_prop), 마디·재질 수가 배열을 넘친 부품.
## 셰이더는 doll.gdshader 코드를 고쳐 쓴다(_shader) — 음영 식을 고치면 여기에도 저절로 따라온다.

const BONE_MAX := 80
const MAT_MAX := 96
const SHADER := preload("res://scenes/battle/doll.gdshader")
static var _sh: Shader

var rig: Node3D
var mesh: MeshInstance3D
var bones: Array[Node3D] = []
var mat: ShaderMaterial
var _rows := PackedVector4Array()
var _md := PackedVector4Array()  # 재질마다 자락 값(길이 — 끝단이면 음수, 앞, 뒤, 통째)
var _cloth: Array = []  # [재질 번호, 재질]


## 부품 값(색·무늬·종류·마감)은 재질 표에서, 부품 자기 좌표·면 방향은 꼭짓점 값에서 읽게 바꾼 doll.gdshader
static func _shader() -> Shader:
	if _sh != null:
		return _sh
	var c := SHADER.code
	for line: String in ["uniform vec3 col : source_color = vec3(0.5);", "uniform int pattern = 0;", "uniform int kind = 0;", "uniform int finish = 0;",
			"uniform vec3 col2 : source_color = vec3(0.8);", "uniform float cloth_h = 0.0;", "uniform float cloth_front = 0.0;", "uniform float cloth_back = 0.0;",
			"uniform float cloth_all = 0.0;", "uniform bool cloth_end = false;"]:
		assert(c.contains(line), "doll.gdshader가 바뀌었다: " + line)
		c = c.replace(line, "")
	# 마디 행렬 = 줄 셋(vec4 × 3). 재질 표 = [색 + 무늬, 둘째 색 + 종류, 부품 x축 + 마감]
	c = c.replace("varying vec3 wn;", """uniform vec4 bone_rows[%d];
uniform vec4 mat_a[%d];
uniform vec4 mat_b[%d];
uniform vec4 mat_c[%d];
uniform vec4 mat_d[%d];
varying flat vec4 v_a;
varying flat vec4 v_b;
varying flat vec4 v_c;
varying vec3 wn;""" % [BONE_MAX * 3, MAT_MAX, MAT_MAX, MAT_MAX, MAT_MAX])
	var i := c.find("void vertex() {")
	var k := c.find("vec3 desat(")
	var q := c.find("	if (cloth_h > 0.0) {")
	var cloth := c.substr(q, c.find("	if (pattern == 7) {") - q).replace("VERTEX", "lp")  # 자락 밀기는 원본 식 그대로
	c = c.substr(0, i) + """void vertex() {
	int b = int(COLOR.r * 255.0 + 0.5) * 3;
	int m = int(COLOR.g * 255.0 + 0.5);
	mat3 bt = mat3(bone_rows[b].xyz, bone_rows[b + 1].xyz, bone_rows[b + 2].xyz);  // 줄 = 전치
	float cloth_h = abs(mat_d[m].x);
	float cloth_front = mat_d[m].y;
	float cloth_back = mat_d[m].z;
	float cloth_all = mat_d[m].w;
	bool cloth_end = mat_d[m].x < 0.0;
	lp = CUSTOM0.xyz;
""" + cloth + """	if (cloth_h > 0.0) VERTEX = lp;  // 자락은 부품 = 마디
	nloc = NORMAL;
	wn = CUSTOM2.xyz * bt;
	VERTEX = VERTEX * bt + vec3(bone_rows[b].w, bone_rows[b + 1].w, bone_rows[b + 2].w);
	if (int(mat_a[m].w + 0.5) == 7 && VERTEX.y < 0.4) {  // 바닥에 깔린다
		lp += inverse(transpose(bt)) * vec3(0.0, 0.4 - VERTEX.y, 0.0);
		VERTEX.y = 0.4;
	}
	NORMAL = CUSTOM1.xyz * bt;
	v_a = mat_a[m];
	v_b = mat_b[m];
	v_c = vec4(mat_c[m].xyz * bt, mat_c[m].w);
}

""" + c.substr(k)
	c = c.replace("void fragment() {", """void fragment() {
	vec3 col = v_a.rgb;
	vec3 col2 = v_b.rgb;
	int pattern = int(v_a.w + 0.5);
	int kind = int(v_b.w + 0.5);
	int finish = int(v_c.w + 0.5);""")
	c = c.replace("vec3 xw = (MODEL_MATRIX * vec4(1.0, 0.0, 0.0, 0.0)).xyz;", "vec3 xw = v_c.xyz;")
	_sh = Shader.new()
	_sh.code = c
	return _sh


static func _param(m: ShaderMaterial, k: String) -> Variant:
	var v: Variant = m.get_shader_parameter(k)
	if v == null:
		v = {"col": Color(0.5, 0.5, 0.5), "pattern": 0, "kind": 0, "finish": 0, "col2": Color(0.8, 0.8, 0.8), "cloth_h": 0.0}[k]
	return v


## 다 지은 인형 r의 부품을 합친다. 합칠 것이 없으면 null
static func make(r: Node3D) -> RefCounted:
	var b: RefCounted = load("res://scenes/battle/doll_batch.gd").new()
	b.rig = r
	return b if b._build() else null


func _build() -> bool:
	var root: Node3D = rig.root
	var moving := {root: -1}  # 자세가 움직이는 마디 → 번호(부품이 있는 것만 채운다)
	for n: Node3D in rig.j.values():
		moving[n] = -1
	for n: Node in root.find_children("*", "Node3D", true, false):
		if n.has_meta("bow"):  # 시위 두 토막·메긴 화살
			moving[n] = -1
			for p: Node3D in n.get_meta("bow")["parts"].values():
				moving[p] = -1
	var verts := PackedVector3Array()
	var norms := PackedVector3Array()
	var cols := PackedColorArray()
	var uv := PackedVector2Array()
	var uv2 := PackedVector2Array()
	var c0 := PackedVector3Array()
	var c1 := PackedVector3Array()
	var c2 := PackedVector3Array()
	var idx := PackedInt32Array()
	var mats := {}
	var ma := PackedVector4Array()
	var mb := PackedVector4Array()
	var mc := PackedVector4Array()
	var used: Array[MeshInstance3D] = []
	var parts := root.find_children("*", "MeshInstance3D", true, false)
	var keep := {}  # 그 자체가 마디인 부품(얼굴 도트·옷자락)
	for e: Dictionary in rig.face:
		for s: Array in e["sets"].values():
			for d: Array in s[0]:
				keep[d[0]] = true
				parts.append(d[0])  # 얼굴 도트는 몸(root) 밖에 있다
	for mi: MeshInstance3D in parts:
		var m := mi.material_override as ShaderMaterial
		if mi.mesh == null or m == null or m.shader != SHADER:
			continue
		# 부품이 매달린 움직이는 마디와 그 마디에서 본 부품 자리
		var t := Transform3D.IDENTITY
		var bone: Node3D = mi
		var h: float = _param(m, "cloth_h")  # 자락 재질을 복제하면 원본 재질에도 기본값 0이 채워진다 — null이 아니라 0보다 큰지를 본다
		var soft: bool = h > 0.0 or _param(m, "pattern") == 7
		if soft and mi.visible:
			keep[mi] = true
		elif not keep.has(mi):
			if not mi.visible:
				continue
			t = mi.transform
			bone = mi.get_parent()
			var shown := true
			while not moving.has(bone):
				shown = shown and bone.visible
				t = bone.transform * t
				bone = bone.get_parent()
			if not shown:
				continue
		if int(moving.get(bone, -1)) < 0:
			if bones.size() >= BONE_MAX:
				continue
			moving[bone] = bones.size()
			bones.append(bone)
		var fin := int(_param(m, "finish"))
		var ax := t.basis.x if fin > 0 else Vector3.ZERO
		var mk := [m, ax]
		if not mats.has(mk):
			if mats.size() >= MAT_MAX:
				continue
			if h > 0.0:
				_cloth.append([mats.size(), m])
				_md.append(Vector4(-h if m.get_shader_parameter("cloth_end") else h, 0.0, 0.0, m.get_shader_parameter("cloth_all")))
			else:
				_md.append(Vector4.ZERO)
			mats[mk] = mats.size()
			var c := (_param(m, "col") as Color)  # compat 3D는 source_color를 바꾸지 않는다
			var cc := (_param(m, "col2") as Color)
			ma.append(Vector4(c.r, c.g, c.b, _param(m, "pattern")))
			mb.append(Vector4(cc.r, cc.g, cc.b, _param(m, "kind")))
			mc.append(Vector4(ax.x, ax.y, ax.z, fin))
		var tag := Color8(int(moving[bone]), int(mats[mk]), 0)
		# 면 방향: 늘인 부품은 역전치. 배율 차이가 1할 안이면 Godot도 그냥 돌린다(낱개일 때와 같은 음영)
		var bs := (mi.basis if soft else t.basis).get_scale().abs()
		var nb := t.basis
		if bs[bs.min_axis_index()] < bs[bs.max_axis_index()] * 0.9:
			nb = Basis.from_scale(Vector3.ONE / (bs * bs)) if soft else t.basis.inverse().transposed()  # 자락은 마디 행렬에 제 배율이 들어 있다
		var nt := Transform3D(nb, Vector3.ZERO)
		var flip := t.basis.determinant() < 0.0
		for si in mi.mesh.get_surface_count():
			var a := mi.mesh.surface_get_arrays(si)
			var v: PackedVector3Array = a[Mesh.ARRAY_VERTEX]
			var n: PackedVector3Array = a[Mesh.ARRAY_NORMAL]
			var at := verts.size()
			verts.append_array(t * v)
			c0.append_array(v)
			c1.append_array(nt * n)  # 법선 칸은 길이를 1로 맞춰 담아 늘인 부품의 음영이 달라진다 — 길이가 남는 칸에
			c2.append_array(Transform3D(t.basis, Vector3.ZERO) * n)
			norms.append_array(n)
			var tags := PackedColorArray()
			tags.resize(v.size())
			tags.fill(tag)
			cols.append_array(tags)
			uv.append_array(_uv(a[Mesh.ARRAY_TEX_UV], v.size(), fin))
			uv2.append_array(_uv(a[Mesh.ARRAY_TEX_UV2], v.size(), fin))
			var ix: PackedInt32Array = a[Mesh.ARRAY_INDEX] if a[Mesh.ARRAY_INDEX] != null else PackedInt32Array(range(v.size()))
			for i in ix.size():
				ix[i] += at
			if flip:
				ix.reverse()  # 거울 부품: 앞면이 뒤집히지 않게 감는 차례를 바꾼다
			idx.append_array(ix)
		used.append(mi)
	if used.is_empty():
		return false
	var arr := []
	arr.resize(Mesh.ARRAY_MAX)
	arr[Mesh.ARRAY_VERTEX] = verts
	arr[Mesh.ARRAY_NORMAL] = norms
	arr[Mesh.ARRAY_COLOR] = cols
	arr[Mesh.ARRAY_TEX_UV] = uv
	arr[Mesh.ARRAY_TEX_UV2] = uv2
	arr[Mesh.ARRAY_CUSTOM0] = c0.to_byte_array().to_float32_array()
	arr[Mesh.ARRAY_CUSTOM1] = c1.to_byte_array().to_float32_array()
	arr[Mesh.ARRAY_CUSTOM2] = c2.to_byte_array().to_float32_array()
	arr[Mesh.ARRAY_INDEX] = idx
	var am := ArrayMesh.new()
	var f := Mesh.ARRAY_CUSTOM_RGB_FLOAT
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arr, [], {},
		(f << Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT) | (f << Mesh.ARRAY_FORMAT_CUSTOM1_SHIFT) | (f << Mesh.ARRAY_FORMAT_CUSTOM2_SHIFT))
	am.custom_aabb = AABB(Vector3.ONE * -1000.0, Vector3.ONE * 2000.0)  # 마디가 셰이더에서 움직인다 — 창 밖이라고 빠지지 않게
	ma.resize(MAT_MAX)
	mb.resize(MAT_MAX)
	mc.resize(MAT_MAX)
	_md.resize(MAT_MAX)
	mat = ShaderMaterial.new()
	mat.shader = _shader()
	mat.set_shader_parameter("mat_a", ma)
	mat.set_shader_parameter("mat_b", mb)
	mat.set_shader_parameter("mat_c", mc)
	mat.set_shader_parameter("mat_d", _md)
	mesh = MeshInstance3D.new()
	mesh.name = "batch"
	mesh.mesh = am
	mesh.material_override = mat
	mesh.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	rig.add_child(mesh)
	for mi in used:
		if keep.has(mi):
			mi.mesh = null  # 노드는 남아 자리·보임을 알려 준다
		else:
			mi.free()
	_rows.resize(BONE_MAX * 3)
	return true


## 날 마감(finish)만 uv를 쓴다 — 나머지는 0
static func _uv(src: Variant, n: int, fin: int) -> PackedVector2Array:
	var out := PackedVector2Array()
	if fin > 0 and src != null:
		out = src
	out.resize(n)
	return out


## 마디 자리를 셰이더에 넘긴다(자세를 다 정한 뒤). 숨긴 마디(쏘기 전 화살·놓은 무기·감은 눈)는 한 점으로 접는다
func sync() -> void:
	if not rig.is_inside_tree():
		rig._pose_sig = ""  # 나무에 붙은 뒤 첫 자세에서 다시
		return
	var inv := rig.global_transform.affine_inverse()
	for i in bones.size():
		var n := bones[i]
		if not n.is_visible_in_tree():
			for k in 3:
				_rows[i * 3 + k] = Vector4.ZERO
			continue
		var t := inv * n.global_transform
		var b := t.basis
		_rows[i * 3] = Vector4(b.x.x, b.y.x, b.z.x, t.origin.x)
		_rows[i * 3 + 1] = Vector4(b.x.y, b.y.y, b.z.y, t.origin.y)
		_rows[i * 3 + 2] = Vector4(b.x.z, b.y.z, b.z.z, t.origin.z)
	mat.set_shader_parameter("bone_rows", _rows)
	if not _cloth.is_empty():
		for e: Array in _cloth:
			var m: ShaderMaterial = e[1]
			var front: Variant = m.get_shader_parameter("cloth_front")
			if front != null:
				_md[e[0]] = Vector4(_md[e[0]].x, front, m.get_shader_parameter("cloth_back"), _md[e[0]].w)
		mat.set_shader_parameter("mat_d", _md)
