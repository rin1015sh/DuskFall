"""외톨이 도트 정리(2027-01-02, 도트 참고 글 06): 키트 그림의 1도트짜리 튀는 점 → 가장 가까운 이웃 색.
반투명은 건드리지 않고 재기만 한다 — 그림에 든 것은 발밑 그림자 한 단계뿐이고, 어두운 맵은 그것이 유일한 그림자다(밝은 맵은 kit3d가 뺀다).
같은 칸·같은 윤곽·같은 발 자리. 다시 돌려도 윤곽은 같다(남은 0.1% 안쪽만 조금 더 준다).

python3 tools/art/ink_tidy.py [--check]      build_ink.py의 마지막 걸음. --check는 남은 비율만 낸다(1%를 넘으면 실패)
뜻이 있는 점은 둔다: 꽃송이·갓의 반점·반짝임(KEEP).
"""
import json
import os
import sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
KIT = os.path.join(ROOT, "assets/dungeon_kit/kit.json")
OUT = os.path.join(ROOT, "assets/ink_kit")
KEEP = ("flowers", "mushroom", "toadstool", "tuft", "fern", "clump", "grass", "weeds", "cattail", "crystal", "mana_orb", "rune", "magic", "coin", "gem", "web", "cobweb")
GROOVED = ("temple_column",)
PIERCED = ("headstone",)  # 돌인데 한 줄로 구멍이 뚫려 땅이 점선처럼 비치던 것
RICH, TONES = 96, 48  # 한 그림의 색 수: 이보다 많으면 묶는다(키트 그림 가운데값 24색, 가장 많아도 74색)
GAP = 24  # 여덟 이웃 어느 것과도 이만큼(255 중) 넘게 다르면 외톨이
EIGHT = [(y, x) for y in (-1, 0, 1) for x in (-1, 0, 1) if y or x]


def lone(a):
    """(외톨이인가, 가장 가까운 이웃 색)"""
    on = np.pad(a[..., 3] > 127, 1)
    c = np.pad(a[..., :3].astype(int), ((1, 1), (1, 1), (0, 0)))
    best, col = np.full(a.shape[:2], 999), a[..., :3].copy()
    h, w = a.shape[:2]
    for dy, dx in EIGHT:
        n, m = c[1 + dy:1 + dy + h, 1 + dx:1 + dx + w], on[1 + dy:1 + dy + h, 1 + dx:1 + dx + w]
        d = np.where(m, np.abs(n - c[1:-1, 1:-1]).max(-1), 999)
        k = d < best
        best[k], col[k] = d[k], n[k]
    return (a[..., 3] > 127) & (best > GAP) & (best < 999), col


def tidy(a):
    for _ in range(6):
        m, col = lone(a)
        if not m.any():
            break
        ys, xs = np.where(m)
        k = (ys + xs) % 2 == 0  # 맞붙은 외톨이끼리 색을 바꿔 물지 않게 반씩
        if not k.any():
            k[:] = True
        a[ys[k], xs[k], :3] = col[ys[k], xs[k]]
    return a


def narrow(a):
    """색이 RICH보다 많은 그림(물감처럼 번진 그림 — 팔레트가 없다)을 TONES색으로 묶는다(참고 글 14). 나머지 그림은 그대로"""
    on = a[..., 3] > 127
    if len(np.unique(a[on][:, :3], axis=0)) <= RICH:
        return a
    q = Image.fromarray(a[on][:, :3].reshape(1, -1, 3).astype(np.uint8), "RGB").quantize(TONES, method=Image.Quantize.MEDIANCUT, kmeans=4, dither=Image.Dither.NONE)
    a[on, :3] = np.asarray(q.convert("RGB")).reshape(-1, 3)
    return a


def mend(a):
    """세로 홈이 1~3도트씩 끊겨 바느질 자국처럼 보이는 기둥(GROOVED): 위아래가 홈인 빈 자리를 홈 색으로 잇는다"""
    on = a[..., 3] > 127
    lum = a[..., :3].astype(int).sum(-1) // 3
    dark = on & (lum < 62)
    for x in range(1, a.shape[1] - 1):
        ys = np.where(dark[:, x])[0]
        for p, q in zip(ys[:-1], ys[1:]):
            if 2 <= q - p <= 4 and on[p:q, x].all() and (lum[p + 1:q, x - 1] > 80).all() and (lum[p + 1:q, x + 1] > 80).all():
                a[p + 1:q, x, :3] = a[p, x, :3]
    return a


def plug(a):
    """돌에 뚫린 1도트 구멍(양옆이 돌)을 윗 도트 색으로 메운다"""
    on = a[..., 3] > 127
    hole = ~on
    hole[:, 1:-1] &= on[:, :-2] & on[:, 2:]
    hole[:, [0, -1]] = False
    hole[[0, -1]] = False
    for y, x in zip(*np.where(hole)):
        if on[y - 1, x] and on[y + 1, x]:
            a[y, x] = a[y - 1, x]
    return a


def dots_of(c):
    """2×2 화소 → 도트 하나. 반 도트짜리 검은 줄(격자가 어긋난 장에 남은 것)은 버리고 옆 색을 쓴다"""
    h, w = (c.shape[0] + 1) // 2, (c.shape[1] + 1) // 2
    b = np.pad(c, ((0, h * 2 - c.shape[0]), (0, w * 2 - c.shape[1]), (0, 0)), mode="edge")
    a = b[::2, ::2].copy()
    ink = lambda q: (q[..., 3] > 127) & (q[..., :3].max(-1) < 24)
    for dy, dx in ((0, 1), (1, 0), (1, 1)):
        q = b[dy::2, dx::2]
        m = ink(a) & ~ink(q)
        a[m] = q[m]
    return a


def hold(a, raw, base, dx, dy):
    """움직이는 그림의 가만히 있는 몸: 정리 전에 첫 장과 같던 도트는 정리 뒤에도 첫 장과 같게(따로 정리하면 장마다 달라져 자글거린다 — 참고 글 01)"""
    raw0, a0 = base[0], base[1]
    h, w = a.shape[:2]
    ys, xs = np.mgrid[0:h, 0:w]
    y0, x0 = ys - dy, xs - dx
    ok = (y0 >= 0) & (x0 >= 0) & (y0 < raw0.shape[0]) & (x0 < raw0.shape[1])
    y0, x0 = np.where(ok, y0, 0), np.where(ok, x0, 0)
    ok &= (raw == raw0[y0, x0]).all(-1)
    a[ok] = a0[y0, x0][ok]


def main():
    check = "--check" in sys.argv
    kit = json.load(open(KIT))["assets"]
    sheets, seen = {}, set()
    dots = left = fixed = soft = rich = 0
    for aid, e in kit.items():
        for v in e.get("variants", {}).values():
            sh = v.get("sheet", e.get("sheet"))
            p = os.path.join(OUT, "%s.webp" % sh)
            if e.get("sheet") and os.path.exists(p):
                px = sheets.setdefault(p, np.asarray(Image.open(p).convert("RGBA")).copy())
                base = None  # 첫 장의 (정리 전, 정리 뒤, 발 자리)
                for f in v["frames"]:
                    x, y, w, h = (int(q) for q in f[:4])
                    # 도트 격자는 첫 장의 것으로: 시트에서 홀수 자리에 놓인 장은 몸이 첫 장 격자, 불꽃이 시트 격자라 한 장에 반 도트가 섞여 있었다(참고 글 08)
                    x, y = x - int(v["frames"][0][0]) % 2, y - int(v["frames"][0][1]) % 2
                    if (p, x, y) in seen:
                        continue
                    seen.add((p, x, y))
                    c = px[y:y + h + 1, x:x + w + 1]  # 한 줄 넉넉히 — 칸 사이는 두 줄 떠 있다
                    a = dots_of(c)
                    soft += int(((a[..., 3] > 127) & (a[..., 3] < 255)).sum())  # 몸통에 번진 가장자리(옅은 잔상)
                    rich += int(len(np.unique(a[a[..., 3] > 127][:, :3], axis=0)) > RICH)
                    a = narrow(a)
                    if aid in GROOVED:
                        a = mend(a)
                    if aid in PIERCED:
                        a = plug(a)
                    if not aid.startswith(KEEP):
                        fixed += int(lone(a)[0].sum())
                        raw = a.copy()
                        a = tidy(a)
                        if base is None:
                            base = (raw, a.copy(), f[4] // 2, f[5] // 2)
                        else:
                            hold(a, raw, base, int(f[4] // 2 - base[2]), int(f[5] // 2 - base[3]))
                        left += int(lone(a)[0].sum())
                    dots += int((a[..., 3] > 127).sum())
                    if not check:
                        c[:] = np.repeat(np.repeat(a, 2, 0), 2, 1)[:c.shape[0], :c.shape[1]]
    if check:
        print("먹선 외톨이 %.2f%% · 번진 가장자리 %.2f%% · 색이 %d개 넘는 그림 %d장" % (fixed / dots * 100, soft / dots * 100, RICH, rich))
        sys.exit(1 if fixed / dots > 0.01 or soft / dots > 0.01 or rich else 0)
    for p, px in sheets.items():
        Image.fromarray(px, "RGBA").save(p, lossless=True, quality=80, method=4, exact=False)
    print("먹선 정리: 외톨이 %d → %d (도트 %d)" % (fixed, left, dots))


if __name__ == "__main__":
    main()
