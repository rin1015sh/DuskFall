# leonic_mother_letter — 레오닉 바르탄

| 항목 | 내용 |
|---|---|
| 화자 | 레오닉 바르탄 / Leonic Vartan |
| 인물 | [레오닉 바르탄](../03_NPC_Database/leonic.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) |
| 태도 | friendly |
| 규모 | 노드 5 · 선택지 6(조건 0, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 6/6 실행, 줄거리 시뮬레이션이 노드 0/5 방문 |
| 원본 | `data/dialogues/leonic_mother_letter.json` |
| 기획 메모(원본 note_ko) | 레오닉이 어머니의 편지를 읽는다(기획서 7-2 ⑤) — leonic_read_letter |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 자리·물건에 말 걸기(살펴보기): [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) 살펴보기 `vs_mother_letter` | [동행: leonic] 그리고 꺼짐(`leonic_read_letter`) | `data/dialogues/leonic_mother_letter.json:12` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/leonic_mother_letter.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레오닉이 편지를 끝까지 읽더니, 첫 줄로…"]
  n1["first<br/>「예. 그래서 아버지께서는 늘 둘째 줄부…"]
  n2["hat<br/>레오닉이 모자를 벗어 안쪽을 보여 줍니다…"]
  n3["sit<br/>당신이 옆에 앉고도 한동안은 레오닉이 편…"]
  n4(["fold<br/>레오닉이 편지를 접혀 있던 자국 그대로 …<br/>⚑leonic_read_letter"])
  class n4 fin
  n0 -->|"1. 첫 줄에 자기 이름을 적으셨네요."| n1
  n0 -->|"2. 모자, 잠깐 벗을래요?"| n2
  n0 -->|"3. (말없이 옆에 앉는다)"| n3
  n1 -->|"1. …"| n4
  n2 -->|"1. …"| n4
  n3 -->|"1. …"| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/leonic_mother_letter.json:21` · 화자 레오닉 바르탄

> 레오닉이 편지를 끝까지 읽더니, 첫 줄로 돌아가 다시 읽습니다. 「[sad]…열병이었다고 들었습니다. 장례도 치렀습니다. 관이 가볍다고는 생각했습니다만, [tremble]열두 살이라,[/tremble] 관이란 원래 그런 줄로만 알았습니다.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 첫 줄에 자기 이름을 적으셨네요. | — | → [first](#node-first) | 구현 완료 — 엔진 실행 | `28` |
| 2 | 모자, 잠깐 벗을래요? | — | → [hat](#node-hat) | 구현 완료 — 엔진 실행 | `36` |
| 3 | (말없이 옆에 앉는다) | — | → [sit](#node-sit) | 구현 완료 — 엔진 실행 | `43` |

### node first

`data/dialogues/leonic_mother_letter.json:53` · 화자 레오닉 바르탄

> 「[sad]예. 그래서 아버지께서는 늘 둘째 줄부터 세셨군요. 장부가 꼭 하나씩 맞지 않아서, 저는 아버지가 틀리신 줄 알고 몰래 고쳐 놓곤 했습니다.[/sad]」 레오닉이 우스운 이야기를 한 것처럼 웃으려다가, 끝내 웃지 못합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [fold](#node-fold) | 구현 완료 — 엔진 실행 | `60` |

### node hat

`data/dialogues/leonic_mother_letter.json:69` · 화자 레오닉 바르탄

> 레오닉이 모자를 벗어 안쪽을 보여 줍니다. 띠에 실로 꿰맨 글자가 둘 있습니다. 「[sad]…여태 상표인 줄 알았습니다. 이것도 어머니 글씨였군요.[/sad]」 레오닉이 모자를 다시 씁니다. 늘 깊이 눌러쓰더니 이번에는 바로 씁니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [fold](#node-fold) | 구현 완료 — 엔진 실행 | `76` |

### node sit

`data/dialogues/leonic_mother_letter.json:85` · 화자 레오닉 바르탄

> 당신이 옆에 앉고도 한동안은 레오닉이 편지를 만지는 소리만 납니다. 「[sad]…예의상 여쭙습니다만, 얼마나 앉아 계실 생각이십니까.[/sad]」 그렇게 물어 놓고, 레오닉은 당신이 대답하기도 전에 말을 잇습니다. 「[sad][whisper]조금만 더요.[/whisper][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | … | — | → [fold](#node-fold) | 구현 완료 — 엔진 실행 | `92` |

### node fold

`data/dialogues/leonic_mother_letter.json:101` · 화자 레오닉 바르탄 · **대화 끝**

> 레오닉이 편지를 접혀 있던 자국 그대로 조심스럽게 접습니다. 「하나부터 세겠습니다. 어머니 다음이 저니까 둘까지는 셌습니다. 나머지는 가서 세어야지요. 칼레단으로 이천 명이 걸어가고 있습니다.」

도착 효과: 깃발 켬: [`leonic_read_letter`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_letter) / 경험치 +400(맵별 배율 적용)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [fold](#node-fold) | greet「첫 줄에 자기 이름을 적으셨네요.」 → first「…」 | 깃발 켬: [`leonic_read_letter`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_letter)<br>경험치 +400(맵별 배율 적용) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`leonic_read_letter`](../10_World_State_and_Flags/flags_klmn.md#leonic_read_letter) | 이 대화 안에서만 쓰임 |
