shader_type spatial;
// 닿은 그늘(2026-12-23, 시안 05 — 옛 안쪽 선 대신): 인형 카메라 앞 화면 가득 판. 빛이 오는 왼쪽 위에 앞선 부위가 있으면 1~2도트를 그늘로 눌러
// 머리가 가슴에, 팔이 옆구리에, 허리띠가 자락에 드리운다. 선이 아니라 그늘이라 윤곽에 줄이 서지 않는다.
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, blend_mul, fog_disabled, shadows_disabled;

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform float depth_range = 399.0;
uniform float amount = 0.85;
uniform int px = 1;  // 큰 생물은 그늘도 2도트 단위로

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
}

float dep(ivec2 p, ivec2 lim) {
	return texelFetch(depth_tex, clamp(p, ivec2(0), lim), 0).r;
}

bool none(float d) {
	return d <= 0.00001 || d >= 0.99999;
}

void fragment() {
	ivec2 lim = ivec2(VIEWPORT_SIZE) - 1;
	ivec2 p = ivec2(floor(FRAGCOORD.xy));
	float d = dep(p, lim);
	vec3 o = vec3(1.0);
	if (!none(d)) {
		for (int i = 1; i <= 2; i++) {
			float n = dep(p + ivec2(-i, -i) * px, lim);
			float g = (n - d) * depth_range / float(px);  // 거꾸로 깊이 — 클수록 앞
			if (!none(n) && g > 1.6 && g < 14.0) o = mix(vec3(1.0), i == 1 ? vec3(0.56, 0.54, 0.66) : vec3(0.7, 0.68, 0.78), amount);
			if (o.r < 1.0) break;
		}
	}
	ALBEDO = o;
}
