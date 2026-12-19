shader_type spatial;
// 더하기 빛 판: 불꽃·빛줄기·먼지. 그림 도트 재질이 있으면 알파로, 없으면 가운데 밝은 둥근 빛.
render_mode blend_add, depth_draw_never, cull_disabled, unshaded, shadows_disabled, fog_disabled;

uniform sampler2D tex : source_color, filter_nearest;
uniform bool use_tex = false;
uniform vec3 color : source_color = vec3(1.0, 0.8, 0.5);
uniform float strength = 1.0;
uniform int shape = 0;  // 0 둥근 빛, 1 빛줄기(위에서 아래로 옅어짐), 2 판 그대로
uniform bool billboard = false;
uniform float snap = 0.0;  // 도트 계단(0 = 매끄럽게)

void vertex() {
	if (billboard) {
		MODELVIEW_MATRIX = VIEW_MATRIX * mat4(INV_VIEW_MATRIX[0] * length(MODEL_MATRIX[0].xyz), INV_VIEW_MATRIX[1] * length(MODEL_MATRIX[1].xyz), INV_VIEW_MATRIX[2], MODEL_MATRIX[3]);
	}
}

void fragment() {
	float a;
	if (use_tex) {
		vec4 c = texture(tex, UV);
		ALBEDO = c.rgb * strength;
		ALPHA = c.a;
	} else {
		if (shape == 0) {
			float d = length(UV - 0.5) * 2.0;
			a = pow(max(0.0, 1.0 - d), 2.0);
		} else if (shape == 1) {
			float x = abs(UV.x - 0.5) * 2.0;
			a = (1.0 - smoothstep(0.2, 1.0, x)) * (1.0 - UV.y) * smoothstep(0.0, 0.15, UV.y);
		} else {
			a = 1.0;
		}
		if (snap > 0.0) a = floor(a * snap + 0.5) / snap;
		ALBEDO = color * a * strength;
	}
}
