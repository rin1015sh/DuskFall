"""남쪽 절벽에 가려 화면에 안 보이는 인물·적을 찾는다(카메라가 남쪽 위 51.3°에서 내려다보므로, 남쪽 칸이 높으면 그 북쪽이 가린다).
  python3 -B tools/maps/hidden_spawns.py [맵 id…]
높이는 콘텐츠 아카이브의 엔진 덤프(DuskFall_Content_Archive/13_Raw_Data/engine/map_*.json)를 읽는다 — 맵을 고쳤으면 dump_engine.gd부터."""
import glob, json, os, sys

SIN, COS = 0.7806, 0.625
ROOT = os.path.join(os.path.dirname(__file__), '..', '..')
TALL = 1.4  # 서 있는 사람의 화면 키(칸) — 가운데(반)까지 가리면 가린 것으로 본다


def big(mon):
    f = '%s/data/monsters/%s.json' % (ROOT, mon)
    return {'large': 2, 'huge': 3, 'gargantuan': 4}.get(json.load(open(f))['size'], 1) if mon and os.path.exists(f) else 1


def hidden(H, x, y, n=1):
    """몸 가운데가 가리면 가리는 칸을 돌려준다(큰 몸은 차지한 열 가운데 하나라도)"""
    if n > 1:
        return next((r for a in range(n) for r in [hidden(H, x + a, y + n // 2)] if r), None)
    h = ord(H[y][x]) - 58
    mid = (y + .5) * SIN - h * COS - TALL / 2
    for k in range(1, 16):
        if y + k >= len(H):
            break
        g = ord(H[y + k][x]) - 58
        if g > h and (y + k) * SIN - g * COS < mid:
            return [x, y + k, g - h]
    return None


def main(ids):
    n = 0
    for f in sorted(glob.glob(ROOT + '/data/maps/*.json')):
        m = json.load(open(f))
        d = '%s/DuskFall_Content_Archive/13_Raw_Data/engine/map_%s.json' % (ROOT, m['id'])
        if (ids and m['id'] not in ids) or not os.path.exists(d):
            continue
        H = json.load(open(d))['height']
        for s in m.get('spawns', []):
            c = s.get('cell')
            if not c or not (s.get('monster') or s.get('dialogue') or s.get('companion')):
                continue
            by = hidden(H, c[0], c[1], big(s.get('monster')))
            if by:
                n += 1
                print('%-16s %-22s %-20s 칸 %s ← %s가 %d단 높다' % (m['id'], s['id'], s.get('monster') or s.get('dialogue') or '', c, by[:2], by[2]))
    print('가려진 이 %d' % n)


if __name__ == '__main__':
    main(sys.argv[1:])
