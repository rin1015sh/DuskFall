# 룰북 변경 기록 — 안내

룰북에 없던 규칙이나 바뀐 규칙을 적는다. 2026-12-07부터 **룰북 단계별 파일**로 나눠 `docs/rules/changes/`에 둔다(한 파일 150KB 표 → 9개 파일, 항목마다 여러 줄).

| 파일 | 단계 |
| --- | --- |
| [changes/1_setup.md](changes/1_setup.md) | 1 설정 |
| [changes/2_checks.md](changes/2_checks.md) | 2 판정 분류 |
| [changes/3_combat.md](changes/3_combat.md) | 3 전투·행동 경제 |
| [changes/4_environment.md](changes/4_environment.md) | 4 환경·상태이상·범위 |
| [changes/5_exploration.md](changes/5_exploration.md) | 5 탐험 |
| [changes/6_character.md](changes/6_character.md) | 6 캐릭터·종족·클래스·재주·주문 변환 |
| [changes/7_rest.md](changes/7_rest.md) | 7 휴식·사망·캠프 |
| [changes/8_implementation.md](changes/8_implementation.md) | 8 구현 사양(훅·스키마·엔진 구조) |
| [changes/9_validation.md](changes/9_validation.md) | 9 검증·악용 방지 |

## 쓰는 법

- 관련 단계가 여럿이면 **첫 단계** 파일에 넣고, 제목에 단계를 모두 적는다. 새 항목은 파일 맨 아래에 붙인다.

```markdown
### 2026-12-07 · 관련 단계 3·4

내용(무엇을 정했나 — 수치·조건을 구체적으로)

- 이유: 왜(룰북 빈틈·BG3 수치·사용자 확인 등)
- 반영·남은 것: (룰북 문서에 옮겼으면 '반영', 남은 일이 있으면 적는다 — 없으면 줄을 뺀다)
```

## 찾는 법

- 코드 주석의 `changes.md 2026-11-22` 같은 표시는 날짜로 찾는다: `grep -rn "2026-11-22" docs/rules/changes/`
- 주제로 찾기: `grep -rln "기습" docs/rules/changes/`
- 룰북 문서(claude.ai)에 옮기는 일은 `docs/rules/README.md`대로.
