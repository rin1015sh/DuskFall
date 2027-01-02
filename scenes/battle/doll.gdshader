shader_type spatial;
// 간이 3D 인형(doll_rig.gd) 재질 — 명암 단계 확장(2026-12-23, 시안 05 채택). 옛 4단 음영은 doll_classic.gdshader(인형 --doll_tone=classic).
// 빛 없이(unshaded) 왼쪽 위·살짝 앞 빛과 면 방향으로 7단을 직접 끊는다: 빛점 · 밝음 · 반밝음 · 제 색 · 중간 그늘 · 그늘 · 깊은 그늘(아래를 향하면 땅 반사).
// 단 경계를 잡음으로 흔들지 않는다 — 외톨이 도트 없이 덩어리로 읽히고, 재질 차이는 단의 폭·색과 결(줄)로 낸다:
//   kind 0 피부(단 폭 넓게, 그늘 붉게) · 1 천(빛점 없음, 주름) · 2 가죽(좁은 번들거림) · 3 쇠(하늘·지평선·땅 반사 띠) · 4 머리카락(결 줄 + 빛 고리)
//   · 5 나무(길이 결) · 6 날(등줄 두 단 + 날 선)
//   pattern: 0 없음 · 1 사슬 · 2 비늘 · 3 징 · 4 단색(눈 — 음영 없음) · 5 누빔 · 6 띠 · 8 큰 비늘 · 7 주름(망토·로브·치마 — 세로 골이 아래로 갈수록 깊다)
//   짐승 등·어깨(2027-01-02 시각 리워크 C2 — 배율 1에서 털·비늘·돌이 갈리게, 볕 받는 쪽에만): 9 털 다발 · 10 가죽 비늘 · 11 돌 금
//   무늬 한 칸은 화면 2도트에 맞춘다(그보다 잘면 모아레로 지글거린다). 부위 자기 좌표(lp)라 움직여도 몸에 붙어 있다.
render_mode unshaded, cull_back, depth_draw_opaque;

uniform vec3 col : source_color = vec3(0.5);
uniform int pattern = 0;
uniform int kind = 0;
uniform float pat_step = 2.6;
// 날 띠(gear_kit.ribbon — uv로 그림): finish 0 옛 상자 날 · 1 민날 · 2 피홈 · 3 새긴 글자 · 4 물결무늬 강 · 5 갈라진 틈 빛 · 6 날 끝만 다른 쇠 · 7 끝으로 갈수록 물듦 · 8 별 박힘 · 9 등과 날이 다른 쇠
uniform int finish = 0;
uniform vec3 col2 : source_color = vec3(0.8);
// 인형 세계 기준 빛 쪽: 왼쪽 위, 살짝 앞(카메라 쪽 +z)
uniform vec3 light_dir = vec3(-0.55, 0.75, 0.35);
uniform float bright = 0.86;
// 옷자락(doll_cloth.gd): cloth_h > 0이면 아래로 갈수록 앞·뒤로 민다(다리를 따라 부풂). cloth_all 1 = 앞 판째, -1 = 뒤 판째
uniform float cloth_h = 0.0;
uniform float cloth_front = 0.0;
uniform float cloth_back = 0.0;
uniform float cloth_all = 0.0;
uniform bool cloth_end = false;  // 자락 끝단(테) — 끝과 같은 만큼 통째로

varying vec3 wn;
varying vec3 lp;
varying vec3 lw;  // 부위 자기 좌표를 크기까지 친 것(반지름 1인 공을 늘려 쓰는 짐승 몸에서도 무늬 칸이 고르다)
varying vec3 nloc;

void vertex() {
	if (cloth_h > 0.0) {
		float t = clamp(0.5 - VERTEX.y / cloth_h, 0.0, 1.0);
		t = cloth_end ? 1.0 : (cloth_h > 14.0 ? smoothstep(0.0, 0.75, t) : t * (1.3 - 0.3 * t));  // 긴 로브는 무릎 높이에서 이미 다리만큼
		if (cloth_all > 0.5) VERTEX.z += t * cloth_front;
		else if (cloth_all < -0.5) VERTEX.z -= t * cloth_back;
		else VERTEX.z += t * (VERTEX.z > 0.0 ? cloth_front : -cloth_back) * min(1.0, abs(VERTEX.z) * 0.5);
	}
	if (pattern == 7) {
		// 웅크리거나 누우면 자락이 바닥에 깔린다(바닥 아래로 내려가지 않는다)
		float wy = (MODEL_MATRIX * vec4(VERTEX, 1.0)).y;
		if (wy < 0.4) VERTEX += (inverse(MODEL_MATRIX) * vec4(0.0, 0.4 - wy, 0.0, 0.0)).xyz;
	}
	wn = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
	lp = VERTEX;
	lw = VERTEX * vec3(length(MODEL_MATRIX[0].xyz), length(MODEL_MATRIX[1].xyz), length(MODEL_MATRIX[2].xyz));
	nloc = NORMAL;
}

vec3 desat(vec3 c, float k) {
	return mix(c, vec3(dot(c, vec3(0.3, 0.55, 0.15))), k);
}

float h1(float x) {
	return fract(sin(x * 91.17) * 43758.5453);
}

void fragment() {
	vec3 c = col;
	if (pattern == 4) {
		ALBEDO = c * bright;
	} else {
		c = desat(c, 0.08) * 0.94;  // 맵 색에 맞춰 살짝 누름
		vec3 N = normalize(wn);
		float d = dot(N, normalize(light_dir));
		vec3 warm = vec3(1.0, 0.9, 0.7);
		vec3 cool = vec3(0.16, 0.18, 0.3);
		float ang = atan(lp.x, lp.z);
		vec3 o;
		if (kind == 3) {
			// 쇠: 거울 반사 방향이 위(하늘)면 밝게, 지평선이면 짙은 띠, 아래면 따뜻한 땅 반사 — 띠 여섯 단, 잡음 없음
			vec3 R = (INV_VIEW_MATRIX * vec4(reflect(-normalize(VIEW), normalize(NORMAL)), 0.0)).xyz;
			float t = d + (R.y + 0.64) * 0.5;
			vec3 spec = mix(c * 1.24, vec3(1.0, 0.97, 0.9), 0.17);  // 하얗게 뜨지 않게 — 흰 점은 뜻 없는 도트로 읽힌다
			vec3 hi = mix(c * 1.18, vec3(0.86, 0.9, 1.0), 0.16);
			vec3 base = c * 0.82;
			vec3 mid = mix(c * 0.6, cool, 0.12);
			vec3 band = mix(c * 0.36, cool, 0.35);
			vec3 ground = mix(c * 0.62, vec3(0.42, 0.32, 0.22), 0.26);
			o = t > 1.12 ? spec : (t > 0.72 ? hi : (t > 0.38 ? base : (t > 0.1 ? mid : (t > -0.32 ? band : ground))));
		} else if (kind == 6 && finish > 0) {
			float u = UV.x;
			float v = UV.y;
			vec3 xw = (MODEL_MATRIX * vec4(1.0, 0.0, 0.0, 0.0)).xyz;
			bool lit = (nloc.x > 0.0) == (dot(xw, normalize(light_dir)) > 0.0);
			vec3 b = c;
			if (finish == 7) b = mix(c, col2, clamp(floor((UV2.x - 0.25) * 6.0) / 3.0, 0.0, 1.0));
			else if (finish == 9 && u > 0.15) b = col2;
			else if (finish == 6 && abs(u) > 0.5) b = col2;
			o = lit ? mix(b * 1.22, vec3(0.92, 0.95, 1.0), 0.16) : mix(b * 0.62, cool, 0.14);
			if (finish == 2 && abs(u) < 0.3 && UV2.x < 0.72) o = mix(b * 0.46, cool, 0.2);
			else if (finish == 3 && abs(u) < 0.42 && UV2.x < 0.8 && fract(v * 0.36) < 0.62 && h1(floor(v * 0.36) * 3.0 + floor(u * 3.0) + floor(v * 1.1)) > 0.32) o = col2;
			else if (finish == 4 && sin(v * 1.7 + u * 2.6 + sin(v * 0.6) * 2.0) > 0.35) o *= 0.74;
			else if (finish == 5 && abs(sin(v * 0.8 + u * 2.4) * 0.8 + sin(v * 1.9 - u) * 0.4) < 0.2) o = col2;
			else if (finish == 8 && h1(floor(v * 1.1) * 7.0 + floor(u * 2.5) + 5.0) > 0.78) o = col2;
			if (abs(u) > 0.78) o = mix(b * 1.3, vec3(1.0, 0.98, 0.94), 0.5);
		} else if (kind == 6) {
			// 날: 앞뒤 면은 가운데 등줄로 두 단, 옆면(날 끝)은 밝은 날 선
			vec3 nl = normalize(nloc);
			if (abs(nl.x) > 0.6) {
				o = mix(c * 1.3, vec3(1.0, 0.98, 0.94), 0.5);
			} else if (abs(nl.z) > 0.6) {
				o = lp.x * sign(nl.z) < 0.0 ? mix(c * 1.25, vec3(0.92, 0.95, 1.0), 0.25) : mix(c * 0.58, cool, 0.18);
			} else {
				o = c * 0.9;
			}
		} else {
			vec3 lo = kind == 0 ? mix(c * 0.7, vec3(0.42, 0.16, 0.18), 0.16) : mix(c * 0.62, cool, 0.18);
			vec3 deep = kind == 0 ? mix(c * 0.5, vec3(0.3, 0.12, 0.2), 0.24) : mix(c * 0.42, cool, 0.28);
			vec3 hi = mix(c * 1.13, warm, 0.1);
			vec3 top = mix(c * 1.24, warm, kind == 2 ? 0.26 : 0.16);
			vec3 bounce = mix(deep, vec3(0.42, 0.34, 0.22), 0.32);
			vec3 mid = mix(c, lo, 0.5);
			vec3 half_hi = mix(c, hi, 0.55);
			// 단 폭: 피부는 제 색이 넓게(얼굴이 얼룩지지 않게), 천은 빛점이 없고, 가죽은 빛점이 좁고 또렷하다
			vec3 up = kind == 0 ? vec3(0.95, 0.74, 0.46) : (kind == 1 ? vec3(1.01, 0.72, 0.4) : (kind == 2 ? vec3(0.86, 0.7, 0.4) : vec3(0.92, 0.66, 0.38)));
			vec3 dn = kind == 0 ? vec3(0.0, -0.3, -0.58) : vec3(0.08, -0.18, -0.46);
			if (kind == 4) {
				// 머리카락: 이마에서 뒤로 흐르는 다발 — 다발마다 한 단 차이, 골은 짙게. 정수리 아래로 빛 고리
				float lk = floor(ang * 2.6 + 0.5);
				d += (h1(lk + 3.0) - 0.5) * 0.34;
			} else if (kind == 5) {
				d += (h1(floor(ang * 1.9) + 11.0) - 0.5) * 0.4;
			}
			if (pattern == 7) {
				// 주름: 둘레를 따라 골 — 위(허리·어깨)에서는 얕고 자락 끝에서 깊다
				float f = sin(ang * 7.0 + 0.6) + 0.45 * sin(ang * 12.0 + 2.0);
				float low = clamp(0.35 - lp.y * 0.045, 0.1, 1.0);
				d += f * 0.24 * low;
			}
			o = d > up.x ? top : (d > up.y ? hi : (d > up.z ? half_hi : (d > dn.x ? c : (d > dn.y ? mid : (d > dn.z ? lo : (N.y < -0.25 ? bounce : deep))))));
		}
		if (pattern != 0 && pattern != 7 && kind != 6) {
			vec2 g = vec2(ang * 7.5, lp.y) / pat_step;  // 둘레 방향 × 높이
			vec2 cell = floor(g);
			vec2 f = fract(g);
			float sh = mod(cell.y, 2.0) * 0.5;
			if (pattern == 1) {
				if (f.y < 0.5) o *= fract(g.x + sh) < 0.5 ? 0.72 : 0.9;  // 고리 줄
			} else if (pattern == 2) {
				if (f.y < 0.45) o *= fract(g.x * 0.8 + sh) > 0.6 ? 0.55 : 0.8;
			} else if (pattern == 3) {
				if (f.y < 0.62 && fract(g.x * 0.5 + sh) < 0.3) o = mix(o, vec3(0.8, 0.75, 0.62), 0.75);
			} else if (pattern == 5) {
				if (f.y < 0.4) o *= 0.8;
			} else if (pattern == 6) {
				if (mod(cell.y, 2.0) < 0.5 && f.y < 0.5) o *= 0.62;
			} else if (pattern == 8) {
				float yy = lp.y / 2.1;
				float us = fract(ang * 2.2 + mod(floor(yy), 2.0) * 0.5) - 0.5;
				float e = fract(yy) - us * us * 2.4;
				if (e > 0.0 && e < 0.3) o *= 0.86;  // 겹친 비늘의 둥근 그늘(큰 짐승 — dragon_body.gd)
				else if (e >= 0.3 && e < 0.5 && d > 0.3) o *= 1.07;
			} else if (pattern == 9 && d > 0.1) {
				// 털: 몸을 따라 뒤로 눕는 짧은 다발 — 2도트 너비, 4~5도트 길이. 밝은 것과 짙은 것이 섞인다
				vec2 q = vec2((lw.x + lw.y) * 0.72, lw.z + lw.y * 0.35) / vec2(2.2, 6.0);
				q.y += h1(floor(q.x) + 5.0);
				float t = h1(floor(q.x) * 7.0 + floor(q.y) * 3.0);
				if (fract(q.y) < 0.62) o *= t > 0.66 ? 1.2 : (t < 0.34 ? 0.8 : 1.0);
			} else if (pattern == 10 && d > 0.0) {
				// 가죽 비늘: 어긋난 벽돌 배열의 굵은 비늘 — 아랫선만 짙고 윗머리는 한 단 밝다
				vec2 q = vec2((lw.x + lw.y) * 0.72, lw.z + lw.y * 0.35) / vec2(4.4, 4.0);
				q.x += mod(floor(q.y), 2.0) * 0.5;
				vec2 e = fract(q);
				if (e.y < 0.45 - abs(e.x - 0.5) * 0.3 && e.y > 0.02) o *= abs(e.x - 0.5) > 0.3 ? 0.8 : 1.0;
				else if (e.y > 0.55) o *= abs(e.x - 0.5) > 0.24 ? 0.8 : 1.14;
			} else if (pattern == 11 && d > -0.1) {
				// 돌: 꺾인 금 한 줄과 그 옆 밝은 모
				vec2 q = vec2((lw.x + lw.y) * 0.72, lw.z + lw.y * 0.35);
				float e = q.y + abs(fract(q.x / 9.0) - 0.5) * 7.0 + floor(q.x / 9.0) * 4.0;
				float k = mod(e, 11.0);
				if (k < 2.0) o *= 0.68;
				else if (k < 4.0) o *= 1.14;
			}
		}
		ALBEDO = o * bright;
	}
}
