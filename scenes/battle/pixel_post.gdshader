shader_type canvas_item;
// 도트 화면 후처리(pixel_view.gd): 초표본 평균 → 제한된 팔레트(assets/pixel/palette.png)로 색 줄이기 + 4×4 Bayer 디더링.
// TEXTURE = 도트 SubViewport(lo_size × ss px). 한 도트 = ss×ss 화소 평균.
// 팔레트 고르기는 Oklab 거리(사람 눈에 가까운 색 차이). 디더는 밝기(L)에만 흔들어 색 점이 튀지 않게 한다.

uniform vec2 lo_size = vec2(320.0, 180.0);
uniform int ss = 2;
uniform int pal_count = 0;  // 0이면 색 줄이기 없음
uniform vec3 pal_rgb[128];
uniform vec3 pal_lab[128];
uniform float dither = 0.06;  // 밝기 흔들림 폭(Oklab L)
uniform ivec2 origin_px = ivec2(0);
// 줄여 그리면 가는 먹선이 평균에 묻혀 흐려 보이므로 대비·채도를 조금 올린다
uniform float user_gamma = 1.0;  // 설정의 화면 밝기(game_settings.gd gamma)
uniform float exposure = 1.0;  // 노출(2026-12-22 — 밝은 맵도 가운데 밝기가 60/255라 형태가 묻혔다). 밝은 쪽은 어깨로 눌러 불·창이 안 날아간다
uniform vec3 tint_hi = vec3(1.0);  // 구역 빛 대본(map_mood.gd): 밝은 쪽·어두운 쪽 색
uniform vec3 tint_lo = vec3(1.0);
uniform float split_k = 0.0;   // 명암 색 나누기: 어두운 쪽 서늘·밝은 쪽 따뜻(세기)
uniform float contrast = 1.1;
uniform float saturation = 1.12;
// 해질녘 보정(2026-11-30, ART_DIRECTION 1.3·1.4 — 맵 art.time, map_view._grade_strength): 채도를 낮추고
// 어두운 곳은 푸른 보라(g_shadow), 밝은 곳은 호박빛(g_light) 쪽으로 밝기를 지키며 튼다. 채도 높고 밝은 빛·효과는 지킨다.
uniform float grade = 0.0;  // 세기(0 = 끔)
uniform vec3 g_light = vec3(0.949, 0.788, 0.467);  // dusk_palette tint.light #f2c977
uniform vec3 g_shadow = vec3(0.239, 0.231, 0.322);  // dusk_palette tint.shadow #3d3b52
uniform float g_sat = 0.78;
uniform float g_shadow_k = 0.4;
uniform float g_light_k = 0.42;
uniform float g_dim = 0.95;

// 빛 2단계(2026-12-12): 은은한 번짐(bloom_k — 불·밝은 빛 둘레 광채, 도트 해상도에서 두 고리 표본),
// 해질녘 팔레트 당김(pull_k — dusk_palette.json 계단 색들의 부드러운 가중 평균 쪽으로 섞음: 딱 맞추지 않아 띠가 생기지 않는다).
uniform float bloom_k = 0.4;
uniform float bloom_thr = 0.86;  // 불꽃·빛나는 것만(빛 받은 벽·밝은 풀은 번지지 않게)
uniform int dusk_n = 0;
uniform vec3 dusk_rgb[96];
uniform vec3 dusk_lab[96];
uniform float pull_k = 0.28;
// 유적 화풍 색 맞춤(2026-12-19 — screen_look.gd ruin): 도트마다 참고 그림 팔레트의 가장 가까운 색(Oklab)으로. 디더 없음(깨끗한 덩이).
// 불·효과·강조처럼 밝고 진한 색은 그대로(keep).
uniform int snap_n = 0;
uniform vec3 snap_rgb[96];
uniform vec3 snap_lab[96];
uniform float snap_k = 0.0;

const float BAYER[16] = float[16](
	0.0, 8.0, 2.0, 10.0,
	12.0, 4.0, 14.0, 6.0,
	3.0, 11.0, 1.0, 9.0,
	15.0, 7.0, 13.0, 5.0);

vec3 oklab(vec3 c) {
	vec3 l = mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(0.04045, c));
	vec3 lms = vec3(
		dot(l, vec3(0.4122214708, 0.5363325363, 0.0514459929)),
		dot(l, vec3(0.2119034982, 0.6806995451, 0.1073969566)),
		dot(l, vec3(0.0883024619, 0.2817188376, 0.6299787005)));
	lms = pow(max(lms, vec3(0.0)), vec3(1.0 / 3.0));
	return vec3(
		dot(lms, vec3(0.2104542553, 0.7936177850, -0.0040720468)),
		dot(lms, vec3(1.9779984951, -2.4285922050, 0.4505937099)),
		dot(lms, vec3(0.0259040371, 0.7827717662, -0.8086757660)));
}

void fragment() {
	ivec2 px = ivec2(floor(UV * lo_size));
	px = clamp(px, ivec2(0), ivec2(lo_size) - 1);
	vec3 c = vec3(0.0);
	for (int j = 0; j < ss; j++) {
		for (int i = 0; i < ss; i++) {
			c += texelFetch(TEXTURE, px * ss + ivec2(i, j), 0).rgb;
		}
	}
	c /= float(ss * ss);
	if (bloom_k > 0.0) {
		vec3 acc = vec3(0.0);
		float wsum = 0.0;
		for (int ring = 1; ring <= 3; ring++) {
			float r = float(ring) * 2.5;
			for (int k = 0; k < 8; k++) {
				float a = 6.2831853 * (float(k) + 0.33 * float(ring)) / 8.0;
				ivec2 q = clamp(px + ivec2(round(vec2(cos(a), sin(a)) * r)), ivec2(0), ivec2(lo_size) - 1);
				vec3 s = texelFetch(TEXTURE, q * ss, 0).rgb;
				float l = max(max(s.r, s.g), s.b);
				float wr = 1.0 / float(ring);
				acc += s * smoothstep(bloom_thr, 1.0, l) * wr;
				wsum += wr;
			}
		}
		c += acc / wsum * bloom_k;
	}
	if (exposure != 1.0) {
		vec3 e = c * exposure;
		c = mix(e, 1.0 - exp(-e * 1.15), smoothstep(0.45, 1.0, max(max(e.r, e.g), e.b)));
	}
	c *= mix(tint_lo, tint_hi, smoothstep(0.05, 0.5, dot(c, vec3(0.299, 0.587, 0.114))));
	float y = dot(c, vec3(0.299, 0.587, 0.114));
	if (split_k > 0.0) {
		vec3 cool = vec3(0.9, 1.0, 1.12);
		vec3 warmc = vec3(1.09, 1.01, 0.86);
		c *= mix(vec3(1.0), mix(cool, warmc, smoothstep(0.14, 0.5, y)), split_k);
	}
	c = mix(vec3(y), c, saturation);
	c = (c - 0.45) * contrast + 0.45;
	if (grade > 0.0) {
		vec3 cc = clamp(c, 0.0, 1.0);
		vec3 lab = oklab(cc);
		float chroma = length(lab.yz);
		float keep = smoothstep(0.11, 0.19, chroma) * smoothstep(0.55, 0.8, lab.x);  // 불·효과·빛나는 것
		float yy = dot(cc, vec3(0.299, 0.587, 0.114));
		vec3 g = mix(vec3(yy), cc, mix(g_sat, 1.0, keep));
		float sh = 1.0 - smoothstep(0.02, 0.45, yy);
		float hi = smoothstep(0.22, 0.75, yy);
		vec3 ts = g_shadow / max(dot(g_shadow, vec3(0.299, 0.587, 0.114)), 1e-3);
		vec3 tl = g_light / max(dot(g_light, vec3(0.299, 0.587, 0.114)), 1e-3);
		g = mix(g, g * ts, sh * g_shadow_k * (1.0 - keep));
		g = mix(g, g * tl, hi * g_light_k * (1.0 - keep));
		g *= mix(g_dim, 1.0, keep);
		c = mix(c, g, grade);
	}
	if (dusk_n > 0 && pull_k > 0.0) {
		vec3 lab = oklab(clamp(c, 0.0, 1.0));
		float chroma = length(lab.yz);
		float keep = smoothstep(0.12, 0.2, chroma) * smoothstep(0.6, 0.85, lab.x);  // 불·효과·강조는 그대로
		vec3 acc = vec3(0.0);
		float wsum = 0.0;
		for (int k = 0; k < 96; k++) {
			if (k >= dusk_n) {
				break;
			}
			vec3 dd = lab - dusk_lab[k];
			dd.x *= 1.6;  // 밝기는 지키고 색조를 당긴다
			float wk = exp(-dot(dd, dd) / 0.0025);
			acc += dusk_rgb[k] * wk;
			wsum += wk;
		}
		if (wsum > 1e-5) {
			vec3 pc = acc / wsum;
			pc *= dot(c, vec3(0.299, 0.587, 0.114)) / max(dot(pc, vec3(0.299, 0.587, 0.114)), 1e-3);  // 밝기는 원래대로
			c = mix(c, pc, pull_k * (1.0 - keep) * smoothstep(1e-5, 1e-3, wsum));
		}
	}
	if (snap_n > 0 && snap_k > 0.0) {
		vec3 lab = oklab(clamp(c, 0.0, 1.0));
		float chroma = length(lab.yz);
		float keep = smoothstep(0.13, 0.2, chroma) * smoothstep(0.62, 0.85, lab.x);
		float best = 1e9;
		vec3 pick = c;
		for (int k = 0; k < 96; k++) {
			if (k >= snap_n) {
				break;
			}
			vec3 d = lab - snap_lab[k];
			d.x *= 1.3;
			float e = dot(d, d);
			if (e < best) {
				best = e;
				pick = snap_rgb[k];
			}
		}
		c = mix(c, pick, snap_k * (1.0 - keep));
	}
	if (pal_count > 0) {
		ivec2 w = px + origin_px;
		ivec2 m = ((w % 4) + 4) % 4;
		float t = (BAYER[m.y * 4 + m.x] + 0.5) / 16.0 - 0.5;
		vec3 lab = oklab(clamp(c, 0.0, 1.0));
		lab.x += t * dither;
		float best = 1e9;
		vec3 pick = c;
		for (int k = 0; k < pal_count; k++) {
			vec3 d = lab - pal_lab[k];
			d.x *= 1.4;  // 밝기 차이를 조금 더 무겁게(형태 유지)
			float e = dot(d, d);
			if (e < best) {
				best = e;
				pick = pal_rgb[k];
			}
		}
		c = pick;
	}
	if (user_gamma != 1.0) {
		c = pow(clamp(c, 0.0, 1.0), vec3(user_gamma));
	}
	COLOR = vec4(c, 1.0);
}
