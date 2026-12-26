#!/usr/bin/env python3
"""선택지마다 곁의 동료가 듣는 것(호감도 — scripts/rules/favor.gd)을 대화 JSON에 넣는다(2026-12-26).
  python3 tools/story/option_marks.py          tools/story/data/option_marks.txt대로 marks·favor를 넣는다(여러 번 돌려도 같다)
  python3 tools/story/option_marks.py --check  고치지 않고 표와 데이터가 같은지·동료마다 얼마나 오르내릴 수 있는지만 본다
표에 없는 선택지는 건드리지 않는다. 대화의 노드·번호가 바뀌면 표도 고친다(없는 자리는 오류). 파일의 줄 모양은 그대로 둔다."""
import collections, json, os, re, sys

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
M = dict(m="mercy", c="cruelty", h="honesty", d="deceit", g="greed", s="sacrifice", f="freedom", o="order")
LIKES = {r["id"]: r["likes"] for r in json.load(open("data/rules/regard.json"))["companions"]}


def table():
    for line in open("tools/story/data/option_marks.txt"):
        line = line.strip()
        if not line or line[0] == "#":
            continue
        did, rest = line.split(":", 1)
        rows = []
        for part in rest.split(";"):
            w = part.split()
            node, i = w[0].rsplit(".", 1)
            marks, favor = [], {}
            for x in w[1:]:
                k = re.fullmatch(r"([a-z]+)([+-]\d+)", x)
                if k:
                    assert k[1] in LIKES, (did, part)
                    favor[k[1]] = int(k[2])
                else:
                    marks += [M[c] for c in x]
            rows.append((node, int(i), marks, favor))
        yield did, rows


def option_spans(text):
    """{(노드 id, 번호): 선택지 객체의 '{' 자리}"""
    dec = json.JSONDecoder(); ws = " \t\r\n,:"; out = {}

    def skip(i):
        while text[i] in ws: i += 1
        return i

    def obj(i, want):  # 객체 안에서 want 키의 값 자리들
        i = skip(i) + 1; found = {}
        while True:
            i = skip(i)
            if text[i] == "}": return found
            k, i = dec.raw_decode(text, i); i = skip(i)
            if k in want: found[k] = i
            _, i = dec.raw_decode(text, i)

    def items(i):
        i += 1
        while True:
            i = skip(i)
            if text[i] == "]": return
            yield i
            _, i = dec.raw_decode(text, i)

    for n in items(obj(0, ["nodes"])["nodes"]):
        o = obj(n, ["id", "options"])
        nid = dec.raw_decode(text, o["id"])[0]
        for k, at in enumerate(items(o["options"]) if "options" in o else []):
            out[(nid, k)] = at
    return out


def main():
    check = "--check" in sys.argv
    n = 0; up = collections.Counter(); down = collections.Counter(); bad = 0
    for did, rows in table():
        p = f"data/dialogues/{did}.json"
        text = open(p).read(); data = json.loads(text); nodes = {x["id"]: x for x in data["nodes"]}
        spans = option_spans(text); edits = []
        for node, i, marks, favor in rows:
            o = nodes[node]["options"][i]; n += 1
            want = {k: v for k, v in (("marks", marks), ("favor", favor)) if v}
            if {k: o[k] for k in ("marks", "favor") if k in o} != want:
                assert "marks" not in o and "favor" not in o, f"{did} {node}.{i}: 이미 다른 값이 있다 — 손으로 고친다"
                edits.append((spans[(node, i)], want)); bad += 1
            for who, likes in LIKES.items():
                t = sum(likes.get(m, 0) for m in marks); v = (t > 0) - (t < 0) + favor.get(who, 0)
                (up if v > 0 else down)[who] += v
        if not check and edits:
            for at, want in sorted(edits, reverse=True, key=lambda e: e[0]):
                pad = re.match(r"\s*", text[at + 1:])[0]
                body = "".join(f'"{k}": {json.dumps(v, ensure_ascii=False)},{pad or " "}' for k, v in want.items())
                text = text[:at + 1] + pad + body + text[at + 1 + len(pad):]
            json.loads(text); open(p, "w").write(text)
    print(f"선택지 {n}개" + (f" · 표와 다른 것 {bad}" if check else f" · 넣은 것 {bad}"))
    for who in LIKES:
        print(f"  {who:8} 말로만 +{up[who]} / {down[who]}")
    return 1 if check and bad else 0


sys.exit(main())
