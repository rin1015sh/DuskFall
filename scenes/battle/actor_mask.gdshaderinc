// 화면 셰이더(외곽선·빛 판)가 '이 도트는 캐릭터인가'를 아는 법(2026-12-23 — actor_mask.gd가 매 프레임 넣는다).
// 캐릭터 그림은 z가 일정한 세운 판이라, 깊이로 되짚은 세계 위치가 그 판 위인지로 가린다(소품·벽은 판 자리가 달라 걸리지 않는다).
uniform vec4 actor_box[32];  // x, z, 반너비, 발 높이
uniform int actor_n = 0;

bool on_actor(vec3 w) {
	for (int k = 0; k < 32; k++) {
		if (k >= actor_n) {
			break;
		}
		vec4 b = actor_box[k];
		if (abs(w.z - b.y) < 0.012 && abs(w.x - b.x) < b.z && w.y > b.w + 0.03) {
			return true;
		}
	}
	return false;
}
