# 또렷한 도트 축소(2026-12-22 — 사용자: 뭉개진 픽셀). pixelize_kit.py가 서 있는 소품에 쓴다.
# 전에는 흐림(쿠와하라) + 2×2 평균 + 시트 하나에 40색이라 돌 사이 골·널 틈·통 테 같은 안쪽 선이 이웃 색과 섞여 사라지고 가장자리가 번졌다.
#   1) 넓은 흐림과의 차로 형태(골·모서리)를 조금 세운다
#   2) 2×2에서 평균 대신 **한 화소를 고른다**: 골(둘레보다 뚜렷이 어두운 화소가 둘 이상)이면 어두운 쪽, 빛 모서리면 밝은 쪽, 아니면 가운데 값
#   3) 그림(에셋)마다 제 팔레트 — 색 수가 적어 면이 또렷하다
#   4) 외톨이 점을 지우고, 바깥 테는 검정 대신 제 색을 한 단계 어둡게(해 반대쪽만 더 짙게)
import numpy as np

COLORS = 18
RIM = 0.8       # 바깥 테 밝기(제 색 대비)
CREASE_L = 0.33  # 골은 이보다 어둡게 내려가지 않는다(검은 실선 금지)


def _blur(a, r):
    for ax in (0, 1):
        for _ in range(2):
            p = np.concatenate([np.repeat(a.take([0], ax), r, ax), a, np.repeat(a.take([-1], ax), r, ax)], ax)
            c = np.cumsum(np.concatenate([np.zeros_like(p.take([0], ax)), p], ax), ax)
            n = a.shape[ax]
            a = (c.take(range(2 * r + 1, 2 * r + 1 + n), ax) - c.take(range(0, n), ax)) / (2 * r + 1)
    return a


def shrink(P, img, shadow_a):
    """원본 조각(float RGBA) → 반 크기 (Oklab, 불투명, 알파)"""
    h, w = img.shape[0] // 2 * 2, img.shape[1] // 2 * 2
    img = img[:h, :w]
    a = img[..., 3]
    lab = P.oklab(img[..., :3].reshape(-1, 3)).reshape(h, w, 3)
    m = (a > 0.6).astype(float)
    mb = _blur(m, 3)
    base = _blur(lab[..., 0] * m, 3) / np.maximum(mb, 1e-3)
    dl = lab[..., 0] - base
    lab[..., 0] = np.clip(base + dl * 1.15, 0, 1)

    def blk(v):
        return v.reshape(h // 2, 2, w // 2, 2, -1).transpose(0, 2, 1, 3, 4).reshape(h // 2, w // 2, 4, -1)

    L4, M4, D4 = blk(lab), blk(m)[..., 0] > 0.5, blk(dl)[..., 0]
    A4 = blk(a)[..., 0]
    l = np.where(M4, L4[..., 0], np.nan)
    n = M4.sum(-1)
    dark = ((D4 < -0.055) & M4).sum(-1)
    lit = ((D4 > 0.05) & M4).sum(-1)
    order = np.argsort(np.where(M4, l, 9.0), -1)  # 어두운 것부터, 빈 화소는 뒤
    k = np.where(dark >= 2, 0, np.where(lit >= 2, np.maximum(n - 1, 0), np.maximum(n - 1, 0) // 2))
    pick = np.take_along_axis(order, k[..., None], -1)
    out = np.take_along_axis(L4, pick[..., None], 2)[:, :, 0]
    solid = n >= 2
    am = A4.mean(-1)
    alpha = np.where(solid, 1.0, np.where(am > 0.12, shadow_a, 0.0))
    return out, solid, alpha


def palette(P, labs, seed, k=COLORS):
    P.rng = np.random.default_rng(seed)  # 그림마다 정해진 씨 — 다시 구워도 같은 색
    return P.kmeans(np.concatenate(labs), k)


def _shift(a, dy, dx, fill):
    r = np.full_like(a, fill)
    h, w = a.shape[:2]
    r[max(dy, 0):h + min(dy, 0), max(dx, 0):w + min(dx, 0)] = a[max(-dy, 0):h + min(-dy, 0), max(-dx, 0):w + min(-dx, 0)]
    return r


def finish(P, lab, solid, C):
    """팔레트 → 외톨이 점 → 골·테 색. 돌려주는 값 = sRGB"""
    h, w = solid.shape
    idx = P.nearest(lab.reshape(-1, 3), C).reshape(h, w)
    idx = P.cleanup(idx, solid.astype(float), False)
    out = C[idx].copy()
    nb = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    # 구운 검은 테두리(두께 1~2도트): 안쪽 색으로 메운 뒤 맨 바깥 한 겹만 한 단계 어둡게
    edge = np.zeros_like(solid)
    front = ~solid
    for _ in range(2):
        t = np.zeros_like(solid)
        for d in nb:
            t |= _shift(front, *d, True)
        new = solid & ~edge & t & (out[..., 0] < 0.33)
        edge |= new
        front = front | new
    inner = solid & ~edge
    acc, cnt = np.zeros_like(out), np.zeros((h, w))
    for r in (1, 2):
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                if max(abs(dy), abs(dx)) == r:
                    m = _shift(inner, dy, dx, False)
                    acc += _shift(out, dy, dx, 0.0) * m[..., None]
                    cnt += m
        if edge.any() and (cnt[edge] > 0).all():
            break
    ok = edge & (cnt > 0)
    out[ok] = acc[ok] / cnt[ok][:, None]
    low = np.zeros_like(solid)
    for d in ((-1, 0), (0, -1)):  # 아래·오른쪽이 빈 화소 = 해 반대쪽 테
        low |= _shift(~solid, *d, True)
    rim = ok & low
    out[rim, 0] *= RIM
    # 넓게 검은 곳(우물 속·아궁이)은 검은 채로, 밝은 면 사이 가는 골만 들어 올린다
    around = _blur(np.where(solid, out[..., 0], 0.0), 2) / np.maximum(_blur(solid.astype(float), 2), 1e-3)
    dk = inner & (around > 0.27) & (out[..., 0] < CREASE_L)
    out[dk, 0] = CREASE_L - (CREASE_L - out[dk, 0]) * 0.45
    out[dk, 1:] *= 0.8
    # 메운 색은 평균이라 팔레트 밖 — 다시 팔레트(+ 어두운 테 색)로
    C2 = np.concatenate([C, C * np.array([RIM, 1, 1])])
    out[ok] = C2[P.nearest(out[ok], C2)] if ok.any() else out[ok]
    return np.clip(P.from_oklab(out.reshape(-1, 3)).reshape(h, w, 3), 0, 1)
