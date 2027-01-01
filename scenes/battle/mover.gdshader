// 살아 있는 배경(map_movers.gd): 꼭짓점 색 그대로(빛은 화면 빛 판이 씌운다). glow = 더하는 빛(빛기둥·등불) — 천천히 숨 쉬고 결이 흐른다.
shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_opaque;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float grain = 0.07;
uniform float fade = 1.0;  // 닳아 비치는 물건(소품 alpha): 도트 점묘로 뚫는다
const float BAYER[16] = {0.03, 0.53, 0.16, 0.66, 0.78, 0.28, 0.91, 0.41, 0.22, 0.72, 0.09, 0.59, 0.97, 0.47, 0.84, 0.34};
varying vec3 wpos;
varying vec3 lpos;

float h(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float vn(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1.0, 0.0)), f.x), mix(h(i + vec2(0.0, 1.0)), h(i + vec2(1.0, 1.0)), f.x), f.y);
}

void vertex() {
	lpos = VERTEX;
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
	// 붓 얼룩(6도트) + 결(2도트) — 두 단으로 끊는다(먹선 화풍: 매끈한 플라스틱 면이 되지 않게)
	vec2 q = floor(vec2(lpos.x + lpos.z * 0.37, lpos.y + lpos.z * 0.71) * 16.0);
	float blot = vn(q / 5.0) * 0.7 + vn(q / 2.0 + 19.0) * 0.3;
	float k = blot > 0.66 ? 1.13 : (blot < 0.34 ? 0.84 : 1.0);
	k *= 1.0 + (h(q) - 0.5) * grain * 2.0;
	ALBEDO = COLOR.rgb * k;
}
