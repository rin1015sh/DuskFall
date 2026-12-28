# iren_convoy — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 9(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/iren_convoy.json` |
| 기획 메모(원본 note_ko) | [C-이렌-1] 악 루트: 헌납 호송 길. 가고 싶지 않다는 노인 하스킨. 놓아주기(iren_let_one_go)/끝까지(iren_convoy_complete). 이렌은 여기서 합류하지 않는다 — 그날 밤 캠프로 찾아온다(recruit_iren_camp). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 구역 진입: [바르탄 영지](../02_World_and_Maps/vartan_march.md) 구역 「황혼 경계」(`border`) · 필요한 인물 `iren` · 우선순위 10 | `act1_refugees_given` 그리고 꺼짐(`iren_convoy_complete`) 그리고 꺼짐(`iren_let_one_go`) | `data/dialogues/iren_convoy.json:7` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_convoy.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>경계를 앞둔 마지막 언덕에서, 줄 가운데…<br/>⚑iren_met"]
  n1["ask<br/>이렌이 눈을 깜빡입니다. 「저요? …저는…"]
  n2["let_go<br/>이렌의 숨이 멎었다가 다시 이어집니다. …<br/>⚑iren_let_one_go"]
  n3["complete<br/>이렌이 노인을 부축해 일으킵니다. 「그래…<br/>⚑iren_convoy_complete"]
  n4(["refuse<br/>「아니에요.」 이렌이 줄 쪽을 봅니다. …<br/>⚑iren_asked"])
  class n4 fin
  n5(["go_on<br/>이렌이 줄 맨 앞으로 돌아갑니다. 걸음을…"])
  class n5 fin
  n0 -->|"1. 풀어 줘요. 손녀 보고 싶다잖아요…"| n2
  n0 -->|"2. 일으켜요. 일흔 명이라고 했으면 …"| n3
  n0 -->|"3. 당신은 어떻게 하고 싶어요?"| n1
  n1 -->|"1. 그 손 놓고 줄을 풀어요. 보내 …"| n2
  n1 -->|"2. 그럼 하던 대로 해요. 데려가요."| n3
  n2 -->|"1. 경계 안까지 같이 가요. 우리도 …"| n4
  n2 -->|"2. (줄이 지나가도록 비켜선다)"| n5
  n3 -->|"1. 경계 안까지 같이 가요. 우리도 …"| n4
  n3 -->|"2. (줄이 지나가도록 비켜선다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_convoy.json:10` · 화자 이렌 콜

> 경계를 앞둔 마지막 언덕에서, 줄 가운데 있던 노인 하나가 주저앉습니다. 하스킨: 「난 안 가오. 아파도 좋소. 손녀가 바르탄에 있소. [tremble]아파도 그 애 얼굴 보다 죽겠소.[/tremble]」 이렌이 무릎을 꿇고 노인의 손을 잡습니다. 그러고는 어떻게 할지 묻는 듯 당신을 올려다봅니다.

도착 효과: 깃발 켬: [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 풀어 줘요. 손녀 보고 싶다잖아요. | — | → [let_go](#node-let_go) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `11` |
| 2 | 일으켜요. 일흔 명이라고 했으면 일흔 명이에요. | — | → [complete](#node-complete) | 구현 완료 — 엔진 실행 | `12` |
| 3 | 당신은 어떻게 하고 싶어요? | — | → [ask](#node-ask) | 구현 완료 — 엔진 실행 | `13` |

### node ask

`data/dialogues/iren_convoy.json:15` · 화자 이렌 콜

> 이렌이 눈을 깜빡입니다. 「[surprise]저요? …저는 모셔 가고 싶어요. 그게 자비니까요. 그런데 이분 손이, 차갑고 자꾸 떨려요. 제 손도 이랬거든요. 그래서… 모르겠어요. 당신이 정해 주세요.[/surprise]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그 손 놓고 줄을 풀어요. 보내 줘요. | — | → [let_go](#node-let_go) | 구현 완료 — 엔진 실행 | `16` |
| 2 | 그럼 하던 대로 해요. 데려가요. | — | → [complete](#node-complete) | 구현 완료 — 엔진 실행 | `17` |

### node let_go

`data/dialogues/iren_convoy.json:19` · 화자 이렌 콜

> 이렌의 숨이 멎었다가 다시 이어집니다. 「…[slow]한 분쯤은요.[/slow] 저녁은 한 분쯤은 기다릴 수 있으니까요.」 이렌이 줄을 풀어 주자 노인은 비틀거리며 언덕을 내려갑니다. 이렌은 그 등이 보이지 않을 때까지 서 있습니다.

도착 효과: 깃발 켬: [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) / 경험치 +100(맵별 배율 적용)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 경계 안까지 같이 가요. 우리도 그쪽이에요. | — | → [refuse](#node-refuse) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `20` |
| 2 | (줄이 지나가도록 비켜선다) | — | → [go_on](#node-go_on) | 구현 완료 — 엔진 실행 | `21` |

### node complete

`data/dialogues/iren_convoy.json:23` · 화자 이렌 콜

> 이렌이 노인을 부축해 일으킵니다. 「[smile]그래요. 그게 자비예요. 아프지 않을 거예요. 정말이에요. 저도 넘기 전엔 울었는데, 넘어가니까 안 아팠어요.[/smile]」 노인은 그 말을 들으면서 웁니다. 이렌은 끝까지 노인의 손을 놓지 않습니다.

도착 효과: 깃발 켬: [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 경계 안까지 같이 가요. 우리도 그쪽이에요. | — | → [refuse](#node-refuse) | 구현 완료 — 엔진 실행 | `24` |
| 2 | (줄이 지나가도록 비켜선다) | — | → [go_on](#node-go_on) | 구현 완료 — 엔진 실행 | `25` |

### node refuse

`data/dialogues/iren_convoy.json:27` · 화자 이렌 콜 · **대화 끝**

> 「아니에요.」 이렌이 줄 쪽을 봅니다. 다들 그의 손을 보고 있습니다. 「이분들은 아직 걷고 계세요. 넘으실 때까지는 제가 옆에 있어야 해요. 말씀은 고마워요. [smile]발 조심하세요. 여기서부터는 돌이 안 굴러요, 멈춰 있어서. 걸리면 그냥 넘어져요.[/smile]」

도착 효과: 깃발 켬: [`iren_asked`](../10_World_State_and_Flags/flags_ghij.md#iren_asked)

### node go_on

`data/dialogues/iren_convoy.json:28` · 화자 이렌 콜 · **대화 끝**

> 이렌이 줄 맨 앞으로 돌아갑니다. 걸음을 떼기 전에 당신 쪽을 한 번 봅니다. 무슨 말을 하려다가, 숨을 쉬는 것을 잊은 사람처럼 잠깐 멈췄다가, 그냥 고개를 숙입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [refuse](#node-refuse) | greet「풀어 줘요. 손녀 보고 싶다잖아요.」 → let_go「경계 안까지 같이 가요. 우리도 그쪽이에요.」 | 깃발 켬: [`iren_asked`](../10_World_State_and_Flags/flags_ghij.md#iren_asked) |
| [go_on](#node-go_on) | greet「풀어 줘요. 손녀 보고 싶다잖아요.」 → let_go「(줄이 지나가도록 비켜선다)」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met) | ⚠ 쓰는 곳 없음 |
| [`iren_let_one_go`](../10_World_State_and_Flags/flags_ghij.md#iren_let_one_go) | 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사<br>대화 [camp_iren_act1/greet](../04_Dialogue_Database/camp_iren_act1.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [iren_hospice/truth](../04_Dialogue_Database/iren_hospice.md#node-truth) 선택지 3 — 선택지 조건<br>대화 [iren_last/greet](../04_Dialogue_Database/iren_last.md#node-greet) 선택지 3 — 선택지 조건<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 let_one<br>에필로그 `iren/iren_6_haskin` — 에필로그 장면 |
| [`iren_convoy_complete`](../10_World_State_and_Flags/flags_ghij.md#iren_convoy_complete) | 대화 [abbess_serei/given_line](../04_Dialogue_Database/abbess_serei.md#node-given_line) — 조건부 대사<br>대화 [recruit_iren_camp/greet](../04_Dialogue_Database/recruit_iren_camp.md#node-greet) — 조건부 대사<br>[숲속 캠프](../02_World_and_Maps/camp.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[밀밭 가 캠프](../02_World_and_Maps/camp_amber.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[재 들판 캠프](../02_World_and_Maps/camp_ash.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바위 밑 캠프](../02_World_and_Maps/camp_cave.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[갈대섬 캠프](../02_World_and_Maps/camp_marsh.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[눈막이 캠프](../02_World_and_Maps/camp_snow.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 complete |
| [`iren_asked`](../10_World_State_and_Flags/flags_ghij.md#iren_asked) | ⚠ 쓰는 곳 없음 |
