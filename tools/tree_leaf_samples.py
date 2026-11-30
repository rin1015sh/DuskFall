"""기존 키트 나무(tree_broadleaf a)를 그대로 두고 잎 표현·흔들림만 바꾼 샘플 3종.
게임 도트 크기(키트 2화소 = 그림 1도트)로 만든다.
A 결 보존 축소   — 쿠와하라 없이 원본 잎 결·어두운 잎 테를 살려 반 크기로, 높이 띠별 1도트 흔들림
B 잎 무리 조각   — A를 원본 어두운 잎 테로 잎 무리 조각으로 나누고 조각마다 따로 흔들림(사이는 속 그늘)
C 잎 다시 찍기   — 원본의 큰 명암 덩어리는 그대로, 안을 작은 잎(3~4도트, 2톤)으로 다시 찍고 돌풍 물결에 잎이 뒤집힘
쓰는 법: python3 tools/tree_leaf_samples.py <출력 폴더> [글꼴]
"""
import math
import os
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageFont, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = sys.argv[1]
FONT = sys.argv[2] if len(sys.argv) > 2 else os.path.join(ROOT, "assets/fonts/NotoSansKR-Regular.otf")
os.makedirs(OUT, exist_ok=True)

FRAME = (745, 462, 202, 314)  # kit.json tree_broadleaf a
src = Image.open(os.path.join(ROOT, "assets/dungeon_kit/flora.webp")).convert("RGBA")
src = np.array(src.crop((FRAME[0], FRAME[1], FRAME[0] + FRAME[2], FRAME[1] + FRAME[3]))).astype(float)
cur = Image.open(os.path.join(ROOT, "assets/pixel_kit/flora.webp")).convert("RGBA")
cur = cur.crop((FRAME[0], FRAME[1], FRAME[0] + FRAME[2], FRAME[1] + FRAME[3]))
cur = np.array(cur.resize((FRAME[2] // 2, FRAME[3] // 2), Image.NEAREST))  # 지금 게임 바탕(셰이더 전)

H2, W2 = FRAME[3] // 2, FRAME[2] // 2
rgb, al = src[..., :3], src[..., 3]
lum = rgb @ np.array([0.3, 0.59, 0.11])
sat = rgb.max(2) - rgb.min(2)
# 원본에 구운 바닥 그림자(회색 반투명)는 뺀다 — 게임이 따로 드리운다
solid = (al > 200) & ~((sat < 18) & (lum > 60))
leafm = solid & (rgb[..., 1] > rgb[..., 0] * 1.02) & (rgb[..., 1] > 30) & (sat > 15)


def down(mask_fn):
    o = np.zeros((H2, W2), bool)
    for y in range(H2):
        for x in range(W2):
            o[y, x] = mask_fn(slice(2 * y, 2 * y + 2), slice(2 * x, 2 * x + 2))
    return o


A_solid = down(lambda ys, xs: solid[ys, xs].sum() >= 2)
A_leaf = down(lambda ys, xs: leafm[ys, xs].sum() >= 2) & A_solid
A_leaf[112:] = False  # 줄기의 이끼 낀 초록 화소는 잎이 아님(줄기 색 그대로)
# 줄기는 원본 평균색 그대로(잎만 손본다)
trunk_rgb = np.zeros((H2, W2, 3))
for y in range(H2):
    for x in range(W2):
        m = solid[2 * y:2 * y + 2, 2 * x:2 * x + 2]
        if m.any():
            trunk_rgb[y, x] = rgb[2 * y:2 * y + 2, 2 * x:2 * x + 2][m].mean(0)

# 잎 색 계단: 어두운 쪽 차갑게(청록) → 밝은 쪽 따뜻하게(연두), 원본 잎 색 평균에서 맞춤
RAMP = np.array([[16, 28, 24], [26, 42, 28], [38, 58, 31], [52, 77, 35], [67, 97, 40], [87, 119, 48], [114, 143, 62]], float)
NR = len(RAMP)

# 잎 밝기: 2×2 안에 어두운 잎 테 화소가 있으면 어두운 쪽을 살림(결이 뭉개지지 않게)
leaf_l = np.zeros((H2, W2))
for y in range(H2):
    for x in range(W2):
        b = lum[2 * y:2 * y + 2, 2 * x:2 * x + 2]
        m = leafm[2 * y:2 * y + 2, 2 * x:2 * x + 2]
        if not m.any():
            continue
        v = b[m]
        leaf_l[y, x] = v.min() * 0.6 + v.mean() * 0.4 if v.max() - v.min() > 22 else v.mean()
vals = leaf_l[A_leaf]
qs = np.quantile(vals, [0.08, 0.22, 0.42, 0.62, 0.8, 0.94])


def level_of(l):
    return np.searchsorted(qs, l)


# 큰 명암(덩어리): 원본 밝기를 흐리게 + 북서쪽 빛 공 음영
blur = np.array(Image.fromarray(np.clip(leaf_l, 0, 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(3))).astype(float)
ys, xs = np.mgrid[0:H2, 0:W2]
cy_, cx_ = ys[A_leaf].mean(), xs[A_leaf].mean()
ry_, rx_ = (ys[A_leaf].max() - ys[A_leaf].min()) / 2, (xs[A_leaf].max() - xs[A_leaf].min()) / 2
nx, ny = (xs - cx_) / rx_, (ys - cy_) / ry_
sphere = -0.55 * nx - 0.65 * ny
mass = (blur - blur[A_leaf].mean()) / (blur[A_leaf].std() + 1e-6) * 0.6 + sphere * 0.9

GRASS = np.array([79, 122, 55])


def compose(idx_leaf, extra=None):
    """잎 단(−1 = 없음) + 줄기 → RGBA"""
    img = np.zeros((H2, W2, 4), np.uint8)
    tm = A_solid & ~A_leaf
    img[tm, :3] = trunk_rgb[tm].astype(np.uint8)
    img[tm, 3] = 255
    lm = idx_leaf >= 0
    img[lm, :3] = RAMP[np.clip(idx_leaf[lm], 0, NR - 1)].astype(np.uint8)
    img[lm, 3] = 255
    return img


def selout(idx):
    """바깥 오른쪽·아래 테는 한 단 어둡게(제 색 외곽선)"""
    o = idx.copy()
    for y in range(H2):
        for x in range(W2):
            if idx[y, x] < 0:
                continue
            if x + 1 >= W2 or idx[y, x + 1] < 0 or y + 1 >= H2 or idx[y + 1, x] < 0:
                o[y, x] = max(0, idx[y, x] - 1)
    return o


# ------------------------------------------------------------ A 결 보존 축소
lvA = np.where(A_leaf, level_of(leaf_l * 0.75 + (blur + mass * 18) * 0.25), -1)
# 어두운 덩어리 안의 밝은 결 화소는 덩어리보다 두 단 넘게 튀지 않게(빗줄기처럼 보임)
lvA = np.where(lvA >= 0, np.minimum(lvA, np.clip(level_of(blur + mass * 10), 0, NR - 1) + 2), -1)
lvA = selout(lvA)
# 외톨이 1화소만 이웃 다수로(결은 남기고 잡티만)
for y in range(1, H2 - 1):
    for x in range(1, W2 - 1):
        if lvA[y, x] < 0:
            continue
        nb = [lvA[y + dy, x + dx] for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)) if lvA[y + dy, x + dx] >= 0]
        if len(nb) == 4 and all(abs(n - lvA[y, x]) >= 2 for n in nb):
            lvA[y, x] = int(round(np.median(nb)))

top_y = ys[A_leaf].min()
bot_y = ys[A_leaf].max()


def hfac(y):
    return np.clip((bot_y - y) / (bot_y - top_y), 0, 1)


def frame_A(t):
    """높이 띠(6줄)마다 1도트 흔들림 — 위쪽일수록 크게, 띠마다 박자 조금씩 늦게"""
    out = np.full((H2, W2), -1, int)
    for y in range(H2):
        band = y // 6
        h = hfac(y)
        off = int(round(math.sin(t * 2 * math.pi - band * 0.35) * 1.6 * h ** 1.3))
        row = lvA[y]
        for x in range(W2):
            sx = x - off
            if 0 <= sx < W2 and row[sx] >= 0:
                out[y, x] = row[sx]
    return out


# ------------------------------------------------------------ B 잎 무리 조각
dark = (lvA >= 0) & (lvA <= 1)
lab = np.full((H2, W2), -1, int)
nlab = 0
for y in range(H2):
    for x in range(W2):
        if lvA[y, x] >= 2 and lab[y, x] < 0:
            st = [(y, x)]
            lab[y, x] = nlab
            while st:
                cy, cx = st.pop()
                for dy, dx in ((0, 1), (0, -1), (1, 0), (-1, 0)):
                    yy, xx = cy + dy, cx + dx
                    if 0 <= yy < H2 and 0 <= xx < W2 and lvA[yy, xx] >= 2 and lab[yy, xx] < 0:
                        lab[yy, xx] = nlab
                        st.append((yy, xx))
            nlab += 1
# 어두운 테 화소는 가장 가까운 조각(아래·오른쪽 우선 — 조각 밑 그늘이 조각과 같이 움직임)
for _ in range(3):
    for y in range(H2):
        for x in range(W2):
            if lvA[y, x] >= 0 and lab[y, x] < 0:
                for dy, dx in ((-1, 0), (0, -1), (-1, -1), (0, 1), (1, 0)):
                    yy, xx = y + dy, x + dx
                    if 0 <= yy < H2 and 0 <= xx < W2 and lab[yy, xx] >= 0:
                        lab[y, x] = lab[yy, xx]
                        break
# 너무 큰 조각은 격자로 잘라 덩어리 크기(8~12도트)로
big_id = nlab
for k in range(nlab):
    m = lab == k
    if m.sum() > 110:
        for y, x in zip(*np.where(m)):
            lab[y, x] = big_id + (y // 10) * 20 + (x // 11)
rng = np.random.default_rng(3)
phase = {}
cent = {}
for k in np.unique(lab[lab >= 0]):
    m = lab == k
    phase[k] = rng.random() * 0.9  # 이웃 조각은 박자가 비슷하게(틈이 덜 벌어지게), 위치 박자는 아래에서
    cent[k] = (ys[m].mean(), xs[m].mean())
order = sorted(phase.keys(), key=lambda k: cent[k][0])


def frame_B(t):
    out = np.where(lvA >= 0, np.maximum(0, lvA - 2), -1)  # 조각이 움직여 드러난 곳은 두 단 어두운 속 그늘
    gust = 0.5 + 0.5 * math.sin(t * 2 * math.pi)
    for k in order:
        cyk, cxk = cent[k]
        h = hfac(cyk)
        ph = phase[k] + cxk * 0.08
        dx = int(round(math.sin(t * 2 * math.pi * 2 + ph) * (0.4 + 1.2 * h * gust)))
        dy = int(round(math.sin(t * 2 * math.pi * 2 + ph + 1.3) * 0.6 * h))
        # 돌풍이 지나는 순간 밝은 쪽 조각은 잎이 뒤집혀 한 단 밝게
        wave = math.sin(t * 2 * math.pi - cxk * 0.09 + cyk * 0.03)
        flip = 1 if (wave > 0.88 and mass[int(cyk), int(cxk)] > -0.1) else 0
        for y, x in zip(*np.where(lab == k)):
            yy, xx = y + dy, x + dx
            if 0 <= yy < H2 and 0 <= xx < W2 and A_solid[yy, xx] | (out[yy, xx] >= 0):
                out[yy, xx] = min(NR - 1, lvA[y, x] + (flip if lvA[y, x] >= 2 else 0))
    return out


# ------------------------------------------------------------ C 잎 다시 찍기
# 작은 잎 모양(3~4도트): 1 = 잎 몸, 2 = 밝은 테(왼쪽 위), 3 = 그늘 테(오른쪽 아래)
LEAVES = [
    ["0220", "2113", "0133"],
    ["020", "213", "113", "030"],
    ["0220", "2111", "0133"],
    ["22", "13", "30"],
]
dist_in = np.array(Image.fromarray((A_leaf * 255).astype(np.uint8)).filter(ImageFilter.MinFilter(3))) > 0
cand = []
r2 = np.random.default_rng(9)
for gy in range(top_y - 2, bot_y + 2, 3):
    for gx in range(0, W2, 3):
        y = gy + int(r2.integers(0, 3)) + (1 if (gx // 3) % 2 else 0)
        x = gx + int(r2.integers(0, 3))
        if 0 <= y < H2 and 0 <= x < W2 and A_leaf[y, x]:
            cand.append((y, x, int(r2.integers(0, len(LEAVES))), r2.random() < 0.5, r2.random() * 6.28))
cand.sort(key=lambda c: c[0])
# 잎 밝기 = 큰 명암 덩어리(원본 흐림 + 공 음영)만 — 잎마다 무작위 흔들기 없음(수세미 원인)
mass_lv = np.clip(level_of(blur * 0.55 + leaf_l * 0.45 + mass * 10), 0, NR - 1)
base_C = np.where(A_leaf, np.maximum(0, mass_lv - 2), -1)


def frame_C(t):
    out = base_C.copy()
    for (y, x, sh, fl, ph) in cand:
        h = hfac(y)
        wave = math.sin(t * 2 * math.pi - x * 0.07 + y * 0.02)
        dx = int(round(math.sin(t * 2 * math.pi * 2 + ph) * 0.55 * h + (0.8 * h if wave > 0.6 else 0)))
        lv = mass_lv[y, x]
        flip = wave > 0.85 and lv >= 2
        pat = LEAVES[sh]
        for py, row in enumerate(pat):
            r = row[::-1] if fl else row
            for px, ch in enumerate(r):
                if ch == "0":
                    continue
                yy, xx = y + py - 1, x + px - 1 + dx
                if not (0 <= yy < H2 and 0 <= xx < W2):
                    continue
                if not A_leaf[yy, xx] and not (A_leaf[min(H2 - 1, yy + 1), xx] or A_leaf[yy, max(0, xx - 1)]):
                    continue
                c = lv + (1 if ch == "2" else -1 if ch == "3" else 0) + (1 if flip else 0)
                if fl and ch == "2":  # 뒤집은 잎도 빛은 왼쪽 위에서
                    c = lv
                out[yy, xx] = int(np.clip(c, 0, NR - 1))
    return selout(out)


# ------------------------------------------------------------ 출력
def on_grass(img, scale):
    bg = np.zeros((H2 + 6, W2 + 24, 3), np.uint8)
    bg[:] = GRASS
    bg[1::4, ::5] = GRASS + 8
    pil = Image.fromarray(bg).convert("RGBA")
    # 남동쪽 드리운 그림자(게임처럼 실루엣을 눕혀) — 비교용으로 모두 같게
    a = img[..., 3] > 0
    sh = Image.new("L", pil.size, 0)
    sp = sh.load()
    for y, x in zip(*np.where(a)):
        hgt = H2 - 1 - y
        sy, sx = H2 + 2 - int(hgt * 0.25), x + 6 + int(hgt * 0.55)
        if 0 <= sy < pil.height and 0 <= sx < pil.width:
            sp[sx, sy] = 90
            if sx + 1 < pil.width:
                sp[sx + 1, sy] = 90
    dark = Image.new("RGBA", pil.size, (20, 34, 22, 255))
    pil = Image.composite(dark, pil, sh)
    pil.alpha_composite(Image.fromarray(img), (6, 2))
    return pil.resize((pil.width * scale, pil.height * scale), Image.NEAREST)


def panel(imgs, labels, scale):
    tiles = [on_grass(i, scale) for i in imgs]
    W = sum(t.width for t in tiles) + 8 * (len(tiles) + 1)
    Hh = tiles[0].height + 44
    out = Image.new("RGBA", (W, Hh), (24, 20, 22, 255))
    d = ImageDraw.Draw(out)
    f = ImageFont.truetype(FONT, 22)
    x = 8
    for t, lab in zip(tiles, labels):
        out.paste(t, (x, 8))
        d.text((x + t.width // 2, t.height + 14), lab, fill=(230, 220, 190), font=f, anchor="mt")
        x += t.width + 8
    return out


frames_n = 36
still = [cur, compose(frame_A(0.0)), compose(frame_B(0.0)), compose(frame_C(0.0))]
labels = ["지금(셰이더 전 바탕)", "A 결 보존 축소", "B 잎 무리 조각", "C 잎 다시 찍기"]
panel(still, labels, 3).convert("RGB").save(os.path.join(OUT, "tree_leaf_still.png"))
gif = []
for i in range(frames_n):
    t = i / frames_n
    gif.append(panel([compose(frame_A(t)), compose(frame_B(t)), compose(frame_C(t))], labels[1:], 3).convert("RGB"))
gif[0].save(os.path.join(OUT, "tree_leaf_anim.gif"), save_all=True, append_images=gif[1:], duration=83, loop=0)
print("ok", nlab, len(cand))
