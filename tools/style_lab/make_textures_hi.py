"""스타일 실험실 반실사 재질 — 1유닛 = 128px, 색(albedo) + 높이에서 뽑은 법선 맵(_n). 타일 감김.

python3 tools/style_lab/make_textures_hi.py  → tools/style_lab/tex_hi/*.png
색은 해질녘 팔레트 쪽(채도 눌림, 그늘 보라·빛 호박)으로 맞춘다. 디테일은 법선 맵이 빛을 받아 살린다.
"""
import os
import numpy as np
from PIL import Image, ImageDraw

ROOT = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(ROOT, "tex_hi")
RNG = np.random.default_rng(7)


def noise(size, cells, seed):
    """타일 감기는 값 잡음(무작위 격자를 3×3으로 이어 붙여 키운 뒤 가운데)."""
    r = np.random.default_rng(seed).random((cells, cells)).astype(np.float32)
    big = np.tile(r, (3, 3))
    im = Image.fromarray((big * 255).astype(np.uint8)).resize((size * 3, size * 3), Image.BICUBIC)
    a = np.asarray(im, np.float32)[size:2 * size, size:2 * size] / 255.0
    return a


def fbm(size, base, octaves, seed, gain=0.5):
    out = np.zeros((size, size), np.float32)
    amp, tot, c = 1.0, 0.0, base
    for o in range(octaves):
        out += noise(size, c, seed + o * 31) * amp
        tot += amp
        amp *= gain
        c *= 2
    return out / tot


def voronoi(size, n, seed, sy=1.0):
    """감기는 보로노이: (가장 가까운 거리, 두 번째와의 차 = 가장자리 거리, 칸 번호)."""
    r = np.random.default_rng(seed)
    pts = r.random((n, 2)) * size
    yy, xx = np.mgrid[0:size, 0:size].astype(np.float32)
    d1 = np.full((size, size), 1e9, np.float32)
    d2 = np.full((size, size), 1e9, np.float32)
    idx = np.zeros((size, size), np.int32)
    for i, (px, py) in enumerate(pts):
        for ox in (-size, 0, size):
            for oy in (-size, 0, size):
                d = np.sqrt((xx - px - ox) ** 2 + ((yy - py - oy) * sy) ** 2)
                m = d < d1
                d2 = np.where(m, d1, np.minimum(d2, d))
                idx = np.where(m, i, idx)
                d1 = np.where(m, d, d1)
    return d1, d2 - d1, idx


def lerp3(a, b, t):
    return a + (b - a) * t[..., None]


def col(h):
    h = h.lstrip("#")
    return np.array([int(h[i:i + 2], 16) for i in (0, 2, 4)], np.float32) / 255.0


def normal_from(h, strength):
    gx = (np.roll(h, -1, 1) - np.roll(h, 1, 1)) * strength
    gy = (np.roll(h, -1, 0) - np.roll(h, 1, 0)) * strength
    n = np.stack([-gx, gy, np.ones_like(h)], -1)
    n /= np.linalg.norm(n, axis=-1, keepdims=True)
    return n * 0.5 + 0.5


def save(name, rgb, h=None, strength=4.0, alpha=None):
    os.makedirs(OUT, exist_ok=True)
    a = np.clip(rgb, 0, 1)
    if alpha is not None:
        img = np.concatenate([a, alpha[..., None]], -1)
        Image.fromarray((img * 255).astype(np.uint8), "RGBA").save(os.path.join(OUT, name + ".png"))
    else:
        Image.fromarray((a * 255).astype(np.uint8), "RGB").save(os.path.join(OUT, name + ".png"))
    if h is not None:
        n = normal_from(h, strength)
        Image.fromarray((n * 255).astype(np.uint8), "RGB").save(os.path.join(OUT, name + "_n.png"))


def shade_by_height(rgb, h, k=0.35):
    """높이 굴곡에 따른 빛 굽기(왼쪽 위 밝게) — 빛이 약한 곳에서도 결이 읽히게 조금만."""
    gx = np.roll(h, 1, 1) - h
    gy = np.roll(h, 1, 0) - h
    s = (gx + gy) * 6.0
    return rgb * (1.0 + np.clip(s, -1, 1)[..., None] * k)


# ── 바닥 ───────────────────────────────────────────
def grass(size=512, seed=1):
    f = fbm(size, 4, 5, seed)
    f2 = fbm(size, 16, 3, seed + 9)
    dark, mid, light, dry = col("#2b4230"), col("#4b6a3a"), col("#6f8a46"), col("#8f8a52")
    rgb = lerp3(dark, mid, np.clip(f * 1.6 - 0.2, 0, 1))
    rgb = lerp3(rgb, light, np.clip((f2 - 0.55) * 3, 0, 1) * 0.6)
    rgb = lerp3(rgb, dry, np.clip((fbm(size, 3, 3, seed + 4) - 0.62) * 4, 0, 1) * 0.5)
    h = f * 0.3
    # 풀잎 획
    img = Image.new("L", (size, size), 0)
    dr = ImageDraw.Draw(img)
    r = np.random.default_rng(seed)
    for i in range(9000):
        x, y = r.random() * size, r.random() * size
        L = r.uniform(4, 11)
        a = r.uniform(-0.6, 0.6) - 1.5708
        x2, y2 = x + np.cos(a) * L, y + np.sin(a) * L
        v = int(r.uniform(90, 255))
        for ox in (-size, 0, size):
            for oy in (-size, 0, size):
                dr.line([(x + ox, y + oy), (x2 + ox, y2 + oy)], fill=v, width=1)
    blades = np.asarray(img, np.float32) / 255.0
    rgb = lerp3(rgb, rgb * 1.35 + 0.02, blades * 0.55)
    h = h + blades * 0.5
    rgb = shade_by_height(rgb, h, 0.25)
    save("grass", rgb, h, 3.0)


def dirt(size=512, seed=2, name="dirt", base=("#3e3029", "#6a5440", "#8f7652")):
    f = fbm(size, 6, 6, seed)
    rgb = lerp3(col(base[0]), col(base[1]), np.clip(f * 1.5 - 0.15, 0, 1))
    rgb = lerp3(rgb, col(base[2]), np.clip((fbm(size, 24, 2, seed + 3) - 0.6) * 3, 0, 1) * 0.5)
    h = f * 0.4
    d1, e, idx = voronoi(size, 220, seed + 7)
    peb = np.clip(1.0 - d1 / 4.5, 0, 1) * (np.random.default_rng(seed).random(220)[idx] > 0.5)
    h = h + peb * 0.8
    rgb = lerp3(rgb, col("#9a8a74"), peb * 0.6)
    rgb = shade_by_height(rgb, h, 0.4)
    save(name, rgb, h, 5.0)


def cobble(size=512, seed=3):
    d1, e, idx = voronoi(size, 150, seed)
    r = np.random.default_rng(seed)
    tone = r.random(150)[idx]
    dome = np.clip(e / 9.0, 0, 1) ** 0.6
    f = fbm(size, 32, 3, seed + 2)
    stone = lerp3(col("#4b4a50"), col("#8a857e"), tone * 0.7 + f * 0.3)
    gap = col("#2a2622")
    m = (e > 1.6).astype(np.float32)
    rgb = lerp3(gap[None, None, :] * np.ones_like(stone), stone, m)
    h = dome * m + f * 0.1
    rgb = lerp3(rgb, col("#3c4a32"), np.clip((fbm(size, 8, 2, seed + 5) - 0.6) * 4, 0, 1) * (1 - m) * 0.8)
    rgb = shade_by_height(rgb, h, 0.45)
    save("cobble", rgb, h, 7.0)


def slab(size=512, seed=4):
    r = np.random.default_rng(seed)
    h = np.zeros((size, size), np.float32)
    rgb = np.zeros((size, size, 3), np.float32)
    rows = [0, 120, 250, 380, 512]
    f = fbm(size, 16, 4, seed)
    for i in range(4):
        y0, y1 = rows[i], rows[i + 1]
        x = int(r.integers(0, 80))
        while x < size + 200:
            w = int(r.integers(110, 220))
            t = r.uniform(0.0, 1.0)
            c = lerp3(col("#5a585c")[None, :], col("#8c877e")[None, :], np.array([t]))[0]
            for yy in range(y0, y1):
                xs = np.arange(x, x + w) % size
                ey = min(yy - y0, y1 - 1 - yy)
                ex = np.minimum(np.arange(w), w - 1 - np.arange(w))
                edge = np.clip(np.minimum(ey, ex) / 6.0, 0, 1)
                h[yy, xs] = edge
                rgb[yy, xs] = c * (0.85 + 0.15 * edge[:, None]) if np.ndim(edge) else c
            x += w
    rgb = rgb * (0.8 + 0.4 * f[..., None])
    moss = np.clip((fbm(size, 6, 3, seed + 8) - 0.6) * 3, 0, 1) * (1 - h)
    rgb = lerp3(rgb, col("#4a5a34"), moss)
    h = h + f * 0.2
    rgb = shade_by_height(rgb, h, 0.4)
    save("slab", rgb, h, 6.0)


# ── 바위·돌 ─────────────────────────────────────────
def rock(size=512, seed=5, name="rock", pal=("#2e2c34", "#55525a", "#8a857f")):
    d1, e, idx = voronoi(size, 70, seed, sy=1.9)
    r = np.random.default_rng(seed)
    tone = r.random(70)[idx]
    f = fbm(size, 8, 6, seed + 1)
    strata = (np.sin(np.mgrid[0:size, 0:size][0] / size * np.pi * 2 * 9 + f * 6) * 0.5 + 0.5) * 0.25
    h = np.clip(e / 16.0, 0, 1) ** 0.7 * 0.9 + f * 0.6 + strata + fbm(size, 32, 3, seed + 5) * 0.25
    rgb = lerp3(col(pal[0]), col(pal[1]), np.clip(tone * 0.6 + f * 0.6, 0, 1))
    rgb = lerp3(rgb, col(pal[2]), np.clip(h - 0.75, 0, 1) * 1.6)
    crack = np.clip(1.0 - e / 3.0, 0, 1)
    rgb = lerp3(rgb, col("#1b1920"), crack * 0.85)
    moss = np.clip((fbm(size, 5, 3, seed + 9) - 0.58) * 3, 0, 1) * np.clip(h - 0.5, 0, 1)
    rgb = lerp3(rgb, col("#46583a"), moss)
    rgb = shade_by_height(rgb, h, 0.5)
    save(name, rgb, h, 6.0)


def masonry(size=512, seed=13):
    """줄 쌓기 돌(삼면 투영, 4유닛 = 512px, 줄 높이 0.5유닛)."""
    r = np.random.default_rng(seed)
    h = np.zeros((size, size), np.float32)
    rgb = np.zeros((size, size, 3), np.float32)
    rh = 64
    f = fbm(size, 16, 5, seed)
    for row in range(size // rh):
        y0 = row * rh
        x = -int(r.integers(0, 60))
        while x < size:
            w = int(r.integers(70, 130))
            t = r.uniform(0, 1)
            c = col("#4e4c52") * (1 - t) + col("#86807a") * t
            yy, xx = np.mgrid[y0:y0 + rh, x:x + w]
            ey = np.minimum(yy - y0, y0 + rh - 1 - yy)
            ex = np.minimum(xx - x, x + w - 1 - xx)
            edge = np.clip(np.minimum(ey, ex) / 7.0, 0, 1)
            xs = xx % size
            h[yy, xs] = edge * 0.8
            rgb[yy, xs] = c
            x += w
    gap = (h < 0.08)
    rgb = rgb * (0.75 + 0.5 * f[..., None])
    rgb[gap] = col("#26232a")
    moss = np.clip((fbm(size, 6, 3, seed + 4) - 0.6) * 3, 0, 1)
    rgb = lerp3(rgb, col("#46583a"), moss * 0.7)
    h = h + f * 0.25
    rgb = shade_by_height(rgb, h, 0.45)
    save("masonry", rgb, h, 6.0)


def block(size=256, seed=21, name="brick", top=False, moss=False):
    """돌 한 덩이 면(상자 UV 0~1)."""
    f = fbm(size, 8, 5, seed)
    yy, xx = np.mgrid[0:size, 0:size]
    ey = np.minimum(yy, size - 1 - yy) / (size if top else size / 2)
    ex = np.minimum(xx, size - 1 - xx) / size
    edge = np.clip(np.minimum(ey, ex) * 14, 0, 1)
    h = edge * 0.7 + f * 0.4
    rgb = lerp3(col("#4a4850"), col("#8e8880"), np.clip(f * 1.2 - 0.1, 0, 1))
    rgb = rgb * (0.78 + 0.22 * edge[..., None])
    chips = np.clip((fbm(size, 30, 2, seed + 3) - 0.7) * 5, 0, 1)
    rgb = lerp3(rgb, col("#3a3840"), chips * 0.6)
    if moss:
        m = np.clip((fbm(size, 4, 3, seed + 5) - 0.45) * 3, 0, 1)
        rgb = lerp3(rgb, col("#4c6038"), m)
        h = h + m * 0.2
    rgb = shade_by_height(rgb, h, 0.4)
    save(name, rgb, h, 5.0)


# ── 나무·천·기타 ───────────────────────────────────
def planks(size=256, seed=7):
    r = np.random.default_rng(seed)
    yy, xx = np.mgrid[0:size, 0:size]
    rgb = np.zeros((size, size, 3), np.float32)
    h = np.zeros((size, size), np.float32)
    grain = noise(size, 64, seed)
    gl = Image.fromarray((grain * 255).astype(np.uint8)).resize((size * 4, size // 4)).resize((size, size))
    g = np.asarray(gl, np.float32) / 255.0
    n = 4
    pw = size // n
    for p in range(n):
        y0 = p * pw
        t = r.uniform(0, 1)
        c = col("#5a4232") * (1 - t) + col("#8a6c4c") * t
        band = slice(y0, y0 + pw)
        e = np.minimum(yy[band] - y0, y0 + pw - 1 - yy[band]) / 4.0
        rgb[band] = c * (0.8 + 0.4 * g[band][..., None])
        h[band] = np.clip(e, 0, 1) * 0.6 + g[band] * 0.2
    rgb = shade_by_height(rgb, h, 0.4)
    save("planks", rgb, h, 5.0)


def bark(size=256, seed=8):
    g = fbm(size, 8, 5, seed)
    s = Image.fromarray((g * 255).astype(np.uint8)).resize((size // 6, size * 2)).resize((size, size), Image.BICUBIC)
    v = np.asarray(s, np.float32) / 255.0
    rgb = lerp3(col("#2a201c"), col("#6a5240"), v)
    save("bark", rgb, v, 6.0)


def roof(size=256, seed=9):
    yy, xx = np.mgrid[0:size, 0:size]
    rh = 32
    row = yy // rh
    off = (row % 2) * 16
    cx = ((xx + off) % 32) - 16
    cy = (yy % rh)
    d = np.sqrt((cx / 16.0) ** 2 + ((cy - 8) / 26.0) ** 2)
    h = np.clip(1 - d, 0, 1) * 0.7 + cy / rh * 0.3
    f = fbm(size, 16, 4, seed)
    rgb = lerp3(col("#4a2420"), col("#9a5438"), np.clip(h * 0.8 + f * 0.4, 0, 1))
    rgb[(cy > rh - 3)] *= 0.5
    save("roof", rgb, h, 5.0)


def plain(name, c0, c1, size=128, seed=0, scale=8, stripes=False, k=2.0):
    f = fbm(size, scale, 4, seed)
    rgb = lerp3(col(c0), col(c1), f)
    if stripes:
        xx = np.mgrid[0:size, 0:size][1]
        m = ((xx // (size // 8)) % 2 == 0)
        rgb[m] = lerp3(col("#d8ccb0"), col("#efe4c8"), f)[m]
    save(name, rgb, f, k)


def leaf_tuft(name, pal, size=128, seed=40):
    """잎 무리(알파): 작은 잎 타원 수백 장 — 위쪽 잎은 밝게, 아래·안쪽은 그늘."""
    r = np.random.default_rng(seed)
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    dr = ImageDraw.Draw(img)
    cx = cy = size / 2
    for i in range(420):
        a = r.uniform(0, 6.283)
        rr = abs(r.normal(0, 0.33)) * size * 0.5
        rr = min(rr, size * 0.42)
        x, y = cx + np.cos(a) * rr, cy + np.sin(a) * rr * 0.9
        L = r.uniform(5, 10)
        k = np.clip(0.5 - (y - cy) / size * 1.6 + r.normal(0, 0.15), 0, 1)
        c = pal[0] * (1 - k) + pal[1] * k
        c = tuple(int(v * 255) for v in c) + (255,)
        ang = r.uniform(0, 3.14)
        dx, dy = np.cos(ang) * L / 2, np.sin(ang) * L / 2
        dr.ellipse([x - L / 2, y - L / 4, x + L / 2, y + L / 4], fill=c)
    a = np.asarray(img, np.float32) / 255.0
    save(name, a[..., :3], a[..., 3] * 0.6, 3.0, alpha=a[..., 3])


def grass_card(size=64, seed=50):
    """풀 덤불 카드(알파): 뿌리에서 퍼지는 잎 — 아래 어둡고 끝 밝게(누런 끝)."""
    r = np.random.default_rng(seed)
    img = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    dr = ImageDraw.Draw(img)
    for i in range(46):
        bx = size / 2 + r.normal(0, size * 0.12)
        L = r.uniform(size * 0.35, size * 0.85)
        a = -1.5708 + r.normal(0, 0.38)
        tx, ty = bx + np.cos(a) * L, size - 1 + np.sin(a) * L
        steps = 10
        for s in range(steps):
            t0, t1 = s / steps, (s + 1) / steps
            c = col("#24382a") * (1 - t1) + col("#7e9a4c") * t1
            if t1 > 0.85:
                c = c * 0.6 + col("#a8a060") * 0.4
            dr.line([(bx + (tx - bx) * t0, size - 1 + (ty - size + 1) * t0), (bx + (tx - bx) * t1, size - 1 + (ty - size + 1) * t1)],
                    fill=tuple(int(v * 255) for v in c) + (255,), width=2 if t0 < 0.5 else 1)
    a = np.asarray(img, np.float32) / 255.0
    save("grass_card", a[..., :3], a[..., 3], 2.0, alpha=a[..., 3])


def main():
    grass()
    dirt()
    dirt(512, 9, "bed", ("#1e2226", "#33383a", "#4a4e4c"))
    cobble()
    slab()
    rock()
    rock(512, 15, "rock_warm", ("#2e2420", "#5e4a3a", "#9a7e60"))
    rock(256, 31, "rockb")
    masonry()
    block()
    block(256, 22, "brick_top", top=True)
    block(256, 23, "moss_top", top=True, moss=True)
    planks()
    bark()
    roof()
    plain("plaster", "#8a7c68", "#b8aa90", 256, 3, 6)
    plain("cloth", "#6e6450", "#a8987a", 128, 4, 16)
    plain("cloth_red", "#4a1e1a", "#8a3a2c", 128, 5, 16)
    plain("awning", "#6a2420", "#9c3a2e", 128, 6, 16, stripes=True)
    plain("barrel", "#4a3424", "#7a5a3c", 128, 7, 4)
    plain("iron", "#26242a", "#4a4850", 64, 8, 8)
    plain("window", "#e8a050", "#ffd890", 64, 9, 4, k=0.5)
    plain("fruit", "#7a2a1c", "#c25a30", 64, 10, 8)
    leaf_tuft("tuft", (col("#1c2e22"), col("#7a9a4a")))
    leaf_tuft("tuft_autumn", (col("#4a1e18"), col("#e09a50")), seed=41)
    grass_card()
    wf = fbm(256, 8, 4, 77)
    save("water_h", np.stack([wf] * 3, -1), wf, 8.0)
    os.rename(os.path.join(OUT, "water_h_n.png"), os.path.join(OUT, "water_n.png"))
    os.remove(os.path.join(OUT, "water_h.png"))
    print("hi textures done")


if __name__ == "__main__":
    main()
