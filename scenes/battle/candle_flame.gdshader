// 상 위 촛불(table_mesh.gd): 꼭짓점 색 그대로, 끝(UV.y = 1)만 초당 8박자로 한 도트 흔들린다. 자리마다 박자가 다르다.
shader_type spatial;
render_mode unshaded, cull_disabled;
#include "res://scenes/battle/view_clip.gdshaderinc"

varying vec3 wpos;

void vertex() {
	float t = floor(TIME * 8.0);
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float s = fract(sin(t * 12.9 + floor(wpos.x + 0.5) * 7.3 + floor(wpos.z) * 3.1) * 437.5);
	VERTEX.x += (floor(s * 3.0) - 1.0) * 0.031 * UV.y;
	VERTEX.y += (s - 0.5) * 0.06 * UV.y;
	// SNAP_V
}

void fragment() {
	// SNAP_F
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	ALBEDO = COLOR.rgb;
}
