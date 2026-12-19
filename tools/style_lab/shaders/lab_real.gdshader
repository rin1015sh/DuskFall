shader_type spatial;
// 반실사 표면: 고해상도 색 + 법선 맵(높이에서 뽑음) + 실제 빛(버를리 확산·GGX 반사). 세계 좌표 삼면 투영 또는 그물 UV.
// 접선은 면 방향(주축)으로 정한다 — 평평한 면 법선이라 한 면 안에서 일정.
render_mode blend_mix, depth_draw_opaque, cull_disabled, diffuse_burley, specular_schlick_ggx;

uniform sampler2D tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D ntex : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform bool has_n = false;
uniform float lod_bias = 0.0;     // 도트 화면에서 재질 잔무늬를 한 단계 뭉개 잡티 도트를 줄인다
uniform int uv_mode = 0;
uniform float tex_units = 4.0;
uniform vec3 tint : source_color = vec3(1.0);
uniform float alpha_cut = 0.0;
uniform float n_depth = 1.0;
uniform float rough = 0.85;
uniform float spec = 0.25;
uniform bool edge_blend = false;
uniform float ao_k = 0.75;

varying vec3 wpos;
varying vec3 wnrm;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnrm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
	vec3 n = abs(NORMAL);
	if (n.y > 0.55) {
		TANGENT = vec3(1.0, 0.0, 0.0);
		BINORMAL = vec3(0.0, 0.0, -1.0);
	} else if (n.x > n.z) {
		TANGENT = vec3(0.0, 0.0, sign(NORMAL.x));
		BINORMAL = vec3(0.0, 1.0, 0.0);
	} else {
		TANGENT = vec3(-sign(NORMAL.z), 0.0, 0.0);
		BINORMAL = vec3(0.0, 1.0, 0.0);
	}
}

void fragment() {
	vec2 uv;
	if (uv_mode == 1) {
		uv = UV;
	} else {
		vec3 n = abs(wnrm);
		if (n.y > 0.55) uv = wpos.xz / tex_units;
		else if (n.x > n.z) uv = vec2(wpos.z, -wpos.y) / tex_units;
		else uv = vec2(wpos.x, -wpos.y) / tex_units;
	}
	vec4 c = texture(tex, uv, lod_bias);
	if (alpha_cut > 0.0 && c.a < alpha_cut) discard;
	if (edge_blend) {
		float big = sin(wpos.x * 2.7 + sin(wpos.z * 2.1) * 1.6) * 0.5 + 0.5;
		float fine = fract(sin(dot(floor(wpos.xz * 24.0), vec2(12.9898, 78.233))) * 43758.5453);
		if (COLOR.a < mix(big, fine, 0.35) * 0.9 + 0.05) discard;
	}
	ALBEDO = c.rgb * tint * mix(vec3(1.0), COLOR.rgb, ao_k);
	if (has_n) {
		NORMAL_MAP = texture(ntex, uv, lod_bias).rgb;
		NORMAL_MAP_DEPTH = n_depth;
	}
	ROUGHNESS = rough;
	SPECULAR = spec;
	AO = COLOR.r;
	AO_LIGHT_AFFECT = 0.25;
}
