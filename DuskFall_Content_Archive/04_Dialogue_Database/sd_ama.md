# sd_ama — 밥집 주인

| 항목 | 내용 |
|---|---|
| 화자 | 밥집 주인 / Eating House Keeper |
| 인물 | [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 3 · 선택지 2(조건 0, 판정 0) · 끝 2 |
| 실행 확인 | 엔진에서 선택지 2/2 실행, 줄거리 시뮬레이션이 노드 0/3 방문 |
| 원본 | `data/dialogues/sd_ama.json` |
| 기획 메모(원본 note_ko) | 팔아 버린 하루 — 어제의 내가 밥을 먹고 간 집 |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [밥집 주인](../03_NPC_Database/lent_market__sd_ama.md)에게 말 걸기(칸 27,48) | `sd_sold` | `data/maps/lent_market.json:607` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `sd_c_ama` | [after](#node-after) | `data/dialogues/sd_ama.json:13` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/sd_ama.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" sd_c_ama "| n2
  n0["greet<br/>앞치마를 두른 여자가 국자로 당신을 가리…"]
  n1(["tell<br/>「아무 말도 안 했지. 옆자리에서 우르사…<br/>⚑sd_c_ama"])
  class n1 fin
  n2(["after<br/>「분필은 돌려줘. 외상판에 써야 돼.」"])
  class n2 fin
  n0 -->|"1. (금화 한 닢을 준다)"| n1
  n0 -->|"2. 어제 제가 또 뭐랬어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/sd_ama.json:21` · 화자 밥집 주인

> 앞치마를 두른 여자가 국자로 당신을 가리킵니다. 「국밥 세 그릇. 어제 저녁. 은화 아홉 닢인데, 넌 '내일의 나한테 받으라'고 하더라.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (금화 한 닢을 준다) | 금화 1 필요 | → [tell](#node-tell)<br>금화 -1 | 구현 완료 — 엔진 실행 | `28` |
| 2 | 어제 제가 또 뭐랬어요? | — | → [tell](#node-tell) | 구현 완료 — 엔진 실행 | `42` |

### node tell

`data/dialogues/sd_ama.json:51` · 화자 밥집 주인 · **대화 끝**

> 「아무 말도 안 했지. 옆자리에서 우르사랑 덴이 [b]한 병씩[/b] 뺏겼다고 우는데, 넌 벽만 보고 먹더라.」 여자가 국자를 텁니다. 「그러더니 분필을 빌려 달래. 골목 끝 [b]빈 쪽방[/b]이 비었느냐고도 묻고.」

도착 효과: 깃발 켬: [`sd_c_ama`](../10_World_State_and_Flags/flags_stuv.md#sd_c_ama)

### node after

`data/dialogues/sd_ama.json:65` · 화자 밥집 주인 · **대화 끝**

> 「분필은 돌려줘. 외상판에 써야 돼.」

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [tell](#node-tell) | greet「(금화 한 닢을 준다)」 | 깃발 켬: [`sd_c_ama`](../10_World_State_and_Flags/flags_stuv.md#sd_c_ama) |
| [after](#node-after) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`sd_c_ama`](../10_World_State_and_Flags/flags_stuv.md#sd_c_ama) | 대화 [sd_wall/wall](../04_Dialogue_Database/sd_wall.md#node-wall) 선택지 1 — 선택지 조건<br>퀘스트 [팔아 버린 하루](../05_Quest_Database/sq_sold_day.md) — 퀘스트 단계 ama |
