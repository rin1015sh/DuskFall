shader_type spatial;
// 가려진 파티원 실루엣(2026-12-06 사용자 '플레이어·아군이 벽 뒤에 가려지면 곤란'): 캐릭터 판과 같은 그림을
// 깊이 시험을 뒤집어(depth_test_inverted — 앞에 무언가 있을 때만) 한 색으로 칠한다. 벽·나무·절벽에 가린 부분만 보이고
// 보이는 부분은 캐릭터 판 깊이와 같아 그려지지 않는다. 지형을 투명하게 만드는 것보다 싸다(판 하나, 지형은 그대로).
render_mode unshaded, cull_disabled, depth_draw_never, depth_test_inverted, blend_mix, shadows_disabled, fog_disabled;

#include "res://scenes/battle/actor_mask.gdshaderinc"

uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D texture_albedo : source_color, filter_nearest;
uniform vec4 tint : source_color = vec4(0.55, 0.85, 0.9, 0.55);

uniform float foot_v = 1.0;  // 발이 땅에 닿는 높이(UV) — 그 아래는 비추지 않는다

void fragment() {
	float a = texture(texture_albedo, UV).a;
	if (a < 0.5 || UV.y > foot_v) {
		discard;
	}
	// 가린 것이 다른 캐릭터면 비추지 않는다 — 앞사람 몸 위에 뒷사람이 유령처럼 겹쳐 보인다(2026-12-24: 칸으로 어림하던 것을 도트마다)
	vec4 v = INV_PROJECTION_MATRIX * vec4(vec3(SCREEN_UV, texture(depth_tex, SCREEN_UV).r) * 2.0 - 1.0, 1.0);
	v /= v.w;
	if (on_actor((INV_VIEW_MATRIX * v).xyz)) {
		discard;
	}
	// 가장자리 1도트를 진하게 — 덩어리가 아니라 윤곽이 읽히게
	vec2 px = fwidth(UV);
	float edge = 0.0;
	edge += step(texture(texture_albedo, UV + vec2(px.x, 0.0)).a, 0.5);
	edge += step(texture(texture_albedo, UV - vec2(px.x, 0.0)).a, 0.5);
	edge += step(texture(texture_albedo, UV + vec2(0.0, px.y)).a, 0.5);
	edge += step(texture(texture_albedo, UV - vec2(0.0, px.y)).a, 0.5);
	ALBEDO = edge > 0.0 ? tint.rgb * 1.25 : tint.rgb * 0.75;
	ALPHA = edge > 0.0 ? min(1.0, tint.a + 0.3) : tint.a;
}
