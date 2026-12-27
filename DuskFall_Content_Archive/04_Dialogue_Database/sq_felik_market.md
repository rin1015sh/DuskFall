# sq_felik_market — 펠릭

| 항목 | 내용 |
|---|---|
| 화자 | 펠릭 / Felik |
| 인물 | [펠릭](../03_NPC_Database/lent_market__felik_market.md) |
| 상태 | **구현 완료** |
| 맵 | [하루장터](../02_World_and_Maps/lent_market.md) |
| 태도 | indifferent |
| 규모 | 노드 4 · 선택지 0(조건 0, 판정 0) · 끝 4 |
| 실행 확인 | 엔진에서 선택지 0/0 실행, 줄거리 시뮬레이션이 노드 0/4 방문 |
| 원본 | `data/dialogues/sq_felik_market.json` |
| 기획 메모(원본 note_ko) | 왼짝 장화의 뒷일(하루장터). |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [하루장터](../02_World_and_Maps/lent_market.md)의 [펠릭](../03_NPC_Database/lent_market__felik_market.md)에게 말 걸기(칸 28,23) | `bt_met` | `data/maps/lent_market.json:118` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 1 | `bt_after` | [again](#node-again) | `data/dialogues/sq_felik_market.json:5` |
| 2 | `bt_buried` | [buried](#node-buried) | `data/dialogues/sq_felik_market.json:5` |
| 3 | (`bt_let` 또는 `bt_fooled`) | [let](#node-let) | `data/dialogues/sq_felik_market.json:5` |
| 기본 | 위 조건이 모두 맞지 않을 때 | [bare](#node-bare) | `data/dialogues/sq_felik_market.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n2
  S -->|" bt_after "| n3
  S -->|" bt_buried "| n0
  S -->|"( bt_let  또는  bt_fooled )"| n1
  n0(["buried<br/>「아, 당신들!」 농부는 두 발에 장화를…<br/>＋red_apple<br/>⚑bt_after"])
  class n0 fin
  n1(["let<br/>농부가 당신을 알아보고 걸음을 멈춥니다.…<br/>⚑bt_after"])
  class n1 fin
  n2(["bare<br/>농부는 이제 두 발 다 맨발입니다. 발에…<br/>⚑bt_after"])
  class n2 fin
  n3(["again<br/>농부가 수레 너머로 손을 듭니다. 발은 …"])
  class n3 fin
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node buried

`data/dialogues/sq_felik_market.json:10` · 화자 펠릭 · **대화 끝**

> 「[smile]아, 당신들![/smile]」 농부는 두 발에 장화를 신고 짐수레를 밀고 있습니다. 「그 집 사람들 다 묻었소. 여섯 명. 이름은 문설주에 적혀 있더군. 애들 키 잰 자국 옆에.」 그가 주머니에서 말린 사과를 한 줌 꺼내 줍니다. 「[slow]리스가 좋아했소.[/slow]」

도착 효과: 아이템 얻음: [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) ×3 / 깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after)

### node let

`data/dialogues/sq_felik_market.json:11` · 화자 펠릭 · **대화 끝**

> 농부가 당신을 알아보고 걸음을 멈춥니다. 두 발 다 장화를 신었지만 여전히 절뚝입니다. 「…반지는 팔았소. 열흘치 밀가루가 되더군. [slow]맛은 없었소.[/slow]」

도착 효과: 깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after)

### node bare

`data/dialogues/sq_felik_market.json:12` · 화자 펠릭 · **대화 끝**

> 농부는 이제 두 발 다 맨발입니다. 발에는 천을 감았습니다. 「하나 남은 건 팔았소. 산 사람이 있더라고. [grin]다리가 하나인 양반이.[/grin]」 그러고는 당신의 발을 봅니다. 「…그거 편하오?」

도착 효과: 깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after)

### node again

`data/dialogues/sq_felik_market.json:13` · 화자 펠릭 · **대화 끝**

> 농부가 수레 너머로 손을 듭니다. 발은 좀 어떠냐고 묻자, 걷고 있다고 대답합니다.

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [buried](#node-buried) | 바로 | 아이템 얻음: [빨간 사과](../07_Item_and_Equipment_Database/item_food.md#red_apple) ×3<br>깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after) |
| [let](#node-let) | 바로 | 깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after) |
| [bare](#node-bare) | 바로 | 깃발 켬: [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after) |
| [again](#node-again) | 바로 | 변화 없음 |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`bt_after`](../10_World_State_and_Flags/flags_abc.md#bt_after) | 이 대화 안에서만 쓰임 |
