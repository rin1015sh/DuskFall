// 살아 있는 배경(map_movers.gd): 꼭짓점 색 그대로(빛은 화면 빛 판이 씌운다). glow = 더하는 빛(빛기둥·등불) — 천천히 숨 쉬고 결이 흐른다.
shader_type spatial;
render_mode unshaded, cull_disabled, depth_draw_opaque;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/battle/lamp_field.gdshaderinc"

uniform float grain = 0.07;
// 닳아 사라지는 물건(소품 alpha): 색이 바랜다. 점묘로 뚫으면 물방울무늬·외톨이 도트로 보였다(2027-01-02, 참고 글 06)
uniform float fade = 1.0;
// 칸 어둠 그림(map_light — 지형과 같은 값): 세운 그림은 판 색으로 받는데 입체 물건만 빠져, 동굴·밤에 저 혼자 밝았다(2027-01-02)
uniform bool dark_on = false;
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);
const vec3 WORN = vec3(0.47, 0.48, 0.47);
varying vec3 wpos;
varying vec3 lpos;

float h(vec2 p) {
	return fract(sin(dot(p, vec2(127.1, 311.7))) * 43758.5453);
}

float vn(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(h(i), h(i + vec2(1.0, 0.0)), f.x), mix(h(i + vec2(0.0, 1.0)), h(i + vec2(1.0, 1.0)), f.x), f.y);
}

void vertex() {
	lpos = VERTEX;
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	// SNAP_V
}

void fragment() {
	// SNAP_F
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	// 붓 얼룩(6도트) + 결(2도트) — 두 단으로 끊는다(먹선 화풍: 매끈한 플라스틱 면이 되지 않게)
	vec2 q = floor(vec2(lpos.x + lpos.z * 0.37, lpos.y + lpos.z * 0.71) * 16.0);
	float blot = vn(q / 5.0) * 0.7 + vn(q / 2.0 + 19.0) * 0.3;
	float k = blot > 0.66 ? 1.13 : (blot < 0.34 ? 0.84 : 1.0);
	k *= 1.0 + (h(q) - 0.5) * grain * 2.0;
	vec3 c = COLOR.rgb * k;
	ALBEDO = mix(mix(vec3(dot(c, vec3(0.3, 0.59, 0.11))), WORN, 0.6), c, smoothstep(0.1, 1.0, fade));
	vec2 cell = wpos.xz / dark_size;
	if (dark_on && all(greaterThan(cell, vec2(0.0))) && all(lessThan(cell, vec2(1.0)))) {
		ALBEDO *= texture(dark_tex, cell).r;
	}
	ALBEDO *= mix(vec3(1.0), lamp_lit(wpos.xz).rgb, 0.7);  // 면 방향은 빛 판이 본다
}
