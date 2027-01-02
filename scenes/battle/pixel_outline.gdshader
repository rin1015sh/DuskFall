shader_type spatial;
// 도트 외곽선(pixel_view.gd): 화면 가득 판. 2026-12-14 개편(사용자 결정 — ART_DIRECTION 4절, docs/review/2026-12-14_outline_policy.md):
//  - 서 있는 것 전부(캐릭터·몬스터·장치·벽·턱 윗면·큰 소품)에 같은 진하기의 1도트 윤곽선. 바닥·표면·잔풀·빛·효과·구름은 깊이를 안 쓰거나 평면이라 없음.
//  - 선은 그림 도트 격자에 맞춘 정확히 1도트(ss 화소 묶음 단위로 판정 — 두 줄·한 줄로 들쭉날쭉하지 않게).
//    판정: 묶음 가운데 화소의 깊이를 이웃 묶음(상하좌우 1도트)과 비교, 이웃이 depth_threshold 유닛 넘게 앞이면 이 묶음(뒤쪽 = 바깥 테)에 선.
//  - 꺾임선(벽·턱 윗면 앞 모서리): 위쪽이 수평면 기울기, 아래쪽이 세운 면 기울기인 볼록 모서리만(직교 카메라 51.3° — 수평 cot, 세운 면 tan).
//    인형·몬스터 안쪽 굴곡은 이 기울기 짝이 아니라 선이 생기지 않는다. 진하기는 윤곽선보다 옅게(crease_dark).
//  - 선 색 = 고정 색이 아니라 주변 색: 이쪽 색과 맞닿은 저쪽 색을 섞어 둘 중 어두운 쪽 × line_dark, 살짝 푸른 보라(해질녘 그늘).
//  - 그리기는 곱하기(blend_mul — 빛 판 뒤라도 빛·그림자가 그대로): 곱할 값 = 선 색 ÷ 이 화소 색(빛 전 화면 색).
// 깊이는 거꾸로 Z(가까울수록 큼) — near_at()은 가까울수록 큰 유닛 값.
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, blend_mul, fog_disabled, shadows_disabled;

#include "res://scenes/battle/actor_mask.gdshaderinc"

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform float ss = 2.0;  // 그림 1도트 = 버퍼 화소 수
uniform float depth_range = 119.0;
uniform float depth_threshold = 0.45;
uniform bool crease_on = true;
uniform float crease_top = 0.0250;   // 수평면: 화면 위로 1도트마다 멀어지는 유닛(cot 51.3° / 32 — 실측 0.0235~0.0265)
uniform float crease_face = 0.0391;  // 세운 면: 화면 아래로 1도트마다 멀어지는 유닛(tan 51.3° / 32 — 실측 0.0385↑)
uniform float crease_tol = 0.18;
uniform float line_dark = 0.5;      // 선 밝기 = 둘 중 어두운 쪽 × 이 값
uniform float crease_dark = 0.68;
uniform float bg_mix = 0.4;         // 선 색에 섞는 저쪽 색 비율
uniform vec3 line_tint = vec3(0.93, 0.92, 1.07);
// 식물(나무·덤불) 둘레는 옅은 선(2026-12-24 사용자: 나무가 잔디와 어우러지지 않음) — 식물 판 자리 그림(plant_ground.gd)을 세계 x·z로 읽는다
uniform bool plant_on = false;
uniform sampler2D plant_tex : filter_nearest, repeat_disable;
uniform vec2 plant_origin = vec2(0.0);
uniform vec2 plant_size = vec2(1.0);
uniform float plant_k = 0.74;       // 선 자리 밝기(1 = 선 없음)

// 걸어 오르내리는 한 단 흙둔덕의 마루(2027-01-01 시각 리워크 G3): 카메라 뒤로 내려가는 비탈이 깊이를 끊어 길과 풀밭을 가로지르던 선 → 긋지 않고
// 한 도트만 살짝 어둡게. 자리 그림(soft_bank.crest_mask)은 칸마다 [땅 높이 아래끝, 위끝]. 벼랑·담·사물의 선은 그대로다.
uniform bool bank_on = false;
uniform sampler2D bank_tex : filter_nearest, repeat_disable;
uniform vec2 bank_size = vec2(1.0);
uniform float bank_k = 0.9;
uniform vec2 mist_y = vec2(-9999.0);  // 낭떠러지 안개(void.mist) 첫 겹·둘째 겹 높이: 이 아래로 잠길수록 먹선도 사라진다 — 구름 속에 벼랑 윤곽이 실금으로 비쳤다(2027-01-02)

// 인물 둘레 가라앉히기(2026-12-25, 기획서 8-3 G1): 캐릭터 둘레 배경의 튀는 잔점만 이웃 평균 쪽으로 누르고 조금 어둡게 — 인형은 건드리지 않는다
uniform float actor_focus = 1.0;  // 0 = 끔

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
}

float near_at(ivec2 p, ivec2 lim) {
	return texelFetch(depth_tex, clamp(p, ivec2(0), lim), 0).r * depth_range;
}

vec3 col_at(ivec2 p, ivec2 lim) {
	return texelFetch(screen_tex, clamp(p, ivec2(0), lim), 0).rgb;
}

float lum(vec3 c) {
	return dot(c, vec3(0.299, 0.587, 0.114));
}

vec3 line_color(vec3 here, vec3 there, float dark) {
	vec3 base = mix(here, there, bg_mix);
	float target = min(lum(here), lum(there)) * dark;
	return base * (target / max(lum(base), 0.002)) * line_tint;
}

// 곱할 값. 나무·소품처럼 투명 단계에 그려지는 판은 화면 색(screen_tex)에 아직 없어 검정으로 읽힌다 —
// 그대로 쓰면 늘 새까만 테가 된다(2026-12-24에 찾음). 못 읽은 자리는 그 자리 색을 line_dark만큼 누르기만 한다.
vec3 line_mul(vec3 here, vec3 there, vec3 own, float dark) {
	if (lum(here) < 0.012 || lum(there) < 0.012) {
		return line_tint * dark;
	}
	return max(line_color(here, there, dark) / max(own, vec3(0.02)), line_tint * dark * 0.6);
}

bool about(float v, float want) {
	return abs(v - want) < want * crease_tol;
}

// 이 화면 자리가 캐릭터 둘레 타원 안에 얼마나 깊이 드는가(0~1). 타원 = 몸 가운데에서 가로 0.8칸·세로 1.05칸
uniform vec3 actor_mid[64];  // 캐릭터 몸 가운데(카메라 좌표 — actor_mask.gd가 매 프레임)
float calm_at(vec3 at) {
	float k_max = 0.0;
	for (int k = 0; k < 64; k++) {
		if (k >= actor_n) {
			break;
		}
		vec3 m = actor_mid[k];
		if (at.z > m.z + 0.45) {
			continue;  // 캐릭터를 가린 벽·턱(가려진 이의 비침 그림 위)은 건드리지 않는다
		}
		k_max = max(k_max, 1.0 - smoothstep(0.55, 1.15, length((at.xy - m.xy) / vec2(0.8, 1.05))));
	}
	return k_max * actor_focus;
}

void fragment() {
	ivec2 lim = ivec2(VIEWPORT_SIZE) - 1;
	int t = max(int(ss), 1);
	ivec2 p = ivec2(floor(FRAGCOORD.xy));
	ivec2 c = (p / t) * t + ivec2(t / 2);  // 이 화소가 속한 도트 묶음의 가운데
	float n0 = near_at(c, lim);
	ivec2 o[4] = ivec2[](ivec2(t, 0), ivec2(-t, 0), ivec2(0, t), ivec2(0, -t));
	float best = n0;
	ivec2 best_c = c;
	for (int k = 0; k < 4; k++) {
		float nk = near_at(c + o[k], lim);
		if (nk > best) {
			best = nk;
			best_c = c + o[k];
		}
	}
	vec3 here = col_at(c, lim);
	vec3 own = col_at(p, lim);
	vec3 mul = vec3(1.0);
	bool edge = best - n0 > depth_threshold;
	bool plant = false;
	bool bank = false;
	float sunk = 0.0;
	if (edge && (actor_n > 0 || plant_on || bank_on || mist_y.x > -9000.0)) {
		// 캐릭터 둘레에는 선을 긋지 않는다(2026-12-23 사용자) — 앞선 이웃 도트의 세계 자리가 캐릭터 판 위면 건너뜀
		vec2 suv = (vec2(best_c) + 0.5) / vec2(VIEWPORT_SIZE);
		vec4 v = INV_PROJECTION_MATRIX * vec4(vec3(suv, texelFetch(depth_tex, clamp(best_c, ivec2(0), lim), 0).r) * 2.0 - 1.0, 1.0);
		vec3 bw = (INV_VIEW_MATRIX * (v / v.w)).xyz;
		if (on_actor(bw)) {
			edge = false;
		}
		sunk = mist_y.x > -9000.0 ? clamp((mist_y.x - bw.y) / max(mist_y.x - mist_y.y, 0.1), 0.0, 1.0) : 0.0;
		plant = plant_on && texture(plant_tex, (bw.xz - plant_origin) / plant_size).r > 0.5;
		vec2 buv = bw.xz / bank_size;
		vec2 off = max(max(-bw.xz, bw.xz - bank_size), 0.0);  // 맵 밖 한 칸 반(둘레 이음 땅 비탈)은 가장자리 칸을 이어 읽는다
		if (bank_on && max(off.x, off.y) < 1.5) {
			vec2 span = texture(bank_tex, buv).rg;
			bank = bw.y > span.x - (max(off.x, off.y) > 0.0 ? 0.8 : 0.0) && bw.y < span.y;
		}
	}
	if (edge && bank) {
		mul = vec3(bank_k);
	} else if (edge && plant) {
		mul = vec3(plant_k);
	} else if (edge) {
		mul = mix(line_mul(here, col_at(best_c, lim), own, line_dark), vec3(1.0), sunk);
	} else if (crease_on) {
		// 볼록 모서리: 이 도트에서 화면 위로 두 도트는 수평면(1도트마다 crease_top씩 멀어짐), 아래로 1~2도트 구간은 세운 면(crease_face씩).
		// 모서리가 도트 가운데를 지나도 한 도트에만 찍히게: 위쪽 구간(이 도트 → 위 1도트)은 순수 수평이어야 한다(모서리를 품은 다음 도트는 탈락).
		{
			ivec2 up = ivec2(0, -t);  // 버퍼 -y = 화면 위(북쪽·먼 쪽)
			float u1 = near_at(c + up, lim);
			float u2 = near_at(c + up * 2, lim);
			float d1 = near_at(c - up, lim);
			float d2 = near_at(c - up * 2, lim);
			if (about(n0 - u1, crease_top) && about(u1 - u2, crease_top) && about(d1 - d2, crease_face) && n0 > d1) {
				mul = line_mul(here, col_at(c - up, lim), own, crease_dark);
			}
		}
	}
	if (actor_focus > 0.0 && actor_n > 0 && !edge) {
		vec2 cuv = (vec2(c) + 0.5) / vec2(VIEWPORT_SIZE);
		vec4 cv = INV_PROJECTION_MATRIX * vec4(vec3(cuv, n0 / depth_range) * 2.0 - 1.0, 1.0);
		float calm = calm_at(cv.xyz / cv.w);
		if (calm > 0.0 && !on_actor((INV_VIEW_MATRIX * (cv / cv.w)).xyz)) {
			float sum = 0.0;
			float cnt = 0.0;
			for (int k = 0; k < 8; k++) {
				ivec2 q = c + ivec2(k % 3 - 1, k / 3 - 1) * t * 2;
				q = k == 4 ? c + ivec2(2, 2) * t : q;
				if (abs(near_at(q, lim) - n0) < 0.16) {  // 같은 바닥만(인물·소품 색이 번지지 않게)
					sum += lum(col_at(q, lim));
					cnt += 1.0;
				}
			}
			float me = lum(own);
			if (cnt > 2.0 && me > 0.012) {
				mul *= mix(1.0, clamp(sum / cnt / me, 0.45, 1.0), 0.75 * calm);
			}
			mul *= 1.0 - 0.17 * calm;
		}
	}
	ALBEDO = clamp(mul, vec3(0.0), vec3(1.0));
}
