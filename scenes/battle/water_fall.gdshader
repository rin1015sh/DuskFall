// 떨어지는 물(ruin_props._fall_sheet, 2026-12-27): 굵기·빠르기가 다른 물줄기가 흘러내린다. 줄기는 밝은 마루와 짙은 골로 나뉘고,
// 떨어질수록 희어지며 아래 끝과 옆선은 들쭉날쭉하다. 불투명 — 비치게 그리면 뒤쪽 벽 외곽선이 물 위로 지나간다.
shader_type spatial;
render_mode cull_disabled, unshaded;
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform float speed = 0.9;
uniform vec3 tint : source_color = vec3(1.0);
uniform float time_off = 0.0;
uniform float bright = 1.35;  // 빛 판의 깊이 어둠을 받아도 폭포가 밝게
uniform vec3 deep_col : source_color = vec3(0.16, 0.30, 0.33);
uniform vec3 body_col : source_color = vec3(0.34, 0.52, 0.53);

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
	float fall = UV.y;
	float tt = t * speed * 2.6 + time_off;
	float edge = n2(vec2(q.x * 9.0, 3.0 + floor(t * 5.0) * 0.7));
	float sd = min(UV.x, 1.0 - UV.x) - 0.05 * n2(vec2(q.y * 5.0 + tt * 5.0, UV.x > 0.5 ? 8.0 : 2.0));
	if (fall > 1.0 - 0.09 * edge || sd < 0.0) {
		discard;
	}
	float strand = n2(vec2(q.x * 5.5, 1.0));  // 물줄기 자리(굵은 결)
	float run = n2(vec2(q.x * 13.0, q.y * 1.3 + tt * (1.5 + strand * 1.3)));  // 흘러내리는 결
	float fine = n2(vec2(q.x * 27.0, q.y * 2.6 + tt * 3.1));
	float v = strand * 0.42 + run * 0.42 + fine * 0.16 + fall * 0.17;
	vec3 c = v < 0.36 ? deep_col : (v < 0.52 ? mix(deep_col, body_col, 0.6) : (v < 0.66 ? body_col : (v < 0.78 ? mix(body_col, vec3(0.86, 0.9, 0.88), 0.45) : vec3(0.86, 0.9, 0.88))));
	if (fall < 0.07) c = mix(body_col, vec3(0.86, 0.9, 0.88), 0.35);  // 넘어오는 마루
	ALBEDO = c * bright * 0.74 * tint;
}
