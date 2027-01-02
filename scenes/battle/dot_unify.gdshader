shader_type spatial;
// 불투명한 것(지형·건물·벼랑·담)을 다 그린 바로 뒤, 비치는 것보다 먼저 까는 화면 가득 판(pixel_view._add_outline — 우선순위 −128).
// 한 도트의 네 화소를 가운데 화소 색으로 통일한다. 지형 그물을 네 벌 겹치는 것(소품의 dot_snap)과 같은 결과를 판 한 장으로 낸다.
// 깊이도 통일한다 — 안 하면 나중에 그리는 비치는 것(풀·나무·그늘)이 반 도트짜리 원래 깊이에 잘린다. 깊이는 시험을 거쳐야 써지므로
// 판이 둘이다: 대표 화소가 더 가까운 자리는 보통 시험, 더 먼 자리는 뒤집은 시험(pixel_view가 "depth_draw_always" 뒤에 depth_test_inverted를 붙인 사본을 만든다).
render_mode unshaded, depth_draw_always, cull_disabled, fog_disabled, shadows_disabled;

#include "res://scenes/battle/actor_mask.gdshaderinc"
uniform sampler2D depth_tex : hint_depth_texture, filter_nearest;
uniform sampler2D screen_tex : hint_screen_texture, source_color, filter_nearest;
#include "res://scenes/battle/dot_unify.gdshaderinc"
global uniform float dot_px;
uniform float depth_range = 119.0;
uniform vec3 clear_col : source_color = vec3(0.0);  // 화면 바탕색(pixel_view가 넣는다)
const bool FARTHER = false;
const float SAME = 0.06;  // 유닛: 이보다 작은 깊이 차는 같은 면 안의 기울기(깊이는 그대로 두고 색만)
const float BACK = 0.05;  // 쓰는 깊이는 이만큼 뒤로 — 같은 도트 안 기울기만큼 먼 줄의 판이 제 깊이 시험에 떨어지지 않게

void vertex() {
	POSITION = vec4(VERTEX.xy, 0.0, 1.0);
}

void fragment() {
	int t = int(dot_px + 0.5);
	ivec2 p = ivec2(floor(FRAGCOORD.xy));
	ivec2 c = min(dot_mid(p, t), ivec2(VIEWPORT_SIZE) - 1);
	vec3 col = texelFetch(screen_tex, c, 0).rgb;
	float dc = texelFetch(depth_tex, c, 0).r;
	float dp = texelFetch(depth_tex, p, 0).r;
	float gap = (dc - dp) * depth_range;  // +면 대표 화소가 가깝다(거꾸로 Z)
	bool split = abs(gap) > SAME;
	// 대표 화소가 바탕색(아직 아무것도 안 그려짐) = 나중에 그릴 판(굳은 행인·나무)이 깊이만 남긴 곳 → 퍼뜨리면 그 둘레에 검은 선이 생긴다
	bool empty = distance(col, clear_col) < 0.0008;
	if (empty || c == p || (split ? gap < 0.0 : false) != FARTHER || (!split && col == texelFetch(screen_tex, p, 0).rgb)
			|| dot_rep(p, t, VIEWPORT_SIZE, INV_PROJECTION_MATRIX, INV_VIEW_MATRIX) == p) {
		discard;
	}
	ALBEDO = col;
	ALPHA = 1.0;
	DEPTH = split ? max(dc - BACK / depth_range, 0.0) : dp;
}
