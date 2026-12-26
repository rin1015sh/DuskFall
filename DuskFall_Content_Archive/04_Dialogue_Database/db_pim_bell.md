# db_pim_bell — 뱃사공 핌

| 항목 | 내용 |
|---|---|
| 화자 | 뱃사공 핌 / Pim the Ferrier |
| 인물 | [뱃사공 핌](../03_NPC_Database/pim.md) |
| 상태 | **구현 완료** |
| 맵 | [종골](../02_World_and_Maps/drowned_bells.md) |
| 태도 | friendly |
| 규모 | 노드 4 · 선택지 7(조건 1, 판정 0) · 끝 0 |
| 실행 확인 | 엔진에서 선택지 7/7 실행, 줄거리 시뮬레이션이 노드 2/4 방문 |
| 원본 | `data/dialogues/db_pim_bell.json` |
| 기획 메모(원본 note_ko) | 종의 앞날 셋 — 마을의 두 상태가 갈린다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)에게 말 걸기(칸 133,16) | `db_hagen_done` 그리고 꺼짐(`db_bell_right`) 그리고 꺼짐(`db_bell_broken`) 그리고 꺼짐(`db_bell_sold`) 그리고 꺼짐(`dead_pim`) | `data/maps/drowned_bells.json:56` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/db_pim_bell.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>핌이 노를 지팡이처럼 짚고 여기까지 내려…"]
  n1["right<br/>밧줄을 걸고 다 같이 당기자 종이 천천히…"]
  n2["broken<br/>세 번째 망치질에 금이 가고, 다섯 번째…"]
  n3["sell<br/>인양꾼들이 도르래를 메고 내려옵니다. 종…"]
  n0 -->|"1. 바로 세워서 한 번 울리자. 쉰둘…"| n1
  n0 -->|"2. 깨자. 다시는 안 울리게."| n2
  n0 -->|"🔒3. (라스코에게 넘긴다. 청동값은 제…"| n3
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/db_pim_bell.json:10` · 화자 뱃사공 핌

> 핌이 노를 지팡이처럼 짚고 여기까지 내려와 있습니다. 종 앞에 쪼그리고 앉아 안쪽을 들여다봅니다. 「안에 이름이 있어요. 거꾸로 부어서 안쪽에 새긴 거예요. '[gold]하루 닫음.[/gold]' 이거, 어떻게 할 거예요?」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | 바로 세워서 한 번 울리자. 쉰둘을 위해서. | — | → [right](#node-right) | 구현 완료 — 줄거리 시뮬레이션(side, side_fight) · 엔진 실행 | `10` |
| 2 | 깨자. 다시는 안 울리게. | — | → [broken](#node-broken) | 구현 완료 — 엔진 실행 | `10` |
| 3 | (라스코에게 넘긴다. 청동값은 제대로 받는다) | (`db_salvage_deal` 또는 `db_salvage_bought` 또는 `db_salvage_cowed`) | → [sell](#node-sell) | 구현 완료 — 엔진 실행 | `10` |
| 4 | 조금만 더 생각해 볼게. | — | 대화 끝 | 구현 완료 — 엔진 실행 | `10` |

### node right

`data/dialogues/db_pim_bell.json:11` · 화자 뱃사공 핌

> 밧줄을 걸고 다 같이 당기자 종이 천천히 일어섭니다. 핌이 노 끝으로 [gold]딱 한 번[/gold] 종을 칩니다. 소리는 둑을 넘어 골짜기 아래까지 퍼져 가는데, 이번에는 누구도 느려지지 않습니다. 위에서 사람들이 문패를 들고 내려오기 시작합니다. 이제는 수를 세지 않고 [slow]이름을 부르면서 옵니다.[/slow]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (이름을 듣는다) | — | 깃발 켬: [`db_bell_right`](../10_World_State_and_Flags/flags_def.md#db_bell_right) / 아이템 얻음: [저녁 종 목걸이](../07_Item_and_Equipment_Database/magic_accessories.md#evening_bell_pendant) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `11` |

### node broken

`data/dialogues/db_pim_bell.json:12` · 화자 뱃사공 핌

> 세 번째 망치질에 금이 가고, 다섯 번째에 종이 갈라집니다. 이상하게도 소리는 전혀 나지 않습니다. 핌은 조각 하나를 주워 주머니에 넣고, 바닥에 떨어진 추를 당신 쪽으로 발로 밉니다. 「이건 가져가요. 하겐 할아버지가 십오 년 동안 떼려던 거잖아요. [slow]드디어 뗐네요.[/slow]」

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (종추를 집어 든다) | — | 깃발 켬: [`db_bell_broken`](../10_World_State_and_Flags/flags_def.md#db_bell_broken) / 아이템 얻음: [종추 망치](../07_Item_and_Equipment_Database/magic_weapons.md#clapper_maul) ×1 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `12` |

### node sell

`data/dialogues/db_pim_bell.json:13` · 화자 뱃사공 핌

> 인양꾼들이 도르래를 메고 내려옵니다. 종을 천으로 싸는데, 글자가 새겨진 안쪽부터 가려서 묶습니다. 끝까지 지켜보던 핌은 노를 어깨에 메고 먼저 올라가 버립니다. 당신에게 인사는 하지 않습니다. 이틀 뒤 말뚝마을은 텅 비고, 그 자리에 인양꾼들의 장이 섭니다.

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (돈을 받는다) | — | 깃발 켬: [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) / 금화 +260 / 아이템 얻음: [종 가루](../07_Item_and_Equipment_Database/item_gear.md#bell_dust) ×3 / 경험치 +75(맵별 배율 적용) / 대화 끝 | 구현 완료 — 엔진 실행 | `13` |

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|

## 대화 뒤 동료의 한마디

| 누가 | 조건 | 말 | 원본 |
|---|---|---|---|
| 이렌 콜 | `db_bell_right` | 끝났다고 말해 주는 소리였네요. 아직 못 들은 분들한테… 그걸 한 번만 말해 주면 됐던 거예요. | `data/dialogues/db_pim_bell.json:8` |
| 오르소 케인 | `db_bell_sold` | 파는 건 그렇다 쳐, 거래는 거래니까. 근데 동업자, 애가 끝까지 보고 있었잖아. 나는 그런 객석 앞에서는 못 팔아. | `data/dialogues/db_pim_bell.json:8` |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`db_bell_right`](../10_World_State_and_Flags/flags_def.md#db_bell_right) | 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)<br>대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 right (완료)<br>에필로그 `byroads/db_bell` — 에필로그 장면<br>종 `bell_6` — 종소식 조건<br>상점 `shop_stilts` — 상점 특별 물건(tidecallers_robe)<br>조우 `gn_top_echoes` — 증원·도움 조건 |
| [`db_bell_broken`](../10_World_State_and_Flags/flags_def.md#db_bell_broken) | 대화 [db_folk](../04_Dialogue_Database/db_folk.md) — 시작 노드 갈림(b)<br>대화 [db_renna](../04_Dialogue_Database/db_renna.md) — 시작 노드 갈림(calm)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_after`) — 인물·적 등장 조건<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 broken (완료)<br>종 `bell_6` — 종소식 조건 |
| [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) | 대화 [db_lasko](../04_Dialogue_Database/db_lasko.md) — 시작 노드 갈림(sold)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [베 짜는 레나](../03_NPC_Database/renna.md)(`renna`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [뱃사공 핌](../03_NPC_Database/pim.md)(`pim_pit`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [그물 깁는 사람](../03_NPC_Database/drowned_bells__folk_0.md)(`folk_0`) — 인물·적 등장 조건(꺼져 있어야 함)<br>[종골](../02_World_and_Maps/drowned_bells.md)의 [늙은 어부](../03_NPC_Database/drowned_bells__folk_1.md)(`folk_1`) — 인물·적 등장 조건(꺼져 있어야 함)<br>퀘스트 [물 밑의 종](../05_Quest_Database/sq_bell_below.md) — 퀘스트 단계 sold (완료)<br>사건 장부 `d_db_bell_sold` — 사건 장부 |
