shader_type spatial;
// 캐릭터 시안 전용 음영(tools/char_lab — 게임은 쓰지 않는다). 바탕은 scenes/battle/doll.gdshader와 같은 빛 방향·색 누름이고 mode로 음영 계단만 바꾼다.
//   mode 1 명암 단계 확장: 7단(반사광 포함), 단 경계를 얼룩으로 흔들지 않음 · 2 형태 우선: 2단 + 무늬 약하게 · 3 정리: 지금과 같은 4단, 얼룩·결 잡음만 뺌
//   mode 4 먹선 일체형: 3단, 색을 맵 색표(갈녹)로 끌어당김
render_mode unshaded, cull_back, depth_draw_opaque;
uniform vec3 col : source_color = vec3(0.5);
uniform int pattern = 0;
uniform int kind = 0;
uniform int mode = 3;
uniform float pat_step = 1.6;
uniform vec3 light_dir = vec3(-0.55, 0.75, 0.35);
uniform float bright = 0.84;
varying vec3 wn;
varying vec3 lp;
varying vec3 nloc;
void vertex() {
	wn = (MODEL_MATRIX * vec4(NORMAL, 0.0)).xyz;
	lp = VERTEX;
	nloc = NORMAL;
}
vec3 desat(vec3 c, float k) {
	return mix(c, vec3(dot(c, vec3(0.3, 0.55, 0.15))), k);
}
void fragment() {
	vec3 c = col;
	if (pattern == 4) {
		ALBEDO = c * bright;
	} else {
		c = desat(c, mode == 4 ? 0.2 : 0.1) * 0.92;
		if (mode == 4) c = mix(c, c * vec3(1.06, 0.98, 0.84), 0.8);
		vec3 N = normalize(wn);
		float d = dot(N, normalize(light_dir));
		vec3 warm = vec3(1.0, 0.9, 0.7);
		vec3 cool = mode == 4 ? vec3(0.17, 0.15, 0.13) : vec3(0.16, 0.18, 0.3);
		vec3 o;
		bool metal = kind == 3;
		if (metal) {
			vec3 R = (INV_VIEW_MATRIX * vec4(reflect(-normalize(VIEW), normalize(NORMAL)), 0.0)).xyz;
			d += (R.y + 0.64) * 0.5 - 0.15;
		}
		vec3 redlo = vec3(0.42, 0.18, 0.2);
		vec3 lo = kind == 0 ? mix(c * 0.72, redlo, 0.12) : mix(c * (metal ? 0.5 : 0.6), cool, 0.2);
		vec3 deep = mix(c * (metal ? 0.3 : 0.42), cool, 0.3);
		vec3 hi = metal ? mix(c * 1.2, vec3(0.86, 0.9, 1.0), 0.2) : mix(c * 1.12, warm, 0.1);
		vec3 top = metal ? mix(c * 1.3, vec3(1.0, 0.97, 0.9), 0.5) : mix(c * 1.24, warm, 0.2);
		if (kind == 6) {
			vec3 nl = normalize(nloc);
			o = abs(nl.x) > 0.6 ? mix(c * 1.3, vec3(1.0, 0.98, 0.94), 0.45) : (abs(nl.z) > 0.6 && lp.x * sign(nl.z) < 0.0 ? mix(c * 1.2, vec3(0.92, 0.95, 1.0), 0.2) : mix(c * 0.6, cool, 0.15));
		} else if (mode == 2) {
			o = d > 0.05 ? c * 1.06 : mix(c * 0.64, cool, 0.16);
		} else if (mode == 1) {
			vec3 mid = mix(c, lo, 0.5);
			vec3 half_hi = mix(c, hi, 0.55);
			vec3 bounce = mix(deep, vec3(0.42, 0.34, 0.22), 0.3);  // 땅에서 올라온 빛
			o = d > 0.88 ? top : (d > 0.62 ? hi : (d > 0.36 ? half_hi : (d > 0.08 ? c : (d > -0.18 ? mid : (d > -0.45 ? lo : (N.y < -0.25 ? bounce : deep))))));
		} else if (mode == 4) {
			o = d > 0.55 ? hi : (d > -0.02 ? c * 0.96 : mix(lo, deep, 0.35));
		} else {
			o = d > 0.95 && metal ? top : (d > 0.6 ? hi : (d > 0.1 ? c : (d > -0.35 ? lo : deep)));
		}
		if (pattern != 0 && kind != 6) {
			float pk = mode == 2 ? 0.0 : 1.0;
			vec2 g = vec2(atan(lp.x, lp.z) * 2.2, lp.y) / (pat_step * 1.15);
			vec2 f = fract(g);
			vec2 cell = floor(g);
			float sh = mod(cell.y, 2.0) * 0.5;
			float hole = 0.0;
			if (pattern == 1) hole = length(vec2(fract(g.x + sh), f.y) - 0.5) < 0.34 ? 0.26 : 0.0;
			else if (pattern == 2) hole = fract(g.x + sh) > 0.55 && f.y < 0.5 ? 0.36 : 0.0;
			else if (pattern == 5) hole = mod(cell.y, 2.0) < 0.5 ? 0.18 : 0.0;
			else if (pattern == 6) hole = mod(cell.y, 3.0) < 0.5 ? 0.38 : 0.0;
			else if (pattern == 3 && mod(cell.x, 2.0) < 0.5 && mod(cell.y, 2.0) < 0.5) o = mix(o, vec3(0.78, 0.72, 0.58), 0.7 * pk);
			o *= 1.0 - hole * pk;
		}
		ALBEDO = o * bright;
	}
}
