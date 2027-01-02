"""먹선 화풍 그림을 정해진 차례로 모두 다시 굽는다(기준 문서 docs/art/INK_STYLE.md).

python3 tools/art/build_ink.py          모두 다시 굽기(뒤에 godot --headless --path . --import)
python3 tools/art/build_ink.py --check  다시 구워 저장소 그림과 도트까지 같은지 확인(파일은 원래대로 돌려놓음)
"""
import os
import subprocess
import sys
import numpy as np
from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))
STEPS = ["make_ink_textures.py", "make_ink_skins.py", "make_ink_flora.py", "ink_more.py", "make_ink_ground.py", "make_ink_cave.py", "make_ink_wild.py", "make_ink_dress.py", "make_ink_walls.py", "make_ink_props.py", "make_ink_trace.py", "make_ink_temple.py", "../steady_frames.py", "ink_hollows.py", "ink_snowfoot.py", "ink_tidy.py"]  # flora → ground → cave → wild 차례(같은 시트에 이어 그림). steady_frames는 소품을 다 그린 뒤, 정리(hollows·snowfoot·tidy) 앞
DIRS = [os.path.join(ROOT, "assets", d) for d in ("ink_tex", "ink_kit")]


def files():
    return sorted(os.path.join(d, f) for d in DIRS for f in os.listdir(d) if f.endswith((".png", ".webp", ".json")))


def same(p, old):
    new = open(p, "rb").read()
    if new == old:
        return True
    if p.endswith(".json"):
        return False
    import io
    a, b = (np.asarray(Image.open(io.BytesIO(x)).convert("RGBA")) for x in (old, new))
    return a.shape == b.shape and bool((a == b).all())


def main():
    check = "--check" in sys.argv
    before = {p: open(p, "rb").read() for p in files()}
    try:
        for s in STEPS:
            subprocess.run([sys.executable, os.path.join(HERE, s)], check=True, cwd=ROOT)
        diff = [os.path.relpath(p, ROOT) for p in files() if p not in before or not same(p, before[p])]
    finally:
        if check:
            for p, b in before.items():
                open(p, "wb").write(b)
    if check:
        print("먹선 그림 확인 —", "모두 같음 (%d장)" % len(before) if not diff else "다름: " + ", ".join(diff))
        sys.exit(1 if diff else 0)


if __name__ == "__main__":
    main()
