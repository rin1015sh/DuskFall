// 물보라(mist = 1 — 폭포 밑에서 피어오르는 판, ruin_props._fall_mist)와 하늘로 오르는 물(grey = 1). 떨어지는 물은 water_fall.gdshader.
shader_type spatial;
render_mode blend_mix, depth_draw_opaque, cull_disabled, unshaded;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform float speed = 0.9;  // 음수 = 거꾸로 흐른다
uniform vec3 tint : source_color = vec3(1.0);
uniform float grey = 0.0;  // 1 = 결만 남기고 tint 색으로
uniform float time_off = 0.0;
uniform float bright = 1.35;  // 빛 판의 깊이 어둠을 받아도 폭포가 밝게

uniform bool mist = false;

varying vec3 wpos;

float h1(float x) {
	return fract(sin(x * 91.7) * 4375.85);
}

float n2(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h1(i.x + i.y * 57.0), h1(i.x + 1.0 + i.y * 57.0), f.x), mix(h1(i.x + (i.y + 1.0) * 57.0), h1(i.x + 1.0 + (i.y + 1.0) * 57.0), f.x), f.y);
}

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	float t = floor(TIME * 10.0) / 10.0;
	vec2 q = floor(vec2(wpos.x, wpos.y * 0.625) * 32.0) / 32.0;  // 화면 도트
	q.y /= 0.625;
	if (mist) {
		// 물보라: 밑에서 피어오르며 성기어지는 덩이
		float up = 1.0 - UV.y;  // QuadMesh UV는 위가 0
		float a = n2(vec2(q.x * 3.2, q.y * 3.0 - t * 1.1)) * 0.65 + n2(vec2(q.x * 7.0 + 9.0, q.y * 6.0 - t * 1.9)) * 0.35;
		float side = smoothstep(0.0, 0.18, UV.x) * smoothstep(1.0, 0.82, UV.x);
		float k = a * side - up * 0.62;
		if (k < 0.2) {
			discard;
		}
		ALBEDO = vec3(0.80, 0.86, 0.84) * tint;
		ALPHA = k > 0.38 ? 0.62 : 0.3;
	} else {
	t = floor(TIME * 6.0) / 6.0;
	vec4 c = texture(tex, vec2(UV.x * 2.0, UV.y * 3.0 - time_off - t * speed));
	float lu = dot(c.rgb, vec3(0.34, 0.45, 0.21));
	c.rgb = mix(c.rgb, vec3(0.42 + step(0.45, lu) * 0.14 + step(0.65, lu) * 0.2), grey);
	float fo = smoothstep(0.75, 1.0, UV.y);
	ALBEDO = mix(c.rgb, vec3(0.86, 0.9, 0.88), fo * 0.8 * (1.0 - grey)) * bright * tint;
	// 하늘로 오르는 물: 결만 진하고 바탕은 비치며, 두 끝은 흩어진다
	float thin = mix(0.4, 0.95, step(0.45, lu)) * smoothstep(1.0, 0.7, UV.y + 0.2 * fract(floor(UV.x * 12.0) * 0.37)) * smoothstep(0.5, 0.42, abs(UV.x - 0.5) + 0.06 * fract(floor(UV.y * 30.0) * 0.61));
	ALPHA = mix(0.92, thin, grey);
	}
}
