# ff_mog — 고블린 아이 모그

| 항목 | 내용 |
|---|---|
| 화자 | 고블린 아이 모그 / Mog, a Goblin Child |
| 인물 | [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md), [모그](../03_NPC_Database/frozen_ford__mog_tent.md) |
| 상태 | **구현 완료** |
| 맵 | [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 7(조건 1, 판정 0) · 끝 5 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 4/9 방문 |
| 원본 | `data/dialogues/ff_mog.json` |
| 기획 메모(원본 note_ko) | 얼어붙은 여울 — 마흔한 번째 아이. 용이 혼자라서 가 있다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)에게 말 걸기(칸 13,9) | 꺼짐(`ff_mog_home`) | `data/maps/frozen_ford.json:114` |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)에게 말 걸기(칸 16,44) | `ff_mog_home` | `data/maps/frozen_ford.json:137` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `ff_mog_home` 그리고 `dead_iskil` | [tent2](#node-tent2) | `data/dialogues/ff_mog.json:5` |
| 2 | `ff_mog_home` 그리고 `ff_iskil_yes` | [tent](#node-tent) | `data/dialogues/ff_mog.json:5` |
| 3 | `ff_mog_home` | [tent0](#node-tent0) | `data/dialogues/ff_mog.json:5` |
| 4 | `dead_iskil` | [dead](#node-dead) | `data/dialogues/ff_mog.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/ff_mog.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" ff_mog_home  그리고  dead_iskil "| n8
  S -->|" ff_mog_home  그리고  ff_iskil_yes "| n6
  S -->|" ff_mog_home "| n7
  S -->|" dead_iskil "| n4
  n0["greet<br/>「조용히 해. 얘 지금 버섯이 걱정돼서 …<br/>⚑ff_mog_met"]
  n1["granny<br/>「장갑이 마흔 켤레잖아. 나만 없으면 딱…"]
  n2["scared<br/>「뭐가? 얘가? 얘 천둥 무서워해.」 뒤…"]
  n3(["no<br/>「얘 혼자 두고? 아저씨들은 얘 우는 거…"])
  class n3 fin
  n4["dead<br/>「…눈이 안 감겨.」 아이가 용의 눈꺼풀…"]
  n5(["home<br/>아이가 고개를 끄덕입니다. 내려가는 동안…<br/>⚑ff_mog_home"])
  class n5 fin
  n6(["tent<br/>「걔 엄마 찾으러 간대. 크면.」 아이가…"])
  class n6 fin
  n7(["tent0<br/>「내일 또 갈 거야. 할매 몰래.」 아이…"])
  class n7 fin
  n8(["tent2<br/>「얘기 안 해. 끝까지 들을 사람이 없어…"])
  class n8 fin
  n0 -->|"🔒1. 뭅 할머니가 너를 찾아."| n1
  n0 -->|"2. 안 무서워?"| n2
  n0 -->|"3. 같이 내려가자."| n3
  n1 -->|"1. 같이 내려가자."| n3
  n2 -->|"1. 같이 내려가자."| n3
  n4 -->|"1. (함께 눈을 감겨 준다)"| n5
  n4 -->|"2. 집에 가자."| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/ff_mog.json:10` · 화자 고블린 아이 모그

> 「[whisper]조용히 해. 얘 지금 버섯이 걱정돼서 그래.[/whisper]」 아이가 용의 앞발을 토닥입니다. 장갑을 끼지 않은 손입니다.

도착 효과: 깃발 켬: [`ff_mog_met`](../10_World_State_and_Flags/flags_def.md#ff_mog_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 뭅 할머니가 너를 찾아. | `ff_mup_asked` | → [granny](#node-granny) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 안 무서워? | — | → [scared](#node-scared) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 같이 내려가자. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `10` |

### node granny

`data/dialogues/ff_mog.json:11` · 화자 고블린 아이 모그

> 「장갑이 마흔 켤레잖아. 나만 없으면 [slow]딱 맞아.[/slow]」 아이가 손가락을 접었다 폅니다. 「할매한테 나 잘 있다고 해. 여기 안 추워. 얘가 바람 막아 줘.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 내려가자. | — | → [no](#node-no) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |

### node scared

`data/dialogues/ff_mog.json:12` · 화자 고블린 아이 모그

> 「뭐가? 얘가? [grin]얘 천둥 무서워해.[/grin]」 뒤에서 용이 헛기침을 합니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 같이 내려가자. | — | → [no](#node-no) | 구현 완료 — 엔진 실행 | `12` |

### node no

`data/dialogues/ff_mog.json:13` · 화자 고블린 아이 모그 · **대화 끝**

> 「얘 혼자 두고? [stern]아저씨들은 얘 우는 거 못 봤지.[/stern] 얘가 가라고 하면 갈게. 진짜로 가라고 하면.」

### node dead

`data/dialogues/ff_mog.json:14` · 화자 고블린 아이 모그

> 「…눈이 안 감겨.」 아이가 용의 눈꺼풀을 쓸어내려 보지만 너무 무겁습니다. 「[sad]아직 안 끝났는데. 얘기.[/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (함께 눈을 감겨 준다) | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `14` |
| 2 | 집에 가자. | — | → [home](#node-home) | 구현 완료 — 엔진 실행 | `14` |

### node home

`data/dialogues/ff_mog.json:15` · 화자 고블린 아이 모그 · **대화 끝**

> 아이가 고개를 끄덕입니다. 내려가는 동안 한마디도 하지 않습니다.

도착 효과: 깃발 켬: [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home)

### node tent

`data/dialogues/ff_mog.json:16` · 화자 고블린 아이 모그 · **대화 끝**

> 「걔 엄마 찾으러 간대. 크면.」 아이가 팔을 한껏 벌려 봅니다. 「[proud]내가 이만해지면 타도 된댔어.[/proud]」

### node tent0

`data/dialogues/ff_mog.json:17` · 화자 고블린 아이 모그 · **대화 끝**

> 「내일 또 갈 거야. 할매 몰래.」 아이가 [whisper]할멈이 듣고 있는 줄 모르고[/whisper] 말합니다.

### node tent2

`data/dialogues/ff_mog.json:18` · 화자 고블린 아이 모그 · **대화 끝**

> 「얘기 안 해. 끝까지 들을 사람이 없어.」 아이는 새 장갑을 끼고 있습니다. 손을 꼭 쥐고 있습니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [no](#node-no) | greet「같이 내려가자.」 | 변화 없음 |
| [home](#node-home) | dead「(함께 눈을 감겨 준다)」 | 깃발 켬: [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) |
| [tent](#node-tent) | 바로 | 변화 없음 |
| [tent0](#node-tent0) | 바로 | 변화 없음 |
| [tent2](#node-tent2) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`ff_mog_met`](../10_World_State_and_Flags/flags_def.md#ff_mog_met) | 퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 시작<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 met |
| [`ff_mog_home`](../10_World_State_and_Flags/flags_def.md#ff_mog_home) | 대화 [ff_iskil](../04_Dialogue_Database/ff_iskil.md) — 시작 노드 갈림(alone)<br>대화 [ff_iskil/why](../04_Dialogue_Database/ff_iskil.md#node-why) 선택지 3 — 선택지 조건(꺼져 있어야 함)<br>대화 [ff_mup](../04_Dialogue_Database/ff_mup.md) — 시작 노드 갈림(found)<br>대화 [ff_mup/spring](../04_Dialogue_Database/ff_mup.md#node-spring) 선택지 1 — 선택지 조건<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [고블린 아이 모그](../03_NPC_Database/frozen_ford__mog_rock.md)(`mog_rock`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[얼어붙은 여울](../02_World_and_Maps/frozen_ford.md)의 [모그](../03_NPC_Database/frozen_ford__mog_tent.md)(`mog_tent`) — 인물·적 등장 조건<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home (완료)<br>퀘스트 [마흔한 번째 아이](../05_Quest_Database/sq_forty_one.md) — 퀘스트 단계 home_quiet (완료) |
