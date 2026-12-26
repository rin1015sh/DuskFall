"""지역 콘텐츠 쓰기 도구(2026-12-24 월드 확장): 대화·몬스터·아이템·퀘스트·조우·상점을 짧게 적어 data/ JSON으로 굽는다.
 저장소 뿌리에서 `python3 tools/maps/<지역>_story.py`. 퀘스트·아이템·조우·상점은 지역마다 파일 하나: data/content/regions/<지역>_<종류>.json (RulesDB가 data/ 아래를 모두 읽는다).
 대화 줄임 꼴:
   talk(id, (ko, en), "indifferent", [N(...), ...], note=, starts=[(["flag"], "node")], on_enter=…, on_flags=…, after=[(who, ko, en, req)])
   N(id, ko, en, [O...], fx="flag:a xp:.. ", auto=[(능력, 기술, dc, 태그, ko, en)], end=참)
   O(ko, en, 다음, req="a !b c|d", ck="cha persuasion 13 성공 실패", fx="gold:-50 give:x*2 take:y", cost=50)
   fx: flag:이름 · gold:±n · give:id[*n] · take:id[*n] · hostile[:세력] · pacify[:세력] · shop:id · xp:n · weaken:0.5 · travel:맵:스폰 · dead:깃발(상대가 죽으면) · beat:깃발(죽거나 물러나면) · goal:id · end"""
import json, os
T = lambda ko, en: {"ko": ko, "en": en}
J = lambda v: json.dumps(v, ensure_ascii=False)
OUT = "data/content/regions"
REWRITE = os.environ.get("DUSKFALL_REWRITE") == "1"


def put_new(p, t):
    """대화·몬스터·일지는 **JSON이 원본**이다(2026-12-25 내러티브 개편). 이미 있는 파일은 다시 쓰지 않는다 —
    전에는 지역 스크립트를 다시 돌리면 고친 대사와 나중에 넣은 우두머리 단계·예고가 사라졌다. 정말 새로 쓰려면 DUSKFALL_REWRITE=1."""
    if os.path.exists(p) and not REWRITE:
        if open(p).read() != t: print("그대로 둠(JSON이 원본):", p)
        return
    open(p, "w").write(t)


def fxs(s):
    out = []
    for w in (s or "").split():
        k, _, v = w.partition(":")
        if k == "flag": out.append({"type": "set_flag", "flag": v})
        elif k == "gold": out.append({"type": "gold", "add": int(v)})
        elif k in ("give", "take"):
            i, _, n = v.partition("*")
            e = {"type": k + "_item", "item": i}
            if n: e["count"] = int(n)
            out.append(e)
        elif k in ("hostile", "pacify"): out.append({"type": k, **({"faction": v} if v else {})})
        elif k == "shop": out.append({"type": "open_shop", "shop": v})
        elif k == "xp": out.append({"type": "xp", "add": int(v)})
        elif k == "goal": out.append({"type": "inspiration_goal", "goal": v})
        elif k == "weaken": out.append({"type": "weaken", "hp": float(v)})
        elif k == "travel":
            a, b = v.split(":"); out.append({"type": "travel", "to": a, "spawn": b})
        elif k in ("dead", "beat"):
            out.append({"type": "result_flags", "on": "death" if k == "dead" else "defeat", "flags": v.split(",")})
        elif k == "end": out.append({"type": "end"})
        else: raise SystemExit("모르는 효과 " + w)
    return out


def O(ko, en, to=None, req="", ck="", fx="", cost=0):
    o = {"text": T(ko, en)}
    if req: o["requires"] = req.split()
    if ck:
        ab, sk, dc, ok, no = ck.split()
        o["check"] = {"ability": ab, "skill": sk, "dc": int(dc)}
        o["success"], o["fail"] = ok, no
    elif to: o["goto"] = to
    if fx: o["effects"] = fxs(fx)
    if cost: o["cost_gold"] = cost
    return o


def N(id, ko, en, opts=None, fx="", auto=(), end=False):
    n = {"id": id, "text": T(ko, en)}
    if auto: n["auto"] = [{"ability": a, "skill": s, "dc": d, "tag": t, "line": T(k, e)} for a, s, d, t, k, e in auto]
    if fx: n["effects"] = fxs(fx)
    if opts: n["options"] = opts
    if end or not opts: n["end"] = True
    return n


def talk(id, speaker, attitude, nodes, note="", starts=(), on_enter=None, on_flags=None, after=(), start=None, **k):
    d = {"schema": "dialogue_v1", "id": id}
    if note: d["note_ko"] = note
    d.update({"speaker": T(*speaker), "attitude": attitude, "start": start or nodes[0]["id"]})
    if starts: d["starts"] = [{"requires": r.split() if isinstance(r, str) else r, "node": n} for r, n in starts]
    if on_enter: d["on_enter"] = on_enter
    if on_flags: d["on_flags"] = on_flags
    if after: d["after"] = [{"who": w, "text": T(ko, en), **({"requires": rq.split()} if rq else {})} for w, ko, en, rq in after]
    d.update(k); d["source"] = "original"
    ids = {n["id"] for n in nodes}
    assert len(ids) == len(nodes), (id, "노드 이름이 겹친다")
    seen = set()
    for n in nodes:
        assert n["text"]["ko"] and n["text"]["en"], (id, n["id"])
        for o in n.get("options", []):
            for key in ("goto", "success", "fail"):
                if key in o: assert o[key] in ids, (id, n["id"], o[key]); seen.add(o[key])
    lost = ids - seen - {d["start"]} - {s["node"] for s in d.get("starts", [])}
    assert not lost, (id, "닿지 않는 노드", lost)
    t = "{\n" + "".join(' "%s": %s,\n' % (a, J(b)) for a, b in d.items() if a != "source") + ' "nodes": [\n' + ",\n".join("  " + J(n) for n in nodes) + '\n ],\n "source": "original"\n}\n'
    json.loads(t); put_new("data/dialogues/%s.json" % id, t)
    return id


def monster(id, base, name, note, art=None, drop=(), **over):
    """base 몬스터를 바탕으로 고쳐 새 몬스터 하나. art는 art.doll을 통째로 바꾼다."""
    d = json.load(open("data/monsters/%s.json" % base))
    for k in ("weight_note_ko",) + tuple(drop): d.pop(k, None)
    d.update({"id": id, "name": T(*name), "source": "original", "notes_ko": note}, **over)
    if art: d["art"] = {"image": over.get("image", d["art"]["image"]), "doll": art}
    d.pop("image", None)
    put_new("data/monsters/%s.json" % id, "{\n" + ",\n".join(' "%s": %s' % (k, J(v)) for k, v in d.items()) + "\n}\n")
    return id


def atk(id, ko, en, bonus, dmg, kind="melee", reach=1, rng=None, **k):
    a = {"id": id, "name": T(ko, en), "type": "attack", "kind": kind, "bonus": bonus, "reach_tiles": reach,
         "damage": [{"dice": x.split()[0], "damage_type": x.split()[1]} for x in dmg.split(", ")]}
    if rng: a["range_tiles"] = [rng, rng]
    a.update(k); return a


def burst(id, ko, en, ab, dc, dmg, shape, rng=0, recharge="5-6", extra=(), **k):
    """범위 내성 행동. shape 예: {"shape": "sphere", "radius_tiles": 2}"""
    ds = [{"type": "damage", "dice": x.split()[0], "damage_type": x.split()[1]} for x in dmg.split(", ")]
    a = {"id": id, "name": T(ko, en), "type": "save", "ability": ab, "dc": dc, "range_tiles": rng, "area": shape,
         "fail": ds + list(extra), "success": [{**x, "scale": 0.5} for x in ds]}
    if recharge: a["recharge"] = recharge
    a.update(k); return a


def item(id, name, category, rarity, price, icon, notes="", kg=0.1, material="metal", **k):
    d = {"id": id, "name": T(*name), "category": category, "rarity": rarity, "weight_kg": kg, "price_gp": price, "material": material}
    if category == "magic": d = {"id": id, "unique": True, **d}  # 상점 무작위 진열에서 빠진다
    d.update(k)
    if notes: d["notes_ko"] = notes
    d["source"] = "original"; d["icon"] = icon
    return d


def quest(id, name, desc, start, steps):
    """steps: (id, 조건, ko, en[, True = 끝 | "fail" = 끝내 못 함]) — 조건 글: "flag a" · "zone z" · "map m" · "a & b"(모두) · "a | b"(하나라도) · "!a"(아님)"""
    return {"id": id, "name": T(*name), "desc": T(*desc), "start": [cond(s) for s in start],
            "steps": [{"id": s[0], "when": cond(s[1]), "text": T(s[2], s[3]), **(({"fails": True} if s[4] == "fail" else {"completes": True}) if len(s) > 4 else {})} for s in steps], "source": "original"}


def cond(s):
    if " & " in s: return {"all": [cond(x) for x in s.split(" & ")]}
    if " | " in s: return {"any": [cond(x) for x in s.split(" | ")]}
    if s.startswith("!"): return {"not": cond(s[1:])}
    k, _, v = s.partition(" ")
    return {"flag": k} if not v else {{"zone": "zone_cleared"}.get(k, k): v}


def book(region, kind, rows, note):
    """data/content/regions/<지역>_<items|quests|encounters|shops>.json"""
    os.makedirs(OUT, exist_ok=True)
    s = kind[:-1]
    p = "%s/%s_%s.json" % (OUT, region, kind)
    ids = [r["id"] for r in rows]; assert len(ids) == len(set(ids)), ids
    t = '{\n "schema": "%s_v1",\n "note_ko": %s,\n "%s": [\n' % (s, J(note), kind) + ",\n".join("  " + J(r) for r in rows) + "\n ]\n}\n"
    json.loads(t); put_new(p, t)


def placed(region, on=None, at=None):
    """이름 있는 물건 하나씩(loot_tables.json placed): on = {스폰 id: 아이템}, at = {상자 id: 아이템}. 다시 돌려도 하나만."""
    p = "data/content/loot_tables.json"; t = open(p).read()
    for key, rows in (("on", on or {}), ("at", at or {})):
        for who, it in rows.items():
            i = "p_%s_%s_%s" % (region, who, it)
            if '"id": "%s"' % i in t: continue
            e = t.rindex("]"); t = t[:e].rstrip() + ",\n  " + json.dumps({"id": i, "map": region, "item": it, "source": "original", key: who}, ensure_ascii=False) + "\n ]" + t[e + 1:]
    json.loads(t); open(p, "w").write(t)
