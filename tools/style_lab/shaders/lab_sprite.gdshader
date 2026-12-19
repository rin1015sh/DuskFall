shader_type spatial;
// 캐릭터 판: 카메라를 보는 판(빌보드), 알파 자르기. 빛은 방향을 보지 않고 빛 색·그림자(ATTENUATION)만 받는다 — 도트 인형 자체 명암을 지킨다.
render_mode blend_mix, depth_draw_opaque, cull_disabled, diffuse_lambert, specular_disabled;

uniform sampler2D tex : source_color, filter_nearest;
uniform vec4 region = vec4(0.0, 0.0, 1.0, 1.0);  // uv 영역
uniform vec2 size = vec2(4.0, 4.0);                // 유닛
uniform float light_k = 0.55;
uniform float self_k = 0.35;                       // 자체 밝기(빛 없어도 보이게)
uniform int bands = 0;
uniform vec3 depth_col : source_color = vec3(0.0);  // 지형과 같은 깊이 어둠(낮은 곳일수록 그늘 색으로)
uniform float depth_k = 0.0;
uniform float depth_lo = -1.0;
uniform float depth_hi = 10.0;
uniform float depth_pow = 1.0;

varying float wy;

void vertex() {
	MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0], INV_VIEW_MATRIX[1], INV_VIEW_MATRIX[2], MODEL_MATRIX[3]);
	MODELVIEW_NORMAL_MATRIX = mat3(MODELVIEW_MATRIX);
	wy = MODEL_MATRIX[3].y;
}

void fragment() {
	vec2 uv = region.xy + UV * region.zw;
	vec4 c = texture(tex, uv);
	if (c.a < 0.5) discard;
	float dk = 1.0 - pow(clamp((wy - depth_lo) / (depth_hi - depth_lo), 0.0, 1.0), depth_pow);
	vec3 al = mix(c.rgb, depth_col * (0.6 + 0.4 * c.rgb), dk * depth_k);
	ALBEDO = al;
	EMISSION = al * self_k;
}

void light() {
	float l = ATTENUATION;
	if (bands > 0) l = floor(l * float(bands) + 0.5) / float(bands);
	DIFFUSE_LIGHT += LIGHT_COLOR * l * light_k / PI;
}
