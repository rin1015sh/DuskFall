#!/usr/bin/env python3
"""물건의 몸체가 떨리지 않게(2026-12-29): 여러 장으로 도는 키트 그림에서 불꽃·물·연기 자리만 장마다 다르게 두고, 몸체는 첫 장으로 맞춘다.
먹선·도트 변환이 장마다 따로 그려져 촛대·화로·석판 윤곽이 장마다 달랐다. 몸체가 통째로 옮겨 그려진 것은 여기서 못 고친다 — scenes/kit/dungeon_kit.gd STILL이 한 장으로 세운다.
움직여도 되는 자리 = 도트 원본(pixel_kit)에서 장마다 다른 곳. 원본부터 몸체가 떨리는 것(GLOW)은 밝은 곳만.
pixelize_kit.py·make_ink_props.py를 다시 돌린 뒤 돌린다: python3 tools/steady_frames.py && godot --headless --path . --import"""
import json
import os
import numpy as np
from PIL import Image

SRC = "assets/dungeon_kit/kit.json"
DIRS = ("assets/ink_kit", "assets/pixel_kit")  # 먹선부터 — 도트 원본이 '움직이는 자리'의 기준이라 나중에 고친다
# 그림 전체가 효과인 것(몸체가 없다)과 물에 뜬 것
EFFECT = set("""gutter ground_lava ground_water waterfall mist light_orb drift collapse_crack red_beam lightning flame candle_flame torch_flame smoke
dust_puff light_motes water_drip water_ripple water_glint light_flicker window_light crows light_shaft puddle rune_ring magic_energy forge_sparks
forge_smoke circle_fragments magic_circle glow_rune glow_crack rift portal mana_residue mana_orb wall_rune blade_trap pendulum gas_vent gas_vent_wall
flame_jet wall_flame seal_barrier seal_wall flotsam rune_trap death_tile crater""".split())
GLOW = {"ancient_machine", "drone_wreck"}
SMOKE = {"chimney"}  # 몸체 바깥(연기)만 움직인다


def grow(m, n):
    for _ in range(n):
        o = m.copy()
        o[1:] |= m[:-1]
        o[:-1] |= m[1:]
        o[:, 1:] |= m[:, :-1]
        o[:, :-1] |= m[:, 1:]
        m = o
    return m


def still_ids():
    src = open("scenes/kit/dungeon_kit.gd", encoding="utf8").read()
    return set(json.loads("[" + src.split("const STILL := [")[1].split("]")[0] + "]"))


def jobs(kit):
    still = still_ids()
    for i, a in kit["assets"].items():
        if i in EFFECT:
            continue
        for v, d in a.get("variants", {}).items():
            f = d.get("frames", []) if isinstance(d, dict) else []
            if len(f) > 1 and "%s.%s" % (i, v) not in still:
                yield i, v, a["sheet"], f


def stack(im, fr):
    """장마다 발 자리를 맞춘 겹(장, 높이, 너비, 4)과 각 장이 그 안에서 차지하는 자리"""
    left, top = max(f[4] for f in fr), max(f[5] for f in fr)
    w, h = int(left + max(f[2] - f[4] for f in fr)), int(top + max(f[3] - f[5] for f in fr))
    out = np.zeros((len(fr), h, w, 4), np.uint8)
    at = []
    for n, f in enumerate(fr):
        x, y = int(left - f[4]), int(top - f[5])
        out[n, y:y + f[3], x:x + f[2]] = im[f[1]:f[1] + f[3], f[0]:f[0] + f[2]]
        at.append((x, y))
    return out, at


def differs(s):
    p = s.astype(int)
    p[..., :3] = p[..., :3] * p[..., 3:] // 255
    return np.ptp(p, axis=0).max(-1) > 24


def main():
    kit = json.load(open(SRC, encoding="utf8"))
    px = {}
    masks = {}
    for i, v, sh, fr in jobs(kit):
        if sh not in px:
            px[sh] = np.array(Image.open("assets/pixel_kit/%s.webp" % sh).convert("RGBA"))
        s, _ = stack(px[sh], fr)
        if i in GLOW:
            rgb = s[..., :3].astype(int)
            m = ((rgb.max(-1) > 190) & (rgb.max(-1) - rgb.min(-1) > 50)).any(0)
        else:
            m = differs(s)
        masks[(i, v)] = grow(m, 1) if i not in SMOKE else m & (s[0][..., 3] < 200)
    for d in DIRS:
        sheets = {}
        dirty = {}
        for i, v, sh, fr in jobs(kit):
            path = "%s/%s.webp" % (d, sh)
            if not os.path.exists(path):
                continue
            if sh not in sheets:
                sheets[sh] = np.array(Image.open(path).convert("RGBA"))
            im = sheets[sh]
            s, at = stack(im, fr)
            m = masks[(i, v)]
            for n in range(1, len(fr)):
                f, (x, y) = fr[n], at[n]
                out = np.where(m[..., None], s[n], s[0])
                lost = int(((s[0][..., 3] > 200) & ~m).sum() - ((out[y:y + f[3], x:x + f[2]][..., 3] > 200) & ~m[y:y + f[3], x:x + f[2]]).sum())
                if lost:
                    print("  잘림 %s.%s %d장: %d도트 — STILL에 넣을 것" % (i, v, n, lost))
                new = out[y:y + f[3], x:x + f[2]]
                cur = im[f[1]:f[1] + f[3], f[0]:f[0] + f[2]]
                k = int((new != cur).any(-1).sum())
                if k:
                    dirty[sh] = dirty.get(sh, 0) + k
                    im[f[1]:f[1] + f[3], f[0]:f[0] + f[2]] = new
        for sh in dirty:
            Image.fromarray(sheets[sh]).save("%s/%s.webp" % (d, sh), lossless=True, quality=100, method=6, exact=True)
        print(d, dirty or "그대로")


main()
