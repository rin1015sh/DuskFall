# 그래픽 일관성 검사(2026-12-22 그래픽 전면 개선 F). 재질 그림과 화면 캡처를 숫자로 본다 — 어긋난 것만 '주의'로 알린다.
#   재질: assets/ruin_tex/*.png  — 이웃 도트 대비(자글거림), 외톨이 점 비율(무작위 노이즈), 색 수, 이어짐(타일 끝), 명암 폭
#   장식: assets/pixel_decor/meadow.png·decor.png — 2×2 도트 격자를 지키나(밀도 혼용)
#   화면: --shots <폴더> — 캡처마다 가운데 밝기·명암 폭·1도트 잔대비(도트 = 화면 2px × 확대)
# 사용: python3 tools/art/check_art.py [--shots 폴더 --dot 2]     끝 코드 1 = 실패(격자 어긋남·이어짐 깨짐)
import glob, os, sys
import numpy as np
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
W = np.array([.2126, .7152, .0722])
CARDS = ("ivy", "leaves", "fern", "void", "glass")


def lum(a):
    return a[..., :3].astype(float) @ W


def noise(l):
    """이웃 대비 평균, 외톨이 점 비율(네 이웃 모두와 14 넘게 다른 도트)"""
    dx = np.abs(np.diff(l, axis=1)).mean()
    dy = np.abs(np.diff(l, axis=0)).mean()
    c = l[1:-1, 1:-1]
    n = np.stack([l[:-2, 1:-1], l[2:, 1:-1], l[1:-1, :-2], l[1:-1, 2:]])
    return (dx + dy) / 2, float(((n - c > 14).all(0) | (c - n > 14).all(0)).mean())


def main():
    bad = warn = 0
    print("재질                 이웃대비 외톨이%  색수  명암폭  이음")
    for p in sorted(glob.glob(os.path.join(ROOT, "assets/ruin_tex/*.png"))):
        k = os.path.basename(p)[:-4]
        a = np.asarray(Image.open(p).convert("RGBA"))
        if any(k.startswith(c) for c in CARDS) or (a[..., 3] < 255).any():
            continue
        l = lum(a)
        c, lone = noise(l)
        cols = len(np.unique(a[..., :3].reshape(-1, 3), axis=0))
        seam = max(np.abs(l[0] - l[-1]).mean() / max(1.0, np.abs(np.diff(l, axis=0)).mean(1).max()),
                   np.abs(l[:, 0] - l[:, -1]).mean() / max(1.0, np.abs(np.diff(l, axis=1)).mean(0).max()))
        lo, hi = np.percentile(l, [2, 98])
        why = []
        if c > 9: why.append("자글거림")
        if lone > .02: why.append("외톨이 점")
        if cols > 64: why.append("색 많음")
        if hi - lo < 8: why.append("밋밋함")
        if seam > 1.6: why.append("이음 어긋남")
        warn += bool(why)
        print(f"{k:20s} {c:7.1f} {lone * 100:7.2f} {cols:5d} {hi - lo:7.0f} {seam:6.2f}  {'주의: ' + ', '.join(why) if why else ''}")
    for n in ("meadow", "decor"):
        a = np.asarray(Image.open(os.path.join(ROOT, f"assets/pixel_decor/{n}.png")).convert("RGBA"))
        off = int((a[::2, ::2] != a[1::2, ::2]).any(-1).sum() + (a[::2, ::2] != a[::2, 1::2]).any(-1).sum())
        bad += off > 0
        print(f"{n}: 2×2 도트 격자 어긋남 {off} {'실패' if off else '통과'}")
    if "--shots" in sys.argv:
        d = sys.argv[sys.argv.index("--shots") + 1]
        s = int(sys.argv[sys.argv.index("--dot") + 1]) if "--dot" in sys.argv else 2
        print("화면                 가운데밝기  5%  95%  이웃대비 외톨이%")
        for p in sorted(glob.glob(os.path.join(d, "*.png"))):
            a = np.asarray(Image.open(p).convert("RGB"))
            h, w = a.shape[:2]
            l = lum(a[int(h * .03):int(h * .78), int(w * .09):int(w * .82)])[::s, ::s]  # 창 테두리 뺀 가운데
            c, lone = noise(l)
            q = np.percentile(l, [50, 5, 95])
            print(f"{os.path.basename(p)[:-4]:20s} {q[0]:8.0f} {q[1]:5.0f} {q[2]:4.0f} {c:8.1f} {lone * 100:7.2f}")
    print(f"주의 {warn} · 실패 {bad}")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
