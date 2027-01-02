"""상록수 그리개(2026-12-24 — 사용자: 상록수가 평면). make_ink_flora.py가 쓴다(소나무·전나무만 — 활엽수는 ink_tree.py 그대로).

가지마다 솔잎 덩이를 높이판에 얹어 진짜 앞뒤를 만들고 빛을 계산한 뒤 바늘잎으로 끊는다.
- 카메라가 위에서 내려다보므로 높은 층이 앞이다: 위 층이 아래 층 안쪽을 덮고 그 밑에 그늘을 드리운다.
- 앞으로 뻗은 가지는 화면 아래로 내려오고, 뒤로 뻗은 가지는 위 층 뒤로 숨는다 — 납작한 톱니가 아니라 둘레가 있는 원뿔.
- 밝기 = 나무 전체의 면(왼 위 → 오른 아래)이 가장 세고, 그다음 가지, 마지막이 솔잎.
"""
import numpy as np

LIGHT = np.array([-0.58, -0.60, 0.55])
LIGHT = LIGHT / np.linalg.norm(LIGHT)


def _blur(a, k):
    for _ in range(2):
        for ax in (0, 1):
            b = np.moveaxis(a, ax, 0)
            c = np.cumsum(np.concatenate([np.repeat(b[:1], k + 1, 0), b, np.repeat(b[-1:], k, 0)]), 0)
            a = np.moveaxis((c[2 * k + 1:] - c[:-2 * k - 1]) / (2 * k + 1), 0, ax)
    return a


def tidy(p, on, pal, rounds=3):
    """잎 결 묶기(2027-01-02, 참고 글 06 고아 픽셀): 위아래왼오른쪽 어디에도 같은 색 이웃이 없는 도트를 둘레에서 가장 흔한 색으로.
    잎 끝(바깥 둘레)은 그대로 둔다."""
    lum = pal.astype(float) @ np.array([0.3, 0.59, 0.11])
    idx = np.full(on.shape, -1)
    for k in range(len(pal)):
        idx[on & (p.c == pal[k]).all(-1)] = k
    for _ in range(rounds):
        q = np.pad(idx, 1, constant_values=-1)
        near = [q[1 + dy:q.shape[0] - 1 + dy, 1 + dx:q.shape[1] - 1 + dx] for dy, dx in ((0, 1), (1, 0), (0, -1), (-1, 0), (1, 1), (1, -1), (-1, 1), (-1, -1))]
        same = sum((n == idx).astype(int) for n in near[:4])
        votes = np.stack([sum((n == k).astype(int) * (2 if i < 4 else 1) for i, n in enumerate(near)) for k in range(len(pal))], -1)
        lone = (idx >= 0) & (same == 0) & (votes.sum(-1) >= 6)
        idx[lone] = votes.argmax(-1)[lone]
    m = idx >= 0
    p.c[m] = pal[idx[m]]


def volume(p, balls, pal, base=3.1, gain=1.0, needle=4.0, sp=2.0, floor=0.0, wide=0, own=0.42):
    """balls = [(x, y, z, rx, ry, 솔잎 방향, 전체 면 노멀(3), 단 더하기)]. 높이판 → 빛·그늘 → 솔잎."""
    r, h, w = p.r, p.h, p.w
    yy, xx = np.mgrid[0:h, 0:w] + 0.5
    z = np.full((h, w), -1e3)
    n0, n1 = np.zeros((h, w, 3)), np.zeros((h, w, 3))
    ang, add = np.zeros((h, w)), np.zeros((h, w))
    for bx, by, bz, rx, ry, a, nn, i in balls:
        y0, y1, x0, x1 = max(0, int(by - ry) - 1), min(h, int(by + ry) + 2), max(0, int(bx - rx) - 1), min(w, int(bx + rx) + 2)
        if y1 <= y0 or x1 <= x0:
            continue
        s = np.s_[y0:y1, x0:x1]
        nx, ny = (xx[s] - bx) / rx, (yy[s] - by) / ry
        q = 1 - nx * nx - ny * ny
        nz = np.sqrt(np.clip(q, 0, 1))
        zz = bz + nz * min(rx, ry)
        m = (q > 0) & (zz > z[s])
        z[s][m] = zz[m]
        n1[s][m] = np.stack([nx, ny, nz], -1)[m]
        n0[s][m] = nn
        ang[s][m] = a
        add[s][m] = i
    solid = z > -900
    if not solid.any():
        return
    before = p.c.copy(), p.a.copy()
    lit = (n0 @ LIGHT) * 0.62 + (n1 @ LIGHT) * own
    flat = np.hypot(LIGHT[0], LIGHT[1])
    ux, uy, rise = LIGHT[0] / flat, LIGHT[1] / flat, 0.55
    cast = np.zeros((h, w))
    for k in (2, 3, 5, 7, 9, 12):
        ox, oy = int(round(ux * k)), int(round(uy * k))
        sh = np.full((h, w), -1e3)
        ys0, ys1, xs0, xs1 = max(0, -oy), min(h, h - oy), max(0, -ox), min(w, w - ox)
        sh[ys0:ys1, xs0:xs1] = z[ys0 + oy:ys1 + oy, xs0 + ox:xs1 + ox]
        cast = np.maximum(cast, np.clip((sh - z - k * rise) / 5.0, 0, 1))
    zf = np.where(solid, z, z[solid].min())
    low = np.clip((_blur(zf, 2) - zf) / 3.0, 0, 1)
    v = base + (lit - 0.42) * 5.4 * gain - cast * 1.9 - low * 1.1 + add
    v = np.where(v < 1.6, 1.6 - (1.6 - v) * 0.5, v)  # 깊은 그늘도 한 색으로 뭉개지 않게
    core = solid & (_blur(solid.astype(float), 1) > 0.93)
    p.c[core] = pal[np.clip(np.round(v - 0.8), 0, 7).astype(int)[core]]
    p.a[core] = 255
    pts = []
    for gy in np.arange(0, h, sp * 0.8):
        for gx in np.arange(r.uniform(0, sp), w, sp):
            x, y = gx + r.uniform(-0.6, 0.6), gy + r.uniform(-0.5, 0.5)
            xi, yi = int(np.clip(x, 0, w - 1)), int(np.clip(y, 0, h - 1))
            if solid[yi, xi]:
                pts.append((z[yi, xi], x, y, xi, yi))
    pts.sort()
    for _, x, y, xi, yi in pts:  # 바늘잎 한 술 = 한 색, 끝만 한 단
        a = ang[yi, xi] + r.uniform(-0.45, 0.45)
        t = v[yi, xi] + r.uniform(-0.2, 0.2)
        ln = needle * r.uniform(0.75, 1.15)
        n = int(ln) + 1
        for k in range(n):
            f = k / max(n - 1, 1)
            c = t + (0.6 if f > 0.6 and t > 3.4 else 0.0)
            qx, qy = x + np.cos(a) * ln * f, y + np.sin(a) * ln * f
            col = pal[int(np.clip(round(c), int(floor), 7))]
            p.dot(round(qx), round(qy), col)
            if wide:  # 넓은 잎(활엽수 — ink_broad.py): 가운데가 두 도트, 밑변에 한 단 어두운 선 → 잎 한 장이 보인다
                up = -1 if np.cos(a) > 0 else 1  # 위쪽 옆
                sx, sy = -np.sin(a) * up, np.cos(a) * up
                if 0.1 < f < 0.8:
                    p.dot(round(qx + sx), round(qy + sy), col)
                if f > 0.15 and t > 2.0:
                    p.dot(round(qx - sx), round(qy - sy), pal[int(np.clip(round(c - 1.3), 0, 7))])
    tidy(p, (p.a != before[1]) | (p.c != before[0]).any(-1), pal)


def fir(p, fx, fy, half, leaf, bark, T):
    """전나무: 층마다 둘레로 뻗은 가지. T = ink_tree(줄기·뿌리 그리개)."""
    r = p.r
    T.roots(p, fx, fy, 8, bark)
    T.tube(p, [(fx, fy + 1), (fx + 0.6, fy * 0.5), (fx, 6)], 7.5, 1.6, bark, flare=0.4, shade_to=(fy * 0.8, fy * 0.97))
    tiers = max(5, int(round(fy / 20.0)))
    top, bot = 9.0, fy * 0.80
    balls = []
    for i in range(tiers):
        f = (i + 0.35) / (tiers - 0.35)
        y0 = top + (bot - top) * f ** 0.92
        rad = (half - 3) * (0.16 + 0.84 * f ** 0.9) * r.uniform(0.95, 1.05)
        th = 2.8 + 4.4 * f  # 가지 두께
        high = (fy - y0) * 0.55  # 높은 층일수록 카메라에 가깝다
        n = int(round(7 + 4 * f))
        a0 = r.uniform(0, 6.283)
        for j in range(n):
            th0 = a0 + j * 6.2832 / n + r.uniform(-0.16, 0.16)
            sx, cz = np.sin(th0), np.cos(th0)  # cz = 1: 보는 쪽
            ln = rad * r.uniform(0.86, 1.1)
            nn = np.array([sx * 0.86, -0.42 + 0.3 * max(cz, 0), 0.35 + 0.5 * cz])
            nn = nn / np.linalg.norm(nn)
            m = max(4, int(ln / 2.2))
            for k in range(m):
                q = (k + 0.6) / m
                rr = th * (0.62 + 0.75 * np.sin(min(q * 1.15 + 0.12, 1.0) * np.pi * 0.72)) * (1 - max(0.0, q - 0.72) * 2.0)
                x = fx + sx * ln * q
                dep = cz * ln * q
                drop = (7 + 10 * f) * q ** 1.4 - (q > 0.85) * 1.2
                y = y0 + drop + dep * 0.42
                a = np.arctan2(0.55 + 0.6 * max(cz, 0), sx * 1.25)
                balls.append((x, y, high + dep * 0.62 - drop * 0.3, rr * (1.0 + 0.25 * (1 - abs(sx))), rr * 0.82, a, nn, -1.5 + 2.1 * min(1.0, q * 1.25)))  # 안쪽은 위 층 그늘, 끝이 밝다
    for k in range(int(bot - top) // 3):  # 속: 줄기 둘레의 그늘진 잔가지(층 사이로 빈 줄기가 보이지 않게)
        y = top + 8 + k * 3.0
        g = (y - top) / (bot - top)
        balls.append((fx, y, (fy - y) * 0.55 - 3, 2.5 + (half - 3) * 0.3 * g, 3.4, np.pi / 2, np.array([0.1, -0.2, 0.9]), -1.6))
    # 꼭대기 순
    for k in range(9):
        for sx in (-0.5, 0.5):
            balls.append((fx + sx * (0.6 + k * 0.5), 3 + k * 1.9, fy * 0.62, 0.9 + k * 0.42, 1.8, np.pi / 2 - sx * 1.5, np.array([sx, -0.45, 0.75]), 0.3))
    volume(p, balls, leaf, base=3.1)
    for t in range(6):
        p.dot(fx, t, leaf[5 if t < 3 else 4])
    p.dot(fx - 1, 4, leaf[5])
    p.dot(fx + 1, 5, leaf[3])


def scots(p, fx, fy, leaf, bark, half, T):
    """소나무: 굽은 붉은 줄기 + 가지 끝의 도톰한 솔 방석(둥근 등·어두운 배). 뒤 방석 → 줄기 → 앞 방석."""
    r = p.r
    body = T.curve(r, fx, fy + 1, -np.pi / 2 + 0.05, fy * 0.84, 0.14)
    T.roots(p, fx, fy, 10, bark)
    cy, cr = fy * 0.33, half * 1.05
    # (dx, dy, 크기, 앞) — 위는 넓은 갓, 아래로 갈수록 성긴 곁가지
    plan = [(-0.34, 0.15, 0.95, 0), (0.42, 0.17, 0.95, 0), (-0.66, 0.36, 0.72, 0), (0.7, 0.42, 0.72, 0),
            (0.02, 0.09, 1.05, 1), (-0.52, 0.25, 0.95, 1), (0.52, 0.29, 0.95, 1), (-0.04, 0.25, 1.05, 1), (-0.24, 0.41, 0.82, 1), (0.36, 0.47, 0.76, 1), (-0.56, 0.53, 0.62, 1)]
    for front in (0, 1):
        balls = []
        for no, (dx, dy, s, fr) in enumerate(plan):
            if fr != front:
                continue
            x, y = fx + dx * half + r.uniform(-2, 2), fy * dy + 7
            i = int(np.clip(np.argmin(abs(body[:, 1] - (y + 12))), 1, len(body) - 2))
            b = body[i]
            q = np.array([b, ((b[0] + x) / 2, y + 10), (x, y + 3)])
            q = np.array([(1 - t) ** 2 * q[0] + 2 * t * (1 - t) * q[1] + t * t * q[2] for t in np.linspace(0, 1, 12)])
            T.tube(p, q, 4.4, 1.5, bark, 1.2 if not fr else 0.4, ridge=0.5)
            W, H = 21.0 * s, 10.5 * s
            zc = (fy - y) * 0.5 + fr * 10
            for k in range(int(15 * s) + 5):
                a, d = k * 2.39996 + no, np.sqrt((k + 0.4) / (int(15 * s) + 5)) * 0.9
                ux, uy = np.cos(a) * d, np.sin(a) * d
                dome = np.sqrt(1 - d * d)
                nn = np.array([ux * 0.75 + (x - fx) / cr * 0.45, uy * 0.8 + (y - cy) / cr * 0.35 - 0.12, dome * 0.7 + 0.18])
                nn = nn / np.linalg.norm(nn)
                rr = 5.6 * s * r.uniform(0.85, 1.12)
                balls.append((x + ux * W * 0.8, y + uy * H * 0.72, zc + dome * 9 * s + uy * 3, rr, rr * 0.8, np.arctan2(uy * 0.9 - 0.25, ux + 0.01), nn, 0.0))
        volume(p, balls, leaf, base=1.7 if not front else 2.9, gain=0.6 if not front else 1.0, needle=3.6)
        if not front:
            T.tube(p, body, 11, 4.0, bark, flare=0.45, shade_to=(fy * 0.42, fy * 0.6))
            T.knot(p, body[7][0] + 1, body[7][1], bark, 2.0)
