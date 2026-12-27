"""칼레단: 성벽과 들어가는 집(2026-12-27). 옛 스크립트로 구운 맵 JSON에 끼워 넣는다 — 다시 돌려도 같은 결과(제 것은 걷고 다시 넣음).
 돌리기: python3 tools/maps/calledan_town.py [--try] (--try = data/maps/zz_try.json에만)"""
import json, math, os, sys
sys.path.insert(0, os.path.dirname(__file__))
from turned import Home, drop_closed, T
ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "data", "maps")
MARK = "[성벽]"


def cells(ls):
    """성벽이 차지하는 칸(rampart_cells.gd와 같은 셈)"""
    out = set()
    for l in (x for x in ls if x["type"] == "rampart"):
        for (ax, ay), (bx, by) in zip(l["points"], l["points"][1:]):
            n = int(math.hypot(bx - ax, by - ay) * 3) + 1
            for i in range(n + 1):
                x, y = ax + (bx - ax) * i / n, ay + (by - ay) * i / n
                out |= {(int(x + a), int(y + b)) for a in (-1, 0, 1) for b in (-1, 0, 1)}
        for t in l["towers"]:
            r = int(t["r"] + 1); out |= {(int(t["at"][0] + a), int(t["at"][1] + b)) for a in range(-r, r + 1) for b in range(-r, r + 1)}
    return out


def ramparts(d):
    """옛 성벽(곧은 wall 층 셋·네모 탑·성가퀴) → 꺾이고 비스듬한 성벽"""
    d["layers"] = [l for l in d["layers"] if not l.get("note_ko", "").startswith(MARK) and l.get("note_ko") not in ("남쪽 성벽(서)", "남쪽 성벽(동)", "서쪽·북쪽·동쪽 성벽")]
    d["art"]["ruin_build"] = [r for r in d["art"]["ruin_build"] if r.get("kind") not in ("turret", "merlons")]
    ground = lambda note, pts: {"type": "region", "note_ko": MARK + " " + note, "points": pts, "height": 2, "wobble": 0, "material": "stone", "floor": "floor_cobble", "edge": "none"}
    tw = lambda x, z, kind="round", r=1.9, h=1.5, **k: {"at": [x, z], "kind": kind, "r": r, "h": h, **k}
    L = lambda note, pts, towers, **k: {"type": "rampart", "note_ko": MARK + " " + note, "points": pts, "out": 1, "thick": 2.2, "h": 2.8, "base": 2, "material": "stone", "towers": towers, **k}
    out = [
        ground("남쪽 볼록한 성벽 안마당", [[60, 131], [68, 134.5], [92, 134.5], [100, 131]]),
        ground("남동 볼록한 성벽 안마당", [[116, 131], [122, 134], [140, 134], [146, 131]]),
        ground("서쪽 볼록한 성벽 안마당", [[6, 92], [3, 84], [3, 66], [6, 58]]),
        ground("동쪽 볼록한 성벽 안마당", [[154, 60], [157, 66], [157, 80], [154, 86]]),
        ground("북서 안쪽 모서리", [[52, 35], [59, 35], [59, 28]]),
        *[{**ground("성 밖으로 밀려난 모서리 " + n, pts), "material": "grass", "floor": "ground_grass"} for n, pts in (
            ("남서", [[4, 124], [6, 124], [13, 131.6], [13, 135], [4, 135]]), ("북서", [[4, 32], [13, 32], [13, 34], [5.5, 41.5], [4, 41.5]]),
            ("북", [[56, 5], [64, 5], [64, 7], [58.5, 12.5], [56, 12.5]]), ("남동", [[155.5, 122], [158, 122], [158, 135], [141, 135], [146, 132]]))],
        # 시계 방향(바깥 = 진행 방향의 왼쪽)
        L("서문루에서 북으로", [[27.6, 132], [12.5, 132], [5.5, 125], [5.5, 92], [2.8, 84], [2.8, 66], [5.5, 58], [5.5, 41], [12, 34.5], [51.5, 34.5], [58.5, 27.5], [58.5, 12.5], [63.5, 7.5], [100, 7.5]],
          [tw(20, 132, "square", 1.35, 1.2), tw(12.2, 131.7, r=1.9, h=1.4), tw(5.6, 124.7, r=1.7, h=1.4, roof="slate"), tw(5.5, 108, "square", 1.4, 1.2), tw(5.3, 92), tw(2.9, 75, "square", 1.4, 1.2), tw(5.3, 58), tw(5.6, 41, r=2.0, h=1.7, roof="slate"), tw(12, 34.6, r=1.7),
           tw(25, 34.5, "square", 1.4, 1.2), tw(38, 34.5, "square", 1.4, 1.2), tw(51.4, 34.4, r=1.8), tw(58.5, 27.3, r=2.0, h=1.7, roof="slate"), tw(58.5, 12.6, r=1.7), tw(63.4, 7.6, r=1.9), tw(77, 7.5, "square", 1.4, 1.2), tw(93, 7.5, "square", 1.4, 1.2)],
          stairs=[{"at": [28.5, 35.6], "len": 4.5, "up": 1}, {"at": [41, 35.6], "len": 4.5, "up": -1}]),
        L("북에서 동으로", [[100, 7.5], [154.5, 7.5], [154.5, 60], [157.2, 66], [157.2, 80], [154.5, 86], [154.5, 123], [146, 131.5], [140, 135], [122, 135], [115, 132], [100, 132], [92, 135.5], [68, 135.5], [60, 132], [57.4, 132]],
          [tw(109, 7.5, "square", 1.4, 1.2), tw(124, 7.5, "square", 1.4, 1.2), tw(139, 7.5, "square", 1.4, 1.2), tw(154.3, 7.8, r=2.2, h=1.8, roof="slate"), tw(154.5, 25, "square", 1.4, 1.2), tw(154.5, 42, "square", 1.4, 1.2), tw(154.7, 60), tw(157, 73, "square", 1.4, 1.2), tw(154.7, 86), tw(154.5, 104, "square", 1.4, 1.2), tw(154.3, 123, r=2.0, h=1.6, roof="slate"),
           tw(146, 131.4, r=1.8), tw(140, 134.8, r=1.7), tw(122, 134.8, r=1.7), tw(115, 132, r=1.9, h=1.7, roof="slate"), tw(100, 132, r=1.9), tw(92, 135.3, r=1.7), tw(80, 135.5, "square", 1.45, 1.3), tw(68, 135.3, r=1.7), tw(59.8, 132, r=1.8, h=1.6, roof="slate")]),
        L("수로문 위와 문루 동쪽", [[57.4, 132], [33.4, 132]], [tw(46, 132, "square", 1.35, 1.2), tw(52.2, 132, "square", 1.2, 1.0)]),
    ]
    out += [{"type": "flags", "note_ko": MARK + " 성 밖(지나갈 수 없다)", "points": l["points"], "flags": ["impassable"]} for l in out if "성 밖" in l.get("note_ko", "")]
    out.append({"type": "flags", "note_ko": MARK + " 탑 바깥 자투리", "points": [[151, 5], [158, 5], [158, 12], [155.5, 12], [155.5, 6.5], [151, 6.5]], "flags": ["impassable"]})
    hit = cells(out)
    keep = lambda p: not any((int(p["at"][0]), int(p["at"][1]) - k) in hit for k in (0, 1))
    d["art"]["props"] = [p for p in d["art"].get("props", []) if keep(p)]  # 옛 담 밑 뿌리·돌무더기
    i = next(k for k, l in enumerate(d["layers"]) if l.get("note_ko") == "닫힌 성문 칸")
    d["layers"][i:i] = out


if __name__ == "__main__":
    src = os.path.join(ROOT, "calledan.json")
    d = json.load(open(src))
    ramparts(d)
    try:
        from calledan_homes import homes
        homes(d)
    except ImportError:
        pass
    t = "--try" in sys.argv
    if t: d["id"] = "zz_try"
    with open(os.path.join(ROOT, "zz_try.json" if t else "calledan.json"), "w") as f:
        f.write(json.dumps(d, ensure_ascii=False) if t else __import__("mapdump").dump(d))
