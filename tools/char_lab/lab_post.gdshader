shader_type spatial;
// 캐릭터 시안 전용 뒤처리(게임은 쓰지 않는다): 겹친 부위 안쪽 선(line)과 닿은 그늘(contact — 머리가 가슴에, 팔이 몸통에 드리우는 1~2도트 그늘).
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, blend_mul, fog_disabled, shadows_disabled;
uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform float depth_range = 399.0;
uniform float line = 0.0;      // 0 = 없음, 1 = 가장 짙게
uniform float line_step = 2.2; // 이만큼(인형 단위) 앞에 있으면 겹친 부위
uniform float contact = 0.0;
uniform int px = 1;            // 도트 배율(고밀도 시안은 2)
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
		ivec2 off[4] = ivec2[](ivec2(1, 0), ivec2(-1, 0), ivec2(0, 1), ivec2(0, -1));
		float jump = 0.0;
		for (int i = 0; i < 4; i++) {
			float n = dep(p + off[i], lim);
			if (!none(n)) jump = max(jump, (n - d) * depth_range);  // 거꾸로 깊이 — 클수록 앞
		}
		if (line > 0.0 && jump > line_step * float(px)) o = mix(vec3(1.0), vec3(0.42, 0.34, 0.32), line);
		else if (contact > 0.0) {
			for (int i = 1; i <= 2; i++) {
				float n = dep(p + ivec2(-i, -i * 1) * px, lim);  // 빛은 왼쪽 위 → 왼쪽 위에 앞선 부위가 있으면 그늘
				float g = (n - d) * depth_range / float(px);
				if (!none(n) && g > 1.6 && g < 14.0) o = mix(vec3(1.0), vec3(0.6, 0.58, 0.68), contact);
			}
		}
	}
	ALBEDO = o;
}
