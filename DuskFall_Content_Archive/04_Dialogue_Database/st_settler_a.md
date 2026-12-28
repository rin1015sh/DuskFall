# st_settler_a — 밭에 사는 회색귀

| 항목 | 내용 |
|---|---|
| 화자 | 밭에 사는 회색귀 / Greyear Settler |
| 인물 | [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md) |
| 상태 | **구현 완료** |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 5(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 2/3 방문 |
| 원본 | `data/dialogues/st_settler_a.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md)의 [밭에 사는 회색귀](../03_NPC_Database/ashbrook_vale__farm_settler_a.md)에게 말 걸기(칸 22,112) | `goblins_resettled` | `data/maps/ashbrook_vale.json:737` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `farm_cellar_known` 그리고 꺼짐(`settler_a_cellar`) | [cellar](#node-cellar) | `data/dialogues/st_settler_a.json:101` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/st_settler_a.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" farm_cellar_known  그리고 꺼짐( settler_a_ce…"| n2
  n0["greet<br/>「이거 순무. 이거 풀. 이거 순무. 이…"]
  n1["q0<br/>고블린이 얼른 도로 심고 흙을 다독입니다…"]
  n2["cellar<br/>「너 지하실 봤지? 냄새 난다, 너한테서…"]
  n0 -->|"1. 순무야."| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/st_settler_a.json:12` · 화자 밭에 사는 회색귀

> 「이거 순무. 이거 풀. 이거 순무. 이거… 농부, 이거 뭐야?」 고블린이 뿌리째 뽑은 것을 당신 코앞에 내밉니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 순무야. | — | → [q0](#node-q0) | 구현 완료 — 줄거리 시뮬레이션(alt, black, king, leave, seat, solo, talk) · 엔진 실행 | `19` |
| 2 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `26` |

### node q0

`data/dialogues/st_settler_a.json:39` · 화자 밭에 사는 회색귀

> 고블린이 얼른 도로 심고 흙을 다독입니다. 「미안. 더 자.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `46` |

### node cellar

`data/dialogues/st_settler_a.json:59` · 화자 밭에 사는 회색귀

> 「너 지하실 봤지? 냄새 난다, 너한테서. 버섯은 우리가 안 심었다. 혼자 왔다. 그래서 이름 지어 줬다. 농부 둘.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 농부 하나는 누군데? | — | 깃발 켬: [`settler_a_cellar`](../10_World_State_and_Flags/flags_stuv.md#settler_a_cellar) / 대화 끝 | 구현 완료 — 엔진 실행 | `66` |
| 2 | (버섯 냄새를 털어 낸다) | — | 깃발 켬: [`settler_a_cellar`](../10_World_State_and_Flags/flags_stuv.md#settler_a_cellar) / 대화 끝 | 구현 완료 — 엔진 실행 | `81` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`settler_a_cellar`](../10_World_State_and_Flags/flags_stuv.md#settler_a_cellar) | 이 대화 안에서만 쓰임 |
