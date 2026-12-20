shader_type spatial;
// 서 있는 그림 판 기본 재질 — 작은 장식 묶어 그리기(Kit3D.batch)가 이 코드에 조각 표를 붙여 쓴다.
// 깊이: 불투명 부분은 미리 깊이를 써서(외곽선·가림이 원래 판과 같다), 반투명 그림자 부분은 섞어 그린다.
// 판 색(빛 단계 어둠) = 정점 색(Sprite3D modulate).
// (바람 흔들림은 2026-12-01 걷어 냈다 — 다시 만들 때까지 판은 움직이지 않는다)
render_mode unshaded, cull_disabled, depth_prepass_alpha, blend_mix;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/kit/flat_push.gdshaderinc"
#include "res://scenes/kit/kit_tone.gdshaderinc"

uniform sampler2D texture_albedo : source_color, filter_nearest;
uniform vec2 sheet_px = vec2(1.0);
// 배경 판(맵 둘레 너머 나무·바위 — 2026-12-20 그래픽 재정립 D): 명암 폭을 줄여 엷은 안개 색 쪽으로(디테일 위계 맨 아래 — 노는 칸보다 눈에 안 띄게).
// 0 = 그대로(맵 안 소품). Kit3D.flatten이 둘레 판에만 다른 재질로 넣는다.
uniform float flat_k = 0.0;
uniform vec3 haze = vec3(0.2, 0.24, 0.25);

void vertex() {
	// BATCH_EXPAND
	POSITION = flat_pushed(VERTEX, NORMAL, MODEL_MATRIX, MODELVIEW_MATRIX, PROJECTION_MATRIX);
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz)) {
		discard;
	}
	vec4 c = texture(texture_albedo, dot_uv(UV, FRAGCOORD.xy));
	vec3 a = kit_tone_of(c.rgb);
	ALBEDO = mix(a, haze + (a - haze) * 0.45, flat_k) * COLOR.rgb;
	ALPHA = c.a * COLOR.a;
}
