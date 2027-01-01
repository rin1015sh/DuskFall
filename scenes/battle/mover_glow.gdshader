// 빛기둥·등불 후광(map_movers.gd): 더하는 빛. UV.y = 줄기를 따라(0 = 근원), UV.x = 폭. 도트 박자(초당 8번)로 결이 흐른다.
shader_type spatial;
render_mode unshaded, cull_disabled, blend_add, depth_draw_never;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float speed = 0.06;
uniform float streak = 0.5;  // 줄기 안 세로 결
uniform float amount = 1.0;
varying vec3 wpos;

float h(float p) {
	return fract(sin(p * 127.1) * 43758.5453);
}

float vn(float p) {
	float i = floor(p);
	return mix(h(i), h(i + 1.0), smoothstep(0.0, 1.0, fract(p)));
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	// SNAP_V
}

void fragment() {
	// SNAP_F
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	float t = floor(TIME * 8.0) / 8.0;
	float s = mix(1.0, 0.45 + 0.9 * vn(UV.x * 9.0 + t * speed * 9.0) * vn(UV.x * 23.0 - t * speed * 5.0 + 40.0) * 2.0, streak);
	ALBEDO = COLOR.rgb * COLOR.a * s * amount * (0.93 + 0.07 * sin(t * 1.3));
}
