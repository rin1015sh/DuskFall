"""침대 자리 잡기(2026-12-28 — 사용자: 모든 침대가 같은 두 칸짜리다): 방 크기에 맞춰 크기·머리 방향·만듦새를 정하고 벽에 붙인다.
  python3 tools/maps/beds.py [맵 …]      크기("size")가 없는 침대만 고친다. 막힌 길·문 앞·사람·물건 자리는 피한다."""
import sys, json, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mapedit import Map
D4 = [(1, 0), (-1, 0), (0, 1), (0, -1)]
WALK = {"carpet", "papers", "rug", "straw_scatter", "books", "painting", "scrolls", "puddle", "rubble", "food_scraps", "leaves"}
STYLES = {"royal": ["panel", "posts", "drawer"], "bazaar": ["posts", "drawer", "panel"], "marsh": ["plain", "drawer", "cot"], "gate": ["plain", "iron", "drawer"], "evening": ["iron", "posts", "panel"],
          "debt": ["panel", "posts", "iron"], "noon": ["plain", "cot", "panel"], "amber": ["plain", "posts", "drawer", "panel"], "": ["plain", "cot", "straw"]}


def used(p):
    sz = next((e["size"] for e in p[4:] if isinstance(e, dict) and "size" in e), [1, 1])
    return {(p[2] + x, p[3] + y) for x in range(sz[0]) for y in range(sz[1])}


def flood(rows, start, solid, doors=True):
    seen = {start}; st = [start]
    while st:
        x, y = st.pop()
        for dx, dy in D4:
            q = (x + dx, y + dy)
            if q in seen or not (0 <= q[1] < len(rows) and 0 <= q[0] < len(rows[q[1]])) or rows[q[1]][q[0]] in "# " or q in solid: continue
            if not doors and rows[q[1]][q[0]] == "d": continue
            seen.add(q); st.append(q)
    return seen


def fix(mid):
    m = Map(mid); wear = m.get("art", "wear") or ""; n = 0
    for hi, h in enumerate(m.get("houses") or []):
        lots = [("storeys", i) for i in range(len(h["storeys"]))] + ([("cellar",)] if h.get("cellar") else [])
        for li, lot in enumerate(lots):
            base = ("houses", hi) + lot; s = m.get(*base); rows = s["rows"]
            beds = [i for i, p in enumerate(s.get("props", [])) if p[0] == "bed" and not any(isinstance(e, dict) and "size" in e for e in p[4:])]
            for bi in beds:
                s = m.get(*base); P = s["props"]; p = P[bi]; o = (p[2], p[3])
                solid = set().union(*[used(q) for i, q in enumerate(P) if i != bi and q[0] not in WALK and "walk" not in q[4:]] or [set()])
                solid |= {tuple(e["cell"]) for e in s.get("objects", []) if tuple(e["cell"]) != o and rows[e["cell"][1]][e["cell"][0]] not in "d"}
                keep = set()
                for k in ("objects", "examines", "figures", "spawns", "secrets", "waypoints"):
                    for e in s.get(k, []):
                        if "cell" in e and tuple(e["cell"]) != o: keep.add(tuple(e["cell"]))
                for y, r in enumerate(rows):
                    for x, c in enumerate(r):
                        if c not in "#. ":
                            for dx, dy in D4 + [(0, 0)]: keep.add((x + dx, y + dy))
                room = flood(rows, o, set(), False); nbeds = sum(1 for q in P if q[0] == "bed" and (q[2], q[3]) in room)
                before = flood(rows, next(iter(sorted(room - solid - {o}))), solid)
                want = [[3, 3], [2, 3], [2, 2]] if len(room) >= 60 and nbeds == 1 else [[2, 2]] if len(room) >= 34 and nbeds == 1 else []
                best = None
                for sz, d in [(w, None) for w in want] + [([1, 2], None), ([2, 1], "w"), ([2, 1], "e")]:
                    for (x, y) in room:
                        c = {(x + i, y + j) for i in range(sz[0]) for j in range(sz[1])}
                        if not c <= room or c & (solid | keep): continue
                        wall = all(rows[y - 1][x + i] == "#" for i in range(sz[0])) if d is None else rows[y][x - 1] == "#" if d == "w" else rows[y][x + sz[0]] == "#"
                        if not wall and abs(x - o[0]) + abs(y - o[1]) > 0: continue
                        far = abs(x - o[0]) + abs(y - o[1])
                        if far > (9 if len(room) >= 60 else 3): continue
                        rest = [q for q in before if q not in c and q not in solid]
                        if len(flood(rows, rest[0], solid | c)) != len(rest): continue
                        side = 0 if any((x + i, y + j) not in room for i, j in ((-1, 0), (sz[0], 0))) else (0.4 if sz[0] < 3 else -0.4)
                        cost = far * (0.12 if sz[0] > 1 and want and sz in want else 0.7) + (0 if wall else 3) + side + (0 if sz in want else 1.0 if want else 0) + (0.5 if d else 0) + want.index(sz) * 0.6 if sz in want else far * 0.7 + (0 if wall else 3) + (0.5 if d else 0) + (4 if want else 0) + side
                        if best is None or cost < best[0]: best = (cost, [x, y], sz, d)
                if best is None: print("  자리 없음", mid, h["id"], lot, o); continue
                _, at, sz, d = best; e = {"size": sz}
                if d: e["dir"] = d
                ch = STYLES.get(wear, STYLES[""])
                e["style"] = "canopy" if sz[0] == 3 else "panel" if sz[0] == 2 and d is None and len(room) >= 60 else ch[(hi * 5 + li * 3 + (0 if nbeds > 2 else bi)) % len(ch)]
                m.set([p[0], p[1], at[0], at[1]] + [q for q in p[4:] if not isinstance(q, dict)] + [e], *base, "props", bi); n += 1
                print("  ", mid, h["id"], lot, o, "→", at, e)
    if m.save(): print(mid, n, "침대")


for a in sys.argv[1:] or sorted(f[:-5] for f in os.listdir(os.path.join(os.path.dirname(__file__), "../../data/maps")) if f.endswith(".json")): fix(a)
