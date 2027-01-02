#!/usr/bin/env python3
"""도트 화면 수치 재기(docs/art/rework/VISUAL_QA_CHECKLIST.md): 밝기·채도·잡음·외톨이 도트.

쓰기: python3 tools/visual_measure.py <그림…> [--dot=2] [--box=x0,y0,x1,y1]
  --dot  화면 1도트가 몇 화소인가(tools/visual_shots.gd 캡처는 2)
  --phase 도트 경계가 그림 왼쪽 위에서 시작하지 않는 화면(창 캡처): 어긋남이 가장 적은 시작 자리를 찾아 잰다
  --max-off 어긋남%가 이 값을 넘으면 실패(종료 코드 1) — tools/check_props.sh
  --max-ghost 한 색 바닥의 옅은 헛윤곽(그림자도 먹선도 아닌 자국)%가 이 값을 넘으면 실패
  --mark 어긋난 도트를 붉게 칠한 그림을 이 폴더에 저장한다(무엇이 어긋났는지 찾기)
  --box  인물 상자(화소) — 몸 가운데와 둘레의 밝기 차·색차 ΔE(Oklab)도 낸다. 상자 하나, 그림 하나씩.
어긋남% = 한 도트 안의 화소끼리 색이 12(255 중) 넘게 다른 도트의 비율 — 그림이 도트 격자에서 벗어났거나 칸 크기가 다르다(믹셀). 인물도 도트에 앉으므로(2027-01-02 dot_seat.gd) 사람이 있는 화면도 잰다.
외톨이% = 위아래왼오른쪽 네 이웃 모두와 밝기가 0.05 넘게 다른 도트의 비율.
"""
import sys

import numpy as np
from PIL import Image

M1 = np.array([[.4122214708, .5363325363, .0514459929], [.2119034982, .6806995451, .1073969566], [.0883024619, .2817188376, .6299787005]])
M2 = np.array([[.2104542553, .793617785, -.0040720468], [1.9779984951, -2.428592205, .4505937099], [.0259040371, .7827717662, -.808675766]])


def oklab(a):
    c = a[..., :3] / 255.0
    lin = np.where(c <= .04045, c / 12.92, ((c + .055) / 1.055) ** 2.4)
    return np.cbrt(lin @ M1.T) @ M2.T


def box(x, r):
    p = np.pad(np.pad(x, r, mode="edge").cumsum(0).cumsum(1), ((1, 0), (1, 0)))
    k = 2 * r + 1
    return (p[k:, k:] - p[:-k, k:] - p[k:, :-k] + p[:-k, :-k]) / k / k


def main():
    opt = dict((a[2:] + "=1").split("=")[:2] for a in sys.argv[1:] if a.startswith("--"))
    dot = int(opt.get("dot", 2))
    fail = False
    print("그림 | 밝기 가운데 5% 95% | 채도 | 잡음 잔·중·큰 | 외톨이% | 어긋남%")
    for p in [a for a in sys.argv[1:] if not a.startswith("--")]:
        rgb = np.array(Image.open(p).convert("RGB"))
        if "phase" in opt:
            def miss(y, x):
                g = rgb[y:, x:].astype(int)
                g = g[:g.shape[0] // dot * dot, :g.shape[1] // dot * dot].reshape(g.shape[0] // dot, dot, -1, dot, 3)
                return ((g.max((1, 3)) - g.min((1, 3))).max(-1) > 12).mean()
            y0, x0 = min(((y, x) for y in range(dot) for x in range(dot)), key=lambda q: miss(*q))
            rgb = rgb[y0:, x0:]
        full = oklab(rgb)
        h, w = rgb.shape[0] // dot, rgb.shape[1] // dot
        cell = rgb[:h * dot, :w * dot].astype(int).reshape(h, dot, w, dot, 3)
        bad = (cell.max((1, 3)) - cell.min((1, 3))).max(-1) > 12
        off = bad.mean() * 100
        seen = (cell.max((1, 3, 4)) > 24).mean()
        if "max-off" in opt and (off > float(opt["max-off"]) or seen < .02):  # 아무것도 안 찍힌 그림은 통과가 아니다
            fail = True
            print("실패: %s 어긋남 %.2f%% · 그려진 도트 %.1f%%" % (p.split("/")[-1], off, seen * 100))
        if "max-ghost" in opt:  # 한 색 바닥(prop_gallery --bare)에서만: 이웃 도트와 옅게(3~12) 갈리고 둘 다 바닥 밝기인 자리 = 그림자도 먹선도 아닌 헛윤곽
            v = cell.mean((1, 3, 4))
            flat = np.abs(v - np.median(v)) < 22
            step = np.abs(np.diff(v, axis=1))[:-1]
            ghost = ((step > 2.5) & (step < 12) & flat[:-1, 1:] & flat[:-1, :-1]).mean() * 100
            print("%s 옅은 헛윤곽 %.2f%%" % (p.split("/")[-1], ghost))
            if ghost > float(opt["max-ghost"]):
                fail = True
                print("실패: 사물 둘레 바닥에 옅은 윤곽이 남았다")
        if "mark" in opt:
            g = (rgb[:h * dot, :w * dot] * .45).astype(np.uint8)
            g[bad.repeat(dot, 0).repeat(dot, 1)] = (255, 40, 40)
            Image.fromarray(g).save("%s/%s_mark.png" % (opt["mark"], p.split("/")[-1][:-4]))
        lab = full[::dot, ::dot]
        lum = lab[..., 0]
        b1, b2, b3 = box(lum, 1), box(lum, 4), box(lum, 16)
        near = np.minimum.reduce([np.abs(lum - np.roll(lum, s, ax)) for s in (1, -1) for ax in (0, 1)])
        print("%s | %.2f %.2f %.2f | %.3f | %.3f %.3f %.3f | %.1f | %.1f" % (p.split("/")[-1], np.median(lum), *np.percentile(lum, [5, 95]),
            np.hypot(lab[..., 1], lab[..., 2]).mean(), np.std(lum - b1), np.std(b1 - b2), np.std(b2 - b3), (near > .05).mean() * 100, off))
        if "box" in opt:
            x0, y0, x1, y1 = map(int, opt["box"].split(","))
            w, h = x1 - x0, y1 - y0
            body = full[y0 + h // 5:y1 - h // 6, x0 + w * 3 // 10:x1 - w * 3 // 10].reshape(-1, 3).mean(0)
            ring = np.zeros(full.shape[:2], bool)
            ring[max(0, y0 - h // 6):y1 + h // 6, max(0, x0 - w // 2):x1 + w // 2] = True
            ring[y0:y1, x0:x1] = False
            around = full[ring].mean(0)
            print("  몸 %.2f 둘레 %.2f 밝기 차 %+.2f 색차 %.3f" % (body[0], around[0], body[0] - around[0], np.linalg.norm(body - around)))

    sys.exit(1 if fail else 0)


if __name__ == "__main__":
    main()
