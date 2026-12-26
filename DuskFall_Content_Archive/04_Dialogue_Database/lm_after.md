# lm_after — 하루장터

| 항목 | 내용 |
|---|---|
| 화자 | 하루장터 / The Lent Market |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 3 · 선택지 3(조건 0, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 3/3 실행, 줄거리 시뮬레이션이 노드 1/3 방문 |
| 원본 | `data/dialogues/lm_after.json` |
| 기획 메모(원본 note_ko) | 장터의 앞날(풀려난 장) — 태움 / 말로 끝냄 / 싸워 이김. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [하루장터](../02_World_and_Maps/lent_market.md) · 우선순위 20 | `lm_market_freed` | `data/dialogues/lm_after.json:9` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `lm_sand_burned` | [burned](#node-burned) | `data/dialogues/lm_after.json:8` |
| 2 | `lm_salome_left` | [quiet](#node-quiet) | `data/dialogues/lm_after.json:8` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [fought](#node-fought) | `data/dialogues/lm_after.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  S -->|" lm_sand_burned "| n1
  S -->|" lm_salome_left "| n2
  n0["fought<br/>살로메의 셈 지팡이가 주인을 잃고 돌바닥…"]
  n1["burned<br/>올라와 보니 장터가 어둡습니다. 등이 하…"]
  n2["quiet<br/>조합 깃발이 내려간 자리에는 아무것도 걸…"]
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node fought

`data/dialogues/lm_after.json:12` · 화자 하루장터

> 살로메의 셈 지팡이가 주인을 잃고 돌바닥에 굴러 있습니다. 빚꾼들은 회관에서 큰 저울을 끌어내 엎어 놓고, 남은 모래로 등이 얼마나 갈지 세어 봅니다. 답은 금방 나옵니다. [b]마흔 날[/b]입니다. 누군가: 「마흔 날이면 많은 걸 하지.」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (지팡이를 집어 든다) | — | 깃발 켬: [`lm_after_done`](../10_World_State_and_Flags/flags_klmn.md#lm_after_done) / 아이템 얻음: [조합장의 셈 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#vayne_cane) ×1 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node burned

`data/dialogues/lm_after.json:13` · 화자 하루장터

> 올라와 보니 장터가 어둡습니다. 등이 하나도 켜져 있지 않습니다. 그래도 사람들은 서로의 팔꿈치를 잡고 느릿느릿 움직입니다. 누군가 밧줄을 가져와 집과 집 사이를 잇고 있네요. 느린 사람도 저 줄만 따라가면 길을 잃지 않을 겁니다. 체질장에 있던 굳은 이들은 밀밭으로 옮겨져, 원래 서 있던 자리에 다시 세워졌습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (살로메의 지팡이를 주워 든다) | — | 깃발 켬: [`lm_after_done`](../10_World_State_and_Flags/flags_klmn.md#lm_after_done) / 아이템 얻음: [조합장의 셈 지팡이](../07_Item_and_Equipment_Database/magic_weapons.md#vayne_cane) ×1 / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

### node quiet

`data/dialogues/lm_after.json:14` · 화자 하루장터

> 조합 깃발이 내려간 자리에는 아무것도 걸리지 않았습니다. 빚꾼들은 회관 문을 활짝 열어 두고 등을 세고 있습니다. 남은 모래는 [b]마흔 날[/b] 치이고, 이제 새로 깎는 모래는 없습니다. 체질장의 굳은 이들도 모두 밀밭으로 돌아갔습니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (함께 등을 센다) | — | 깃발 켬: [`lm_after_done`](../10_World_State_and_Flags/flags_klmn.md#lm_after_done) / 경험치 +60(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `14` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 이렌 콜 | 꺼짐(`lm_sand_burned`) | 마흔 날이래요. 그 안에 해가 지면, 저분들은 숨을 안 사도 돼요. …서둘러요, 우리. | `data/dialogues/lm_after.json:10` |
| 오르소 케인 | `lm_sand_burned` | 이야, 등불 장사 망했네! 밧줄 하나면 다들 저렇게 걷는데, 여태 그걸 돈 받고 팔았단 말이지. | `data/dialogues/lm_after.json:10` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`lm_after_done`](../10_World_State_and_Flags/flags_klmn.md#lm_after_done) | ⚠ 쓰는 곳 없음 |
