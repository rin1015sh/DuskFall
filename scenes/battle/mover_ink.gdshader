// 큰 볼거리의 먹선(2026-12-28 — 사용자: 톱니·추·비계 그림체가 다르다): 그물을 법선 쪽으로 1도트 부풀려 뒷면만 진하게 그린다.
shader_type spatial;
// 깊이를 남기지 않는다(2027-01-01 사용자 — 먹선 바깥에 옅은 선이 한 겹 더 보였다): 깊이를 쓰면 화면 외곽선(pixel_outline)이 먹선의 바깥 도트에 또 긋는다.
// 안 쓰면 그 선이 먹선과 같은 자리에 겹친다. 그래서 불투명한 것이 다 그려진 뒤(투명 단계, 우선순위 INK_PRIO)에 그린다.
render_mode unshaded, cull_front, depth_draw_never;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float width = 0.034;
uniform vec3 ink = vec3(0.012, 0.009, 0.012);
uniform float fade = 1.0;
const float BAYER[16] = {0.03, 0.53, 0.16, 0.66, 0.78, 0.28, 0.91, 0.41, 0.22, 0.72, 0.09, 0.59, 0.97, 0.47, 0.84, 0.34};
varying vec3 wpos;

void vertex() {
	VERTEX += NORMAL * width;
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	// SNAP_V
}

void fragment() {
	// SNAP_F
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
	ALPHA = 1.0;
}
