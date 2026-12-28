"""일곱째 관문의 집 셋(빵집·야경꾼네·베 짜는 집)과 칼레단·하루장터의 닮은 집 셋을 하는 일이 보이는 방으로(2026-12-28 — 사용자: 모든 방의 인상이 똑같다).
  python3 -B tools/maps/gate_homes.py      몇 번을 돌려도 같다. 닮은 층 찾기 = tests/test_solid_art.gd의 「판박이 방」"""
import copy, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from mapedit import Map
W = "walk"
GATE = {
 ("bakery", 0): (None, [  # 화덕과 반죽대가 앞, 밀가루 광이 뒤
  ["fireplace", "lit", 1, 1], ["kitchen_table", "messy", 3, 1], ["firewood", "cord", 1, 3], ["water_bucket", "full", 4, 2],
  ["bread_board", "full", 1, 5], ["bread_board", "picked", 1, 7], ["table", "intact", 4, 4], ["served_food", "loaves", 4, 4, W], ["stool", "base", 3, 4],
  ["shop_counter", "busy", 6, 6], ["scale", "weights", 8, 7], ["goods_shelf", "provisions", 8, 5],
  ["sack", "pile", 7, 1], ["sack", "full", 8, 1], ["grain_bin", "full", 8, 3]]),
 ("bakery", 1): (["##########", "#....N...#", "#........#", "#........#", "#...###d##", "#...#....#", "#...d....#", "#...#....#", "##########"], [
  ["sack", "pile", 1, 1], ["sack", "full", 2, 1], ["grain_bin", "lidded", 3, 1], ["sack", "slumped", 1, 2], ["rope_coil", "stack", 1, 3], ["straw_scatter", "a", 3, 3, W],
  ["dresser", "closed", 8, 1], ["bed", "made", 1, 6, {"size": [2, 2], "style": "plain"}], ["basket", "empty", 3, 5], ["blanket", "folded", 1, 5],
  ["washstand", "jug", 8, 5], ["bed", "messy", 5, 7, {"size": [2, 1], "dir": "w", "style": "plain"}], ["carpet", "round", 7, 6], ["chest", "closed", 8, 7]]),
 ("watch_house", 0): (None, [  # 밤마다 나갈 채비: 등잔·창·외투
  ["weapon_rack", "half", 1, 1], ["shield_rack", "half", 3, 1], ["lantern", "unlit", 2, 2, W], ["fireplace", "dying", 5, 1], ["armor_stand", "armor", 7, 2],
  ["tavern_table", "candle", 2, 4], ["chair", "e", 1, 4], ["stool", "toppled", 3, 5, W], ["desk", "cluttered", 7, 4], ["key_rack", "few", 8, 5], ["pelt_rug", "bear", 5, 4, W]]),
 ("watch_house", 1): (["##########", "#....#..N#", "#....#...#", "#....d...#", "#....#...#", "#....#...#", "##########"], [
  ["bunk_bed", "made", 1, 1], ["bed", "messy", 4, 1, {"size": [1, 2], "style": "cot"}], ["blanket", "crumpled", 3, 3, W], ["toolbox", "full", 1, 5], ["bottles", "fallen", 2, 4, W], ["crate", "open", 3, 5],
  ["item_map", "unrolled", 6, 5], ["lantern", "lit", 6, 1], ["armchair", "w", 8, 5], ["rope_coil", "single", 8, 4]]),
 ("weaver_house", 0): (None, [  # 실타래·천 더미·널어 말리는 베
  ["bed", "messy", 8, 1], ["bedding", "stack", 7, 1], ["parcels", "cloth", 8, 2], ["fireplace", "cold", 1, 1], ["washtub", "laundry", 3, 1],
  ["clothesline", "sheets", 5, 3, W], ["carpet", "red", 6, 4], ["table", "intact", 7, 5], ["stool", "base", 6, 5], ["blanket", "folded", 8, 5],
  ["parcels", "cloth", 1, 4], ["bedding", "pillows", 1, 5], ["basket", "toppled", 2, 5]]),
}
SWAP = {  # 칼레단·하루장터: 같은 틀에서 나온 집 — 바꿀 가구만
 ("calledan", "ch_king2"): {"kitchen_table": ["great_mirror", "dormant"], "barrel": ["potted_plant", "tree"], "sack": ["parcels", "cloth"], "bookshelf": ["dresser", "open"], "chest": ["parcels", "stack"], "carpet": ["carpet", "red"]},
 ("calledan", "ch_south1"): {"bookshelf": ["dish_hutch", "full"], "sack": ["firewood", "cord"], "carpet": ["carpet", "worn"], "barrel": ["storage_jar", "group"], "nightstand": ["nightstand", "plain"]},
 ("calledan", "ch_yard1"): {"straw_pile": ["barrel", "water"], "crate": ["washtub", "laundry"], "bedroll": ["bedding", "stack"], "cooking_pot": ["water_bucket", "full"], "table": ["table", "round"]},
 ("lent_market", "lm_h_double"): {"straw_pile": ["coat_pegs", "cloaks"], "bedroll": ["washstand", "used"], "cooking_pot": ["basket", "toppled"], "crate": ["dresser", "open"]},
 ("lent_market", "lm_h_ruin"): {"straw_pile": ["collapsed_timber", "rafters"], "cooking_pot": ["basket", "toppled"]},
}


if __name__ == "__main__":
    for mid in sorted({"seventh_gate"} | {k[0] for k in SWAP}):
        m = Map(mid)
        for hi, h in enumerate(m.get("houses")):
            for k, st in enumerate(h["storeys"]):
                if mid == "seventh_gate" and (h["id"], k) in GATE:
                    rows, props = GATE[(h["id"], k)]
                    if rows and rows != st["rows"]: m.set(rows, "houses", hi, "storeys", k, "rows")
                    if props != st["props"]: m.set(props, "houses", hi, "storeys", k, "props")
            sw = SWAP.get((mid, h["id"]))
            if not sw: continue
            new = copy.deepcopy(h["storeys"][0]["props"])
            for p in new:
                if p[0] in sw and p[:2] != sw[p[0]][:2]:
                    t = sw[p[0]]; p[0], p[1] = t[0], t[1]
                    if t[0] == "great_mirror": p[2] -= 1  # 두 칸 폭이라 벽에서 떼어 놓는다
            if new != h["storeys"][0]["props"]: m.set(new, "houses", hi, "storeys", 0, "props")
        m.save()
