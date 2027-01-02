shader_type spatial;
// 드리운 그늘 띠(풀 턱 밑·기둥 옆·액자 밑 — terrain_ruin.make_veil): 꼭짓점 색 그대로 비치게. 꼭짓점을 화면 도트 경계에 맞춰 띠가 반 도트로 잘리지 않는다(2027-01-02)
render_mode unshaded, cull_disabled, blend_mix, depth_draw_never, shadows_disabled;
global uniform float dot_px;

void vertex() {
	vec4 p = PROJECTION_MATRIX * (MODELVIEW_MATRIX * vec4(VERTEX, 1.0));
	vec2 dots = VIEWPORT_SIZE / max(dot_px, 1.0) * 0.5;  // 화면 반쪽의 도트 수(pixel_view가 짝수로 맞춘다)
	p.xy = floor(p.xy / p.w * dots + 0.5) / dots * p.w;
	POSITION = p;
}

void fragment() {
	ALBEDO = COLOR.rgb;
	ALPHA = COLOR.a;
}
