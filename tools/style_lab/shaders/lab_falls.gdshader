shader_type spatial;
// 폭포: 세로 결이 흘러내림, 아래로 갈수록 흰 거품.
render_mode blend_mix, depth_draw_opaque, cull_disabled, unshaded;
uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform float time_off = 0.0;
uniform float bright = 1.0;
void fragment() {
	vec4 c = texture(tex, vec2(UV.x * 2.0, UV.y * 3.0 - time_off));
	float fo = smoothstep(0.75, 1.0, UV.y);
	vec3 col = mix(c.rgb, vec3(0.86, 0.9, 0.88), fo * 0.8);
	ALBEDO = col * bright;
	ALPHA = 0.92;
}
