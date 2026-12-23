shader_type spatial;
// 시전 마법진(vfx_cast.gd): 시전자 발밑 바닥에 눕힌 판. 0~rel 사이에 둘레를 따라 그려지고, 주문이 나가는 순간(rel) 한 번 밝아졌다가 바깥 고리부터 조각나 사라진다.
// 범위 표시로 오해하지 않게 시전자 한 칸 안팎(반지름 1칸 아래)이고 면을 채우지 않는다 — 1도트 선만. 문양은 원소마다 다르다(style = vfx.FLOOR_STYLE 번호).
render_mode unshaded, cull_disabled, depth_draw_never, blend_mix, shadows_disabled, fog_disabled;

uniform vec3 center = vec3(0.0);
uniform float radius = 0.8;
uniform float t = 0.0;
uniform float rel = 0.35;  // 주문이 나가는 때(0~1)
uniform int style = 7;
uniform int rings = 1;  // 주문 레벨이 높으면 고리가 는다(1~3)
uniform vec3 ramp[5];

varying vec3 wpos;
const float DOT = 32.0;
const float TAU_ = 6.2831853;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

float hash(float n) {
	return fract(sin(n * 91.17) * 43758.5453);
}

// 두 점을 잇는 선까지 거리
float seg(vec2 p, vec2 a, vec2 b) {
	vec2 d = b - a;
	return length(p - a - d * clamp(dot(p - a, d) / dot(d, d), 0.0, 1.0));
}

vec2 polar(float a, float r) {
	return vec2(cos(a), sin(a)) * r;
}

// 원에 내접한 별(n 꼭짓점, k칸 건너 잇기)
float star(vec2 p, float n, float k, float r, float rot) {
	float d = 9.0;
	for (float i = 0.0; i < n; i += 1.0) {
		d = min(d, seg(p, polar(rot + TAU_ * i / n, r), polar(rot + TAU_ * (i + k) / n, r)));
	}
	return d;
}

void fragment() {
	vec2 p = (floor(wpos.xz * DOT) + 0.5) / DOT - (floor(center.xz * DOT) + 0.5) / DOT;
	float r = length(p) / radius;
	float px = 0.62 / DOT / radius;  // 선 반 굵기
	float a = atan(p.y, p.x);
	float spin = t * 1.6;
	float draw = clamp(t / (rel * 0.8), 0.0, 1.0);
	float gone = clamp((t - rel - 0.12) / (0.88 - rel), 0.0, 1.0);
	vec2 q = p / radius;
	float d = 9.0;
	// 둘레 고리: 한 바퀴 돌며 그려진다
	float ua = fract(a / TAU_ + 0.25);
	if (ua < draw) {
		d = abs(r - 0.94);
		if (rings > 1) {
			d = min(d, abs(r - 0.80));
		}
	}
	if (rings > 2 && fract(a / TAU_ * 24.0 + spin) < 0.45 && ua < draw) {
		d = min(d, abs(r - 0.87) - 0.02);
	}
	// 가운데 문양
	float g = 9.0;
	if (style == 0) {  // 불: 세모 둘 + 바깥으로 핀 불꽃 혀
		g = star(q, 3.0, 1.0, 0.72, spin - 1.57);
		float k = abs(fract(a / TAU_ * 9.0 - spin) - 0.5) * 2.0;
		g = min(g, abs(r - (0.98 + 0.16 * pow(1.0 - k, 2.0))));
	} else if (style == 1) {  // 냉기: 여섯 갈래 눈꽃
		for (float i = 0.0; i < 6.0; i += 1.0) {
			float b = TAU_ * i / 6.0 + spin * 0.3;
			g = min(g, seg(q, vec2(0.0), polar(b, 0.74)));
			vec2 m = polar(b, 0.46);
			g = min(g, min(seg(q, m, m + polar(b + 0.8, 0.2)), seg(q, m, m + polar(b - 0.8, 0.2))));
		}
	} else if (style == 3) {  // 번개: 꺾인 살 넷(박자마다 다시 꺾임)
		float beat = floor(t * 24.0);
		for (float i = 0.0; i < 4.0; i += 1.0) {
			float b = TAU_ * i / 4.0 + 0.4;
			vec2 m1 = polar(b + (hash(i + beat) - 0.5) * 0.7, 0.35);
			vec2 m2 = polar(b + (hash(i + beat + 9.0) - 0.5) * 0.5, 0.6);
			g = min(g, min(seg(q, vec2(0.0), m1), min(seg(q, m1, m2), seg(q, m2, polar(b, 0.92)))));
		}
	} else if (style == 4 || style == 2) {  // 광휘·회복: 여덟 빛살 / 꽃잎
		if (style == 4) {
			for (float i = 0.0; i < 8.0; i += 1.0) {
				float b = TAU_ * i / 8.0 + spin * 0.4;
				g = min(g, seg(q, polar(b, 0.34), polar(b, mod(i, 2.0) < 0.5 ? 0.78 : 0.56)));
			}
			g = min(g, abs(r - 0.26));
		} else {
			g = abs(r - (0.38 + 0.30 * abs(cos(a * 3.0 + spin * 0.6))));
		}
	} else if (style == 5) {  // 사령: 뒤집힌 다섯 별, 군데군데 끊김
		g = star(q, 5.0, 2.0, 0.76, 1.57 - spin * 0.4);
		if (hash(floor(a * 6.0)) < 0.25) {
			g = 9.0;
		}
	} else if (style == 6) {  // 독·산성: 크고 작은 방울
		for (float i = 0.0; i < 7.0; i += 1.0) {
			vec2 c = polar(TAU_ * hash(i) + spin * 0.3, 0.25 + 0.45 * hash(i + 3.0));
			g = min(g, abs(length(q - c) - (0.07 + 0.12 * fract(hash(i + 5.0) + t * 1.4))));
		}
	} else if (style == 8) {  // 천둥: 안으로 모이는 고리
		g = min(abs(r - fract(0.9 - t * 1.8) * 0.8), abs(r - fract(0.5 - t * 1.8) * 0.8));
	} else {  // 비전: 겹친 네모 둘 + 룬 눈금
		g = min(star(q, 4.0, 1.0, 0.74, spin), star(q, 4.0, 1.0, 0.74, spin + 0.785));
	}
	float inner = step(r, 0.2 + draw * 0.95);
	if (inner > 0.5) {
		d = min(d, g);
	}
	float flash = smoothstep(rel - 0.06, rel, t) * (1.0 - smoothstep(rel, rel + 0.18, t));
	if (d > px * (1.0 + flash * 0.9)) {
		discard;
	}
	// 사라짐: 바깥부터 도트 단위로 빠진다
	vec2 cell = floor(wpos.xz * DOT);
	float n = fract(sin(dot(cell, vec2(12.9898, 78.233))) * 43758.5453);
	if (n < gone * 1.5 - (1.0 - clamp(r, 0.0, 1.0)) * 0.5) {
		discard;
	}
	int lv = flash > 0.5 ? 4 : (gone > 0.35 ? 2 : 3);
	ALBEDO = ramp[lv];
	ALPHA = gone > 0.6 ? 0.6 : 0.9;
}
