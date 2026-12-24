// 화면 셰이더(외곽선·빛 판·실루엣)가 '이 도트는 캐릭터인가'를 아는 법(2026-12-23 — actor_mask.gd가 매 프레임 넣는다).
// 캐릭터 그림은 발 금 위 = z가 일정한 세운 판, 발 금 아래 = 땅에 나란히 눕힌 판(actor_plane.gd)이라,
// 깊이로 되짚은 세계 위치가 그 두 판 위인지로 가린다(소품·벽은 판 자리가 달라 걸리지 않는다).
uniform vec4 actor_box[32];  // x, z, 반너비, 발 높이
uniform vec4 actor_low[32];  // 눕힌 판: 법선 x, 법선 z, 원점 거리
uniform int actor_n = 0;

bool on_actor(vec3 w) {
	for (int k = 0; k < 32; k++) {
		if (k >= actor_n) {
			break;
		}
		vec4 b = actor_box[k];
		if (abs(w.x - b.x) >= b.z) {
			continue;
		}
		float dz = w.z - b.y;
		if (abs(dz) < 0.012 && w.y > b.w + 0.03) {
			return true;
		}
		vec4 l = actor_low[k];
		// 그림이 실제로 닿는 데까지만(먼 땅이 이 평면과 만나는 줄까지 캐릭터로 잡지 않게)
		if (dz > -0.02 && dz < b.z * 0.45 && abs(w.x - b.x) < b.z * 0.85
				&& abs(l.x * w.x + sqrt(max(1.0 - l.x * l.x - l.y * l.y, 0.0)) * w.y + l.y * w.z - l.z) < 0.012) {
			return true;
		}
	}
	return false;
}
