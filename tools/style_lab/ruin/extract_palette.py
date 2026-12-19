"""참고 그림에서 색 팔레트를 뽑는다(k-평균, 밝기 무게) — 그림 자체는 저장소에 넣지 않고 색 목록만 남긴다.

python3 tools/style_lab/ruin/extract_palette.py <이름> <그림> [색 수]  → tools/style_lab/ruin/pal/<이름>.json
"""
import json, os, sys
import numpy as np
from PIL import Image


def kmeans(px, k, it=24, seed=1):
    rng = np.random.default_rng(seed)
    # k-means++ 비슷하게: 밝기 고루 뽑기
    lum = px @ np.array([0.3, 0.55, 0.15])
    order = np.argsort(lum)
    c = px[order[np.linspace(0, len(px) - 1, k).astype(int)]].copy()
    for _ in range(it):
        d = ((px[:, None, :] - c[None]) ** 2).sum(-1)
        a = d.argmin(1)
        for j in range(k):
            m = a == j
            if m.any():
                c[j] = px[m].mean(0)
            else:
                c[j] = px[rng.integers(len(px))]
    cnt = np.bincount(a, minlength=k)
    return c, cnt


def main():
    name, path = sys.argv[1], sys.argv[2]
    k = int(sys.argv[3]) if len(sys.argv) > 3 else 40
    im = Image.open(path).convert("RGB")
    im.thumbnail((220, 220))
    px = np.asarray(im, dtype=np.float32).reshape(-1, 3) / 255.0
    # 아래 구석 글씨(워터마크) 줄 빼기
    h = im.size[1]
    px = px[: int(len(px) * 0.96)]
    c, cnt = kmeans(px, k)
    keep = cnt > len(px) * 0.002
    c = c[keep]
    lum = c @ np.array([0.3, 0.55, 0.15])
    c = c[np.argsort(lum)]
    cols = ["#%02x%02x%02x" % tuple(int(round(v * 255)) for v in col) for col in c]
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "pal", name + ".json")
    json.dump({"source": "참고 그림 색 추출(k-평균)", "colors": cols}, open(out, "w"), ensure_ascii=False, indent=1)
    print(name, len(cols))


if __name__ == "__main__":
    main()
