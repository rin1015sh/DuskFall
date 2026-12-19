shader_type spatial;
// 스타일 실험실 표면: 도트 재질(1유닛 = 32도트) + 빛. bands > 0이면 빛을 단계로 끊는다(셀), dither_k > 0이면 단계 경계를 Bayer로 섞는다(손그림 도트).
render_mode blend_mix, depth_draw_opaque, cull_disabled, diffuse_lambert, specular_disabled;

uniform sampler2D tex : source_color, filter_nearest, repeat_enable;
uniform int uv_mode = 0;          // 0 = 세계 좌표 삼면 투영, 1 = 그물 UV
uniform float tex_units = 2.0;    // 재질 한 장이 덮는 유닛
uniform int bands = 0;
uniform float dither_k = 0.0;
uniform float band_soft = 0.0;
uniform vec3 tint : source_color = vec3(1.0);
uniform float texel_snap = 32.0;  // 빛 계산 자리를 도트 격자에 맞춤(0 = 끔)
uniform float rim_k = 0.0;        // 빛 쪽 가장자리 밝힘
uniform float alpha_cut = 0.0;
uniform bool edge_blend = false;  // 정점 알파(가장자리 0)를 도트 덩이 잡음으로 자름 — 재질 경계가 칸 모양으로 안 보이게

varying vec3 wpos;
varying vec3 wnrm;

const float BAYER[16] = float[16](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	wnrm = normalize((MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz);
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
		vec2 f = fract(wpos.xz * 32.0 / 3.0);
		float h00 = fract(sin(dot(q, vec2(12.9898, 78.233))) * 43758.5453);
		float h10 = fract(sin(dot(q + vec2(1, 0), vec2(12.9898, 78.233))) * 43758.5453);
		float h01 = fract(sin(dot(q + vec2(0, 1), vec2(12.9898, 78.233))) * 43758.5453);
		float h11 = fract(sin(dot(q + vec2(1, 1), vec2(12.9898, 78.233))) * 43758.5453);
		float nse = h00;  // 3도트 덩이마다 한 값(덩이 모양 테두리)
		vec2 big = wpos.xz * 1.3;
		float lo = sin(big.x * 2.1 + sin(big.y * 1.7) * 1.5) * 0.5 + 0.5;
		if (COLOR.a < mix(nse, lo, 0.5) * 0.9 + 0.05) discard;
	}
	ALBEDO = c.rgb * tint * COLOR.rgb;
}

float bayer(vec2 fc) {
	int i = int(mod(fc.x, 4.0)) + int(mod(fc.y, 4.0)) * 4;
	return BAYER[i] / 16.0 - 0.5;
}

void light() {
	float ndl = max(dot(NORMAL, LIGHT), 0.0);
	float l = ndl * ATTENUATION;
	if (bands > 0 && LIGHT_IS_DIRECTIONAL) {
		float d = dither_k > 0.0 ? bayer(FRAGCOORD.xy) * dither_k : 0.0;
		float x = l * float(bands) + d;
		float q = floor(x + 0.5);
		if (band_soft > 0.0) q = mix(q, x, band_soft);
		l = clamp(q / float(bands), 0.0, 1.25);
	} else if (bands > 0) {
		// 불빛: 매끄럽게 줄되 빛 쪽 면만(뒷면 없음) — 동그란 판이 되지 않게 단계 없이
		float d = dither_k > 0.0 ? bayer(FRAGCOORD.xy) * dither_k * 0.25 : 0.0;
		l = clamp(l + d * 0.2, 0.0, 1.0);
		l = floor(l * 8.0 + 0.5) / 8.0;
	}
	DIFFUSE_LIGHT += LIGHT_COLOR * l / PI;
}
