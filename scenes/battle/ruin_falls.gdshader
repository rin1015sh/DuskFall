// 유적 폭포 판(ruin_props._fall_sheet — 2026-12-19): 세로 결이 도트 박자(6장/초)로 흘러내리고 아래로 갈수록 흰 거품. 빛 없음.
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_disabled, unshaded;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform float time_off = 0.0;
uniform float bright = 1.35;  // 빛 판의 깊이 어둠을 받아도 폭포가 밝게

varying vec3 wpos;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	float t = floor(TIME * 6.0) / 6.0;
	vec4 c = texture(tex, vec2(UV.x * 2.0, UV.y * 3.0 - time_off - t * 0.9));
	float fo = smoothstep(0.75, 1.0, UV.y);
	ALBEDO = mix(c.rgb, vec3(0.86, 0.9, 0.88), fo * 0.8) * bright;
	ALPHA = 0.92;
}
