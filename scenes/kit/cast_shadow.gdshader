shader_type spatial;
// 드리운 그림자(Kit3D.make_cast_shadow): 서 있는 그림의 실루엣을 바닥에 눕혀 빛 반대쪽으로 늘인 판.
// 판은 해 반대쪽 자세로 놓이고, 불 곁에서는 꼭짓점을 발을 축으로 돌려 불 반대쪽에 눕힌다(lamp_field — 2027-01-02. 든 횃불이 지나가면 따라 돈다).
// 스텐실: 그림자끼리 겹친 도트는 한 번만 어두워진다.
// 그림 알파 반 넘는 곳만 한 색 그늘(반투명 바닥 그림자 자국은 빼서 겹치지 않게), 그림 도트 격자에 맞춰 찾는다.
render_mode unshaded, cull_disabled, depth_draw_never, blend_mix, shadows_disabled, fog_disabled;
stencil_mode read, write, compare_not_equal, 1;
#include "res://scenes/battle/view_clip.gdshaderinc"
#include "res://scenes/kit/flat_push.gdshaderinc"
#include "res://scenes/kit/kit_tone.gdshaderinc"
#include "res://scenes/battle/lamp_field.gdshaderinc"

uniform sampler2D texture_albedo : source_color, filter_nearest;
uniform float strength = 0.3;
uniform float length_k = 1.0;  // (안 씀 — 길이는 판 자세로)
uniform vec3 tint = vec3(0.11, 0.1, 0.19);  // 푸른 보라 그늘(dusk_palette shade 쪽 — 검정 아님)

// 판 가운데에서 발까지는 자세의 셋째 축(x·z)에 담겨 온다(Kit3D.set_cast_transform) — 인스턴스 셰이더 값은 4,096개가 한도라 큰 맵에서 모자랐다
varying vec3 wpos;
varying flat float deep;

void vertex() {
	// BATCH_EXPAND
	vec3 to = vec3(MODEL_MATRIX[2].x, 0.0, MODEL_MATRIX[2].z);
	vec3 root = MODEL_MATRIX[3].xyz + to;
	float k = length(MODEL_MATRIX[0].xyz);
	vec4 c = cast_of(root.xz, MODEL_MATRIX[1].xz / k);
	float len = max(length(c.xy), 0.001);
	// 판 위 자리 = 가로축·세로축의 몫: 발까지의 벡터를 두 축으로 푼다
	vec2 ax = MODEL_MATRIX[0].xz;
	vec2 ay = MODEL_MATRIX[1].xz;
	float det = ax.x * ay.y - ax.y * ay.x;
	vec2 foot = vec2(to.x * ay.y - to.z * ay.x, ax.x * to.z - ax.y * to.x) / (abs(det) > 0.00001 ? det : 1.0);
	vec2 q = (VERTEX.xy - foot) * k;
	vec2 side = vec2(-c.y, c.x) / len;
	wpos = root + vec3(side.x * q.x + c.x * q.y, 0.0, side.y * q.x + c.y * q.y).xyz;
	deep = c.z;
	vec4 vp = VIEW_MATRIX * vec4(wpos, 1.0);
	vp.z += FLAT_PUSH;
	POSITION = PROJECTION_MATRIX * vp;
}

void fragment() {
	if (view_clipped(wpos, CAMERA_VISIBLE_LAYERS)) {
		discard;
	}
	float a = texture(texture_albedo, dot_uv(UV, FRAGCOORD.xy)).a;
	if (a <= 0.5 || deep < 0.03) {
		discard;  // 스텐실에 안 남게
	}
	ALBEDO = tint;
	ALPHA = min(strength * deep, 0.72);
}
