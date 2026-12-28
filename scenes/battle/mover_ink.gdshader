// 큰 볼거리의 먹선(2026-12-28 — 사용자: 톱니·추·비계 그림체가 다르다): 그물을 법선 쪽으로 1도트 부풀려 뒷면만 진하게 그린다.
shader_type spatial;
render_mode unshaded, cull_front;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float width = 0.034;
uniform vec3 ink = vec3(0.012, 0.009, 0.012);
uniform float fade = 1.0;
const float BAYER[16] = {0.03, 0.53, 0.16, 0.66, 0.78, 0.28, 0.91, 0.41, 0.22, 0.72, 0.09, 0.59, 0.97, 0.47, 0.84, 0.34};
varying vec3 wpos;

void vertex() {
	VERTEX += NORMAL * width;
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	if (fade < 1.0) {
		ivec2 px = ivec2(FRAGCOORD.xy) % 4;
		if (BAYER[px.y * 4 + px.x] > fade) {
			discard;
		}
	}
	ALBEDO = ink;
}
