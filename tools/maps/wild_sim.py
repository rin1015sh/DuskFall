"""들판의 싸움 둘째 묶음(wild_more.py)을 전투 시뮬레이션 표(tools/sim_regions.json)에 올린다 — 파티는 구역 서쪽·남쪽의 걸을 수 있는 칸 넷.
  python3 tools/maps/wild_sim.py <칸 글자 폴더>"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from wild_more import F, ROOT, OK
P = ROOT + "/tools/sim_regions.json"


def clear(g, a, b):
    n = max(abs(a[0] - b[0]), abs(a[1] - b[1]), 1)
    return all(g[round(a[1] + (b[1] - a[1]) * k / n)][round(a[0] + (b[0] - a[0]) * k / n)] in OK | {"o", "~"} for k in range(n + 1))


def lines():
    out = {}
    for i, m, (cx, cy), foes, *_r in F:
        mp = json.load(open(ROOT + "/data/maps/%s.json" % m, encoding="utf-8"))
        g = open(os.path.join(sys.argv[1], m + ".txt")).read().split("\n")
        base = next(ch for ch in g[cy][cx] + g[cy][cx - 3:cx + 4] + "=" if ch in OK)
        mine = [s for s in mp["spawns"] if s.get("faction") == i]
        busy = [s["cell"] for s in mine]
        for gap, see in ((5, 1), (4, 1), (3, 1), (5, 0), (3, 0)):  # 좁은 데서는 가까이서라도
            c = [(x, y) for x in range(max(1, cx - 10), min(len(g[0]) - 1, cx + 11)) for y in range(max(1, cy - 10), min(len(g) - 2, cy + 11))
                 if g[y][x] in OK - {"^"} and (g[y][x] in "=p@^" or base in "=p@^" or abs(int(g[y][x], 17) - int(base, 17)) <= 1) and min(max(abs(x - a), abs(y - b)) for a, b in busy) >= gap and (not see or clear(g, (x, y), (cx, cy)))]
            if len(c) >= 4:
                break
        c.sort(key=lambda p: min((p[0] - a) ** 2 + (p[1] - b) ** 2 for a, b in busy))
        first = c[0]
        c.sort(key=lambda p: (p[0] - first[0]) ** 2 + (p[1] - first[1]) ** 2)
        out[i] = {"note": "들판: " + _r[1][0], "level": mp["area_level"], "map": m, "zone": i, "party_at": [list(p) for p in c[:4]], "foes": [[s["monster"], s["id"]] for s in mine]}
    return out


if __name__ == "__main__":
    new = lines()
    s = open(P, encoding="utf-8").read()
    rows = [l for l in s.rstrip().rstrip("}").rstrip().split("\n") if not any(l.startswith(' "%s":' % k) for k in new)]
    rows[-1] = rows[-1].rstrip(",") + ","
    s = "\n".join(rows) + "\n" + ",\n".join(' "%s": %s' % (k, json.dumps(v, ensure_ascii=False)) for k, v in new.items()) + "\n}}\n"
    json.loads(s)
    open(P, "w", encoding="utf-8").write(s)
    print(" ".join(new))
