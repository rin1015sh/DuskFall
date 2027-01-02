shader_type spatial;
// 낭떠러지 허리에 걸려 천천히 흐르는 안개 한 겹(void_sky.gd — 2026-12-24 저녁의 집). 도트 격자, 짙기는 네 단.
render_mode unshaded, cull_disabled, fog_disabled, shadows_disabled, depth_draw_never;

uniform vec3 col : source_color = vec3(0.78, 0.83, 0.86);
uniform float seed = 0.0;
uniform float speed = 0.12;
varying vec3 wpos;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(41.3, 289.1))) * 43758.5);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec2 p = floor(wpos.xz * vec2(32.0, 25.0)) / vec2(32.0, 25.0);
	p.x += floor(TIME * 6.0) / 6.0 * speed;
	float a = noise(p * vec2(0.16, 0.42) + seed) * 0.6 + noise(p * vec2(0.4, 0.95) - seed) * 0.28 + noise(p * vec2(1.1, 2.2)) * 0.12;
	a -= (1.0 - COLOR.a) * 0.42;  // 안개 판의 끝(땅 밑 두 칸 안쪽)으로 갈수록 뜯겨 사라진다 — 곧은 세로 경계가 벼랑에 보였다(2027-01-02)
	ALBEDO = col * (0.92 + 0.12 * step(0.62, a));
	ALPHA = floor(smoothstep(0.44, 0.82, a) * 5.0) / 5.0 * 0.55;
}
