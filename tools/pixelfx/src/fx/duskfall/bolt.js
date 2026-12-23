// DuskFall: 날아가는 주문 탄 — 원소마다 실루엣이 다르다(같은 구체의 색만 바꾸지 않는다). 색 계단 5단, 빛무리 없음, 오른쪽을 보고 제자리에서 도는 고리.
// Directional looping spell bolts, one silhouette per element: diamond shard with orbiting runes (arcane), ray lance (radiant),
// hollow-eyed wisp (necrotic), sagging glob (acid), rolling spore cloud (poison).
import { fit, rand, TAU } from "../../core/index.js";

export const meta = {
  name: "Spell bolt",
  desc: "A looping spell bolt whose silhouette follows its element: rune shard, light lance, wailing wisp, dripping glob or rolling spore cloud.",
  tags: ["projectile", "magic", "directional", "duskfall", "loop"],
  size: [72, 40],
  origin: [50, 20],
  duration: 0.8,
  loop: true,
  fps: 30,
  bg: "ground",
  options: { palette: ["#140c24", "#2e1a52", "#5a34a0", "#a07ae0", "#ecdcff"], style: "shard", seed: 4 },
};

function blob(p, x, y, rx, ry, C, lit) {
  for (let j = -Math.ceil(ry); j <= ry; j++) for (let i = -Math.ceil(rx); i <= rx; i++) {
    const d = (i * i) / (rx * rx) + (j * j) / (ry * ry);
    if (d > 1) continue;
    const s = i * 0.35 - j;  // 위·앞이 밝다
    p.px(x + i, y + j, d > 0.72 ? C[1] : s > ry * 0.35 ? C[lit] : s > -ry * 0.3 ? C[3] : C[2]);
  }
}

export function draw(p, t, o) {
  const C = fit(o.palette, 5), S = o.seed, D = meta.duration, u = t / D, w = TAU * u, st = o.style;
  const step = Math.floor(u * 12 + 1e-6);
  if (st === "shard") {
    // 비전: 앞으로 긴 마름모 결정 + 둘레를 도는 룬 조각 셋 + 끊긴 꼬리 획
    for (let x = -11; x <= 8; x++) {
      const h = x > 0 ? 4 * (1 - x / 8.5) : 4 * (1 + x / 11.5);
      for (let y = -Math.floor(h); y <= Math.floor(h); y++) p.px(x, y, Math.abs(y) >= Math.floor(h) ? C[2] : y < 0 ? C[4] : C[3]);
    }
    for (let i = 0; i < 3; i++) {
      const a = w * 2 + (i * TAU) / 3, x = -4 + Math.cos(a) * 5, y = Math.sin(a) * 9;
      p.rect(x - 1, y - 1, 3, 3, Math.cos(a) > 0 ? C[3] : C[2]); p.px(x, y, C[4]);
    }
    for (let i = 0; i < 4; i++) { const x = -16 - i * 6 - ((step * 2) % 6); p.line(x, (i % 2) * 4 - 2, x + 3, (i % 2) * 4 - 2, i < 2 ? C[3] : C[2]); }
  } else if (st === "lance") {
    // 광휘: 곧은 빛살 창 + 창끝 네 갈래 별 + 깜박이는 곁살
    p.line(-34, 0, -18, 0, C[2]); p.rect(-20, -1, 14, 3, C[3]); p.rect(-10, -1, 16, 3, C[4]); p.line(6, 0, 12, 0, C[4]);
    const L = step % 4 < 2 ? 9 : 7;
    p.line(2, -L, 2, L, C[4]); p.line(1, -L + 3, 1, L - 3, C[3]); p.line(3, -L + 3, 3, L - 3, C[3]);
    for (let i = 0; i < 5; i++) { const x = -8 - ((i * 7 + step * 3) % 26), y = (i % 2 ? 1 : -1) * (4 + (i % 3)); p.line(x, y, x + 4, y, i % 2 ? C[3] : C[2]); }
  } else if (st === "wisp") {
    // 사령: 울부짖는 넋 — 속이 빈 눈·입, 넘실거리는 찢긴 꼬리
    for (let k = 0; k < 3; k++) for (let i = 0; i < 26; i++) {
      const v = i / 26, y = (k - 1) * 4 * (1 - v * 0.3) + Math.sin(v * 6 - w * 2 + k * 2) * (1 + v * 3);
      if (rand(S, k, i, step) < v * 0.6) continue;
      const th = v < 0.35 ? 2 : 1;
      p.rect(-4 - i, y, 1, th, v < 0.3 ? C[3] : v < 0.65 ? C[2] : C[1]);
    }
    blob(p, 0, 0, 7, 6.4, C, 4);
    p.rect(1, -3, 2, 3, C[0]); p.rect(5, -3, 1, 3, C[0]); p.rect(2, 2, 3, step % 6 < 3 ? 3 : 2, C[0]);
  } else if (st === "glob") {
    // 산성: 처졌다 늘어나는 액체 덩이 + 떨어지는 방울
    const q = Math.sin(w * 2);
    for (let i = 0; i < 15; i++) { const v = i / 15, r = 3 * (1 - v); p.rect(-5 - i, Math.sin(v * 4 - w * 2) * 2 * v - r / 2, 1, Math.max(1, r), v < 0.5 ? C[3] : C[2]); }
    blob(p, 0, 0, 7 + q, 6 - q, C, 3);
    p.rect(1, -4, 3, 2, C[4]); p.px(-2, -3, C[4]);
    for (let i = 0; i < 5; i++) { const v = (u + i / 5) % 1, x = -3 - i * 5 - v * 6; p.rect(x, 3 + v * v * 14, 2, v < 0.6 ? 3 : 2, v < 0.5 ? C[3] : C[2]); }
  } else {
    // 독: 뭉게뭉게 구르는 포자 구름 + 앞의 짙은 알 셋
    for (let i = 7; i >= 0; i--) {
      const v = (i + ((u * 4) % 1)) / 8, r = 5.5 - v * 3, y = Math.sin(i * 2.1 + w) * (1.5 + v * 5);
      if (r > 1) blob(p, -2 - v * 28, y, r, r * 0.85, v < 0.4 ? C : [C[0], C[0], C[1], C[2], C[3]], 3);
    }
    for (let i = 0; i < 3; i++) { const a = w + (i * TAU) / 3; p.rect(2 + Math.cos(a) * 4, Math.sin(a) * 4 - 1, 3, 3, C[4]); p.px(3 + Math.cos(a) * 4, Math.sin(a) * 4 + 1, C[2]); }
  }
}
