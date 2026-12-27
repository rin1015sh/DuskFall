// 물(2026-12-27 전면 개선) — overlay.gdshader가 물 표면(물·깊은 물·전기 물)에 쓴다. 수심·흐름·바위 자료는 water_field.gd.
// 차례: 물결 높이 → 기울기(해 쪽 면 밝게·반대쪽 어둡게) → 바닥(비치는 자갈·수초 + 일렁이는 빛) → 수심 색 다섯 단
//       → 비친 세계(물결 기울기만큼 어긋남) → 해 비친 마루 → 바위·벼랑·폭포 거품 → 물가(젖은 땅·밀려오는 거품 두 줄).
// 모든 셈은 도트 자리(ps)에서 하고 색은 단으로 끊는다 — 번지는 그라데이션·흩뿌린 점은 쓰지 않는다.
uniform sampler2D w_field : filter_linear, repeat_disable;
uniform sampler2D w_rocks : filter_nearest, repeat_disable;
uniform sampler2D w_noise : filter_linear, repeat_enable;
uniform sampler2D w_bed : source_color, filter_nearest, repeat_enable;
uniform bool w_ready = false;
uniform float w_wind = 1.0;  // 바람(맵 art.water.wind — 실내·지하는 0.3)

const float W_SIN = 0.7806247498;

vec4 wn(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return texture(w_noise, (i + f + 0.5) / 64.0);
}

// 물결 높이(0~1쯤): 큰 너울 + 물결 + 잔물결. 가로로 긴 마루가 서로 다른 쪽·빠르기로 흘러 겹친다
float wave_at(vec2 p, vec2 warp, float t) {
	vec2 q = p + warp;
	float a = wn(q * vec2(0.42, 1.05) + vec2(t * 0.05, -t * 0.11)).x;
	float b = wn(q * vec2(1.05, 2.5) + vec2(-t * 0.12, -t * 0.17) + 7.3).y;
	float c = wn(q * vec2(2.3, 5.2) + vec2(t * 0.21, -t * 0.13) + 3.1).z;
	return a * 0.5 + b * 0.36 + c * 0.14;
}

// 흐르는 물: 두 박자로 되감으며 흐름을 따라 옮긴다(굽은 물길에서도 무늬가 늘어나지 않는다)
float wave_flow(vec2 p, vec2 warp, vec2 v, float t) {
	float p0 = fract(t * 0.22);
	float p1 = fract(t * 0.22 + 0.5);
	float k = abs(p0 * 2.0 - 1.0);
	float a = wave_at(p - v * (p0 - 0.5) * 3.2, warp, t * 0.6);
	float b = wave_at(p - v * (p1 - 0.5) * 3.2 + 5.7, warp, t * 0.6);
	return mix(a, b, k);
}

struct Water {
	float depth;
	float slope;   // + = 해(북서)를 보는 면
	float height;
	float churn;   // 바위·폭포 둘레의 부서진 물 0~1
	float open;
	vec2 flow;
	int face;      // -2 골 · -1 그늘 면 · 0 · 1 밝은 면 · 2 마루
};

Water water_wave(vec2 ps, float m, float t) {
	Water w;
	// 칸 자료를 잡음으로 비켜 읽는다 — 칸 모양이 물에 보이지 않게
	vec4 jog = wn(ps * 0.55 + 27.0);
	vec4 f = texture(w_field, (ps + (jog.xy - 0.5) * 1.5) / vec2(map_size));
	w.flow = (f.gb - 0.502) * 2.0;
	if (length(w.flow) < 0.06) w.flow = vec2(0.0);
	w.open = f.a;
	vec4 slow = wn(ps * vec2(0.23, 0.31) + vec2(t * 0.02, 0.0));
	// 바닥의 웅덩이와 모래톱: 가운데로 갈수록 무조건 깊지는 않다
	float bed = wn(ps * vec2(0.36, 0.44) + 19.0).w;
	w.depth = clamp(f.r + (bed - 0.5) * 0.32 * smoothstep(0.08, 0.3, f.r), 0.0, 1.0);
	// 바위·폭포 밑
	vec4 rk = texelFetch(w_rocks, clamp(ivec2(floor(ps)), ivec2(0), map_size - 1), 0);
	w.churn = 0.0;
	vec2 push = vec2(0.0);
	if (rk.b > 0.01) {
		vec2 o = ps - (floor(ps) + 0.5) - (rk.rg - 0.502) * 4.0;  // 바위 가운데 → 나
		float r = length(o * vec2(1.0, rk.a > 0.5 ? 1.2 : 2.1));  // 바위 밑동은 납작한 타원
		float e = r - rk.b;
		vec2 od = o / max(r, 0.01);
		if (rk.a > 0.5) {
			w.churn = 1.0 - smoothstep(-0.05, 1.15, e + (slow.y - 0.5) * 0.7);
			w.flow += od * w.churn * 0.9;
		} else {
			float sp = length(w.flow);
			vec2 fd = sp > 0.0 ? w.flow / sp : vec2(0.0, 1.0);
			float side = dot(o, vec2(-fd.y, fd.x));
			push = vec2(-fd.y, fd.x) * sign(side) * (1.0 - smoothstep(0.0, 0.9, e)) * sp;  // 비켜 흐른다
			float along = dot(o, fd);
			float wake = step(0.0, along) * (1.0 - smoothstep(0.4, 1.6, along)) * (1.0 - smoothstep(rk.b * 0.5, rk.b * 1.5, abs(side))) * sp;
			w.churn = max((1.0 - smoothstep(0.02, 0.28, e)) * 0.75, wake * 0.8);
		}
	}
	w.flow += push;
	vec2 warp = (wn(ps * 0.5 + vec2(0.0, t * 0.03)).xy - 0.5) * vec2(1.2, 0.6);
	w.height = wave_flow(ps, warp, w.flow, t);
	float h2 = wave_flow(ps + vec2(-0.09, -0.12), warp, w.flow, t);
	// 바람 자리: 잔잔한 데와 이는 데가 천천히 옮겨 간다. 못은 잔잔하고 넓은 물·여울은 거칠다
	float gust = smoothstep(0.3, 0.75, slow.x);
	float amp = (0.5 + 0.42 * w.open + 0.5 * length(w.flow)) * mix(0.68, 1.15, gust) * mix(0.6, 1.0, w_wind);
	amp *= smoothstep(0.8, 3.4, m);  // 물가에선 잦아든다
	w.slope = (w.height - h2) * 7.5 * amp;
	float s = w.slope + (w.height - 0.5) * 0.55 * amp;
	w.face = s > 0.62 ? 2 : (s > 0.27 ? 1 : (s < -0.6 ? -2 : (s < -0.26 ? -1 : 0)));
	return w;
}

// 바닥: 자갈 깔린 흙 + 드문드문 큰 돌(해 쪽 밝고 밑은 그늘) + 수초. 물결 기울기만큼 어긋나 보인다
vec3 water_bed(vec2 ps, Water w, float t, float lit) {
	vec2 p = ps + vec2(w.slope * 0.09, w.slope * 0.05);
	vec2 q = floor(vec2(p.x, p.y * W_SIN) * 32.0);
	vec3 col = texture(w_bed, (q + 0.5) / 256.0).rgb * vec3(0.74, 0.78, 0.66);
	vec2 g = vec2(p.x, p.y * W_SIN) * 2.6;
	vec2 gi = floor(g);
	vec4 rnd = texture(w_noise, (gi + 0.5) / 64.0);
	if (rnd.x > 0.62) {
		vec2 d = (fract(g) - 0.5 - (rnd.yz - 0.5) * 0.4) / vec2(0.24 + rnd.w * 0.16, 0.17 + rnd.w * 0.1);
		float r = dot(d, d);
		if (r < 1.0) col = vec3(0.31, 0.33, 0.29) * (d.y < -0.25 ? 1.3 : (d.y > 0.4 ? 0.62 : 0.95)) * (0.8 + 0.4 * rnd.y);
		else if (r < 1.7 && d.y > 0.0) col *= 0.6;
	}
	// 수초: 흐름(없으면 물결) 따라 눕는 세로 줄 뭉치
	float weed = wn(ps * vec2(0.8, 1.0) + 41.0).x;
	if (weed > 0.72) {
		float sway = sin(t * 1.1 + ps.x * 2.0) * 0.05 + w.flow.x * 0.12;
		float st = texture(w_noise, vec2((floor((p.x + sway * fract(p.y * 2.0)) * 16.0) + 0.5) / 64.0, (floor(p.y * 2.5) + 0.5) / 64.0)).z;
		if (st > 0.42) col = st > 0.75 ? vec3(0.21, 0.28, 0.13) : vec3(0.13, 0.20, 0.11);
	}
	// 바닥에 일렁이는 빛 그물(햇빛이 드는 얕은 데만)
	vec2 cp = p * vec2(1.5, 1.75);
	vec4 c1 = wn(cp + vec2(t * 0.16, t * 0.09));
	vec4 c2 = wn(cp * 1.27 + vec2(-t * 0.13, t * 0.12) + 11.0);
	float net = abs(c1.x - c2.y) + c1.y * 0.05;
	float th = 0.075 * (1.0 - smoothstep(0.26, 0.46, w.depth));
	if (lit > 0.5 && net < th) col = col * 1.34 + vec3(0.07, 0.075, 0.045);
	return col;
}

// 몸빛: 바닥 → 물빛 → 짙은 물빛. 다섯 단으로 끊고 단 경계는 잡음 덩이로 어긋난다
vec3 water_body(vec2 ps, Water w, vec3 bed, vec3 wc, vec3 wd) {
	float d = w.depth + (wn(ps * vec2(2.2, 3.4) + 5.0).x - 0.5) * 0.09 + (wn(ps * vec2(6.0, 9.0)).y - 0.5) * 0.05 - w.slope * 0.035;
	wc *= 0.8;
	vec3 mid = mix(wc, wd, 0.5);
	vec3 abyss = wd * vec3(0.62, 0.74, 0.86);
	if (d < 0.17) return mix(bed, wc, 0.30);
	if (d < 0.29) return mix(bed * 0.92, wc, 0.52);
	if (d < 0.42) return mix(bed * 0.8, mix(wc, mid, 0.35), 0.74);
	if (d < 0.57) return mix(bed * 0.6, mid, 0.88);
	if (d < 0.76) return mix(mid, wd, 0.62);
	return mix(wd, abyss, 0.65);
}
