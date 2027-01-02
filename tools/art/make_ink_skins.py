"""먹선 화풍 재질 2 — 지역마다 다른 바닥·벽·지붕(2026-12-28 스테이지 개별화: 갈라진 판돌과 회색 돌담이 거의 모든 맵에 깔려 있었다).

python3 tools/art/make_ink_skins.py [--sheet <미리보기.png>] [--only 이름,이름]   (build_ink.py가 make_ink_textures 다음에 부른다)

바닥 — 맵 `art.skin {"flag": "marble"}`이 있던 바닥 재질의 그림만 갈아 끼운다(칸 데이터·경계 규칙은 그대로, <이름>_id.png 같이):
  marble 큰 흰 대리석(왕도·성소) · lozenge 흑백 마름모(궁전) · herring 오늬무늬 벽돌(마을 광장) · hexa 육각 타일(천문관·계산의 방)
  longslab 긴 판돌(수도원 회랑) · sunflag 달군 모래돌(한낮 수도원) · ruinslab 이끼 낀 큰 판(폐허)
바위 윗면 — caveroof 굴 바깥 검은 바위 · strata 층진 바위 · scree 잔돌 너덜 (맵 skin {"rock_top": …})
벽 — fieldstone 굴림돌 담 · logwall 통나무 벽 · greenbrick 젖은 하수도 벽돌
지붕 — gilt 금기와 · verdigris 푸른 녹 동판 · scale 물고기 비늘 기와
"""
import os
import sys
import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import make_ink_textures as T  # noqa: E402

N, xx, yy, pal, fbm, warp = T.N, T.xx, T.yy, T.pal, T.fbm, T.warp
SY = T.E.FLOOR_SY

IVORY = pal("#3c382f", "#6b6555", "#8d8672", "#a69f89", "#b9b29b", "#c9c2ac", "#d8d2be", "#e6e1d0")
NIGHT = pal("#16181d", "#24272f", "#31353f", "#3e434e", "#4c525d", "#5c626c", "#70767d", "#888d90")
CLAY = pal("#35201a", "#56342a", "#6f4636", "#845643", "#966650", "#a8775e", "#ba8a70", "#cb9f86")
BLUE = pal("#1f2a33", "#304049", "#41535c", "#53666d", "#667a7f", "#7b8e90", "#94a5a3", "#b0bdb7")
SAND = pal("#55432a", "#7d6640", "#998052", "#ad9462", "#bea673", "#cdb786", "#dbc89c", "#e8d8b4")
WET = pal("#141c1a", "#22302b", "#30413a", "#3d5147", "#4c6254", "#5e7563", "#758b74", "#90a389")
LOG = pal("#24160f", "#38241a", "#4a3022", "#5d3e2c", "#714d37", "#865f45", "#9b7455", "#b08b69")


def split(sid, ragged=1.0, seed=1):
    """번호 그림의 이음을 손으로 자른 듯 조금 비튼다"""
    k = 4.0 * ragged
    return sid[(yy + ((fbm(30, seed) - 0.5) * k).astype(int)) % N, (xx + ((fbm(30, seed + 1) - 0.5) * k).astype(int)) % N]


# ── 돌 나누기(번호) ───────────────────────────────
def s_marble():
    return T.rows(1201, 32, 42, 54, 0)[0]


def s_longslab():
    return T.rows(1211, 21, 46, 72, 2)[0]


def s_sunflag():
    return T.rows(1221, 25, 22, 44, 3)[0]


def s_ruinslab():
    return T.stones(26, 1231, sy=SY, sx=0.7)[0]


def s_lozenge():
    u = np.floor(xx / 32.0 + yy / 25.6).astype(int)
    v = np.floor(xx / 32.0 - yy / 25.6).astype(int)
    a, b = (u - v), (u + v)  # 이어 붙게: a는 세로 20마다, b는 가로 16마다
    return split((a % 20) * 16 + (b % 16), 0.5, 1241)


def s_herring():
    i, j = xx // 8, yy // 8
    r = (i - j) % 4
    si = np.where(r == 0, i, np.where(r == 1, i - 1, i))
    sj = np.where(r == 3, j, np.where(r == 2, j - 1, j))
    return split((sj % 32) * 32 + (si % 32), 0.4, 1251)


def s_hexa():
    best = np.full((N, N), 1e9)
    sid = np.zeros((N, N), int)
    nx, ny = 8, 10
    for r in range(ny):
        for c in range(nx):
            cx, cy = (c + 0.5 * (r % 2) + 0.25) * N / nx, (r + 0.5) * N / ny
            dx = np.abs((xx - cx + N / 2) % N - N / 2)
            dy = np.abs((yy - cy + N / 2) % N - N / 2) / 0.92
            d = np.maximum(dx, dx * 0.5 + dy * 0.8660254)
            sid = np.where(d < best, r * nx + c, sid)
            best = np.minimum(best, d)
    return split(sid, 0.3, 1261)


def s_greenbrick():
    return T.rows(1311, 7, 14, 18, 0)[0]


FLOORS = {"marble": s_marble, "longslab": s_longslab, "sunflag": s_sunflag, "ruinslab": s_ruinslab, "lozenge": s_lozenge, "herring": s_herring, "hexa": s_hexa, "greenbrick": s_greenbrick}


def veins(lv, seed, n=26):
    """대리석 결: 비스듬히 흐르는 가는 줄"""
    rng = np.random.default_rng(seed)
    for _ in range(n):
        x, y = rng.random(2) * N
        a = rng.uniform(0.25, 0.7) * rng.choice([1, 1, -1])
        for t in range(int(rng.integers(20, 60))):
            x += 1.0
            y += a + rng.uniform(-0.6, 0.6)
            q = (int(y) % N, int(x) % N)
            if lv[q] > 1:
                lv[q] = max(1, lv[q] - (2 if t % 7 else 1))
    return lv


def marble():
    s = s_marble()
    return T.E.paint(veins(T.slab(s, T.edges(s), 1202, joint_w=0.8, alt=(4, 5, 5, 5, 6)), 1203), IVORY)


def longslab():
    s = s_longslab()
    return T.E.paint(T.slab(s, T.edges(s), 1212, alt=(3, 4, 4, 5, 3)), pal("#2f2d2a", "#4b4944", "#625f58", "#77736a", "#89857a", "#9b968a", "#aea99b", "#c0bbac"))


def sunflag():
    s = s_sunflag()
    lv = T.slab(s, T.edges(s), 1222, alt=(4, 4, 5, 3, 5))
    drift = warp(fbm(8, 1223), 1224, 5.0) > 0.66  # 바람에 쌓인 모래가 이음을 덮는다
    lv = np.where(drift, np.where(fbm(40, 1225) > 0.55, 6, 5), lv)
    return T.E.paint(lv, SAND)


def ruinslab():
    s = s_ruinslab()
    return T.grow(T.E.paint(T.slab(s, T.edges(s), 1232, joint_w=1.6, alt=(3, 4, 3, 4, 5)), pal("#262822", "#3f4338", "#545948", "#686d59", "#7a7f68", "#8d9179", "#a1a48b", "#b5b79f")), 1233, 0.55, T.GREEN)


def lozenge():
    s = s_lozenge()
    lv = veins(T.slab(s, T.edges(s), 1242, joint_w=0.8, alt=(4, 5, 5, 4)), 1243, 14)
    dark = ((s // 16) + (s % 16)) % 4 < 2
    dark = (s // 16) % 2 == 0
    return np.where(dark[..., None], T.E.paint(np.clip(lv - 1, 0, 7), NIGHT), T.E.paint(lv, IVORY))


def herring():
    s = s_herring()
    return T.E.paint(T.slab(s, T.edges(s), 1252, joint_w=0.8, alt=(2, 3, 4, 3, 5)), CLAY)


def hexa():
    s = s_hexa()
    lv = T.slab(s, T.edges(s), 1262, alt=(3, 4, 4, 5))
    star = np.random.default_rng(1263).random(int(s.max()) + 1)[s] < 0.14  # 드문 놋빛 타일
    return np.where(star[..., None], T.E.paint(lv, pal("#33281a", "#5a4526", "#775c30", "#8f713d", "#a5864b", "#b89a5e", "#cab077", "#dcc594")), T.E.paint(lv, BLUE))


# ── 벽 ────────────────────────────────────────────
def fieldstone():
    s, _ = T.stones(150, 1301, sy=0.72)
    return T.grow(T.E.paint(T.slab(s, T.edges(s), 1302, joint_w=1.4, alt=(3, 4, 5, 3, 2)), pal("#2b2721", "#474137", "#5e574a", "#736b5b", "#877e6c", "#9b927e", "#afa791", "#c2baa5")), 1303, 0.76, T.GREEN)


def greenbrick():
    s, e = T.rows(1311, 7, 14, 18, 0)
    lv = T.slab(s, e, 1312, alt=(3, 4, 3, 2, 4))
    rgb = T.E.paint(lv, WET)
    run = warp(fbm(9, 1313), 1314, 3.0)  # 흘러내린 물때
    streak = (run > 0.6) & (fbm(50, 1315)[0][None, :].repeat(N, 0) > 0.5)
    return np.where(streak[..., None], T.E.paint(np.clip(lv - 1, 0, 7), WET), rgb)


def logwall():
    lv = np.zeros((N, N), int)
    rng = np.random.default_rng(1321)
    hs = [16] * 16
    y = 0
    for h in hs:
        tone = int(rng.integers(3, 5))
        for j in range(h):
            t = j / (h - 1)
            v = tone + (2 if 0.1 < t < 0.3 else 1 if t <= 0.5 else 0 if t < 0.72 else -1 if t < 0.9 else -2)
            lv[y + j] = max(1, v) if j < h - 1 else 0
        for _ in range(16):  # 결
            x, yj, ln = int(rng.integers(N)), y + int(rng.integers(2, h - 2)), int(rng.integers(8, 40))
            for q in range(ln):
                lv[yj, (x + q) % N] = max(1, lv[yj, (x + q) % N] - 1)
        for _ in range(int(rng.integers(0, 3))):  # 옹이
            x, yj = int(rng.integers(N)), y + h // 2 - 2
            for ox in range(-3, 4):
                for oy in range(-2, 3):
                    if ox * ox / 9 + oy * oy / 4 <= 1:
                        lv[(yj + oy) % N, (x + ox) % N] = 1 if ox * ox / 9 + oy * oy / 4 < 0.4 else 5
        y += h
    return T.E.paint(np.clip(lv, 0, 7), LOG)


# ── 지붕 ──────────────────────────────────────────
def gilt():
    return T.E.paint(T.tiles_map(1331, 8, 11, (4, 4, 5, 3, 5), 1), pal("#3a2812", "#664919", "#8a6623", "#a88033", "#c09645", "#d3ac5a", "#e4c47a", "#f2dca4"))


def scale():
    lv = np.zeros((N, N), int)
    rng = np.random.default_rng(1341)
    w, h = 16, 8
    for r in range(N // h - 1, -1, -1):
        for c in range(N // w):
            x0, y0 = c * w + (r % 2) * (w // 2), r * h
            tone = int(rng.choice((3, 4, 4, 5)))
            for i in range(w):
                d = 1.0 - ((i - 7.5) / 8.0) ** 2
                bot = h + int(round(6 * np.sqrt(max(0.0, d))))
                for j in range(bot):
                    v = tone + (1 if j > bot - 4 else 0) - (1 if i > 11 else 0) + (1 if i < 3 else 0)
                    if j == bot - 1 or i == 0 and j > h:
                        v = 0
                    elif j < 3:
                        v = tone - 1
                    lv[(y0 + j) % N, (x0 + i) % N] = np.clip(v, 0, 7)
    return T.E.paint(lv, pal("#1e2325", "#30383a", "#3f484a", "#4f585a", "#5f686a", "#71797a", "#858c8b", "#989e9b"))


def verdigris():
    lv = np.zeros((N, N), int)
    rng = np.random.default_rng(1351)
    streak = fbm(40, 1352)
    m = warp(fbm(10, 1353), 1354, 5.0)
    for c in range(16):  # 세로 이음(솟은 골)
        tone = int(rng.choice((4, 4, 5, 3)))
        x = c * 16
        for i in range(16):
            v = np.full(N, tone)
            v += (m[:, x + i] > 0.62).astype(int) - (m[:, x + i] < 0.34).astype(int) - (streak[:, x + i] > 0.72).astype(int)
            if i == 0:
                v[:] = 7
            elif i == 1:
                v[:] = 1
            elif i == 15:
                v[:] = tone + 1
            lv[:, x + i] = np.clip(v, 1, 7)
        for y in range(int(rng.integers(0, 40)), N, 48):
            lv[y, x + 2:x + 15] = 1
            lv[(y + 1) % N, x + 2:x + 15] = np.clip(tone + 1, 1, 7)
    return T.E.paint(lv, pal("#1f332e", "#2f4d45", "#3f655a", "#50796c", "#638c7d", "#7a9f8e", "#95b3a1", "#b2c7b5"))


# ── 바위 윗면(2026-12-29 — 갈라진 암석판이 거의 모든 맵의 산등성이·굴에 깔려 있었다) ──────────
def caveroof():
    """굴 바깥 바위 덩이: 어두운 통바위 — 큰 판과 금이 읽히되 방 바닥보다는 늘 어둡다.
    2027-01-02(B1): 거의 검은 한 색이라 지하 맵의 반이 빈 직사각형으로 보였다 → 큰 바위 판 + 끊긴 금 + 왼쪽 위 모 한 단."""
    s, _ = T.stones(46, 1405, sy=SY, sx=0.8)
    k = int(s.max()) + 1
    s = np.random.default_rng(1410).integers(0, 17, k)[s]  # 이웃한 판 몇을 한 덩이로 — 벌집처럼 고르지 않게
    bend = lambda seed: ((warp(fbm(9, seed), seed + 1, 6.0) - 0.5) * 34 + (fbm(30, seed + 2) - 0.5) * 7).astype(int)
    s = s[(yy + bend(1411)) % N, (xx + bend(1421)) % N]
    tone = np.random.default_rng(1406).choice([2, 3, 3, 3], k)[s]
    m = warp(fbm(6, 1401), 1402, 10.0)
    f = warp(fbm(26, 1403), 1404, 3.0)
    lv = tone + (m > 0.62).astype(int) - (m < 0.36).astype(int) + (f > 0.74).astype(int) - (f < 0.26).astype(int)
    lv = np.clip(lv, 1, 5)
    near = lambda dy, dx: s != np.roll(np.roll(s, dy, 0), dx, 1)
    rim = (near(3, 0) | near(0, 3)) & (fbm(20, 1407) > 0.4)  # 판의 왼쪽 위 모
    lv = np.where(rim, lv + 1, lv)
    low = (near(-3, 0) | near(0, -3)) & ~rim
    lv = np.where(low, np.maximum(lv - 1, 1), lv)
    crack = (near(1, 0) | near(0, 1)) & (fbm(14, 1408) > 0.34)
    lv = np.where(crack, 0, lv)
    pts, rng = T.points(1409, 14, 12)
    for x, y in pts:  # 판 안의 짧은 금(2도트 너비의 꺾임 — 외톨이 도트 없이)
        if rng.random() < 0.28:
            n = int(rng.integers(5, 12))
            for t in range(n):
                lv[(y + t // 2) % N, (x + t) % N] = 0 if t < n - 2 else 1
    return T.E.paint(np.clip(lv, 0, 6), pal("#14161b", "#1f232a", "#282d35", "#323841", "#3c434d", "#474f5a", "#535c67"))


def strata():
    """층진 바위: 비바람에 깎인 가로 결 — 계단처럼 어긋난 얇은 켜"""
    w = warp(fbm(5, 1411), 1412, 6.0) * 46 + warp(fbm(18, 1413), 1414, 3.0) * 7
    v = (yy + w) / 11.0
    k = np.floor(v).astype(int)
    q = v - k
    rng = np.random.default_rng(1415)
    tone = rng.choice([3, 4, 4, 5, 3], 512)[k % 512]
    lv = tone + (q < 0.16).astype(int) * 1 - (q > 0.72).astype(int) - (q > 0.88).astype(int) * 2
    gap = fbm(12, 1416) > 0.6
    lv = np.where(gap & (q > 0.72), tone, lv)
    grit = fbm(70, 1417, 1)
    lv = lv + (grit > 0.8).astype(int) - (grit < 0.17).astype(int)
    return T.grow(T.E.paint(np.clip(lv, 0, 7), pal("#26241f", "#3a372f", "#4c483d", "#5e594b", "#6f6959", "#817a68", "#948c78", "#a89f89")), 1418, 0.66, T.GREEN)


def scree():
    """너덜: 굴러 내린 잔돌 — 크고 작은 돌이 겹친다"""
    s, _ = T.stones(520, 1421, sy=SY)
    lv = T.slab(s, T.edges(s), 1422, joint_w=0.9, alt=(3, 4, 5, 4, 2, 5))
    big, _ = T.stones(90, 1423, sy=SY)
    pick = np.random.default_rng(1424).random(int(big.max()) + 1)[big] < 0.34
    lv = np.where(pick, T.slab(big, T.edges(big), 1425, joint_w=1.2, alt=(4, 5, 4, 3)), lv)
    dirt = warp(fbm(8, 1426), 1427, 5.0) > 0.62
    out = T.E.paint(lv, pal("#24221e", "#3b3832", "#504c43", "#656055", "#797366", "#8d8778", "#a29b8a", "#b8b09e"))
    return np.where(dirt[..., None], T.E.paint(T.dirt_map(1428, 0.5, 20), pal("#2c251b", "#3f3527", "#514533", "#61533d", "#706047", "#806e52", "#6a5b44", "#3f3527")), out)


ROCKS = ["caveroof", "strata", "scree"]
ALL = list(FLOORS) + ROCKS + ["fieldstone", "logwall", "gilt", "scale", "verdigris"]


def ids():
    """돌바닥 가장자리 자르기용(make_ink_textures.stone_ids와 같은 꼴)"""
    for name, fn in FLOORS.items():
        s = np.unique(fn(), return_inverse=True)[1].reshape(N, N)
        e = T.edges(s)
        k = s.max() + 1
        cnt = np.bincount(s.ravel(), minlength=k)

        def mid(v):
            t = v.ravel() * 2 * np.pi / N
            a = np.bincount(s.ravel(), np.sin(t), k) / cnt
            b = np.bincount(s.ravel(), np.cos(t), k) / cnt
            return np.mod(np.arctan2(a, b) * N / (2 * np.pi), N)[s]
        off = [np.mod(mid(v) - v + N / 2, N) - N / 2 for v in (xx, yy)]
        rnd = np.random.default_rng(907).permutation(k)[s] / max(k - 1, 1)
        im = np.stack([rnd * 255, off[0] + 128, off[1] + 128, 40 + np.clip(e, 0, 5) * 40], -1)
        Image.fromarray(np.clip(np.round(im), 0, 255).astype(np.uint8), "RGBA").save(os.path.join(T.OUT, name + "_id.png"))


def main():
    only = sys.argv[sys.argv.index("--only") + 1].split(",") if "--only" in sys.argv else ALL
    done = []
    for n in only:
        rgb = np.asarray(globals()[n](), dtype=np.uint8)
        Image.fromarray(rgb, "RGB").convert("RGBA").save(os.path.join(T.OUT, n + ".png"))
        done.append(rgb)
    ids()
    if "--sheet" in sys.argv:
        im = Image.new("RGB", (5 * 330, ((len(done) + 4) // 5) * 330), (20, 20, 20))
        for i, rgb in enumerate(done):
            im.paste(Image.fromarray(rgb[:160, :160]).resize((320, 320), 0), ((i % 5) * 330, (i // 5) * 330))
        im.save(sys.argv[sys.argv.index("--sheet") + 1])
    print("먹선 재질(지역) %d → %s" % (len(done), T.OUT))


if __name__ == "__main__":
    main()
