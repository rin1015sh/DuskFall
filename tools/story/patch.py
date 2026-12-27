#!/usr/bin/env python3
"""대화·맵에 덧붙이는 것(2026-12-25). 지역 생성기(tools/maps/*_story.py)가 다시 쓰는 파일에도 다시 얹을 수 있게 따로 둔다.
  python3 tools/story/patch.py            patches/*.py를 맵에 모두 얹는다(여러 번 돌려도 같다). 대화는 건드리지 않는다 — JSON이 원본(고칠 때는 revise.py)
  python3 tools/story/patch.py w11_새묶음   새로 쓴 묶음 하나를 대화까지 얹는다
patches/<묶음>.py가 쓰는 말:
  T(ko, en)                              글
  O(ko, en, goto=…, requires=[…], …)     선택지
  N(id, ko, en, options=[…], effects=[…])  노드(선택지가 없으면 끝)
  opt(대화, 노드, 선택지, at=None)        기존 노드에 선택지를 더한다(같은 글이 있으면 갈아 끼운다). at = 끼울 자리
  node(대화, 노드)                       노드를 더한다(같은 id면 갈아 끼운다)
  dialogue(id, 머리말, 말하는 이, 노드…)  새 대화 파일
  spawn(맵, 항목) · spawn_set(맵, 스폰 id, {…}) · thing(맵, "examines"|"objects"|…, 항목)   맵에 놓기(id가 같으면 갈아 끼운다)
  mood(맵, 빛)                           빛 대본(art.moods)의 바탕에 끼우기
"""
import glob, json, os, runpy, sys

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
_open = {}


def _spans(text, key):
    """맨 바깥 객체의 key 배열에 든 항목들의 [시작, 끝)과 배열 끝 자리. 없으면 None"""
    dec = json.JSONDecoder(); i = text.index("{") + 1
    ws = " \t\r\n,"
    while True:
        while text[i] in ws:
            i += 1
        if text[i] == "}":
            return None
        k, i = dec.raw_decode(text, i)
        while text[i] in ws + ":":
            i += 1
        if k != key or text[i] != "[":
            _, i = dec.raw_decode(text, i)
            continue
        out = []; i += 1
        while True:
            while text[i] in ws:
                i += 1
            if text[i] == "]":
                return out, i
            _, e = dec.raw_decode(text, i)
            out.append((i, e)); i = e


def _key(item):
    """id가 없는 항목(이동 칸)은 칸·행선지·조건으로 알아본다"""
    return item.get("id") or json.dumps([item.get("cell"), item.get("to"), item.get("when")])


def _save(p, new):
    """바뀐 항목만 다시 쓴다(손으로 맞춘 줄 모양을 지킨다)."""
    if not os.path.exists(p):
        return json.dumps(new, ensure_ascii=False, indent=1) + "\n"
    text = open(p, encoding="utf-8").read(); old = json.loads(text)
    for key in new:
        if new[key] == old.get(key):
            continue
        if not isinstance(new[key], list):  # 배열이 아닌 값(on_spot 등): 통째로 다시 쓴다
            return json.dumps(new, ensure_ascii=False, indent=1) + "\n"
        if key not in old:
            i = text.rindex("}")
            text = text[:i].rstrip() + ",\n \"%s\": [\n ]\n}" % key + text[i + 1:]
            old[key] = []
        spans, end = _spans(text, key)
        prev = {}
        for (x, y) in spans:
            item = json.loads(text[x:y]); prev[_key(item)] = (x, y, item)
        cuts, tail = [], []
        for item in new[key]:
            hit = prev.get(_key(item))
            one = json.dumps(item, ensure_ascii=False)
            if hit is None:
                tail.append(one)
            elif hit[2] != item:
                cuts.append((hit[0], hit[1], one))
        keep = {str(i.get("id")) for i in new[key]}
        for k, (x, y, it) in prev.items():  # 뺀 항목(뒤의 쉼표·줄바꿈까지)
            if it.get("id") and str(it["id"]) not in keep:
                e = y
                while e < len(text) and text[e] in ", \t\r\n":
                    e += 1
                if text[e] != "]":
                    cuts.append((x, e, ""))
                else:
                    b = x
                    while text[b - 1] in ", \t\r\n":
                        b -= 1
                    cuts.append((b, y, ""))
        if tail:
            at = spans[-1][1] if spans else text.rindex("[", 0, end) + 1
            pad = "\n  "
            cuts.append((at, at, ("," if spans else "") + pad + ("," + pad).join(tail) + ("" if spans else "\n ")))
        for x, y, one in sorted(cuts, reverse=True):
            text = text[:x] + one + text[y:]
    assert json.loads(text) == new, p
    return text


def load(p):
    if p not in _open:
        _open[p] = json.load(open(p, encoding="utf-8"))
    return _open[p]


def dlg(did):
    return load("data/dialogues/%s.json" % did)


def T(ko, en):
    return {"ko": ko, "en": en}


def O(ko, en, goto=None, **k):
    o = {"text": T(ko, en)}
    if goto:
        o["goto"] = goto
    o.update(k)
    return o


def N(id, ko, en, options=None, effects=None, **k):
    n = {"id": id, "text": T(ko, en)}
    if effects:
        n["effects"] = effects
    if options:
        n["options"] = options
    else:
        n["end"] = True
    n.update(k)
    return n


def flag(f):
    return {"type": "set_flag", "flag": f}


def put(lst, item, key="id"):
    for i, x in enumerate(lst):
        if x.get(key) == item[key]:
            lst[i] = item
            return
    lst.append(item)


def opt(did, nid, o, at=None):
    n = next(x for x in dlg(did)["nodes"] if x["id"] == nid)
    if "options" not in n:
        raise SystemExit("%s/%s: 선택지가 없는 노드" % (did, nid))
    for i, x in enumerate(n["options"]):
        if x["text"] == o["text"]:
            n["options"][i] = o
            return
    n["options"].insert(len(n["options"]) if at is None else at, o)


def node(did, n):
    put(dlg(did)["nodes"], n)


def dialogue(id, note, speaker, *nodes, attitude="friendly", start=None, **head):
    p = "data/dialogues/%s.json" % id
    d = {"schema": "dialogue_v1", "id": id, "note_ko": note, "speaker": speaker, "attitude": attitude, "start": start or nodes[0]["id"], "source": "original"}
    d.update(head)
    d["nodes"] = list(nodes)
    _open[p] = d


def gmap(m):
    return load("data/maps/%s.json" % m)


def spawn(m, s):
    put(gmap(m)["spawns"], s)


def spawn_set(m, sid, vals):
    next(x for x in gmap(m)["spawns"] if x["id"] == sid).update(vals)


def thing(m, kind, item):
    put(gmap(m).setdefault(kind, []), item)


def mood(m, item):
    """art.moods 맨 앞(바탕 — 뒤의 것이 이긴다)에 끼운다. 줄 모양을 지키려고 글로 고친다. 같은 when·자리면 갈아 끼운다"""
    _moods.setdefault(m, []).append(item)


_moods = {}


def _write_moods(m, items):
    p = "data/maps/%s.json" % m
    text = open(p, encoding="utf-8").read(); old = json.loads(text)["art"].get("moods")
    a = text.index('"art"')
    if old is None:
        i = text.index("{", a) + 1
        text = text[:i] + '"moods": [%s], ' % ", ".join(json.dumps(x, ensure_ascii=False) for x in items) + text[i:]
    else:
        i = text.index('"moods"', a); i = text.index("[", i)
        _, e = json.JSONDecoder().raw_decode(text, i)
        key = lambda x: json.dumps([x.get("when"), x.get("rect"), x.get("zone")])
        mine = {key(x) for x in items}
        keep = items + [x for x in old if key(x) not in mine]
        if keep == old:
            return
        text = text[:i] + "[" + ", ".join(json.dumps(x, ensure_ascii=False) for x in keep) + "]" + text[e:]
    json.loads(text); open(p, "w", encoding="utf-8").write(text)


def main():
    env = {k: v for k, v in globals().items() if not k.startswith("_") and k != "main"}
    n = 0
    names = [a for a in sys.argv[1:] if a != "--text"]
    for f in ["tools/story/patches/%s.py" % x for x in names] or sorted(glob.glob("tools/story/patches/*.py")):
        runpy.run_path(f, init_globals=env); n += 1
    for p, j in _open.items():
        if not names and p.startswith("data/dialogues/") and os.path.exists(p):
            continue
        out = _save(p, j)
        with open(p, "w", encoding="utf-8") as fh:
            fh.write(out)
    for m, items in _moods.items():
        _write_moods(m, items)
    print("묶음 %d개를 파일 %d개에 얹었다" % (n, len(_open)))
    sys.path.insert(0, "tools/story")
    if "--text" in sys.argv:  # 조사 글(map_text.json) 다시 얹기. 그 파일은 2026-12-27 설명조 걷어 내기보다 옛 글이라 맵의 새 글을 되돌린다 — 평소에는 쓰지 않는다
        import map_text
        map_text.apply()


if __name__ == "__main__":
    main()
