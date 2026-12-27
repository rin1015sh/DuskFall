#!/usr/bin/env python3
"""풀벌레 소리 합성(결말의 '일곱째 종의 침묵' — 2026-12-27): python3 tools/audio/make_insects.py
assets/audio/ambience/first_cricket.ogg  15년 만에 처음 우는 한 마리(머뭇거리다 자리를 잡는다)
assets/audio/ambience/night_insects.ogg  밤 들판(이음새 없는 고리)
귀뚜라미 한 마리 = 4~5kHz 소리를 날개짓 세 번으로 끊은 짧은 떨림. numpy·ffmpeg만 쓴다."""
import subprocess
import numpy as np

SR = 44100
OUT = "assets/audio/ambience/"


def chirp(freq, pulses, rng):
    """날개짓 몇 번 = 떨림 하나"""
    out = []
    for i in range(pulses):
        n = int(SR * 0.017)
        t = np.arange(n) / SR
        f = freq * (1.0 - 0.012 * t / t[-1])
        env = np.sin(np.pi * np.linspace(0, 1, n)) ** 1.4 * (0.6 + 0.4 * i / max(1, pulses - 1))
        s = np.sin(2 * np.pi * np.cumsum(f) / SR) + 0.08 * np.sin(4 * np.pi * np.cumsum(f) / SR)
        out += [s * env, np.zeros(int(SR * (0.021 + rng.uniform(-0.001, 0.001))))]
    return np.concatenate(out)


def put(buf, at, s, vol, pan):
    """고리로 감아 넣는다(끝을 넘으면 앞으로)"""
    idx = (int(at * SR) + np.arange(len(s))) % len(buf)
    buf[idx, 0] += s * vol * np.sqrt(1 - pan)
    buf[idx, 1] += s * vol * np.sqrt(pan)


def write(name, buf, peak):
    buf = buf / np.abs(buf).max() * peak
    p = subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-f", "f32le", "-ar", str(SR), "-ac", "2", "-i", "-",
                        "-c:a", "libvorbis", "-q:a", "3", OUT + name + ".ogg"], input=buf.astype("<f4").tobytes())
    p.check_returncode()


def first():
    rng = np.random.default_rng(15)
    buf = np.zeros((int(SR * 7.0), 2))
    for at, pulses, vol in [(0.2, 1, 0.35), (1.5, 2, 0.5), (2.9, 2, 0.6), (3.6, 3, 0.8), (4.15, 3, 0.9), (4.7, 3, 1.0), (5.25, 3, 1.0), (5.8, 3, 1.0), (6.35, 3, 0.9)]:
        put(buf, at, chirp(4450, pulses, rng), vol, 0.38)
    write("first_cricket", buf, 0.5)


def night():
    rng = np.random.default_rng(7)
    sec = 16.0
    buf = np.zeros((int(SR * sec), 2))
    # 가까운 셋 — 저마다 제 박자(고리 길이에 딱 떨어지는 수만큼)
    for freq, n, vol, pan, pulses in [(4450, 29, 1.0, 0.38, 3), (4720, 25, 0.55, 0.78, 3), (4180, 21, 0.45, 0.12, 4)]:
        for i in range(n):
            if rng.random() > 0.07:
                put(buf, i * sec / n + rng.uniform(-0.02, 0.02), chirp(freq, pulses, rng), vol * rng.uniform(0.85, 1.0), pan)
    # 먼 여럿
    for k in range(9):
        freq, n, pan = rng.uniform(3900, 5200), int(rng.integers(24, 40)), rng.uniform(0.05, 0.95)
        for i in range(n):
            put(buf, i * sec / n + rng.uniform(0, 0.1), chirp(freq, 3, rng), 0.10, pan)
    # 풀숲에서 길게 떠는 것: 크기가 천천히 오르내린다
    t = np.arange(len(buf)) / SR
    trill = np.sin(2 * np.pi * 3450 * t) * (0.5 + 0.5 * np.sin(2 * np.pi * 38 * t)) ** 2 * (0.5 - 0.5 * np.cos(2 * np.pi * t / 8.0))
    buf[:, 0] += trill * 0.05
    buf[:, 1] += trill * 0.08
    write("night_insects", buf, 0.4)


first()
night()
