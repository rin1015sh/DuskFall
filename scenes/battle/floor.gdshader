// 바닥 그림(칸 데이터 텍스처로 칸마다 바닥을 찾아 그린다).
// - 종류가 다른 바닥 경계(덩어리 방식): 둘레 3×3 칸이 저마다 칸 가운데에서 둥글게 퍼지는 영향(반경 blob_radius)을 주고,
//   같은 바닥끼리 더한 값 + 바닥마다 다른 잡음이 가장 큰 바닥을 그린다 — 칸 모양 네모가 아니라 둥글고 들쭉날쭉한 덩어리.
//   경계는 섞지 않고 딱 끊되(도트 그림), 어두운 쪽 바닥의 경계 띠에 그늘(밝은 바닥이 덮고 올라온 느낌).
//   dot_px > 0이면 경계를 1도트 격자에 맞춘다(도트 화면). 높이가 다른 칸·벽 칸은 끼지 않는다(절벽 가장자리는 그대로).
// - 같은 바닥의 두 변형(a·b): 세계 좌표 잡음 얼룩으로 섞는다(경계는 그림 밝기로 비틀어 또렷하게). 변형 b는 2칸 밀어 깐다.
// 그림 조각은 세계 좌표로 고르므로(4칸 묶음 그림의 나머지 조각) 칸 경계를 넘어도 무늬가 이어진다.
// - 자연 지형(rock_on): 가파른 곳(법선이 누운 곳)은 바위 그림(키트 바위 벽면)을 세계 좌표로 입혀 섞는다 — 절벽이 바닥과 한 그물.
//   캐릭터 앞(남쪽)을 가리는 가파른 곳은 체크무늬로 비친다(terrain.gdshader와 같다).
// 정점 색 = 음영·어둠. 빛 없음.
shader_type spatial;
render_mode unshaded, cull_disabled;
#include "res://scenes/battle/dot_anchor.gdshaderinc"
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest;
// 칸마다 RGBA8: r,g = 변형 a 묶음의 첫 조각(조각 단위), b,a = 변형 b
uniform sampler2D cells : filter_nearest;
// 칸마다 RG8: r = 높이, g = 바닥 있음(1)
uniform sampler2D info : filter_nearest;
uniform ivec2 map_size = ivec2(1, 1);
// 칸 데이터 (0,0)이 놓인 세계 칸(맵 둘레 그물은 맵 밖까지 덮는 칸 데이터를 쓴다)
uniform ivec2 cell_origin = ivec2(0, 0);
uniform vec2 atlas_px = vec2(2048.0, 3328.0);
uniform float tile_px = 64.0;
// 변형 얼룩 크기(칸)·경계 너비
uniform float patch_cells = 3.2;
uniform float edge_soft = 0.05;
// 덩어리: 칸 영향 반경(칸)·잡음 세기(큰 물결·잔 들쭉날쭉)·경계 그늘 띠(영향 차이)·그늘 세기
uniform float blob_radius = 1.3;
uniform float blob_noise = 0.22;
uniform float blob_jag = 0.16;
uniform float rim = 0.07;
uniform float edge_shade = 0.22;
// 경계를 맞출 도트 격자(칸당 도트 수, 0 = 맞추지 않음)
uniform float dot_px = 0.0;
// 수관 그늘(map_view._build_canopy): 나무 수관 아래 그늘 세기(R, 세계 좌표 → canopy_origin·canopy_px로 찾음).
// 그늘 안에 잎 사이로 드는 빛 점이 천천히 흐르고(바람), 세기는 두 단계로 끊는다(도트 그림).
uniform bool canopy_on = false;
uniform sampler2D canopy : filter_linear;
uniform vec2 canopy_origin = vec2(0.0);
uniform vec2 canopy_size = vec2(1.0);
uniform float canopy_dark = 0.36;
// 섞을 수 있는 높이 차(블록 지형 0 = 같은 높이만, 자연 지형 1 = 언덕을 넘어서도)
uniform float blend_dh = 0.0;
// 정점 색 되돌림 배율(자연 지형: 평지 밝기를 1로, 빛 받는 비탈은 더 밝게)
uniform float shade_gain = 1.0;

// 자연 지형 바위: 켜기, 그림(벽면 시트), 묶음(px: x, y, 너비, 높이), 시트 크기
uniform bool rock_on = false;
uniform sampler2D rock_tex : source_color, filter_nearest;
uniform vec4 rock_frame = vec4(0.0, 0.0, 256.0, 160.0);
uniform vec2 rock_atlas = vec2(1024.0, 1024.0);
uniform vec3 rock_mid = vec3(0.42, 0.38, 0.34);
// 바위 면 음영 끊기: 단계 수(0 = 끔)·누르기(평균 rock_flat 쪽으로 rock_amp만 남김)
uniform float rock_post = 0.0;
uniform float rock_flat = 0.8;
uniform float rock_amp = 0.6;
// 먹선 맵 둘레(map_surround): 맵 안과 같은 재질 두 장(바탕·얼룩)을 같은 화면 투영으로 — 맵 끝에서 풀 결이 바뀌지 않게. 얼룩 가장자리는 풀잎 잡음으로 성기게(그늘 띠 없음)
uniform bool ink_on = false;
uniform sampler2D ink_a : source_color, filter_nearest, repeat_enable;
uniform sampler2D ink_b : source_color, filter_nearest, repeat_enable;
uniform ivec4 ink_patch = ivec4(-1);
uniform vec4 actors[24];
uniform int actor_count = 0;
// 칸 어둠 그림(terrain.gdshader와 같다 — 정점 색에 어둠을 굽지 않는다, 둘레 바닥은 끔)
// 높이 읽힘(2026-12-19 맵 개편 — 자연 지형만): 높을수록 따뜻하고 밝게, 낮을수록 푸르고 어둡게(골짜기 안개). elev_k = 세기(맵 높이 폭에 맞춰 map_view가 준다)
uniform float h_lo = 0.0;
uniform float h_hi = 1.0;
uniform float elev_k = 0.0;
// 절벽 마루 턱 빛(UV.y = 마루 정도, UV.x = 가파름 — terrain_natural.build_floor)·바위 층리 줄 세기
uniform float crest_k = 0.0;
uniform float strata_k = 0.0;
// 가림 걷어 내기: 캐릭터보다 남쪽·발보다 cut_h 넘게 높은 지형은 캐릭터 둘레 화면 원(반지름 cut_r × 크기)에서 지운다(가장자리는 디더)
uniform float cut_r = 0.0;
uniform float cut_h = 0.6;
uniform bool dark_on = false;
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);

varying vec3 wpos;
varying vec3 wnormal;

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

ivec4 cell_tiles(ivec2 c) {
	return ivec4(round(texelFetch(cells, c, 0) * 255.0));
}

vec2 cell_info(ivec2 c) {
	return round(texelFetch(info, c, 0).rg * 255.0);
}

vec4 tile_tex(ivec2 tile, vec2 f) {
	return texture(tex, (vec2(tile) + clamp(f, 0.004, 0.996)) * tile_px / atlas_px);
}

ivec2 wrap4(ivec2 v) {
	return ((v % 4) + 4) % 4;
}

// 카메라가 내려다보는 각(sin) — 바닥 세로 1유닛이 화면에서 이만큼 눌린다
const float SIN_P = 0.7806247498;
const float BAYER4[16] = float[16](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);

// 그림을 입히는 좌표: 도트 화면이면 세로를 원근만큼 늘려(z × sin) 그림 1줄 = 화면 1도트 줄(바닥 도트가 빠지거나 얇아지지 않게).
// 그림 묶음이 칸보다 세로로 조금 길어지지만 이어 까는 바닥이라 드러나지 않는다.
vec2 tex_p(vec2 p) {
	return dot_px > 0.0 ? vec2(p.x, p.y * SIN_P) : p;
}

// 도트 격자에 맞춘 점: 가로는 세계 1/dot_px, 세로는 화면 도트 줄(z × sin 기준)
vec2 dot_snap(vec2 p) {
	return vec2((floor(p.x * dot_px) + 0.5) / dot_px, (floor(p.y * SIN_P * dot_px) + 0.5) / (dot_px * SIN_P));
}

// 칸 c의 바닥을 세계 점 p에 그린다(변형 a·b 얼룩 섞기)
vec3 floor_color(ivec2 c, vec2 p) {
	ivec4 t = cell_tiles(c);
	vec2 tp = tex_p(p);
	ivec2 pc = ivec2(floor(tp));
	vec2 f = fract(tp);
	vec4 a = tile_tex(t.rg + wrap4(pc), f);
	vec4 b = tile_tex(t.ba + wrap4(pc + ivec2(2, 2)), f);
	vec2 q = p / patch_cells;
	float m = vnoise(q) * 0.65 + vnoise(q * 2.7 + 17.3) * 0.25 + vnoise(q * 7.1 + 3.9) * 0.10;
	float la = dot(a.rgb, vec3(0.299, 0.587, 0.114));
	float lb = dot(b.rgb, vec3(0.299, 0.587, 0.114));
	float d = m - 0.5 + (lb - la) * 0.35;
	return mix(a.rgb, b.rgb, smoothstep(-edge_soft, edge_soft, d));
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnormal = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
}

// 칸 c가 칸 c0와 섞일 수 있는가(지도 안·바닥·같은 높이)
bool can_blend(ivec2 c, ivec2 c0) {
	if (any(lessThan(c, ivec2(0))) || any(greaterThanEqual(c, map_size))) {
		return false;
	}
	vec2 ic = cell_info(c);
	return ic.g > 0.5 && abs(ic.r - cell_info(c0).r) <= blend_dh + 0.5;
}

// 칸 가운데에서의 거리 → 영향(반경 밖 0)
float blob_k(vec2 d) {
	float t = max(0.0, 1.0 - length(d) / blob_radius);
	return t * t;
}

// 바닥 종류마다 다른 잡음(경계를 들쭉날쭉하게)
float blob_n(ivec4 t, vec2 p) {
	vec2 o = vec2(float(t.r * 7 + t.b * 3), float(t.g * 5 + t.a * 11)) * 1.37;
	return (vnoise(p * 1.1 + o) - 0.5) * blob_noise + (vnoise(p * 5.3 + o * 2.1) - 0.5) * blob_jag * 0.6 + (vnoise(p * 11.0 + o * 3.3) - 0.5) * blob_jag * 0.4;
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	// 거울 카메라(물 반사 — 아래에서 올려다봄, 카메라 뒤쪽 축 y < 0): 위를 보는 면(바닥·윗면)은 아래서 보이지 않으니 버린다
	if (INV_VIEW_MATRIX[2].y < 0.0 && abs(normalize(cross(dFdx(wpos), dFdy(wpos))).y) > 0.6) {
		discard;
	}
	vec2 p = wpos.xz;
	ivec2 c0 = clamp(ivec2(floor(p)) - cell_origin, ivec2(0), map_size - 1);
	vec2 ps = dot_px > 0.0 ? dot_snap(p) : p;
	ivec4 tl[9];
	float wt[9];
	bool ok[9];
	for (int j = 0; j < 9; j++) {
		ivec2 c = c0 + ivec2(j % 3 - 1, j / 3 - 1);
		ok[j] = j == 4 || can_blend(c, c0);
		tl[j] = ok[j] ? cell_tiles(c) : ivec4(-1);
		wt[j] = 0.0;
	}
	// 같은 바닥끼리 영향을 더한다(처음 나온 자리에 모은다)
	for (int j = 0; j < 9; j++) {
		if (!ok[j]) {
			continue;
		}
		float k = blob_k(ps - (vec2(c0 + cell_origin + ivec2(j % 3 - 1, j / 3 - 1)) + 0.5));
		for (int i = 0; i <= j; i++) {
			if (ok[i] && tl[i] == tl[j]) {
				wt[i] += k;
				break;
			}
		}
	}
	int best = 4;
	int second = -1;
	float bw = -1e9;
	float sw = -1e9;
	for (int i = 0; i < 9; i++) {
		if (!ok[i] || wt[i] <= 0.0) {
			continue;
		}
		float v = wt[i] + blob_n(tl[i], ps);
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
	ivec2 cb = c0 + ivec2(best % 3 - 1, best / 3 - 1);
	vec3 col;
	if (ink_on) {
		float pw = 0.0;
		float all = 0.001;
		for (int i = 0; i < 9; i++) {
			all += wt[i];
			pw += tl[i] == ink_patch ? wt[i] : 0.0;
		}
		float sv = p.y * SIN_P - wpos.y * 0.625;
		vec2 q = floor(vec2(p.x, sv) * 32.0);
		float nz = vnoise(p * 1.4 + 11.0) * 0.4 + vnoise(q / 5.0) * 0.34 + hash(vec2(q.x, floor(q.y / 5.0 + hash(vec2(q.x, 3.0))))) * 0.26;
		vec2 iuv = vec2(p.x, sv) / 8.0;
		col = pw / all > 0.2 + nz * 0.8 ? texture(ink_b, iuv).rgb : texture(ink_a, iuv).rgb;
	} else {
		col = floor_color(cb, p);
	}
	if (!ink_on && second >= 0 && second != best && tl[second] != tl[best] && bw - sw < rim) {
		vec3 other = floor_color(c0 + ivec2(second % 3 - 1, second / 3 - 1), p);
		// 어두운 쪽 바닥의 경계 띠에 그늘
		if (dot(col, vec3(0.299, 0.587, 0.114)) < dot(other, vec3(0.299, 0.587, 0.114))) {
			col *= 1.0 - edge_shade;
		}
	}
	if (rock_on) {
		vec3 n = normalize(wnormal);
		// 법선만 보면 울퉁불퉁한 바위 면의 누운 조각마다 바닥 그림이 얼룩으로 드러난다 — 다듬은 가파름(UV.x, terrain_natural)도 본다
		float rw = max(smoothstep(0.58, 0.38, n.y), smoothstep(0.14, 0.4, UV.x));
		if (rw > 0.001) {
			// 면 방향으로 감기: 남북을 보면 x, 동서를 보면 z를 따라. 단(160px)마다 가로로 어긋나게.
			float along = abs(n.z) >= abs(n.x) ? p.x : p.y;
			float band = floor(wpos.y * 40.0 / (rock_frame.w - 1.0));
			float u = rock_frame.x + mod(along * 64.0 + band * 97.0, rock_frame.z);
			float v = rock_frame.y + rock_frame.w - 0.5 - mod(wpos.y * 40.0, rock_frame.w - 1.0);
			if (dot_px > 0.0) {
				// 도트 화면: 화면 방향에서 비추듯 입힌다(가로 = 세계 x, 세로 = 화면 줄) — 비탈 기울기로 그림이 늘어나 뭉개지지 않게
				float sy = (wpos.y * 0.625 - wpos.z * SIN_P) * 64.0;
				u = rock_frame.x + mod(floor(wpos.x * 64.0), rock_frame.z);
				v = rock_frame.y + mod(floor(-sy), rock_frame.w);
			}
			// 벽면 그림의 투명한 자리(부서진 가장자리)는 검게 읽혀 얼룩이 된다 — 비켜 한 번 더 뽑고, 그래도 비면 바위 중간색
			vec4 r4 = texture(rock_tex, vec2(u, v) / rock_atlas);
			if (r4.a < 0.5) {
				vec2 uv2 = vec2(rock_frame.x + mod(u - rock_frame.x + rock_frame.z * 0.5, rock_frame.z), rock_frame.y + mod(v - rock_frame.y + rock_frame.w * 0.37, rock_frame.w));
				vec4 r5 = texture(rock_tex, uv2 / rock_atlas);
				r4 = r5.a > r4.a ? r5 : r4;
			}
			vec3 rock = mix(rock_mid, r4.rgb, smoothstep(0.2, 0.6, r4.a));
			vec2 q = vec2(along, wpos.y);
			rock *= mix(0.74, 1.08, vnoise(q * 0.8 + 5.0) * 0.7 + vnoise(q * 2.9) * 0.3);
			if (strata_k > 0.0) {
				// 층리: 높이 1단계쯤마다 흔들린 가로 금(그늘) + 그 위 밝은 턱 — 바위 면이 몇 층인지 읽힌다
				float sy = wpos.y + (vnoise(vec2(along * 0.7, 3.1)) - 0.5) * 0.5;
				float fr = fract(sy);
				rock *= 1.0 - strata_k * smoothstep(0.1, 0.0, fr) + strata_k * 0.5 * smoothstep(0.1, 0.18, fr) * smoothstep(0.3, 0.18, fr);
				// 바위 면은 위가 밝고(해) 발치가 어둡다
				rock *= mix(0.84, 1.1, smoothstep(h_lo, h_hi, wpos.y) * 0.4 + fr * 0.6);
			}
			col = mix(col, rock, rw);
			if (rw > 0.35 && cut_r <= 0.0) {
				ivec2 dc = dot_cell(wpos, VIEW_MATRIX, abs(dFdx(VERTEX.x)));
				for (int i = 0; i < actor_count; i++) {
					vec4 a = actors[i];
					if (wpos.z > a.z + 0.35) {
						vec3 av = (VIEW_MATRIX * vec4(a.xyz, 1.0)).xyz;
						vec2 d = VERTEX.xy - av.xy;
						if (abs(d.x) < 0.42 * a.w && d.y > -0.3 && d.y < 1.6 * a.w) {
							if (((dc.x + dc.y) & 1) == 0) {
								discard;
							}
						}
					}
				}
			}
		}
		if (crest_k > 0.0 && UV.y > 0.001) {
			// 마루 턱: 아래가 꺼지는 가장자리를 밝고 따뜻하게(1~2도트 테)
			float cr = UV.y;
			col = mix(col, col * 1.32 + vec3(0.05, 0.035, 0.0), cr * crest_k);
		}
		if (elev_k > 0.0) {
			float e = clamp((wpos.y - h_lo) / max(h_hi - h_lo, 1.0), 0.0, 1.0);
			col *= mix(vec3(1.0) - elev_k * vec3(0.3, 0.24, 0.1), vec3(1.0) + elev_k * vec3(0.14, 0.1, 0.0), e);
		}
	}
	if (cut_r > 0.0) {
		for (int i = 0; i < actor_count; i++) {
			vec4 a = actors[i];
			if (wpos.z > a.z + 0.3 && wpos.y > a.y + cut_h) {
				vec3 av = (VIEW_MATRIX * vec4(a.xyz + vec3(0.0, 0.8 * a.w, 0.0), 1.0)).xyz;
				float feet = (VIEW_MATRIX * vec4(a.xyz, 1.0)).y;
				float dd = length(VERTEX.xy - av.xy) / (cut_r * a.w);
				// 화면에서 발보다 아래(= 캐릭터 앞 땅)는 지우지 않는다 — 그 뒤는 땅속이라 빈 구멍만 보인다
				if (dd < 1.0 && VERTEX.y > feet - 0.05) {
					// 4×4 베이어 디더: 가장자리 0.7..1에서 차츰
					ivec2 b4 = dot_cell(wpos, VIEW_MATRIX, abs(dFdx(VERTEX.x))) & ivec2(3);
					int bi = b4.y * 4 + b4.x;
					float bayer = (BAYER4[bi] + 0.5) / 16.0;
					if (smoothstep(1.0, 0.7, dd) > bayer) {
						discard;
					}
				}
			}
		}
	}
	if (canopy_on) {
		float sh = texture(canopy, (ps - canopy_origin) / canopy_size).r;
		if (sh > 0.2) {
			vec2 q = ps + vec2(TIME * 0.12, TIME * 0.05);
			float leaf = vnoise(q * 2.6) * 0.6 + vnoise(q * 6.5 + 9.1) * 0.4;
			float hole = smoothstep(0.66, 0.7, leaf);  // 잎 사이 빛 점
			float band = sh > 0.55 ? 1.0 : 0.55;
			col *= 1.0 - canopy_dark * band * (1.0 - hole * 0.85);
		}
	}
	vec3 shade = COLOR.rgb;
	if (rock_on && rock_post > 0.0) {
		// 바위 면 음영: 울퉁불퉁한 법선이 만든 흐린 얼룩 대신 몇 단계로 끊은 면 — 도트 그림의 바위 덩어리처럼(2026-12-19)
		float rwv = max(smoothstep(0.58, 0.38, normalize(wnormal).y), smoothstep(0.14, 0.4, UV.x));
		float l = mix(rock_flat, COLOR.r, rock_amp);
		l = (floor(l * rock_post + 0.5)) / rock_post;
		shade = mix(shade, vec3(l), rwv);
	}
	ALBEDO = col * shade * shade_gain * (dark_on ? texture(dark_tex, wpos.xz / dark_size).r : 1.0);
}
