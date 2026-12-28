# lm_stall — 조합 가게 점원

| 항목 | 내용 |
|---|---|
| 화자 | 조합 가게 점원 / Guild Stallkeeper |
| 인물 | [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 8(조건 2, 판정 0) · 끝 1 |
| 실행 확인 | 엔진에서 선택지 8/8 실행, 줄거리 시뮬레이션이 노드 1/4 방문 |
| 원본 | `data/dialogues/lm_stall.json` |
| 기획 메모(원본 note_ko) | — |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [조합 가게 점원](../03_NPC_Database/lent_market__stall_guild.md)에게 말 걸기(칸 40,41) | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_sand_burned`) 그리고 꺼짐(`lm_uprising`) | `data/maps/lent_market.json:411` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_share` | [p](#node-p) | `data/dialogues/lm_stall.json:7` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [a](#node-a) | `data/dialogues/lm_stall.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_share "| n1
  n0["a<br/>「모래는 한 사람에 두 줌까지예요. 빵은…"]
  n1["p<br/>「인장 가지신 분은 안쪽 선반도 보여 드…"]
  n2["morning<br/>점원이 상자에 귀를 대 보고는 문부터 닫…"]
  n3(["morning_sold<br/>상자는 안쪽 선반으로 들어갑니다. 천을 …"])
  class n3 fin
  n0 -->|"🔒2. 이 상자, 얼마 쳐줘요?"| n2
  n1 -->|"🔒2. 이 상자, 얼마 쳐줘요?"| n2
  n2 -->|"1. 팔게요."| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node a

`data/dialogues/lm_stall.json:9` · 화자 조합 가게 점원

> 「모래는 한 사람에 두 줌까지예요. 빵은 얼마든지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 물건 좀 볼게요. | — | 상점 열기: 조합 가게 / 대화 끝 | 구현 완료 — 엔진 실행 | `9` |
| 2 | 이 상자, 얼마 쳐줘요? | [소지품: sealed_box] | → [morning](#node-morning) | 구현 완료 — 엔진 실행 | `9` |
| 3 | 됐어요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `9` |

### node p

`data/dialogues/lm_stall.json:10` · 화자 조합 가게 점원

> 「인장 가지신 분은 안쪽 선반도 보여 드려요. 병에 든 하루도 있고요. [whisper]어디 하루인지는 묻지 마시고.[/whisper]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 안쪽 선반, 보여 줘요. | — | 상점 열기: 조합 가게(지분 가진 이) / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |
| 2 | 이 상자, 얼마 쳐줘요? | [소지품: sealed_box] | → [morning](#node-morning) | 구현 완료 — 엔진 실행 | `10` |
| 3 | …됐어요. 안 볼래요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node morning

`data/dialogues/lm_stall.json:11` · 화자 조합 가게 점원

> 점원이 상자에 귀를 대 보고는 문부터 닫습니다. 「[whisper]이거 아침이잖아요.[/whisper] 어디서 났는지는 안 물을게요. 금화 백오십. 두 번은 안 불러요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 팔게요. | — | → [morning_sold](#node-morning_sold)<br>아이템 잃음: [봉한 상자](../07_Item_and_Equipment_Database/item_misc.md#sealed_box) ×1 / 금화 +150 / 깃발 켬: [`bx_sold`](../10_World_State_and_Flags/flags_abc.md#bx_sold) | 구현 완료 — 엔진 실행 | `11` |
| 2 | 안 팔아요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node morning_sold

`data/dialogues/lm_stall.json:12` · 화자 조합 가게 점원 · **대화 끝**

> 상자는 안쪽 선반으로 들어갑니다. 천을 덮기 전에 새소리가 한 번 들립니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [morning_sold](#node-morning_sold) | p「이 상자, 얼마 쳐줘요?」 → morning「팔게요.」 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bx_sold`](../10_World_State_and_Flags/flags_abc.md#bx_sold) | 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 4 — 선택지 조건<br>대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 5 — 선택지 조건<br>퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) — 퀘스트 단계 sold |
