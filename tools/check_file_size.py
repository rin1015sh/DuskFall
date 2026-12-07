#!/usr/bin/env python3
"""코드 파일 줄 수 검사(2026-12-07 결정 — CLAUDE.md 작업 규칙).

- 800줄 넘으면 경고(나눌 곳을 찾는다), 1,200줄 넘으면 실패.
- 이미 1,200줄을 넘은 파일은 tools/file_size_baseline.json에 적힌 줄 수까지만 허용(커지면 실패).
- `--update`: 기준을 지금 줄 수로 낮춘다(줄어든 파일만 — 기준을 올리지는 않는다), 상한 아래로 내려온 파일은 기준에서 뺀다.

실행: python3 tools/check_file_size.py [--update]
"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
BASELINE = os.path.join(ROOT, "tools", "file_size_baseline.json")
DIRS = ["scripts", "scenes", "tools", "tests"]
EXTS = (".gd", ".py", ".gdshader")
SKIP = ("tools/pixelfx/",)  # 외부 라이브러리 사본
WARN = 800
LIMIT = 1200


def count_lines(path):
    with open(path, "rb") as f:
        return sum(1 for _ in f)


def scan():
    out = {}
    for d in DIRS:
        for base, _, files in os.walk(os.path.join(ROOT, d)):
            for name in files:
                if not name.endswith(EXTS):
                    continue
                rel = os.path.relpath(os.path.join(base, name), ROOT).replace(os.sep, "/")
                if rel.startswith(SKIP):
                    continue
                out[rel] = count_lines(os.path.join(ROOT, rel))
    return out


def main():
    update = "--update" in sys.argv
    base = {}
    if os.path.exists(BASELINE):
        with open(BASELINE, encoding="utf-8") as f:
            base = json.load(f).get("files", {})
    sizes = scan()
    fails, warns = [], []
    for rel, n in sorted(sizes.items(), key=lambda kv: -kv[1]):
        cap = base.get(rel)
        if n > LIMIT:
            if cap is None:
                fails.append(f"{rel}: {n}줄 — 상한 {LIMIT}줄 넘음(새로 넘은 파일, 나눠야 함)")
            elif n > cap:
                fails.append(f"{rel}: {n}줄 — 기준 {cap}줄보다 커짐(새 기능은 새 파일로)")
            else:
                warns.append(f"{rel}: {n}줄 (기준 {cap}, 상한 넘음 — 줄일 대상)")
        elif n > WARN:
            warns.append(f"{rel}: {n}줄 (주의 {WARN}줄 넘음)")
    if update:
        new = {}
        for rel, cap in base.items():
            n = sizes.get(rel)
            if n is not None and n > LIMIT:
                new[rel] = min(cap, n)
        with open(BASELINE, "w", encoding="utf-8") as f:
            json.dump({"note_ko": "상한 1,200줄을 이미 넘은 파일의 허용 줄 수. 줄이면 --update로 낮춘다(올리지 않는다).",
                       "files": dict(sorted(new.items()))}, f, ensure_ascii=False, indent=2)
            f.write("\n")
        print(f"기준 갱신: {len(new)}개 파일")
    for w in warns:
        print("주의  " + w)
    for e in fails:
        print("실패  " + e)
    print(f"파일 {len(sizes)}개 · 주의 {len(warns)} · 실패 {len(fails)}")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
