"""활엽수 수관 그리개(2026-12-24 — 사용자: 잎 자체가 잔디와 안 맞음). 입체 계산은 ink_evergreen.volume을 같이 쓴다.

옛 잎(ink_tree.foliage)은 동글동글한 알갱이를 사방으로 찍어 브로콜리처럼 보였다(잔디·상록수는 한 방향으로 흐르는 결).
덩이 → 잎다발을 높이판에 놓고, 잎은 다발 가운데에서 바깥·아래로 흐르는 결로 끊는다. 한 결 = 한 색.
"""
import numpy as np
import ink_evergreen as E

# (dx, dy, 크기[, 납작함]): 위(뒤) → 아래(앞). 아래 덩이의 밝은 머리가 위 덩이의 어두운 밑을 가린다.
# 재는 법: python3 tools/art/ink_broad.py → 수관끼리 겹침(목표 0.75 이하). 2027-01-02: 어느 나무나 상자를 꽉 채운 둥근 사탕꼴이라(수관 겹침 0.78~0.86) 수형마다 새로 잡았다 — 치우친 머리, 빠져나온 가지, 덩이 사이로 보이는 굵은 가지.
PLANS = {
    # 둥근 활엽수: 왼쪽으로 부푼 머리, 오른쪽 아래로 처진 가지 하나
    "round": [(-0.5, -0.6, 0.36, 0.9), (0.02, -0.72, 0.3, 0.9), (-0.78, -0.2, 0.32), (-0.24, -0.2, 0.46, 0.9), (0.3, -0.34, 0.32), (-0.6, 0.18, 0.38), (0.0, 0.16, 0.38), (0.8, 0.02, 0.26, 0.75), (-0.34, 0.5, 0.3, 0.85), (0.5, 0.66, 0.2, 0.8)],
    # 참나무: 굵은 가지 셋이 벌린 넓은 층, 가운데가 트임
    "oak": [(0.02, -0.76, 0.34, 0.8), (-0.5, -0.56, 0.36, 0.8), (0.5, -0.5, 0.36, 0.8), (-0.04, -0.3, 0.34), (-0.78, -0.06, 0.32, 0.8), (0.76, -0.02, 0.32, 0.8), (-0.4, 0.14, 0.32, 0.85), (0.34, 0.2, 0.34, 0.85), (-0.7, 0.5, 0.25, 0.8), (0.7, 0.58, 0.22, 0.8)],
    # 물든 참나무: 높은 머리가 왼쪽으로 치우치고 오른쪽은 낮게 뻗은 가지
    "oak_b": [(-0.3, -0.76, 0.34, 0.8), (0.16, -0.62, 0.34, 0.8), (-0.68, -0.44, 0.32, 0.8), (-0.24, -0.26, 0.38), (0.54, -0.24, 0.3, 0.8), (-0.62, 0.06, 0.34, 0.8), (0.2, 0.1, 0.34, 0.85), (0.78, 0.22, 0.28, 0.75), (-0.36, 0.44, 0.3, 0.8), (0.5, 0.5, 0.26, 0.75)],
    # 자작: 위가 뾰족한 기둥, 덩이가 좌우로 번갈아 붙음
    "tall": [(0.2, -0.9, 0.18), (0.08, -0.7, 0.26), (0.28, -0.48, 0.28), (-0.2, -0.34, 0.32), (0.3, -0.14, 0.36), (-0.44, 0.06, 0.34), (0.56, 0.22, 0.32), (-0.02, 0.28, 0.4), (-0.5, 0.5, 0.3), (0.34, 0.62, 0.3), (-0.06, 0.8, 0.2)],
    # 어린 나무: 납작한 층 셋
    "umbrella": [(0.1, -0.66, 0.44, 0.62), (-0.36, -0.52, 0.34, 0.6), (-0.52, -0.02, 0.42, 0.56), (0.44, -0.14, 0.44, 0.56), (0.0, 0.02, 0.36, 0.6), (0.62, 0.42, 0.34, 0.52), (-0.26, 0.46, 0.38, 0.52)],
    # 과실나무: 밑동에서 갈라져 좌우 두 머리, 가운데가 벌어짐
    "orchard": [(0.06, -0.14, 0.27), (-0.5, -0.52, 0.36), (0.56, -0.68, 0.3), (-0.78, -0.12, 0.3), (-0.4, -0.02, 0.36), (0.52, -0.24, 0.36), (0.82, 0.14, 0.26), (-0.66, 0.38, 0.32), (0.34, 0.26, 0.34), (0.74, 0.58, 0.24), (-0.16, 0.5, 0.26)],
    # 바람 맞은 나무: 오른쪽으로 쏠린 머리, 왼쪽은 낮은 가지 하나
    "wind": [(0.2, -0.74, 0.34, 0.85), (0.62, -0.48, 0.34, 0.8), (-0.16, -0.46, 0.38, 0.85), (0.32, -0.2, 0.42, 0.85), (0.8, 0.0, 0.28, 0.75), (-0.42, 0.02, 0.36, 0.85), (0.12, 0.2, 0.38, 0.85), (-0.78, 0.36, 0.25, 0.75), (0.56, 0.42, 0.28, 0.75), (-0.2, 0.58, 0.26, 0.8)],
}
CORE = {"round": 0.6, "oak": 0.46, "oak_b": 0.46, "tall": 0.5, "umbrella": 0.5, "orchard": 0.42, "wind": 0.5}  # 속 그늘의 크기(작을수록 틈으로 가지가 보인다)

# 결: (다발 크기 도트, 다발 수 배율, 잎 길이, 잎 폭, 잎 간격, 덩이 면 세기, 다발 면 세기)
STYLES = {
    "blade": dict(tuft=4.2, many=1.25, needle=3.8, wide=0, sp=1.9, mass=0.62, own=0.34),   # 풀잎 결
    "leaf": dict(tuft=5.6, many=0.85, needle=4.0, wide=1, sp=3.1, mass=0.66, own=0.36),    # 뾰족한 넓은 잎
    "bush": dict(tuft=4.4, many=0.95, needle=3.2, wide=1, sp=2.7, mass=0.6, own=0.38),    # 덤불·덩굴: 잎이 작다
}

STYLE = "leaf"  # 게임에 쓰는 결


def plan(r, kind, cx, cy, rx, ry):
    m = min(rx, ry)
    out = []
    side = -1 if kind.endswith("~") else 1  # "~" = 좌우를 뒤집은 수형(물든 나무 — 푸른 나무와 같은 윤곽이 나란히 서지 않게)
    for dx, dy, s, *flat in PLANS.get(kind.rstrip("~"), PLANS["round"]):
        dx *= side
        dx, dy, s = dx + r.uniform(-0.05, 0.05), dy + r.uniform(-0.05, 0.05), s * r.uniform(0.94, 1.08)
        z = np.sqrt(max(0.05, 1 - dx * dx - dy * dy)) * m * 0.72 + dy * m * 0.55
        a, b = s * (rx * 0.6 + m * 0.4), s * (ry * 0.35 + m * 0.65) * 0.9 * (flat[0] if flat else 1.0)
        out.append((float(np.clip(cx + dx * rx, cx - rx + a, cx + rx - a)), float(np.clip(cy + dy * ry, cy - ry + b, cy + ry - b)), z, a, b))
    return out


def crown(p, masses, pal, body, style="leaf", base=2.45, holes=0.0, core=0.75):
    r, st = p.r, STYLES[style]
    cx, cy, rx, ry = body
    balls = [(cx + rx * 0.04, cy + ry * 0.05, -10.0, rx * core, ry * core, np.pi / 2, np.array([0.3, 0.5, 0.4]), -2.0)]  # 속: 깊은 그늘
    for mx, my, mz, a, b in masses:
        n = max(8, int(a * b * 3.2 / st["tuft"] ** 2 * st["many"]))
        for k in range(n):
            t, d = k * 2.39996 + mx, np.sqrt((k + 0.5) / n) * 0.92
            ux, uy = np.cos(t) * d, np.sin(t) * d
            dome = np.sqrt(1 - d * d)
            x, y = mx + ux * a * 0.9 + r.uniform(-0.8, 0.8), my + uy * b * 0.9 + r.uniform(-0.8, 0.8)
            gx, gy = (x - cx) / rx, (y - cy) / ry
            nn = np.array([ux * st["mass"] + gx * 0.62, uy * st["mass"] + gy * 0.66 - 0.05, dome * 0.55 + 0.2])
            nn = nn / np.linalg.norm(nn)
            if holes and r.random() < holes:
                continue
            s = st["tuft"] * r.uniform(0.85, 1.18)
            ang = np.arctan2(uy * 0.8 + 0.55, ux * 1.05 + r.uniform(-0.15, 0.15))
            balls.append((x, y, mz + dome * min(a, b) * 0.85, s, s * 0.82, ang, nn, -2.4 * np.clip(uy - 0.1, 0, 1) - 0.9 * np.clip(ux - 0.3, 0, 1) + (0.55 if uy < -0.3 and ux < 0.4 else 0.0)))
    E.volume(p, balls, pal, base=base, needle=st["needle"], sp=st["sp"], wide=st["wide"], own=st["own"])


def clump(p, masses, pal, style="leaf", base=2.6, holes=0.0):
    """덤불·덩굴 잎 뭉치(둘레를 덩이들에서 잡는다)."""
    x0, x1 = min(m[0] - m[3] for m in masses), max(m[0] + m[3] for m in masses)
    y0, y1 = min(m[1] - m[4] for m in masses), max(m[1] + m[4] for m in masses)
    # 잎 끝이 덩이 밖으로 3도트쯤 나온다 → 그림 칸에 잘리지 않게 덩이를 그만큼 안으로
    masses = [(float(np.clip(x, a, p.w - a)), max(y, b + 1.0), z, max(a - 2.5, 2.0), max(b - 2.5, 2.0)) for x, y, z, a, b in masses]
    crown(p, masses, pal, ((x0 + x1) / 2, (y0 + y1) / 2, max((x1 - x0) / 2, 1), max((y1 - y0) / 2, 1)), style, base, holes)


def _overlap(limit=0.75):
    """구운 시트에서 활엽수 수관끼리 겹치는 정도(위 2/3를 같은 네모에 맞춰 겹친 넓이 ÷ 합친 넓이)."""
    import json
    from pathlib import Path
    from PIL import Image
    root = Path(__file__).resolve().parents[2]
    kit = json.load(open(root / "assets/dungeon_kit/kit.json"))["assets"]
    sil = {}
    for name in ("tree_broadleaf", "tree_russet"):
        sheet = np.array(Image.open(root / ("assets/ink_kit/%s.webp" % kit[name]["sheet"])).convert("RGBA"))[..., 3] > 128
        for v, d in kit[name]["variants"].items():
            if v == "bare":
                continue
            x, y, w, h = (int(q) for q in d["frames"][0][:4])
            a = sheet[y:y + h, x:x + w][:int(h * 0.66)]
            ys, xs = np.where(a)
            a = a[ys.min():ys.max() + 1, xs.min():xs.max() + 1]
            sil["%s.%s" % (name[5:], v)] = np.array(Image.fromarray((a * 255).astype("uint8")).resize((64, 64))) > 128
    ks = list(sil)
    rows = sorted((((sil[a] & sil[b]).sum() / (sil[a] | sil[b]).sum(), a, b) for i, a in enumerate(ks) for b in ks[i + 1:]), reverse=True)
    for k, a, b in rows[:5]:
        print("%.2f %s ~ %s" % (k, a, b))
    print("실패" if rows[0][0] > limit else "통과", "%d쌍 · 가장 큰 겹침 %.2f · 목표 %.2f 이하" % (len(rows), rows[0][0], limit))
    return rows[0][0] <= limit


if __name__ == "__main__":
    raise SystemExit(0 if _overlap() else 1)
