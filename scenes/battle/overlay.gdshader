// 바닥 위에 까는 표면 그림(물·얼음·진흙): 반투명. 칸 데이터 텍스처로 칸마다 표면을 찾는다.
// 가장자리(덩어리 방식, floor.gdshader와 같다): 둘레 3×3 칸이 칸 가운데에서 둥글게 퍼지는 영향을 주고, 표면 종류별 합과
// '표면 없음' 합 + 잡음 중 큰 쪽을 그린다 — 네모가 아니라 둥근 웅덩이. 높이가 다른 칸으로는 번지지 않는다.
// 물가 띠는 밝게(젖은 테), 그 안쪽 띠는 어둡게(깊이). dot_px > 0이면 1도트 격자에 맞춰 딱 끊는다.
// 정점 색 = 어둠, 색조·불투명도는 표면별 팔레트(tints).
// 물(물·깊은 물·전기 물)은 water_surface.gdshaderinc — 물결 기울기·수심·비치는 바닥·거품. 얼음은 여기서 옅은 윤기만.
// 비친 세계: 도트 화면 거울 카메라(pixel_view — 물 높이 거울 아래에서 올려다본 세계)를 거울 위치(refl_mat)로 찾는다. 빈 곳은 하늘 색(낮 ↔ 밤).
// 그 위에 화면 빛과 그림자 층(pixel_light)이 한 번 더 씌워진다.
shader_type spatial;
render_mode unshaded, cull_disabled, blend_mix, depth_draw_never;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest;
// 칸마다 RGBA8: r,g = 표면 그림 묶음의 첫 조각, b = 팔레트 번호 + 1(0 = 표면 없음)
uniform sampler2D surf : filter_nearest;
// 칸마다 RG8: r = 높이, g = 바닥 있음(1)
uniform sampler2D info : filter_nearest;
uniform ivec2 map_size = ivec2(1, 1);
uniform vec2 atlas_px = vec2(2048.0, 3328.0);
uniform float tile_px = 64.0;
uniform vec4 tints[8];
uniform float blob_radius = 1.3;
uniform float blob_noise = 0.5;
uniform float blob_jag = 0.14;
uniform float rim = 0.08;
uniform float dot_px = 0.0;
uniform float reflect[8];
// 표면 그림 방식(map_view.SURFACE_LOOK): 0 키트 그림 그대로 · 1 액체 웅덩이(기름·피·산·독·윤활유 — 본색 + 어두운 테 + 고정 윤기 줄, 기름은 무지갯빛 얼룩, 산·독은 거품)
//   · 2 진흙(젖은 짙은 웅덩이 + 마른 껍질 얼룩) · 3 얼음(키트 그림 + 갈라진 금 + 흰 서리 테). 색은 look_col(rgb 본색, a = 거품 0/1)
uniform float look[8];
uniform vec4 look_col[8];
// 반사(pixel_view.set_reflection·sync): 거울 카메라 그림, 그 투영×보기 행렬, 거울 높이
uniform bool refl_on = false;
uniform sampler2D refl_tex : filter_nearest;
uniform mat4 refl_mat;
uniform float refl_h = 0.0;
uniform vec3 sky_day = vec3(0.56, 0.66, 0.74);
uniform vec3 sky_night = vec3(0.05, 0.07, 0.11);
// 숲 맵(map_view — 둘레 지형 forest): 빈 반사 자리에 둘레 숲이 비친 짙은 청록 얼룩
uniform float sky_leafy = 0.0;
// 물 색(맵 art.water — 유적 화풍 2026-12-19): water_k > 0이면 물 몸통을 water_col(물가 쪽 밝게·깊은 곳 water_deep)로 — 참고 그림의 맑은 청록 물
uniform vec3 water_col = vec3(0.28, 0.66, 0.62);
uniform vec3 water_deep = vec3(0.03, 0.22, 0.26);
uniform float water_k = 0.0;
uniform vec2 still_at = vec2(0.0);  // 굳은 물결의 가운데(칸)
uniform float water_still = 1.0;  // 0 = 물결째 굳은 물(맵 art.water still — 호박 정원): 흐름이 멎고 둥근 물결이 새겨진 채 선다
uniform vec3 water_elev = vec3(0.0, 1.0, 0.0);  // 깊이 어둠 되돌림: 낮은 높이·높은 높이·세기
uniform vec3 leafy_dark = vec3(0.07, 0.15, 0.13);
uniform vec3 leafy_light = vec3(0.27, 0.42, 0.28);
// 빛 지도(map_view._build_lighting — pixel_light와 같다)
uniform bool light_on = false;
uniform sampler2D glow_tex : filter_linear;
uniform sampler2D linfo_tex : filter_linear;
uniform sampler2D shadow_tex : filter_linear;
uniform vec2 l_origin = vec2(0.0);
uniform vec2 l_size = vec2(1.0);
uniform bool canopy_on = false;
uniform sampler2D canopy : filter_linear;
uniform vec2 canopy_origin = vec2(0.0);
uniform vec2 canopy_size = vec2(1.0);

uniform bool dark_on = false;  // 칸 어둠 그림(map_view._dark_tex — 정점 색 대신, 빛만 바뀌면 그물을 다시 쌓지 않는다)
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);
varying vec3 wpos;
#include "res://scenes/battle/water_surface.gdshaderinc"
#include "res://scenes/battle/step_field.gdshaderinc"

float hash(vec2 p) {
	p = fract(p * vec2(0.1031, 0.1030));
	p += dot(p, p.yx + 33.33);
	return fract((p.x + p.y) * p.x);
}

float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), u.x),
		mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x), u.y);
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

float blob_k(vec2 d) {
	float t = max(0.0, 1.0 - length(d) / blob_radius);
	return t * t;
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	vec2 p = wpos.xz;
	ivec2 c0 = clamp(ivec2(floor(p)), ivec2(0), map_size - 1);
	const float SIN_P = 0.7806247498;
	vec2 ps = dot_px > 0.0 ? vec2((floor(p.x * dot_px) + 0.5) / dot_px, (floor(p.y * SIN_P * dot_px) + 0.5) / (dot_px * SIN_P)) : p;
	vec2 tp = dot_px > 0.0 ? vec2(p.x, p.y * SIN_P) : p;  // 그림 1줄 = 화면 1도트 줄(floor.gdshader tex_p)
	vec2 i0 = round(texelFetch(info, c0, 0).rg * 255.0);
	// 표면 번호(0 = 없음)별 영향 합
	float wt[9];
	ivec4 sv[9];
	for (int j = 0; j < 9; j++) {
		wt[j] = 0.0;
		ivec2 c = c0 + ivec2(j % 3 - 1, j / 3 - 1);
		bool inside = all(greaterThanEqual(c, ivec2(0))) && all(lessThan(c, map_size));
		vec2 ic = inside ? round(texelFetch(info, c, 0).rg * 255.0) : vec2(-99.0, 0.0);
		sv[j] = inside && ic.g > 0.5 && ic.r == i0.r ? ivec4(round(texelFetch(surf, c, 0) * 255.0)) : ivec4(0);
	}
	for (int j = 0; j < 9; j++) {
		float k = blob_k(ps - (vec2(c0 + ivec2(j % 3 - 1, j / 3 - 1)) + 0.5));
		for (int i = 0; i <= j; i++) {
			if (sv[i].b == sv[j].b) {
				wt[i] += k;
				break;
			}
		}
	}
	int best = -1;
	int second = -1;
	float bw = -1e9;
	float sw = -1e9;
	for (int i = 0; i < 9; i++) {
		if (wt[i] <= 0.0) {
			continue;
		}
		vec2 o = vec2(float(sv[i].b) * 3.7, float(sv[i].b) * 1.9);
		float v = wt[i] + (vnoise(ps * 0.8 + o) - 0.5) * blob_noise + (vnoise(ps * 6.0 + o) - 0.5) * blob_jag;
		if (v > bw) {
			sw = bw;
			second = best;
			bw = v;
			best = i;
		} else if (v > sw) {
			sw = v;
			second = i;
		}
	}
	if (best < 0 || sv[best].b == 0) {
		discard;
	}
	ivec4 s = sv[best];
	ivec2 pc = ivec2(floor(tp));
	ivec2 tile = s.rg + ((pc % 4) + 4) % 4;
	vec4 col = texture(tex, (vec2(tile) + clamp(fract(tp), 0.004, 0.996)) * tile_px / atlas_px) * tints[s.b - 1];
	float lk = look[s.b - 1];
	float mg0 = bw - sw;  // 웅덩이 가장자리에서 안쪽까지(덩어리 여유)
	if (lk > 0.5) {
		vec4 lc = look_col[s.b - 1];
		float n1 = vnoise(ps * 2.2 + float(s.b) * 5.0);
		float n2 = vnoise(ps * 6.5 + float(s.b) * 9.0);
		if (lk < 1.5) {
			// 액체: 가운데 짙게, 테 한 단 밝게(젖은 둘레) — 단계로 끊는다
			vec3 base = lc.rgb * (mg0 > rim * 3.0 ? 0.78 : 1.0);
			if (mg0 < rim * 0.9) base = lc.rgb * 1.18 + 0.02;
			// 고정 윤기: 왼쪽 위로 비스듬한 짧은 밝은 줄(해 쪽)
			float st = fract((ps.x - ps.y * 0.6) * 3.0 + n1 * 0.8);
			if (st < 0.06 && n2 > 0.55 && mg0 > rim) base = mix(base, vec3(0.9), 0.35);
			if (lc.a > 0.5 && lc.a < 1.5) {
				// 거품: 칸마다 하나 커졌다 터진다
				vec2 bc = floor(ps * 5.0);
				float bh = hash(bc + float(s.b));
				float ph = fract(TIME * 0.7 + bh * 4.0);
				vec2 bp = (bc + 0.5 + (vec2(bh, hash(bc + 3.0)) - 0.5) * 0.5) / 5.0;
				if (bh > 0.7 && ph < 0.8 && abs(distance(ps, bp) * 32.0 - ph * 2.2) < 0.6 && mg0 > rim) base = lc.rgb * 1.6 + 0.08;
			} else if (lc.a >= 1.5) {
				// 기름: 천천히 도는 무지갯빛 얼룩(옅게)
				float h = vnoise(ps * 1.5 + vec2(TIME * 0.05, 0.0));
				vec3 sheen = 0.5 + 0.5 * cos(6.2831 * (h + vec3(0.0, 0.33, 0.67)));
				if (n1 > 0.6) base = mix(base, sheen * 0.45, 0.35);
			}
			col = vec4(base, 0.93);
		} else if (lk < 2.5) {
			// 진흙: 짙은 젖은 웅덩이 + 마른 껍질 얼룩, 가장자리는 옅게
			vec3 base = lc.rgb;
			if (n1 > 0.58) base *= 0.7;  // 고인 물
			else if (n2 > 0.66) base = base * 1.25 + 0.03;  // 마른 껍질
			if (n1 > 0.7 && n2 > 0.6) base = mix(base, vec3(0.75, 0.8, 0.82), 0.25);  // 고인 물 윤기
			col = vec4(base, mg0 < rim * 0.9 ? 0.75 : 0.9);
		} else {
			// 얼음: 키트 그림 위 갈라진 금 + 흰 서리 테
			vec2 g = floor(ps * 1.15);
			float d1 = 9.0;
			float d2 = 9.0;
			for (int j = -1; j <= 1; j++) {
				for (int i = -1; i <= 1; i++) {
					vec2 c = g + vec2(float(i), float(j));
					float dd = distance(ps * 1.15, c + vec2(hash(c), hash(c + 7.1)));
					if (dd < d1) { d2 = d1; d1 = dd; } else if (dd < d2) { d2 = dd; }
				}
			}
			// 물과 헷갈리지 않게(2026-12-19 사용자 — '물 웅덩이인지 얼음인지 모르겠다'): 밝고 불투명한 옅은 청백 몸통,
			// 흰 서리 얼룩, 흰 금, 두꺼운 흰 서리 테. 물결·깊이 어둡게·젖은 테는 없다(아래 반사 단계에서 건너뜀)
			vec3 base = mix(col.rgb, vec3(0.70, 0.82, 0.90), 0.6);
			if (n1 > 0.62) base = mix(base, vec3(0.88, 0.94, 0.98), 0.5);  // 서리 얼룩
			else if (n2 < 0.3) base *= 0.88;  // 맑은 얼음(조금 속이 비침)
			if (d2 - d1 < 0.035 && n1 > 0.36) base = mix(base, vec3(0.95, 0.98, 1.0), 0.5);  // 금은 크고 드물게·군데군데 끊겨(2026-12-22 — 촘촘한 흰 그물이 바닥보다 눈에 띄었다)
			if (mg0 < rim * 1.6) base = mix(base, vec3(0.94, 0.97, 1.0), 0.8);
			col = vec4(base, 0.95);
			col.rgb *= lc.rgb;  // 맵 표면 빛깔(art.surface_tint)
		}
	}
	float margin = bw - sw;
	float R = reflect[s.b - 1];
	// 물 색 맵: 물·깊은 물이 맞닿은 곳은 물가가 아니다(강 가운데 밝은 테 줄이 생겼다 — 2026-12-19 유적 화풍 4단계)
	if (R > 0.0 && second >= 0 && sv[second].b != 0 && reflect[sv[second].b - 1] > 0.0) margin = max(margin, rim * 12.0);
	bool ice = lk > 2.5 && lk < 3.5;
	// 빛 지도: 빛 단계·기본 빛·드리운 그림자·광원 빛
	vec3 linf = vec3(1.0, 0.0, 1.0);
	float shade = 1.0;
	vec3 glow = vec3(0.0);
	if (light_on) {
		vec2 luv = (ps - l_origin) / l_size;
		linf = texture(linfo_tex, luv).rgb;
		float sg = texture(shadow_tex, luv).r;
		shade = sg > 0.66 ? 1.0 : (sg > 0.33 ? 0.6 : 0.3);
		glow = texture(glow_tex, luv).rgb;
	}
	if (canopy_on) {
		float cs = texture(canopy, (ps - canopy_origin) / canopy_size).r;
		shade = min(shade, cs > 0.5 ? 0.4 : (cs > 0.15 ? 0.7 : 1.0));
	}
	bool sea = R > 0.0 && !ice && w_ready;
	float tw = floor(TIME * 8.0) / 8.0 * water_still;
	float m = margin / (rim * 2.4);  // 물가 띠 자(1쯤 = 3~4도트)
	Water w;
	if (sea) {
		m += (vnoise(ps * vec2(10.0, 8.0)) - 0.5) * 0.7;
		w = water_wave(ps, m, tw);
	}
	if (R > 0.0) {
		vec3 sky = mix(sky_night, sky_day, clamp(linf.b, 0.0, 1.0));
		if (sky_leafy > 0.0) {
			// 멀리 비친 숲: 잎 덩어리 얼룩, 기본 빛 따라 어둡게
			vec2 fp = vec2(ps.x + (sea ? w.slope * 0.5 : 0.0), ps.y * 1.6);
			float fn = vnoise(fp * 1.3) * 0.65 + vnoise(fp * 3.7 + 4.1) * 0.35;
			vec3 fol = fn > 0.62 ? leafy_light : (fn > 0.45 ? mix(leafy_dark, leafy_light, 0.5) : leafy_dark);
			sky = mix(sky, fol * mix(0.35, 1.0, clamp(linf.b, 0.0, 1.0)), sky_leafy * 0.6);
		}
		sky *= mix(0.35, 1.0, shade);  // 그늘 아래는 하늘이 덜 비친다
		vec3 refl = sky;
		float bright = 0.0;  // 밝게 비친 것(불·빛나는 것)은 물에 또렷하게
		float seen = 0.0;  // 하늘 아닌 것이 비친 만큼
		if (refl_on) {
			vec2 off = sea ? round(vec2(w.slope * 3.2, w.slope * 4.5)) / 32.0 : vec2(0.0);
			vec4 cp = refl_mat * vec4(ps.x + off.x, 2.0 * refl_h - wpos.y, ps.y + off.y, 1.0);
			vec2 ruv = vec2(cp.x / cp.w * 0.5 + 0.5, 0.5 - cp.y / cp.w * 0.5);  // 그림 줄은 위에서부터
			if (all(greaterThan(ruv, vec2(0.0))) && all(lessThan(ruv, vec2(1.0)))) {
				vec4 rc = texture(refl_tex, ruv);
				refl = rc.rgb + sky * (1.0 - rc.a);  // 거울 그림은 검은 투명 바탕 위에 섞여 있다(미리 곱한 색)
				bright = smoothstep(0.55, 0.85, max(max(rc.r, rc.g), rc.b));
				seen = rc.a;
			}
		}
		float gl = clamp(max(max(glow.r, glow.g), glow.b), 0.0, 1.0);
		if (ice) {
			refl = mix(refl, sky, 0.22 * (1.0 - bright));
			col.rgb = mix(col.rgb, refl * mix(vec3(0.8, 0.9, 0.95), vec3(1.0), bright), mix(R, 0.85, bright) * 0.35);
			col.rgb *= 1.0 - 0.5 * gl * (1.0 - bright);
		} else if (sea) {
			// 빛 판의 깊이 어둠(낮은 곳일수록 어둡게)을 물은 덜 받는다 — 맑은 물이 협곡 바닥에서 밝게 보이게
			float lift = 1.0 + water_elev.z * (1.0 - clamp((wpos.y - water_elev.x) / max(0.01, water_elev.y - water_elev.x), 0.0, 1.0));
			vec3 wc = water_k > 0.0 ? water_col : vec3(0.28, 0.45, 0.46);
			vec3 wd = water_k > 0.0 ? water_deep : vec3(0.09, 0.19, 0.24);
			vec3 elec = tints[s.b - 1].rgb;
			wc *= mix(vec3(1.0), elec, 0.6);
			vec3 bed = w.depth < 0.62 ? water_bed(ps, w, tw, shade) : wd;
			vec3 body = water_body(ps, w, bed, wc, wd);
			float df = smoothstep(0.12, 0.6, w.depth);
			// 물결 면: 그늘 면은 짙은 물이 들여다보이고, 해 쪽 면은 하늘을 받는다
			vec3 sk = mix(wc, sky, 0.4);
			if (w.face == -1) body = mix(body, wd, 0.34) * 0.90;
			else if (w.face == -2) body = mix(body, wd, 0.55) * 0.80;
			else if (w.face == 1) body = mix(body, sk, 0.2 + 0.14 * df);
			else if (w.face == 2) body = mix(body, sk * 1.18, 0.36 + 0.16 * df);
			// 비친 세계: 깊고 어두운 물일수록 또렷하고, 그늘 면에는 덜
			float rk = mix(0.07, 0.25, df) * (w.face < 0 ? 0.6 : 1.0) * mix(0.7, 1.15, seen);
			body = mix(body, refl, mix(rk, 0.7, bright));
			// 해 비친 마루: 햇빛이 닿고 바람이 이는 자리의 가장 높은 마루만. 등불 가까이는 등불 색
			float warm = clamp(linf.b, 0.0, 1.0) * step(0.66, shade) * step(0.5, water_still);
			if (w.face == 2 && w.height > 0.6 + 0.05 * (1.0 - w.open)) {
				body = mix(body, vec3(0.98, 0.86, 0.62), 0.42 * warm * mix(0.4, 1.0, df));
				body += glow * 0.35;
			}
			// 부서지는 물: 바위 둘레·뒤, 폭포 밑
			float fn2 = wn(ps * vec2(3.4, 4.6) - w.flow * tw * 0.8 + vec2(0.0, tw * 0.3)).x * 0.62 + wn(ps * vec2(8.0, 11.0) - w.flow * tw * 1.6).y * 0.38;
			vec3 foam = mix(vec3(0.80, 0.84, 0.78), sky, 0.18) * mix(0.55, 1.0, shade) * mix(0.55, 1.0, clamp(linf.b, 0.0, 1.0));
			if (fn2 < w.churn * 0.74) body = fn2 < w.churn * 0.44 ? foam : mix(body, foam, fn2 < w.churn * 0.6 ? 0.6 : 0.3);
			// 물가
			float hs = texture(w_field, ps / vec2(map_size)).r;  // 물가 수심(벼랑 밑은 처음부터 깊다)
			float steep = smoothstep(0.2, 0.34, hs);
			float lap = sin(tw * 0.9 + wn(ps * 0.7).x * 9.0) * 0.45;  // 밀려왔다 물러난다
			float br = wn(ps * vec2(1.9, 2.6) + vec2(tw * 0.05, 0.0)).z;  // 거품 줄이 끊기는 자리
			float a = 1.0;
			if (m < 1.0 + lap * 0.5) {
				// 젖은 땅(완만한 데) · 벼랑 밑 그늘 줄
				vec3 mud = texture(w_bed, (floor(vec2(ps.x, ps.y * W_SIN) * 32.0) + 0.5) / 256.0).rgb * vec3(0.62, 0.56, 0.46);
				body = mix(mud, wd * 0.7, steep * 0.8);
				a = mix(m > 0.3 ? 0.9 : 0.5, 0.96, steep);
			} else if (m < 1.75 + lap * 0.5) {
				// 거품은 군데군데만, 물빛이 섞인 한 단 어두운 색으로 — 고른 흰 줄은 물을 종이처럼 오려 보이게 한다(2027-01-01)
				body = br > mix(0.60, 0.66, steep) ? mix(body, foam, 0.55) : mix(body, foam, br > 0.5 ? 0.2 : 0.0);
			} else if (m < 2.5 + lap) {
				body *= 0.86;
			} else if (m < 3.0 + lap && br > 0.64) {
				body = mix(body, foam, 0.3);  // 뒤따르는 둘째 줄
			}
			if (water_still < 0.5) {  // 굳은 둥근 물결: 돌이 떨어진 자리에서 퍼진 밝은 마루 + 바로 안쪽 그늘
				float rg = fract(distance(ps, still_at) * 1.5 + (vnoise(ps * 3.5) - 0.5) * 0.35);
				if (rg < 0.10) body = mix(body, vec3(0.80, 0.66, 0.42), 0.55);
				else if (rg < 0.22) body *= 0.72;
			}
			float ring = step_ring(ps);  // 물을 걷는 발이 낸 고리
			if (ring > 0.15 && wn(ps * 2.3 + 11.0).x > 0.4) body = mix(body, foam, 0.6 * ring);  // 군데군데 끊긴다
			else if (ring < -0.15) body *= 1.0 + 0.22 * ring;
			// 빛 웅덩이 안: 화면 빛 층이 퍼진 빛을 더하므로 물은 미리 어둡게
			body *= 1.0 - 0.4 * gl * (1.0 - bright);
			col = vec4(body * mix(1.0, lift, 0.72), a);
		}
	} else if (!ice && margin < rim * 0.5) {
		col.rgb = mix(col.rgb, vec3(0.78, 0.88, 0.86), 0.5);  // 젖은 테(진흙·기름 …)
		col.a = max(col.a, 0.95);
	} else if (!ice && margin < rim * 1.4) {
		col.rgb *= 0.8;  // 안쪽 깊이 띠
	}
	ALBEDO = col.rgb * COLOR.rgb * (dark_on ? texture(dark_tex, wpos.xz / dark_size).r : 1.0);
	ALPHA = col.a;
}
