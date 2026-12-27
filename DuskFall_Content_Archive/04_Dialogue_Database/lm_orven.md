# lm_orven — 여인숙 주인 오르벤

| 항목 | 내용 |
|---|---|
| 화자 | 여인숙 주인 오르벤 / Orven, the Innkeeper |
| 인물 | [여인숙 주인 오르벤](../03_NPC_Database/orven.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 7(조건 1, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/lm_orven.json` |
| 기획 메모(원본 note_ko) | 빚꾼 여인숙 — 비어 가는 방(9번 실마리). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [여인숙 주인 오르벤](../03_NPC_Database/orven.md)에게 말 걸기(칸 15,34) | 조건 없음(항상) | `data/maps/lent_market.json:268` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_dariya_lost` | [lost](#node-lost) | `data/dialogues/lm_orven.json:8` |
| 2 | `lm_orven_fed` | [later](#node-later) | `data/dialogues/lm_orven.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/lm_orven.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_dariya_lost "| n3
  S -->|" lm_orven_fed "| n2
  n0["greet<br/>오르벤은 묻지도 않고 당신들 앞에 그릇 …"]
  n1["news<br/>「방이 자꾸 비어요. 다 갚고 나간 거라…"]
  n2["later<br/>오르벤이 그릇을 닦다가 당신을 보고 아는…"]
  n3["lost<br/>오르벤은 안쪽 방 문을 닫아 두었습니다.…"]
  n0 -->|"1. 요즘 어때요?"| n1
  n2 -->|"🔒1. 방은 좀 찼어요?"| n1
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/lm_orven.json:10` · 화자 여인숙 주인 오르벤

> 오르벤은 묻지도 않고 당신들 앞에 그릇 넷을 내려놓습니다. 「방은 외상, 죽도 외상. 여기 묵는 사람은 다 빚꾼이라 현금 달라는 말을 잊어버렸어요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 요즘 어때요? | — | → [news](#node-news) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | (그릇을 받는다) | — | 깃발 켬: [`lm_orven_fed`](../10_World_State_and_Flags/flags_klmn.md#lm_orven_fed) / 아이템 얻음: [보급 꾸러미](../07_Item_and_Equipment_Database/item_food.md#supply_pack) ×1 / 대화 끝 | 구현 완료 — 엔진 실행 | `10` |
| 3 | 저희는 괜찮아요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node news

`data/dialogues/lm_orven.json:11` · 화자 여인숙 주인 오르벤

> 「[wary]방이 자꾸 비어요. 다 갚고 나간 거라고 조합은 그러는데, 짐을 두고 나갔거든요. [b]신발까지요.[/b] 안쪽 방 다리야네도 곧이에요. 누가 좀 봐 주면 좋겠는데.[/wary]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 제가 들여다볼게요. | — | 깃발 켬: [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node later

`data/dialogues/lm_orven.json:12` · 화자 여인숙 주인 오르벤

> 오르벤이 그릇을 닦다가 당신을 보고 아는 체를 합니다. 「죽값은 아직도 외상이에요.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 방은 좀 찼어요? | 꺼짐(`lm_market_freed`) 그리고 꺼짐(`lm_dariya_met`) | → [news](#node-news) | 구현 완료 — 엔진 실행 | `12` |
| 2 | 잘 먹었어요. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node lost

`data/dialogues/lm_orven.json:13` · 화자 여인숙 주인 오르벤

> 오르벤은 안쪽 방 문을 닫아 두었습니다. 이번에는 당신 앞에 그릇을 내려놓지 않습니다. 「[stern]방 없습니다.[/stern]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (나간다) | — | 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_orven_fed`](../10_World_State_and_Flags/flags_klmn.md#lm_orven_fed) | 이 대화 안에서만 쓰임 |
| [`lm_seen_carry`](../10_World_State_and_Flags/flags_klmn.md#lm_seen_carry) | 퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 시작<br>퀘스트 [빌린 하루](../05_Quest_Database/sq_borrowed_day.md) — 퀘스트 단계 carry |
