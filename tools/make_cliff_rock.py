# 자연 절벽 바위 도트 그림 → assets/pixel_decor/cliff_rock.png (2026-12-19 맵 전면 개편 — 높이 읽힘).
# 키트 벽면 그림(wall_cave·wall_sandstone)은 벽돌 벽처럼 줄눈·얼룩이 있어 자연 절벽에 깔면 검은 얼룩·벽돌로 읽혔다.
# 이 그림은 퇴적암 절벽: 두께가 다른 지층 띠(띠마다 색 한 단계 흔들기), 띠 위 1도트 빛 받은 턱 + 아래 그늘(내민 바위),
# 띠 안 세로 절리(금 — 왼쪽 밝게·오른쪽 어둡게, 북서쪽 해), 덩어리마다 위 밝고 아래 어둡게, 잔점, 따뜻한 것은 이끼 점.
# 1도트 = 2화소(키트 64px/칸 좌표 — floor.gdshader가 세계 x × 64, 화면 줄 × 64로 입힌다). 변형 128×80도트(256×160화소), 가로세로 이어짐.
# 배치: 가로로 [warm 사암 | gray 화강암 | dark 현무암]. 맵 art.cliff_rock = "cliff_warm" | "cliff_gray" | "cliff_dark".
# 사용: python3 tools/make_cliff_rock.py   필요: numpy, Pillow
import os, random, math
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
OUT = os.path.join(ROOT, "assets", "pixel_decor", "cliff_rock.png")
W, H = 128, 80

RAMPS = {
    "warm": [(52, 42, 46), (78, 62, 58), (106, 86, 72), (134, 110, 88), (162, 136, 104), (192, 164, 124), (216, 192, 150)],
    "gray": [(42, 42, 54), (64, 64, 76), (90, 88, 98), (116, 112, 118), (142, 138, 138), (170, 164, 158), (198, 192, 180)],
    "dark": [(26, 26, 36), (40, 40, 52), (56, 54, 68), (74, 70, 84), (94, 90, 102), (118, 112, 122), (146, 138, 144)],
}
MOSS = [(70, 82, 50), (96, 108, 62), (124, 132, 78)]


def torus_noise(rng, cells_x, cells_y):
    # 가로세로 이어지는 값 잡음(격자 값을 감아 둠) 0..1, W×H
    g = np.array([[rng.random() for _ in range(cells_x)] for _ in range(cells_y)])
    out = np.zeros((H, W))
    for y in range(H):
        for x in range(W):
            fx = x / W * cells_x
            fy = y / H * cells_y
            ix, iy = int(fx), int(fy)
            tx, ty = fx - ix, fy - iy
            tx = tx * tx * (3 - 2 * tx)
            ty = ty * ty * (3 - 2 * ty)
            a = g[iy % cells_y][ix % cells_x]
            b = g[iy % cells_y][(ix + 1) % cells_x]
            c = g[(iy + 1) % cells_y][ix % cells_x]
            d = g[(iy + 1) % cells_y][(ix + 1) % cells_x]
            out[y, x] = (a * (1 - tx) + b * tx) * (1 - ty) + (c * (1 - tx) + d * tx) * ty
    return out


def make(kind, seed):
    rng = random.Random(seed)
    ramp = RAMPS[kind]
    n1 = torus_noise(rng, 8, 5)
    n2 = torus_noise(rng, 32, 20)
    tone = np.zeros((H, W))
    # 지층 띠 경계(세로 위치) — 합이 H, 띠 두께 7..17도트
    bounds = []
    y = 0
    while y < H:
        t = rng.randint(10, 24)
        if H - (y + t) < 10:
            t = H - y
        bounds.append((y, t))
        y += t
    # 띠 경계를 가로로 물결치게(128도트에 정수 번 — 이어짐)
    waves = [(rng.choice([1, 2, 3]), rng.random() * math.tau, rng.uniform(1.0, 2.6)) for _ in bounds]
    strong = [rng.random() < 0.55 for _ in bounds]
    band_of = np.zeros((H, W), dtype=int)
    for x in range(W):
        for bi, (y0, t) in enumerate(bounds):
            k, ph, amp = waves[bi]
            off = int(round(amp * math.sin(math.tau * k * x / W + ph)))
            for yy in range(y0 + off, y0 + off + t):
                band_of[yy % H, x] = bi
    band_base = [rng.choice([2.6, 3.0, 3.3, 3.6, 3.9]) for _ in bounds]
    # 띠마다 절리(세로 금) 자리
    joints = []
    for bi in range(len(bounds)):
        xs = []
        x = rng.randint(0, 30)
        while x < W - 6:
            # (자리, 길이 비율, 기울기 — 몇 줄마다 한 도트)
            xs.append((x, rng.uniform(0.35, 1.0), rng.choice([-4, -3, 3, 4, 99])))
            x += rng.randint(18, 48)
        joints.append(xs)
    for y in range(H):
        for x in range(W):
            bi = band_of[y, x]
            # 띠 안에서의 위치(위 0 → 아래 1)
            up = 0
            while band_of[(y - up - 1) % H, x] == bi and up < 20:
                up += 1
            dn = 0
            while band_of[(y + dn + 1) % H, x] == bi and dn < 20:
                dn += 1
            fr = up / max(1, up + dn)
            v = band_base[bi] + (n1[y, x] - 0.5) * 1.8 + (n2[y, x] - 0.5) * 0.8
            v += 0.7 * (0.5 - fr)  # 덩어리 위 밝게·아래 어둡게
            if strong[bi]:
                if up == 0:
                    v = max(v + 1.4, 4.6)  # 턱(빛 받은 위 모서리)
                elif up == 1:
                    v += 0.5
            if strong[(bi + 1) % len(bounds)]:
                if dn == 0:
                    v -= 1.7  # 내민 바위 밑 그늘
                elif dn == 1:
                    v -= 0.7
            # 절리: 위에서 길이 비율만큼, 기울어 내려간다. 금 왼쪽(해 쪽)은 밝게, 오른쪽 덩어리는 왼 가장자리가 밝다
            for jx, ln, sl in joints[bi]:
                if fr > ln:
                    continue
                jj = (jx + (up // sl if sl != 99 else 0)) % W
                dx = (x - jj) % W
                if dx == 0:
                    v -= 2.0
                elif dx == W - 1:
                    v += 0.5
                elif dx in (1, 2):
                    v += 0.35
            tone[y, x] = v
    # 잔점
    for _ in range(W * H // 28):
        x, y = rng.randrange(W), rng.randrange(H)
        tone[y, x] += rng.choice([-0.9, 0.8])
    img = np.zeros((H, W, 3), dtype=np.uint8)
    for y in range(H):
        for x in range(W):
            i = int(round(min(max(tone[y, x], 0), len(ramp) - 1)))
            img[y, x] = ramp[i]
    if kind == "warm":
        # 이끼: 턱 바로 아래 몇 무리
        for _ in range(9):
            x, y = rng.randrange(W), rng.randrange(H)
            for _k in range(rng.randint(3, 8)):
                xx = (x + rng.randint(-3, 3)) % W
                yy = (y + rng.randint(-1, 1)) % H
                img[yy, xx] = rng.choice(MOSS)
    return img


def main():
    sheet = np.concatenate([make("warm", 5), make("gray", 11), make("dark", 17)], axis=1)
    Image.fromarray(sheet).resize((sheet.shape[1] * 2, sheet.shape[0] * 2), Image.NEAREST).save(OUT)
    print("→", OUT, sheet.shape[1] * 2, "×", sheet.shape[0] * 2)


if __name__ == "__main__":
    main()
