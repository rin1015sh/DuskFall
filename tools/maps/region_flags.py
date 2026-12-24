"""월드 확장 지역의 깃발 등록부 굽기: `python3 tools/maps/region_flags.py` → docs/story/flags_regions.md(생성물 — 손으로 고치지 않는다).
 지역 앞글자(db_ gw_ sw_ lm_ lg_ nh_)로 시작하는 깃발·태그마다 켜는 곳과 읽는 곳(대화·맵·퀘스트·조우·결말)을 모은다. 켜기만 하고 읽지 않는 것·읽기만 하고 켜지 않는 것도 표 아래에 적는다."""
import glob, json, re, collections
AREAS = {"db": "종골", "nh": "한낮 수도원", "gw": "회색귀 옛 굴", "sw": "별배 무덤", "lm": "하루장터", "lg": "빛 없는 옥"}
sets, reads, ids = collections.defaultdict(set), collections.defaultdict(set), set()
NAME = re.compile(r"!?((?:%s)_[a-z0-9_]+)$" % "|".join(AREAS))


def put(book, v, where):
    for x in v if isinstance(v, list) else [v]:
        if isinstance(x, str):
            for one in x.split("|"):
                m = NAME.match(one.strip())
                if m: book[m.group(1)].add(where)


def walk(o, where):
    if isinstance(o, list):
        for x in o: walk(x, where)
        return
    if not isinstance(o, dict): return
    if "id" in o and isinstance(o["id"], str): ids.add(o["id"])
    # 켜는 곳: 대화 set_flag·result_flags, 장치 연결(flag + do/count/sequence), 조사 unlock, 스폰 death_flags, 버티기 set, 자동 판정 tag
    if o.get("type") == "set_flag": put(sets, o["flag"], where)
    elif o.get("type") == "result_flags": put(sets, o["flags"], where)
    elif "flag" in o and any(k in o for k in ("do", "count", "sequence")): put(sets, o["flag"], where)
    elif "flag" in o: put(reads, o["flag"], where)
    if isinstance(o.get("bar"), dict) and "flag" in o["bar"]: put(sets, o["bar"]["flag"], where)  # 빗장은 건너편에서 열면 엔진이 켠다
    for k in ("unlock", "death_flags", "set", "set_flags"): put(sets, o.get(k, []), where)
    if "dc" in o and "tag" in o: put(sets, o["tag"], where)
    elif "tag" in o: put(reads, o["tag"], where)
    for k in ("requires", "when", "if", "flags_any"):
        if not isinstance(o.get(k), dict): put(reads, o.get(k, []), where)
    for v in o.values(): walk(v, where)


for f in sorted(glob.glob("data/**/*.json", recursive=True)):
    t = open(f).read()
    if re.search(r'"!?(?:%s)_' % "|".join(AREAS), t): walk(json.loads(t), f[5:-5])
out = ["# flags_regions.md — 월드 확장 지역 깃발(생성물)", "", "> `python3 tools/maps/region_flags.py`가 데이터에서 만든다. 손으로 고치지 않는다. 뜻은 이름과 퀘스트 글(`data/content/regions/*_quests.json`)을 본다.", "> 본편 깃발은 `flags.md`.", ""]
for a, name in AREAS.items():
    ks = sorted(k for k in set(sets) | set(reads) if k.startswith(a + "_") and (k in sets or k not in ids))
    if not ks: continue
    out += ["## %s (`%s_`)" % (name, a), "", "| 이름 | 켜는 곳 | 읽는 곳 |", "| --- | --- | --- |"]
    out += ["| `%s` | %s | %s |" % (k, "<br>".join(sorted(sets[k])) or "—", "<br>".join(sorted(reads[k])) or "—") for k in ks] + [""]
dead = sorted(k for k in reads if not sets[k] and k not in ids); idle = sorted(k for k in sets if sets[k] and not reads[k])
out += ["## 점검", "", "- 읽기만 하고 켜는 곳이 없는 것: %s" % (", ".join("`%s`" % k for k in dead) or "없음"), "- 켜기만 하고 읽는 곳이 없는 것: %s" % (", ".join("`%s`" % k for k in idle) or "없음")]
open("docs/story/flags_regions.md", "w").write("\n".join(out) + "\n")
print("켜기만:", idle, "\n읽기만:", dead)
