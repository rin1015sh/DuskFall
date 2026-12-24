// 해시계 바늘의 그림자(deck_view.gd): 바닥을 어둡게 곱한다. 가장자리만 살짝 풀리고 끝으로 갈수록 옅다.
shader_type spatial;
render_mode unshaded, cull_disabled, blend_mul, depth_draw_never;
#include "res://scenes/battle/view_clip.gdshaderinc"
varying vec3 wpos;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	float x = abs(UV.x - 0.5) * 2.0;
	float k = smoothstep(1.0, 0.8, x) * smoothstep(0.0, 0.05, UV.y) * smoothstep(0.0, 0.06, 1.0 - UV.y);
	ALBEDO = mix(vec3(1.0), vec3(0.34, 0.3, 0.46), k * 0.86);
}
