extends "res://tests/test_case.gd"
## 캐릭터 가리기(2026-12-23 — scenes/battle/actor_mask.gd): 외곽선 건너뛰기·빛 줄이기가 쓰는 판 자리

const Mask := preload("res://scenes/battle/actor_mask.gd")


func test_shader_and_script_agree_on_size() -> void:
	var inc := FileAccess.get_file_as_string("res://scenes/battle/actor_mask.gdshaderinc")
	assert_true(inc.contains("actor_box[%d]" % Mask.MAX), "배열 크기")
	for f: String in ["pixel_outline", "pixel_light"]:
		assert_true(FileAccess.get_file_as_string("res://scenes/battle/%s.gdshader" % f).contains("on_actor("), f)


func test_empty_views_turn_mask_off() -> void:
	assert_eq(Mask.boxes({}, Vector3.ZERO)[0].size(), 0)
	var m := ShaderMaterial.new()
	m.shader = preload("res://scenes/battle/pixel_outline.gdshader")
	Mask.apply([m, null], {}, Vector3.ZERO)
	assert_eq(int(m.get_shader_parameter("actor_n")), 0)
