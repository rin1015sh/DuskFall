shader_type spatial;
// 깊이로 물체 테두리(도트 화면 안, 카메라 앞 전체 화면 판 두 장 — 화면 그림을 다시 읽지 않아 물·투명도 지켜진다):
// pass_kind 0(곱하기): 윤곽 — 이웃이 이 점보다 멀면 이 점은 앞 물체 가장자리 → 자기 색 × 그늘 보라(검정 선이 아닌 '자기 색 테두리'),
//                       오목 골 — 이웃 평균보다 멀면(틈·벽 밑) 살짝 어둡게.
// pass_kind 1(더하기): 볼록 모서리 — 이웃 평균보다 가까우면(절벽 턱·상자 모서리·계단 코) 호박빛 1도트.
// mode 1(손그림): 윤곽을 진하게, 골 그늘을 2도트로 넓히고 Bayer로 섞음.
render_mode unshaded, depth_test_disabled, depth_draw_never, cull_disabled, shadows_disabled, blend_mul, fog_disabled;

uniform sampler2D dep : hint_depth_texture, filter_nearest;
uniform int pass_kind = 0;
uniform int mode = 0;
uniform float edge_thr = 0.3;
uniform float edge_k = 0.45;
uniform float ridge_thr = 0.06;
uniform float ridge_k = 0.3;
uniform float crease_k = 0.22;
uniform vec3 shade_tint : source_color = vec3(0.5, 0.46, 0.66);
uniform vec3 light_tint : source_color = vec3(0.98, 0.8, 0.5);

const float BAYER[16] = float[16](0.0, 8.0, 2.0, 10.0, 12.0, 4.0, 14.0, 6.0, 3.0, 11.0, 1.0, 9.0, 15.0, 7.0, 13.0, 5.0);

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
}

float lin(vec2 uv, mat4 ip) {
	float d = texture(dep, uv).r;
	vec3 ndc = vec3(uv, d) * 2.0 - 1.0;
	vec4 v = ip * vec4(ndc, 1.0);
	return -v.z / v.w;
}

void fragment() {
	vec2 px = 1.0 / VIEWPORT_SIZE;
	vec2 uv = SCREEN_UV;
	mat4 ip = INV_PROJECTION_MATRIX;
	float z = lin(uv, ip);
	float zl = lin(uv - vec2(px.x, 0.0), ip);
	float zr = lin(uv + vec2(px.x, 0.0), ip);
	float zu = lin(uv - vec2(0.0, px.y), ip);
	float zd = lin(uv + vec2(0.0, px.y), ip);
	float far_n = max(max(zl - z, zr - z), max(zu - z, zd - z));
	float near_n = max(max(z - zl, z - zr), max(z - zu, z - zd));
	float d2 = (zl + zr - 2.0 * z) + (zu + zd - 2.0 * z);
	if (mode == 1) {
		// 두 칸 떨어진 이웃까지(넓은 골 그늘)
		float z2 = lin(uv + vec2(0.0, 2.0 * px.y), ip) + lin(uv - vec2(0.0, 2.0 * px.y), ip) + lin(uv + vec2(2.0 * px.x, 0.0), ip) + lin(uv - vec2(2.0 * px.x, 0.0), ip) - 4.0 * z;
		d2 = min(d2, z2 * 0.5);
	}
	float by = BAYER[int(mod(FRAGCOORD.x, 4.0)) + int(mod(FRAGCOORD.y, 4.0)) * 4] / 16.0;
	if (pass_kind == 0) {
		vec3 f = vec3(1.0);
		if (far_n > edge_thr && z < 900.0) {
			f = mix(vec3(1.0), shade_tint, edge_k);
		} else if (near_n <= edge_thr && d2 < -ridge_thr) {
			float k = crease_k;
			if (mode == 1) k *= step(by, clamp(-d2 / (ridge_thr * 6.0), 0.0, 1.0) + 0.25);
			f = mix(vec3(1.0), shade_tint, k);
		}
		ALBEDO = f;
	} else {
		vec3 a = vec3(0.0);
		if (far_n <= edge_thr && near_n <= edge_thr && d2 > ridge_thr) {
			a = light_tint * ridge_k;
		}
		ALBEDO = a;
	}
}
