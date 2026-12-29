// 지형(바닥·벽·절벽) 그림: 빛 없음(그림에 그려져 있다), 정점 색 = 음영, 어둠 = 칸 어둠 그림 dark_tex(칸당 1화소 밝기, 쌍선형 = 칸 모서리 네 칸 평균).
// 어둠을 정점 색에 굽지 않아 횃불이 움직여도 그물을 다시 쌓지 않는다(렉 줄이기 2026-12-07 — map_view._dark_tex).
// cutaway: 캐릭터 앞(남쪽)을 가리는 벽·절벽은 그 캐릭터가 보이게 체크무늬로 반쯤 지운다(옛 2D 반투명 대신).
shader_type spatial;
render_mode unshaded, cull_disabled;
#include "res://scenes/battle/dot_anchor.gdshaderinc"
#include "res://scenes/battle/view_clip.gdshaderinc"

uniform sampler2D tex : source_color, filter_nearest;
uniform bool cutaway = false;
uniform vec4 actors[24];
uniform int actor_count = 0;
uniform bool dark_on = false;
uniform sampler2D dark_tex : filter_linear, repeat_disable;
uniform vec2 dark_size = vec2(1.0);

varying vec3 wpos;

void vertex() {
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (view_clipped((INV_VIEW_MATRIX * vec4(VERTEX, 1.0)).xyz, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	// 거울 카메라(물 반사 — 아래에서 올려다봄, 카메라 뒤쪽 축 y < 0): 위를 보는 면(바닥·윗면)은 아래서 보이지 않으니 버린다
	if (INV_VIEW_MATRIX[2].y < 0.0 && abs(normalize(cross(dFdx(wpos), dFdy(wpos))).y) > 0.6) {
		discard;
	}
	vec4 c = texture(tex, UV) * COLOR;
	if (dark_on) {
		// 세운 면(벽면·절벽 — 늘 남쪽을 본다)은 면이 보는 남쪽 칸의 밝기
		vec3 fn = normalize(cross(dFdx(wpos), dFdy(wpos)));
		vec2 q = wpos.xz + (abs(fn.y) < 0.6 ? vec2(0.0, 0.5) : vec2(0.0));
		c.rgb *= texture(dark_tex, q / dark_size).r;
	}
	ALBEDO = c.rgb;
	if (cutaway) {
		ivec2 dc = dot_cell(wpos, VIEW_MATRIX, abs(dFdx(VERTEX.x)));
		for (int i = 0; i < actor_count; i++) {
			vec4 a = actors[i];
			if (wpos.z > a.z + 0.35) {
				vec3 av = (VIEW_MATRIX * vec4(a.xyz, 1.0)).xyz;
				vec2 d = VERTEX.xy - av.xy;
				if (abs(d.x) < 0.42 * a.w && d.y > -0.3 && d.y < 1.6 * a.w) {
					if (((dc.x + dc.y) & 1) == 0) {
						discard;
					}
				}
			}
		}
	}
}
