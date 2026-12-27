# house_cook — 부엌 수사

| 항목 | 내용 |
|---|---|
| 화자 | 부엌 수사 / Kitchen Brother |
| 인물 | [부엌 수사](../03_NPC_Database/house_of_evening__cook.md) |
| 상태 | **구현 완료** |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 태도 | friendly |
| 규모 | 노드 6 · 선택지 7(조건 1, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 6/6 방문 |
| 원본 | `data/dialogues/house_cook.json` |
| 기획 메모(원본 note_ko) | 저녁의 집 부엌 수사(기획서 7-1) — house_bread_count(빵은 마흔, 자리는 삼백) → 세레이에게 내미는 말 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md)의 [부엌 수사](../03_NPC_Database/house_of_evening__cook.md)에게 말 걸기(칸 112,98) | 조건 없음(항상) | `data/maps/house_of_evening.json:600` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `house_kept_freed` | [freed](#node-freed) | `data/dialogues/house_cook.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/house_cook.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" house_kept_freed "| n5
  n0["greet<br/>큰 솥 네 개는 텅 비어 있고 작은 솥 …"]
  n1["fewer<br/>「늘었지. 아래층이 꽉 찼는데.」 그렇게…<br/>⚑house_bread_count"]
  n2["abbess<br/>수사가 턱으로 식은 접시 하나를 가리킵니…<br/>⚑serei_second_plate"]
  n3["bread<br/>수사는 빵을 세 개나 두드려 본 다음에야…<br/>⚑house_bread_got<br/>＋white_bread"]
  n4(["leave<br/>당신의 등 뒤로 반죽 치는 소리가 따라옵…"])
  class n4 fin
  n5(["freed<br/>솥 다섯 개가 한꺼번에 끓고 있습니다. …"])
  class n5 fin
  n0 -->|"1. 손님이 줄었어요?"| n1
  n0 -->|"2. 원장님은 잘 드세요?"| n2
  n0 -->|"🔒3. 하나 얻어도 돼요?"| n3
  n0 -->|"4. (나간다)"| n4
  n1 -->|"1. 원장님도 들으셔야겠네요."| n0
  n2 -->|"1. 누군지는 말 안 하시고요?"| n0
  n3 -->|"1. (바삭)"| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/house_cook.json:21` · 화자 부엌 수사

> 큰 솥 네 개는 텅 비어 있고 작은 솥 하나만 끓고 있습니다. 부엌 수사는 그 옆에서 반죽을 내리칩니다. 「[tired]빵은 마흔 개. 매일 마흔 개. 예전엔 삼백을 구웠는데. 손목은 편하지, 뭐.[/tired]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 손님이 줄었어요? | — | → [fewer](#node-fewer) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `28` |
| 2 | 원장님은 잘 드세요? | — | → [abbess](#node-abbess) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `35` |
| 3 | 하나 얻어도 돼요? | 꺼짐(`house_bread_got`) | → [bread](#node-bread) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `42` |
| 4 | (나간다) | — | → [leave](#node-leave) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `52` |

### node fewer

`data/dialogues/house_cook.json:61` · 화자 부엌 수사

> 「늘었지. 아래층이 꽉 찼는데.」 그렇게 말하던 수사가 반죽하던 손을 멈춥니다. 「[wary]…꽉 찼는데 안 먹어. 나는 부엌 사람이라 그것만 알아. 삼백이 들어갔는데 빵이 안 줄어.[/wary]」 그러고는 아까보다 더 세게 반죽을 내리칩니다. 「[angry]젠장, 배고프단 소리를 한 번만 들었으면 좋겠어.[/angry]」

도착 효과: 깃발 켬: [`house_bread_count`](../10_World_State_and_Flags/flags_ghij.md#house_bread_count)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 원장님도 들으셔야겠네요. | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `74` |

### node abbess

`data/dialogues/house_cook.json:83` · 화자 부엌 수사

> 수사가 턱으로 식은 접시 하나를 가리킵니다. 손댄 흔적이 없습니다. 「두 사람분을 올리라고 하셔. 한 접시는 늘 그대로 내려와. 누구 거냐고 물었더니, 올 사람이 있대. 십구 년째래. 전임 부엌 수사가 그랬어. 버리질 못해서 내가 먹어.」

도착 효과: 깃발 켬: [`serei_second_plate`](../10_World_State_and_Flags/flags_stuv.md#serei_second_plate)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 누군지는 말 안 하시고요? | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `96` |

### node bread

`data/dialogues/house_cook.json:105` · 화자 부엌 수사

> 수사는 빵을 세 개나 두드려 본 다음에야 제일 잘 부푼 놈을 골라 당신에게 쥐여 줍니다. 「[smile]뜨거워. 지금 먹어. 지금. …그렇지. 그 소리. 바삭하는 거.[/smile]」

도착 효과: 깃발 켬: [`house_bread_got`](../10_World_State_and_Flags/flags_ghij.md#house_bread_got) / 아이템 얻음: [흰 빵](../07_Item_and_Equipment_Database/item_food.md#white_bread) ×1

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (바삭) | — | → [greet](#node-greet) | 구현 완료 — 줄거리 시뮬레이션(alt, black, dead, fight, king, leave, seat, solo, talk, x_erase, x_rite, x_walk) · 엔진 실행 | `123` |

### node leave

`data/dialogues/house_cook.json:132` · 화자 부엌 수사 · **대화 끝**

> 당신의 등 뒤로 반죽 치는 소리가 따라옵니다. 세어 보면 마흔 번에서 멎습니다.

### node freed

`data/dialogues/house_cook.json:140` · 화자 부엌 수사 · **대화 끝**

> 솥 다섯 개가 한꺼번에 끓고 있습니다. 밀가루를 뒤집어쓴 수사의 얼굴에는 땀이 흘러 두 줄로 길이 났습니다. 「[grin][shout]삼백 개![/shout] 모자라! 짜다고 욕하는 놈도 있어! 소금 좀 집어 줘, 거기![/grin]」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [leave](#node-leave) | greet「(나간다)」 | 변화 없음 |
| [freed](#node-freed) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`house_bread_count`](../10_World_State_and_Flags/flags_ghij.md#house_bread_count) | 대화 [abbess_serei/shelter](../04_Dialogue_Database/abbess_serei.md#node-shelter) 선택지 5 — 선택지 조건 |
| [`serei_second_plate`](../10_World_State_and_Flags/flags_stuv.md#serei_second_plate) | ⚠ 쓰는 곳 없음 |
| [`house_bread_got`](../10_World_State_and_Flags/flags_ghij.md#house_bread_got) | 이 대화 안에서만 쓰임 |
