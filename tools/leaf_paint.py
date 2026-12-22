# 나무·덤불 잎 다시 그리기(2026-12-22 — pixelize_kit.leaf_c가 부른다).
# 기존에 그린 나무(assets/dungeon_kit 원본)를 밑그림으로: 수관 덩어리(둥근 잎 무리와 그 사이 어두운 골)를 원본 밝기에서 그대로 읽어
# 넓은 명암 면으로 정리하고, 면과 면이 만나는 자리·수관 윤곽만 잎 모양으로 찍는다.
#   - 면 안은 쉰다(고른 잔점 없음 — 수세미 원인). 밝은 면에만 드문 잎끝, 중간 면에만 드문 잎 틈.
#   - 둥근 덩이를 새로 지어 얹지 않는다(2026-12-20 _paint_clumps — 나무마다 같은 얼룩 무늬가 되어 원본 덩어리가 지워졌다).
import numpy as np

# 잎 찍기 모양(가운데 기준 칸 목록) — 활엽: 끝이 아래로 처진 3~5도트 잎 무리, 침엽: 옆으로 누운 가지 층
BROAD = [
    ["0110", "1111", "0111", "0010"],
    ["0110", "1111", "1110", "0100"],
    ["01100", "11111", "01110"],
    ["010", "111", "110"],
    ["011", "111", "010"],
]
NEEDLE = [
    ["0011100", "0111111", "1100011"],
    ["001110", "111111", "100010"],
    ["01110", "11111", "10001"],
    ["0111", "1111", "0100"],
]


def _shapes(kind):
    out = []
    for s in (NEEDLE if kind == "needle" else BROAD):
        a = np.array([[c == "1" for c in r] for r in s])
        ys, xs = np.nonzero(a)
        out.append((ys - a.shape[0] // 2, xs - a.shape[1] // 2))
    return out


def mass_field(leaf_l, leaf, blur, sun=0.45):
    """원본 잎 밝기 → 0~1 명암 값. 가까운 흐림(덩어리 음영 + 골)에 북서쪽 해를 조금 더한다."""
    w = leaf.astype(float)
    near = blur(np.where(leaf, leaf_l, 0.0), 2) / np.maximum(blur(w, 2), 1e-3)
    far = blur(np.where(leaf, leaf_l, 0.0), 7) / np.maximum(blur(w, 7), 1e-3)
    v = near * 0.62 + far * 0.38 + (near - far) * 1.1  # 덩이 사이 골을 또렷이
    ys, xs = np.mgrid[0:leaf.shape[0], 0:leaf.shape[1]]
    cy, cx = ys[leaf].mean(), xs[leaf].mean()
    ry = max(np.ptp(ys[leaf]) / 2, 1)
    rx = max(np.ptp(xs[leaf]) / 2, 1)
    v = (v - v[leaf].mean()) / (v[leaf].std() + 1e-6)
    v = v + sun * (-1.0 * (xs - cx) / rx - 1.2 * (ys - cy) / ry)
    lo, hi = np.quantile(v[leaf], [0.03, 0.97])
    return np.clip((v - lo) / (hi - lo + 1e-6), 0, 1)


def paint(v, leaf, kind, nr, r2):
    """명암 값 → 단 번호(잎 아님 = -1). 어두운 단부터 찍어 밝은 잎 무리가 앞에 온다."""
    h, w = leaf.shape
    lvl = np.clip((v * nr).astype(int), 0, nr - 1)
    grow = leaf | np.roll(leaf, 1, 0) | np.roll(leaf, 1, 1) | np.roll(leaf, -1, 1)
    out = np.where(leaf, np.maximum(lvl - 1, 0), -1)
    shapes = _shapes(kind)
    step = 2 if kind != "needle" else 2
    cand = []
    for y in range(0, h, step):
        for x in range((y // step) % 2, w, step):
            yy = min(h - 1, max(0, y + int(r2.integers(-1, 2))))
            xx = min(w - 1, max(0, x + int(r2.integers(-1, 2))))
            if leaf[yy, xx]:
                cand.append((int(np.clip(v[yy, xx] * nr + r2.uniform(-0.1, 0.1), 0, nr - 1)), yy, xx))
    cand.sort(key=lambda c: (c[0], c[1]))
    cx = np.nonzero(leaf)[1].mean()
    for (lv, y, x) in cand:
        dy, dx = shapes[int(r2.integers(len(shapes)))]
        if x < cx:
            dx = -dx
        py, px = y + dy, x + dx
        ok = (py >= 0) & (py < h) & (px >= 0) & (px < w)
        py, px = py[ok], px[ok]
        ok = grow[py, px]
        out[py[ok], px[ok]] = lv
    # 잎 자국: 밝은 잎 무리(3 + 2도트) + 오른쪽 아래 그늘(3도트). 드문드문 — 촘촘하면 가로 줄무늬 잔점이 된다
    base = out.copy()

    def put(y, x0, n, old, new):
        for x in range(x0, min(x0 + n, w)):
            if 0 <= y < h and x >= 0 and base[y, x] == old:
                out[y, x] = new

    density = [0.0, 0.02, 0.07, 0.10, 0.10, 0.10]
    for (lv, y, x) in cand:
        if base[y, x] != lv or r2.random() > density[min(lv, 5)]:
            continue
        n = 4 if kind == "needle" else 3
        up, dn = min(lv + 1, nr - 1), max(lv - 1, 0)
        put(y, x, n, lv, up)
        put(y + 1, x, n - 1, lv, up)
        put(y + 1, x + n, 1, lv, dn)
        put(y + 2, x + 1, n, lv, dn)
    return out


def ramp(lab, li, nr, lift, needle=False):
    """원본 잎 색에서 뽑은 색 계단: 색조는 원본 그대로, 밝기는 고른 간격으로 벌리고 어두운 쪽은 차갑게·밝은 쪽은 누렇게.
    채도는 조금 눌러 해질녘 풀바닥 옆에서 뜨지 않게 한다."""
    L0, L1 = np.quantile(lab[:, 0], [0.05, 0.95])
    top = lab[lab[:, 0] >= np.quantile(lab[:, 0], 0.6)]  # 색조는 밝은 잎에서(어두운 화소는 거의 무채색)
    mid = np.median(top, 0)
    c0 = float(np.hypot(mid[1], mid[2]))
    red = mid[1] > 0.05
    # 채도 상한: 침엽 · 붉은 잎 · 마른 잎 · 초록 잎
    cap = min(c0 * 1.2, 0.064 if needle else 0.088 if red else 0.064 if mid[1] > -0.03 else 0.092)
    hue = mid[1:] / max(c0, 1e-4)
    lo, hi = (0.18, 0.39) if needle else (0.20, float(np.clip(L1 * lift * 0.9, 0.44, 0.52)))  # 게임 화면이 어두운 쪽을 들어 올리므로(kit_tone) 조금 낮게
    if red:
        hue = hue * np.array([0.88, 1.35])  # 분홍으로 뜨지 않게 녹슨 주홍 쪽
        hue /= np.hypot(*hue)
        lo, hi = 0.17, 0.41
    if L1 > 0.75:  # 눈 덮인 나무
        lo, hi = L0 * lift, min(0.92, L1 * lift)
    out = np.zeros((nr, 3))
    for k in range(nr):
        t = k / (nr - 1)
        chroma = float(np.clip(c0 / 0.04, 0, 1))  # 눈·회색은 색을 틀지 않는다
        out[k, 0] = lo + (hi - lo) * t ** 1.05
        out[k, 1:] = hue * cap * (0.55 + 0.45 * t)
        out[k, 1] += 0.012 * t * chroma
        out[k, 2] += (0.016 * t - 0.010) * chroma
    return out
