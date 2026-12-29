// 점무늬를 화면이 아니라 세계에 붙인다(2026-12-29 — 카메라가 움직이면 벽의 점무늬가 어른거렸다).
// 카메라는 도트 격자에 맞춰 움직이므로(pixel_view.snap) 회전만 준 자리를 도트 크기로 나누면 같은 자리는 늘 같은 번호다.
// step_px = abs(dFdx(VERTEX.x)) — 화면 1도트의 크기(유닛)
ivec2 dot_cell(vec3 world, mat4 view, float step_px) {
	return ivec2(floor((mat3(view) * world).xy / max(step_px, 0.0001) + 0.001));
}
