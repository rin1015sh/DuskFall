shader_type spatial;
// 남쪽 창으로 든 해가 방바닥에 놓는 빛 조각(2027-01-02 — window_light.gd). 공중 빛줄기는 쓰지 않는다: 바닥에 닿은 빛만.
// UV = 창 안 자리(0~1), 창살은 그늘로 남는다. 도트 자리로 끊어 계단 가장자리가 그림과 같다
render_mode unshaded, blend_add, depth_draw_never, cull_disabled, shadows_disabled;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/battle/lamp_field.gdshaderinc"
uniform vec3 tint : source_color = vec3(0.91, 0.66, 0.29);
uniform float power = 0.5;

void fragment() {
	vec3 w = (INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz;
	if (view_clipped(w, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	vec2 a = abs(UV - 0.5);
	float bar = step(0.045, a.x) * step(0.05, a.y);
	float far = mix(1.0, 0.6, step(0.55, UV.y));  // 창 위쪽에서 든 빛은 멀리 가 한 단 옅다
	ALBEDO = tint * COLOR.rgb * bar * far * power * lamp_conf.y;
}
