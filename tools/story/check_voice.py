#!/usr/bin/env python3
"""말투 지침(docs/story/VOICE_GUIDE.md) 자동 점검(2026-12-25). 고칠 것이 있으면 종료 코드 1.

  python3 tools/story/check_voice.py            # 고칠 것(!) · 볼 것(?) 과 요약
  python3 tools/story/check_voice.py --stats    # 화자마다 줄 수·문장 길이·욕

! 표기 짝 · 문장 앞 기술 이름 · 작가 메모 · 주인공 하오체 · 욕하지 않는 인물과 아이의 욕 · 조사 성공/실패 같은 글 · 실패 글 없음 · 게임 용어
? 조건 꼬리표 같은 선택지 · 긴 노드 · 여러 대화가 똑같이 쓰는 글
"""
import collections, glob, json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import revise as R  # 저장소 뿌리로 옮겨 준다

STRONG = re.compile(r"시발|씨발|좆|니미|느그|니 애미|네 애미|니 에미|애비 없는|에미 없는")
ROUGH = re.compile(r"개자식|새끼(?!들에게서|손가락|줄)|염병|지랄|뒈[져지질]|제기랄|개소리")
CLEAN = ("이렌", "세레이", "베스페론", "올루네", "오드릭", "점등인", "정원의 노인", "리네", "미로", "핌", "핍")
GAME = re.compile(r"\d\s*라운드|라운드|판정|명중 굴림|보너스 행동|레벨|\bDC\b")
SPEECH = re.compile(r"「([^」]*)」")
bad, look = [], []


def texts():
    for p in sorted(glob.glob("data/dialogues/*.json")):
        d = json.load(open(p)); did = os.path.basename(p)[:-5]
        for a, path in R.dialogue_addresses(d).items():
            if a != "speaker":
                yield did, d, a, R.at(d, path)


def examines():
    for p in sorted(glob.glob("data/maps/*.json")):
        stack = [json.load(open(p))]
        while stack:
            o = stack.pop()
            if isinstance(o, dict):
                if "dc" in o and isinstance(o.get("success"), dict) and "id" in o:
                    yield os.path.basename(p)[:-5], o
                stack.extend(o.values())
            elif isinstance(o, list):
                stack.extend(o)


seen, stats = collections.defaultdict(set), collections.defaultdict(lambda: [0, [], 0, 0])
for did, d, a, t in texts():
    at = "%s/%s" % (did, a); ko = t["ko"]; who = d["speaker"]["ko"]
    for why in R.lint(a, ko, t["en"]):
        bad.append("%s: %s" % (at, why))
    said = " ".join(SPEECH.findall(ko)) if "#" not in a and "*" not in a else ko
    if GAME.search(said): bad.append("%s: 게임 용어 — %s" % (at, GAME.search(said)[0]))
    if "#" in a:
        m = re.match(r"^\(([^)]*)\)", ko)
        if m and not re.search(r"다\.?$|…$", m[1]) and m[1] != "파티 교대": look.append("%s: 조건 꼬리표? — (%s)" % (at, m[1]))
        continue
    if len(ko) > 230: look.append("%s: 긴 글 %d자" % (at, len(ko)))
    if len(ko) > 45: seen[ko].add(did)
    if any(who.startswith(c) for c in CLEAN) and STRONG.search(said): look.append("%s: %s 대화에 센 욕 — 누가 하는 말인가" % (at, who))
    s = stats[who]; s[0] += 1
    s[1] += [len(x.strip()) for x in re.split(r"[.!?…]+", said) if x.strip()]
    s[2] += len(ROUGH.findall(said)); s[3] += len(STRONG.findall(said))
for ko, ids in seen.items():
    if len(ids) > 1: look.append("%s: 똑같은 글 — %s…" % (", ".join(sorted(ids)), ko[:40]))
n = 0
for m, e in examines():
    n += 1; ok = e["success"].get("text", e["success"]); no = e.get("fail", {}); no = no.get("text", no)
    if not isinstance(ok, dict) or "ko" not in ok: continue
    if not no.get("ko"): bad.append("%s/%s: 조사 실패 글 없음" % (m, e["id"]))
    elif no["ko"] == ok["ko"]: bad.append("%s/%s: 조사 성공 = 실패" % (m, e["id"]))
    elif len(no["ko"]) > 8 and no["ko"].rstrip(".…") in ok["ko"]: bad.append("%s/%s: 실패 글이 성공 글을 자른 것" % (m, e["id"]))
if "--stats" in sys.argv:
    for who, (c, ls, r, s) in sorted(stats.items(), key=lambda kv: -kv[1][0]):
        if c >= 8: print("%-14s 줄 %3d · 문장 평균 %4.1f자 · 욕 %d · 센 욕 %d" % (who, c, sum(ls) / max(1, len(ls)), r, s))
for x in look: print("?", x)
for x in bad: print("!", x)
print("고칠 것 %d · 볼 것 %d · 조사 글 %d개 · 센 욕 %d · 욕 %d" % (len(bad), len(look), n, sum(s[3] for s in stats.values()), sum(s[2] for s in stats.values())))
sys.exit(1 if bad else 0)
