# sw_madi — 유리 줍는 마디

| 항목 | 내용 |
|---|---|
| 화자 | 유리 줍는 마디 / Madi the Glass-Picker |
| 인물 | [유리 줍는 마디](../03_NPC_Database/madi.md) |
| 상태 | **구현 완료** |
| 맵 | [별배 무덤](../02_World_and_Maps/starwreck.md) |
| 태도 | indifferent |
| 규모 | 노드 6 · 선택지 14(조건 3, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 14/14 실행, 줄거리 시뮬레이션이 노드 4/6 방문 |
| 원본 | `data/dialogues/sw_madi.json` |
| 기획 메모(원본 note_ko) | 유리 줍는 사람 겸 가게. 별심장을 깨서 팔라는 쪽. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [별배 무덤](../02_World_and_Maps/starwreck.md)의 [유리 줍는 마디](../03_NPC_Database/madi.md)에게 말 걸기(칸 29,38) | 꺼짐(`dead_madi`) | `data/maps/starwreck.json:60` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sw_madi_offer` 그리고 꺼짐(`sw_shard_sold`) | [waiting](#node-waiting) | `data/dialogues/sw_madi.json:271` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sw_madi.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sw_madi_offer  그리고 꺼짐( sw_shard_sold )"| n5
  n0["greet<br/>장갑 낀 손이 유리 조각을 햇빛에 비춰 …"]
  n1["down<br/>「별벌레. 빛을 먹어. 물리면 네 이가 …"]
  n2["heart<br/>마디가 유리를 내려놓고 당신을 똑바로 봅…"]
  n3["cost<br/>「이미 떨어진 사람들이야.」 마디가 유리…"]
  n4["sold<br/>마디가 두 손으로 조각을 받자 얼굴이 파…"]
  n5["waiting<br/>마디가 당신 손부터 봅니다. 「가져왔어?…"]
  n0 -->|"2. 저 밑에 뭐가 있어요?"| n1
  n0 -->|"🔒3. 별심장이라는 거, 들어 봤어요?"| n2
  n0 -->|"🔒4. (별심장 조각을 내민다) 이거, …"| n4
  n1 -->|"1. (한 걸음 다가선다) 다른 것도 …"| n0
  n2 -->|"2. 그 조각 하나에 사람 목숨이 들 …"| n3
  n5 -->|"🔒1. (별심장 조각을 내민다) 이거, …"| n4
  n5 -->|"3. 다른 얘기부터 하죠."| n0
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sw_madi.json:12` · 화자 유리 줍는 마디

> 장갑 낀 손이 유리 조각을 햇빛에 비춰 보고 있습니다. 허리에는 자루를 셋이나 찼습니다. 「[wary]밟지 마. 그거 은화 석 닢이야. 살 거야, 팔 거야, 아니면 저 밑에서 죽을 거야?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (물건을 본다) | — | 상점 열기: 마디의 유리 자루 / 대화 끝 | 구현 완료 — 엔진 실행 | `19` |
| 2 | 저 밑에 뭐가 있어요? | — | → [down](#node-down) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `34` |
| 3 | 별심장이라는 거, 들어 봤어요? | (`sw_heart_seen` 또는 `sw_heard_ship`) | → [heart](#node-heart) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `41` |
| 4 | (별심장 조각을 내민다) 이거, 살래요? (금화 400) | `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`) | → [sold](#node-sold)<br>아이템 잃음: [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) ×1 / 금화 +400 / 깃발 켬: [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) | 구현 완료 — 엔진 실행 | `51` |
| 5 | 됐어요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `79` |

### node down

`data/dialogues/sw_madi.json:92` · 화자 유리 줍는 마디

> 「별벌레. 빛을 먹어. 물리면 네 이가 다 빛나. 쇠 인형도 둘 돌아다니는데, 그 망할 것들은 번개를 싫어해. 비 오는 날 하나가 벼락 맞고 반나절 누워 있었거든. 비 오는 날이 있던 시절 얘기야.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (한 걸음 다가선다) 다른 것도 물어볼게요. | — | → [greet](#node-greet)<br>깃발 켬: [`sw_know_lightning`](../10_World_State_and_Flags/flags_stuv.md#sw_know_lightning)<br>대답(도착 글 대신): 마디가 유리 조각에서 눈을 떼지 않고 손짓만 합니다. 「물어봐. 거기 서서. 한 발 더 오면 은화 석 닢 밟는다.」 | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `99` |

### node heart

`data/dialogues/sw_madi.json:118` · 화자 유리 줍는 마디

> 마디가 유리를 내려놓고 당신을 똑바로 봅니다. 「배 밑바닥에 있어. 푸른 거. 그거 한 조각이면 나는 여기를 뜬다. 깨서 가져와. [b]금화 사백.[/b]」 그러면서 자루 끈을 묶었다 풀었다 합니다. 「[wary]깨면 그 비명도 멎을 거야. 둘 다 좋은 일이지. 안 그래?[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 생각해 볼게요. | — | 깃발 켬: [`sw_madi_offer`](../10_World_State_and_Flags/flags_stuv.md#sw_madi_offer) / 대화 끝 | 구현 완료 — 엔진 실행 | `125` |
| 2 | 그 조각 하나에 사람 목숨이 들 텐데요. | — | → [cost](#node-cost)<br>깃발 켬: [`sw_madi_offer`](../10_World_State_and_Flags/flags_stuv.md#sw_madi_offer) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `140` |

### node cost

`data/dialogues/sw_madi.json:158` · 화자 유리 줍는 마디

> 「이미 떨어진 사람들이야.」 마디가 유리를 자루에 넣자 [whisper]짤그랑[/whisper] 하고 작은 소리가 납니다. 「…젠장, 나도 알아. [shake]한 시간마다 들으니까.[/shake] 그러니까 얼른 뜨고 싶다고.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | …알겠어요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `165` |

### node sold

`data/dialogues/sw_madi.json:178` · 화자 유리 줍는 마디

> 마디가 두 손으로 조각을 받자 얼굴이 파랗게 물듭니다. 「[whisper]따뜻하네.[/whisper]」 한동안 들여다보더니 헝겊으로 싸고, 그 위에 한 번 더 쌉니다. 「[sad]…이런 줄 알았으면 이백만 줬을 텐데.[/sad]」 농담을 하려던 것 같은데, 입꼬리가 올라가다 맙니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돌아선다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `185` |

### node waiting

`data/dialogues/sw_madi.json:198` · 화자 유리 줍는 마디

> 마디가 당신 손부터 봅니다. 「[wary]가져왔어? 자루는 싸 놨어. 네 자루째야. 셋이면 될 줄 알았는데 짐이 자꾸 늘어.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (별심장 조각을 내민다) 이거, 살래요? (금화 400) | `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`) | → [sold](#node-sold)<br>아이템 잃음: [별심장 조각](../07_Item_and_Equipment_Database/magic_accessories.md#starheart_shard) ×1 / 금화 +400 / 깃발 켬: [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) | 구현 완료 — 엔진 실행 | `205` |
| 2 | (물건을 본다) | — | 상점 열기: 마디의 유리 자루 / 대화 끝 | 구현 완료 — 엔진 실행 | `233` |
| 3 | 다른 얘기부터 하죠. | — | → [greet](#node-greet) | 구현 완료 — 엔진 실행 | `248` |
| 4 | 아직이에요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `255` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) | 사건 장부 `d_sw_shard_sold` — 사건 장부 |
| [`sw_know_lightning`](../10_World_State_and_Flags/flags_stuv.md#sw_know_lightning) | ⚠ 쓰는 곳 없음 |
| [`sw_madi_offer`](../10_World_State_and_Flags/flags_stuv.md#sw_madi_offer) | 이 대화 안에서만 쓰임 |
