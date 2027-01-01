// 입체 소품이 바닥에 드리우는 그늘(seat_mesh.gd): 키트 그림에 구워진 그늘과 같은 색·진하기. 경계를 흐리지 않는다.
shader_type spatial;
render_mode unshaded, cull_disabled, blend_mix, depth_draw_never;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform vec4 shade : source_color = vec4(0.039, 0.035, 0.059, 0.45);
varying vec3 wpos;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	// SNAP_V
}

void fragment() {
	// SNAP_F
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	ALBEDO = shade.rgb;
	ALPHA = shade.a;
}
