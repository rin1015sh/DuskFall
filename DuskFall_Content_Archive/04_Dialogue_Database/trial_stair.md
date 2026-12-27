# trial_stair — 우는 석상

| 항목 | 내용 |
|---|---|
| 화자 | 우는 석상 / The Weeping Statue |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 2(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/trial_stair.json` |
| 기획 메모(원본 note_ko) | 납골당 — 해 없는 시험으로 내려가는 계단 앞. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [올루네 사원](../02_World_and_Maps/olune_sanctum.md) 구역 「trial_stair」(`trial_stair`) · 우선순위 10 | 꺼짐(`tl_told`) | `data/dialogues/trial_stair.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/trial_stair.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>석상의 눈물은 진짜 물입니다. 뒤로 돌아…"]
  n1(["read<br/>글자가 닳은 것은 발이 아니라 손 때문입…<br/>⚑tl_told"])
  class n1 fin
  n2(["leave<br/>물방울이 떨어지는 소리가 계단 아래로 길…"])
  class n2 fin
  n0 -->|"🔒1. (글자를 손으로 짚어 본다)"| n1
  n0 -->|"2. (나중에 온다)"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/trial_stair.json:10` · 화자 우는 석상

> 석상의 눈물은 진짜 물입니다. 뒤로 돌아가 보니 벽이 갈라져 있고, 좁은 계단이 아래로 이어집니다. 첫 단에 이렇게 적혀 있습니다. 「해를 두고 오라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (글자를 손으로 짚어 본다) | 꺼짐(`tl_told`) | → [read](#node-read) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `10` |
| 2 | (나중에 온다) | — | → [leave](#node-leave) | 구현 완료 — 엔진 실행 | `10` |

### node read

`data/dialogues/trial_stair.json:11` · 화자 우는 석상 · **대화 끝**

> 글자가 닳은 것은 발이 아니라 손 때문입니다. 내려가기 전에 모두가 여기를 한 번씩 만졌습니다. 돌아온 사람도 한 번 더 만졌고요.

도착 효과: 깃발 켬: [`tl_told`](../10_World_State_and_Flags/flags_stuv.md#tl_told)

### node leave

`data/dialogues/trial_stair.json:12` · 화자 우는 석상 · **대화 끝**

> 물방울이 떨어지는 소리가 계단 아래로 길게 이어집니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [read](#node-read) | greet「(글자를 손으로 짚어 본다)」 | 깃발 켬: [`tl_told`](../10_World_State_and_Flags/flags_stuv.md#tl_told) |
| [leave](#node-leave) | greet「(나중에 온다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`tl_told`](../10_World_State_and_Flags/flags_stuv.md#tl_told) | 퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 시작<br>퀘스트 [해 없는 시험](../05_Quest_Database/sq_sunless_trial.md) — 퀘스트 단계 stair |
