shader_type spatial;
// 간이 인형 구멍 메우기(doll_rig.gd — 2026-12-04): 인형 카메라 앞 화면 가득 판. 상하좌우 네 이웃이 모두 몸인데 혼자 빈 바탕인 화소
// (팔과 몸통·다리 사이 1도트 틈 — 동작 중에 깜박이며 '씹혀' 보인다)를 이웃 중 가장 어두운 색의 더 어두운 쪽(틈 그늘)으로 채운다. 나머지는 그대로.
// 빈 바탕 깊이 = 지운 값(이 렌더러는 0 — 거꾸로 깊이, 아니면 1)이라 양끝 둘 다 빈 곳으로 본다.
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, blend_mix, fog_disabled, shadows_disabled;

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform vec3 seam_mul = vec3(0.78, 0.74, 0.84);

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
}

bool empty_at(ivec2 p) {
	float d = texelFetch(depth_tex, p, 0).r;
	return d <= 0.00001 || d >= 0.99999;
}

void fragment() {
	ivec2 lim = ivec2(VIEWPORT_SIZE) - 1;
	ivec2 p = ivec2(floor(FRAGCOORD.xy));
	if (!empty_at(p) || p.x <= 0 || p.y <= 0 || p.x >= lim.x || p.y >= lim.y) {
		discard;
	}
	ivec2 o[4] = ivec2[](ivec2(1, 0), ivec2(-1, 0), ivec2(0, 1), ivec2(0, -1));
	vec3 col = vec3(1.0);
	float lum = 9.0;
	for (int i = 0; i < 4; i++) {
		ivec2 q = p + o[i];
		if (empty_at(q)) {
			discard;
		}
		vec3 c = texelFetch(screen_tex, q, 0).rgb;
		float l = dot(c, vec3(0.3, 0.59, 0.11));
		if (l < lum) {
			lum = l;
			col = c;
		}
	}
	ALBEDO = col * seam_mul;
	ALPHA = 1.0;
}
