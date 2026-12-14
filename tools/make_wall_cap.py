# 벽 갓돌 도트 그림 → assets/pixel_decor/wall_cap.png (map_surround._ruin_cap — 2026-12-14 벽 윗면 다시 그리기).
# 1칸 32도트, 도트 단위로 그린 뒤 2배 확대(2×2 화소 = 1도트 — 키트 px_per_tile 64와 같은 좌표).
# 배치(도트): 윗면 128×64(4×2칸, 위아래·좌우 이어짐) 두 변형 [돌 | 이끼] 가로로, 그 아래 앞 턱 띠 128×8 두 변형.
#   윗면 = 큰 판석: 바닥 조약돌보다 밝고 따뜻하고 매끈하게(바닥과 섞이지 않게), 판석마다 북서 테 밝게·남동 테 어둡게(북서쪽 낮은 해),
#   줄눈 1도트, 모서리 깎기, 금 몇 줄. 앞 턱 = 맨 위 1도트 빛 받은 모서리 → 몸 → 아래 그늘(갓돌이 벽면 밖으로 내민 두께).
#   그 아래 어둠 128×64(솟은 바깥 벽 윗면 — scenes/battle/wall_styles.gd).
# 사용: python3 tools/make_wall_cap.py   필요: numpy, Pillow
import os, random
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "assets", "pixel_decor")
R = random.Random(23)
N = 64       # 윗면 세로(도트) = 2칸
W = 128      # 윗면 가로(도트) = 4칸
LIP = 8      # 앞 턱 띠 높이(도트)

# 해질녘 돌 색(따뜻한 회갈색 — ruin_stone·바닥 조약돌보다 한두 단계 밝게)
MORTAR = (58, 50, 46)
DARK = (96, 86, 76)
MID = (132, 121, 105)
MID2 = (124, 113, 98)
LIGHT = (162, 150, 128)
HI = (196, 184, 156)
MOSS = [(66, 86, 46), (88, 110, 58), (116, 136, 72), (146, 160, 92)]


def mix(a, b, t):
    return tuple(int(a[i] * (1 - t) + b[i] * t) for i in range(3))


def slabs_layout():
    # 판석 나누기: 128×64도트 네모를 가로세로로 번갈아 자른다(한 변 12~34도트 — 네모난 큰 판석).
    # 다 자른 뒤 통째로 (13, 7)도트 굴려 이음매가 칸 경계에 맞지 않게 한다(칸 모양이 보이지 않게).
    out = []
    def split(x, y, w, h, depth):
        can_v = w >= 26 and (w > 34 or R.random() < 0.55)
        can_h = h >= 26 and (h > 34 or R.random() < 0.55)
        if not can_v and not can_h:
            out.append((x, y, w, h))
            return
        if can_v and (not can_h or w >= h * R.uniform(0.8, 1.3)):
            a = R.randint(12, w - 12)
            split(x, y, a, h, depth + 1)
            split(x + a, y, w - a, h, depth + 1)
        else:
            a = R.randint(12, h - 12)
            split(x, y, w, a, depth + 1)
            split(x, y + a, w, h - a, depth + 1)
    split(0, 0, W, N, 0)
    return out


def top_face(slabs, moss):
    img = np.zeros((N, W, 3), dtype=np.uint8)
    img[:] = MORTAR
    for (x0, y0, w, h) in slabs:
        base = R.choice([MID, MID, MID2, mix(MID, LIGHT, 0.3), mix(MID2, DARK, 0.2)])
        lit = mix(base, HI, 0.45)
        dim = mix(base, DARK, 0.7)
        for yy in range(h - 1):              # 아래·오른쪽 1도트는 줄눈
            for xx in range(w - 1):
                if (yy in (0, h - 2)) and (xx in (0, w - 2)):
                    continue                 # 모서리 깎기
                c = base
                if yy == 0 or xx == 0:
                    c = lit                  # 북·서 테: 해를 받는 모서리
                elif yy == h - 2 or xx == w - 2:
                    c = dim                  # 남·동 테: 그늘진 모서리
                elif yy == h - 3:
                    c = mix(base, dim, 0.4)  # 남쪽 두께감 한 줄 더
                elif R.random() < 0.045:
                    c = R.choice([lit, mix(base, DARK, 0.35)])  # 잔 얼룩
                img[y0 + yy, x0 + xx] = c
        if R.random() < 0.4 and w > 10 and h > 10:
            cx, cy = x0 + R.randint(3, w - 7), y0 + R.randint(3, h - 7)
            for i in range(R.randint(3, 5)):
                img[cy + i, cx + i * R.choice([1, 1, 0])] = dim
    img = np.roll(img, (7, 13), axis=(0, 1))
    if moss:
        for _ in range(40):
            cx, cy, r = R.randrange(W), R.randrange(N), R.choice([2, 3, 3, 4, 5])
            for dy in range(-r, r + 1):
                for dx in range(-r, r + 1):
                    d = dx * dx + dy * dy
                    if d <= r * r - R.choice([0, 1, 2]):
                        y, x = (cy + dy) % N, (cx + dx) % W
                        was_mortar = tuple(img[y, x]) == MORTAR
                        k = 0 if was_mortar else (1 if d > (r - 1) ** 2 else 2)
                        if R.random() < 0.15:
                            k = min(3, k + 1)
                        img[y, x] = MOSS[k]
    return img


def lip_strip(moss):
    img = np.zeros((LIP, W, 3), dtype=np.uint8)
    cols = [HI, LIGHT, MID, MID, MID2, MID2, DARK, MORTAR]
    for y in range(LIP):
        img[y, :] = cols[y]
    x = R.randrange(10)
    while x < W:
        for y in range(2, LIP - 1):
            img[y, x % W] = MORTAR          # 세로 이음매
        img[1, (x + 1) % W] = HI
        x += R.randint(11, 22)
    for _ in range(28):
        x, y = R.randrange(W), R.randint(2, LIP - 2)
        img[y, x] = R.choice([LIGHT, DARK])
    if moss:
        for _ in range(18):
            x = R.randrange(W)
            for y in range(R.randint(1, LIP - 1)):
                img[y, x] = MOSS[1 + (y == 0)]
                if R.random() < 0.5:
                    img[y, (x + 1) % W] = MOSS[1]
    return img


def _blobs(img, cols, count, rmax, rng, alpha_only=None):
    h, w, _ = img.shape
    for _ in range(count):
        cx, cy, r = rng.randrange(w), rng.randrange(h), rng.choice(list(range(1, rmax + 1)))
        c = rng.choice(cols)
        for dy in range(-r, r + 1):
            for dx in range(-r, r + 1):
                if dx * dx + dy * dy <= r * r + rng.choice([0, 1]):
                    img[(cy + dy) % h, (cx + dx) % w] = c


# ---- 솟은 바깥 벽 윗면(어둠 — wall_styles.gd tall) ----
VOID = [(26, 22, 30), (34, 29, 38), (42, 36, 46), (52, 45, 54)]


def void_top():
    img = np.zeros((N, W, 3), dtype=np.uint8)
    img[:] = VOID[1]
    _blobs(img, [VOID[0], VOID[2], VOID[2], VOID[3]], 120, 3, R)
    return img




def main():
    slabs = slabs_layout()
    # 줄(도트): 0 판석·이끼 판석 | 64 앞 턱 띠 | 72 어둠(솟은 벽 윗면 — 가려져 거의 안 보임)
    sheet = np.zeros((N + LIP + N, 2 * W, 4), dtype=np.uint8)
    sheet[..., 3] = 255
    sheet[:N, :W, :3] = top_face(slabs, False)
    sheet[:N, W:, :3] = top_face(slabs, True)
    sheet[N:N + LIP, :W, :3] = lip_strip(False)
    sheet[N:N + LIP, W:, :3] = lip_strip(True)
    y = N + LIP
    sheet[y:y + N, :W, :3] = void_top()
    sheet[y:y + N, W:, :3] = void_top()
    big = sheet.repeat(2, 0).repeat(2, 1)
    path = os.path.join(OUT, "wall_cap.png")
    Image.fromarray(big, "RGBA").save(path)
    imp = path + ".import"
    if not os.path.exists(imp):
        with open(imp, "w") as f:
            f.write('[remap]\n\nimporter="texture"\ntype="CompressedTexture2D"\n\n[params]\n\ncompress/mode=0\nmipmaps/generate=false\n')
    print("wall_cap:", big.shape[1], "x", big.shape[0])


if __name__ == "__main__":
    main()
