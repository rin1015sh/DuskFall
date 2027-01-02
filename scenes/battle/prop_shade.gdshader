// 입체 소품이 바닥에 드리우는 그늘(seat_mesh.gd): 키트 그림에 구워진 그늘과 같은 색·진하기. 경계를 흐리지 않는다.
// 꼭짓점은 해 반대쪽으로 눕힌 자리이고 색 알파 = 그 점의 높이 / 4(seat_mesh._shade) — 불 곁에서는 높이만큼 불 반대쪽으로 다시 눕힌다(2027-01-02).
shader_type spatial;
render_mode unshaded, cull_disabled, blend_mix, depth_draw_never;
stencil_mode read, write, compare_not_equal, 1;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/battle/lamp_field.gdshaderinc"

uniform vec4 shade : source_color = vec4(0.039, 0.035, 0.059, 0.45);
const vec2 SUN_V = vec2(0.4472136, -0.2236068);  // 해 반대쪽 × seat_mesh.SHADE_LEN
const float PULL_Z = 0.2875;  // 판을 카메라 쪽으로 당긴 만큼(0.46 × cos)
varying vec3 wpos;
varying flat float deep;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	float h = COLOR.a * 4.0;
	vec2 at = wpos.xz - SUN_V * h;
	vec4 c = cast_of(at - vec2(0.0, PULL_Z), SUN_V);
	deep = c.z;
	VERTEX.xz += (c.xy - SUN_V) * h;
	wpos.xz = at + c.xy * h;
	// SNAP_V
}

void fragment() {
	// SNAP_F
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	ALBEDO = shade.rgb;
	ALPHA = min(shade.a * mix(0.55, 1.0, smoothstep(0.0, 0.9, deep)) * max(deep, 1.0), 0.7);  // 빛이 없어도 발밑은 남는다
}
