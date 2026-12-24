shader_type spatial;
// 높은 꼭대기 뒤의 노을 하늘과 큰 해(sky_stage.gd). 도트 격자(1/32칸)에 맞춰 색을 몇 단으로 끊는다 — 먹선 화풍.
render_mode unshaded, cull_disabled, fog_disabled, shadows_disabled;

uniform vec2 size = vec2(64.0, 44.0);
uniform vec2 sun_at = vec2(0.0, 10.0);  // 판 가운데에서 잰 해 가운데(칸, 위가 +)
uniform float sun_r = 5.5;
uniform float horizon = 4.0;            // 지평선 높이(칸)
uniform float gain = 1.0;

float hash(vec2 p) {
	return fract(sin(dot(p, vec2(41.3, 289.1))) * 43758.5);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

void fragment() {
	vec2 p = (UV - 0.5) * size * vec2(1.0, -1.0);
	p = floor(p * 32.0) / 32.0;
	float up = p.y - horizon;
	// 하늘: 지평선 주황 → 위로 붉은 보라 → 남보라, 여섯 단
	float k = clamp(up / 16.0, 0.0, 1.0);
	k = floor(k * 9.0 + (hash(floor(p * 32.0)) - 0.5) * 0.35) / 9.0;
	vec3 c = mix(vec3(0.86, 0.46, 0.2), vec3(0.52, 0.25, 0.27), smoothstep(0.0, 0.45, k));
	c = mix(c, vec3(0.23, 0.16, 0.28), smoothstep(0.4, 1.0, k));
	// 해 둘레 빛무리(단)
	float d = length(p - sun_at);
	float halo = clamp(1.0 - (d - sun_r) / 9.0, 0.0, 1.0);
	c = mix(c, vec3(1.0, 0.7, 0.32), floor(halo * halo * 6.0) / 6.0 * 0.55);
	// 가로로 길게 멈춘 구름 띠
	float cl = noise(vec2(p.x * 0.16, p.y * 1.1)) * 0.65 + noise(vec2(p.x * 0.5 + 7.0, p.y * 2.6)) * 0.35;
	c = mix(c, mix(vec3(0.38, 0.2, 0.26), vec3(0.95, 0.56, 0.3), halo), step(0.63, cl) * 0.6);
	if (d < sun_r) {
		float r = d / sun_r;
		c = r > 0.94 ? vec3(1.0, 0.66, 0.26) : (r > 0.8 ? vec3(1.0, 0.8, 0.42) : vec3(1.0, 0.92, 0.66));
		c = mix(c, vec3(1.0, 0.72, 0.36), step(0.7, noise(vec2(p.x * 0.5, p.y * 3.2))) * 0.5);
	}
	// 지평선 아래: 멀리 내려다보이는 도시·들(먼 안개 속 지붕 윤곽)
	if (up < 0.0) {
		// 안개 층: 가로로 긴 덩이 몇 단. 지평선 가까이에만 지붕·탑 윤곽
		vec3 land = mix(vec3(0.56, 0.31, 0.24), vec3(0.2, 0.15, 0.22), clamp(-up / 11.0, 0.0, 1.0));
		float fog = noise(vec2(p.x * 0.12, up * 0.7)) * 0.7 + noise(vec2(p.x * 0.4 + 3.0, up * 1.9)) * 0.3;
		c = mix(land, land * vec3(1.32, 1.24, 1.2), floor(fog * 4.0) / 4.0);
		for (int i = 0; i < 3; i++) {
			float w = 0.55 + float(i) * 0.3;
			float col = floor(p.x / w + float(i) * 5.3);
			float roof = 0.18 + hash(vec2(col, float(i))) * 0.4 + step(0.93, hash(vec2(col, float(i) + 9.0))) * 0.55;
			float base = -0.35 - float(i) * 0.75;
			if (up < base + roof && up > base - 0.5) {
				c = mix(c, vec3(0.36, 0.19, 0.2) * (1.0 - float(i) * 0.14), clamp((up - base + 0.5) * 1.6, 0.0, 1.0) * 0.8);
			}
		}
		c = mix(c, vec3(0.9, 0.5, 0.24), clamp(1.0 + up / 1.6, 0.0, 1.0) * 0.6);
	}
	ALBEDO = c * gain;
	ALPHA = 1.0;  // 빛 판 뒤에 그려 제 밝기 그대로(render_priority 127)
}
