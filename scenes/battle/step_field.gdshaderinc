// 발자리 표(step_field.gd): 걷는 생물이 지금 선 자리와 막 지나온 자리. 풀(prop)이 눕고 물(overlay)에 고리가 인다.
// 한 칸 = (x, z, 세기 0~1, 물결 나이 0~1). 세기는 떠난 뒤 천천히 0으로
global uniform sampler2D step_tex : filter_nearest, repeat_disable;
global uniform float step_n;

// 풀 포기가 눕는 정도(세계 x로, −1~1 = 왼쪽~오른쪽)
float step_lean(vec2 at) {
	float lean = 0.0;
	int n = int(step_n + 0.5);
	for (int k = 0; k < 24; k++) {
		if (k >= n) {
			break;
		}
		vec4 s = texelFetch(step_tex, ivec2(k, 0), 0);
		vec2 d = at - s.xy;
		float f = clamp(1.0 - length(d * vec2(1.0, 1.25)) / 0.62, 0.0, 1.0) * s.z;
		if (f > abs(lean)) {
			lean = (d.x < 0.0 ? -1.0 : 1.0) * f;
		}
	}
	return lean;
}

// 물을 걷는 발이 낸 물결: 자국마다 퍼지는 원을 모두 합친 바깥 테 하나(원을 따로 그리면 사슬처럼 보였다). 1 = 밝은 마루, −1 = 그 안쪽 그늘
float step_ring(vec2 at) {
	int n = int(step_n + 0.5);
	float best = 9.0;
	float age = 1.0;
	for (int k = 0; k < 24; k++) {
		if (k >= n) {
			break;
		}
		vec4 s = texelFetch(step_tex, ivec2(k, 0), 0);
		if (s.w <= 0.0 || s.w >= 1.0) {
			continue;
		}
		float d = length((at - s.xy) * vec2(1.0, 1.15)) - (0.14 + s.w * 0.6);
		if (d < best) {
			best = d;
			age = s.w;
		}
	}
	float k = 1.0 - age;
	return abs(best) < 0.02 ? k : (best < 0.0 && best > -0.09 ? -0.8 * k : 0.0);
}
