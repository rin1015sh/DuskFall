#!/usr/bin/env python3
"""주사위 소리(판정 창): 단단한 수지 주사위가 나무 판에 튀는 소리 셋 + 멎는 소리 하나를 지어낸다.
   python3 tools/audio/make_dice.py → assets/audio/sfx/dice_tap_1~3.ogg · dice_settle.ogg (씨앗 고정 — 늘 같은 소리)"""
import os
import subprocess
import wave

import numpy as np

SR = 44100
OUT = os.path.join(os.path.dirname(__file__), "..", "..", "assets", "audio", "sfx")


def tap(rng, pitch, gain, length=0.16):
    """부딪는 순간의 짧은 딸깍(잡음) + 주사위 몸의 울림(높은 음 셋) + 판의 낮은 울림"""
    t = np.arange(int(SR * length)) / SR
    click = np.convolve(rng.normal(size=t.size), [0.5, -0.5], "same") * np.exp(-t * 900) * 0.8
    body = sum(a * np.sin(2 * np.pi * f * pitch * t + rng.uniform(0, 6)) * np.exp(-t * d)
               for f, a, d in [(2350, 0.42, 120), (3720, 0.26, 170), (5480, 0.14, 230)])
    board = sum(a * np.sin(2 * np.pi * f * t) * np.exp(-t * d) for f, a, d in [(178, 0.5, 42), (315, 0.32, 60), (540, 0.18, 85)])
    return (click + body + board) * gain


def save(name, x):
    x = np.concatenate([x, np.zeros(int(SR * 0.05))])
    x = np.clip(x / np.abs(x).max() * 0.72, -1, 1)
    tmp = "/tmp/%s.wav" % name
    with wave.open(tmp, "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes((x * 32767).astype("<i2").tobytes())
    subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", tmp, "-c:a", "libvorbis", "-q:a", "4", "-map_metadata", "-1",
                    "-fflags", "+bitexact", "-flags:a", "+bitexact", os.path.join(OUT, name + ".ogg")], check=True)
    os.remove(tmp)


def main():
    rng = np.random.default_rng(20)
    for i, p in enumerate([1.0, 0.91, 1.12]):
        save("dice_tap_%d" % (i + 1), tap(rng, p, 1.0))
    out = np.zeros(int(SR * 0.42))  # 멎기: 모서리로 두어 번 달그락
    for at, g, p in [(0.0, 1.0, 0.96), (0.085, 0.55, 1.05), (0.145, 0.32, 1.1), (0.185, 0.17, 1.14)]:
        s = tap(rng, p, g)
        i = int(at * SR)
        out[i:i + s.size] += s[:out.size - i]
    save("dice_settle", out)


if __name__ == "__main__":
    main()
