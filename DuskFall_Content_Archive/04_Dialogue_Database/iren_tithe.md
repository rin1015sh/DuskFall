# iren_tithe — 이렌 콜

| 항목 | 내용 |
|---|---|
| 화자 | 이렌 콜 / Sir Iren Kol |
| 인물 | [이렌 콜](../03_NPC_Database/iren.md) |
| 상태 | **구현 완료** |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 태도 | indifferent |
| 규모 | 노드 5 · 선택지 4(조건 1, 판정 1) · 끝 3 |
| 실행 확인 | 엔진에서 선택지 4/4 실행, 줄거리 시뮬레이션이 노드 3/5 방문 |
| 원본 | `data/dialogues/iren_tithe.json` |
| 기획 메모(원본 note_ko) | [1-18] 헌납 집결지의 이렌(선 루트·전투 전). 설득 16으로 저녁의 집 쪽을 물러나게 함(iren_withdrew). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)에게 말 걸기(칸 110,97) | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`iren_recruited`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_odric_blackmailed`) 그리고 꺼짐(`iren_let_one_go`) 그리고 꺼짐(`iren_convoy_complete`) | `data/maps/vartan_march.json:405` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/iren_tithe.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>이렌이 줄 맨 앞에 선 노인의 손을 잡고…<br/>⚑iren_met"]
  n1["why<br/>「저는 해가 지지 않아서 살아 있는 사람…<br/>⚑iren_told_illness"]
  n2(["withdrew<br/>대답하려던 이렌의 숨이 멎습니다. 「…세…<br/>⚑iren_withdrew"])
  class n2 fin
  n3(["peace<br/>「여쭤봤어요. 그런데 무서운 사람은 다 …"])
  class n3 fin
  n4(["leave<br/>이렌은 비키지 않고, 노인의 손을 더 단…"])
  class n4 fin
  n0 -->|"🔒1. 성공: 이 줄에서 몇 분이나 가고 싶어 …  설득 매력 DC 16 "| n2
  n0 -.->|"🔒1. 실패: 이 줄에서 몇 분이나 가고 싶어 …"| n3
  n0 -->|"2. 다정한 사람이 왜 이런 줄 앞에 …"| n1
  n0 -->|"3. 비켜. 그 손도 놓고."| n4
  n1 -->|"1. …그래서 저 사람들도 묶어서 데려…"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/iren_tithe.json:9` · 화자 이렌 콜

> 이렌이 줄 맨 앞에 선 노인의 손을 잡고 있습니다. 목소리가 하도 낮아서, 당신은 한 걸음 다가서야 알아듣습니다. 「[whisper]소란은 피우지 말아 주세요. 이분들 놀라요.[/whisper]」

자동 판정(숨은 굴림) 감지 DC 12 성공 → 태그 [`saw_iren_pause`](../10_World_State_and_Flags/flags_stuv.md#saw_iren_pause), 덧붙는 글:

> 이렌은 말을 꺼내기 전에 숨이 멎습니다. 속으로 둘을 셀 만큼 지나서야 다시 숨을 쉽니다.

도착 효과: 깃발 켬: [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 이 줄에서 몇 분이나 가고 싶어 했어요? 당신은 물어봤죠? | 꺼짐(`act1_refugees_given`)<br>🎲 설득(매력) DC 16 | 성공 → [withdrew](#node-withdrew)<br>실패 → [peace](#node-peace) | 구현 완료 — 엔진 실행 | `10` |
| 2 | 다정한 사람이 왜 이런 줄 앞에 서 있어요? | — | → [why](#node-why) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `11` |
| 3 | 비켜. 그 손도 놓고. | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `12` |

### node why

`data/dialogues/iren_tithe.json:14` · 화자 이렌 콜

> 「저는 해가 지지 않아서 살아 있는 사람이에요. 십 년 전에 이 집 분들이 저를 저녁 안으로 데려갔고, 거기서 병이 멈췄어요. 여러분이 해를 지게 하려는 거라면, 음, [slow]저를 죽이겠다는 말이 되거든요.[/slow]」 그런 말을 해 놓고 이렌은 당신을 안심시키듯 미소를 짓습니다. 「[smile]괜찮아요. 화나지 않았어요.[/smile]」

도착 효과: 깃발 켬: [`iren_told_illness`](../10_World_State_and_Flags/flags_ghij.md#iren_told_illness)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …그래서 저 사람들도 묶어서 데려가요? | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(dead, leave) · 엔진 실행 | `15` |

### node withdrew

`data/dialogues/iren_tithe.json:17` · 화자 이렌 콜 · **대화 끝**

> 대답하려던 이렌의 숨이 멎습니다. 「[surprise]…[slow]세 분이요. 일흔 분 중에, 세 분.[/slow][/surprise]」 그러고는 수사들을 돌아봅니다. 「[stern]물러나 주세요. 오늘 밤은 저녁이 기다릴 수 있어요.[/stern]」 이렌은 당신 곁을 지나다가, 당신에게만 들리게 말합니다. 「[whisper]그 세 분은 진심이었어요. 그건 기억해 주세요.[/whisper]」

도착 효과: 깃발 켬: [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) / 경험치 +150(맵별 배율 적용)

### node peace

`data/dialogues/iren_tithe.json:18` · 화자 이렌 콜 · **대화 끝**

> 「여쭤봤어요. 그런데 무서운 사람은 다 싫다고 해요. 저도 그랬고요. 아이가 쓴 약을 싫어한다고… 아, 영주님 말투가 옮았네요. 미안해요. 그래도 안 비킬게요.」

### node leave

`data/dialogues/iren_tithe.json:19` · 화자 이렌 콜 · **대화 끝**

> 이렌은 비키지 않고, 노인의 손을 더 단단히 고쳐 잡습니다. 「[stern]미안해요. 이 손은 지금 놓으면 안 돼요.[/stern]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [withdrew](#node-withdrew) | greet「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은…」(성공) | 깃발 켬: [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew)<br>경험치 +150(맵별 배율 적용) |
| [peace](#node-peace) | greet「이 줄에서 몇 분이나 가고 싶어 했어요? 당신은…」(실패) | 변화 없음 |
| [leave](#node-leave) | greet「비켜. 그 손도 놓고.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`iren_met`](../10_World_State_and_Flags/flags_ghij.md#iren_met) | ⚠ 쓰는 곳 없음 |
| [`saw_iren_pause`](../10_World_State_and_Flags/flags_stuv.md#saw_iren_pause) | 대화 [house_outpost/greet](../04_Dialogue_Database/house_outpost.md#node-greet) 선택지 5 — 선택지 조건 |
| [`iren_told_illness`](../10_World_State_and_Flags/flags_ghij.md#iren_told_illness) | 퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 시작<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 illness |
| [`iren_withdrew`](../10_World_State_and_Flags/flags_ghij.md#iren_withdrew) | 대화 [iren_hospice](../04_Dialogue_Database/iren_hospice.md) — 구역 진입 대화 조건<br>대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 4 — 선택지 조건<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren_guard`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [이렌 콜](../03_NPC_Database/iren.md)(`iren`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[바르탄 영지](../02_World_and_Maps/vartan_march.md)의 [저녁의 집 수사](../03_NPC_Database/_groups.md#vartan_marchtithe_monk_0)(`tithe_monk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 시작<br>퀘스트 [멈춘 숨](../05_Quest_Database/cq_iren.md) — 퀘스트 단계 withdrew |
