"""월드 확장 지역마다 얻는 경험치 어림(월드 확장 성장 점검, 2026-12-24): `python3 tools/region_xp.py`
 적(물러가는 이 포함 모두 쓰러뜨림) + 구역 보상 + 장소 발견 + 대화(갈래가 많아 절반만) — 모두 pacing xp_rate를 곱한다. 그 레벨 한 칸을 올리는 데 드는 경험치의 몇 할인지 적는다."""
import glob, json, re
P = {m["id"]: m for m in json.load(open("data/rules/pacing.json"))["maps"]}
G = json.load(open("data/rules/progression.json"))
need = next(v for k, v in G.items() if "level" in k and isinstance(v, (list, dict)) and "xp" in json.dumps(v)) if "xp_table" not in G else G["xp_table"]
mon = {json.load(open(f))["id"]: json.load(open(f)) for f in glob.glob("data/monsters/*.json")}
th = [r["xp"] for r in need] if isinstance(need, list) else need
def cell(t, row, col): return t["rows"][min(max(row, 1), 12) - 1][t[[k for k in t if k in ("categories", "kinds", "sizes")][0]].index(col)]
R = {"drowned_bells": "db", "noonhold": "nh", "lent_market": "lm", "greyear_warren": "gw", "starwreck": "sw", "lightless_gaol": "lg"}
for m, a in R.items():
    d = json.load(open("data/maps/%s.json" % m)); lv, rate = P[m]["level"], P[m]["xp_rate"]
    sp = list(d["spawns"]) + [s for h in d.get("houses", []) for st in h["storeys"] for s in st.get("spawns", [])]
    foe = sum(cell(G["creature_xp"], max(lv, mon[s["monster"]]["level"]), mon[s["monster"]].get("xp_category", "combatant")) for s in sp if s.get("monster") and s.get("team", "enemy") == "enemy")
    zone = sum(cell(G["quest_step_xp"], lv, z["step"]) for z in d.get("zone_rewards", []))
    disc = sum(cell(G["discovery_xp"], lv, z["size"]) for z in d.get("discoveries", []))
    talk = sum(sum(map(int, re.findall(r'"type": "xp", "add": (\d+)', open(f).read()))) for f in glob.glob("data/dialogues/%s_*.json" % a)) // 2
    total = (foe + zone + disc) * rate + talk; step = th[lv] - th[lv - 1]
    print("%-15s Lv%2d ×%.1f 적 %5d 구역 %4d 발견 %4d 대화 %4d → %6d = 다음 레벨까지의 %3d%%" % (m, lv, rate, foe, zone, disc, talk, total, 100 * total / step))
