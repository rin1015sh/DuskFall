# cw_tobi — 가마 속의 아이 토비

| 항목 | 내용 |
|---|---|
| 화자 | 가마 속의 아이 토비 / Tobi, the Boy in the Kiln |
| 인물 | [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md), [토비](../03_NPC_Database/charcoal_wood__tobi_home.md) |
| 상태 | **구현 완료** |
| 맵 | [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 7(조건 2, 판정 1) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 3/6 방문 |
| 원본 | `data/dialogues/cw_tobi.json` |
| 기획 메모(원본 note_ko) | 숯굽는 숲 — 한 달째 식은 가마에 숨어 있는 아이. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md)에게 말 걸기(칸 39,31) | `cw_kiln_cold` 그리고 꺼짐(`cw_tobi_home`) | `data/maps/charcoal_wood.json:94` |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [토비](../03_NPC_Database/charcoal_wood__tobi_home.md)에게 말 걸기(칸 29,31) | `cw_tobi_home` | `data/maps/charcoal_wood.json:106` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `cw_tobi_home` | [home](#node-home) | `data/dialogues/cw_tobi.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/cw_tobi.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" cw_tobi_home "| n5
  n0["greet<br/>새까만 얼굴에서 눈만 하얗습니다. 아이가…<br/>⚑cw_tobi_met"]
  n1["wait<br/>한참 뒤에 빵 껍질이 조금 내려갑니다. …"]
  n2(["out<br/>아이가 기어 나와 햇빛에 눈을 찡그립니다…<br/>⚑cw_tobi_home"])
  class n2 fin
  n3(["deep<br/>아이가 더 안쪽으로 들어갑니다. 빵 껍질…"])
  class n3 fin
  n4(["stay<br/>등 뒤에서 가마 문이 아주 조용히 닫힙니…"])
  class n4 fin
  n5(["home<br/>「나 이제 연기 볼 줄 알아. 저건 파란…"])
  class n5 fin
  n0 -->|"🔒1. 벤노가 빵 말고 다른 것도 전해 …"| n2
  n0 -->|"2. 성공: (가마 앞에 앉아 그냥 기다린다)  통찰 지혜 DC 11 "| n1
  n0 -.->|"2. 실패: (가마 앞에 앉아 그냥 기다린다)"| n3
  n0 -->|"🔒3. 고블린은 다 갔어."| n2
  n0 -->|"4. 거기 있으면 안 돼. 얼른 나와."| n3
  n0 -->|"5. (그냥 둔다)"| n4
  n1 -->|"1. 안 잡힌 사람이 하나는 있어야 했…"| n2
  n1 -->|"2. 다들 널 찾고 있어. 화난 사람은…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/cw_tobi.json:10` · 화자 가마 속의 아이 토비

> 새까만 얼굴에서 눈만 하얗습니다. 아이가 빵 껍질을 방패처럼 들고 있습니다. 「벤노 형이야? …[fear]아니네.[/fear]」

도착 효과: 깃발 켬: [`cw_tobi_met`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 벤노가 빵 말고 다른 것도 전해 달래. 이제 나와도 된다고. | `cw_tobi_known` | → [out](#node-out) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `10` |
| 2 | (가마 앞에 앉아 그냥 기다린다) | 🎲 통찰(지혜) DC 11 | 성공 → [wait](#node-wait)<br>실패 → [deep](#node-deep) | 구현 완료 — 엔진 실행 | `10` |
| 3 | 고블린은 다 갔어. | (`cw_drove` 또는 `dead_cw_captain`) | → [out](#node-out) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight)* · 엔진 실행 | `10` |
| 4 | 거기 있으면 안 돼. 얼른 나와. | — | → [deep](#node-deep) | 구현 완료 — 엔진 실행 | `10` |
| 5 | (그냥 둔다) | — | → [stay](#node-stay) | 구현 완료 — 엔진 실행 | `10` |

### node wait

`data/dialogues/cw_tobi.json:11` · 화자 가마 속의 아이 토비

> 한참 뒤에 빵 껍질이 조금 내려갑니다. 「안 물어봐? 왜 숨었냐고.」 「…」 「다들 물어봐. [whisper]나만 안 잡혔거든. 그래서 못 나가겠어.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안 잡힌 사람이 하나는 있어야 했어. | — | → [out](#node-out) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 다들 널 찾고 있어. 화난 사람은 없어. | — | → [out](#node-out) | 구현 완료 — 엔진 실행 | `11` |

### node out

`data/dialogues/cw_tobi.json:12` · 화자 가마 속의 아이 토비 · **대화 끝**

> 아이가 기어 나와 햇빛에 눈을 찡그립니다. 노을인데도 그렇습니다. 「[grin]나 한 달 동안 여기서 자랐어. 봐, 머리가 닿아.[/grin]」 그러고는 마고가 있는 쪽으로 뛰어갑니다.

도착 효과: 깃발 켬: [`cw_tobi_home`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_home) / 경험치 +40(맵별 배율 적용) / {"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"} / {"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"}

### node deep

`data/dialogues/cw_tobi.json:13` · 화자 가마 속의 아이 토비 · **대화 끝**

> 아이가 더 안쪽으로 들어갑니다. 빵 껍질만 남았습니다.

### node stay

`data/dialogues/cw_tobi.json:14` · 화자 가마 속의 아이 토비 · **대화 끝**

> 등 뒤에서 가마 문이 [whisper]아주 조용히[/whisper] 닫힙니다.

### node home

`data/dialogues/cw_tobi.json:15` · 화자 가마 속의 아이 토비 · **대화 끝**

> 「나 이제 연기 볼 줄 알아. 저건 [b]파란색.[/b] 저건… [slow]비밀이야.[/slow]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [out](#node-out) | greet「벤노가 빵 말고 다른 것도 전해 달래. 이제 나…」 | 깃발 켬: [`cw_tobi_home`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_home)<br>경험치 +40(맵별 배율 적용)<br>{"type": "favor", "who": "iren", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"iren\", \"add\": 3}"}<br>{"type": "favor", "who": "bruna", "add": 3, "ko": "{\"type\": \"favor\", \"who\": \"bruna\", \"add\": 3}"} |
| [deep](#node-deep) | greet「(가마 앞에 앉아 그냥 기다린다)」(실패) | 변화 없음 |
| [stay](#node-stay) | greet「(그냥 둔다)」 | 변화 없음 |
| [home](#node-home) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`cw_tobi_met`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_met) | 퀘스트 [검은손의 겨울](../05_Quest_Database/sq_charcoal.md) — 퀘스트 시작 |
| [`cw_tobi_home`](../10_World_State_and_Flags/flags_abc.md#cw_tobi_home) | 대화 [cw_benno](../04_Dialogue_Database/cw_benno.md) — 시작 노드 갈림(after)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [가마 속의 아이 토비](../03_NPC_Database/charcoal_wood__tobi.md)(`tobi`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[숯굽는 숲](../02_World_and_Maps/charcoal_wood.md)의 [토비](../03_NPC_Database/charcoal_wood__tobi_home.md)(`tobi_home`) — 인물·적 등장 조건 |
