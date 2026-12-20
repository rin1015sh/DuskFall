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

void vertex() {
	// BATCH_EXPAND
	POSITION = flat_pushed(VERTEX, NORMAL, MODEL_MATRIX, MODELVIEW_MATRIX, PROJECTION_MATRIX);
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz)) {
		discard;
	}
	vec4 c = texture(texture_albedo, UV);
	ALBEDO = kit_tone_of(c.rgb) * COLOR.rgb;
	ALPHA = c.a * COLOR.a;
}
