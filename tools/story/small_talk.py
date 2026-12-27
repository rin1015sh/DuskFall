#!/usr/bin/env python3
"""짧은 대화(2026-12-27): 말을 걸 수 없던 사람들에게 한마디씩. 글은 tools/story/smalltalk/*.py, 결과는 data/dialogues/st_*.json + 맵 스폰의 dialogue.
  python3 tools/story/small_talk.py      # 다시 돌려도 같은 결과. 대화를 JSON에서 고쳤다면 돌리지 말 것(덮어쓴다)
글 한 덩이: T("이름", "맵:스폰 스폰", (화자 한, 영), (첫말 한, 영), (묻는 말 한, 영, 대답 한, 영)…, bye=(한, 영))"""
import glob, json, os, re, runpy
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
OUT = []
def T(id, who, speaker, first, *asks, bye=("(지나간다)", "(Move on)"), attitude="indifferent"): OUT.append((id, who, speaker, first, asks, bye, attitude))
def people(t):  # 생물과 그림으로만 선 사람(집 안 층까지)
    out = []
    def walk(o):
        if isinstance(o, dict):
            for k, v in o.items():
                if k in ("spawns", "figures") and isinstance(v, list): out.extend(x for x in v if isinstance(x, dict) and "id" in x)
                walk(v)
        elif isinstance(o, list):
            for v in o: walk(v)
    walk(json.loads(t)); return out
def two(p): return {"ko": p[0], "en": p[1]}
def main():
    for f in sorted(glob.glob(os.path.join(ROOT, "tools", "story", "smalltalk", "*.py"))): runpy.run_path(f, {"T": T})
    place = {}
    for id, who, sp, first, asks, bye, att in OUT:
        end = {"text": two(bye), "effects": [{"type": "end"}]}
        q = [{"text": {"ko": a[0], "en": a[1]}, "goto": "q%d" % i} for i, a in enumerate(asks)]
        nodes = [{"id": "greet", "text": two(first), "options": q + [end]}]
        for i, a in enumerate(asks): nodes.append({"id": "q%d" % i, "text": {"ko": a[2], "en": a[3]}, "options": [o for j, o in enumerate(q) if j != i] + [end]})
        json.dump({"schema": "dialogue_v1", "id": "st_" + id, "speaker": two(sp), "attitude": att, "small": True, "start": "greet", "nodes": nodes, "source": "original"}, open(os.path.join(ROOT, "data", "dialogues", "st_%s.json" % id), "w"), ensure_ascii=False, indent=1)
        m, ids = who.split(":")
        for s in ids.split(): place.setdefault(m, {})[s] = "st_" + id
    for m, w in place.items():
        p = os.path.join(ROOT, "data", "maps", m + ".json"); t = open(p).read(); n = 0
        for i, dlg in w.items():  # 파일 모양을 지킨다: 그 스폰의 id 뒤에 한 항목만 끼운다
            cur = next(s for s in people(t) if s["id"] == i).get("dialogue")
            if cur == dlg: n += 1; continue
            assert cur is None or cur.startswith("st_"), (m, i, cur)
            if cur: t = t.replace('"id": "%s", "dialogue": "%s"' % (i, cur), '"id": "%s", "dialogue": "%s"' % (i, dlg)); n += 1; continue
            for h in re.finditer(r'"id": "%s"' % re.escape(i), t):
                u = t[:h.end()] + ', "dialogue": "%s"' % dlg + t[h.end():]
                if any(s["id"] == i and s.get("dialogue") == dlg for s in people(u)): t = u; n += 1; break
        assert n == len(w), (m, n)
        open(p, "w").write(t)
        print(m, n)
if __name__ == "__main__": main()
