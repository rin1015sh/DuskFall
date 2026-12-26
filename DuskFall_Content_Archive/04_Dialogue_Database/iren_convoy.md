# iren_convoy — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/iren_convoy.json` |
| 기획 메모(원본 note_ko) | [C-이렌-1] 악 루트: 헌납 호송 길. 가고 싶지 않다는 노인 하스킨. 놓아주기(iren_let_one_go)/끝까지(iren_convoy_complete). 이렌 영입. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「황혼 경계」(`border`) · 필요한 인물 `iren` · 우선순위 10 | `act1_refugees_given` 그리고 꺼짐(`iren_convoy_complete`) | `data/dialogues/iren_convoy.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_convoy.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>경계를 앞둔 마지막 언덕에서, 줄 가운데…"]
  n1["ask<br/>이렌이 눈을 깜빡입니다. 아무래도 그런 …"]
  n2(["let_go<br/>이렌의 숨이 멎었다가 다시 이어집니다. …<br/>⚑iren_let_one_go<br/>⚑iren_recruited<br/>＋동료"])
  class n2 fin
  n3(["complete<br/>이렌이 노인을 부축해 일으킵니다. 「그래…<br/>⚑iren_convoy_complete<br/>⚑iren_recruited<br/>＋동료"])
  class n3 fin
  n0 -->|"1. 풀어 줘요. 손녀 보고 싶다잖아요…"| n2
  n0 -->|"2. 일으켜요. 일흔 명이라고 했으면 …"| n3
  n0 -->|"3. 당신은 어떻게 하고 싶어요?"| n1
  n1 -->|"1. 그 손 놓고 줄을 풀어요. 보내 …"| n2
  n1 -->|"2. 그럼 하던 대로 해요. 데려가요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_convoy.json:23` · 화자 이렌 콜

> 경계를 앞둔 마지막 언덕에서, 줄 가운데 있던 노인 하나가 주저앉습니다. 하스킨: 「난 안 가오. 아파도 좋소. 손녀가 바르탄에 있소. [tremble]아파도 그 애 얼굴 보다 죽겠소.[/tremble]」 이렌이 무릎을 꿇고 노인의 손을 잡습니다. 그러고는 어떻게 할지 묻는 듯 당신을 올려다봅니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 풀어 줘요. 손녀 보고 싶다잖아요. | — | → [let_go](#node-let_go) | 구현 완료 — 엔진 실행 | `30` |
| 2 | 일으켜요. 일흔 명이라고 했으면 일흔 명이에요. | — | → [complete](#node-complete) | 구현 완료 — 엔진 실행 | `37` |
| 3 | 당신은 어떻게 하고 싶어요? | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `44` |

### node ask

`data/dialogues/iren_convoy.json:53` · 화자 이렌 콜

> 이렌이 눈을 깜빡입니다. 아무래도 그런 질문은 받아 본 적이 없는 모양입니다. 「[surprise]저요? …저는 모셔 가고 싶어요. 그게 자비니까요. 그런데 이분 손이, 차갑고 자꾸 떨려요. 제 손도 이랬거든요. 그래서… 모르겠어요. 당신이 정해 주세요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 손 놓고 줄을 풀어요. 보내 줘요. | — | → [let_go](#node-let_go) | 구현 완료 — 엔진 실행 | `53` |
| 2 | 그럼 하던 대로 해요. 데려가요. | — | → [complete](#node-complete) | 구현 완료 — 엔진 실행 | `53` |

### node let_go

`data/dialogues/iren_convoy.json:54` · 화자 이렌 콜 · **대화 끝**

> 이렌의 숨이 멎었다가 다시 이어집니다. 「…[slow]한 분쯤은요.[/slow] 저녁은 한 분쯤은 기다릴 수 있으니까요.」 이렌이 줄을 풀어 주자 노인은 비틀거리며 언덕을 내려갑니다. 이렌은 그 등이 보이지 않을 때까지 서 있습니다. 「경계 안까지 같이 가요. 원장님께 당신들을 소개해 드릴게요. 낙인을 거둬 주실 거예요.」

도착 효과: 깃발 켬: [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) / 깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) / 동료 영입: 이렌 콜 / 경험치 +100(맵별 배율 적용)

### node complete

`data/dialogues/iren_convoy.json:79` · 화자 이렌 콜 · **대화 끝**

> 이렌이 노인을 부축해 일으킵니다. 「[smile]그래요. 그게 자비예요. 아프지 않을 거예요. 정말이에요. 저도 넘기 전엔 울었는데, 넘어가니까 안 아팠어요.[/smile]」 노인은 그 말을 들으면서 웁니다. 이렌은 끝까지 노인의 손을 놓지 않습니다. 「…경계 안까지 같이 가요. 원장님께 소개해 드릴게요.」

도착 효과: 깃발 켬: [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) / 깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) / 동료 영입: 이렌 콜

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [let_go](#node-let_go) | greet「풀어 줘요. 손녀 보고 싶다잖아요.」 | 깃발 켬: [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go)<br>깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited)<br>동료 영입: 이렌 콜<br>경험치 +100(맵별 배율 적용) |
| [complete](#node-complete) | greet「일으켜요. 일흔 명이라고 했으면 일흔 명이에요.」 | 깃발 켬: [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete)<br>깃발 켬: [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited)<br>동료 영입: 이렌 콜 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) | 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사<br>대화 [camp_iren_act1/greet](../04_Dialogue_Database/camp_iren_act1.md#node-greet) 선택지 3 — 선택지 조건<br>대화 [iren_hospice/truth](../04_Dialogue_Database/iren_hospice.md#node-truth) 선택지 3 — 선택지 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 3 — 선택지 조건<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 let_one<br>에필로그 `iren/iren_6_haskin` — 에필로그 장면 |
| [`iren_recruited`](../10_World_State_and_Flags/flags_ghij.md#iren_recruited) | 대화 [abbess_serei/greet](../04_Dialogue_Database/abbess_serei.md#node-greet) 선택지 2 — 선택지 조건<br>대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 맵 변화 `iren_recruited` — 맵 변화: unlock<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `cloister` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `chapel` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `abbess_hall` — 출입 허락 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) 출입 제한 구역 `dormitory` — 출입 허락 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 시작<br>에필로그 `iren` — 에필로그 묶음 iren<br>에필로그 `iren/iren_11` — 에필로그 장면 |
| [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) | 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 complete |
