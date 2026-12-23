"""나무 그리개(2026-12-24 비주얼 개편) — 잎을 무작위로 뿌리지 않고 큰 덩이 → 잎다발 → 잎 끝 차례로 쌓는다. make_ink_flora.py가 쓴다.

- 수관: 앞뒤가 있는 덩이(mass) 여럿. 뒤 덩이는 깊은 그늘, 그 위에 큰 가지, 그 앞에 앞 덩이 → 덩이 사이로 가지와 어둠이 보인다.
- 덩이마다 잎다발(clump)을 고른 간격으로 얹는다: 다발은 위·왼이 밝고 밑이 어둡다. 아래 다발이 위 다발의 어두운 밑을 덮어 층이 생긴다.
- 밝기는 덩이 겉면의 방향 + 앞 덩이가 드리운 그림자로 정하고, 난수는 다발 자리·크기에만 쓴다(도트마다 뿌리지 않음).
- 줄기: 굽은 관을 따라 껍질 골(길이 방향)·옹이·이끼, 수관 밑은 그늘, 뿌리는 땅으로 갈라진다.
"""
import numpy as np

LIGHT = np.array([-0.56, -0.62, 0.55])
LIGHT = LIGHT / np.linalg.norm(LIGHT)


def vnoise(r, w, h, cell):
    """부드러운 값 잡음(-1..1)."""
    gw, gh = int(w / cell) + 3, int(h / cell) + 3
    g = r.uniform(-1, 1, (gh, gw))
    y, x = np.mgrid[0:h, 0:w] / cell
    x0, y0 = x.astype(int), y.astype(int)
    fx, fy = x - x0, y - y0
    fx, fy = fx * fx * (3 - 2 * fx), fy * fy * (3 - 2 * fy)
    return (g[y0, x0] * (1 - fx) + g[y0, x0 + 1] * fx) * (1 - fy) + (g[y0 + 1, x0] * (1 - fx) + g[y0 + 1, x0 + 1] * fx) * fy


def curve(r, x, y, ang, ln, bend=0.25, n=18, up=0.0):
    """굽은 뼈대: 완만한 S 하나. up = 끝으로 갈수록 위로 드는 정도."""
    k1, k2 = r.normal(0, bend), r.normal(0, bend)
    pts = [(x, y)]
    for i in range(n):
        f = i / n
        a = ang + k1 * np.sin(f * 3.0) + k2 * np.sin(f * 5.5 + 1) * 0.6
        if up:
            a += (-np.pi / 2 - a) * up * f
        x += np.cos(a) * ln / n
        y += np.sin(a) * ln / n
        pts.append((x, y))
    return np.array(pts)


def tube(p, pts, w0, w1, bark, dark=0.0, flare=0.0, ridge=1.0, moss=None, shade_to=None):
    """굽은 관(줄기·가지). dark = 전체를 그만큼 어둡게(단), flare = 밑동 벌어짐, shade_to = (y0, y1) 위쪽 그늘."""
    pts = np.asarray(pts, float)
    seg = np.hypot(*np.diff(pts, axis=0).T)
    s = np.concatenate([[0], np.cumsum(seg)])
    total = max(s[-1], 1e-3)
    m = max(4, int(total * 1.5))
    t = np.linspace(0, total, m)
    cx, cy = np.interp(t, s, pts[:, 0]), np.interp(t, s, pts[:, 1])
    f = t / total
    w = (w0 + (w1 - w0) * f ** 0.8) * (1 + flare * np.exp(-f * total / max(w0 * 0.7, 1)))
    tx, ty = np.gradient(cx), np.gradient(cy)
    q = np.hypot(tx, ty) + 1e-6
    tx, ty = tx / q, ty / q
    pad = int(w.max()) + 2
    x0, x1 = max(0, int(cx.min()) - pad), min(p.w, int(cx.max()) + pad)
    y0, y1 = max(0, int(cy.min()) - pad), min(p.h, int(cy.max()) + pad)
    if x1 <= x0 or y1 <= y0:
        return
    yy, xx = np.mgrid[y0:y1, x0:x1] + 0.5
    d = (xx[..., None] - cx) ** 2 + (yy[..., None] - cy) ** 2
    i = np.argmin(d / np.maximum(w, 1.0) ** 0.6, axis=-1)
    u = ((xx - cx[i]) * -ty[i] + (yy - cy[i]) * tx[i]) / np.maximum(w[i] / 2, 0.55)
    along = np.abs((xx - cx[i]) * tx[i] + (yy - cy[i]) * ty[i])
    hit = (np.abs(u) <= 1.0) & (along < 1.6)
    # 법선: 관 옆면 — 빛은 왼쪽 위
    nx, ny = -ty[i] * u, tx[i] * u
    nz = np.sqrt(np.clip(1 - u * u, 0, 1))
    lit = nx * LIGHT[0] + ny * LIGHT[1] + nz * LIGHT[2]
    lv = 2.0 + lit * 3.6
    big = w[i] > 4.0
    if ridge:
        n1 = vnoise(p.r, p.w, p.h, 7)[y0:y1, x0:x1]
        ph = np.arcsin(np.clip(u, -1, 1)) / np.pi * np.maximum(3, w[i] / 2.3) + n1 * 0.75 + np.sin(t[i] * 0.09) * 0.5
        fr = ph - np.floor(ph)
        cut = vnoise(p.r, p.w, p.h, 5)[y0:y1, x0:x1] > -0.45  # 골이 군데군데 끊긴다
        lv = lv + np.where(big & cut, np.where(fr < 0.26, -1.5, np.where(fr < 0.52, 0.55, 0.0)), 0.0) * ridge
    lv = lv - dark
    if shade_to is not None:
        a, b = shade_to
        lv = lv - 2.2 * np.clip((b - yy) / max(b - a, 1), 0, 1)
    idx = np.clip(np.round(lv), 0, len(bark) - 1).astype(int)
    ys, xs = np.nonzero(hit)
    col = bark[idx[ys, xs]]
    if moss is not None:
        mm = (vnoise(p.r, p.w, p.h, 6)[y0:y1, x0:x1] + u * -0.5 - (t[i] / total) * 0.9 > 0.12)[ys, xs]
        col = np.where(mm[:, None], moss[np.clip(idx[ys, xs] + 1, 0, 7)], col)
    p.c[y0 + ys, x0 + xs] = col
    p.a[y0 + ys, x0 + xs] = 255


def roots(p, x, y, w, bark, moss=None):
    r = p.r
    for k, (sx, ln) in enumerate(((-0.8, 1.15), (0.9, 1.05), (-0.35, 1.0), (0.45, 0.95), (0.05, 0.8))):
        a = np.pi / 2 - sx * 1.25
        q = curve(r, x + sx * w * 0.42, y - w * (0.75 - abs(sx) * 0.2), a, w * ln * 1.15, 0.3, 8)
        q[:, 1] = np.minimum(q[:, 1], y + 3 + (k % 2))  # 땅을 따라 눕는다
        tube(p, q, w * 0.5, 1.4, bark, 0.4 if sx > 0 else 0.0, ridge=0.6, moss=moss)


def knot(p, x, y, bark, s=2.4):
    for dy in range(-4, 5):
        for dx in range(-3, 4):
            q = (dx / s) ** 2 + (dy / (s * 1.35)) ** 2
            if q < 1.0 and p.a[min(p.h - 1, max(0, int(y + dy))), min(p.w - 1, max(0, int(x + dx)))] > 200:
                p.dot(x + dx, y + dy, bark[0] if q < 0.45 else bark[5 if dx + dy < 0 else 1])


# ---------- 잎다발 ----------

# 잎 모양(넓은 잎): 뻗는 방향 여덟 가지 × (dx, dy, 단) — 끝이 밝다
def _leaf_shapes():
    out = []
    for k in range(8):
        a = k * np.pi / 4
        dx, dy = np.cos(a), np.sin(a)
        px, py = -dy, dx
        pts = {}
        for s, wd, lv in ((0.0, 0.0, 0), (1.0, 0.7, 0), (2.0, 0.6, 1), (3.0, 0.0, 1)):
            for o in (-wd, 0.0, wd):
                pts[(round(dx * s + px * o), round(dy * s + py * o))] = lv - (1 if o * (px * -0.6 + py * -0.7) < -0.1 else 0)
        out.append([(x, y, v) for (x, y), v in pts.items()])
    return out


BROAD = _leaf_shapes()
NEEDLE = [[(0, 0, 0), (round(np.cos(k * np.pi / 8)), round(np.sin(k * np.pi / 8)), 0), (round(2 * np.cos(k * np.pi / 8)), round(2 * np.sin(k * np.pi / 8)), 1), (round(3 * np.cos(k * np.pi / 8)), round(3 * np.sin(k * np.pi / 8)), 1)] for k in range(16)]


# 화면이 키트 색의 어두운 쪽을 밝힌다(kit_tone 감마 0.74) — 그래서 바탕 단을 한 단 낮춰 그린다(시트만 보면 조금 어둡다)

def clump(p, x, y, a, b, lv, pal, needle=False):
    """잎다발 하나: 밑에서 위로 잎을 겹친다. lv = 가운데 단(위는 +, 밑은 −)."""
    r = p.r
    shapes = NEEDLE if needle else BROAD
    n = len(shapes)
    # 속(잎 사이로 보이는 그늘)
    for dy in range(-int(b), int(b) + 2):
        for dx in range(-int(a), int(a) + 1):
            if (dx / a) ** 2 + (dy / b) ** 2 < 0.8:
                p.dot(x + dx, y + dy, pal[int(np.clip(lv - (2 if dy > 0 else 1), 0, 7))])
    rows = max(3, int(b * 1.1))
    for i in range(rows):
        v = 1 - 2 * (i + 0.5) / rows  # 1 = 밑 → -1 = 위
        half = np.sqrt(max(0.0, 1 - v * v))
        k = max(1, int(round(half * a / 1.5)))
        for j in range(k):
            u = ((j + 0.5) / k * 2 - 1) * half if k > 1 else r.uniform(-0.3, 0.3)
            ang = np.arctan2(v * 1.1 + (0.25 if not needle else -0.35), u)  # 다발 가운데에서 바깥으로
            s = shapes[int(round(ang / (2 * np.pi / n))) % n]
            tone = lv - v * 1.9 - u * 0.9
            for ox, oy, d in s:
                p.dot(round(x + u * a * 0.82) + ox, round(y + v * b * 0.8) + oy, pal[int(np.clip(round(tone + d * 0.8), 0, 7))])


def foliage(p, masses, pal, size=5.0, needle=False, base=3.6, dark=0.0, under=None, holes=0.0):
    """덩이 여럿을 앞뒤로 이어 겉면을 만들고 잎다발로 덮는다. masses = [(cx, cy, z, rx, ry)]. under = 이 밑으로는 그늘(y)."""
    r = p.r
    h, w = p.h, p.w
    yy, xx = np.mgrid[0:h, 0:w] + 0.5
    wx, wy = vnoise(r, w, h, 9) * 2.6, vnoise(r, w, h, 9) * 2.2  # 둘레가 들쭉날쭉
    z = np.full((h, w), -1e9)
    lit = np.zeros((h, w))
    low = np.zeros((h, w))  # 덩이 밑쪽(다음 덩이와 갈라 보이는 그늘)
    for cx, cy, cz, rx, ry in masses:
        nx, ny = (xx + wx - cx) / rx, (yy + wy - cy) / ry
        q = 1 - nx * nx - ny * ny
        ok = q > 0
        nz = np.sqrt(np.clip(q, 0, 1))
        zz = cz + nz * min(rx, ry)
        l = nx * LIGHT[0] + ny * LIGHT[1] + nz * LIGHT[2]
        m = ok & (zz > z)
        z[m] = zz[m]
        lit[m] = l[m]
        low[m] = np.clip((ny[m] - 0.05) / 0.8, 0, 1)
    solid = z > -1e8
    # 앞·위 덩이가 드리운 그림자: 빛 쪽(왼쪽 위)으로 더 앞선 겉면이 있으면 어둡다
    occ = np.zeros((h, w))
    for k in (3, 6, 9, 13):
        sh = np.full((h, w), -1e9)
        sh[k:, k // 2:] = z[:-k, : w - k // 2]
        occ = np.maximum(occ, np.clip((sh - z - k * 0.35) / 7.0, 0, 1))
    ytop, ybot = np.nonzero(solid.any(1))[0][[0, -1]] if solid.any() else (0, 1)
    pts = []
    sp = size * 1.34
    for gy in np.arange(ytop - 1, ybot + 2, sp * 0.68):
        off = r.uniform(0, sp)
        for gx in np.arange(-off, w, sp):
            x, y = gx + r.uniform(-0.22, 0.22) * sp, gy + r.uniform(-0.2, 0.2) * sp
            xi, yi = int(x), int(y)
            if 0 <= xi < w and 0 <= yi < h and solid[yi, xi]:
                pts.append((x, y, lit[yi, xi], occ[yi, xi] + low[yi, xi] * 0.62, z[yi, xi]))
    zs = np.array([q[4] for q in pts]) if pts else np.zeros(1)
    zlo, zhi = zs.min(), zs.max() + 1e-3
    pts.sort(key=lambda q: q[1] + (q[4] - zlo) * 0.35)
    for x, y, l, o, zz in pts:
        if holes and l < 0.05 and r.random() < holes:
            continue
        lv = base - 1.8 + l * 3.2 - o * 2.6 - (1 - (zz - zlo) / (zhi - zlo)) * 0.9 - dark
        if under is not None:
            lv -= 1.1 * np.clip((y - under[0]) / max(under[1] - under[0], 1), 0, 1)
        s = size * r.uniform(0.86, 1.14)
        clump(p, x, y, s, s * 0.78, lv, pal, needle)


def ring(r, cx, cy, rx, ry, n, size, z=0.0, a0=0.0, a1=6.283, squash=0.8):
    out = []
    for i in range(n):
        a = a0 + (a1 - a0) * (i + 0.5 + r.uniform(-0.2, 0.2)) / n
        s = size * r.uniform(0.86, 1.16)
        out.append((cx + np.cos(a) * (rx - s * 0.9), cy + np.sin(a) * (ry - s * squash * 0.9), z + r.uniform(-1.5, 1.5) + np.sin(a) * 3, s, s * squash))
    return out


# 수관 꼴: (뒤 덩이, 앞 덩이). 종류마다 실루엣이 다르다(반전·색 바꾸기로 늘리지 않는다)
def crown_shape(r, kind, cx, cy, rx, ry):
    m = min(rx, ry)
    if kind == "tall":  # 느릅·포플러: 길쭉하게 층층이
        back = [(cx + r.uniform(-2, 2), cy + (f - 0.5) * ry * 1.5, -8, rx * 0.72, ry * 0.36) for f in (0.12, 0.45, 0.8)]
        front = []
        for i, f in enumerate((0.1, 0.3, 0.46, 0.64, 0.84)):
            wd = np.sin(np.clip(f * 0.86 + 0.13, 0, 1) * np.pi) ** 0.7
            s = -1 if i % 2 else 1
            front.append((cx + s * rx * 0.3 * wd, cy + (f - 0.5) * 2 * ry * 0.86, 3 + i, rx * 0.62 * wd + 3, ry * 0.24))
        front.append((cx - rx * 0.42, cy + ry * 0.16, 6, rx * 0.46, ry * 0.2))
        return back, front
    if kind == "oak":  # 참나무: 옆으로 벌어진 덩이들, 가운데가 트여 큰 가지가 보인다
        back = [(cx, cy - ry * 0.1, -9, rx * 0.8, ry * 0.7)]
        front = [(cx - rx * 0.58, cy + ry * 0.24, 4, rx * 0.4, ry * 0.36), (cx + rx * 0.6, cy + ry * 0.12, 1, rx * 0.38, ry * 0.36),
                 (cx - rx * 0.4, cy - ry * 0.34, 2, rx * 0.46, ry * 0.4), (cx + rx * 0.32, cy - ry * 0.44, 1, rx * 0.46, ry * 0.4),
                 (cx - rx * 0.02, cy - ry * 0.68, -1, rx * 0.42, ry * 0.3), (cx + rx * 0.04, cy + ry * 0.02, 8, rx * 0.36, ry * 0.3),
                 (cx + rx * 0.34, cy + ry * 0.56, 5, rx * 0.3, ry * 0.24), (cx - rx * 0.3, cy + ry * 0.64, 6, rx * 0.26, ry * 0.2)]
        return back, front
    if kind == "umbrella":  # 옆으로 퍼진 층(느티·과수)
        back = [(cx, cy, -8, rx * 0.8, ry * 0.62)]
        front = [(cx - rx * 0.52, cy + ry * 0.36, 5, rx * 0.44, ry * 0.32), (cx + rx * 0.5, cy + ry * 0.42, 4, rx * 0.44, ry * 0.32), (cx, cy + ry * 0.2, 8, rx * 0.42, ry * 0.32),
                 (cx - rx * 0.36, cy - ry * 0.16, 2, rx * 0.44, ry * 0.34), (cx + rx * 0.4, cy - ry * 0.1, 1, rx * 0.42, ry * 0.34), (cx + rx * 0.02, cy - ry * 0.52, 0, rx * 0.5, ry * 0.38)]
        return back, front
    # round: 둥근 활엽수
    back = [(cx, cy, -8, rx * 0.84, ry * 0.8)]
    front = ring(r, cx, cy, rx, ry, 7, m * 0.46) + [(cx - rx * 0.16, cy - ry * 0.12, 7, m * 0.5, m * 0.42), (cx + rx * 0.28, cy + ry * 0.26, 8, m * 0.42, m * 0.34)]
    return back, front


def broad_tree(p, fx, fy, leaf, bark, trunk, tw, lean=0.0, kind="round", moss=None, size=5.0, density=1.0, limbs=5):
    """활엽수 한 그루. 수관 자리(cx, cy, rx, ry)를 돌려준다."""
    r = p.r
    top = fy * (1 - trunk)
    cx = p.w * 0.48 + lean * 6
    rx, ry = min(cx, p.w - cx) - 5, top * 0.5 - 1
    cy = ry + 5
    q0, q1, q2 = np.array([fx, fy + 1.0]), np.array([fx + (cx - fx) * 0.12 + r.normal(0, tw * 0.25), fy * 0.55 + top * 0.45]), np.array([cx * 0.75 + fx * 0.25, top - 6.0])
    body = np.array([(1 - t) ** 2 * q0 + 2 * t * (1 - t) * q1 + t * t * q2 for t in np.linspace(0, 1, 19)])  # 곧게 솟아 수관 쪽으로 굽는다
    hx, hy = body[-1]
    back, front = crown_shape(r, kind, cx, cy, rx, ry)
    foliage(p, back, leaf, size, dark=1.5)
    roots(p, fx, fy, tw * 1.25, bark, moss)
    tube(p, body, tw * 1.2, tw * 0.86, bark, flare=0.5, moss=moss, shade_to=(top * 0.86, top * 1.16))
    if tw > 6:
        k = body[int(len(body) * 0.45)]
        knot(p, k[0] + tw * 0.12, k[1], bark)
    order = sorted(front, key=lambda m: -m[2])[:limbs + 2]
    for i, m in enumerate(order):  # 굵은 가지는 앞 덩이마다 하나씩 받친다
        a = np.arctan2(m[1] - hy, m[0] - hx)
        ln = np.hypot(m[1] - hy, m[0] - hx) * 0.98
        q = curve(r, hx, hy + 2, a, ln, 0.22)
        tube(p, q, tw * (0.62 if i < 3 else 0.44), 1.3, bark, 1.0 if m[1] < cy else 0.5, ridge=0.7)
        for s in (-0.6, 0.55):
            b = q[int(len(q) * r.uniform(0.45, 0.7))]
            tube(p, curve(r, b[0], b[1], a + s, ln * 0.42, 0.3), tw * 0.24, 1.0, bark, 0.9, ridge=0)
    foliage(p, front, leaf, size, under=(cy + ry * 0.2, cy + ry), holes=1 - density)
    return cx, cy, rx, ry


def spruce(p, fx, fy, half, leaf, bark):
    """전나무: 층마다 줄기 둘레로 늘어진 가지. 아래 층부터 그려 위 층이 덮고, 앞 가지가 뒤 가지를 덮는다."""
    r = p.r
    roots(p, fx, fy, 8, bark)
    tube(p, [(fx, fy + 1), (fx + 0.6, fy * 0.5), (fx, 6)], 7.5, 1.6, bark, flare=0.4, shade_to=(fy * 0.8, fy * 0.97))
    n = max(7, int(fy / 11.5))
    base = fy * 0.86
    for i in range(n - 1, -1, -1):
        f = (i + 0.6) / n
        y0 = 7 + (base - 12) * f ** 0.95
        rad = half * (f ** 0.82) * r.uniform(0.92, 1.06)
        drop = 5 + 8 * f
        # 이 층이 아래 층에 떨구는 그늘
        k = max(6, int(7 + f * 7))
        bs = [(-np.pi + 2 * np.pi * (j + r.uniform(-0.2, 0.2) + (i % 2) * 0.5) / k) for j in range(k)]
        bs.sort(key=lambda a: np.cos(a))
        for a in bs:
            sx, cz = np.sin(a), np.cos(a)
            tone = 2.3 - sx * 1.5 + cz * 0.4 + (0.5 if i < 2 else 0) - (1.6 if cz < -0.3 else 0)
            bough(p, fx, y0, sx * rad, drop * (0.8 + abs(sx) * 0.5) + cz * rad * 0.26, 3.0 + 4.2 * f, tone, leaf)
    # 꼭대기 순
    for t in range(9):
        p.dot(fx, 1 + t, leaf[6 if t < 3 else 4])
        if t > 2:
            p.dot(fx - 1 - (t > 5), 2 + t, leaf[5])
            p.dot(fx + 1 + (t > 5), 2 + t, leaf[3])


def bough(p, x0, y0, dx, dy, th, tone, pal):
    """늘어진 가지 하나: 등은 밝고, 바늘잎 술이 밑으로 처지며 어두워진다. 끝은 살짝 들린다."""
    ln = max(3.0, np.hypot(dx, dy))
    n = int(ln * 1.25) + 2
    s = 1 if dx >= 0 else -1
    steep = abs(dx) < ln * 0.35
    for i in range(n):
        t = i / (n - 1)
        x = x0 + dx * t
        y = y0 + dy * (t ** 0.8) - np.sin(t * np.pi) * ln * 0.05 - (t > 0.86) * 1.0
        w = th * (0.55 + 0.75 * np.sin(min(t * 1.25 + 0.16, 1.0) * np.pi * 0.62)) * (1 - max(0, t - 0.75) * 2.6)
        w *= 1.0 + 0.22 * ((i * 7) % 3 - 1)  # 술 길이가 고르게 들쭉날쭉
        m = max(1, int(round(w)))
        if steep:  # 앞(뒤)으로 뻗은 가지: 부채꼴로 처진 술
            hw = th * 1.25 * np.sin(min(t * 0.85 + 0.12, 1.0) * np.pi * 0.72)
            for ox in range(-int(hw), int(hw) + 1):
                e = abs(ox) / max(hw, 1)
                lv = tone - 2.0 + 3.6 * t - 0.7 * e - (1.1 if ox % 3 == 1 else 0) - ox * 0.14  # 밑동은 위 층 그늘, 끝 술이 밝다
                p.dot(round(x + ox), round(y + e * 1.5 + (ox % 3 == 0) * t * 2), pal[int(np.clip(round(lv), 0, 7))])
            continue
        for k in range(m):
            q = k / max(m - 1, 1)
            lv = tone + 1.7 - 3.6 * q - (0.8 if t < 0.25 else 0) + (0.5 if t > 0.8 else 0)
            ox = 0 if steep else s * k * 0.45
            p.dot(round(x + ox), round(y + k), pal[int(np.clip(round(lv), 0, 7))])


def pine_clouds(p, fx, fy, leaf, bark, half):
    """소나무: 굽은 붉은 줄기 + 가지 끝마다 납작한 솔잎 구름(뒤·앞 두 겹)."""
    r = p.r
    body = curve(r, fx, fy + 1, -np.pi / 2 + 0.05, fy * 0.84, 0.14)
    roots(p, fx, fy, 10, bark)
    tops = []
    plan = [(-0.62, 0.5, 0.8, 0), (0.58, 0.45, 0.9, 1), (-0.5, 0.29, 1.0, 1), (0.55, 0.24, 0.95, 0), (-0.12, 0.38, 0.8, 1), (0.1, 0.1, 1.1, 0), (-0.32, 0.14, 0.85, 1), (0.3, 0.6, 0.55, 1)]
    for front in (0, 1):
        ms = []
        for dx, dy, s, fr in plan:
            if fr != front:
                continue
            x, y = fx + dx * half, fy * dy + 6
            i = int(np.clip(np.argmin(abs(body[:, 1] - (y + 13))), 1, len(body) - 2))
            b = body[i]
            q = np.array([b, ((b[0] + x) / 2, y + 9), (x, y + 2)])
            q = np.array([(1 - t) ** 2 * q[0] + 2 * t * (1 - t) * q[1] + t * t * q[2] for t in np.linspace(0, 1, 12)])
            tube(p, q, 4.2, 1.4, bark, 0.8 if not fr else 0.2, ridge=0.5)
            for k in (-1, 0, 1):
                ms.append((x + k * 14 * s, y + abs(k) * 3.5, 2 - abs(k) * 2 + fr * 3, 14 * s, 7.4 * s))
        foliage(p, ms, leaf, 4.0, True, base=3.4, dark=1.5 if not front else 0.0)
        if not front:
            tube(p, body, 11, 4.0, bark, flare=0.45)
            knot(p, body[7][0] + 1, body[7][1], bark, 2.0)
    return tops


def bare_tree(p, fx, fy, bark, tw, spread=0.6, depth=3, moss=None):
    """잎 없는 나무: 굽은 줄기에서 가지가 번갈아 갈라지고 끝은 위로 든다."""
    r = p.r

    def grow(x, y, ang, ln, w, d, dk):
        q = curve(r, x, y, ang, ln, 0.3, 14, 0.25)
        tube(p, q, w, max(1.0, w * 0.55), bark, dk, ridge=0.8 if w > 4 else 0)
        if d == 0:
            return
        side = 1 if r.random() < 0.5 else -1
        for i, f in enumerate((0.5, 0.74, 1.0)):
            b = q[int(f * (len(q) - 1))]
            grow(b[0], b[1], ang + side * r.uniform(0.35, 0.75) * (0.55 if f == 1.0 else 1.0), ln * r.uniform(0.5, 0.68), max(1.0, w * (0.62 if f == 1.0 else 0.42)), d - 1, dk + (0.6 if side > 0 else 0.1))
            side = -side

    roots(p, fx, fy, tw * 1.3, bark, moss)
    body = curve(r, fx, fy + 1, -np.pi / 2 + 0.06, fy * 0.42, 0.22)
    x, y = body[-1]
    for i, s in enumerate((spread, -spread, -0.05)):
        grow(x, y + 3, -np.pi / 2 + s + r.uniform(-0.1, 0.1), fy * 0.34, tw * 0.66, depth - 1, 0.5 if s > 0.2 else 0.0)
    tube(p, body, tw * 1.15, tw * 0.8, bark, flare=0.5, moss=moss)
    knot(p, body[9][0], body[9][1], bark, 2.0)


def shrub(p, fx, bot, rx, ry, leaf, bark, kind="round", size=4.0, bloom=None, sparse=0.0):
    """덤불: 밑동에서 갈라지는 잔줄기 + 앞뒤 덩이. bloom = 꽃 색 두 단(빛 받는 다발 위에만)."""
    r = p.r
    cy = bot - ry - 1
    if kind == "low":  # 옆으로 퍼진 관목
        ms = [(fx + k * rx * 0.36, cy + ry * (0.28 if abs(k) == 2 else (0.05 if k else -0.12)), 4 - abs(k), rx * 0.42, ry * (0.6 if abs(k) == 2 else 0.8)) for k in (-2, -1, 0, 1, 2)]
        ms += [(fx - rx * 0.24, cy + ry * 0.42, 9, rx * 0.36, ry * 0.5), (fx + rx * 0.3, cy + ry * 0.46, 8, rx * 0.36, ry * 0.46)]
        ms = [(a, b, c, min(d, a - 3, p.w - a - 3), e) for a, b, c, d, e in ms]
    elif kind == "upright":  # 위로 뻗은 관목
        ms = [(fx - rx * 0.34, cy - ry * 0.02, 2, rx * 0.5, ry * 0.7), (fx + rx * 0.36, cy + ry * 0.1, 1, rx * 0.48, ry * 0.66), (fx + rx * 0.02, cy - ry * 0.36, 0, rx * 0.5, ry * 0.62), (fx, cy + ry * 0.4, 8, rx * 0.56, ry * 0.5)]
    else:
        ms = ring(r, fx, cy, rx, ry, 6, ry * 0.58, a0=np.pi * 0.95, a1=np.pi * 2.05) + [(fx - rx * 0.28, cy + ry * 0.36, 8, ry * 0.62, ry * 0.5), (fx + rx * 0.36, cy + ry * 0.42, 7, ry * 0.6, ry * 0.48)]
    foliage(p, [(fx, cy + 1, -8, rx * 0.8, ry * 0.8)], leaf, size, dark=2.0, holes=sparse)
    for i in range(7):
        a = -np.pi / 2 + (i - 3) * 0.27
        tube(p, curve(r, fx + (i - 3) * 2.2, bot, a, ry * 1.25, 0.2, 8), 2.4, 1.0, bark, 0.4 if i > 3 else 0.0, ridge=0)
    foliage(p, ms, leaf, size, under=(cy + ry * 0.3, cy + ry), holes=sparse)
    if bloom is not None:
        got = 0
        for _ in range(400):
            a, d = r.uniform(0, 6.283), np.sqrt(r.random()) * 0.9
            x, y = int(fx + np.cos(a) * d * rx), int(cy + np.sin(a) * d * ry)
            if 2 < x < p.w - 3 and 2 < y < p.h - 3 and p.a[y, x] > 200 and p.c[y, x].sum() > 230 and got < 16:
                got += 1
                for ox, oy, c in ((0, -1, 1), (-1, 0, 1), (1, 0, 0), (0, 1, 0), (0, 0, 2)):
                    p.dot(x + ox, y + oy, bloom[c])


def litter(p, fx, y, half, pal, n=16):
    """밑동 둘레 낙엽(가운데가 촘촘)."""
    r = p.r
    for _ in range(n):
        u = r.normal(0, 0.45)
        x, yy = fx + u * half, y + r.uniform(-2, 4) * (1 - min(abs(u), 1) * 0.5)
        if p.a[int(np.clip(yy, 0, p.h - 1)), int(np.clip(x, 0, p.w - 1))] < 200:
            c = pal[int(r.integers(3, 6))]
            p.dot(x, yy, c)
            p.dot(x + 1, yy, c)


# ---------- 이끼·덩굴·눈 ----------

def moss_cap(p, pal, amount=0.45, seed=0, mask=None, drip=3):
    """이미 그린 덩이(바위·통나무·그루터기) 윗면을 덮는 이끼: 위에서부터 두께를 재고, 가장자리는 조각조각 흘러내린다."""
    h, w = p.h, p.w
    r = np.random.default_rng(seed)
    solid = p.a > 200 if mask is None else mask
    dep = np.zeros((h, w))
    for y in range(1, h):
        dep[y] = np.where(solid[y], dep[y - 1] + 1, 0)
    n, fine = vnoise(r, w, h, 7), vnoise(r, w, h, 2.6)
    tall = max(1.0, dep.max())
    lim = tall * amount * (0.75 + 0.75 * n) + fine * drip
    m = solid & (dep > 0) & (dep < lim)
    src = p.c.astype(float).sum(-1)
    mid = np.median(src[solid]) if solid.any() else 1
    for y, x in zip(*np.nonzero(m)):
        f = dep[y, x] / max(lim[y, x], 1)
        lv = 4.5 - f * 2.8 + np.clip((src[y, x] - mid) / 110.0, -1, 1) + fine[y, x] * 1.3
        if y + 1 < h and solid[y + 1, x] and not m[y + 1, x]:
            lv = 1.0  # 이끼 두께가 드리운 그늘
        p.c[y, x] = pal[int(np.clip(round(lv), 0, 7))]


def snow_cap(p, snow, k=0.5, seed=0):
    """잎 위의 눈: 둘레보다 밝은 도트(다발·가지의 윗면)에 쌓인다 — 빛 쪽만이 아니라 나무 전체에. 아랫면은 잎이 보인다."""
    s = p.a > 200
    red = p.c[..., 0].astype(int) > p.c[..., 1].astype(int) + 6  # 줄기는 뺀다
    m = s & ~red
    l = p.c.astype(float).sum(-1) * m

    def box(a, q):
        o = np.zeros_like(a)
        for dy in range(-q, q + 1):
            for dx in range(-q, q + 1):
                o += np.roll(np.roll(a, dy, 0), dx, 1)
        return o
    near = box(l, 1) / np.maximum(box(m.astype(float), 1), 1)
    far = box(l, 5) / np.maximum(box(m.astype(float), 5), 1)
    up = near / np.maximum(far, 1)
    n = vnoise(np.random.default_rng(seed), p.w, p.h, 8)
    cut = np.quantile(up[m], 1 - k)
    edge = m & ~np.roll(s, 1, 0)
    hit = m & ((up + n * 0.05 > cut) | edge)
    bright = np.quantile(far[m], 0.95)
    for y, x in zip(*np.nonzero(hit)):
        lv = 2.6 + 3.2 * far[y, x] / bright + (0.8 if edge[y, x] else 0) - (1.6 if y + 1 < p.h and m[y + 1, x] and not hit[y + 1, x] else 0)
        p.c[y, x] = snow[int(np.clip(round(lv), 0, 6))]


def sprig(p, x, y, lv, pal, s=1):
    """담쟁이 잎 한 장(다섯 도트 하트): 위가 밝고 밑이 어둡다."""
    k = int(np.clip(round(lv), 1, 6))
    for ox, oy, d in ((-1, 0, 1), (0, 0, 0), (1, 0, 0), (0, 1, -1), (-1, -1, 1), (1, -1, 0)) + (((0, 2, -1), (-2, 0, 1), (2, 0, -1)) if s > 1 else ()):
        p.dot(x + ox, y + oy, pal[int(np.clip(k + d, 0, 7))])


def vine(p, x, y0, y1, pal, stem, dens=1.0, sway=2.5, big=False, ph=0.0):
    """위에서 늘어진 덩굴 하나: 줄기 + 양쪽으로 어긋난 잎, 끝으로 갈수록 성기고 밝다."""
    r = p.r
    a, b = r.uniform(0, 6.28), r.uniform(0.05, 0.1)
    n = int(y1 - y0)
    side = 1
    for i in range(n):
        t = i / max(n - 1, 1)
        cx = x + np.sin(a + i * b) * sway * t + ph * t * t * 4
        p.dot(round(cx), y0 + i, stem[2 if t < 0.6 else 3])
        if t < 0.5:
            p.dot(round(cx) + 1, y0 + i, stem[1])
        if i % (4 if big else 3) == 1 and r.random() < dens * (1.1 - t * 0.3):
            side = -side
            for sd in ((-1, 1) if big and t < 0.55 else (side,)):  # 위는 양쪽으로 무성, 끝은 한 장씩
                sprig(p, round(cx + sd * r.uniform(1.5, 3.2)), y0 + i + int(r.integers(-1, 2)), 3.2 - sd * 0.9 + t * 1.4, pal, 2 if big and t < 0.8 else 1)
