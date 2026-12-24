// 유적 폭포 판(ruin_props._fall_sheet — 2026-12-19): 세로 결이 도트 박자(6장/초)로 흘러내리고 아래로 갈수록 흰 거품. 빛 없음.
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_disabled, unshaded;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform float speed = 0.9;  // 음수 = 거꾸로 흐른다
uniform vec3 tint : source_color = vec3(1.0);
uniform float grey = 0.0;  // 1 = 결만 남기고 tint 색으로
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
	vec4 c = texture(tex, vec2(UV.x * 2.0, UV.y * 3.0 - time_off - t * speed));
	float lu = dot(c.rgb, vec3(0.34, 0.45, 0.21));
	c.rgb = mix(c.rgb, vec3(0.42 + step(0.45, lu) * 0.14 + step(0.65, lu) * 0.2), grey);
	float fo = smoothstep(0.75, 1.0, UV.y);
	ALBEDO = mix(c.rgb, vec3(0.86, 0.9, 0.88), fo * 0.8 * (1.0 - grey)) * bright * tint;
	// 하늘로 오르는 물: 결만 진하고 바탕은 비치며, 두 끝은 흩어진다
	float thin = mix(0.4, 0.95, step(0.45, lu)) * smoothstep(1.0, 0.7, UV.y + 0.2 * fract(floor(UV.x * 12.0) * 0.37)) * smoothstep(0.5, 0.42, abs(UV.x - 0.5) + 0.06 * fract(floor(UV.y * 30.0) * 0.61));
	ALPHA = mix(0.92, thin, grey);
}
