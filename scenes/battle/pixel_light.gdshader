shader_type spatial;
// 화면에 씌우는 빛과 그림자(pixel_view.gd — 도트 카메라 앞 화면 가득 판 두 장).
// 화면 깊이로 세계 위치를 되짚어 빛 지도(map_view._build_lighting)를 찾는다:
//   glow_tex  RGB = 광원 빛(색 × 세기, 칸당 4화소)
//   info_tex  R = 빛 단계(0 어둠·0.5 어스름·1 밝음), B = 광원 뺀 기본 빛
//   shadow_tex = 드리운 그림자(1 없음 → 0 짙음, 높이가 바뀔 때만 다시 만든다)
// mode 0(곱하기 판): 밝은 곳은 살짝 따뜻하게, 어둑한 곳은 차갑게 + 드리운 그림자(차가운 그늘 색) + 가장자리 살짝 어둡게.
// mode 1(더하기 판): 광원 빛 웅덩이 — 매끄럽게 사라진다(2026-12-12: 3단계 띠가 지형 경계처럼 보여 없앰), 불은 일렁인다. 밝은 칸일수록 약하게.
// 면 방향 빛(2026-12-12): 화면 깊이로 면 방향(노멀)을 되짚고, 광원 위치(lamp_pos — LightField.lamps)와 견줘
//   광원을 보는 면(벽·인형 앞)은 더 밝게(더하기 판), 등진 면은 어둡게(곱하기 판). 바닥은 기준(1) — 바닥만 보면 전과 같은 세기.
// 세계 위치는 그림 도트(1/32유닛)에 맞춰 찾아 빛 경계가 도트 계단으로 끊긴다. 규칙(빛 단계·시야)은 바꾸지 않는다 — 그림만.
// 렉 줄이기 6차(2026-12-26): 같은 그림을 싸게 — 직교 카메라라 깊이 → 세계 자리는 한 번 곱해 둔 평면식(w_o·w_x·w_y·w_z), 두 판은 mode를 상수로 갈라 컴파일,
//   빛 단계가 고른 칸(flat_tex)은 가장자리 흩뜨리기를, 광원 빛이 없는 칸(dim_tex)은 광원 고리·면 방향을 건너뛴다. 값은 건너뛰지 않은 것과 같다.
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, blend_mul, fog_disabled, shadows_disabled;

#include "res://scenes/battle/actor_mask.gdshaderinc"

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D glow_tex : filter_linear;
uniform sampler2D info_tex : filter_linear;
uniform sampler2D shadow_tex : filter_linear;
uniform vec2 l_origin = vec2(0.0);
uniform vec2 l_size = vec2(1.0);
const int mode = 0;  // 더하기 판은 pixel_view._add_lighting이 1로 바꿔 만든다
uniform sampler2D flat_tex : filter_nearest;  // 칸마다: 둘레 3×3칸의 빛 단계·기본 빛이 맵 바탕과 같고 지붕이 없다
uniform sampler2D dim_tex : filter_nearest;   // 칸마다: 둘레 2칸 안에 광원 빛이 없다
uniform bool on = false;
uniform float dot_px = 32.0;
uniform vec3 warm = vec3(1.0, 0.96, 0.88);
uniform vec3 dusk = vec3(0.86, 0.9, 1.0);
uniform vec3 night = vec3(0.8, 0.86, 1.0);
uniform vec3 shade = vec3(0.62, 0.6, 0.82);  // 드리운 그림자 곱 색(푸른 보라 — 해질녘 디렉션)
uniform float actor_lift = 1.0;  // 어두운 곳의 캐릭터에 얹는 옅은 빛(0 = 끔)
uniform float vignette = 0.22;
// 명암 덩어리(2026-11-29 — 화면 위계): 맵 크기 잡음으로 햇빛 자리·서늘한 그늘 얼룩(구름 그늘처럼, 움직이지 않음) 2단.
// 곱하기 판이라 밝게는 못 하니 그늘 자리만 어둡고 차갑게. 0이면 끔(어둠 맵·실내).
uniform float patch_k = 0.0;
uniform float patch_scale = 18.0;  // 덩어리 크기(칸)
uniform float glow_gain = 0.2;  // 2026-12-28: 0.42는 바닥 무늬를 지웠다
uniform float lamp_tint = 0.6;
// 높이 색(자연 지형, 2026-12-19): (가장 낮은 바닥, 가장 높은 바닥, 세기) — 낮은 곳일수록 서늘하고 어둡게(골짜기 그늘·안개). 곱하기 판이라 어둡게만.
uniform vec3 elev = vec3(0.0);
uniform vec3 elev_col = vec3(0.34, 0.28, 0.14);  // 낮은 곳 어둠 빼는 양(밝기 × 세기) — 유적 화풍은 더 깊게(screen_look)
uniform float elev_pow = 0.5;
// 층 구역(floor_links.gd — 동굴·지하실 안): 이 칸 구역(x0, y0, x1, y1) 밖은 검게 가린다. z < x면 끔.
uniform vec4 view_box = vec4(0.0, 0.0, -1.0, -1.0);
// 건물 위층(house_plans.gd): 층 구역 밖에 검정 대신 본 지역 그림(배경 카메라)을 깐다 — 더하기 판이 넣는다
uniform sampler2D back_tex : source_color, filter_nearest;
uniform bool back_on = false;
uniform float back_k = 0.72;  // 배경은 조금 어둡게(지금 층이 도드라지게)
// 효과 광원(pixel_view.set_dyn_lights): xy = 세계 x·z, z = 반지름(칸), w = 세기 / 색
uniform vec4 dyn_pos[8];
uniform vec4 dyn_col[8];
uniform int dyn_n = 0;
// 광원(pixel_view._pick_lamps): xyz = 세계 위치(높이 포함), w = 닿는 거리(칸) / 색
uniform vec4 lamp_pos[16];
uniform vec4 lamp_col[16];
uniform int lamp_n = 0;
// 공기(2026-12-22 그래픽 전면 개선 B): 낮은 안개(mist = 안개 윗높이, 두께, 세기, 흐름 속도)와 먼 쪽(화면 위) 옅은 김(haze)
uniform vec4 mist = vec4(0.0);
uniform vec3 mist_col = vec3(0.62, 0.72, 0.76);
uniform float haze = 0.0;
// 밝은 맵의 방 안(지붕 덮인 칸, 2027-01-02 L3): 등불이 안 닿는 구석을 가라앉혀 빛 웅덩이가 보이게. 칸 밝기 규칙(light_grid)은 그대로다
uniform vec3 room_shade = vec3(0.76, 0.75, 0.8);
uniform float roof_lv = 1.0;  // 바깥 빛 단계(맵 기본 — 지붕 면이 쓴다)
uniform float normal_k = 1.0;  // 면 방향 빛 세기(0 = 끔, 비교 --normal_light=0)
// 빛 2단계(2026-12-12): 맞닿은 그림자(ao_k — 벽 밑·발밑·소품 밑 접지 어둠), 반사광(bounce_k — 빛 받은 바닥이 옆 벽·인형을 비춤)
uniform float ao_k = 0.55;
uniform float bounce_k = 0.32;
uniform int dot_blk = 1;  // 그림 1도트 = 버퍼 몇 화소(pixel_view.sync)
uniform float px_unit = 64.0;  // 깊이 그림 화소 / 세계 1유닛(pixel_view.sync)
uniform vec3 shade_ao = vec3(0.55, 0.53, 0.72);  // 맞닿은 그림자 색(푸른 보라 — 검정 아님)
uniform float actor_glow = 0.38;  // 캐릭터가 받는 더하는 빛(등불·주문 번쩍) — 1이면 바닥과 같아 제 색이 날아간다(2026-12-23)
uniform vec3 bounce_tint = vec3(0.86, 0.72, 0.52);  // 반사광 색 = 빛 × 흙·풀 바닥 색(dusk_palette earth 쪽)

// 세계 자리 = w_o + w_x · 화면 u + w_y · 화면 v + w_z · 깊이
varying flat vec3 w_o;
varying flat vec3 w_x;
varying flat vec3 w_y;
varying flat vec3 w_z;

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
	mat4 m = INV_VIEW_MATRIX * INV_PROJECTION_MATRIX;
	w_x = m[0].xyz * 2.0;
	w_y = m[1].xyz * 2.0;
	w_z = m[2].xyz * 2.0;
	w_o = m[3].xyz - m[0].xyz - m[1].xyz - m[2].xyz;
}

float hash2(vec2 q) {
	q = fract(q * vec2(0.1031, 0.1030));
	q += dot(q, q.yx + 33.33);
	return fract((q.x + q.y) * q.x);
}

float vnoise(vec2 q) {
	vec2 i = floor(q);
	vec2 f = fract(q);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash2(i), hash2(i + vec2(1, 0)), f.x), mix(hash2(i + vec2(0, 1)), hash2(i + vec2(1, 1)), f.x), f.y);
}

// 칸 네모로 찍힌 빛 단계·그늘 구역의 가장자리를 흩뜨린다(반 칸 안쪽 — 어느 칸이 어두운지는 그대로 읽힌다)
vec2 ragged(vec2 p) {
	return p + (vec2(vnoise(p * 0.8 + 3.7), vnoise(p * 0.8 + 51.3)) - 0.5) * 0.9 + (vec2(vnoise(p * 2.9 + 9.1), vnoise(p * 2.9 + 77.7)) - 0.5) * 0.35;
}

// 그늘 얼룩: 0 = 햇빛, 0.5 = 옅은 그늘, 1 = 그늘 (큰 덩어리 + 가장자리를 흔드는 작은 잡음)
float patch_of(vec2 p) {
	vec2 q = p / patch_scale;
	float n = vnoise(q + vec2(17.3, 4.1)) * 0.62 + vnoise(q * 2.3 + vec2(3.7, 9.2)) * 0.26 + vnoise(p * 0.9) * 0.12;
	return 1.0 - smoothstep(0.34, 0.5, n);  // 매끄럽게(전: 두 단계 — 지형 경계처럼 보여 2026-12-12)
}

// 면 방향: 이웃 깊이 둘 중 덜 차이 나는 쪽으로(물체 가장자리에서 뒤쪽 면을 섞지 않게), 카메라 쪽을 보게
vec3 normal_at(vec2 uv, float d, vec3 wx, vec3 wy, vec3 wz, vec3 toward) {
	vec2 px = 1.0 / vec2(textureSize(depth_tex, 0));
	float dr = texture(depth_tex, uv + vec2(px.x, 0.0)).r;
	float dl = texture(depth_tex, uv - vec2(px.x, 0.0)).r;
	float du = texture(depth_tex, uv + vec2(0.0, px.y)).r;
	float dd = texture(depth_tex, uv - vec2(0.0, px.y)).r;
	// 모서리 화소(양쪽 이웃 다 멀다): 면 방향을 믿지 못한다 — 위(바닥과 같음)로
	float jump = min(abs(dr - d), abs(d - dl)) + min(abs(du - d), abs(d - dd));
	if (jump > 0.002) {
		return vec3(0.0, 1.0, 0.0);
	}
	vec3 ex = wx * px.x + wz * (abs(dr - d) < abs(d - dl) ? dr - d : d - dl);
	vec3 ey = wy * px.y + wz * (abs(du - d) < abs(d - dd) ? du - d : d - dd);
	vec3 n = normalize(cross(ex, ey));
	return dot(n, toward) < 0.0 ? -n : n;
}

// 광원 하나가 면을 비추는 정도(바닥 대비): x = 곱하기용(등진 면 ≤ 1), y = 더하기용(보는 면 > 1), z = 무게
vec3 lamp_term(vec3 n, vec3 w, vec4 lp) {
	vec3 lv = lp.xyz - w;
	float dxz = length(lv.xz) / max(lp.w, 0.5);
	if (dxz >= 1.0) {
		return vec3(1.0, 1.0, 0.0);
	}
	float dist = length(lv);
	vec3 l = lv / max(dist, 0.001);
	float near = smoothstep(0.35, 1.3, dist);  // 광원 바로 곁(들고 있는 사람·불 위)은 방향을 덜 탄다
	float nl = mix(1.0, dot(n, l), near);
	float nf = mix(1.0, l.y, near);  // 같은 자리 바닥
	float sm = (0.3 + 0.7 * smoothstep(-0.3, 0.8, nl)) / (0.3 + 0.7 * smoothstep(-0.3, 0.8, nf));
	float sa = (0.2 + 1.1 * max(nl, 0.0)) / (0.2 + 1.1 * max(nf, 0.0));
	float wt = (1.0 - dxz) * (1.0 - dxz);
	return vec3(min(sm, 1.0), clamp(sa, 0.0, 1.7), wt);
}

// 불의 일렁임(2027-01-02): 불마다 따로, 되풀이되지 않는 잡음 두 겹 — 줄곧 살짝 떨다가 이따금 푹 꺼진다. 등불·마법 빛은 거의 고르다(lamp_col.w).
// 0 = 가장 밝음. 곱하기 판이 이만큼 어둡게 한다
float flicker_of(int k) {
	float s = float(k) * 13.7;
	float tremble = vnoise(vec2(TIME * 7.0 + s, s));
	float gust = smoothstep(0.55, 0.95, vnoise(vec2(TIME * 1.3 + s * 2.1, s + 5.0)));
	return (0.45 * tremble + 0.55 * gust) * lamp_col[k].w;
}

// 인물이 불 쪽 옆구리에 받는 빛 0~1: 그림 판은 납작하니 가운데에서 옆으로 둥근 몸이라 친다
float actor_side(vec3 w) {
	float sx = 0.0;
	for (int k = 0; k < 64; k++) {
		if (k >= actor_n) {
			break;
		}
		vec4 b = actor_box[k];
		if (abs(w.x - b.x) < b.z && abs(w.z - b.y) < b.z * 0.45) {
			sx = clamp((w.x - b.x) / max(b.z * 0.3, 0.2), -1.0, 1.0);
			break;
		}
	}
	vec2 n = normalize(vec2(sx * 1.4, 1.0 - 0.7 * abs(sx)));
	float s = 0.0;
	for (int k = 0; k < 16; k++) {
		if (k >= lamp_n) {
			break;
		}
		vec2 d = lamp_pos[k].xz - w.xz;
		float r = length(d);
		float f = clamp(1.0 - r / max(lamp_pos[k].w, 0.5), 0.0, 1.0);
		s += f * smoothstep(0.3, 0.9, r) * max(dot(n, d / max(r, 0.001)), 0.0);
	}
	return min(s, 1.0);
}

// 맞닿은 그림자(화면 깊이로 — 반구 가림): 이 점의 면 앞쪽에 솟은 것(벽·인형·소품)이 가까이 있으면 어둡다. 0~1
const vec2 RING0[8] = vec2[8](vec2(1.0, 0.0), vec2(0.70710678, 0.70710678), vec2(0.0, 1.0), vec2(-0.70710678, 0.70710678),
	vec2(-1.0, 0.0), vec2(-0.70710678, -0.70710678), vec2(0.0, -1.0), vec2(0.70710678, -0.70710678));
const vec2 RING1[8] = vec2[8](vec2(0.92387953, 0.38268343), vec2(0.38268343, 0.92387953), vec2(-0.38268343, 0.92387953), vec2(-0.92387953, 0.38268343),
	vec2(-0.92387953, -0.38268343), vec2(-0.38268343, -0.92387953), vec2(0.38268343, -0.92387953), vec2(0.92387953, -0.38268343));

const float AO_MIN = 2.0;

float contact_ao(vec2 uv, float d, vec3 n, vec3 wx, vec3 wy, vec3 wz) {
	float occ = 0.0;
	float touch = 0.0;  // 가까운 고리가 가린 만큼
	vec2 tex = 1.0 / vec2(textureSize(depth_tex, 0));
	float nx = dot(n, wx);
	float ny = dot(n, wy);
	float nz = dot(n, wz);
	for (int ring = 0; ring < 2; ring++) {
		float rw = ring == 0 ? 0.22 : 0.55;  // 세계 유닛
		for (int k = 0; k < 8; k++) {
			vec2 o = (ring == 0 ? RING0[k] : RING1[k]) * rw * px_unit * tex;
			float d2 = texture(depth_tex, uv + o).r;
			// 가파르게 솟은 것만(완만한 지형 굴곡은 빼서 칸 모양 얼룩이 생기지 않게): 면에서 30°↑, 0.1유닛↑ 높이
			float up = nx * o.x + ny * o.y + nz * (d2 - d);
			if (d2 >= 0.99999 || up <= 0.08) {
				continue;
			}
			float dist = length(wx * o.x + wy * o.y + wz * (d2 - d));
			occ += smoothstep(0.45, 0.85, up / dist) * smoothstep(0.08, 0.2, up) * (1.0 - smoothstep(rw * 0.9, rw * 2.4, dist));
		}
		touch = ring == 0 ? occ : touch;
	}
	// 한두 방향만 가린 약한 값은 버린다: 여덟 방향으로만 읽어서, 남기면 사물의 윤곽이 바닥에 옅게 여러 번 복사된다(2027-01-01).
	// 벽 밑·구석은 여러 방향이 함께 가려 그대로 남는다.
	// 가까운 고리가 비었으면 맞닿은 것이 아니다(2027-01-02): 사물 아래 몇 도트 떨어진 바닥에 옅은 얼룩이 따로 떠 있었다.
	return smoothstep(AO_MIN, 4.5, occ) * smoothstep(0.25, 1.0, touch);
}

// 광원 빛(glow_tex)을 0.3칸 둘레 다섯 점 평균으로 — 칸 단위 시야선 가장자리를 부드럽게
vec3 glow_soft(vec2 p) {
	vec2 o = vec2(0.3, 0.0);
	vec3 g = texture(glow_tex, (p - l_origin) / l_size).rgb * 2.0;
	g += texture(glow_tex, (p + o - l_origin) / l_size).rgb;
	g += texture(glow_tex, (p - o - l_origin) / l_size).rgb;
	g += texture(glow_tex, (p + o.yx - l_origin) / l_size).rgb;
	g += texture(glow_tex, (p - o.yx - l_origin) / l_size).rgb;
	return g / 6.0;
}

void fragment() {
	// 그림 도트 격자로 끊기(2026-12-20 그래픽 재정립 A): 버퍼는 몬스터 촘촘한 도트 때문에 그림 1도트 = dot_blk화소 —
	// 빛·그림자·맞닿은 그림자·깊이 어둠을 화소마다 재면 도트보다 잘게 얼룩진다. 도트의 첫 화소 깊이로 재고, 그 도트 안에서
	// 깊이가 크게 다른 화소(사물 가장자리)만 제 깊이로.
	vec2 suv = SCREEN_UV;
	if (dot_blk > 1) {
		vec2 vs = vec2(textureSize(depth_tex, 0));
		vec2 uvc = (floor(FRAGCOORD.xy / float(dot_blk)) * float(dot_blk) + 0.5) / vs;
		if (abs(texture(depth_tex, uvc).r - texture(depth_tex, SCREEN_UV).r) < 0.0005) {
			suv = uvc;
		}
	}
	float d = texture(depth_tex, suv).r;
	vec3 outc = mode == 0 ? vec3(1.0) : vec3(0.0);
	if (on && d < 0.99999) {
		vec3 w = w_o + w_x * suv.x + w_y * suv.y + w_z * d;
		vec2 p = (floor(w.xz * dot_px) + 0.5) / dot_px;
		vec2 uv = (p - l_origin) / l_size;
		vec3 inf = texture(info_tex, uv).rgb;
		float lv_s = inf.r;
		bool on_roof = false;
		float room = 0.0;  // 방 안이고 바탕이 밝은 만큼
		if (texture(flat_tex, uv).r < 0.5) {
			// 지붕 높이는 섞지 않고 제 칸 값으로: 섞으면 벽 칸 가장자리가 지붕으로 읽혀 밝은 띠가 섰다(땅의 계단 띠·벽의 세로 줄, 2027-01-02)
			float rg = texelFetch(info_tex, ivec2(uv * vec2(textureSize(info_tex, 0))), 0).g;
			float roof_y = mod(rg, 0.5) * 32.0;  // 0.5 넘으면 방 안 칸(벽 칸 아님)
			inf = texture(info_tex, (ragged(p) - l_origin) / l_size).rgb;
			// 빛 단계 색 틀기도 칸 경계가 안 보이게 반 칸 둘레 평균
			lv_s = (inf.r * 2.0 + texture(info_tex, (p + vec2(0.5, 0.0) - l_origin) / l_size).r + texture(info_tex, (p - vec2(0.5, 0.0) - l_origin) / l_size).r
				+ texture(info_tex, (p + vec2(0.0, 0.5) - l_origin) / l_size).r + texture(info_tex, (p - vec2(0.0, 0.5) - l_origin) / l_size).r) / 6.0;
			// 지붕(건물 층): 방 안의 빛 단계·등불이 아니라 바깥 빛을 받는다 — info.g = 지붕 덮인 칸의 벽 높이/32
			on_roof = roof_y > 0.05 && w.y > roof_y + 0.08;
			if (on_roof) {
				lv_s = roof_lv;
				inf.b = roof_lv;
			} else if (rg > 0.5) {
				room = clamp(inf.b, 0.0, 1.0);
				inf.b *= 0.5;  // 방 안 등불은 한낮에도 반은 산다
			}
		}
		bool dim = texture(dim_tex, uv).r > 0.5;  // 이 둘레에는 광원 빛이 없다
		vec3 g = on_roof || dim ? vec3(0.0) : glow_soft(p);
		float i = max(max(g.r, g.g), g.b);
		vec3 nrm = vec3(0.0, 1.0, 0.0);
		if (mode == 0 ? (ao_k > 0.0 || i > 0.02) : !dim) {
			nrm = normal_at(suv, d, w_x, w_y, w_z, INV_VIEW_MATRIX[2].xyz);
		}
		float dip = 0.0;
		vec3 dirs = vec3(0.0);  // x·y = 무게 곱한 합, z = 무게 합
		if (normal_k > 0.0 && (mode == 0 ? i > 0.02 : !dim)) {
			for (int k = 0; k < 16; k++) {
				if (k >= lamp_n) {
					break;
				}
				vec3 t = lamp_term(nrm, w, lamp_pos[k]);
				dirs += vec3(t.x * t.z, t.y * t.z, t.z);
				dip += t.z > 0.0 ? t.z * flicker_of(k) : 0.0;
			}
		}
		float dmul = dirs.z > 0.0001 ? dirs.x / dirs.z : 1.0;
		float dadd = dirs.z > 0.0001 ? dirs.y / dirs.z : 1.0;
		float dk = clamp(dirs.z * 3.0, 0.0, 1.0) * normal_k;
		dip = dirs.z > 0.0001 ? dip / dirs.z : 0.0;
		if (mode == 0) {
			float lv = lv_s;
			vec3 tint = lv > 0.5 ? mix(dusk, warm, (lv - 0.5) * 2.0) : mix(night, dusk, lv * 2.0);
			// 상자 벽의 그늘은 북·동 변이 자로 그은 듯 곧아 타일 경계로 읽혔다(2026-12-24) — 그 변만 물결로 흔든다.
			// 가로는 동쪽으로만 비켜 읽는다(서쪽은 그늘을 드리운 벽 칸 — 밝은 틈이 샌다)
			// 서 있는 그림(나무)은 z가 한 줄이라 그늘 변이 세로 직선이 됐다 — 물결에 높이도 넣는다
			float sg = on_roof ? 1.0 : texture(shadow_tex, uv).r;
			if (sg < 0.64) {  // 그늘 안에서만 — 0.64부터는 아래 smoothstep이 어차피 1
				vec2 pw = p + vec2(0.0, floor(w.y * dot_px) / dot_px);
				vec2 sw = vec2(vnoise(pw * vec2(0.9, 1.1) + 21.0) * 0.55 + vnoise(pw * 4.3 + 5.0) * 0.3,
					(vnoise(pw * vec2(1.1, 0.8) + 63.0) - 0.5) * 0.9 + (vnoise(pw * 4.7 + 31.0) - 0.5) * 0.24);
				sg = max(sg, texture(shadow_tex, (p + sw - l_origin) / l_size).r);  // 줄어들기만(벽 윗면에 번지지 않게)
			}
			float sh = smoothstep(0.36, 0.64, sg);  // 그림자 가장자리(2026-12-22: 0.15~0.85는 반 칸 넘게 번져 흐려 보였다)
			outc = tint * mix(shade, vec3(1.0), sh);
			outc *= mix(vec3(1.0), room_shade, room * (1.0 - smoothstep(0.05, 0.5, i)));
			// 광원을 등진 면은 어둡게 — 광원 빛이 닿는 곳만(기본 빛이 밝은 맵에선 약하게)
			outc *= mix(1.0, dmul, dk * smoothstep(0.02, 0.25, i) * (1.0 - 0.7 * inf.b));
			if (i > 0.005) {  // 등불 색은 재질에 곱해 물들인다(2026-12-28) — 더하기만 하면 그림이 하얗게 날아가 형태가 사라졌다
				outc *= 1.0 - 0.24 * dip * smoothstep(0.03, 0.6, i) * (1.0 - 0.85 * inf.b);
				// 불빛이 닿는 곳에서는 밤·저녁의 차가운 색이 빠진다(겹치면 횃불이 누런 초록이 됐다) — 밝기는 그대로
				outc *= mix(vec3(1.0), vec3(dot(tint, vec3(0.3, 0.59, 0.11))) / tint, 0.85 * smoothstep(0.02, 0.4, i));
				outc *= mix(vec3(1.0), g / i, lamp_tint * smoothstep(0.0, 0.7, i) * (1.0 - 0.6 * inf.b));
			}
			if (ao_k > 0.0) {
				// 바닥(위를 보는 면)에만 — 세운 그림(천막·인형 판)이 제 몸을 가리지 않게
				// (세운 그림은 카메라를 보고 서 있어 노멀 y ≈ 0.78 — 바닥은 0.9 넘는 면만)
				float flo = smoothstep(0.88, 0.96, nrm.y);
				float ao = flo > 0.0 ? contact_ao(suv, d, nrm, w_x, w_y, w_z) * flo : 0.0;
				outc *= mix(vec3(1.0), shade_ao, ao * ao_k);
			}
			if (elev.z > 0.0) {
				float e = clamp((w.y - elev.x) / max(elev.y - elev.x, 1.0), 0.0, 1.0);
				outc *= mix(vec3(1.0) - elev.z * elev_col, vec3(1.0), pow(e, elev_pow));
			}
			if (patch_k > 0.0 && !on_roof) {  // 지붕은 그늘 얼룩 없이(2026-12-22 — 넓은 지붕이 흐린 얼룩으로 뭉개졌다)
				vec3 gl = texture(glow_tex, uv).rgb;
				float pk = patch_of(p) * patch_k * (1.0 - clamp(max(max(gl.r, gl.g), gl.b) * 2.5, 0.0, 1.0));  // 광원 빛 안은 그늘 얼룩을 걷는다
				outc *= mix(vec3(1.0), vec3(0.68, 0.75, 0.9), pk);  // 그늘 얼룩: 어둡고 서늘하게(드리운 그림자보다 옅게)
			}
		} else {
			bool actor = on_actor(w);
			// 효과 광원: 둘레를 3단계로 끊어 더한다(빛 웅덩이와 같은 도트 경계)
			for (int k = 0; k < 8; k++) {
				if (k >= dyn_n) {
					break;
				}
				vec4 dp = dyn_pos[k];
				float dd = distance(p, dp.xy) / max(dp.z, 0.1);
				if (dd < 1.0) {
					float e = (1.0 - dd) * (1.0 - dd) * dp.w;
					float band = smoothstep(0.0, 0.6, e);
					outc += dyn_col[k].rgb * band * 0.4 * (1.0 - 0.8 * inf.b);  // 밝은 맵에선 은은하게(빛 웅덩이와 같다)
				}
			}
			if (i > 0.005) {
				float fl = 1.0 - 0.3 * dip;
				float e = i * fl / (i * fl + 0.6);  // 가운데로 갈수록 천천히 밝아진다(전: 0.8에서 꽉 차 하얀 원반)
				float dir = mix(1.0, dadd, dk);  // 광원을 보는 면은 더 밝게, 등진 면은 덜
				// 맵 기본 빛(광원 뺀)이 밝은 곳에서는 약하게, 어두운 곳일수록 빛 웅덩이가 산다
				outc += g / i * e * dir * glow_gain * (1.0 - 0.75 * inf.b);
			}
			if (mist.z > 0.0) {
				vec2 q = p / 7.0 + vec2(TIME * mist.w, TIME * mist.w * 0.35);
				float f = vnoise(q) * 0.62 + vnoise(q * 2.3 + vec2(5.1, 8.7) - TIME * mist.w * 0.8) * 0.38;
				float low = 1.0 - smoothstep(mist.x, mist.x + max(mist.y, 0.1), w.y);
				float a = smoothstep(0.38, 0.8, f) * low * mist.z;
				outc += mist_col * a * (0.35 + 0.65 * lv_s);
			}
			outc += mist_col * haze * smoothstep(0.38, 0.0, suv.y) * (0.25 + 0.75 * lv_s);
			// 반사광: 세운 면(벽·인형·소품)은 앞쪽 0.7칸 바닥이 받은 광원 빛을 바닥 색으로 조금 되받는다
			float side = 1.0 - smoothstep(0.88, 0.96, nrm.y);  // 바닥이 아닌 면(벽·세운 그림)
			if (!dim && bounce_k > 0.0 && side > 0.25) {
				vec3 gb = glow_soft(p + normalize(nrm.xz + vec2(0.0001)) * 0.7);
				float away = clamp(1.4 - dadd, 0.15, 1.0);  // 광원을 바로 보는 면은 이미 밝다 — 등진 면 위주로
				outc += gb * bounce_tint * bounce_k * side * away * (1.0 - 0.75 * inf.b);
			}
			if (actor) {
				outc = mix(outc, vec3(dot(outc, vec3(0.3, 0.55, 0.15))), 0.35) * actor_glow;
				if (i > 0.03) {
					float side_k = actor_side(w);
					side_k = floor(side_k * 4.0 + 0.5) * 0.25;
					outc += g / i * side_k * smoothstep(0.03, 0.6, i) * 0.15 * (1.0 - 0.8 * inf.b) * (1.0 - 0.3 * dip);
				}
				outc += vec3(0.030, 0.036, 0.050) * actor_lift * (1.0 - smoothstep(0.05, 0.4, inf.b));  // 어두운 맵(옥·굴)에서 인물이 배경에 묻히지 않게 — 선이 아니라 옅은 빛(2026-12-25 G3)
			}
		}
		if (view_box.z > view_box.x && back_on) {
			vec2 o3 = max(view_box.xy - w.xz, w.xz - view_box.zw);
			if (max(o3.x, o3.y) > 0.01) {
				outc = mode == 0 ? vec3(0.0) : texture(back_tex, SCREEN_UV).rgb * back_k;
			}
		} else if (view_box.z > view_box.x) {
			vec2 o2 = max(view_box.xy - p, p - view_box.zw);
			float out_k = smoothstep(0.0, 0.75, max(o2.x, o2.y));
			outc *= 1.0 - out_k * (mode == 0 ? 0.96 : 1.0);
		}
	}
	if (back_on && d >= 0.99999) {
		outc = mode == 0 ? vec3(0.0) : texture(back_tex, SCREEN_UV).rgb * back_k;
	}
	if (mode == 0) {
		float r = distance(suv, vec2(0.5));
		outc *= 1.0 - vignette * smoothstep(0.42, 0.78, r);
	}
	ALBEDO = outc;
}
