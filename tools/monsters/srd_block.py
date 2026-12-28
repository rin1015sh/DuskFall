#!/usr/bin/env python3
"""SRD 5.2.1 통계 블록(docs/srd/12·13) → 몬스터 데이터 초안.

숫자(AC·HP·속도·능력치·내성·기술·저항·명중·피해·DC·범위)는 원문에서 읽는다. 변환 규칙은 /add-monster 스킬과 같다:
5피트 1칸, 사거리 상한 12칸, 재충전 5–6 → 3턴·6 → 6턴(4–6은 5–6으로), 붙잡기 → 속박.
이름(한글)·외형·특수 능력은 srd_table.py에서 덧입힌다.
"""
import json, os, re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
SRD = "".join(open(os.path.join(ROOT, "docs/srd", f), encoding="utf-8").read() + "\n" for f in ("12_MonstersA-Z.md", "13_Animals.md"))
AB = ["str", "dex", "con", "int", "wis", "cha"]
LONG = {"Strength": "str", "Dexterity": "dex", "Constitution": "con", "Intelligence": "int", "Wisdom": "wis", "Charisma": "cha"}
DTYPES = {"acid", "bludgeoning", "cold", "fire", "force", "lightning", "necrotic", "piercing", "poison", "psychic", "radiant", "slashing", "thunder"}
CONDS = {"blinded", "charmed", "frightened", "paralyzed", "petrified", "poisoned", "prone", "restrained", "stunned", "unconscious"}
CR_LEVEL = json.load(open(os.path.join(ROOT, "data/rules/progression.json"), encoding="utf-8"))["cr_to_level"]["rows"]


def block(name):
    m = re.search(r"^### " + re.escape(name) + r"\n(.*?)(?=^### |^## |\Z)", SRD, re.S | re.M)
    assert m, "SRD에 없다: " + name
    return m.group(1)


def snake(s):
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")


def tiles(ft):
    return min(12, max(1, int(ft) // 5))


def damages(text):
    return [{"dice": (d or n).replace(" ", ""), "damage_type": t.lower()} for n, d, t in
            re.findall(r"(\d+)(?: \((\d+d\d+(?: [+-] \d+)?)\))? (\w+) damage", text) if t.lower() in DTYPES]


def cr_level(cr):
    return next(r["level"] for r in CR_LEVEL if cr <= r["cr_max"])


def draft(name):
    b = block(name)
    g = lambda p, d="": (re.search(p, b) or [None, d])[1]
    kind = re.search(r"\n\*(?P<size>\w+)(?: or \w+)? (?P<type>\w+)", b)
    fr = g(r"\*\*CR\*\* (\S+)")
    cr = eval(fr) if "/" in fr else int(fr)
    cr = int(cr) if cr == int(cr) else cr
    speed = g(r"Speed:\*\* (.*)")
    walk = int(re.match(r"(\d+)", speed)[1]) // 5
    fly = re.search(r"Fly (\d+)", speed)
    rows = {k: [int(x) for x in re.findall(r"[+-]?\d+", g(r"\|\s+" + k + r"\s+\|(.*)\|"))] for k in ("SCORE", "SAVE")}
    d = {"schema": "monster_v1", "id": snake(name), "name": {"ko": None, "en": name}, "size": kind["size"].lower(), "creature_type": kind["type"].lower(),
         "cr": cr, "xp": int(g(r"XP ([\d,]+)").replace(",", "")), "level": cr_level(cr), "xp_category": "combatant",
         "proficiency_bonus": int(g(r"PB \+(\d)")), "ac": int(g(r"Class:\*\* (\d+)")), "hp": int(g(r"Points:\*\* (\d+)")), "speed_tiles": walk,
         "abilities": dict(zip(AB, rows["SCORE"])), "saves": dict(zip(AB, rows["SAVE"]))}
    sk = g(r"Skills:\*\* (.*)")
    if sk:
        d["skills"] = {snake(k): int(v) for k, v in re.findall(r"([A-Z][\w ]+?) \+(\d+)", sk)}
    for key, lab in (("resistances", "Resistances"), ("vulnerabilities", "Vulnerabilities"), ("immunities", "Immunities")):
        line = g(lab + r":\*\* (.*)").lower()
        words = [w.strip() for w in re.split(r"[;,]", line)]
        t = [w for w in words if w in DTYPES]
        if t:
            d[key] = t
        if key == "immunities":
            c = [w for w in words if w in CONDS] + (["restrained"] if "grappled" in words and "restrained" not in words else [])
            if c:
                d["condition_immunities"] = c
    dv = re.search(r"(?:darkvision|blindsight) (\d+)", b)
    if dv:
        d["senses"] = {"darkvision_tiles": min(24, int(dv[1]) // 5)}
    if fly:
        d["fly_tiles"] = int(fly[1]) // 5
        if "(hover)" in speed:
            d["hover"] = True
    acts = {}
    body = b[b.find("#### Actions"):] if "#### Actions" in b else ""
    body = re.split(r"\n#### (?:Bonus|Reactions|Legendary)", body)[0]
    for nm, text in re.findall(r"\*\*_(.+?)\._\*\*(.*?)(?=\*\*_|\n#### |\Z)", body, re.S):
        rc = re.search(r"\(Recharge (\d)", nm)
        base = re.sub(r" \(.*", "", nm)
        a = {"id": snake(base), "name": {"ko": None, "en": base}}
        atk = re.search(r"\*(Melee or Ranged|Melee|Ranged) Attack Roll:\*\s*\+(\d+)", text)
        sv = re.search(r"\*(\w+) Saving Throw\*: DC (\d+)", text)
        if atk:
            k = {"Melee": "melee", "Ranged": "ranged"}.get(atk[1], "both")
            rch = re.search(r"reach (\d+)", text)
            a.update({"type": "attack", "kind": k, "bonus": int(atk[2]), "reach_tiles": tiles(rch[1]) if rch else 1,
                      "damage": damages(re.split(r"\. If|, or |—or|\*.*Failure|, and the target is", text)[0])})
            rg = re.search(r"range (\d+)(?:/(\d+))?", text)
            if rg:
                a["range_tiles"] = [tiles(rg[1])] * 2
            hit = []
            mx = re.search(r"a (\w+) or smaller creature", text)
            gr = re.search(r"Grappled condition \(escape DC (\d+)\)", text)
            if gr:
                hit.append({"type": "apply_condition", "id": "restrained", "escape_dc": int(gr[1]), "grapple": True})
            if "Prone condition" in text and "straight toward" not in text:
                hit.append({"type": "apply_condition", "id": "prone"})
            if re.search(r"Poisoned condition until the (start|end) of", text):
                hit.append({"type": "apply_condition", "id": "poisoned", "turns": 1})
            for h in hit:
                if mx:
                    h["max_size"] = mx[1].lower()
            if hit:
                a["on_hit"] = hit
        elif sv:
            a.update({"type": "save", "ability": LONG[sv[1]], "dc": int(sv[2])})
            ar = re.search(r"(\d+)-foot(?:-long, (\d+)-foot-wide)? (Cone|Line|Emanation)", text)
            rg = re.search(r"within (\d+) feet", text)
            if ar:
                sh = {"Cone": "cone", "Line": "line", "Emanation": "sphere"}[ar[3]]
                a["area"] = {"shape": sh, ("radius_tiles" if sh == "sphere" else "length_tiles"): tiles(ar[1])}
                a["range_tiles"] = 0 if sh == "sphere" else tiles(ar[1])
            else:
                a["range_tiles"] = tiles(rg[1]) if rg else 1
                a["targets"] = 1
            fail = re.search(r"\*(?:First )?Failure:?\*:?(.*?)(?=\*(?:Success|Second)|\Z)", text, re.S)
            ft = fail[1] if fail else ""
            a["fail"] = [dict(type="damage", **x) for x in damages(ft)]
            if re.search(r"Half damage", text):
                a["success"] = [dict(e, scale=0.5) for e in a["fail"] if e["type"] == "damage"]
        else:
            continue
        if rc:
            a["recharge"] = "6" if rc[1] == "6" else "5-6"
        acts[a["id"]] = a
    d["actions"] = list(acts.values())
    return d
