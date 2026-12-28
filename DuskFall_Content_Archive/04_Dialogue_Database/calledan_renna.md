# calledan_renna — 베 짜는 레나

| 항목 | 내용 |
|---|---|
| 화자 | 베 짜는 레나 / Renna the Weaver |
| 인물 | [베 짜는 레나](../03_NPC_Database/renna.md) |
| 상태 | **구현 완료** |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 3(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/calledan_renna.json` |
| 기획 메모(원본 note_ko) | 종골의 비밀을 덮은 뒤 칼레단까지 온 레나(C13). renna_told / renna_lied |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)에게 말 걸기(칸 66,80) | `db_oda_covered` 그리고 꺼짐(`renna_answered`) 그리고 꺼짐(`dead_renna`) | `data/maps/calledan.json:612` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/calledan_renna.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>레나는 베 짜는 북을 손에 쥔 채로 왔습…"]
  n1(["told<br/>북을 쥔 레나의 손에 힘이 꽉 들어갔다가…<br/>⚑renna_answered<br/>⚑renna_told"])
  class n1 fin
  n2(["lied<br/>레나의 눈이 당신의 신발로 내려가 멎습니…<br/>⚑renna_answered<br/>⚑renna_lied"])
  class n2 fin
  n0 -->|"1. 수문을 닫은 건 오다예요. 우리는…"| n1
  n0 -->|"2. 쉰셋째는 바엘 둔이에요. 도둑이 …"| n1
  n0 -->|"3. 나이 들면 다들 숫자를 틀려요. …"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/calledan_renna.json:13` · 화자 베 짜는 레나

> 레나는 베 짜는 북을 손에 쥔 채로 왔습니다. 「[tired]여기까지 걸었어요. 하나만 물으려고요. 당신들이 다녀간 뒤로 오다가 밤마다 쉰셋까지 세요. 쉰둘이었잖아요. [slow]늘 쉰둘이었는데.[/slow][/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 수문을 닫은 건 오다예요. 우리는 알고도 덮었고요. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `20` |
| 2 | 쉰셋째는 바엘 둔이에요. 도둑이 아니었어요. 우리가 말을 안 했어요. | — | → [told](#node-told) | 구현 완료 — 엔진 실행 | `28` |
| 3 | 나이 들면 다들 숫자를 틀려요. 신경 쓰지 마세요. | — | → [lied](#node-lied) | 구현 완료 — 엔진 실행 | `36` |

### node told

`data/dialogues/calledan_renna.json:46` · 화자 베 짜는 레나 · **대화 끝**

> 북을 쥔 레나의 손에 힘이 꽉 들어갔다가 풀립니다. 「[sad]…장화 값은 받았어요, 거기서?[/sad]」 그렇게 물어 놓고 대답은 기다리지 않습니다. 「됐어요. 말해 줬으니까 됐어요. 돌아가서 내가 말할게요. 내 목소리로 하는 게 나아요. 거기 사람들은 내 욕은 들어 봤거든요.」

도착 효과: 깃발 켬: [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered) / 깃발 켬: [`renna_told`](../10_World_State_and_Flags/flags_opqr.md#renna_told) / 동료 관계(본 일의 표식): 정직(`honesty`) / 경험치 +200(맵별 배율 적용)

### node lied

`data/dialogues/calledan_renna.json:74` · 화자 베 짜는 레나 · **대화 끝**

> 레나의 눈이 당신의 신발로 내려가 멎습니다. 「…좋은 장화네요. [slow]둑지기 거랑 똑같이 생겼어요.[/slow]」 그러고는 북을 고쳐 쥐고 돌아섭니다. 「[sad]나이 들면 그렇죠. 그런가 봐요.[/sad]」

도착 효과: 깃발 켬: [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered) / 깃발 켬: [`renna_lied`](../10_World_State_and_Flags/flags_opqr.md#renna_lied) / 동료 관계(본 일의 표식): 기만(`deceit`)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [told](#node-told) | greet「수문을 닫은 건 오다예요. 우리는 알고도 덮었고…」 | 깃발 켬: [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered)<br>깃발 켬: [`renna_told`](../10_World_State_and_Flags/flags_opqr.md#renna_told)<br>동료 관계(본 일의 표식): 정직(`honesty`)<br>경험치 +200(맵별 배율 적용) |
| [lied](#node-lied) | greet「나이 들면 다들 숫자를 틀려요. 신경 쓰지 마세…」 | 깃발 켬: [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered)<br>깃발 켬: [`renna_lied`](../10_World_State_and_Flags/flags_opqr.md#renna_lied)<br>동료 관계(본 일의 표식): 기만(`deceit`) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`renna_answered`](../10_World_State_and_Flags/flags_opqr.md#renna_answered) | [왕도 칼레단](../02_World_and_Maps/calledan.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna_asks`) — 인물·적 등장 조건(꺼져 있어야 함) |
| [`renna_told`](../10_World_State_and_Flags/flags_opqr.md#renna_told) | 에필로그 `byroads/renna_voice` — 에필로그 장면 |
| [`renna_lied`](../10_World_State_and_Flags/flags_opqr.md#renna_lied) | ⚠ 쓰는 곳 없음 |
