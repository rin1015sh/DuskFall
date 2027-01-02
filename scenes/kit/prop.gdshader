shader_type spatial;
// 서 있는 그림 판 기본 재질 — 작은 장식 묶어 그리기(Kit3D.batch)가 이 코드에 조각 표를 붙여 쓴다.
// 깊이: 불투명 부분은 미리 깊이를 써서(외곽선·가림이 원래 판과 같다), 반투명 그림자 부분은 섞어 그린다.
// 판 색(빛 단계 어둠) = 정점 색(Sprite3D modulate).
// 약한 바람(2026-12-22 다시 — 옛 방식은 잎마다 밀려 자글거렸다): 포기 하나가 발을 축으로 통째로 한두 도트 기운다. 돌풍이 지날 때만, 초당 8박자.
// 세기 sway = 꼭대기가 밀리는 도트 수(0 = 안 움직임 — 돌·가구·통). 묶음은 인스턴스 값(INSTANCE_CUSTOM.z), 낱개는 재질 값.
render_mode unshaded, cull_disabled, depth_prepass_alpha, blend_mix;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/kit/flat_push.gdshaderinc"
#include "res://scenes/kit/kit_tone.gdshaderinc"
#include "res://scenes/battle/lamp_field.gdshaderinc"
#include "res://scenes/battle/step_field.gdshaderinc"

uniform sampler2D texture_albedo : source_color, filter_nearest;
uniform vec2 sheet_px = vec2(1.0);
// 배경 판(맵 둘레 너머 나무·바위 — 2026-12-20 그래픽 재정립 D): 명암 폭을 줄여 엷은 안개 색 쪽으로(디테일 위계 맨 아래 — 노는 칸보다 눈에 안 띄게).
// 0 = 그대로(맵 안 소품). Kit3D.flatten이 둘레 판에만 다른 재질로 넣는다.
uniform float flat_k = 0.0;
uniform vec3 haze = vec3(0.2, 0.24, 0.25);
uniform float sway = 0.0;
uniform bool shade_cut = false;  // 그림에 구워진 발밑 그림자 빼기 — 드리운 그림자가 따로 있는 판(겹치면 둘레에 옅은 회색 고리가 남았다, 2027-01-02)

varying flat vec3 lit;  // 발밑이 받는 불빛(지형과 같은 값 — 나무·풀이 땅과 함께 밝아진다)

float wind_dots(vec2 w, float amp) {
	float t = floor(TIME * 8.0) / 8.0;
	float gust = smoothstep(0.1, 0.9, sin(t * 0.55 - w.x * 0.16 - w.y * 0.07) * 0.5 + 0.5);  // 북서에서 지나가는 넓은 돌풍
	float beat = 0.55 + 0.45 * sin(t * 2.6 + w.x * 1.7 + w.y * 2.3);
	return floor(amp * gust * beat + 0.5);
}

void vertex() {
	float sw = sway;
	// BATCH_EXPAND
	if (sw > 0.0 && VERTEX.y > 0.0) {
		VERTEX.x += wind_dots(MODEL_MATRIX[3].xz, sw) / 32.0;
		float lean = step_lean(MODEL_MATRIX[3].xz);  // 밟고 지나가면 바깥쪽으로 눕고, 떠나면 천천히 일어난다
		VERTEX.x += floor(lean * (3.0 + sw * 2.0) + 0.5) / 32.0;
		VERTEX.y *= 1.0 - 0.28 * floor(abs(lean) * 4.0 + 0.5) / 4.0;
	}
	lit = mix(vec3(1.0), lamp_lit(MODEL_MATRIX[3].xz).rgb, 0.75);
	POSITION = flat_pushed(VERTEX, NORMAL, MODEL_MATRIX, MODELVIEW_MATRIX, PROJECTION_MATRIX);
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	vec4 c = texture(texture_albedo, dot_uv(UV, FRAGCOORD.xy));
	if (shade_cut && c.a < 0.5) {
		discard;
	}
	vec3 a = kit_tone_of(c.rgb);
	ALBEDO = mix(a, haze + (a - haze) * 0.45, flat_k) * COLOR.rgb * lit;
	ALPHA = c.a * COLOR.a;
}
