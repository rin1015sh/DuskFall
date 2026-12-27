"""다른 도시·장원·수도원의 성벽도 새 성벽(rampart 층)으로(2026-12-27): 호박 평원의 칼레단 원경 · 일곱째 관문 · 바르탄 장원 · 저녁의 집.
 맵 JSON의 옛 wall 층 자리에 끼워 넣고, 거기 붙어 있던 네모 탑·성가퀴·버팀 기둥을 걷는다. 다시 돌려도 같은 결과.  python3 tools/maps/ramparts_all.py"""
import json, os
from mapdump import dump
ROOT = os.path.join(os.path.dirname(__file__), "..", "..", "data", "maps")
MARK = "[새 성벽]"  # 맵에 원래 "[성벽]"으로 시작하는 층이 있다(일곱째 관문) — 겹치지 않는 표식
def tw(x, z, kind="round", r=1.8, h=1.4, **k): return {"at": [x, z], "kind": kind, "r": r, "h": h, **k}
def line(note, pts, base, towers=(), **k): return {"type": "rampart", "note_ko": MARK + " " + note, "points": pts, "out": 1, "thick": 2.2, "h": 2.8, "base": base, "material": "stone", "towers": list(towers), **k}
def ground(note, pts, h, floor="floor_cobble", mat="stone"): return {"type": "region", "note_ko": MARK + " " + note, "points": pts, "height": h, "wobble": 0, "material": mat, "floor": floor, "edge": "none"}


def swap(map_id, old, new, box, kinds=("turret", "merlons", "tower", "pier"), tail=False):
    p = os.path.join(ROOT, map_id + ".json"); d = json.load(open(p))
    at = next((i for i, l in enumerate(d["layers"]) if l.get("note_ko") in old or l.get("note_ko", "").startswith(MARK)), None)
    d["layers"] = [l for l in d["layers"] if not (l.get("note_ko") in old or l.get("note_ko", "").startswith(MARK))]
    d["layers"][at:at] = new[:1] if tail else new
    gaps = [{**l, "note_ko": MARK + " " + l["note_ko"]} for l in d["layers"] if tail and l["type"] == "flags" and l.get("remove") and "틈 자리" in l.get("note_ko", "")]
    if tail: d["layers"] += new[1:] + gaps  # 뒤 층의 번호(소품 흩기 씨)를 밀지 않게 — 밀리면 나무·바위가 길을 막는다
    x0, y0, x1, y1 = box
    d["art"]["ruin_build"] = [r for r in d["art"]["ruin_build"] if not (r["kind"] in kinds and x0 <= r.get("x", r.get("x0", 0)) <= x1 and y0 <= r.get("z", r.get("z0", 0)) <= y1)]
    open(p, "w").write(dump(d)); print(map_id, len(new))


swap("amber_fields", ("칼레단 성벽",), [
    line("칼레단 서쪽", [[147.6, 61], [146.5, 61], [142, 56.5], [142, 47], [159.4, 47]], 8, [tw(146.3, 60.8, r=1.5, h=1.6), tw(142.2, 56.4, r=1.7, h=1.8, roof="slate"), tw(142, 47, r=1.7, h=1.6), tw(146.6, 53.5, r=1.4, h=2.4, roof="tile"), tw(150.5, 51, "square", 1.7, 3.6), tw(155, 53.5, r=1.3, h=3.0, roof="slate")]),
    line("칼레단 동쪽", [[159.4, 61], [153.4, 61]], 8, [tw(157.6, 61, r=1.6, h=1.7, roof="slate")]),
    {"type": "flags", "note_ko": MARK + " 원경 도시 안(들어갈 수 없다)", "points": [[148.5, 47.5], [159, 47.5], [159, 61.6], [148.5, 61.6]], "flags": ["impassable"]}], (136, 44, 160, 63))
swap("seventh_gate", ("관문 성벽(서)", "관문 성벽(동)"), [
    ground("볼록한 성벽 안(서)", [[8, 66], [28, 66], [20, 69], [9, 69]], 2, "ground_grass", "grass"), ground("볼록한 성벽 안(동)", [[53, 66], [74, 66], [71, 69], [61, 69]], 2, "ground_grass", "grass"),
    line("관문 서쪽", [[37.6, 67], [28, 67], [20, 69.8], [9.5, 69.8], [1.2, 66.5]], 2, [tw(28, 67, r=1.7), tw(20, 69.6, r=1.6, h=1.6, roof="slate"), tw(9.5, 69.6, "square", 1.4, 1.2), tw(2, 66.8, r=1.7)]),
    line("관문 동쪽", [[78.8, 66.5], [71, 69.8], [61, 69.8], [53, 67], [43.4, 67]], 2, [tw(53, 67, r=1.7), tw(61, 69.6, r=1.6, h=1.6, roof="slate"), tw(71, 69.6, "square", 1.4, 1.2), tw(78, 66.8, r=1.7)])], (0, 64, 80, 70))
for m in ("vartan_march", "vartan_swallowed"):
    swap(m, ("장원 돌담",), [
        line("장원 남서·서", [[66.3, 47], [50, 47], [50, 36.1]], 3, [tw(62.4, 47, "square", 1.2, 1.0), tw(50.2, 46.8, r=1.8, h=1.5, roof="slate")]),
        line("장원 서북·북", [[50, 32.9], [50, 19.5], [53.5, 16], [59.9, 16]], 3, [tw(49.8, 19.4, r=1.4, h=1.2), tw(53.4, 15.8, r=1.4, h=1.2)]),
        line("장원 북동·동·남", [[62.1, 16], [81, 16], [87, 22], [87, 47], [69.7, 47]], 3, [tw(71, 16, "square", 1.3, 1.1), tw(81, 16.1, r=1.5, h=1.2), tw(86.9, 22, r=1.8, h=1.5, roof="slate"), tw(87, 35, "square", 1.3, 1.1), tw(86.8, 46.8, r=1.8, h=1.5), tw(74.5, 47, "square", 1.2, 1.0)])], (47, 13, 90, 50), tail=True)
swap("house_of_evening", ("수도원 흰 담",), [
    line("흰 담 남서·서", [[80.4, 119], [48, 119], [38, 109], [38, 82.1]], 3, [tw(48, 118.8, r=1.6, h=1.3), tw(38.1, 109, r=1.8, h=1.6, roof="slate"), tw(64, 119, "square", 1.3, 1.1), tw(38, 95, "square", 1.3, 1.1), tw(76.5, 119, "square", 1.2, 1.4)]),
    line("흰 담 서북·북", [[38, 78.9], [38, 58], [98.8, 58]], 3, [tw(38, 58, r=1.9, h=1.6, roof="slate"), tw(52, 58, "square", 1.3, 1.1), tw(95.6, 58, "square", 1.2, 1.1)]),
    line("흰 담 북동·동·남동", [[102.2, 58], [125, 58], [125, 119], [84.6, 119]], 3, [tw(125, 58, r=1.9, h=1.6, roof="slate"), tw(125, 73, "square", 1.3, 1.1), tw(125, 89.5, "square", 1.3, 1.1), tw(125, 104, "square", 1.3, 1.1), tw(125, 119, r=1.9, h=1.6, roof="slate"), tw(101.5, 119, "square", 1.3, 1.1), tw(88.5, 119, "square", 1.2, 1.4)])], (34, 54, 129, 122))
