shader_type spatial;
// 유적 실험실 표면: 도트 재질(1유닛 = 32도트, 세계 좌표 삼면 투영) + 빛.
// - 깊이 어둠: 낮은 곳일수록 그늘 색으로 가라앉힘(참고 그림 3·4의 깊은 협곡 바닥) — depth_lo 아래는 거의 그늘 색, depth_hi 위는 그대로.
// - 빛: 감싼 램버트(wrap) — 해 반대쪽도 아주 까맣지 않게. bands > 0이면 단계로 끊는다.
// - edge_blend: 정점 알파 0인 가장자리를 3도트 덩이 잡음으로 잘라 아래 풀과 섞음(재질 경계가 칸 모양으로 안 보이게).
render_mode blend_mix, depth_draw_opaque, cull_disabled, diffuse_lambert, specular_disabled;

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform int uv_mode = 0;          // 0 = 세계 좌표 삼면 투영, 1 = 그물 UV
uniform float tex_units = 2.0;
uniform vec3 tint : source_color = vec3(1.0);
uniform float alpha_cut = 0.0;
uniform bool edge_blend = false;
uniform int bands = 0;
uniform float wrap = 0.25;
uniform vec3 depth_col : source_color = vec3(0.08, 0.1, 0.12);
uniform float depth_lo = -1.0;
uniform float depth_hi = 10.0;
uniform float depth_k = 0.0;
uniform float depth_pow = 1.0;
uniform float emit = 0.0;         // 자체 밝기(어두운 장면에서 형태 남김)

varying vec3 wpos;
varying vec3 wnrm;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnrm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
}

float h2(vec2 q) {
	return fract(sin(dot(q, vec2(12.9898, 78.233))) * 43758.5453);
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
	vec4 c = texture(tex, uv);
	if (alpha_cut > 0.0 && c.a < alpha_cut) discard;
	if (edge_blend) {
		vec2 q = floor(wpos.xz * 32.0 / 3.0);
		float nse = h2(q);
		vec2 big = wpos.xz * 1.3;
		float lo = sin(big.x * 2.1 + sin(big.y * 1.7) * 1.5) * 0.5 + 0.5;
		if (COLOR.a < mix(nse, lo, 0.5) * 0.9 + 0.05) discard;
	}
	vec3 al = c.rgb * tint * COLOR.rgb;
	float dk = 1.0 - pow(clamp((wpos.y - depth_lo) / (depth_hi - depth_lo), 0.0, 1.0), depth_pow);
	al = mix(al, depth_col * (0.6 + 0.4 * al), dk * depth_k);
	ALBEDO = al;
	EMISSION = al * emit;
}

void light() {
	float ndl = dot(NORMAL, LIGHT);
	float l = clamp((ndl + wrap) / (1.0 + wrap), 0.0, 1.0) * ATTENUATION;
	if (bands > 0) {
		if (LIGHT_IS_DIRECTIONAL) {
			l = floor(l * float(bands) + 0.5) / float(bands);
		} else {
			l = floor(l * 6.0 + 0.5) / 6.0;
		}
	}
	DIFFUSE_LIGHT += LIGHT_COLOR * l / PI;
}
