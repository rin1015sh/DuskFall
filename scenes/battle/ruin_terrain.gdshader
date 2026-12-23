// 유적 지형(맵 art.terrain = "ruin", terrain_ruin.gd — 2026-12-19, 유적 실험실 견본 6을 게임으로):
// 도트 재질(assets/ruin_tex — 1유닛 = 32도트)을 세계 좌표 삼면 투영으로, 빛 없음(unshaded) — 해 음영은 여기서 직접(면 법선 · 해 방향, 단계로 끊음),
// 드리운 그림자·빛 웅덩이·깊이 어둠은 도트 화면 빛 판(pixel_light)이 소품·인형과 함께 얹는다.
// edge_blend: 정점 알파 0인 가장자리를 3도트 덩이 잡음으로 잘라 아래 풀과 섞음(재질 경계가 칸 모양으로 안 보이게).
// 어둠(dark_tex)·층 자르기(view_clip)·거울 카메라 버림·벽 앞 캐릭터 비침(cutaway)은 terrain.gdshader와 같다.
shader_type spatial;
render_mode unshaded, cull_disabled;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform float tex_units = 2.0;
uniform int uv_mode = 0;          // 0 = 세계 좌표 삼면 투영, 1 = 그물 UV(담쟁이 판)
uniform bool edge_blend = false;
uniform bool tuft_edge = false;  // 먹선 화풍: 경계를 세로 풀잎 모양으로 자르고 바로 안쪽에 풀 그늘 1~3도트
uniform vec3 sun = vec3(-0.6, 0.72, 0.3);
uniform float sun_k = 0.78;      // 면 방향 음영 세기(평지 = 1). 2026-12-20 입체감: 0.45 + 채움 0.12면 남쪽 면이 윗면의 0.97 — 벽·상자 앞면이 바닥과 같은 밝기라 납작했다 → 앞면 ≈ 0.75
uniform float fill_k = 0.0;      // 카메라 쪽(남) 면 채움 빛(끔 — 앞면이 윗면만큼 밝아졌다)
uniform float wrap = 0.3;
uniform int bands = 3;
uniform float shade_min = 0.5;
uniform float top_gain = 1.08;
uniform bool relief = false;      // 바위 면 둔덕(2026-12-20 최적화 — 그물 대신 화소마다): UV.x = 평면 번호
uniform float gain = 1.0;        // 재질 밝기(잎 판 — 견본의 밝은 녹슨 잎)   // 해 받는 윗면(바닥)을 조금 밝게 — 견본 6의 밝은 판석
uniform float glow = 0.0;       // 제 빛(불 켜진 창) — 어둠을 덜 탄다
uniform float fade = 1.0;        // 걷히는 지붕(map_buildings): 1 = 다 보임, 0 = 없음 — 4×4 점무늬로 사라진다
uniform bool cutaway = false;
uniform vec4 actors[24];
uniform int actor_count = 0;
uniform bool dark_on = false;
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);

// 화면 세로(아래 +) 방향의 세계 벡터: 높이 1 = 위로 cos(PITCH) 0.625, 남쪽 1 = 아래로 sin(PITCH) 0.780625(view3d.PITCH = acos 0.625)
const vec3 SCR_V = vec3(0.0, -0.625, 0.780625);
varying vec3 wpos;
varying vec3 wnrm;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnrm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

float h2(vec2 q) {
	return fract(sin(dot(q, vec2(12.9898, 78.233))) * 43758.5453);
}

// 값 잡음(매끄러움) — 넓은 얼룩용
float vnoise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h2(i), h2(i + vec2(1.0, 0.0)), f.x), mix(h2(i + vec2(0.0, 1.0)), h2(i + vec2(1.0, 1.0)), f.x), f.y);
}

// 넓은 얼룩(2026-12-20): 8칸마다 되풀이되는 재질 무늬가 안 보이게 세계 좌표 큰 얼룩으로 밝기·색을 조금씩 — 도트 4개 덩이로 끊는다
uniform float macro_k = 0.0;  // 2026-12-20 그래픽 재정립 C: 끔 — 넓은 얼룩은 재질의 큰 색 덩이가 맡는다(셰이더 얼룩과 겹쳐 6겹 명암)
vec3 macro_tint(vec3 w) {
	vec2 p = floor(vec2(w.x, dot(w, SCR_V)) * 8.0) / 8.0;  // 화면 도트 4개 덩이
	float a = vnoise(p / 9.0) * 0.65 + vnoise(p / 23.0 + 17.0) * 0.35;
	float b = vnoise(p / 13.0 + 41.0);
	return vec3(1.0) + macro_k * ((a - 0.5) * 2.0 * vec3(1.0) + (b - 0.5) * vec3(0.5, 0.2, -0.6));
}

// 바위 덩이 밭(2026-12-20): 평면 위(따라 s, 높이 y) 0.62 × 0.5 격자마다 덩이 하나 — 가운데·반지름·높이를 해시로, 둔덕 h(1 − r⁴)의 최댓값.
// 돌려주는 값 (내밂, ∂/∂s, ∂/∂y). 두 덩이가 만나는 곳이 골(금), 덩이 없는 곳은 0(얕은 틈). sin 해시는 큰 좌표에서 정밀도가 깨져 fract 해시
float hq(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}
vec3 rock_relief(float pid, float s, float y) {
	const float W = 0.62;
	const float H = 0.5;
	vec2 cc = floor(vec2(s / W, y / H));
	vec2 po = vec2(pid * 7.13, pid * 3.71);
	float best = 0.0;
	vec2 g = vec2(0.0);
	for (int di = -1; di <= 1; di++) {
		for (int dj = -1; dj <= 1; dj++) {
			vec2 cell = cc + vec2(float(di), float(dj));
			vec2 k = cell + po;
			float h0 = hq(k);
			float h1 = hq(k + vec2(17.1, 3.7));
			float h2v = hq(k + vec2(5.3, 29.9));
			float h3 = hq(k + vec2(41.7, 11.3));
			vec2 ctr = (cell + 0.2 + 0.6 * vec2(h0, h1)) * vec2(W, H);
			vec2 inv = vec2(1.0 / (W * (0.5 + 0.45 * h2v)), 1.0 / (H * (0.55 + 0.5 * fract(h2v * 5.3))));
			vec2 d = (vec2(s, y) - ctr) * inv;
			float r2 = dot(d, d);
			if (r2 < 1.0) {
				float hh = 0.05 + 0.11 * h3;
				float v = hh * (1.0 - r2 * r2);
				if (v > best) {
					best = v;
					g = hh * (-2.0 * r2) * 2.0 * d * inv;
				}
			}
		}
	}
	return vec3(best, g);
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	if (fade < 0.999) {
		ivec2 q4 = ivec2(mod(floor(FRAGCOORD.xy), 4.0));
		int m4[16] = {0, 8, 2, 10, 12, 4, 14, 6, 3, 11, 1, 9, 15, 7, 13, 5};
		if ((float(m4[q4.y * 4 + q4.x]) + 0.5) / 16.0 > fade) discard;
	}
	vec3 n = normalize(wnrm);
	if (!FRONT_FACING) {
		n = -n;  // 뒷면이 보이는 면(모서리 깎기로 꺾인 바위 기둥 등) — 보이는 쪽 법선으로 음영(안 그러면 등진 면이라 검은 판)
	}
	if (INV_VIEW_MATRIX[2].y < 0.0 && n.y > 0.6) {
		discard;  // 거울 카메라: 위를 보는 면은 아래서 안 보인다
	}
	vec3 an = abs(n);
	vec2 uv;
	// 도트 격자 투영(2026-12-20 그래픽 재정립 A): 재질을 카메라 보는 방향으로 비춘다 — 가로 = 세계 x, 세로 = 화면 세로(SCR_V · 세계).
	// 바닥(25줄/유닛)·벽(20줄/유닛) 모두 재질 1도트 = 화면 1도트(카메라는 도트 격자에 맞춰 움직인다). 전: 위 = xz, 옆 = xy 투영이라
	// 바닥 32도트가 25줄, 벽 32도트가 20줄로 줄며 줄이 빠지고 겹쳐(같은 1도트가 1~3화소) 무늬가 들쭉날쭉했다.
	float sv = dot(wpos, SCR_V);
	if (uv_mode == 1) uv = UV;
	else if (an.x > an.z * 2.2 && an.y < 0.55) uv = vec2(wpos.z, sv) / tex_units;  // 동서를 보는 면(거의 옆으로 보임)
	else uv = vec2(wpos.x, sv) / tex_units;
	vec4 c = texture(tex, uv);
	if (c.a < 0.5) discard;
	float rim_shade = 1.0;
	if (edge_blend) {
		// 경계 모양(2026-12-20): 화면 도트 3개 네모 덩이(h2)는 계단처럼 각져 보였다 → 1도트 격자 위 값 잡음 두 겹(5·2도트) + 아주 조금 1도트 거칠기
		vec2 q = floor(vec2(wpos.x, dot(wpos, SCR_V)) * 32.0);
		float nse = vnoise(q / 5.0) * 0.62 + vnoise(q / 2.0 + 31.0) * 0.26 + h2(q) * 0.12;
		vec2 big = wpos.xz * 1.3;
		float lo = sin(big.x * 2.1 + sin(big.y * 1.7) * 1.5) * 0.5 + 0.5;
		float cut = mix(nse, lo, 0.5) * 0.9 + 0.05;
		if (tuft_edge) {
			// 도트 기둥마다 잎 높이가 다르다: 세로로 긴 잡음(가로 1도트 · 세로 6도트)
			cut = mix(cut, h2(vec2(q.x, floor(q.y / 6.0 + h2(vec2(q.x, 3.0))))) * 0.8 + 0.1, 0.42);
			rim_shade = COLOR.a < cut + 0.13 ? 0.62 : (COLOR.a < cut + 0.22 ? 0.82 : 1.0);
		}
		if (COLOR.a < cut) discard;
	}
	float relief_ao = 1.0;
	if (relief && uv_mode == 0 && an.y < 0.55) {
		vec3 tg = an.x > an.z * 2.2 ? vec3(0.0, 0.0, 1.0) : vec3(1.0, 0.0, 0.0);
		vec3 r = rock_relief(UV.x, dot(wpos, tg), wpos.y);
		n = normalize(n - tg * r.y - vec3(0.0, 1.0, 0.0) * r.z);
		relief_ao = 0.7 + 0.3 * clamp(r.x / 0.14, 0.0, 1.0);  // 골·틈 어둡게
	}
	vec3 l = normalize(sun);
	float ndl = (dot(n, l) + wrap) / (1.0 + wrap);
	float flat_l = (l.y + wrap) / (1.0 + wrap);
	float s = 1.0 + sun_k * (ndl - flat_l) + fill_k * max(0.0, n.z) * (1.0 - an.y);
	if (bands > 0) {
		s = floor(s * float(bands) * 2.0 + 0.5) / (float(bands) * 2.0);
	}
	s = max(s, shade_min) * mix(1.0, top_gain, smoothstep(0.7, 0.95, n.y));
	vec3 col = c.rgb * COLOR.rgb * s * gain * relief_ao * rim_shade;
	if (uv_mode == 0) {
		col *= macro_tint(wpos);
	}
	if (dark_on) {
		vec2 q = wpos.xz + (an.y < 0.6 ? n.xz * 0.5 : vec2(0.0));
		if (an.y >= 0.6) {
			// 그늘 구역의 네모 가장자리를 흩뜨린다(pixel_light ragged와 같은 자리값)
			q += (vec2(vnoise(q * 0.8 + 3.7), vnoise(q * 0.8 + 51.3)) - 0.5) * 0.9 + (vec2(vnoise(q * 2.9 + 9.1), vnoise(q * 2.9 + 77.7)) - 0.5) * 0.35;
		}
		col *= mix(texture(dark_tex, q / dark_size).r, 1.0, glow);
	}
	ALBEDO = col;
	if (cutaway && an.y < 0.6) {
		for (int i = 0; i < actor_count; i++) {
			vec4 a = actors[i];
			if (wpos.z > a.z + 0.35) {
				vec3 av = (VIEW_MATRIX * vec4(a.xyz, 1.0)).xyz;
				vec2 d = VERTEX.xy - av.xy;
				if (abs(d.x) < 0.42 * a.w && d.y > -0.3 && d.y < 1.6 * a.w) {
					if (mod(floor(FRAGCOORD.x) + floor(FRAGCOORD.y), 2.0) < 1.0) {
						discard;
					}
				}
			}
		}
	}
}
