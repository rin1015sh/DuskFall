// 눕힌 판(바닥 그림·드리운 그림자)을 카메라 쪽으로 민다(2026-12-20): 흔든 유적 땅 그물에 판이 묻혀 가로줄로 잘려 보였다(바닥의 검은 줄).
// 카메라가 직교라 보는 방향으로 밀어도 화면 자리는 그대로 — 깊이만 앞선다. 서 있는 판은 그대로.
const float FLAT_PUSH = 0.45;

vec4 flat_pushed(vec3 vtx, vec3 nrm, mat4 m, mat4 mv, mat4 proj) {
	vec4 vp = mv * vec4(vtx, 1.0);
	if (abs(normalize((m * vec4(nrm, 0.0)).xyz).y) > 0.9) {
		vp.z += FLAT_PUSH;
	}
	return proj * vp;
}
