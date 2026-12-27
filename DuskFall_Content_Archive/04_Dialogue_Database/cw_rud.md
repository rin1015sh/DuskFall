# cw_rud — 마고의 남편 루드

| 항목 | 내용 |
|---|---|
| 화자 | 마고의 남편 루드 / Rud, Mago's Husband |
| 인물 | [마고의 남편 루드](../03_NPC_Database/rud.md) |
| 상태 | **부분 구현** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 8 · 선택지 9(조건 1, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 1/8 방문 |
| 원본 | `data/dialogues/cw_rud.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 숯광 — 갇힌 사람들. 도랑 구멍으로 빼낼 수 있다(간수를 재우거나 조용히). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)에게 말 걸기(칸 111,9) | 꺼짐(`cw_free`) 그리고 꺼짐(`cw_deal`) 그리고 꺼짐(`cw_drove`) 그리고 꺼짐(`dead_rud`) | `data/maps/charcoal_wood.json:68` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)에게 말 걸기(칸 32,31) | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) 그리고 꺼짐(`dead_rud`) | `data/maps/charcoal_wood.json:81` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | (`cw_free` 또는 `cw_deal` 또는 `cw_drove` 또는 `dead_cw_captain`) | [yard](#node-yard) | `data/dialogues/cw_rud.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_rud.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|"( cw_free  또는  cw_deal  또는  cw_drove  또는…"| n7
  n0["greet<br/>수염에 숯가루가 앉은 남자가 아이들 앞을…<br/>⚑cw_rud_met"]
  n1["mago<br/>「마고 괜찮아요? 밥은 먹고 있대요?」 …"]
  n2["hurt<br/>「다치진 않았어요. 이상하죠. 대장이 하…<br/>⚑cw_hands"]
  n3["how<br/>「구멍은 우리도 알아요. 근데 애들이 기…"]
  n4(["wait<br/>「빨리요. 막내가 재채기를 참고 있어요.…"])
  class n4 fin
  n5(["wake<br/>흙덩이 하나가 쿵 떨어집니다. 그림자 속…<br/>⚔ 전투"])
  class n5 fight
  n6(["out<br/>한 명, 또 한 명. 마지막으로 루드가 …<br/>⚑cw_free"])
  class n6 fin
  n7(["yard<br/>루드가 마고 옆에서 장작을 패고 있습니다…"])
  class n7 fin
  n0 -->|"1. 도랑으로 나가는 구멍이 있어요. …"| n3
  n0 -->|"2. 마고가 보냈어요."| n1
  n0 -->|"3. 다친 사람은요?"| n2
  n1 -->|"1. 밥은 맛있다던데요."| n3
  n1 -->|"2. 직접 물어봐요. 나가서."| n3
  n2 -->|"1. 일단 나가요."| n3
  n3 -->|"1. 성공: (흙을 천으로 받치며 한 명씩 내…  은신 민첩 DC 13 "| n6
  n3 -.->|"1. 실패: (흙을 천으로 받치며 한 명씩 내…"| n5
  n3 -->|"🔒2. 간수는 이제 신경 쓰지 않아도 돼…"| n6
  n3 -->|"3. 먼저 저놈부터 어떻게 해 볼게요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_rud.json:10` · 화자 마고의 남편 루드

> 수염에 숯가루가 앉은 남자가 아이들 앞을 막아섭니다. 당신이 고블린이 아닌 것을 보고 천천히 앉습니다. 「[whisper]목소리 낮춰요. 저쪽에 하나 자요.[/whisper] 자는 척일 수도 있고.」

도착 효과: 깃발 켬: [`cw_rud_met`](../10_World_State_and_Flags/flags_abc.md#cw_rud_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 도랑으로 나가는 구멍이 있어요. 지금 가요. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 마고가 보냈어요. | — | → [mago](#node-mago) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 다친 사람은요? | — | → [hurt](#node-hurt) | 구현 완료 — 엔진 실행 | `10` |

### node mago

`data/dialogues/cw_rud.json:11` · 화자 마고의 남편 루드

> 「[tremble]마고 괜찮아요?[/tremble] 밥은 먹고 있대요?」 루드가 웃는 것 같기도 하고 아닌 것 같기도 한 소리를 냅니다. 「저 사람 화나면 밥을 안 먹는데.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 밥은 맛있다던데요. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 직접 물어봐요. 나가서. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `11` |

### node hurt

`data/dialogues/cw_rud.json:12` · 화자 마고의 남편 루드

> 「다치진 않았어요. 이상하죠. 대장이 하루에 한 번 와서 [slow]애들 손을 봐요.[/slow] 텄는지, 얼었는지. 기름도 주고 갔어요.」

도착 효과: 깃발 켬: [`cw_hands`](../10_World_State_and_Flags/flags_abc.md#cw_hands)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 일단 나가요. | — | → [how](#node-how) | 구현 완료 — 엔진 실행 | `12` |

### node how

`data/dialogues/cw_rud.json:13` · 화자 마고의 남편 루드

> 「구멍은 우리도 알아요. 근데 애들이 기어가면 흙이 쏟아져서 소리가 나요. [b]저놈이 깨면 끝이에요.[/b]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (흙을 천으로 받치며 한 명씩 내보낸다) | 🎲 은신(민첩) DC 13 | 성공 → [out](#node-out)<br>실패 → [wake](#node-wake) | 확인 필요 — 엔진 실행 | `13` |
| 2 | 간수는 이제 신경 쓰지 않아도 돼요. | `cw_jailer_gone` | → [out](#node-out) | 구현 완료 — 엔진 실행 | `13` |
| 3 | 먼저 저놈부터 어떻게 해 볼게요. | — | → [wait](#node-wait) | 구현 완료 — 엔진 실행 | `13` |

### node wait

`data/dialogues/cw_rud.json:14` · 화자 마고의 남편 루드 · **대화 끝**

> 「빨리요. 막내가 재채기를 참고 있어요.」

### node wake

`data/dialogues/cw_rud.json:15` · 화자 마고의 남편 루드 · **대화 끝**

> 흙덩이 하나가 [drop]쿵[/drop] 떨어집니다. 그림자 속에서 버그베어가 벌떡 일어납니다. 「[shout]어? 누구야![/shout]」

도착 효과: **전투 시작/적대**: 세력 `cw_band`

### node out

`data/dialogues/cw_rud.json:16` · 화자 마고의 남편 루드 · **대화 끝**

> 한 명, 또 한 명. 마지막으로 루드가 구멍 앞에서 돌아봅니다. 벽에 숯으로 그은 줄이 서른한 개 있습니다. 루드가 손바닥으로 그 줄을 전부 문질러 지우고 나갑니다.

도착 효과: 깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) / 경험치 +75(맵별 배율 적용) / {"type": "favor", "who": "bruna", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 5}"} / {"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"} / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}

### node yard

`data/dialogues/cw_rud.json:17` · 화자 마고의 남편 루드 · **대화 끝**

> 루드가 마고 옆에서 장작을 패고 있습니다. 두 사람은 한마디도 하지 않는데, 도끼질과 삽질이 같은 박자입니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [wait](#node-wait) | greet「도랑으로 나가는 구멍이 있어요. 지금 가요.」 → how「먼저 저놈부터 어떻게 해 볼게요.」 | 변화 없음 |
| [wake](#node-wake) ⚔ | greet「도랑으로 나가는 구멍이 있어요. 지금 가요.」 → how「(흙을 천으로 받치며 한 명씩 내보낸다)」(실패) | **전투 시작/적대**: 세력 `cw_band` |
| [out](#node-out) | greet「도랑으로 나가는 구멍이 있어요. 지금 가요.」 → how「(흙을 천으로 받치며 한 명씩 내보낸다)」(성공) | 깃발 켬: [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free)<br>경험치 +75(맵별 배율 적용)<br>{"type": "favor", "who": "bruna", "add": 5, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 5}"}<br>{"type": "favor", "who": "tis", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"tis\", \"add\": 3}"}<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} |
| [yard](#node-yard) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_rud_met`](../10_World_State_and_Flags/flags_abc.md#cw_rud_met) | 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작 |
| [`cw_hands`](../10_World_State_and_Flags/flags_abc.md#cw_hands) | 대화 [cw_captain/bargain](../04_Dialogue_Database/cw_captain.md#node-bargain) 선택지 2 — 선택지 조건 |
| [`cw_free`](../10_World_State_and_Flags/flags_abc.md#cw_free) | 대화 [cw_captain/greet](../04_Dialogue_Database/cw_captain.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [cw_captain/doubt](../04_Dialogue_Database/cw_captain.md#node-doubt) 선택지 2 — 선택지 조건<br>대화 [cw_mago](../04_Dialogue_Database/cw_mago.md) — 시작 노드 갈림(freed)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [마고의 남편 루드](../03_NPC_Database/rud.md)(`rud_yard`) — 인물·적 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [조는 간수 보름](../03_NPC_Database/charcoal_wood__cw_jailer.md)(`cw_jailer`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_0` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_1` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_2` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `held_3` — 굳은 사람·장면 인물 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_0` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_1` — 굳은 사람·장면 인물 등장 조건<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) 장면 인물 `back_2` — 굳은 사람·장면 인물 등장 조건<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작<br>퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 단계 freed |
