# 던전 에셋 키트 → 도트 그림 변환(assets/dungeon_kit/*.webp → assets/pixel_kit/*.webp).
# 1칸 64px 그림을 1칸 32도트로: 조각(kit.json frames)마다
#   1) 쿠와하라 필터(경계는 살리고 붓 터치·작은 점을 넓은 색 덩어리로)
#   2) 2×2 평균으로 반 크기(미리 곱한 알파) → 알파는 반 넘으면 불투명, 옅은 어두운 반투명(드리운 그림자)은
#      그림자 한 단계(SHADOW_A), 나머지는 투명(가장자리 반투명 없음)
#   3) 살짝 색 다듬기(채도 조금 올리고 어두운 쪽은 푸르게·밝은 쪽은 따뜻하게)
#   4) 시트마다 k-평균(Oklab) 팔레트로 색 줄이기
#   5) 외톨이 점(같은 색 이웃이 없는 점) 지우기 — 가장 많은 이웃 색으로
#   5b) 소품(이어 까는 시트 아님): 그림에 구운 검은 테두리를 그 물체 제 색의 어두운 쪽으로(recolor_outline — 그림마다 따로)
#   6) 2배 가장 가까운 점 확대로 원래 크기(게임 코드의 좌표·크기 그대로, 2×2 화소 = 1도트)
# 바닥·벽처럼 이어 까는 시트는 조각 가장자리를 둘러 감아(wrap) 처리해 이음매가 생기지 않게 한다.
# 사용: python3 tools/pixelize_kit.py [시트 이름 ...]   (없으면 전부)   필요: numpy, Pillow
import json, os, sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(ROOT, "assets", "dungeon_kit")
DST = os.path.join(ROOT, "assets", "pixel_kit")
WRAP = {"floors", "wall_faces", "wall_tops", "cliff_drops"}
COLORS = {"floors": 48, "wall_faces": 32, "wall_tops": 24}  # 그 밖 40
SHADOW_A = 0.45
SHADOW_RGB = np.array([0.04, 0.035, 0.06])
KUWAHARA_R = 2
# 원본이 거의 검은 가는 풀잎 그림(검은 테두리 + 어두운 잎): 쿠와하라·반 크기 평균에서 잎 사이가 메워져 검은 덩어리가 된다(2026-11-29).
# → 쿠와하라 없이, 알파 0.4로 풀잎을 살리고, 밝기를 풀 색 계단(LIFT_BAND)으로 들어 올리고 채도를 키운다.
BLADE_LIFT = {"grass_tall", "cattail", "weeds", "reed_thorn"}
LIFT_BAND = (0.20, 0.46)  # Oklab L = 0.20 + (L / 0.4)^0.8 × 0.46 — 검은 테두리는 짙은 쪽에 남아 풀잎이 갈린다
# 어두운 침엽수: 쿠와하라는 그대로, 밝기만 조금
TREE_LIFT = {"tree_pine": 1.3}
# 나무·덤불 잎(2026-11-30, ART_DIRECTION 4절 — 잎 샘플 C): 원본의 큰 명암 덩어리는 그대로 두고 수관 안을 작은 잎(3~5도트, 2톤)으로
# 다시 찍는다(잎마다 무작위 명암 흔들기 없음 — 수세미 원인). 줄기·그림자는 보통 변환. 잎마다 바람 정보를 <시트>_leaf.png에 같이 굽는다
# (sway.gdshader leaf 4 — 돌풍 물결이 지나가며 잎이 1도트 밀리고 뒤집혀 밝아짐).
LEAF_C = {"tree_broadleaf": "broad", "tree_thorn": "broad", "tree_giant": "broad", "bush": "broad", "tree_pine": "needle"}
LEAF_C_SKIP = ("dead", "bare")  # 잎이 없는 변형(여러 장 움직이는 변형도 건너뜀 — frame_modes)
LEAF_C_LIFT = {"tree_pine": 1.25}
rng = np.random.default_rng(7)


def to_lin(c):
    return np.where(c <= 0.04045, c / 12.92, ((c + 0.055) / 1.055) ** 2.4)


def to_srgb(l):
    l = np.clip(l, 0, 1)
    return np.where(l <= 0.0031308, 12.92 * l, 1.055 * l ** (1 / 2.4) - 0.055)


M1 = np.array([[0.4122214708, 0.5363325363, 0.0514459929], [0.2119034982, 0.6806995451, 0.1073969566], [0.0883024619, 0.2817188376, 0.6299787005]])
M2 = np.array([[0.2104542553, 0.7936177850, -0.0040720468], [1.9779984951, -2.4285922050, 0.4505937099], [0.0259040371, 0.7827717662, -0.8086757660]])


def oklab(rgb):
    return np.cbrt(to_lin(rgb) @ M1.T) @ M2.T


def from_oklab(lab):
    return to_srgb(((lab @ np.linalg.inv(M2).T) ** 3) @ np.linalg.inv(M1).T)


def integral(a):
    s = np.zeros((a.shape[0] + 1, a.shape[1] + 1) + a.shape[2:])
    s[1:, 1:] = a.cumsum(0).cumsum(1)
    return s


def box(s, y0, x0, h, w):
    # 적분 영상 s에서 (y0..y0+h, x0..x0+w) 창의 합 — y0·x0은 배열
    return s[y0 + h, x0 + w] - s[y0, x0 + w] - s[y0 + h, x0] + s[y0, x0]


def kuwahara(rgba, r, wrap):
    # 미리 곱한 RGBA에 4사분면 쿠와하라. 분산은 밝기 + 알파로 잰다.
    h, w, _ = rgba.shape
    p = np.pad(rgba, ((r, r), (r, r), (0, 0)), mode="wrap" if wrap else "edge")
    lum = (p[..., :3] @ np.array([0.299, 0.587, 0.114])) + p[..., 3]
    S, S2, SC = integral(lum), integral(lum * lum), integral(p)
    yy, xx = np.mgrid[0:h, 0:w]
    n = (r + 1) * (r + 1)
    best_v = np.full((h, w), np.inf)
    out = np.zeros_like(rgba)
    for dy in (0, r):
        for dx in (0, r):
            y0, x0 = yy + dy, xx + dx  # 패드 좌표: 창 왼쪽 위 = (y + dy, x + dx), 크기 r+1
            m = box(S, y0, x0, r + 1, r + 1) / n
            v = box(S2, y0, x0, r + 1, r + 1) / n - m * m
            c = box(SC, y0, x0, r + 1, r + 1) / n
            better = v < best_v
            best_v = np.where(better, v, best_v)
            out[better] = c[better]
    return out


def process_frame(img, wrap, mode=None):
    # img: float RGBA(0~1) 조각 → 반 크기 미리 곱한 RGBA. mode = ("blade",) | ("tree", k) | None
    h, w, _ = img.shape
    pm = img.copy()
    pm[..., :3] *= pm[..., 3:4]
    if mode and mode[0] == "blade":
        return _blade_frame(pm)
    k = kuwahara(pm, KUWAHARA_R, wrap)
    h2, w2 = h // 2, w // 2
    k = k[: h2 * 2, : w2 * 2].reshape(h2, 2, w2, 2, 4).mean((1, 3))
    a = k[..., 3]
    rgb = np.where(a[..., None] > 1e-4, k[..., :3] / np.maximum(a[..., None], 1e-4), 0)
    shadow = (a > 0.12) & (a <= 0.5) & ((rgb @ np.array([0.299, 0.587, 0.114])) < 0.25)
    out_a = np.where(a > 0.5, 1.0, np.where(shadow, SHADOW_A, 0.0))
    if mode and mode[0] == "tree":
        lab = oklab(rgb.reshape(-1, 3)).reshape(rgb.shape)
        lab[..., 0] = np.minimum(lab[..., 0] * mode[1] + 0.03, 0.9)
        lab[..., 1:] *= 1.1
        rgb = from_oklab(lab.reshape(-1, 3)).reshape(rgb.shape)
    return np.concatenate([np.clip(rgb, 0, 1), out_a[..., None]], -1)


def _blade_frame(pm):
    # 2×2 덩어리마다 원본의 불투명 화소(풀잎, 알파 0.8↑)가 둘 이상이면 1도트 잎 — 색은 그 잎 화소만 평균
    # (풀잎 사이에 구운 반투명 그림자까지 세면 덩어리가 꽉 찬다). 나머지 옅은 자리는 그림자 한 단계.
    h, w, _ = pm.shape
    h2, w2 = h // 2, w // 2
    blk = pm[: h2 * 2, : w2 * 2].reshape(h2, 2, w2, 2, 4)
    alpha = blk[..., 3]
    op = alpha > 0.8
    n = op.sum((1, 3))
    rgb_sum = (blk[..., :3] * op[..., None]).sum((1, 3))
    rgb = np.where(n[..., None] > 0, rgb_sum / np.maximum(n[..., None], 1) / np.maximum(alpha.max((1, 3))[..., None], 1e-4), 0)
    lab = oklab(np.clip(rgb, 0, 1).reshape(-1, 3)).reshape(h2, w2, 3)
    lab[..., 0] = LIFT_BAND[0] + np.clip(lab[..., 0] / 0.4, 0, 1) ** 0.8 * LIFT_BAND[1]
    # 색: 거의 무채색인 어두운 잎·테두리는 그림의 평균 색조(초록·마른 잎은 누렁)로 최소 채도를 채운다
    ab = lab[..., 1:]
    ch = np.hypot(ab[..., 0], ab[..., 1])
    colored = (ch > 0.015) & (n >= 1)
    hue = ab[colored].mean(0) if colored.any() else np.array([-0.05, 0.06])
    hue = hue / max(np.hypot(*hue), 1e-4)
    own = np.where(ch[..., None] > 0.015, ab / np.maximum(ch[..., None], 1e-4), hue)
    lab[..., 1:] = own * np.maximum(ch * 2.2, 0.055)[..., None]
    rgb = np.clip(from_oklab(lab.reshape(-1, 3)).reshape(h2, w2, 3), 0, 1)
    solid = n >= 2
    shadow = (alpha.mean((1, 3)) > 0.12) & ~solid
    out_a = np.where(solid, 1.0, np.where(shadow, SHADOW_A, 0.0))
    return np.concatenate([rgb, out_a[..., None]], -1)


def grade(lab):
    # 채도 조금 올리고 어두운 쪽은 푸르게, 밝은 쪽은 따뜻하게(도트 그림 색 계단 느낌)
    lab = lab.copy()
    lab[..., 1:] *= 1.08
    t = np.clip((lab[..., 0] - 0.55) / 0.35, -1, 1)
    chroma = np.clip(np.hypot(lab[..., 1], lab[..., 2]) / 0.04, 0, 1)  # 회색·흰색은 색을 틀지 않는다
    lab[..., 1] += 0.004 * t * chroma
    lab[..., 2] += 0.014 * t * chroma
    return lab


def kmeans(L, k, it=25):
    q = np.round(L / np.array([0.015, 0.01, 0.01])).astype(np.int64)
    keys, inv, cnt = np.unique(q, axis=0, return_inverse=True, return_counts=True)
    inv = inv.ravel()
    U = np.zeros((len(keys), 3))
    np.add.at(U, inv, L)
    U /= cnt[:, None]
    w = cnt ** 0.6
    k = min(k, len(U))
    C = U[rng.choice(len(U), k, replace=False, p=w / w.sum())]
    for _ in range(it):
        d = ((U[:, None, :] - C[None]) ** 2 * np.array([2.0, 1, 1])).sum(-1)
        idx = d.argmin(1)
        for j in range(k):
            m = idx == j
            if m.any():
                C[j] = (U[m] * w[m, None]).sum(0) / w[m].sum()
    return C


def nearest(L, C):
    d = ((L[:, None, :] - C[None]) ** 2 * np.array([2.0, 1, 1])).sum(-1)
    return d.argmin(1)


def cleanup(idx, alpha, wrap, passes=2):
    # 같은 색 8이웃이 하나도 없는 불투명 점 → 이웃에서 가장 많은 색
    h, w = idx.shape
    for _ in range(passes):
        p = np.pad(idx, 1, mode="wrap" if wrap else "edge")
        pa = np.pad(alpha, 1, mode="wrap" if wrap else "constant")
        neigh = [p[1 + dy: 1 + dy + h, 1 + dx: 1 + dx + w] for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dy or dx]
        na = [pa[1 + dy: 1 + dy + h, 1 + dx: 1 + dx + w] for dy in (-1, 0, 1) for dx in (-1, 0, 1) if dy or dx]
        same = sum(((n == idx) & (a > 0)).astype(int) for n, a in zip(neigh, na))
        lonely = (same == 0) & (alpha > 0)
        if not lonely.any():
            break
        stack = np.stack(neigh, -1)
        valid = np.stack(na, -1) > 0
        ys, xs = np.nonzero(lonely)
        for y, x in zip(ys, xs):
            v = stack[y, x][valid[y, x]]
            if len(v):
                vals, c = np.unique(v, return_counts=True)
                idx[y, x] = vals[c.argmax()]
    return idx


def recolor_outline(rgb, solid, passes=2):
    # 그림에 구운 검은 테두리 → 그 물체 제 색의 어두운 쪽(sel-out). 윤곽(투명과 맞닿은 불투명 화소) 중
    # 아주 어두운 화소를, 안쪽 이웃(테두리 아닌 불투명) 색 평균을 Oklab에서 어둡게·살짝 차갑게 한 색으로 바꾼다.
    # 두께 2화소 테두리를 위해 바꾼 화소와 맞닿은 어두운 화소까지 한 번 더. 테두리 색은 그림마다 따로 정해진다.
    h, w = solid.shape
    lab = oklab(rgb.reshape(-1, 3)).reshape(h, w, 3)
    out = lab.copy()
    edge = np.zeros_like(solid)
    nb = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    def shift(a, dy, dx, fill):
        r = np.full_like(a, fill)
        ys, yd = (slice(dy, None), slice(0, h - dy)) if dy >= 0 else (slice(0, h + dy), slice(-dy, None))
        xs, xd = (slice(dx, None), slice(0, w - dx)) if dx >= 0 else (slice(0, w + dx), slice(-dx, None))
        r[ys, xs] = a[yd, xd]
        return r
    frontier = ~solid
    for _ in range(passes):
        touch = np.zeros_like(solid)
        for dy, dx in nb:
            touch |= shift(frontier, dy, dx, True)
        dark = solid & ~edge & touch & (lab[..., 0] < 0.33)
        if not dark.any():
            break
        edge |= dark
        frontier = frontier | dark
    if not edge.any():
        return rgb
    inner = solid & ~edge
    acc = np.zeros_like(lab)
    cnt = np.zeros((h, w))
    for r in (1, 2):
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                if max(abs(dy), abs(dx)) != r:
                    continue
                m = shift(inner, dy, dx, False)
                acc += shift(lab, dy, dx, 0.0) * m[..., None]
                cnt += m
        if (cnt[edge] > 0).all():
            break
    ok = edge & (cnt > 0)
    mean = acc[ok] / cnt[ok][:, None]
    col = mean.copy()
    col[:, 0] = np.maximum(mean[:, 0] * 0.62, 0.12)  # 어둡게(검정까지는 아니게)
    col[:, 1] *= 0.85
    col[:, 2] = col[:, 2] * 0.85 - 0.012  # 살짝 차갑게
    out[ok] = col
    return np.clip(from_oklab(out.reshape(-1, 3)).reshape(h, w, 3), 0, 1)


def frames_of(kit, sheet):
    out = set()
    for a in kit["assets"].values():
        if a.get("sheet") != sheet:
            continue
        for v in a.get("variants", {}).values():
            for f in v.get("frames", []):
                out.add(tuple(int(x) for x in f[:4]))
    return sorted(out)


def frame_modes(kit, sheet):
    # 조각 네모 → 처리 방식(BLADE_LIFT·TREE_LIFT 그림만)
    out = {}
    for id, a in kit["assets"].items():
        if a.get("sheet") != sheet:
            continue
        mode = ("blade",) if id in BLADE_LIFT else (("tree", TREE_LIFT[id]) if id in TREE_LIFT else None)
        if mode is None:
            continue
        for v in a.get("variants", {}).values():
            for f in v.get("frames", []):
                out[tuple(int(x) for x in f[:4])] = mode
    return out


def leaf_frames(kit, sheet):
    # 조각 네모 → (잎 모양 broad·needle, 잎 판단 green·any·snow, 밝기 들기) — 잎을 다시 찍을 나무·덤불 조각
    out = {}
    for id, a in kit["assets"].items():
        if a.get("sheet") != sheet or id not in LEAF_C:
            continue
        for vn, v in a.get("variants", {}).items():
            fr = v.get("frames", [])
            if len(fr) != 1 or any(k in vn for k in LEAF_C_SKIP):
                continue
            cls = "any" if ("autumn" in vn or "dry" in vn) else ("snow" if "snowy" in vn else "green")
            out[tuple(int(x) for x in fr[0][:4])] = (LEAF_C[id], cls, LEAF_C_LIFT.get(id, 1.0))
    return out


# 작은 잎 모양: 1 = 잎 몸, 2 = 밝은 테(위·왼쪽), 3 = 그늘 테(아래·오른쪽)
LEAVES_BROAD = [["0220", "2113", "0133"], ["020", "213", "113", "030"], ["0220", "2111", "0133"], ["22", "13", "30"]]
# 바늘잎: 가지처럼 바깥·아래로 비스듬히(오른쪽 수관 기준 — 왼쪽은 뒤집는다)
LEAVES_NEEDLE = [["22100", "01113", "00013"], ["2210", "0113", "0001"], ["221", "013", "001"], ["2200", "0111", "0003"]]


def _blur(a, r):
    # 상자 흐림 두 번(가우스 비슷)
    for _ in range(2):
        p = np.pad(a, r, mode="edge")
        s = integral(p)
        h, w = a.shape
        yy, xx = np.mgrid[0:h, 0:w]
        a = box(s, yy, xx, 2 * r + 1, 2 * r + 1) / (2 * r + 1) ** 2
    return a


def leaf_c(img, kind, cls, lift, seed):
    # img: 원본 조각 float RGBA(0~1). 돌려줌: (잎 칸 bool, 잎 색 rgb, 바람 정보 uint8 RGBA) 모두 반 크기.
    # 바람 정보: R = 잎 박자(1~255, 0 = 없음), G = 잎 기준점까지 (dx+8) + (dy+8)×16 도트, B = 255 뒤집히는 잎·200 잎·100 잎 밑 수관·0 없음
    h, w, _ = img.shape
    H2, W2 = h // 2, w // 2
    blk = img[: H2 * 2, : W2 * 2].reshape(H2, 2, W2, 2, 4)
    rgb, al = blk[..., :3], blk[..., 3]
    mx, mn = rgb.max(-1), rgb.min(-1)
    lum = rgb @ np.array([0.3, 0.59, 0.11])
    sat = mx - mn
    solid = (al > 0.78) & (~((sat < 0.07) & (lum > 0.23)) | (cls == "snow"))  # 구운 회색 그림자는 빼고(눈은 남김)
    green = (rgb[..., 1] > rgb[..., 0] * 1.02) & (rgb[..., 1] > 0.12) & (sat > 0.06)
    if cls == "any":
        lm = (sat > 0.09) & (mx > 0.18)
    elif cls == "snow":
        # 눈: 밝은 눈 + 그늘진 푸른 회색 눈(채도 낮고 파랑이 빨강 이상) — 그늘 눈을 놓치면 시트 팔레트에서 갈색 얼룩이 된다
        snowm = solid & (rgb[..., 2] >= rgb[..., 0] * 0.92) & ((mx > 0.42) | ((sat < 0.1) & (mx > 0.19) & (rgb[..., 2] >= rgb[..., 1] * 0.98)))
        green = green & ~snowm
        lm = green | snowm
    else:
        lm = green
    lm &= solid
    leaf = lm.sum((1, 3)) >= 2
    if leaf.sum() < 30:
        return None
    # 수관 아래(줄기의 이끼 낀 초록 화소)는 잎이 아님: 잎이 넓게 차는 마지막 줄 아래는 뺀다
    rows = leaf.sum(1)
    big = np.nonzero(rows >= rows.max() * 0.25)[0]
    leaf[big.max() + 3:] = False
    # 잎 밝기: 2×2 안 어두운 잎 테를 살린다(결)
    vals = np.where(lm, lum, np.inf)
    vmin = vals.min((1, 3))
    vmean = np.where(lm, lum, 0).sum((1, 3)) / np.maximum(lm.sum((1, 3)), 1)
    vmax = np.where(lm, lum, -np.inf).max((1, 3))
    leaf_l = np.where(vmax - vmin > 0.086, vmin * 0.6 + vmean * 0.4, vmean)
    leaf_l = np.where(leaf, leaf_l, 0.0)
    # 잎 색 계단(7단): 잎 밝기 분위마다 원본 잎 색 평균 → 어두운 쪽 차갑게·밝은 쪽 따뜻하게
    col = np.where(lm[..., None], rgb, 0).sum((1, 3)) / np.maximum(lm.sum((1, 3)), 1)[..., None]
    qs = np.quantile(leaf_l[leaf], [0.08, 0.22, 0.42, 0.62, 0.8, 0.94])
    lvl_all = np.searchsorted(qs, leaf_l)
    lab = oklab(np.clip(col[leaf], 0, 1))
    li = lvl_all[leaf]
    ramp = np.zeros((7, 3))
    for k in range(7):
        m = li == k
        ramp[k] = np.median(lab[m], 0) if m.any() else (ramp[k - 1] if k else lab.mean(0))
    ramp[:, 0] = np.maximum.accumulate(ramp[:, 0])  # 밝기는 단마다 오르게
    ramp[:, 0] = np.minimum(ramp[:, 0] * lift + (0.03 if lift > 1 else 0.0), 0.92)
    for k in range(7):
        t = (k - 3) / 3.0
        chroma = np.clip(np.hypot(ramp[k, 1], ramp[k, 2]) / 0.04, 0, 1)  # 눈·회색은 색을 틀지 않는다
        ramp[k, 1] += 0.003 * t * chroma
        ramp[k, 2] += 0.009 * t * chroma
    # 단 사이 밝기를 조금 벌린다(단이 붙어 보이지 않게)
    L = ramp[:, 0]
    ramp[:, 0] = L.mean() + (L - L.mean()) * 1.08
    ramp_rgb = np.clip(from_oklab(ramp), 0, 1)
    NR = 7
    # 큰 명암 = 원본 밝기를 흐리게 + 북서쪽 빛 공 음영
    blur = _blur(np.where(leaf, leaf_l, np.where(leaf, 0, leaf_l[leaf].mean())), 3)
    ys, xs = np.mgrid[0:H2, 0:W2]
    cy, cx = ys[leaf].mean(), xs[leaf].mean()
    ry = max((ys[leaf].max() - ys[leaf].min()) / 2, 1)
    rx = max((xs[leaf].max() - xs[leaf].min()) / 2, 1)
    mass = (blur - blur[leaf].mean()) / (blur[leaf].std() + 1e-6) * 0.6 + (-0.55 * (xs - cx) / rx - 0.65 * (ys - cy) / ry) * 0.9
    mass_v = blur * 0.55 + leaf_l * 0.45 + mass * (10 / 255)
    mass_lv = np.clip(np.searchsorted(qs, mass_v), 0, NR - 1)
    out_lv = np.where(leaf, np.maximum(0, mass_lv - 2), -1)
    data = np.zeros((H2, W2, 4), np.uint8)
    data[..., 3] = 255
    data[leaf, 2] = 100
    top_y, bot_y = ys[leaf].min(), ys[leaf].max()
    r2 = np.random.default_rng(seed)
    shapes = LEAVES_NEEDLE if kind == "needle" else LEAVES_BROAD
    step = 3
    cand = []
    for gy in range(top_y - 2, bot_y + 2, step):
        for gx in range(0, W2, step):
            y = gy + int(r2.integers(0, step)) + (1 if (gx // step) % 2 else 0)
            x = gx + int(r2.integers(0, step))
            if 0 <= y < H2 and 0 <= x < W2 and leaf[y, x]:
                fl = (x < cx) if kind == "needle" else bool(r2.random() < 0.5)
                cand.append((y, x, int(r2.integers(0, len(shapes))), fl, int(r2.integers(1, 256))))
    cand.sort(key=lambda c: c[0])  # 아래 잎이 앞
    near_leaf = leaf | np.roll(leaf, -1, 0) | np.roll(leaf, 1, 1)
    for (y, x, sh, fl, ph) in cand:
        lv = mass_lv[y, x]
        for py, row in enumerate(shapes[sh]):
            rr = row[::-1] if fl else row
            for px, ch in enumerate(rr):
                if ch == "0":
                    continue
                yy, xx = y + py - 1, x + px - 1
                if not (1 <= yy < H2 - 1 and 1 <= xx < W2 - 1) or not near_leaf[yy, xx]:
                    continue
                c = lv + (1 if ch == "2" else -1 if ch == "3" else 0)
                out_lv[yy, xx] = int(np.clip(c, 0, NR - 1))
                data[yy, xx, 0] = ph
                data[yy, xx, 1] = (int(np.clip(x - xx, -8, 7)) + 8) + (int(np.clip(y - yy, -8, 7)) + 8) * 16
                data[yy, xx, 2] = 255 if lv >= 2 else 200
    # 바깥 오른쪽·아래 테는 한 단 어둡게(제 색 외곽선)
    m = out_lv >= 0
    edge = m & (~np.roll(m, -1, 1) | ~np.roll(m, -1, 0))
    out_lv = np.where(edge, np.maximum(0, out_lv - 1), out_lv)
    # 눈 덮인 나무: 눈은 다시 찍지 않고 원본 눈 모양 그대로 눈 색 계단(그늘 푸른 회색 → 흰색, 5단)으로 — 초록 바늘잎만 잎으로 찍힌다
    if cls == "snow":
        sn = (snowm.sum((1, 3)) >= 2) & (out_lv >= 0)
        if sn.any():
            sl = np.where(snowm, lum, 0).sum((1, 3)) / np.maximum(snowm.sum((1, 3)), 1)
            scol = np.where(snowm[..., None], rgb, 0).sum((1, 3)) / np.maximum(snowm.sum((1, 3)), 1)[..., None]
            sq = np.quantile(sl[sn], [0.15, 0.35, 0.6, 0.82])
            si = np.searchsorted(sq, sl)
            sramp = np.array([np.median(scol[sn & (si == k)], 0) if (sn & (si == k)).any() else scol[sn].mean(0) for k in range(5)])
            snow_rgb = sramp[np.clip(si, 0, 4)]
            m_edge = (out_lv >= 0) & (~np.roll(out_lv >= 0, -1, 1) | ~np.roll(out_lv >= 0, -1, 0))
            snow_rgb = np.where((sn & m_edge)[..., None], sramp[np.clip(si - 1, 0, 4)], snow_rgb)  # 바깥 테 한 단 어둡게
        else:
            snow_rgb = None
    # 열매·꽃(잎 아닌 채도 높고 밝은 화소)은 잎 위에 그대로
    acc_m = solid & ~lm & (sat > 0.22) & (mx > 0.4)
    acc = acc_m.sum((1, 3)) >= 2
    acc_rgb = np.where(acc_m[..., None], rgb, 0).sum((1, 3)) / np.maximum(acc_m.sum((1, 3)), 1)[..., None]
    m = out_lv >= 0
    out_rgb = ramp_rgb[np.clip(out_lv, 0, NR - 1)]
    out_rgb = np.where((acc & m)[..., None], acc_rgb, out_rgb)
    if cls == "snow":
        # 수관 안의 눈도 잎도 아닌 어두운 화소(깊은 그늘)는 가장 어두운 바늘잎 색 — 시트 팔레트를 타면 갈색 잔점이 된다
        can = (solid.sum((1, 3)) >= 2) & ~m
        can[big.max() + 3:] = False
        deep = np.where(solid, lum, 0).sum((1, 3)) / np.maximum(solid.sum((1, 3)), 1) < 0.07
        out_rgb = np.where(can[..., None], np.where(deep[..., None], ramp_rgb[0] * 0.45, ramp_rgb[0] * 0.75), out_rgb)
        data[can, 2] = 100
        m = m | can
    if cls == "snow" and snow_rgb is not None:
        out_rgb = np.where(sn[..., None], snow_rgb, out_rgb)
        data[sn, 0] = 0
        data[sn, 2] = 100  # 눈은 잎처럼 따로 흔들리지 않는다
    data[acc & m, 2] = np.minimum(data[acc & m, 2], 200)  # 열매는 뒤집혀 밝아지지 않는다
    return m, out_rgb, data


def convert(kit, name):
    spec = kit["sheets"][name]
    src = Image.open(os.path.join(ROOT, spec["path"].replace("res://", ""))).convert("RGBA")
    S = np.asarray(src, dtype=np.float64) / 255
    H, W, _ = S.shape
    wrap = name in WRAP
    small = []
    modes = frame_modes(kit, name)
    leafs = leaf_frames(kit, name)
    data_out = np.zeros((H, W, 4), np.uint8) if leafs else None
    for (x, y, w, h) in frames_of(kit, name):
        x2, y2 = min(x + w, W), min(y + h, H)
        if x2 - x < 2 or y2 - y < 2:
            continue
        small.append(((x, y, x2 - x, y2 - y), process_frame(S[y:y2, x:x2], wrap, modes.get((x, y, w, h)))))
    if not small:
        return
    # 시트 팔레트
    samples = np.concatenate([f[..., :3][f[..., 3] > 0.99] for _, f in small])
    if len(samples) > 400000:
        samples = samples[rng.choice(len(samples), 400000, replace=False)]
    C = kmeans(grade(oklab(samples)), COLORS.get(name, 40))
    pal = np.clip(from_oklab(C), 0, 1)
    out = np.zeros_like(S)
    for (x, y, w, h), f in small:
        alpha = f[..., 3]
        lab = grade(oklab(f[..., :3].reshape(-1, 3)))
        idx = nearest(lab, C).reshape(alpha.shape)
        solid = (alpha > 0.99).astype(float)
        idx = cleanup(idx, solid, wrap)
        rgb = np.where((alpha > 0.99)[..., None], pal[idx], SHADOW_RGB)
        if not wrap:
            rgb = np.where((alpha > 0.99)[..., None], recolor_outline(rgb, alpha > 0.99), SHADOW_RGB)
        rgba = np.concatenate([rgb, alpha[..., None]], -1)
        lc = leaf_c(S[y:y + h, x:x + w], *leafs[(x, y, w, h)], seed=w * 7919 + h) if (x, y, w, h) in leafs else None
        if lc is not None:
            lm, lrgb, ldat = lc
            hh, ww = min(lm.shape[0], rgba.shape[0]), min(lm.shape[1], rgba.shape[1])
            lm = lm[:hh, :ww]
            rgba[:hh, :ww][lm] = np.concatenate([lrgb[:hh, :ww][lm], np.ones((lm.sum(), 1))], -1)
            dbig = ldat[:hh, :ww].repeat(2, 0).repeat(2, 1)
            dh, dw = min(dbig.shape[0], h), min(dbig.shape[1], w)
            data_out[y:y + dh, x:x + dw] = dbig[:dh, :dw]
        big = rgba.repeat(2, 0).repeat(2, 1)
        bh, bw = min(big.shape[0], h), min(big.shape[1], w)
        out[y:y + bh, x:x + bw] = big[:bh, :bw]
        # 홀수 크기의 마지막 줄·칸은 옆 줄을 복제
        if bh < h:
            out[y + bh:y + h, x:x + bw] = big[bh - 1:bh, :bw]
        if bw < w:
            out[y:y + h, x + bw:x + w] = out[y:y + h, x + bw - 1:x + bw]
    os.makedirs(DST, exist_ok=True)
    dst = os.path.join(DST, name + ".webp")
    Image.fromarray((out * 255).round().astype(np.uint8), "RGBA").save(dst, lossless=True, quality=100, method=4)
    imp = dst + ".import"
    if not os.path.exists(imp):
        with open(imp, "w") as fh:
            fh.write('[remap]\n\nimporter="texture"\ntype="CompressedTexture2D"\n\n[params]\n\ncompress/mode=0\nmipmaps/generate=false\n')
    print(name, len(small), "frames ->", os.path.relpath(dst, ROOT))
    if data_out is not None:
        dd = os.path.join(DST, name + "_leaf.png")
        Image.fromarray(data_out, "RGBA").save(dd)
        if not os.path.exists(dd + ".import"):
            with open(dd + ".import", "w") as fh:
                fh.write('[remap]\n\nimporter="texture"\ntype="CompressedTexture2D"\n\n[params]\n\ncompress/mode=0\nmipmaps/generate=false\n'
                         'process/fix_alpha_border=false\ndetect_3d/compress_to=0\n')
        print(name, len(leafs), "leaf frames ->", os.path.relpath(dd, ROOT))


def main():
    kit = json.load(open(os.path.join(SRC, "kit.json")))
    names = sys.argv[1:] or list(kit["sheets"].keys())
    for n in names:
        convert(kit, n)


if __name__ == "__main__":
    main()
