shader_type spatial;
// 물: 깊이(바닥까지 두께)로 색 — 물가는 옅고 맑게, 깊은 곳은 진한 청록. 물결 도트가 흐르고, 물가에 흰 거품 테.
// 하늘 반사 대신 해질녘 빛 띠(빛 쪽 위 가장자리) — 셀 단계 옵션.
render_mode blend_mix, depth_draw_never, cull_disabled, diffuse_lambert, specular_disabled, unshaded;

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D ripple : source_color, filter_nearest, repeat_enable;
uniform vec3 shallow : source_color = vec3(0.35, 0.52, 0.5);
uniform vec3 deep : source_color = vec3(0.08, 0.16, 0.21);
uniform vec3 glint : source_color = vec3(0.95, 0.8, 0.5);
uniform vec3 foam : source_color = vec3(0.85, 0.9, 0.86);
uniform float depth_scale = 1.6;
uniform float time_off = 0.0;
uniform int bands = 0;
uniform float bright = 1.0;
uniform vec2 flow = vec2(0.6, 0.0);
uniform float glint_k = 0.6;

varying vec3 wpos;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	float d = texture(depth_tex, SCREEN_UV).r;
	vec3 ndc = vec3(SCREEN_UV, d) * 2.0 - 1.0;
	vec4 v = INV_PROJECTION_MATRIX * vec4(ndc, 1.0);
	v.xyz /= v.w;
	float thick = length(v.xyz - VERTEX);
	float k = clamp(thick / depth_scale, 0.0, 1.0);
	if (bands > 0) k = floor(k * float(bands) + 0.5) / float(bands);
	vec3 c = mix(shallow, deep, k);
	vec2 uv = wpos.xz * 0.5 + flow * time_off;
	float r1 = texture(ripple, uv).a;
	float r2 = texture(ripple, uv * vec2(1.0, 1.0) + vec2(0.37, 0.61) - flow * time_off * 0.5).a;
	float rip = max(r1, r2 * 0.6);
	c = mix(c, glint, rip * glint_k * (1.0 - k * 0.5));
	float f = 1.0 - smoothstep(0.05, 0.22, thick);
	if (bands > 0) f = step(0.5, f);
	c = mix(c, foam, f * 0.85);
	ALBEDO = c * bright;
	ALPHA = mix(0.55, 0.95, k);
}
