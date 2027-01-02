shader_type spatial;
// 허공에 뜬 맵의 발밑 하늘(void_sky.gd — 2026-12-24 호박 정원). 아래로 아득한 노을 구름 바다. 1/32칸 도트 격자, 색은 몇 단으로 끊는다(먹선 화풍).
render_mode unshaded, cull_disabled, fog_disabled, shadows_disabled;

uniform vec3 hi : source_color = vec3(0.98, 0.68, 0.36);
uniform vec3 mid : source_color = vec3(0.66, 0.36, 0.33);
uniform vec3 lo : source_color = vec3(0.27, 0.18, 0.31);
uniform float drift = 0.0;     // 구름이 흐르는 빠르기(멈춘 저녁 = 0)
uniform vec2 sun = vec2(0.0, 0.0);  // 발밑 해 자리(세계 칸)
uniform float sun_r = 0.0;

uniform float night_x = 1e6;     // 이 가로 자리부터는 굴·지하 구역 — 하늘이 비치지 않는다(2026-12-29)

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

float fbm(vec2 p) {
	return noise(p) * 0.55 + noise(p * 2.1 + 3.7) * 0.29 + noise(p * 4.3 + 9.1) * 0.16;
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec3 cam = INV_VIEW_MATRIX[3].xyz;
	vec2 p = wpos.xz - cam.xz * 0.45;  // 멀리 있으니 카메라를 덜 따라온다
	p.x += floor(TIME * 4.0) / 4.0 * drift;
	p = floor(p * vec2(32.0, 25.0)) / vec2(32.0, 25.0);
	// 구름 층 셋: 멀수록 어둡고 납작하다
	float a = fbm(p * vec2(0.07, 0.16));
	float b = fbm(p * vec2(0.13, 0.3) + 21.0);
	float d = noise(p * vec2(5.0, 8.0)) * 0.03;  // 단 경계를 4~6도트 덩이로 흔든다(1도트 점묘는 외톨이 점 띠로 보였다 — 2027-01-02)
	vec3 c = mix(lo, mid, floor(clamp((a + d - 0.28) * 2.4, 0.0, 1.0) * 5.0) / 5.0);
	float top = smoothstep(0.5, 0.74, b + d);
	c = mix(c, mix(mid, hi, 0.45), floor(top * 4.0) / 4.0 * 0.75);
	float rim = step(0.62, b + d) * (1.0 - step(0.66, b + d));  // 구름 윗자락 빛
	c = mix(c, hi, rim * 0.5);
	if (sun_r > 0.0) {
		float q = length((wpos.xz - sun) * vec2(1.0, 1.25));
		float h = clamp(1.0 - (q - sun_r) / 14.0, 0.0, 1.0);
		c = mix(c, hi, floor(h * h * 6.0) / 6.0 * 0.7);
		if (q < sun_r) {
			c = mix(vec3(1.0, 0.86, 0.56), hi, step(sun_r * 0.86, q));
		}
	}
	if (wpos.x > night_x) {
		c = vec3(0.004, 0.004, 0.006);
	}
	ALBEDO = c;
	ALPHA = 1.0;  // 빛 판(124·125) 뒤에 그린다 — 땅 그림자가 하늘에 지지 않고 제 밝기 그대로
}
