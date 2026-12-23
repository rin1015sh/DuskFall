shader_type spatial;
// 시전 준비 기운(vfx_cast.gd): 주문을 쥔 손에 붙는 작은 판. t 0→1 동안 둘레의 도트가 손으로 빨려 들고 가운데 알갱이가 자란다. 모양은 원소마다 다르다(style = vfx.FLOOR_STYLE 번호).
// 판은 카메라를 정면으로 본다 — UV를 도트(size_px)로 끊어 그린다.
render_mode unshaded, cull_disabled, depth_draw_never, depth_test_disabled, blend_mix, shadows_disabled, fog_disabled;

uniform float t = 0.0;
uniform int style = 7;
uniform float size_px = 28.0;
uniform float power = 1.0;  // 주문 레벨(0.7~1.4)
uniform vec3 ramp[5];

float hash(float n) {
	return fract(sin(n * 91.17) * 43758.5453);
}

void fragment() {
	vec2 p = floor(UV * size_px) + 0.5 - size_px * 0.5;
	p.y = -p.y;
	float r = length(p);
	float a = atan(p.y, p.x);
	float core = (0.8 + 2.6 * t) * power;
	int lv = -1;
	// 빨려 드는 도트
	for (float i = 0.0; i < 9.0; i += 1.0) {
		float u = fract(t * 1.7 + hash(i));
		float rr = mix(12.0 * power, core * 0.6, u * u);
		float b = 6.2831853 * hash(i + 4.0);
		if (style == 7 || style == 8) {
			b += u * 3.0;  // 비전·천둥: 돌며 모인다
		}
		vec2 q = vec2(cos(b), sin(b)) * rr;
		if (style == 0) {
			q.y += sin(u * 3.1) * 3.0;  // 불씨는 떠오르며
		} else if (style == 6) {
			q.y -= sin(u * 3.1) * 3.0;  // 방울은 처지며
		}
		if (max(abs(p.x - q.x), abs(p.y - q.y)) < (u > 0.6 ? 0.6 : 1.0) && u > 0.08) {
			lv = u > 0.6 ? 3 : 2;
		}
	}
	// 가운데 알갱이
	float edge = core;
	if (style == 0) {  // 불: 위로 뾰족한 불꽃
		edge = core * (1.0 + 0.7 * max(sin(a), 0.0) * (0.7 + 0.3 * sin(t * 60.0 + p.x)));
	} else if (style == 1) {  // 냉기: 육각 결정
		edge = core * (1.0 + 0.8 * pow(abs(cos(a * 3.0)), 6.0));
	} else if (style == 3) {  // 번개: 박자마다 튀는 가시
		edge = core * (0.7 + 1.5 * step(0.72, hash(floor((a + 3.2) * 2.2) + floor(t * 20.0))));
	} else if (style == 4 || style == 2) {  // 광휘·회복: 네 갈래 빛
		edge = core * (0.75 + 1.3 * pow(abs(cos(a * 2.0)), 10.0));
	} else if (style == 5) {  // 사령: 가운데가 빈 검은 구멍
		edge = core * 1.15;
	} else if (style == 7) {  // 비전: 마름모
		edge = core * 1.3 / (abs(cos(a)) + abs(sin(a)));
	}
	if (r < edge) {
		lv = r < edge * 0.5 ? 4 : 3;
		if (style == 5) {
			lv = r < edge * 0.6 ? 0 : 3;
		}
	} else if (style == 8 && abs(r - core * 2.2 * (1.0 - fract(t * 3.0))) < 0.6) {
		lv = 2;
	}
	if (lv < 0) {
		discard;
	}
	ALBEDO = ramp[lv];
}
