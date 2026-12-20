// 키트 판 색 맞춤(2026-12-20 유적 화풍): 키트 그림(천막·통·울타리·잔풀 — 반실사 어두운 판타지 색)이 유적 재질(밝은 도트)
// 옆에서 검은 덩이로 뭉쳤다. 어두운 쪽을 들어 올리고(감마) 밝기·채도를 조금 — 밝은 곳은 덜 바뀐다.
// kit_tone = (밝기 곱, 감마, 채도, 0) — 화면 마감 묶음(screen_look kit_tone)을 pixel_view가 넣는다. 기본 (1, 1, 1)은 그대로.
global uniform vec4 kit_tone;

vec3 kit_tone_of(vec3 c) {
	vec3 t = pow(max(c, vec3(0.0)), vec3(kit_tone.y)) * kit_tone.x;
	float l = dot(t, vec3(0.299, 0.587, 0.114));
	return clamp(mix(vec3(l), t, kit_tone.z), 0.0, 1.0);
}
