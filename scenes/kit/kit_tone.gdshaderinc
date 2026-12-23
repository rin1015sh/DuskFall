// 키트 판 색 맞춤(2026-12-20 유적 화풍): 키트 그림(천막·통·울타리·잔풀 — 반실사 어두운 판타지 색)이 유적 재질(밝은 도트)
// 옆에서 검은 덩이로 뭉쳤다. 어두운 쪽을 들어 올리고(감마) 밝기·채도를 조금 — 밝은 곳은 덜 바뀐다.
// kit_tone = (밝기 곱, 감마, 채도, 0) — 화면 마감 묶음(screen_look kit_tone)을 pixel_view가 넣는다. 기본 (1, 1, 1)은 그대로.
global uniform vec4 kit_tone;

vec3 kit_tone_of(vec3 c) {
	vec3 t = pow(max(c, vec3(0.0)), vec3(kit_tone.y)) * kit_tone.x;
	float l = dot(t, vec3(0.299, 0.587, 0.114));
	t = mix(vec3(l), t, kit_tone.z);
	// 네 번째 값(먹선 화풍): 회색으로 죽은 나무·천을 따뜻한 갈색 쪽으로 — 이미 색이 뚜렷한 화소(풀·불·깃발)는 그대로
	float ch = max(max(c.r, c.g), c.b) - min(min(c.r, c.g), c.b);
	float grey = 1.0 - smoothstep(0.03, 0.16, ch);
	t *= mix(vec3(1.0), vec3(1.2, 0.99, 0.78), kit_tone.w * (0.35 + 0.65 * grey));
	return clamp(t, 0.0, 1.0);
}

// 도트 맞춤 표본(2026-12-20 그래픽 재정립): 화면 도트(dot_px 화소 묶음 — pixel_view가 넣는 전역 값) 가운데에서 한 번만 그림을 읽는다.
// 눕힌 판(바닥 그림)은 그림 32줄이 화면 25도트에 들어가 같은 그림 도트가 반 도트·한 도트로 섞여 대각선이 들쭉날쭉했다 —
// 이제 화면 도트 하나 = 그림 색 하나(줄이 빠지는 것은 남지만 반 도트는 없다). 서 있는 판도 같은 규칙(이미 맞으면 그대로).
global uniform float dot_px;

vec2 dot_uv(vec2 uv, vec2 fc) {
	if (dot_px <= 1.0) {
		return uv;
	}
	vec2 d = (floor(fc / dot_px) + 0.5) * dot_px - fc;
	return uv + dFdx(uv) * d.x + dFdy(uv) * d.y;
}
