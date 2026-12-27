"""먹선 화풍 입체 소품(2026-12-27) — 바위·통나무를 붓질이 아니라 진짜 입체로 그린다.

사용자 지적: 바위는 면이 얼룩뿐이라 납작하고, 통나무는 뒤집히면 오른쪽 끝이 칼로 자른 듯 수직으로 끝났다.
세계 좌표 x = 오른쪽, y = 보는 쪽, z = 위. 카메라는 위에서 PITCH만큼 내려다본다(그림 속 땅은 눌리고 높이는 선다).
  바위  = 반공간 여럿의 겹침(깎인 다면체) — 화소마다 광선과 만나는 면을 구하므로 면·모서리·앞뒤 가림이 정확하다.
  통나무 = 거리 함수 따라가기 — 끝이 굵기대로 둥글게 가려지고, 부러진 끝은 들쭉날쭉, 벤 끝은 나이테.
그림자도 같은 입체에서 땅으로 던진다. 해는 왼쪽 위 앞(ink 그림 전체와 같다)."""
import numpy as np

PITCH = np.radians(43.0)
SP, CP = np.sin(PITCH), np.cos(PITCH)
VIEW = np.array([0.0, -CP, -SP])
SUN = np.array([-0.62, 0.30, 0.72]) / np.linalg.norm([-0.62, 0.30, 0.72])


def rays(p, fx, fy):
    """화소마다 (땅 원점 = 발 자리) 광선 시작점"""
    yy, xx = np.mgrid[0:p.h, 0:p.w].astype(float)
    sx, sy = xx + 0.5 - fx, yy + 0.5 - fy
    return np.dstack([sx, sy * SP, -sy * CP])


def ground(p, fx, fy):
    yy, xx = np.mgrid[0:p.h, 0:p.w].astype(float)
    return np.dstack([xx + 0.5 - fx, (yy + 0.5 - fy) / SP, np.zeros_like(xx)])


# ── 바위 ─────────────────────────────

class Rock:
    """깎인 바위 한 덩이: at (x, y), 반지름 r, 높이 h, z0 = 얹힌 높이(무더기), box = 다듬은 돌·벽돌."""

    def __init__(self, at, r, h, seed, planes=13, squash=0.8, z0=0.0, box=False):
        g = np.random.default_rng(seed)
        n = g.normal(0, 1, (planes, 3))
        n[:, 2] = np.abs(n[:, 2]) * 0.8 + 0.1
        # 둘레를 고르게 두르는 옆면 + 기울어진 넓은 윗면: 상자도 공도 아닌 돌
        m = 6 + int(g.integers(0, 3))
        a0 = g.uniform(0, 6.28)
        side = np.array([[np.cos(a0 + i * 6.283 / m + g.normal(0, 0.16)), np.sin(a0 + i * 6.283 / m + g.normal(0, 0.16)), g.uniform(0.05, 0.42)] for i in range(m)])
        top = np.array([[g.normal(-0.12, 0.16), g.normal(0.14, 0.16), 1.0]])
        n = np.vstack([side, top, n])
        if box:  # 상자 여섯 면 + 깨진 귀퉁이
            y = g.uniform(0, 3.14)
            tl = g.normal(0, 0.16, 2)
            ca, sa = np.cos(y), np.sin(y)
            n = np.array([[ca, sa, tl[0]], [-ca, -sa, 0.1], [-sa, ca, tl[1]], [sa, -ca, 0.1], [ca * 0.7, sa, 0.8], [-sa, -ca, 0.9], [tl[0], tl[1], 1.0]])
            m = 6
        n /= np.linalg.norm(n, axis=1)[:, None]
        ax = np.array([r, r * squash, h * 0.62])
        c = np.sqrt(((n * ax) ** 2).sum(1)) * g.uniform(0.84, 1.0, len(n))
        c[m] = h * 0.62 * g.uniform(0.80, 0.94)
        ctr = np.array([at[0], at[1], z0 + h * 0.38])
        self.n = np.vstack([n, [[0, 0, -1.0]]])
        self.c = np.append(c + n @ ctr, -z0)
        self.h = z0 + h
        self.seed = seed

    def hit(self, o, d):
        nd = self.n @ d
        no = o @ self.n.T
        with np.errstate(divide="ignore", invalid="ignore"):
            t = (self.c - no) / nd
        ent = np.where(nd < -1e-9, t, -1e9)
        ext = np.where(nd > 1e-9, t, 1e9)
        f = ent.argmax(-1)
        te = ent.max(-1)
        ok = (te < ext.min(-1)) & ~(((np.abs(nd) <= 1e-9) & (no > self.c)).any(-1))
        return np.where(ok, te, 1e9), f


def vnoise3(q, seed, cell):
    """세계 위치 잡음(0~1) — 면이 달라도 이어진다"""
    g = np.random.default_rng(seed)
    tab = g.random((17, 17, 17))
    u = q / cell + 100.0
    i = np.floor(u).astype(int)
    f = u - i
    f = f * f * (3 - 2 * f)
    out = 0
    for a in (0, 1):
        for b in (0, 1):
            for c in (0, 1):
                w = (f[..., 0] if a else 1 - f[..., 0]) * (f[..., 1] if b else 1 - f[..., 1]) * (f[..., 2] if c else 1 - f[..., 2])
                out = out + w * tab[(i[..., 0] + a) % 17, (i[..., 1] + b) % 17, (i[..., 2] + c) % 17]
    return out


def rocks(p, fx, fy, list_, pal, seed, moss=0.0, moss_pal=None):
    """바위 무리를 그린다(앞뒤 가림·서로 드리운 그늘·땅 그림자까지). 돌려주는 값 = 그려진 자리"""
    o = rays(p, fx, fy)
    best = np.full((p.h, p.w), 1e8)
    who = np.full((p.h, p.w), -1)
    face = np.zeros((p.h, p.w), int)
    for i, k in enumerate(list_):
        t, f = k.hit(o, VIEW)
        m = t < best
        best, who, face = np.where(m, t, best), np.where(m, i, who), np.where(m, f, face)
    on = who >= 0
    q = o + best[..., None] * VIEW
    N = np.zeros_like(q)
    H = np.ones((p.h, p.w))
    for i, k in enumerate(list_):
        N[who == i] = k.n[face[who == i]]
        H[who == i] = k.h
    lam = N @ SUN
    shadow = np.zeros_like(on)
    for i, k in enumerate(list_):
        t, _ = k.hit(q + N * 0.4, SUN)
        shadow |= on & (_exit(k, q + N * 0.4) > 0.3) & (t < 1e8) & (who != i)
    big, fine = vnoise3(q, seed, 7.0), vnoise3(q, seed + 1, 1.7)
    lv = 1.35 + np.clip(lam, -0.35, 1) * 4.7 + (big - 0.5) * 1.3 + (fine > 0.80) * 0.8 - (fine < 0.17) * 0.9
    lv = np.where(shadow, np.minimum(lv, 1.9) - 0.5, lv)
    lv -= np.clip(1 - q[..., 2] / np.maximum(H * 0.24, 1.5), 0, 1) * 1.5  # 땅에 닿는 밑동
    # 금: 큰 면을 가르는 가는 틈
    crack = np.abs(vnoise3(q * np.array([1, 1, 0.55]), seed + 2, 8.5) - 0.5) < 0.022
    lv = np.where(crack & (H > 9), lv - 1.7, lv)
    key = who * 100 + face
    def sh(a, dy, dx):
        return np.roll(np.roll(a, dy, 0), dx, 1)
    for dy, dx in ((0, 1), (1, 0)):  # 위·왼쪽 이웃과 면이 다르다 = 모서리
        nb, nw, nl = sh(key, dy, dx), sh(who, dy, dx), sh(lam, dy, dx)
        e = on & (nw >= 0) & (nb != key)
        same = e & (nw == who)
        lv = np.where(same & (nl > lam + 0.12), lv + 0.0, lv)
        lv = np.where(same & (lam > nl + 0.05), lv + 0.9, lv)
        lv = np.where(e & (nw != who), np.minimum(lv, 1.0), lv)  # 돌과 돌 사이 틈
    for dy, dx in ((0, -1), (-1, 0)):  # 밝은 면의 끝선: 날이 선다
        nb, nw, nl = sh(key, dy, dx), sh(who, dy, dx), sh(lam, dy, dx)
        lv = np.where(on & (nw == who) & (nb != key) & (lam > nl + 0.12), np.maximum(lv, 3.2) + 1.0, lv)
    lv = np.clip(np.round(lv), 0, len(pal) - 1).astype(int)
    col = pal[lv]
    if moss > 0 and moss_pal is not None:  # 이끼: 위를 보는 면에 도톰하게, 가장자리는 흘러내린다
        n2 = vnoise3(q, seed + 5, 5.0) * 0.6 + vnoise3(q, seed + 6, 2.0) * 0.4
        want = N[..., 2] * 0.62 + np.clip(q[..., 2] / np.maximum(H, 1), 0, 1) * 0.55 + (n2 - 0.5) * 0.9
        m = on & (want > 1.12 - moss * 0.62)
        under = m & ~sh(m, -1, 0)
        ml = 3.6 + np.clip(lam, -0.3, 1) * 2.6 + (vnoise3(q, seed + 7, 1.4) - 0.5) * 3.2 - shadow * 2.0 - under * 2.2
        ml = np.where(m & ~sh(m, 1, 0), ml + 1.0, ml)
        col = np.where(m[..., None], moss_pal[np.clip(np.round(ml), 0, len(moss_pal) - 1).astype(int)], col)
        drip = on & ~m & sh(m, 1, 0)
        col = np.where(drip[..., None], pal[np.clip(lv - 2, 0, len(pal) - 1)], col)
    g = ground(p, fx, fy)
    cast = np.zeros_like(on)
    for k in list_:
        cast |= _exit(k, g) > 0.2
    _stamp(p, on, col, cast)
    return on


def _exit(k, o):
    """점에서 해 쪽으로 가다 이 바위를 지나는 길이(0 이하 = 안 지남)"""
    nd = k.n @ SUN
    t = (k.c - o @ k.n.T) / np.where(np.abs(nd) < 1e-9, 1e-9, nd)
    ent = np.where(nd < 0, t, -1e9).max(-1)
    ext = np.where(nd > 0, t, 1e9).min(-1)
    return np.where(ext > np.maximum(ent, 0), ext - np.maximum(ent, 0), 0)


def _stamp(p, on, col, cast):
    sh = cast & ~on & (p.a == 0)
    p.c[sh] = (22, 24, 18)
    p.a[sh] = 95
    p.c[on] = col[on]
    p.a[on] = 255


# ── 통나무 ─────────────────────────────

def trunk(p, fx, fy, length, rad, yaw, seed, bark, cut, moss=0.0, moss_pal=None, hollow=False, cx=0.0):
    """쓰러진 통나무: 앞쪽(오른쪽) 끝은 벤 자리, 뒤쪽(왼쪽) 끝은 부러진 자리. yaw = 보는 쪽으로 트는 각(라디안)."""
    g = np.random.default_rng(seed)
    ax = np.array([np.cos(yaw), np.sin(yaw), 0.0])
    sd = np.array([-np.sin(yaw), np.cos(yaw), 0.0])
    ctr = np.array([cx, 0.0, rad * 0.92])
    ph = g.uniform(0, 6.28, 6)
    half = length / 2
    stubs = [(half * g.uniform(0.05, 0.4), g.uniform(-0.9, -0.2), rad * 0.95, rad * 0.30), (-half * g.uniform(0.25, 0.55), g.uniform(0.2, 1.0), rad * 0.7, rad * 0.24)]

    def local(q):
        d = q - ctr
        s = d @ ax
        return s, d @ sd, d[..., 2]

    def radius(s, th):
        taper = 1.0 - 0.10 * s / half
        return rad * taper * (1 + 0.035 * np.sin(3 * th + ph[0] + s * 0.05) + 0.03 * np.sin(s * 0.16 + ph[1])) + 0.45 * np.abs(np.sin(th * 7 + ph[2] + np.sin(s * 0.21 + ph[3]) * 0.8))

    def jag(th):  # 부러진 끝: 결 따라 삐죽삐죽
        return -half + 2.6 + 2.6 * np.sin(th * 2 + ph[4]) + 1.7 * np.sin(th * 5 + ph[5]) + 1.0 * np.sin(th * 11)

    def sdf(q):
        s, a, b = local(q)
        th = np.arctan2(b, a)
        rr = np.hypot(a, b)
        d = np.maximum(rr - radius(np.clip(s, -half, half), th), np.maximum(s - half, jag(th) - s))
        for s0, t0, ln, r0 in stubs:
            u = np.array([np.sin(t0) * 0.8, np.cos(t0)])  # (옆, 위)로 뻗는 부러진 가지
            along = (a * u[0] + b * u[1])
            perp = np.hypot(s - s0 - (along - rad) * 0.5, a * u[1] - b * u[0])
            d = np.minimum(d, np.maximum(perp - r0 * (1.15 - 0.03 * along), along - rad - ln))
        return d * 0.62

    def march(o, d, far, start=0.0):
        t = np.full(o.shape[:2], start)
        for _ in range(110):
            t = np.minimum(t + sdf(o + t[..., None] * d), far)
        return t

    o = rays(p, fx, fy) - VIEW * 70
    t = march(o, VIEW, 160.0)
    on = t < 159
    q = o + t[..., None] * VIEW
    on &= q[..., 2] > -0.4
    e = 0.25
    N = np.dstack([sdf(q + np.eye(3)[i] * e) - sdf(q - np.eye(3)[i] * e) for i in range(3)])
    N /= np.maximum(np.linalg.norm(N, axis=2), 1e-9)[..., None]
    s, a, b = local(q)
    th, rr = np.arctan2(b, a), np.hypot(a, b)
    face = on & (s > half - 0.45) & (rr < radius(s, th) + 0.2)
    lam = N @ SUN
    shadow = on & (march(q + N * 1.2, SUN, 60.0) < 59)
    grain = np.sin(th * 15 + np.sin(s * 0.17 + ph[3]) * 1.6 + ph[2]) * 0.8 + (vnoise3(np.dstack([s * 0.35, th * 6, b * 0]), seed, 1.6) - 0.5) * 2.4
    lv = 1.5 + np.clip(lam, -0.4, 1) * 4.0 + grain * 0.95 - np.clip(1 - q[..., 2] / 3.0, 0, 1) * 1.6
    plate = np.abs(np.sin(s * 0.42 + np.floor(th * 3.2) * 1.9)) < 0.12  # 껍질이 가로로 끊긴 자리
    lv = np.where(plate, lv - 1.1, lv)
    lv = np.where(shadow, lv - 1.3, lv)
    col = bark[np.clip(np.round(lv), 0, len(bark) - 1).astype(int)]
    k = rr / np.maximum(radius(s, th), 1)
    ring = (np.sin(k * 17 + np.sin(th * 2 + ph[0]) * 0.7) > 0.15).astype(int)
    fc = 3 + ring - (k > 0.62) * 0 - (N[..., 1] < 0.2) * 0
    fc = np.where(np.abs(np.sin(th * 1.5 + ph[1])) < 0.10 * k + 0.02, 1, fc)  # 말라 갈라진 금
    fc = np.where(b < -rad * 0.55, fc - 1, fc)
    fcol = cut[np.clip(fc, 0, len(cut) - 1)]
    col = np.where(face[..., None], fcol, col)
    col = np.where((face & (k > 0.83))[..., None], bark[1], col)
    if hollow:
        inner = face & (k < 0.70)
        glow = np.clip(np.round(1.2 + (b / rad) * -1.6), 0, 2).astype(int)
        col = np.where(inner[..., None], bark[np.where(k > 0.52, glow, 0)], col)
    if moss > 0 and moss_pal is not None:
        n2 = vnoise3(q, seed + 5, 5.0) * 0.65 + vnoise3(q, seed + 6, 2.0) * 0.35
        m = on & ~face & (N[..., 2] * 0.8 + (n2 - 0.5) * 1.5 > 1.0 - moss * 0.75)
        ml = 3.2 + np.clip(lam, -0.3, 1) * 2.8 + (vnoise3(q, seed + 7, 1.4) - 0.5) * 3.0 - shadow * 1.5
        ml = np.where(m & ~np.roll(m, -1, 0), ml - 2.0, ml)
        col = np.where(m[..., None], moss_pal[np.clip(np.round(ml), 0, len(moss_pal) - 1).astype(int)], col)
    cast = march(ground(p, fx, fy) + SUN * 0.05, SUN, 60.0) < 59
    _stamp(p, on, col, cast)
    return on
