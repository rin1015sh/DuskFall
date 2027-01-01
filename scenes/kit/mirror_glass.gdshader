// 거울 유리(2026-12-28 — 사용자: 거울이라는 느낌이 안 든다): 비친 하늘(위 밝고 아래 어두운 네 단) + 비낀 빛줄 + 천천히 지나가는 반짝임. UV 0~1 = 유리 면.
shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_opaque;
#include "res://scenes/battle/view_clip.gdshaderinc"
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
	vec2 u = floor(UV * vec2(28.0, 48.0)) / vec2(28.0, 48.0);
	float live = COLOR.a;  // 1 = 깨어 있는 거울, 0.4 = 잠든 거울
	float bend = u.y + 0.05 * sin(u.x * 5.0 + 1.0);
	vec3 c = bend < 0.24 ? vec3(0.62, 0.78, 0.86) : (bend < 0.46 ? vec3(0.36, 0.55, 0.68) : (bend < 0.7 ? vec3(0.17, 0.31, 0.45) : vec3(0.075, 0.15, 0.26)));
	// 비친 바닥 지평과 어렴풋한 사람 그림자
	if (u.y > 0.78) {
		c = vec3(0.2, 0.2, 0.2);
	}
	vec2 p = (u - vec2(0.56, 0.62)) * vec2(1.0, 1.7);
	if ((length(p * vec2(1.9, 1.0)) < 0.24 && u.y > 0.45) || length((u - vec2(0.56, 0.4)) * vec2(1.0, 1.7)) < 0.075) {
		c *= 0.45;
	}
	float d = u.x + u.y * 0.62;
	if ((d > 0.3 && d < 0.42) || (d > 0.47 && d < 0.5)) {
		c = mix(c, vec3(0.92, 0.97, 1.0), 0.72);
	}
	float sweep = fract(TIME * 0.11 + wpos.x * 0.07) * 3.4 - 0.6;
	if (live > 0.7 && abs(d - sweep) < 0.045) {
		c = mix(c, vec3(1.2, 1.15, 0.95), 0.8);
	}
	c = mix(vec3(dot(c, vec3(0.33))) * 0.5, c, clamp(live * 1.1, 0.0, 1.0));
	ALBEDO = c * COLOR.rgb;
}
