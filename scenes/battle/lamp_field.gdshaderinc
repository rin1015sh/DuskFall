// 광원 표(lamp_field.gd가 전역 값으로 넣는다): 화면 빛 판 말고도 그림자 판·소품 그늘·지형이 가까운 불을 알게 한다(2027-01-02).
//   lamp_tex  한 줄에 광원 하나씩(가로 = 번호): 0줄 = 세계 x·높이·z·닿는 거리(칸), 1줄 = 색·일렁임(불 1, 등 0.4, 마법 0.15)
//   lamp_glow = 빛 지도의 광원 빛(벽에 막힌 곳은 0), lamp_info = 빛 단계·지붕·기본 빛 (map_view._build_lighting)
//   lamp_box  = 빛 지도의 세계 자리(왼위 x, z, 너비, 높이). 너비 0이면 광원 없음(아이콘·시험 화면)
//   lamp_conf = 광원 수, 해(달)의 세기, 결 세기 배율, 시각(일렁임)
global uniform sampler2D lamp_tex : filter_nearest, repeat_disable;
global uniform sampler2D lamp_glow : filter_linear, repeat_disable;
global uniform sampler2D lamp_info : filter_nearest, repeat_disable;
global uniform vec4 lamp_box;
global uniform vec4 lamp_conf;

// 땅 위 점 at에 선 물건이 드리울 그림자: xy = 높이 1마다 밀리는 거리(세계 x·z), z = 진하기 배율, w = 불이 이기는 정도.
// sunv = 해만 있을 때의 밀림. 어두운 곳에서는 불이, 한낮에는 해가 이긴다. 불이 여럿이면 가까운 쪽으로 기운다.
vec4 cast_of(vec2 at, vec2 sunv) {
	if (lamp_box.z < 0.5) {
		return vec4(sunv, 1.0, 0.0);
	}
	vec2 uv = (at - lamp_box.xy) / lamp_box.zw;
	vec3 g3 = textureLod(lamp_glow, uv, 0.0).rgb;
	vec3 inf = textureLod(lamp_info, uv, 0.0).rgb;
	float g = max(max(g3.r, g3.g), g3.b);
	float room = step(0.5, inf.g);
	float ws = lamp_conf.y * mix(1.0, 0.45, room);
	float wl = smoothstep(0.02, 0.45, g) * (1.0 - 0.75 * inf.b * mix(1.0, 0.5, room));
	vec2 lv = vec2(0.0);
	float sum = 0.0;
	if (wl > 0.01) {
		int n = int(lamp_conf.x + 0.5);
		for (int i = 0; i < 16; i++) {
			if (i >= n) {
				break;
			}
			vec4 lp = texelFetch(lamp_tex, ivec2(i, 0), 0);
			vec2 d = at - lp.xz;
			float r = length(d);
			float f = clamp(1.0 - r / max(lp.w, 0.5), 0.0, 1.0);
			f *= f * f * smoothstep(0.25, 0.8, r);  // 들고 있는 사람 제 그림자는 없다
			lv += d / max(r, 0.001) * clamp(0.3 + r * 0.2, 0.4, 1.1) * f;  // 멀수록 길게
			sum += f;
		}
	}
	wl *= smoothstep(0.0, 0.008, sum);
	lv /= max(sum, 0.001);
	// 양쪽에서 비추면 방향이 지워져 그림자가 사라졌다 — 조금이라도 가까운 쪽을 따르고 길이는 지킨다
	float ll = length(lv);
	lv = ll > 0.01 ? lv / ll * max(ll, 0.42) : sunv * 0.5;
	float k = wl * wl * wl / max(wl * wl * wl + ws * ws * ws, 0.0001);
	float all = min(wl + ws, 1.25);
	return vec4(mix(sunv * 0.4, mix(sunv, lv, k), smoothstep(0.0, 0.3, all)), all, k);
}

// 불빛이 그림 색에 곱해지는 몫(무늬를 지키며 밝힌다 — 빛 판의 더하기만으로는 하얗게 덮인다). xyz = 곱할 색(1 이상), w = 세기 0~1
const float LAMP_GAIN = 1.0;

vec4 lamp_lit(vec2 at) {
	if (lamp_box.z < 0.5) {
		return vec4(1.0, 1.0, 1.0, 0.0);
	}
	vec2 uv = (at - lamp_box.xy) / lamp_box.zw;
	vec3 g = textureLod(lamp_glow, uv, 0.0).rgb;
	float i = max(max(g.r, g.g), g.b);
	if (i < 0.02) {
		return vec4(1.0, 1.0, 1.0, 0.0);
	}
	vec3 inf = textureLod(lamp_info, uv, 0.0).rgb;
	float k = i * (1.0 - 0.85 * inf.b * mix(1.0, 0.6, step(0.5, inf.g)));
	return vec4(vec3(1.0) + pow(g / i, vec3(1.1)) * k * LAMP_GAIN, k);
}

float lamp_lum(vec2 at) {
	vec3 g = textureLod(lamp_glow, (at - lamp_box.xy) / lamp_box.zw, 0.0).rgb;
	return dot(g, vec3(0.5, 0.35, 0.15));
}

// 불이 있는 쪽(세계 x·z, 길이 0~1 = 믿는 정도): 빛 지도가 밝아지는 쪽
vec2 lamp_toward(vec2 at) {
	vec2 d = vec2(lamp_lum(at + vec2(0.6, 0.0)) - lamp_lum(at - vec2(0.6, 0.0)), lamp_lum(at + vec2(0.0, 0.6)) - lamp_lum(at - vec2(0.0, 0.6)));
	float l = length(d);
	return d / max(l, 0.0001) * smoothstep(0.005, 0.05, l);
}
