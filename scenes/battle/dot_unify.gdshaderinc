// 그림 1도트 = 버퍼 2×2화소. 지형·건물처럼 그물로 그린 것은 가장자리가 반 도트씩 어긋난다(2027-01-02) → 도트마다 대표 화소(가운데) 하나로 통일한다.
// 화면 판 셋(dot_unify 색 → 빛 판 → 외곽선)이 모두 이 함수로 같은 화소를 고른다. 캐릭터·몬스터는 본래 반 도트라 제 화소 그대로(actor_mask).
// 쓰기 전에 depth_tex(hint_depth_texture)와 actor_mask.gdshaderinc가 있어야 한다.
vec3 dot_world(ivec2 p, vec2 vp, mat4 inv_proj, mat4 inv_view) {
	vec4 v = inv_proj * vec4(vec3((vec2(p) + 0.5) / vp, texelFetch(depth_tex, p, 0).r) * 2.0 - 1.0, 1.0);
	return (inv_view * (v / v.w)).xyz;
}

ivec2 dot_mid(ivec2 p, int t) {
	return (p / t) * t + ivec2(t / 2);
}

ivec2 dot_rep(ivec2 p, int t, vec2 vp, mat4 inv_proj, mat4 inv_view) {
	ivec2 c = min(dot_mid(p, t), ivec2(vp) - 1);
	if (c == p || actor_n == 0) {
		return c;
	}
	return on_actor(dot_world(p, vp, inv_proj, inv_view)) || on_actor(dot_world(c, vp, inv_proj, inv_view)) ? p : c;
}
