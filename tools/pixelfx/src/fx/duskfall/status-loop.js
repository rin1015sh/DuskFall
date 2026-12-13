// DuskFall: 작은 상태 이상 고리 효과(캐릭터 머리·몸 둘레, 약 24×40도트). bubbles(중독 — 몸 따라 오르는 거품), wisps(저주 — 검은 연기 가닥),
// flakes(느려짐 — 천천히 내리는 서리 조각), sparks(기절은 pixelfx, 여기선 쓰지 않음). 색 계단 5단.
// 2026-12-13 더함: web(거미줄 — 몸을 감은 실과 반짝임), vines(덩굴 — 다리를 감고 오르는 가시 줄기), drips(젖음 — 떨어지는 물방울),
// glow(강화 — 발밑 고리 + 오르는 반짝임), mark(표식 — 머리 위 도는 조준 고리), veil(실명 — 머리 둘레를 도는 어둠 점), sweat(공포 — 머리 옆 식은땀·떨림).
import { fit, rand, wrap } from "../../core/index.js";

export const meta = {
  name: "Status loop",
  desc: "A small status loop around a character: rising bubbles, curling dark wisps or slowly falling frost flakes.",
  tags: ["status", "duskfall", "loop"],
  size: [32, 56],
  origin: [16, 50],
  duration: 2,
  loop: true,
  fps: 30,
  bg: "ground",
  options: { palette: ["#0e1a0c", "#22401a", "#4a7a26", "#90c040", "#d8f080"], style: "bubbles", seed: 5 },
};

export function draw(p, t, o) {
  const C = fit(o.palette, 5), S = o.seed, st = o.style, D = meta.duration;
  if (st === "web") {
    // 거미줄: 가슴께 한가운데서 바퀴살 8가닥(세로로 긴 타원) + 바퀴살 사이를 처지게 잇는 고리 셋 — 살짝 흔들림, 빛이 바퀴살을 따라 지나감
    const cx = 0, cy = -22, sw = Math.sin((t / D) * Math.PI * 2) * 0.5, n = 8;
    const sp = (k, f) => { const th = (k / n) * Math.PI * 2 + 0.2; return [cx + sw * f + Math.cos(th) * 12 * f * (0.85 + 0.15 * rand(S, k)), cy + Math.sin(th) * 20 * f * (0.85 + 0.15 * rand(S, k, 2))]; };
    for (let k = 0; k < n; k++) { const [x, y] = sp(k, 1); p.line(cx, cy, x, y, C[2]); }
    for (const f of [0.35, 0.65, 0.95]) {
      for (let k = 0; k < n; k++) {
        const [x0, y0] = sp(k, f), [x1, y1] = sp((k + 1) % n, f);
        const mx = (x0 + x1) / 2 * 0.88, my = (y0 + y1) / 2 * 0.88 + (cy * 0.12);  // 가운데로 처짐
        p.line(x0, y0, mx, my, f > 0.9 ? C[1] : C[2]); p.line(mx, my, x1, y1, f > 0.9 ? C[1] : C[2]);
      }
    }
    for (let k = 0; k < 2; k++) { const u = wrap(t / D + k * 0.5, 1), kk = (k * 3 + Math.floor(t / D * 2)) % n, [x, y] = sp(kk, u); p.px(x, y, C[4]); }
    p.px(cx, cy, C[3]);
    return;
  }
  if (st === "vines") {
    // 두 줄기가 다리를 나선으로 감아 허리까지 — 잎·가시 점, 천천히 꿈틀
    for (let k = 0; k < 2; k++) {
      for (let y = 0; y < 30; y++) {
        const ph = (y / 30) * Math.PI * 3 + k * Math.PI + (t / D) * Math.PI * 2 * 0.5;
        const x = Math.sin(ph) * (6 - y * 0.08);
        const front = Math.cos(ph) > 0;
        p.px(x, -y, front ? C[3] : C[1]);
        if (y % 6 === 3 && front) { p.px(x + 1, -y - 1, C[4]); p.px(x - 1, -y, C[2]); }
      }
    }
    return;
  }
  if (st === "glow") {
    // 발밑 납작 고리(숨쉬듯 밝기) + 몸을 타고 오르는 반짝임
    const b = 0.5 + 0.5 * Math.sin((t / D) * Math.PI * 2);
    for (let a = 0; a < 24; a++) {
      const th = (a / 24) * Math.PI * 2;
      p.px(Math.cos(th) * 11, Math.sin(th) * 3, a % 3 === 0 ? C[b > 0.5 ? 4 : 3] : C[2]);
    }
    for (let i = 0; i < 7; i++) {
      const ph = wrap(t / D + rand(S, i), 1);
      if (ph > 0.85) continue;
      const x = (rand(S, i, 1) - 0.5) * 20, y = -2 - ph * 42;
      p.px(x, y, ph < 0.4 ? C[4] : C[3]);
      if (ph < 0.25) { p.px(x - 1, y, C[2]); p.px(x + 1, y, C[2]); p.px(x, y - 1, C[2]); p.px(x, y + 1, C[2]); }
    }
    return;
  }
  if (st === "mark") {
    // 머리 위 조준 고리: 지름 9 원 + 도는 네 눈금 + 가운데 점(깜빡)
    const cy = -6, rot = (t / D) * Math.PI * 2 * 0.5;
    for (let a = 0; a < 20; a++) { const th = (a / 20) * Math.PI * 2; p.px(Math.round(Math.cos(th) * 4.5), Math.round(cy + Math.sin(th) * 4.5), C[3]); }
    for (let k = 0; k < 4; k++) {
      const th = rot + (k * Math.PI) / 2;
      p.px(Math.round(Math.cos(th) * 6.5), Math.round(cy + Math.sin(th) * 6.5), C[4]);
      p.px(Math.round(Math.cos(th) * 7.5), Math.round(cy + Math.sin(th) * 7.5), C[2]);
    }
    if (wrap(t / D * 2, 1) < 0.6) p.px(0, cy, C[4]);
    return;
  }
  if (st === "veil") {
    // 머리 둘레를 도는 어둠 점 다섯(앞은 진하게·뒤는 옅게)
    for (let k = 0; k < 5; k++) {
      const th = (t / D) * Math.PI * 2 + (k * Math.PI * 2) / 5;
      const x = Math.round(Math.cos(th) * 9), y = Math.round(-4 + Math.sin(th) * 2.5), front = Math.sin(th) > 0;
      p.px(x, y, front ? C[1] : C[2]); p.px(x + 1, y, front ? C[0] : C[2]); p.px(x, y - 1, front ? C[1] : C[3]); p.px(x + 1, y - 1, C[2]);
    }
    return;
  }
  if (st === "sweat") {
    // 머리 옆 식은땀 방울 둘(떨어짐) + 떨림 선
    for (let k = 0; k < 2; k++) {
      const ph = wrap(t / D * 1.5 + k * 0.5, 1), x = k ? 8 : -8, y = -8 + ph * 8;
      if (ph < 0.8) { p.px(x, y, C[4]); p.px(x, y + 1, C[3]); }
    }
    const j = Math.round(Math.sin((t / D) * Math.PI * 16));
    p.px(-10 + j, -12, C[2]); p.px(-11 + j, -11, C[2]); p.px(10 - j, -12, C[2]); p.px(11 - j, -11, C[2]);
    return;
  }
  const N = st === "flakes" || st === "drips" ? 11 : 10;
  for (let i = 0; i < N; i++) {
    const ph = wrap(t / D + rand(S, i), 1), x0 = (rand(S, i, 1) - 0.5) * 18;
    if (st === "bubbles") {
      const y = -4 - ph * 40, x = x0 + Math.sin(ph * 9 + i) * 1.5, r = ph < 0.8 ? 1 : 0;
      if (ph > 0.9) continue;
      if (r) { p.px(x, y, C[3]); p.px(x + 1, y, C[2]); p.px(x, y - 1, C[4]); p.px(x + 1, y - 1, C[3]); } else p.px(x, y, C[4]);
    } else if (st === "wisps") {
      for (let s = 0; s < 5; s++) {
        const pp = ph - s * 0.03; if (pp < 0) continue;
        const y = -6 - pp * 38, x = x0 * 0.7 + Math.sin(pp * 7 + i) * 3;
        p.px(x, y, s === 0 ? C[3] : s < 3 ? C[2] : C[1]);
      }
    } else if (st === "drips") {
      // 몸에서 떨어지는 물방울(머리끝 → 발), 두 화소 길이
      const y = -40 + ph * 40, x = x0 * 0.8;
      if (ph > 0.95) continue;
      p.px(x, y, C[4]); p.px(x, y - 1, C[2]);
    } else {
      const y = -48 + ph * 44, x = x0 + Math.sin(ph * 5 + i) * 2;
      if (ph > 0.92) continue;
      p.px(x, y, C[4]); if (i % 2) { p.px(x - 1, y, C[3]); p.px(x + 1, y, C[3]); }
    }
  }
}
