"""메인 메뉴 일러스트 그리기 도구(2026-12-20) — tools/art/make_title_art.py가 쓴다.

도트 그림 규칙(ART_DIRECTION 2절): 색은 정해 둔 계단(ramp)에서만 고르고, 매끄러운 변화는 4×4 바이어 디더로 끊는다.
반투명 없음(빛 판만 예외) — 층마다 알파는 0 또는 255.
"""
import numpy as np
from PIL import Image, ImageDraw

BAYER = (np.array([[0, 8, 2, 10], [12, 4, 14, 6], [3, 11, 1, 9], [15, 7, 13, 5]], np.float32) + 0.5) / 16.0 - 0.5


def hx(c):
    c = c.lstrip("#")
    return np.array([int(c[i:i + 2], 16) for i in (0, 2, 4)], np.float32)


def ramp(*cs):
    return np.stack([hx(c) for c in cs])


def bayer(h, w, ox=0, oy=0):
    yy = (np.arange(h)[:, None] + oy) % 4
    xx = (np.arange(w)[None, :] + ox) % 4
    return BAYER[yy, xx]


def pick(t, rp, dither=1.0, oy=0):
    """t(0~1 배열) → 계단 색(디더). 결과 HxWx3."""
    n = len(rp)
    h, w = t.shape
    v = np.clip(t, 0.0, 1.0) * (n - 1) + bayer(h, w, 0, oy) * dither
    i = np.clip(np.rint(v), 0, n - 1).astype(np.int32)
    return rp[i]


class Layer:
    """RGBA 도트 판(알파 0/255)."""

    def __init__(self, w, h):
        self.w, self.h = w, h
        self.rgb = np.zeros((h, w, 3), np.float32)
        self.a = np.zeros((h, w), bool)

    def put(self, mask, col):
        """mask(bool HxW)에 색(3 또는 HxWx3)을 칠한다."""
        if np.ndim(col) == 1:
            self.rgb[mask] = col
        else:
            self.rgb[mask] = col[mask]
        self.a |= mask

    def erase(self, mask):
        self.a &= ~mask

    def image(self):
        out = np.zeros((self.h, self.w, 4), np.uint8)
        out[..., :3] = np.clip(np.rint(self.rgb), 0, 255).astype(np.uint8)
        out[..., 3] = np.where(self.a, 255, 0)
        return Image.fromarray(out, "RGBA")


def poly_mask(w, h, pts):
    im = Image.new("L", (w, h), 0)
    ImageDraw.Draw(im).polygon([tuple(map(float, p)) for p in pts], fill=255)
    return np.array(im) > 127


def ellipse_mask(w, h, cx, cy, rx, ry):
    yy, xx = np.mgrid[0:h, 0:w]
    return ((xx + 0.5 - cx) / rx) ** 2 + ((yy + 0.5 - cy) / ry) ** 2 <= 1.0


def rect_mask(w, h, x0, y0, x1, y1):
    m = np.zeros((h, w), bool)
    m[max(0, int(y0)):max(0, int(y1)), max(0, int(x0)):max(0, int(x1))] = True
    return m


def line_mask(w, h, pts, width=1):
    im = Image.new("L", (w, h), 0)
    ImageDraw.Draw(im).line([tuple(map(float, p)) for p in pts], fill=255, width=width)
    return np.array(im) > 127


def noise(h, w, cell, seed, wrap_x=False):
    """값 잡음 0~1(cell = 잡음 한 칸 도트 수)."""
    rng = np.random.default_rng(seed)
    gh = int(np.ceil(h / cell)) + 2
    gw = int(np.ceil(w / cell)) + 2
    if wrap_x:
        gw = int(round(w / cell))
        g = rng.random((gh, gw)).astype(np.float32)
        g = np.concatenate([g, g[:, :2]], axis=1)
    else:
        g = rng.random((gh, gw)).astype(np.float32)
    ys = np.arange(h) / cell
    xs = np.arange(w) / cell
    y0 = np.floor(ys).astype(int)
    x0 = np.floor(xs).astype(int)
    fy = ys - y0
    fx = xs - x0
    fy = fy * fy * (3 - 2 * fy)
    fx = fx * fx * (3 - 2 * fx)
    a = g[y0][:, x0]
    b = g[y0][:, x0 + 1]
    c = g[y0 + 1][:, x0]
    d = g[y0 + 1][:, x0 + 1]
    top = a + (b - a) * fx[None, :]
    bot = c + (d - c) * fx[None, :]
    return top + (bot - top) * fy[:, None]


def fbm(h, w, cell, seed, octaves=4, wrap_x=False):
    out = np.zeros((h, w), np.float32)
    amp, tot = 1.0, 0.0
    for o in range(octaves):
        c = max(1.0, cell / (2 ** o))
        out += noise(h, w, c, seed + o * 101, wrap_x) * amp
        tot += amp
        amp *= 0.5
    return out / tot


def noise1(n, cell, seed, octaves=3):
    return fbm(1, n, cell, seed, octaves)[0]


def blur(m, r):
    """상자 흐림(반지름 r) — 0~1 실수."""
    a = m.astype(np.float32)
    for axis in (0, 1):
        c = np.cumsum(np.pad(a, [(r + 1, r) if ax == axis else (0, 0) for ax in (0, 1)], mode="edge"), axis=axis)
        if axis == 0:
            a = (c[2 * r + 1:] - c[:-2 * r - 1]) / (2 * r + 1)
        else:
            a = (c[:, 2 * r + 1:] - c[:, :-2 * r - 1]) / (2 * r + 1)
    return a


def shift(m, dx, dy, fill=False):
    out = np.full_like(m, fill)
    h, w = m.shape
    ys = slice(max(0, dy), h + min(0, dy))
    yd = slice(max(0, -dy), h + min(0, -dy))
    xs = slice(max(0, dx), w + min(0, dx))
    xd = slice(max(0, -dx), w + min(0, -dx))
    out[ys, xs] = m[yd, xd]
    return out


def edge(m, dx, dy):
    """빛 쪽(dx, dy 방향) 가장자리: m 안이고 그쪽 이웃이 밖인 칸."""
    return m & ~shift(m, -dx, -dy)


def lit_shade(mask, lx, ly, r=4):
    """덩이 음영 0~1: 빛 쪽(lx, ly — 빛이 오는 방향 도트)일수록 1. 흐린 덩이의 기울기."""
    b = blur(mask, r)
    g = np.roll(np.roll(b, -ly, 0), -lx, 1)  # g[p] = b[p + 빛 방향]
    s = 0.5 + (b - g) * (1.6 * r / max(1.0, float(abs(lx) + abs(ly))))
    return np.clip(s, 0, 1)


def mix(a, b, t):
    t = np.asarray(t, np.float32)
    if t.ndim == 2:
        t = t[..., None]
    return a + (b - a) * t
