"""AI 티 나는 글 찾기(2026-12-27). python3 tools/story/slop_scan.py [무늬 이름] — 무늬마다 횟수, 이름을 주면 그 줄을 모두 보인다.
 글을 고치는 것은 tools/story/revise.py, 말투 검사는 check_voice.py. 여기 무늬는 '틀림'이 아니라 '되풀이되면 티가 나는 것'이다."""
import json, glob, os, re, sys
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "../..")
PAT = {
    "아니라-뒤집기": r"(이|가|은|는|게|건) 아닙니다\. [^.「」]{2,40}(입니다|습니다)\.",
    "뜻풀이": r"(라는|다는|란) (뜻|말|의미)입니다|(모양|셈|듯)입니다\.",
    "것입니다": r"[는은던] 것입니다|[는은던] 겁니다",
    "마치-처럼": r"마치 ",
    "무언가": r"무언가|누군가|어딘가",
    "모를-여운": r"알 수 없습니다|모를 일입니다|아무도 모릅니다|대답은 없습니다|말하지 않습니다",
    "침묵-사이": r"침묵|잠시 말이 없|한참|오래도록|천천히 고개",
    "숨-멈춤": r"숨을 (멈|삼|들이)|숨이 (멎|멈)",
    "세겹-되풀이": r"(\S{2,8}도, ){2}",
    "의문-마무리": r"(걸까요|일까요|을까요|ㄹ까요)\?",
    "처음으로": r"처음으로",
    "느낌-감각": r"느껴집니다|느낌이 듭니다|느낄 수 있습니다",
    "규칙말": r"보너스|판정|난이도|명중률|라운드",
    "slow": r"\[slow\]",
}
def walk(o, at):
    if isinstance(o, dict):
        if isinstance(o.get("ko"), str): yield at, o["ko"], o.get("en", "")
        for k, v in o.items(): yield from walk(v, at + "/" + str(v.get("id", k) if isinstance(v, dict) else k))
    elif isinstance(o, list):
        for i, v in enumerate(o): yield from walk(v, at + "/" + str(v.get("id", i) if isinstance(v, dict) else i))
def texts():
    for f in sorted(sum((glob.glob(os.path.join(ROOT, p)) for p in ("data/dialogues/*.json", "data/maps/*.json", "data/content/*.json", "data/content/regions/*.json", "data/rules/*.json")), [])):
        yield from walk(json.load(open(f)), os.path.relpath(f, ROOT)[5:-5])
if __name__ == "__main__":
    want = sys.argv[1] if len(sys.argv) > 1 else ""
    n, by = {}, {}
    for at, ko, en in texts():
        for k, p in PAT.items():
            m = re.findall(p, ko)
            if m:
                n[k] = n.get(k, 0) + len(m); by.setdefault(k, {}); fam = at.split("/")[0] + ("/" + at.split("/")[1] if at.count("/") else ""); by[k][fam] = by[k].get(fam, 0) + 1
                if want == k: print(at, "|", ko)
    if not want:
        for k in PAT: print("%-12s %4d  " % (k, n.get(k, 0)), sorted(by.get(k, {}).items(), key=lambda x: -x[1])[:5])
