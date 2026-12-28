#!/usr/bin/env python3
"""주문이 여는 선택지를 대화에 넣는다(tools/story/data/spell_options.json). 몇 번 돌려도 같다 — 이미 있는 글이면 건너뛴다.
칸: [대화, 노드, 주문 표시, 갈 노드, ko, en, (더 필요한 조건)]. 변장은 기만 표식(deceit)이 붙는다.
쓰기: python3 tools/story/spell_options.py"""
import json
import os
import re

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..")
WORD = {"ancient_text": "ancient_text|any_creature"}


def close_of(s: str, i: int) -> int:
    """s[i]가 여는 괄호일 때 닫는 괄호 자리"""
    depth, quoted, j = 0, False, i
    while True:
        c = s[j]
        if quoted:
            if c == "\\":
                j += 1
            elif c == '"':
                quoted = False
        elif c == '"':
            quoted = True
        elif c in "[{":
            depth += 1
        elif c in "]}":
            depth -= 1
            if depth == 0:
                return j
        j += 1


def node_span(s: str, node: str) -> tuple:
    a = s.index("[", s.index('"nodes"'))
    i = a + 1
    while True:
        i = s.index("{", i)
        j = close_of(s, i)
        if json.loads(s[i:j + 1])["id"] == node:
            return i, j
        i = j + 1


def main() -> None:
    rows = json.load(open(os.path.join(ROOT, "tools/story/data/spell_options.json"), encoding="utf-8"))["options"]
    n = 0
    for r in rows:
        dialogue, node, tag, to, ko, en = r[:6]
        path = os.path.join(ROOT, "data/dialogues", dialogue + ".json")
        s = open(path, encoding="utf-8").read()
        i, j = node_span(s, node)
        data = json.loads(s[i:j + 1])
        assert to in [x["id"] for x in json.loads(s)["nodes"]], (dialogue, to)
        if any(o["text"]["ko"] == ko for o in data["options"]):
            continue
        o = {"requires": [WORD.get(tag, tag)] + (r[6] if len(r) > 6 else [])}
        if tag == "disguised":
            o["marks"] = ["deceit"]
        o.update({"text": {"ko": ko, "en": en}, "goto": to})
        # 노드 바로 아래의 "options"(글 속 낱말이 아니라 열쇠)
        k = next(m.end() - 1 for m in re.finditer(r'"options":\s*\[', s[i:j]) if s[i:i + m.start()].count("{") - s[i:i + m.start()].count("}") == 1) + i
        e = close_of(s, k)
        t = e
        while s[t - 1] in " \n\t":
            t -= 1
        first = re.match(r"\s*", s[k + 1:]).group(0)
        s = s[:t] + "," + (first or " ") + json.dumps(o, ensure_ascii=False) + s[t:]
        json.loads(s)
        open(path, "w", encoding="utf-8").write(s)
        n += 1
    print("선택지 %d개를 넣었다(모두 %d)" % (n, len(rows)))


if __name__ == "__main__":
    main()
