# cw_benno — 숯쟁이 벤노

| 항목 | 내용 |
|---|---|
| 화자 | 숯쟁이 벤노 / Benno the Burner |
| 인물 | [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 7 · 선택지 8(조건 0, 판정 0) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 6/7 방문 |
| 원본 | `data/dialogues/cw_benno.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 — 겁 많은 젊은 숯쟁이. 가마 연기 읽는 법을 알려 주고, 토비 이야기를 한다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [숯쟁이 벤노](../03_NPC_Database/charcoal_wood__benno.md)에게 말 걸기(칸 24,32) | 조건 없음(항상) | `data/maps/charcoal_wood.json:53` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_tobi_home` | [after](#node-after) | `data/dialogues/cw_benno.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_benno.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_tobi_home "| n6
  n0["greet<br/>젊은 숯쟁이가 장작을 세고 있습니다. 같…"]
  n1["smoke<br/>벤노의 얼굴이 환해집니다. 「흰색은 물.…<br/>⚑cw_smoke_known"]
  n2["tobi<br/>벤노가 장작을 떨어뜨립니다. 「동쪽 끝 …<br/>⚑cw_tobi_known"]
  n3["brave<br/>「숨겨 준 거 아니에요. 저도 무서워서 …"]
  n4(["bye2<br/>「조용히 부르세요. 크게 부르면 더 들어…"])
  class n4 fin
  n5(["bye<br/>「마흔넷, 마흔… 아. 처음부터.」"])
  class n5 fin
  n6(["after<br/>「토비가 제 이불을 다 가져가요.」 벤노…"])
  class n6 fin
  n0 -->|"1. 연기를 보면 뭘 알 수 있는데요?"| n1
  n0 -->|"2. 뭘 그렇게 무서워해요?"| n2
  n0 -->|"3. (마저 세게 둔다)"| n5
  n1 -->|"1. 연기가 안 나는 가마도 있던데요."| n2
  n1 -->|"2. 고마워요."| n5
  n2 -->|"1. 제가 이야기해 볼게요."| n4
  n2 -->|"2. 혼자서 한 달을 숨겨 준 거예요?"| n3
  n3 -->|"1. 그건 용감한 거예요."| n4
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_benno.json:10` · 화자 숯쟁이 벤노

> 젊은 숯쟁이가 장작을 세고 있습니다. 같은 장작을 세 번째 세는 중입니다. 「마흔둘, 마흔셋… 아, [fear]저한테 말 걸지 마세요.[/fear] 저는 연기만 봐요. 연기 보는 사람이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 연기를 보면 뭘 알 수 있는데요? | — | → [smoke](#node-smoke) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 뭘 그렇게 무서워해요? | — | → [tobi](#node-tobi) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (마저 세게 둔다) | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `10` |

### node smoke

`data/dialogues/cw_benno.json:11` · 화자 숯쟁이 벤노

> 벤노의 얼굴이 환해집니다. 「[b]흰색[/b]은 물. 아직 멀었어요. [b]누런색[/b]은 반. 열면 불나요. [b]푸른색[/b]이면 다 된 거예요. 그때 열면 숯이 쨍그랑 해요. [smile]되게 예쁜 소리예요.[/smile]」

도착 효과: 깃발 켬: [`cw_smoke_known`](../10_World_State_and_Flags/flags_abc.md#cw_smoke_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 연기가 안 나는 가마도 있던데요. | — | → [tobi](#node-tobi) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 고마워요. | — | → [bye](#node-bye) | 구현 완료 — 엔진 실행 | `11` |

### node tobi

`data/dialogues/cw_benno.json:12` · 화자 숯쟁이 벤노

> 벤노가 장작을 떨어뜨립니다. 「[whisper]동쪽 끝 식은 가마에 토비가 있어요.[/whisper] 고블린들이 왔을 때 숨었는데, 그 뒤로 한 번도 안 나왔어요. 제가 밤마다 빵을 넣어 줘요. [tremble]마고 아줌마한테는 말 못 했어요. 토비가 못 나오겠대서.[/tremble]」

도착 효과: 깃발 켬: [`cw_tobi_known`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_known)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 이야기해 볼게요. | — | → [bye2](#node-bye2) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 혼자서 한 달을 숨겨 준 거예요? | — | → [brave](#node-brave) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node brave

`data/dialogues/cw_benno.json:13` · 화자 숯쟁이 벤노

> 「숨겨 준 거 아니에요. 저도 무서워서 말 못 한 거예요.」 벤노가 장작을 다시 줍습니다. 「…빵은, 근데, 제 거였어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그건 용감한 거예요. | — | → [bye2](#node-bye2) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `13` |

### node bye2

`data/dialogues/cw_benno.json:14` · 화자 숯쟁이 벤노 · **대화 끝**

> 「[tremble]조용히 부르세요. 크게 부르면 더 들어가요.[/tremble]」

### node bye

`data/dialogues/cw_benno.json:15` · 화자 숯쟁이 벤노 · **대화 끝**

> 「마흔넷, 마흔… 아. [tired]처음부터.[/tired]」

### node after

`data/dialogues/cw_benno.json:16` · 화자 숯쟁이 벤노 · **대화 끝**

> 「토비가 제 이불을 다 가져가요.」 벤노가 투덜거립니다. [smile]하나도 안 싫은 얼굴입니다.[/smile]

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [bye2](#node-bye2) | greet「뭘 그렇게 무서워해요?」 → tobi「제가 이야기해 볼게요.」 | 변화 없음 |
| [bye](#node-bye) | greet「(마저 세게 둔다)」 | 변화 없음 |
| [after](#node-after) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_smoke_known`](../10_World_State_and_Flags/flags_abc.md#cw_smoke_known) | ⚠ 쓰는 곳 없음 |
| [`cw_tobi_known`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_known) | 대화 [cw_tobi/greet](../04_Dialogue_Database/cw_tobi.md#node-greet) 선택지 1 — 선택지 조건 |
