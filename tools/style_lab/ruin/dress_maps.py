"""유적 화풍 4단계(2026-12-19): 기존 맵에 유적 지형(art.terrain ruin)·물 색·3D 건축 소품(art.ruin_build)을 입힌다.

실행:
  godot --headless --path . -s res://tools/map_cells.gd -- --map=<id> --out=<칸 글자.txt>
  python3 tools/style_lab/ruin/dress_maps.py <id> <칸 글자.txt>

- 맵마다 아래 DRESS에 소품 목록을 둔다. 좌표는 칸(1칸 = 1유닛), y가 없으면 그림 땅 높이.
- 막는 소품(기둥·비석·석상·탑·나무)은 칸에 impassable을 단다(그림과 규칙을 맞춘다). 다시 돌리면 이 도구가 단 막힘(art.ruin_block에 적어 둠)을 지우고 다시 단다.
- 자리 점검: 막는 칸은 바닥이고(벽·막힘·물·오르기·물체·그림 소품·생물 자리 아님) 맵 데이터 어디에도 그 칸을 쓰는 것이 없어야 한다.
  어긋나면 고치지 않고 멈춘다.
"""
import json
import os
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
WATER = {"col": "#4f8a7c", "deep": "#1d4246", "k": 0.8, "lift": 0.7}  # 깊은 녹회 청록(2026-12-20 — 형광 청록이 튀었다)


def ashbrook():
    b = []
    block = []
    # 감시탑 고원(높이 10) 북쪽: 옛 성소 열주 남은 것 — 기둥 셋·아치 둘·부서진 기둥
    y0, z, top = 10.0, 9.5, 11.6
    cols = [72.3, 74.2, 76.1]
    for x in cols:
        b.append({"kind": "column", "x": x, "y": y0, "z": z, "h": top - y0, "r": 0.2})
        block.append((x, z))
    for x0, x1 in zip(cols, cols[1:]):
        b.append({"kind": "arch", "cx": (x0 + x1) / 2, "spring": top, "z": z, "r": (x1 - x0) / 2 - 0.22, "depth": 0.22})
    b.append({"kind": "column", "x": 78.0, "y": y0, "z": z, "h": 0.9, "r": 0.2, "broken": True})
    block.append((78.0, z))
    b += [{"kind": "rubble", "x": 78.9, "y": y0, "z": 10.4, "n": 5, "spread": 0.5},
          {"kind": "fallen", "x": 75.0, "y": y0, "z": 11.3, "rot": 0.25}]
    # 고원 둘레 비석·쓰러진 기둥·낮은 벽·붉은 나무
    for x, zz, s, tilt in [(71.5, 21.5, 0.8, 0.0), (90.5, 9.5, 0.9, 0.06), (93.5, 23.5, 0.7, -0.1)]:
        b.append({"kind": "stele", "x": x, "z": zz, "s": s, "tilt": tilt})
        block.append((x, zz))
    b.append({"kind": "column", "x": 72.5, "z": 25.5, "h": 1.4, "r": 0.22, "broken": True})
    block.append((72.5, 25.5))
    b += [{"kind": "wall_low", "x": 86.2, "z": 26.6, "len": 3.0, "rot": 0.0},
          {"kind": "fallen", "x": 88.4, "z": 13.6, "rot": -0.3}]
    for x, zz, s, leaf in [(70.5, 13.5, 1.1, "leaves_red"), (95.5, 15.5, 1.0, "leaves_red"), (90.5, 27.5, 0.9, "leaves_green")]:
        b.append({"kind": "tree", "x": x, "z": zz, "s": s, "leaf": leaf})
        block.append((x, zz))

    # 고블린 움푹 땅(높이 2): 무너진 담 둘레
    b += [{"kind": "wall_low", "x": 19.2, "z": 35.6, "len": 3.0, "rot": 0.0},
          {"kind": "wall_low", "x": 40.2, "z": 55.4, "len": 2.5, "rot": 0.0},
          {"kind": "fallen", "x": 27.5, "z": 50.5, "rot": 0.4},
          {"kind": "rubble", "x": 43.5, "z": 39.5, "n": 4, "spread": 0.4}]
    for x, zz, h in [(22.5, 47.5, 1.6), (44.5, 45.5, 1.1)]:
        b.append({"kind": "column", "x": x, "z": zz, "h": h, "r": 0.22, "broken": True})
        block.append((x, zz))

    # 농가 동쪽 언덕(높이 11): 무너진 망루
    b.append({"kind": "tower", "x": 55.5, "z": 96.5, "h": 3.0})
    for dx in (-1, 0, 1):
        for dz in (-1, 0, 1):
            block.append((55.5 + dx, 96.5 + dz))
    # 농가 남동 언덕(높이 10): 비석 둘·붉은 나무
    for x, zz, s, tilt in [(55.5, 113.5, 0.8, 0.05), (59.5, 115.5, 0.7, -0.08)]:
        b.append({"kind": "stele", "x": x, "z": zz, "s": s, "tilt": tilt})
        block.append((x, zz))
    b.append({"kind": "tree", "x": 57.5, "z": 112.5, "s": 1.1, "leaf": "leaves_red"})
    block.append((57.5, 112.5))

    # 다리 남쪽 큰길: 길을 지키는 석상 둘
    for x in (68.5, 75.5):
        b.append({"kind": "statue", "x": x, "z": 85.5, "s": 0.9})
        block.append((x, 85.5))

    return b, block


def bare():
    return [], []


def fallen():
    """무너진 초소(2026-12-20 벽 재설계 시범): 벽은 바위 덩이(art.ruin_walls rock), 초소는 동쪽 고원(높이 3) 위 —
    사다리 꼭대기 양옆 문기둥, 북동 모서리 무너진 망루, 남쪽 가장자리 무너진 난간, 고원 발치 쓰러진 기둥·돌무더기.
    도적이 옛 초소 망루 뒤에 상자를 숨겼다(43, 2)."""
    b, block = [], []
    for z in (4.5, 6.5):  # 사다리(38, 5) 꼭대기(39, 5) 양옆
        b.append({"kind": "column", "x": 39.5, "z": z, "h": 1.5, "r": 0.22, "broken": z > 5})
        block.append((39.5, z))
    b.append({"kind": "tower", "x": 42.5, "z": 4.5, "h": 2.4})
    for dx in (-1, 0, 1):
        for dz in (-1, 0, 1):
            block.append((42.5 + dx, 4.5 + dz))
    b += [{"kind": "wall_low", "x": 39.6, "z": 7.7, "len": 1.4, "rot": 0.0},
          {"kind": "wall_low", "x": 42.4, "z": 7.7, "len": 1.2, "rot": 0.0},
          {"kind": "fallen", "x": 36.4, "z": 7.4, "rot": 0.5},
          {"kind": "rubble", "x": 37.5, "z": 3.5, "n": 5, "spread": 0.5},
          {"kind": "rubble", "x": 44.0, "z": 8.6, "n": 4, "spread": 0.4}]
    return b, block


class Snap:
    """대충 준 자리에서 가장 가까운 빈 평지 칸으로(나선 r칸 안): 칸이 바닥 숫자이고 둘레(막는 크기 + 1칸)가 같은 높이 바닥·길이며,
    맵 데이터가 쓰는 칸·다른 막는 소품과 붙지 않는 곳. 길(=)에는 놓지 않는다(둘레로는 괜찮다)."""

    def __init__(self, rows, used):
        self.rows, self.used, self.taken, self.b, self.block, self.miss = rows, used, set(), [], [], []

    def ch(self, x, y):
        if 0 <= y < len(self.rows) and 0 <= x < len(self.rows[y]):
            return self.rows[y][x]
        return "#"

    def ok(self, cx, cy, half):
        h = self.ch(cx, cy)
        if not h.isdigit() and h not in "abcdefg":
            return False
        for dy in range(-half - 1, half + 2):
            for dx in range(-half - 1, half + 2):
                x, y = cx + dx, cy + dy
                c = self.ch(x, y)
                inner = abs(dx) <= half and abs(dy) <= half
                if inner and (c != h or (x, y) in self.used):
                    return False
                if not inner and c != h and c not in "=@":
                    return False
                if (x, y) in self.taken:
                    return False
        return True

    def put(self, kind, x, z, half=0, block=True, reach=5, **kw):
        cx, cy = int(x), int(z)
        best = None
        for d in range(reach + 1):
            for dy in range(-d, d + 1):
                for dx in range(-d, d + 1):
                    if max(abs(dx), abs(dy)) == d and self.ok(cx + dx, cy + dy, half):
                        best = (cx + dx, cy + dy)
                        break
                if best:
                    break
            if best:
                break
        if best is None:
            self.miss.append("%s %s,%s" % (kind, x, z))
            return
        e = {"kind": kind, "x": best[0] + 0.5 + (x - int(x) - 0.5) * 0.4, "z": best[1] + 0.5}
        e.update(kw)
        self.b.append(e)
        for dy in range(-half, half + 1):
            for dx in range(-half, half + 1):
                c = (best[0] + dx, best[1] + dy)
                self.taken.add(c)
                if block:
                    self.block.append(c)


def enclose(sn, x0, y0, x1, y1, tower_h=4.4, towers="all", pier_every=7, rubble=True, broken=0.0):
    """두꺼운 담(맵 wall 층 out 1 — 바깥 한 줄 더)에 목적이 보이는 덧붙이: 모서리 탑(담 모서리 2×2 위), 바깥 면 버팀벽(pier — 담에 붙은 칸,
    막힘), 무너진 틈에 돌무더기(안 막음). 좌표는 wall 층 points의 사각(안쪽 줄). broken = 버팀벽이 부서진 비율. towers: "all"·"none"·모서리 목록."""
    import random
    rnd = random.Random(x0 * 131 + y0)
    X0, Y0, X1, Y1 = x0 - 1, y0 - 1, x1 + 1, y1 + 1  # 바깥 줄

    def hgt(cx, cy):
        for d in range(1, 5):
            for dy in range(-d, d + 1):
                for dx in range(-d, d + 1):
                    c = sn.ch(cx + dx, cy + dy)
                    if c.isdigit() or c in "abcdefg":
                        return float(int(c)) if c.isdigit() else float(10 + "abcdefg".index(c))
        return 0.0
    corners = {"nw": (X0, Y0), "ne": (X1, Y0), "sw": (X0, Y1), "se": (X1, Y1)}
    for name, (cx, cy) in corners.items():
        if towers != "all" and name not in towers:
            continue
        ox = 1 if cx == X0 else -1
        oy = 1 if cy == Y0 else -1
        cells = [(cx, cy), (cx + ox, cy), (cx, cy + oy), (cx + ox, cy + oy)]
        if all(sn.ch(*c) == "#" for c in cells):
            sn.b.append({"kind": "tower", "x": cx + 0.5 + ox * 0.5, "z": cy + 0.5 + oy * 0.5, "y": hgt(cx - ox, cy - oy), "h": tower_h, "s": 1.3})
    faces = [  # (바깥 칸 줄, 담 칸 방향, 회전)
        ([(x, Y0 - 1) for x in range(X0 + 3, X1 - 2, max(pier_every, 1))], (0, 1), 0.0),
        ([(x, Y1 + 1) for x in range(X0 + 3, X1 - 2, max(pier_every, 1))], (0, -1), 0.0),
        ([(X0 - 1, y) for y in range(Y0 + 3, Y1 - 2, max(pier_every, 1))], (1, 0), 1.5708),
        ([(X1 + 1, y) for y in range(Y0 + 3, Y1 - 2, max(pier_every, 1))], (-1, 0), 1.5708)]
    if pier_every > 0:
        for cells, (wx, wy), rot in faces:
            for cx, cy in cells:
                c = sn.ch(cx, cy)
                if not (c.isdigit() or c in "abcdefg") or sn.ch(cx + wx, cy + wy) != "#" or (cx, cy) in sn.used or (cx, cy) in sn.taken:
                    continue
                if sn.ch(cx - wx, cy - wy) != c or sn.ch(cx - 2 * wx, cy - 2 * wy) != c:
                    continue  # 좁은 턱(한두 칸 밖이 낭떠러지)에는 세우지 않는다 — 길을 끊는다
                if any(sn.ch(cx + dx, cy + dy) in "=@" for dx in (-1, 0, 1) for dy in (-1, 0, 1)):
                    continue  # 길·생물 자리 옆은 비움
                sn.b.append({"kind": "pier", "x": cx + 0.5 + wx * 0.2, "z": cy + 0.5 + wy * 0.2, "h": 2.6, "rot": rot,
                             "broken": rnd.random() < broken})
                sn.taken.add((cx, cy))
                sn.block.append((cx, cy))
    if rubble:  # 바깥 줄을 돌며 틈(벽 아닌 바닥)마다 하나
        ring = [(x, Y0) for x in range(X0, X1 + 1)] + [(X1, y) for y in range(Y0, Y1 + 1)] + \
               [(x, Y1) for x in range(X1, X0 - 1, -1)] + [(X0, y) for y in range(Y1, Y0 - 1, -1)]
        run = []
        for c in ring + [None]:
            if c is not None and sn.ch(*c) != "#" and sn.ch(*c) not in "=@o":
                run.append(c)
                continue
            if run:
                mx = sum(p[0] for p in run) / len(run) + 0.5
                my = sum(p[1] for p in run) / len(run) + 0.5
                sn.b.append({"kind": "rubble", "x": round(mx + rnd.uniform(-0.3, 0.3), 2), "z": round(my + rnd.uniform(-0.2, 0.3), 2), "n": 4, "spread": 0.45})
                run = []


def vartan(sn):
    # 장원 정문(67~68, 46) 밖 석상 둘, 서쪽 들 무너진 망루(북서는 숲이라 들 가운데), 길가 부서진 기둥·비석, 붉은·초록 나무, 동쪽 능선 비석
    sn.put("statue", 64.5, 48.5, s=1.3)
    sn.put("statue", 71.5, 48.5, s=1.3)
    sn.put("tower", 24.5, 80.5, half=1, reach=15, h=3.2)
    for x, z, h in [(34.5, 62.5, 1.4), (40.5, 72.5, 1.0), (104.5, 70.5, 1.6)]:
        sn.put("column", x, z, h=h, r=0.22, broken=True)
    for x, z, s_ in [(30.5, 55.5, 0.8), (100.5, 40.5, 0.9), (116.5, 40.5, 1.0), (116.5, 96.5, 0.9)]:
        sn.put("stele", x, z, s=s_, tilt=0.05)
    for x, z, s_, leaf in [(12.5, 22.5, 1.1, "leaves_red"), (28.5, 46.5, 1.0, "leaves_red"), (14.5, 86.5, 1.15, "leaves_green"),
                           (100.5, 58.5, 1.0, "leaves_red"), (96.5, 128.5, 1.1, "leaves_red"), (40.5, 128.5, 1.0, "leaves_green")]:
        sn.put("tree", x, z, s=s_, leaf=leaf)
    sn.put("wall_low", 26.5, 60.5, block=False, len=3.0)
    sn.put("fallen", 37.5, 66.5, block=False, rot=0.3)


def amber(sn):
    # 떨어진 해 구덩이 둘레 선돌 고리, 출장 수도원 앞 석상, 들 무너진 담·기둥, 나무
    for x, z, s_ in [(92.5, 38.5, 1.0), (95.5, 60.5, 0.85), (128.5, 31.5, 0.9), (131.5, 52.5, 1.0), (111.5, 67.5, 0.8), (108.5, 24.5, 0.9)]:
        sn.put("stele", x, z, s=s_, tilt=0.06)
    sn.put("statue", 18.5, 54.5, s=1.2)
    sn.put("statue", 25.5, 54.5, s=1.2)
    for x, z, h in [(52.5, 82.5, 1.5), (70.5, 56.5, 1.1), (140.5, 70.5, 1.3)]:
        sn.put("column", x, z, h=h, r=0.22, broken=True)
    sn.put("wall_low", 56.5, 84.5, block=False, len=3.0)
    sn.put("fallen", 72.5, 58.5, block=False, rot=-0.3)
    for x, z, s_, leaf in [(60.5, 62.5, 1.1, "leaves_red"), (40.5, 82.5, 1.0, "leaves_green"), (140.5, 16.5, 1.1, "leaves_red"),
                           (150.5, 90.5, 1.0, "leaves_red"), (8.5, 70.5, 1.0, "leaves_green"), (120.5, 86.5, 1.05, "leaves_red")]:
        sn.put("tree", x, z, s=s_, leaf=leaf)
    # 2차 동쪽 왕도(2026-12-22): 페란 부부의 무너진 쉼터, 언덕 비석, 성벽 안(못 들어감 — 막는 칸 더 필요 없음) 탑·나무
    sn.put("wall_low", 127.5, 60.5, block=False, len=4.0)
    sn.put("fallen", 131.5, 64.5, block=False, rot=0.4)
    for x, z, h in [(127.5, 61.5, 1.7), (131.5, 61.5, 1.1)]:
        sn.put("column", x, z, h=h, r=0.22, broken=True)
    sn.put("stele", 156.5, 74.5, s=0.9, tilt=0.05)
    # 칼레단 성벽(담 앞면 z 62·윗면 y 10.8 — view3d.WALL_H 2.8): 문루·성한 탑·성가퀴는 담과 같은 3D 돌(키트 성문 그림은 보는 각도가 달라 뺐다)
    sn.b += [{"kind": "gatehouse", "x": 150.5, "z": 62.0, "y": 8.0}]
    sn.block += [(x, 62) for x in range(147, 154)]
    for x, z in [(142.0, 61.0), (142.0, 47.0), (157.8, 61.0)]:
        sn.b.append({"kind": "turret", "x": x, "z": z, "y": 8.0, "h": 4.2, "w": 1.15, "d": 1.15})
    for x0, z0, x1, z1 in [(143.3, 61.87, 147.4, 61.87), (153.6, 61.87, 156.5, 61.87), (141.13, 48.4, 141.13, 59.7)]:
        sn.b.append({"kind": "merlons", "x0": x0, "z0": z0, "x1": x1, "z1": z1, "y": 10.8})
    sn.b += [{"kind": "turret", "x": 146.0, "z": 54.0, "y": 8.0, "h": 3.6, "w": 1.2, "d": 1.0}, {"kind": "turret", "x": 155.0, "z": 53.5, "y": 8.0, "h": 4.4, "w": 1.0, "d": 1.0},
             {"kind": "turret", "x": 150.5, "z": 51.0, "y": 8.0, "h": 6.0, "w": 1.5, "d": 1.2}, {"kind": "statue", "x": 150.5, "z": 57.0, "s": 1.5},
             {"kind": "tree", "x": 147.5, "z": 57.5, "s": 0.9, "leaf": "leaves_red"}, {"kind": "tree", "x": 153.8, "z": 57.5, "s": 0.9, "leaf": "leaves_red"}]


def evening(sn):
    # 정문(82, 118) 밖 석상 둘, 순례자 들 비석, 강 서쪽·동쪽 들 나무, 정원 쪽 무너진 기둥
    sn.put("statue", 78.5, 122.5, s=1.3)
    sn.put("statue", 87.5, 122.5, s=1.3)
    for x, z, s_ in [(62.5, 130.5, 0.8), (108.5, 130.5, 0.85)]:
        sn.put("stele", x, z, s=s_, tilt=-0.05)
    for x, z, h in [(28.5, 70.5, 1.5), (26.5, 100.5, 1.0)]:
        sn.put("column", x, z, h=h, r=0.22, broken=True)
    for x, z, s_, leaf in [(4.5, 40.5, 1.0, "leaves_green"), (30.5, 128.5, 1.1, "leaves_red"), (140.5, 100.5, 1.1, "leaves_red"),
                           (150.5, 60.5, 1.0, "leaves_green"), (134.5, 128.5, 1.0, "leaves_red")]:
        sn.put("tree", x, z, s=s_, leaf=leaf)


def ember(sn):
    # 언덕길 가 비석·부서진 기둥, 바위 턱 위 무너진 망루, 나무
    for x, z, s_ in [(24.5, 60.5, 0.8), (46.5, 52.5, 0.9), (62.5, 40.5, 0.8)]:
        sn.put("stele", x, z, s=s_, tilt=0.05)
    sn.put("column", 34.5, 54.5, h=1.3, r=0.22, broken=True)
    sn.put("tower", 70.5, 55.5, half=1, reach=12, h=2.8)
    for x, z, s_, leaf in [(10.5, 60.5, 1.0, "leaves_red"), (30.5, 72.5, 1.1, "leaves_red"), (60.5, 66.5, 1.0, "leaves_green"),
                           (6.5, 6.5, 1.0, "leaves_red"), (74.5, 40.5, 1.0, "leaves_red")]:
        sn.put("tree", x, z, s=s_, leaf=leaf)


DRESS = {"ashbrook_vale": ashbrook, "fallen_watch": fallen, "ember_road": ember, "vartan_march": vartan, "amber_fields": amber,
         "house_of_evening": evening, "camp": bare, "hill_path": bare,
         "sandbox": bare, "test_arena": bare, "forest_ford": bare, "terrain_presets_demo": bare}  # 시험 맵 넷은 지형만(2026-12-20)
# 두꺼운 담(wall 층 out 1)에 덧붙이 — enclose() 인자(2026-12-20 벽 재설계: 담은 두껍게, 왜 지었는지 보이게)
ENCLOSE = {
    "vartan_march": [dict(x0=50, y0=16, x1=86, y1=46, pier_every=7),  # 장원 돌담: 모서리 탑·버팀벽
                     dict(x0=130, y0=39, x1=146, y1=57, tower_h=3.0, towers=["ne", "sw"], pier_every=6, broken=0.7)],  # 버려진 초소
    "amber_fields": [dict(x0=10, y0=34, x1=32, y1=52, tower_h=3.6, towers=["nw", "ne"], pier_every=6, broken=0.3),  # 출장 수도원
                     dict(x0=142, y0=47, x1=158, y1=60, towers="none", pier_every=5)],  # 칼레단 성벽(탑은 amber()의 turret)
    "house_of_evening": [dict(x0=38, y0=58, x1=124, y1=118, pier_every=8)],  # 수도원 흰 담
    "ashbrook_vale": [dict(x0=16, y0=94, x1=46, y1=118, towers="none", pier_every=0)],  # 농가 돌담: 틈마다 돌무더기만
    "forest_ford": [dict(x0=8, y0=7, x1=21, y1=18, tower_h=3.0, towers=["nw"], pier_every=5, broken=1.0)],  # 무너진 옛 담
}
PROP_GAIN = 0.72  # 키트 소품(어두운 돌)과 섞일 때 유적 돌 밝기 — 옮기는 맵은 모두 키트 소품이 있다
GAIN_OVER = {"amber_fields": 0.92}  # 칼레단 문루·탑이 맞붙은 성벽(지형 돌, 밝기 1)과 같은 돌로 보이게


def used_cells(o, out):
    """맵 데이터에서 칸을 쓰는 곳(flags 제외) — cell·at·cells."""
    if isinstance(o, dict):
        for k, v in o.items():
            if k == "flags" and isinstance(v, list):
                continue
            if k in ("cell", "at") and isinstance(v, list) and len(v) == 2 and all(isinstance(t, (int, float)) for t in v):
                out.add((int(v[0]), int(v[1])))
            elif k == "cells" and isinstance(v, list):
                for c in v:
                    if isinstance(c, list) and len(c) == 2:
                        out.add((int(c[0]), int(c[1])))
            else:
                used_cells(v, out)
    elif isinstance(o, list):
        for v in o:
            used_cells(v, out)


def main():
    mid, cells_txt = sys.argv[1], sys.argv[2]
    path = os.path.join(ROOT, "data", "maps", mid + ".json")
    src = open(path, encoding="utf-8").read()
    m = json.loads(src)
    indent = 2 if json.dumps(m, indent=2, ensure_ascii=False) + "\n" == src else 1  # 맵 파일 원래 들여쓰기 그대로
    rows = open(cells_txt, encoding="utf-8").read().splitlines()
    old = {tuple(c) for c in m["art"].get("ruin_block", [])}
    m["flags"] = [f for f in m.get("flags", []) if not (tuple(f["cell"]) in old and f["flags"] == ["impassable"])]
    used = set()
    used_cells({k: v for k, v in m.items() if k not in ("art",)}, used)
    used |= {tuple(int(t) for t in p["at"]) for p in m["art"].get("props", []) if "at" in p}
    fn = DRESS[mid]
    if fn in (ashbrook, bare, fallen):
        build, block = fn()
        if mid in ENCLOSE:
            sn = Snap(rows, used)
            for kw in ENCLOSE[mid]:
                enclose(sn, **kw)
            build, block = build + sn.b, block + sn.block
    else:
        # 막는 칸 둘레는 새로 단 막힘이 아니면(old) 칸 글자에서 막힘(x)으로 보이므로 그 칸은 바닥으로 되돌려 본다
        rows = [list(r) for r in rows]
        for x, y in old:
            if rows[y][x] != "x":
                continue  # 이미 바닥으로 찍힌 칸(막힘을 뺀 칸 글자표)
            near = [rows[y + dy][x + dx] for dy in (-1, 0, 1) for dx in (-1, 0, 1)
                    if 0 <= y + dy < len(rows) and 0 <= x + dx < len(rows[y + dy]) and rows[y + dy][x + dx] in "0123456789abcdefg"]
            if near:
                rows[y][x] = max(set(near), key=near.count)
        sn = Snap(["".join(r) for r in rows], used)
        fn(sn)
        for kw in ENCLOSE.get(mid, []):
            enclose(sn, **kw)
        if sn.miss:
            print("빈 자리 없음: " + ", ".join(sn.miss))
        build, block = sn.b, sn.block
    bad = []
    cells = sorted({(int(x), int(z)) for x, z in block})
    for c in cells:
        ch = rows[c[1]][c[0]]
        if ch in "#xo~^p@" and c not in old:
            bad.append("%s 칸 글자 %s" % (c, ch))
        elif c in used:
            bad.append("%s 맵 데이터가 쓰는 칸" % (c,))
    if bad:
        print("자리 어긋남:\n  " + "\n  ".join(bad))
        sys.exit(1)
    for c in cells:
        m["flags"].append({"cell": [c[0], c[1]], "flags": ["impassable"]})
    m["art"]["terrain"] = "ruin"
    m["art"]["water"] = WATER
    m["art"]["ruin_build"] = build
    m["art"]["ruin_block"] = [list(c) for c in cells]
    if build:
        m["art"]["ruin_prop_gain"] = GAIN_OVER.get(mid, PROP_GAIN)
    open(path, "w", encoding="utf-8").write(json.dumps(m, indent=indent, ensure_ascii=False) + "\n")
    print("%s: 소품 %d · 막는 칸 %d" % (mid, len(build), len(cells)))


if __name__ == "__main__":
    main()
