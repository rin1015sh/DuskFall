#!/usr/bin/env python3
"""눈 모양 시트(캐릭터 생성 외형 — 첨부 눈 예시 화풍): assets/ui/creation/eyes.png
칸 하나 = 화면 왼쪽 눈 5×6도트(맨 윗줄 = 눈썹). 오른쪽 눈은 좌우 뒤집어 쓴다.
색은 열쇠 색으로 굽고 그리는 쪽(scenes/ui/pixel_portrait.gd)이 바꿔 칠한다:
  B 눈썹(빨강 → 머리색 그늘) · L 눈매 선(검정 → 아주 어두운 색) · W 흰자 · I 눈동자(파랑 → 눈 색) · P 동공(남색 → 눈 색 어두운 쪽)
  H 빛점(하늘 → 밝은 눈 색) · S 눈 밑 그늘(자홍 → 피부 그늘)
순서는 data/rules/appearance.json eye_styles cell과 같다. 실행: python3 tools/make_eyes.py
"""
from PIL import Image
import os

STYLES = [
    # round
    [".BBB.", ".....", "LLLL.", "WIPW.", "WIHW.", ".SS.."],
    # almond
    [".BBBB", ".....", ".LLLL", "WIPL.", ".IIS.", "....."],
    # narrow
    ["BBBB.", ".....", "LLLLL", "WIPIW", ".SSS.", "....."],
    # sleepy
    [".BBB.", ".....", ".....", "LLLLL", "WIPIW", ".SSS."],
    # sharp
    ["B....", ".BBB.", "...LL", "LLIP.", ".WIS.", "....."],
    # wide
    [".BBB.", "LLLL.", "WIPW.", "WIIW.", "WHIW.", ".SS.."],
    # lashes
    ["..BB.", "L...L", "LLLLL", "WIPW.", "WIHW.", ".SS.."],
    # fierce
    ["BB...", ".BBB.", "LLLL.", "IPIW.", "LLL..", "....."],
]
KEY = {"B": (255, 0, 0, 255), "L": (0, 0, 0, 255), "W": (255, 255, 255, 255), "I": (0, 0, 255, 255),
       "P": (0, 0, 128, 255), "H": (0, 255, 255, 255), "S": (255, 0, 255, 255), ".": (0, 0, 0, 0)}
CW, CH = 5, 6


def main() -> None:
    img = Image.new("RGBA", (CW * len(STYLES), CH), (0, 0, 0, 0))
    for i, rows in enumerate(STYLES):
        assert len(rows) == CH and all(len(r) == CW for r in rows), i
        for y, row in enumerate(rows):
            for x, ch in enumerate(row):
                img.putpixel((i * CW + x, y), KEY[ch])
    out = os.path.join(os.path.dirname(__file__), "..", "assets", "ui", "creation", "eyes.png")
    img.save(out)
    print("saved", os.path.normpath(out), img.size)


if __name__ == "__main__":
    main()
