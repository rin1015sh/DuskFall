#!/usr/bin/env python3
"""아이템마다 얻는 곳(맵 물체·대화·조우·몬스터·상점)을 모은다. 기획서 A5·C2 점검용.
  python3 tools/item_sources.py            요약(출처 없는 마법 물품 수, unique 표시가 빠진 보상)
  python3 tools/item_sources.py --mark     정해진 곳에서 얻는 마법 보상에 "unique": true를 단다(상점 무작위 진열에서 빠진다)
  python3 tools/item_sources.py --list     출처 없는 전설·매우 희귀 목록
"""
import collections, glob, json, os, re, sys

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))


def load_items():
    out = {}
    for f in ["data/content/items.json"] + sorted(glob.glob("data/content/regions/*_items.json")):
        for i in json.load(open(f))["items"]:
            out[i["id"]] = (f, i)
    return out


def walk(o, src, items, key=""):
    """그림(look)은 얻는 곳이 아니다"""
    if isinstance(o, dict):
        for k, v in o.items():
            if k in ("look", "art", "doll"):
                continue
            if k in items:
                src[k].add(CUR)
            walk(v, src, items, k)
    elif isinstance(o, list):
        for v in o:
            walk(v, src, items, key)
    elif isinstance(o, str) and o in items and key in ("item", "gives", "drops", "loot", "reward", "gear", "spoils", "items"):
        src[o].add(CUR)


CUR = ""


def sources(items):
    global CUR
    src = collections.defaultdict(set)
    for f in sorted(glob.glob("data/maps/*.json") + glob.glob("data/monsters/*.json") + glob.glob("data/dialogues/*.json")
                    + glob.glob("data/content/regions/*_encounters.json") + glob.glob("data/content/encounters*.json")
                    + glob.glob("data/content/loot_tables.json")):
        CUR = os.path.basename(f)[:-5]
        walk(json.load(open(f)), src, items)
    return src


def main():
    items = load_items(); src = sources(items)
    magic = {k: v for k, v in items.items() if v[1]["category"] == "magic"}
    want = [k for k in magic if src.get(k) and (magic[k][1]["source"] == "original" or magic[k][1]["rarity"] == "legendary")]
    if "--mark" in sys.argv:
        for k in want:
            f, i = magic[k]
            if i.get("unique"):
                continue
            s = open(f).read(); m = re.search(r'"id":\s*"%s",' % k, s)
            nl = re.match(r"\n(\s*)", s[m.end():])
            s = s[:m.end()] + (("\n" + nl[1]) if nl else " ") + '"unique": true,' + s[m.end():]
            json.loads(s); open(f, "w").write(s); print("unique", k)
        return
    print("마법 물품 %d · 정해진 곳에서 얻음 %d" % (len(magic), sum(1 for k in magic if src.get(k))))
    print("출처 없음(상점 무작위뿐):", dict(collections.Counter(magic[k][1]["rarity"] for k in magic if not src.get(k))))
    print("unique 표시 빠짐:", [k for k in want if not magic[k][1].get("unique")])
    if "--list" in sys.argv:
        for k in magic:
            if not src.get(k) and magic[k][1]["rarity"] in ("legendary", "very_rare"):
                print(" ", magic[k][1]["rarity"], k, magic[k][1]["name"]["ko"], magic[k][1]["price_gp"])


if __name__ == "__main__":
    main()
