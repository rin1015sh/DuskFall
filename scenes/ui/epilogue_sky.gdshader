shader_type canvas_item;
// 에필로그 하늘과 앞 풍경(epilogue_screen.gd). 화면을 dot 크기 도트로 끊고 색을 몇 단으로 — 먹선 화풍(docs/art/INK_STYLE.md).
// land(epilogue_land.gd가 그린 도트 그림): r = 멀고 가까움(0 멀다 ~ 1 가깝다), g = 등불, b = 해를 받는 윗가장자리, a = 있음.
uniform sampler2D land : filter_nearest, repeat_disable;
uniform sampler2D land_prev : filter_nearest, repeat_disable;
uniform float swap = 1.0;        // 앞 풍경 바뀜(0 이전 → 1 지금)
uniform vec2 dots = vec2(480.0, 270.0);
uniform float horizon = 0.5;    // 지평선(위에서 화면 비율)
uniform float sun_y = 0.2;       // 해 가운데가 지평선 위로 얼마나(화면 높이 비율, 음수 = 졌다)
uniform float night = 0.0;
uniform float ash = 0.0;         // 재가 날린다(산산이 깨진 결말)
uniform float flash = 0.0;
uniform int mark = 0;            // 손등의 표식: 0 없음 1 반원 2 원 3 가는 선

float hash(vec2 p) {
	vec3 a = fract(vec3(p.xyx) * vec3(0.1031, 0.1030, 0.0973));
	a += dot(a, a.yzx + 33.33);
	return fract((a.x + a.y) * a.z);
}

float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), f.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), f.x), f.y);
}

vec4 ground(sampler2D tex, vec2 uv, vec3 warm) {
	vec4 l = texture(tex, uv);
	vec3 far = mix(vec3(0.5, 0.27, 0.27), vec3(0.17, 0.2, 0.31), night);
	vec3 near = mix(vec3(0.13, 0.08, 0.12), vec3(0.045, 0.05, 0.09), night);
	vec3 c = mix(far, near, floor(l.r * 12.0 + 0.5) / 12.0);
	c = mix(c, warm, l.b * 0.6 * (1.0 - l.r * 0.45));
	c = mix(c, vec3(1.0, 0.74, 0.36), l.g);
	return vec4(c, l.a);
}

void fragment() {
	vec2 q = floor(UV * dots);
	vec2 uv = (q + 0.5) / dots;
	float asp = dots.x / dots.y;
	vec2 p = vec2((uv.x - 0.5) * asp, horizon - uv.y);  // 지평선 가운데가 0, 위가 +
	float up = max(p.y, 0.0) / horizon;
	float jit = (hash(q) - 0.5) * 0.045;
	float k = floor((up + jit) * 11.0) / 11.0;
	vec3 day = mix(vec3(0.88, 0.48, 0.21), vec3(0.53, 0.25, 0.27), smoothstep(0.0, 0.5, k));
	day = mix(day, vec3(0.2, 0.14, 0.26), smoothstep(0.4, 1.0, k));
	vec3 dark = mix(vec3(0.2, 0.22, 0.35), vec3(0.05, 0.06, 0.13), smoothstep(0.0, 0.8, k));
	vec3 c = mix(day, dark, night);
	// 별: 밤에만. 드문 큰 별은 십자로 반짝인다
	float st = hash(q + 3.0);
	float tw = 0.6 + 0.4 * sin(TIME * (0.6 + st * 2.0) + st * 80.0);
	c += vec3(0.75, 0.8, 0.9) * step(0.9972, st) * tw * smoothstep(0.45, 1.0, night) * step(0.0, p.y);
	vec2 cell = floor(q / 44.0);
	vec2 ctr = floor((cell + 0.2 + 0.6 * vec2(hash(cell), hash(cell + 9.0))) * 44.0);
	vec2 dq = abs(q - ctr);
	if (hash(cell + 21.0) > 0.8 && (dq.x + dq.y < 1.5 || (dq.x * dq.y < 0.5 && dq.x + dq.y < 2.5 + tw))) {
		c = mix(c, vec3(0.95, 0.93, 0.85), smoothstep(0.55, 1.0, night) * tw * step(0.03, p.y));
	}
	// 해와 빛무리
	float r = 0.18;
	float d = length(p - vec2(0.0, sun_y));
	float halo = clamp(1.0 - (d - r) / 0.42, 0.0, 1.0) * smoothstep(-0.5, 0.05, sun_y);
	c = mix(c, vec3(1.0, 0.68, 0.3), floor(halo * halo * 6.0 + jit * 4.0) / 6.0 * 0.6);
	float cl = noise(vec2(p.x * 3.4 + TIME * 0.004, p.y * 24.0)) * 0.65 + noise(vec2(p.x * 11.0 + 7.0, p.y * 60.0)) * 0.35;
	c = mix(c, mix(mix(vec3(0.38, 0.2, 0.26), vec3(0.11, 0.12, 0.2), night), vec3(0.96, 0.57, 0.3), halo), step(0.62, cl) * 0.55);
	if (d < r && p.y > -0.015) {
		float rr = d / r;
		c = rr > 0.95 ? vec3(1.0, 0.66, 0.26) : (rr > 0.82 ? vec3(1.0, 0.8, 0.42) : vec3(1.0, 0.93, 0.68));
		c = mix(c, vec3(1.0, 0.72, 0.36), step(0.7, noise(vec2(p.x * 12.0, p.y * 70.0))) * 0.5);
	}
	// 손등의 표식이 하늘에 비친다
	if (mark > 0) {
		vec2 m = p - vec2(0.0, 0.27);
		float md = length(m);
		float ring = step(abs(md - 0.12), 0.0052);
		float on = 0.0;
		if (mark == 1) {
			on = max(ring * step(0.0, m.y), step(abs(m.y), 0.003) * step(abs(m.x), 0.17));
		} else if (mark == 2) {
			on = max(ring, step(abs(md - 0.095), 0.003));
		} else {
			on = step(abs(m.y), 0.003) * step(abs(m.x), 0.15) * step(0.16, hash(vec2(q.x, 4.0)));
		}
		vec3 gold = mark == 3 ? vec3(0.78, 0.66, 0.62) : vec3(1.0, 0.86, 0.5);
		c = mix(c, gold, on * (0.8 + 0.2 * sin(TIME * 1.4)));
		c += gold * exp(-abs(md - 0.12) * 26.0) * (mark == 3 ? 0.0 : 0.16);
	}
	// 앞 풍경
	vec3 warm = mix(vec3(1.0, 0.66, 0.36), vec3(0.42, 0.5, 0.7), night);
	vec4 a = ground(land_prev, uv, warm);
	vec4 b = ground(land, uv, warm);
	vec3 ca = mix(c, a.rgb, a.a);
	vec3 cb = mix(c, b.rgb, b.a);
	c = mix(ca, cb, step(hash(q + 50.0), swap));  // 도트가 흩어지며 바뀐다
	// 날리는 재
	if (ash > 0.0) {
		vec2 f = floor(vec2(q.x + TIME * 9.0 + sin(TIME * 0.7 + q.y * 0.05) * 4.0, q.y - TIME * 13.0));
		c = mix(c, vec3(0.72, 0.68, 0.66), step(0.9955, hash(f)) * ash);
	}
	c = mix(c, vec3(1.0, 0.95, 0.82), flash);
	COLOR = vec4(c, 1.0);
}
