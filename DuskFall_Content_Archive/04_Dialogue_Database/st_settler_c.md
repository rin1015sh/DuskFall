# st_settler_c — 밭에 사는 회색귀

| 항목 | 내용 |
|---|---|
| 화자 | 밭에 사는 회색귀 / Greyear Settler |
| 인물 | [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | friendly |
| 규모 | 노드 2 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 2/2 방문 |
| 원본 | `data/dialogues/st_settler_c.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_c.md)에게 말 걸기(칸 36,110) | `goblins_resettled` | `data/maps/ashbrook_vale.json:739` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_settler_c.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>「나 울타리 고친다. 돈 받는다. 동전 …"]
  n1["q0<br/>「세 개면 더 좋을 거다. 내일 세 개 …"]
  n0 -->|"1. (귀를 기울인다) 좋은 소리네."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_settler_c.json:12` · 화자 밭에 사는 회색귀

> 「나 울타리 고친다. 돈 받는다. 동전 두 개. 돈으로 뭐 하는지는 모르는데, 주머니에서 소리 난다. 들어 봐.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (귀를 기울인다) 좋은 소리네. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_settler_c.json:39` · 화자 밭에 사는 회색귀

> 「세 개면 더 좋을 거다. 내일 세 개 된다.」 고블린이 망치를 듭니다. 거꾸로 들었습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

남는 깃발이 없다.
