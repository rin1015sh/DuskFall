shader_type spatial;
// 바람에 흔들리는 서 있는 그림 판(풀 덤불·꽃·나무 — kit3d.gd가 붙인다).
// 판 위쪽 두 꼭짓점만 옆으로 밀어 밑동은 땅에 붙은 채 기운다. 세기는 판 위 끝에서 amp 도트.
// 흔들림 = 자리마다 다른 잔물결 + 맵을 가로질러 천천히 지나가는 돌풍(바람은 서쪽에서 동쪽).
// 구운 잎(leaf 4 — 나무·덤불, 2026-11-30): 잎은 도트 변환(tools/pixelize_kit.py leaf_c)이 원본 명암 그대로 작은 잎으로 다시 찍어 구웠다.
//   잎마다 바람 정보(leaf_data — R 박자, G 잎 기준점까지 거리, B 뒤집히는 잎)를 읽어 ① 잎마다 다른 박자로 가끔 1도트 떨림
//   ② 맵을 가로지르는 돌풍 물결이 지나가면 잎이 바람 쪽으로 1도트 밀리고 ③ 밝은 쪽 잎은 뒤집혀 한 단 밝아진다. 잎이 비킨 자리는 속 그늘.
//   같은 잎의 화소는 모두 기준점에서 잰 같은 값으로 움직여 잎 모양이 부서지지 않는다. 판마다 잎 셋이 수관에서 떨어져 흩날린다.
// 풀(leaf 3): 원래 그림 모양 그대로 2도트 줄마다 흔들림.
// 깊이: 불투명 부분은 미리 깊이를 써서(외곽선·가림이 원래 판과 같다), 반투명 그림자 부분은 섞어 그린다.
// 판 색(빛 단계 어둠) = 정점 색(Sprite3D modulate).
render_mode unshaded, cull_disabled, depth_prepass_alpha, blend_mix;

uniform sampler2D texture_albedo : source_color, filter_nearest;
// 판 위 끝 흔들림(판 안 좌표 단위 — kit3d가 도트 → 판 단위로 바꿔 넣는다)
uniform float amp = 0.03;
uniform float speed = 1.0;
uniform float leaf = 0.0;
uniform vec2 sheet_px = vec2(1.0);
uniform vec4 frame_rect = vec4(0.0, 0.0, 1.0, 1.0);  // 시트 안 조각(px): x, y, w, h
uniform sampler2D leaf_data : filter_nearest;  // 구운 잎 바람 정보(<시트>_leaf.png — 색 아닌 값)
uniform bool flip_x = false;  // 뒤집힌 판(그림 좌우가 화면과 반대) — 빛 방향 계산만 되돌린다

varying vec3 wpos;
varying float gust_v;
varying vec2 org_v;

void vertex() {
	vec2 o = MODEL_MATRIX[3].xz;
	float t = TIME * speed;
	float ripple = sin(t * 1.9 + o.x * 1.3 + o.y * 0.7) * 0.55 + sin(t * 3.1 + o.y * 1.9) * 0.25;
	float gust = smoothstep(-0.3, 1.0, sin(t * 0.55 - o.x * 0.32 - o.y * 0.12));
	float top = step(0.0, VERTEX.y);
	VERTEX.x += top * amp * (ripple * (0.45 + 0.55 * gust) + gust * 0.6);
	wpos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	gust_v = gust;
	org_v = o;
}

float hash(vec2 p) {
	p = fract(p * vec2(0.1031, 0.1030));
	p += dot(p, p.yx + 33.33);
	return fract((p.x + p.y) * p.x);
}

// 조각 안 좌표(px) → 그림 색(조각 밖은 투명)
vec4 tex_at(vec2 q) {
	if (q.x < 0.0 || q.y < 0.0 || q.x >= frame_rect.z || q.y >= frame_rect.w) {
		return vec4(0.0);
	}
	return texture(texture_albedo, (frame_rect.xy + q) / sheet_px);
}

// leaf: 1 = 넓은 잎, 2 = 바늘잎(소나무), 3 = 풀, +0.5 = 초록 아닌 잎도(단풍·마른 잎), +0.25 = 눈 덮임(밝은 눈 덩이도 잎)
bool leaf_any() {
	return fract(leaf) > 0.4;
}

bool leaf_snow() {
	return fract(leaf) > 0.2 && fract(leaf) < 0.4;
}

bool is_leaf(vec4 c) {
	if (c.a <= 0.5) {
		return false;
	}
	if (c.g > c.b * 1.05 && c.g > c.r * 0.97) {
		return true;
	}
	float mx = max(max(c.r, c.g), c.b);
	if (leaf_snow() && mx > 0.45 && c.b >= c.r * 0.95) {
		return true;  // 눈 덩이
	}
	return leaf_any() && mx - min(min(c.r, c.g), c.b) > 0.1 && mx > 0.25;
}

// 구운 잎 바람 정보(조각 밖은 없음)
vec4 dat_at(vec2 q) {
	if (q.x < 0.0 || q.y < 0.0 || q.x >= frame_rect.z || q.y >= frame_rect.w) {
		return vec4(0.0);
	}
	return texture(leaf_data, (frame_rect.xy + q) / sheet_px);
}

// 잎 기준점까지(도트): G = (dx + 8) + (dy + 8) × 16
vec2 leaf_anchor(vec4 d) {
	float g = round(d.g * 255.0);
	return vec2(mod(g, 16.0) - 8.0, floor(g / 16.0) - 8.0);
}

// 구운 잎 하나의 바람 옮김(도트 -1·0·1, 그림 가로) — 잎 기준점에서 재서 같은 잎 화소는 같은 값. lit = 뒤집혀 밝아짐
float leaf_shift(vec2 q, vec4 d, float t, out float lit) {
	vec2 an = q + leaf_anchor(d) * 2.0;
	float ph = d.r * 6.2831;
	float hk = clamp(1.0 - an.y / frame_rect.w, 0.0, 1.0) * 0.7 + 0.3;  // 위쪽 잎일수록 크게
	vec2 wp = org_v + vec2(an.x, an.y) / 64.0;  // 잎 자리(칸) — 돌풍 물결이 맵을 서쪽에서 동쪽으로
	float wave = sin(t * 1.4 - wp.x * 1.1 - wp.y * 0.35);
	float push = smoothstep(0.55, 0.75, wave) * (0.35 + 0.65 * gust_v);
	float jit = sin(t * (2.2 + d.r * 1.6) + ph * 7.0);
	float off = clamp(round(jit * 0.42 * hk + push * hk * 1.3), -1.0, 1.0);
	lit = (wave > 0.9 && gust_v > 0.3 && d.b > 0.9 && fract(d.r * 7.13) > 0.5) ? 1.0 : 0.0;  // 밝은 쪽 잎 절반만
	return flip_x ? -off : off;  // 뒤집힌 판은 그림 가로가 화면과 반대
}

void fragment() {
	vec4 c = texture(texture_albedo, UV);
	if (leaf >= 3.0) {
		// 풀(leaf 3): 원래 그림 모양 그대로, 2도트 너비 줄(풀잎)마다 다른 박자로 흔들림 — 끝(위)일수록 크게.
		// 흔들리는 끝 쪽은 살짝 밝고 따뜻하게. 꽃은 줄기와 같이 움직이고, 반투명 그림자는 제자리.
		vec2 p = UV * sheet_px - frame_rect.xy;
		p = floor(p * 0.5) * 2.0 + 1.0;
		float t = TIME * speed;
		float hf = clamp(1.0 - p.y / frame_rect.w, 0.0, 1.0);
		float col_id = floor(p.x / 4.0);
		float hb = hash(vec2(col_id, 3.0) + org_v * 7.1);
		// 옆 줄과 박자가 조금씩 어긋난 물결(풀밭을 지나가는 바람) + 줄마다 작은 떨림. 크기는 밑동에서 잰 높이(도트)로 — 작은 풀은 조금만
		float sw = sin(t * 2.1 + col_id * 0.45 + org_v.x * 1.3) * (0.55 + 0.7 * gust_v) + gust_v * 0.5 + sin(t * 3.7 + hb * 6.2831) * 0.25;
		float up_d = (frame_rect.w - p.y) * 0.5;
		float off = round(sw * min(up_d * 0.12, 2.0)) * 2.0;
		vec4 sc = tex_at(p - vec2(off, 0.0));
		vec4 b0 = tex_at(p);
		// 외곽선 대신 제 색 테(sel-out): 오른쪽·위가 비면 그 도트를 어둡게 — 깊이를 안 써서 화면 외곽선이 없는 풀이 옅게 뜨지 않게
		bool edge_r = tex_at(p - vec2(off, 0.0) + vec2(2.0, 0.0)).a < 0.5;
		bool edge_u = tex_at(p - vec2(off, 0.0) + vec2(0.0, -2.0)).a < 0.5;
		bool edge_l = tex_at(p - vec2(off, 0.0) + vec2(-2.0, 0.0)).a < 0.5;
		if (sc.a > 0.9 && (edge_r || edge_l || edge_u)) {
			sc.rgb *= vec3(0.62, 0.6, 0.68);
		}
		if (sc.a > 0.9) {
			if (is_leaf(sc)) {
				// 흔들리는 끝 쪽만 살짝 밝고 따뜻하게(원래 그림 음영은 그대로 — 밑동 덩어리를 어둡게 하면 판처럼 보인다)
				float tipk = smoothstep(0.45, 0.8, hf);
				sc.rgb *= mix(vec3(1.0), vec3(1.07, 1.06, 0.95), tipk);
			}
			c = sc;
		} else {
			c = b0.a < 0.9 ? b0 : vec4(0.0);  // 반투명 그림자는 제자리(흔들지 않는다)
		}
	} else if (leaf > 3.5) {
		vec2 p = UV * sheet_px - frame_rect.xy;
		p = floor(p * 0.5) * 2.0 + 1.0;  // 그림 1도트 = 2px 격자
		float t = TIME * speed;
		// 이 도트에 들어오는 잎: 옆(±1도트)의 잎 중 바람 옮김이 꼭 이 자리로 오는 것, 겹치면 기준점이 아래(앞)인 잎
		bool got = false;
		float best = -1e9;
		vec4 col = vec4(0.0);
		for (int k = -1; k <= 1; k++) {
			vec2 q = p - vec2(float(k) * 2.0, 0.0);
			vec4 d = dat_at(q);
			if (d.b < 0.7) {
				continue;  // 잎 아님(줄기·잎 밑 수관·빈 곳)
			}
			float lit;
			if (abs(leaf_shift(q, d, t, lit) - float(k)) > 0.5) {
				continue;
			}
			float ay = q.y + leaf_anchor(d).y * 2.0;
			if (ay > best) {
				best = ay;
				col = tex_at(q);
				if (lit > 0.5) {
					col.rgb = min(col.rgb * vec3(1.14, 1.12, 1.0), vec3(1.0));  // 뒤집힌 잎 = 밝은 뒷면
				}
				got = true;
			}
		}
		if (got) {
			c = col;
		} else if (dat_at(p).b > 0.7) {
			c.rgb *= 0.8 * vec3(0.92, 0.97, 1.06);  // 잎이 비킨 자리 = 뒤 잎(조금 어둡게 — 짙으면 세로 줄로 보인다)
		}
		vec3 leaf_col = tex_at(vec2(frame_rect.z * 0.5, frame_rect.w * 0.3)).rgb;
		// 3) 흩날리는 잎: 판마다 셋, 수관에서 떨어져 바람 따라 흔들리며 내려간다
		for (int k = 0; k < 3; k++) {
			float hk = hash(org_v * 3.7 + float(k) * 11.3);
			float T = 5.0 + hk * 3.0;
			float ph = fract(t / T + hk);
			vec2 st = vec2(frame_rect.z * (0.25 + 0.5 * hash(vec2(hk, floor(t / T + hk)))), frame_rect.w * 0.35);
			vec2 lp = st + vec2(sin(ph * 9.0 + hk * 6.0) * 7.0 + ph * 14.0, ph * frame_rect.w * 0.5);
			vec2 dd = floor(p * 0.5) - floor(lp * 0.5);
			bool tilt = sin(ph * 9.0 + hk * 6.0) > 0.0;
			if (ph < 0.92 && (dd == vec2(0.0) || dd == (tilt ? vec2(1.0, 0.0) : vec2(0.0, 1.0)))) {
				c = vec4(leaf_col * (tilt ? 1.15 : 0.8), 1.0);
			}
		}
	}
	ALBEDO = c.rgb * COLOR.rgb;
	ALPHA = c.a * COLOR.a;
}
