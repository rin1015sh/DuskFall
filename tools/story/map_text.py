#!/usr/bin/env python3
"""맵 조사 글의 원본(2026-12-25). tools/story/map_text.json의 글을 data/maps/*.json 조사 자리에 써 넣는다.

  python3 tools/story/map_text.py            # 모두 얹기(여러 번 돌려도 같다). patch.py가 끝에 저절로 부른다
  python3 tools/story/map_text.py --check    # 쓰지 않고 자리가 있는지만

map_text.json: {"<맵 id>": {"<조사 id>": {"success": [ko, en], "fail": [ko, en]}}} — 맵을 다시 구워도 글이 남도록 따로 둔다.
"""
import json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import revise as R  # 저장소 뿌리로 옮겨 준다

SRC = "tools/story/map_text.json"


def find(o, path=()):
    """조사 자리: (id, 경로) — 층·집 안에 든 것까지"""
    if isinstance(o, dict):
        if "id" in o and "dc" in o and isinstance(o.get("success"), dict):
            yield o["id"], path
        for k, v in o.items():
            yield from find(v, path + (k,))
    elif isinstance(o, list):
        for i, v in enumerate(o):
            yield from find(v, path + (i,))


def apply(check=False):
    errs = []; n = 0
    for m, rows in json.load(open(SRC, encoding="utf-8")).items():
        p = "data/maps/%s.json" % m
        if not os.path.exists(p):
            errs.append("맵 없음 " + m); continue
        text = open(p, encoding="utf-8").read(); d = json.loads(text); sp = R.spans(text); cuts = []; left = set(rows)
        for eid, path in find(d):
            if eid not in rows: continue
            left.discard(eid); e = R.at(d, path)
            for side, (ko, en) in rows[eid].items():
                if "text" in e.get(side, {}):
                    for lang, new in (("ko", ko), ("en", en)):
                        if e[side]["text"][lang] != new:
                            cuts.append(sp[path + (side, "text", lang)] + (json.dumps(new, ensure_ascii=False),))
                elif side == "fail" and "fail" not in e:  # 실패 글이 아예 없던 자리: success 앞에 끼운다
                    x = text.rindex('"success"', 0, sp[path + ("success", "text", "ko")][0])
                    cuts.append((x, x, '"fail": {"text": %s}, ' % json.dumps({"ko": ko, "en": en}, ensure_ascii=False)))
                else:
                    errs.append("%s/%s: %s에 글 자리가 없다" % (m, eid, side))
        errs += ["조사 자리 없음 %s/%s" % (m, a) for a in left]
        for x, y, one in sorted(cuts, reverse=True):
            text = text[:x] + one + text[y:]
        json.loads(text); n += len(cuts)
        if cuts and not check: open(p, "w", encoding="utf-8").write(text)
    for e in errs: print("!", e)
    print("조사 글 %d곳%s" % (n, " (쓰지 않음)" if check else " 고침"))
    return not errs


if __name__ == "__main__":
    sys.exit(0 if apply("--check" in sys.argv) else 1)
