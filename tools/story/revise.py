#!/usr/bin/env python3
"""글만 고치는 도구(2026-12-25 내러티브 개편). 노드·선택지·조건·효과·DC는 건드릴 수 없다.

  python3 tools/story/revise.py --dump torvan_gate camp_torvan_act1   # 고칠 글을 주소와 함께 보기
  python3 tools/story/revise.py --dump-quests [글자]                  # 일지(퀘스트) 글
  python3 tools/story/revise.py --check 고침.json                     # 쓰지 않고 검사만
  python3 tools/story/revise.py 고침.json …                           # 써 넣기(줄 모양은 그대로)

고침 파일: {"<대화 id>": {"<주소>": ["한국어", "English"], …}, "quests": {"<퀘스트 id>/<주소>": [...]}}
 대화 주소: speaker · greet(노드 글) · greet#2(셋째 선택지) · greet@0(첫 숨은 판정 줄) · greet~0(조건 있는 첫마디 says) · after*0(대화 뒤 한마디)
 퀘스트 주소: name · desc · steps#<단계 id>
"""
import glob, json, os, re, sys

os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
_dec = json.JSONDecoder()


def spans(text):
    """모든 문자열 값의 자리: {경로 튜플: (시작, 끝)}"""
    out = {}

    def ws(i):
        while text[i] in " \t\r\n":
            i += 1
        return i

    def val(i, path):
        i = ws(i)
        if text[i] == "{":
            i = ws(i + 1)
            while text[i] != "}":
                k, i = _dec.raw_decode(text, i)
                i = ws(i); assert text[i] == ":"
                i = ws(val(i + 1, path + (k,)))
                if text[i] == ",":
                    i = ws(i + 1)
            return i + 1
        if text[i] == "[":
            i = ws(i + 1); n = 0
            while text[i] != "]":
                i = ws(val(i, path + (n,))); n += 1
                if text[i] == ",":
                    i = ws(i + 1)
            return i + 1
        v, e = _dec.raw_decode(text, i)
        if isinstance(v, str):
            out[path] = (i, e)
        return e

    val(0, ())
    return out


def dialogue_addresses(d):
    """주소 → {ko, en}이 든 경로"""
    out = {"speaker": ("speaker",)}
    for i, n in enumerate(d["nodes"]):
        p = ("nodes", i)
        if "text" in n: out[n["id"]] = p + ("text",)
        for j, _ in enumerate(n.get("options", [])): out["%s#%d" % (n["id"], j)] = p + ("options", j, "text")
        for j, _ in enumerate(n.get("auto", [])): out["%s@%d" % (n["id"], j)] = p + ("auto", j, "line")
        for j, _ in enumerate(n.get("says", [])): out["%s~%d" % (n["id"], j)] = p + ("says", j, "text")
    for j, _ in enumerate(d.get("after", [])): out["after*%d" % j] = ("after", j, "text")
    return out


def quest_addresses(d):
    out = {}
    for i, q in enumerate(d["quests"]):
        for k in ("name", "desc"):
            if k in q: out["%s/%s" % (q["id"], k)] = ("quests", i, k)
        for j, s in enumerate(q.get("steps", [])):
            if "text" in s: out["%s/steps#%s" % (q["id"], s["id"])] = ("quests", i, "steps", j, "text")
    return out


def at(d, path):
    for k in path:
        d = d[k]
    return d


def quest_files():
    return ["data/content/quests.json"] + sorted(glob.glob("data/content/regions/*_quests.json"))


def rewrite(p, changes, addr):
    """changes: 주소 → [ko, en]. 바뀐 개수"""
    text = open(p, encoding="utf-8").read(); d = json.loads(text); sp = spans(text); cuts = []
    for a, (ko, en) in changes.items():
        path = addr[a]
        for lang, new in (("ko", ko), ("en", en)):
            if at(d, path)[lang] != new:
                x, y = sp[path + (lang,)]
                cuts.append((x, y, json.dumps(new, ensure_ascii=False)))
    for x, y, one in sorted(cuts, reverse=True):
        text = text[:x] + one + text[y:]
    json.loads(text)
    return text, len(cuts)


def dump(ids):
    for did in ids:
        d = json.load(open("data/dialogues/%s.json" % did)); ad = dialogue_addresses(d)
        print("=== %s | %s | %s%s" % (did, d["speaker"]["ko"], d["attitude"], " | " + d["note_ko"] if d.get("note_ko") else ""))
        for a, path in ad.items():
            if a == "speaker": continue
            t = at(d, path); more = ""
            if "#" in a or "~" in a or "*" in a:
                o = at(d, path[:-1]); bits = []
                if o.get("who"): bits.append(o["who"])
                if o.get("requires"): bits.append("조건 " + " ".join(o["requires"]))
                if o.get("check"): bits.append("%s DC %s → %s / 실패 %s" % (o["check"].get("skill"), o["check"].get("dc", "?"), o.get("success"), o.get("fail")))
                elif o.get("goto"): bits.append("→ " + o["goto"])
                if o.get("effects"): bits.append("효과 " + ",".join(str(e.get("flag", e["type"])) for e in o["effects"]))
                more = "   {" + " · ".join(bits) + "}" if bits else ""
            elif "@" in a:
                more = "   {숨은 판정 %s}" % at(d, path[:-1]).get("skill")
            else:
                n = at(d, path[:-1])
                if n.get("effects"): more = "   {효과 " + ",".join(str(e.get("flag", e["type"])) for e in n["effects"]) + "}"
            print("%s: %s\n    EN %s%s" % (a, t["ko"], t["en"], more))


def lint(a, ko, en):
    """글 규칙: 따옴표 짝, 옛 표기, 기술 이름, 작가 메모, 주인공 하오체"""
    bad = []
    if not ko.strip() or not en.strip(): bad.append("빈 글")
    if ko.count("「") != ko.count("」"): bad.append("「」 짝")
    if en.count('"') % 2: bad.append('영어 " 짝')
    if re.match(r"^[\[(](설득|통찰|기만|위협|종교|의학|역사|비전|자연|지각|조사|생존|운동|곡예|손재주|은신|공연|동물 조련)[\])]", ko): bad.append("기술 이름은 화면이 붙인다")
    if "#" in a:
        if "「" in ko: bad.append("선택지에는 「」를 쓰지 않는다(행동만 괄호)")
        if re.search(r"(거요|이오|하오|겠소|했소|았소|었소|있소|없소|시오)[.?!…]*$", ko) and not re.search(r"십시오[.?!…]*$", ko): bad.append("주인공 하오체")
    elif "*" not in a and "/" not in a and a != "speaker":
        if "(" in ko: bad.append("노드 글의 서술은 괄호 없이 쓴다")
    if re.search(r"— 또는|또는 그의 손에|자막 —", ko): bad.append("작가 메모")
    return bad


def main():
    args = sys.argv[1:]
    if not args: raise SystemExit(__doc__)
    if args[0] == "--dump": return dump(args[1:])
    if args[0] == "--dump-quests":
        for p in quest_files():
            d = json.load(open(p))
            for a, path in quest_addresses(d).items():
                t = at(d, path)
                if len(args) < 2 or args[1] in a: print("%s: %s\n    EN %s" % (a, t["ko"], t["en"]))
        return
    dry = args[0] == "--check"; files = args[1:] if dry else args
    n = 0; errs = []; writes = {}
    for f in files:
        for did, ch in json.load(open(f, encoding="utf-8")).items():
            if did == "quests":
                left = dict(ch)
                for p in quest_files():
                    ad = quest_addresses(json.load(open(p)))
                    mine = {a: left.pop(a) for a in list(left) if a in ad}
                    if mine:
                        writes[p], k = rewrite(p, mine, ad); n += k
                errs += ["퀘스트 주소 없음 " + a for a in left]
                errs += ["%s: %s" % (a, b) for a, v in ch.items() for b in lint(a, *v)]
                continue
            p = "data/dialogues/%s.json" % did
            if not os.path.exists(p):
                errs.append("대화 없음 " + did); continue
            ad = dialogue_addresses(json.load(open(p)))
            errs += ["%s/%s 주소 없음" % (did, a) for a in ch if a not in ad]
            errs += ["%s/%s: %s" % (did, a, b) for a, v in ch.items() for b in lint(a, *v)]
            writes[p], k = rewrite(p, {a: v for a, v in ch.items() if a in ad}, ad); n += k
    for e in errs: print("!", e)
    if errs: raise SystemExit("고칠 것 %d개 — 아무것도 쓰지 않았다" % len(errs))
    if not dry:
        for p, t in writes.items(): open(p, "w", encoding="utf-8").write(t)
    print("%s 글 %d개(한·영 따로), 파일 %d개" % ("검사 통과 —" if dry else "고침", n, len(writes)))


if __name__ == "__main__":
    main()
