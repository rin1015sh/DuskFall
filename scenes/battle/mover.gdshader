// 살아 있는 배경(map_movers.gd): 꼭짓점 색 그대로(빛은 화면 빛 판이 씌운다). glow = 더하는 빛(빛기둥·등불) — 천천히 숨 쉬고 결이 흐른다.
shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_opaque;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float grain = 0.07;
varying vec3 wpos;
varying vec3 lpos;

float h(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

void vertex() {
	lpos = VERTEX;
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	vec2 q = floor(vec2(lpos.x + lpos.z * 0.37, lpos.y + lpos.z * 0.71) * 16.0);
	ALBEDO = COLOR.rgb * (1.0 + (h(q) - 0.5) * grain * 2.0);
}
