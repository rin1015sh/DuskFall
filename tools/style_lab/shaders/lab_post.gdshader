shader_type canvas_item;
// 스타일 실험실 마지막 화면: 번짐(빛 둘레 광채)·틸트시프트(위아래 흐림 — 디오라마 느낌)·비네트·해질녘 보정·필름 낟알.
// TEXTURE = 3D SubViewport(저해상도면 가장 가까운 점으로 키움).

uniform sampler2D src : filter_nearest;
uniform sampler2D src_lin : filter_linear;
uniform vec2 src_size = vec2(1280.0, 720.0);
uniform float bloom_k = 0.0;
uniform float bloom_thr = 0.75;
uniform float bloom_r = 6.0;       // 원본 도트 단위
uniform float tilt_k = 0.0;        // 흐림 최대 반지름(원본 도트)
uniform float tilt_c = 0.5;
uniform float tilt_w = 0.22;
uniform float vignette = 0.35;
uniform float sat = 1.0;
uniform float contrast = 1.0;
uniform float warm = 0.0;          // 밝은 곳 호박빛·어두운 곳 푸른 보라로 틀기
uniform float grain = 0.0;
uniform float lift = 0.0;
uniform bool pixel_sharp = true;
uniform bool filmic = false;
uniform float exposure = 1.0;
uniform int kuwa = 0;              // 유화 필터 반지름(0 = 끔) — 네 사분면 중 분산이 가장 작은 쪽 평균
uniform int levels = 0;            // 0 = 끔 — 밝기를 N계단으로(색조는 그대로) 도트처럼 명암 계단
uniform int pal_n = 0;
uniform float pal_mix = 0.85;      // 팔레트 색으로 얼마나 붙일지(1 = 팔레트 색만)             // 0 = 색 줄이기 없음
uniform vec3 pal[96];

vec3 src_px(vec2 uv) {
	if (pixel_sharp) {
		vec2 p = (floor(uv * src_size) + 0.5) / src_size;
		return texture(src, p).rgb;
	}
	return texture(src_lin, uv).rgb;
}

float hash(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }

void fragment() {
	vec2 uv = UV;
	vec3 c = src_px(uv);
	if (kuwa > 0) {
		vec2 px = 1.0 / src_size;
		vec3 m[4]; vec3 s2[4];
		for (int q = 0; q < 4; q++) { m[q] = vec3(0.0); s2[q] = vec3(0.0); }
		float cnt = float((kuwa + 1) * (kuwa + 1));
		for (int j = 0; j <= kuwa; j++) {
			for (int i = 0; i <= kuwa; i++) {
				vec3 a = texture(src_lin, uv + vec2(float(-i), float(-j)) * px).rgb;
				vec3 b = texture(src_lin, uv + vec2(float(i), float(-j)) * px).rgb;
				vec3 cc = texture(src_lin, uv + vec2(float(-i), float(j)) * px).rgb;
				vec3 d = texture(src_lin, uv + vec2(float(i), float(j)) * px).rgb;
				m[0] += a; s2[0] += a * a; m[1] += b; s2[1] += b * b;
				m[2] += cc; s2[2] += cc * cc; m[3] += d; s2[3] += d * d;
			}
		}
		float best = 1e9;
		for (int q = 0; q < 4; q++) {
			vec3 mu = m[q] / cnt;
			vec3 v = abs(s2[q] / cnt - mu * mu);
			float vs = v.r + v.g + v.b;
			if (vs < best) { best = vs; c = mu; }
		}
	}
	// 틸트시프트
	if (tilt_k > 0.0) {
		float b = smoothstep(tilt_w, tilt_w + 0.28, abs(uv.y - tilt_c)) * tilt_k;
		if (b > 0.3) {
			vec3 acc = c;
			float wsum = 1.0;
			for (int i = 0; i < 16; i++) {
				float a = float(i) * 2.39996;
				float r = sqrt(float(i) + 0.5) / 4.0 * b;
				vec2 o = vec2(cos(a), sin(a)) * r / src_size;
				acc += texture(src_lin, uv + o).rgb;
				wsum += 1.0;
			}
			c = acc / wsum;
		}
	}
	// 번짐
	if (bloom_k > 0.0) {
		vec3 acc = vec3(0.0);
		float wsum = 0.0;
		for (int ring = 1; ring <= 3; ring++) {
			float r = bloom_r * float(ring) / 1.5;
			for (int i = 0; i < 10; i++) {
				float a = float(i) * 0.6283 + float(ring) * 0.3;
				vec3 s = texture(src_lin, uv + vec2(cos(a), sin(a)) * r / src_size).rgb;
				float l = max(max(s.r, s.g), s.b);
				float w = 1.0 / float(ring);
				acc += s * smoothstep(bloom_thr, bloom_thr + 0.25, l) * w;
				wsum += w;
			}
		}
		c += acc / wsum * bloom_k * 2.0;
	}
	if (filmic) {
		// ACES 근사(필름 톤) — 밝은 불빛이 하얗게 날아가지 않고 부드럽게 눌림
		vec3 x = c * exposure * 0.8;
		c = clamp((x * (2.51 * x + 0.03)) / (x * (2.43 * x + 0.59) + 0.14), 0.0, 1.0);
	}
	// 보정
	float l = dot(c, vec3(0.299, 0.587, 0.114));
	c = mix(vec3(l), c, sat);
	c = (c - 0.5) * contrast + 0.5 + lift;
	if (warm > 0.0) {
		vec3 hi = vec3(1.0, 0.86, 0.62);
		vec3 lo = vec3(0.62, 0.6, 0.92);
		c *= mix(lo, hi, smoothstep(0.05, 0.75, l)) * warm + vec3(1.0 - warm);
	}
	if (levels > 0) {
		float lv = max(dot(c, vec3(0.299, 0.587, 0.114)), 1e-4);
		float g = pow(lv, 1.0 / 1.6) * float(levels);
		float q = pow((floor(g) + step(0.5, fract(g))) / float(levels), 1.6);
		// 아주 어두운 점은 그대로(나누기로 색 잡음이 커져 튀는 점이 생기지 않게)
		if (lv > 0.05) c *= clamp(q / lv, 0.5, 1.6);
	}
	if (pal_n > 0) {
		// 가장 가까운 팔레트 색(밝기 무게) — 도트 하나 안에서는 같은 색이 되도록 원본 도트 자리에서 고른다
		float best = 1e9;
		vec3 bc = c;
		for (int i = 0; i < 96; i++) {
			if (i >= pal_n) break;
			vec3 dd = c - pal[i];
			float e = dot(dd * dd, vec3(0.3, 0.5, 0.2)) + pow(dot(c, vec3(0.3, 0.55, 0.15)) - dot(pal[i], vec3(0.3, 0.55, 0.15)), 2.0) * 0.6;
			if (e < best) { best = e; bc = pal[i]; }
		}
		c = mix(c, bc, pal_mix);
	}
	vec2 d = (pixel_sharp ? (floor(uv * src_size) + 0.5) / src_size : uv) - 0.5;
	c *= 1.0 - vignette * smoothstep(0.25, 0.85, length(d * vec2(1.25, 1.0)));
	if (grain > 0.0) c += (hash(uv * 1000.0 + fract(TIME)) - 0.5) * grain;
	COLOR = vec4(clamp(c, 0.0, 1.0), 1.0);
}
