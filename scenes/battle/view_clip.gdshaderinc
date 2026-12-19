// 층 구역 자르기(floor_links.gd — 동굴·지하실·건물 안에 들어가 있을 때): 세계 칸 구역(x0, z0, x1, z1) 밖 조각은 그리지 않는다.
// 남쪽 벽·바위가 방을 가리지 않고(BG3식 걷어 낸 단면), 다른 층·둘레 그림도 안 보인다. z < x면 끔(바깥 본 지역).
// 값은 battle_scene._apply_camera가 RenderingServer 전역 셰이더 값으로 넣는다(project.godot [shader_globals]).
global uniform vec4 view_box;

bool view_clipped(vec3 w) {
	return view_box.z > view_box.x && (w.x < view_box.x || w.z < view_box.y || w.x > view_box.z || w.z > view_box.w);
}
