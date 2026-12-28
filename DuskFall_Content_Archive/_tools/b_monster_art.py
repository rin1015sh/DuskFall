"""몬스터 외형 그림: 게임이 쓰는 인형을 네 자세(앞·옆·뒤·공격)로 찍은 것을 explorer/monsters/<id>.webp(손실 없음)로 옮긴다.
  1. xvfb-run -a godot --path . --rendering-driver opengl3 res://tools/monster_shots.tscn -- --out=<찍은 폴더>   (저장소 맨 위에서, 1분쯤)
  2. python3 -B b_monster_art.py <찍은 폴더>
바뀐 그림만 다시 쓴다. 게임에서 없어진 몬스터의 그림은 치운다."""
import glob, json, os, sys
from PIL import Image

OUT = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'explorer', 'monsters')


def main(shots):
    os.makedirs(OUT, exist_ok=True)
    idx = json.load(open(shots + '/index.json'))
    n = 0
    for i in idx:
        new, to = Image.open('%s/%s.png' % (shots, i)).convert('RGBA'), '%s/%s.webp' % (OUT, i)
        if os.path.exists(to):
            with Image.open(to) as old:
                if old.size == new.size and old.convert('RGBA').tobytes() == new.tobytes():
                    continue
        new.save(to, lossless=True, exact=True, method=6)
        n += 1
    json.dump({i: [d['w'], d['h']] for i, d in sorted(idx.items())}, open(OUT + '/index.json', 'w'), separators=(',', ':'))
    for f in glob.glob(OUT + '/*.webp'):
        if os.path.basename(f)[:-5] not in idx:
            os.remove(f)
    print('몬스터 그림 %d장 · 새로 쓴 것 %d · %.1fKB' % (len(idx), n, sum(os.path.getsize(f) for f in glob.glob(OUT + '/*.webp')) / 1e3))


if __name__ == '__main__':
    main(sys.argv[1])
