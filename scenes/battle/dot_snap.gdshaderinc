// 그물을 그림 도트 격자에 맞춰 그리기(2027-01-01 — 사용자: 둥근 가구의 테두리가 맞아떨어지지 않는다). solid_props.gd가 소품 그물 셰이더에 붙인다.
// 화면 버퍼는 1도트 = 2×2화소(캐릭터용)라 그물을 그냥 그리면 윤곽이 반 도트씩 어긋난다. 같은 그물을 화소 자리 수(2×2)만큼 겹쳐 그리되,
// 벌마다 반 화소 밀어 제 자리 화소만 남긴다 → 한 도트의 네 화소가 모두 도트 한가운데의 색이 된다(윤곽·결·깊이 모두).
// 먹선은 그 그물을 상하좌우로 꼭 1도트씩 민 벌 넷을 몸통 뒤에 깐 것 — 두께가 어디서나 1도트이고 끊기지 않는다.
global uniform float dot_px;
const int SNAP = 2;  // 한 도트의 화소(가로). 배율에 따라 1 또는 2(pixel_view.sync blk)

int snap_n() {
	return clamp(int(dot_px + 0.5), 1, SNAP);
}

// 이 벌이 맡은 화소 자리. 몸통은 벌 = 자리, 먹선은 넷(네 방향)이 한 자리 — 앞쪽 벌만으로 첫 자리가 다 차서, 1도트 = 1화소(멀리 볼 때)면 나머지는 그리지 않는다(solid_props.gd set_dot)
ivec2 snap_sub(int inst) {
	return ivec2(inst % SNAP, (inst / SNAP) % SNAP);
}

vec4 snap_pos(vec4 clip, int inst, vec2 vp, float line) {
	ivec2 s = snap_sub(line > 0.5 ? inst / 4 : inst);
	int n = snap_n();
	if (s.x >= n || s.y >= n) {
		return vec4(2.0, 2.0, 2.0, 1.0);  // 안 쓰는 벌은 화면 밖으로
	}
	vec2 px = vec2(s) + 0.5 - float(n) * 0.5;
	int k = inst % 4;
	vec2 d = k == 0 ? vec2(1.0, 0.0) : (k == 1 ? vec2(-1.0, 0.0) : (k == 2 ? vec2(0.0, 1.0) : vec2(0.0, -1.0)));
	px += d * float(n) * line;
	clip.xy += px * 2.0 / vp * clip.w;
	return clip;
}

bool snap_mine(vec2 fc, int inst) {
	return ivec2(floor(fc)) % snap_n() == snap_sub(inst);
}
