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
uniform int pal_n = 0;             // 0 = 색 줄이기 없음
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
	// 보정
	float l = dot(c, vec3(0.299, 0.587, 0.114));
	c = mix(vec3(l), c, sat);
	c = (c - 0.5) * contrast + 0.5 + lift;
	if (warm > 0.0) {
		vec3 hi = vec3(1.0, 0.86, 0.62);
		vec3 lo = vec3(0.62, 0.6, 0.92);
		c *= mix(lo, hi, smoothstep(0.05, 0.75, l)) * warm + vec3(1.0 - warm);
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
		c = mix(c, bc, 0.85);
	}
	vec2 d = uv - 0.5;
	c *= 1.0 - vignette * smoothstep(0.25, 0.85, length(d * vec2(1.25, 1.0)));
	if (grain > 0.0) c += (hash(uv * 1000.0 + fract(TIME)) - 0.5) * grain;
	COLOR = vec4(clamp(c, 0.0, 1.0), 1.0);
}
