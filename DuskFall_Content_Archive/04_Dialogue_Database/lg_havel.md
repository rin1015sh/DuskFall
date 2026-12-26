# lg_havel — 재망토 하벨

| 항목 | 내용 |
|---|---|
| 화자 | 재망토 하벨 / Havel of the Ashcloaks |
| 인물 | [재망토 하벨](../03_NPC_Database/lg_havel.md) |
| 상태 | **구현 완료** |
| 맵 | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 5(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 5/5 실행, 줄거리 시뮬레이션이 노드 3/4 방문 |
| 원본 | `data/dialogues/lg_havel.json` |
| 기획 메모(원본 note_ko) | 풀어 주면 배수로 싸움에 함께 선다(allies). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [재망토 하벨](../03_NPC_Database/lg_havel.md)에게 말 걸기(칸 20,6) | 꺼짐(`lg_free_havel`) 그리고 꺼짐(`dead_lg_havel`) | `data/maps/lightless_gaol.json:26` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lg_met_havel` | [again](#node-again) | `data/dialogues/lg_havel.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lg_havel.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lg_met_havel "| n3
  n0["greet<br/>기사 한 사람이 벽에 기대앉아 있습니다.…"]
  n1["years<br/>하벨은 뭐라고 말하려다가 그냥 입을 다뭅…"]
  n2["fight<br/>「성문을 닫으라는 명이었소. 밖에 피난민…"]
  n3["again<br/>「족쇄는 저 고리에 걸려 있소. 조용히.…"]
  n0 -->|"1. 십오 년이에요."| n1
  n0 -->|"2. 지금 나갈 거예요. 싸울 수 있어…"| n2
  n1 -->|"1. 그럼 만나러 가요. 싸울 수 있어…"| n2
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lg_havel.json:11` · 화자 재망토 하벨

> 기사 한 사람이 벽에 기대앉아 있습니다. 발목에는 쇠고랑을 찼고, 어깨에 두른 망토에는 재가 묻어 있습니다. 「등불 없이 왔군. 간수는 아니고. 밖은 며칠 지났소? 스무 밤까지 세고 그만뒀소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 십오 년이에요. | — | → [years](#node-years) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `11` |
| 2 | 지금 나갈 거예요. 싸울 수 있어요? | — | → [fight](#node-fight) | 구현 완료 — 엔진 실행 | `11` |

### node years

`data/dialogues/lg_havel.json:12` · 화자 재망토 하벨

> 하벨은 뭐라고 말하려다가 그냥 입을 다뭅니다. 발목의 사슬이 한 번 짤그락거립니다. 「[sad]딸이 여섯 살이었소.[/sad]」 천장에서 물이 몇 방울 떨어지고 나서야 다음 말이 들립니다. 「[sad][slow]…이제 나하고 나이가 엇비슷하겠군.[/slow][/sad]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 그럼 만나러 가요. 싸울 수 있어요? | — | → [fight](#node-fight) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `12` |

### node fight

`data/dialogues/lg_havel.json:13` · 화자 재망토 하벨

> 「[stern]성문을 닫으라는 명이었소. 밖에 피난민 삼백. [b]안 닫았소.[/b] 그래서 여기요.[/stern]」 하벨이 사슬을 끌며 당신 쪽으로 발목을 뻗습니다. 「칼만 주시오. 어느 문이든 다시 서겠소.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 배수로에서 만나요. 족쇄부터 풀게요. | — | 깃발 켬: [`lg_met_havel`](../10_World_State_and_Flags/flags_klmn.md#lg_met_havel) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node again

`data/dialogues/lg_havel.json:14` · 화자 재망토 하벨

> 「족쇄는 저 고리에 걸려 있소. 조용히. 사슬은 소리가 크니까.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (사슬을 옷자락으로 감싸 쥔다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 레오닉 바르탄 | 조건 없음(항상) | 피난민 삼백 명을 두고는 도저히 문을 닫지 못하셨다고 합니다. 같은 명을 받았다면 저는, 글쎄요, 거절하는 편지부터 정중히 쓰고 있었을 겁니다. | `data/dialogues/lg_havel.json:9` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lg_met_havel`](../10_World_State_and_Flags/flags_klmn.md#lg_met_havel) | [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) 물체·장치 `shackle_havel` — 장치 사용 조건 |
