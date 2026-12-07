---
name: wrap-up
description: 작업을 마칠 때 기록을 정리한다(ROADMAP·DEVLOG·결정 기록·tech 문서·파일 크기 기준). 기능 하나를 끝내고 커밋하기 전에 쓴다.
---

# 마무리 기록

이번 작업에서 바뀐 것만 고친다. 바뀌지 않은 문서는 건드리지 않는다.

1. **ROADMAP** (`docs/ROADMAP.md`): 진행 상황 표의 해당 행(상태·날짜·비고 한 줄), '다음 할 일'에서 끝난 것 지우기·새로 생긴 것 더하기, '결정 기다림'.
   끝난 할 일을 길게 남기지 않는다 — 내용은 DEVLOG로.
2. **DEVLOG** (`docs/DEVLOG.md`): 맨 위 오늘 날짜(`## YYYY-MM-DD`) 아래에 `### 제목` 한 덩이 — 무엇 · 왜 · 확인(테스트·캡처·측정 수치) · 남은 것. 10줄 안팎.
   달이 바뀌었으면 지난 달 덩이들을 `docs/archive/devlog_YYYY-MM.md`로 옮긴다.
3. **결정 기록** (새로 정한 것이 있을 때만):
   - 규칙 → `docs/rules/changes/<첫 관련 단계>.md` 맨 아래(형식은 `docs/rules/changes.md`)
   - 아트 → `docs/art/ART_DIRECTION.md` 4절 · 맵 → `docs/maps/MAP_PIPELINE.md` 5절
4. **구현 문서**: 코드 위치·셰이더·캡처 옵션·장치가 바뀐 갈래의 `docs/tech/<갈래>.md`를 고친다(옛 설명이 틀리게 남지 않게 — 덧붙이기보다 고쳐 쓰기).
   새 갈래면 tech 문서를 만들고 CLAUDE.md 갈래 표에 **한 줄만** 더한다. CLAUDE.md에 구현 세부·날짜 기록을 쓰지 않는다.
5. **도구 표**: 새 도구를 만들었으면 ART_DIRECTION 3절 또는 MAP_PIPELINE 2·3절 표에 한 줄.
6. **파일 크기**: `python3 tools/check_file_size.py` — 기준 파일을 줄였으면 `--update`로 기준을 낮춘다.
7. 사용자에게 짧게 보고: 바꾼 것, 관련 룰북 항목, 남은 일.
