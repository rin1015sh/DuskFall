# 아이템을 지녀야 열리는 일

10개. 원본 JSON: [events.json](events.json)

## 잿개울 골짜기

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_farm_wolves/greet의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (햄을 꺼내 던져 준다) | — | — | `data/dialogues/beast_farm_wolves.json:13` |
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_farm_wolves/speech의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (가진 햄을 내려놓는다) | — | — | `data/dialogues/beast_farm_wolves.json:18` |
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_grove_spiders/greet의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (가진 햄을 실 위에 올려놓는다) | — | — | `data/dialogues/beast_grove_spiders.json:13` |

## 왕도 칼레단

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 보급 꾸러미을(를) 지니고 calledan_halda/greet의 선택지를 고른다(아이템을 내준다) | [소지품: supply_pack] 그리고 꺼짐(`halda_fed`) | (가진 보급품을 나눈다) | — | — | `data/dialogues/calledan_halda.json:13` |

## 하루장터

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_salome/giveback의 선택지를 고른다(아이템을 내준다) | — | (받는다) | 켜짐 `lm_hall_pass`, 켜짐 `lm_heist_sold`, 켜짐 `lm_trick_gone` | [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) → 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 1(막힘); 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 2(막힘); [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `hall_upper`; [하루장터](../02_World_and_Maps/lent_market.md) 출입 제한 구역 `vault_front` 등 5곳<br>[`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md)(막힘) 등 6곳<br>[`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) → [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`)(막힘); 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) | `data/dialogues/lm_salome.json:54` |
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_trick/given의 선택지를 고른다(아이템을 내준다) | — | (골목을 떠난다) | 켜짐 `lm_heist_returned` | [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) 등 10곳 | `data/dialogues/lm_trick.json:18` |
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_trick/gift의 선택지를 고른다(아이템을 내준다) | — | (받는다) | 켜짐 `lm_heist_gift`, 켜짐 `lm_heist_returned` | [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) 등 10곳 | `data/dialogues/lm_trick.json:19` |

## 별배 무덤

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 이렌 콜의 쪽지을(를) 지니고 sw_ain_camp/greet의 선택지를 고른다(아이템을 내준다) | `sw_survivors` 그리고 꺼짐(`sw_note_given`) | (이렌의 쪽지를 건넨다) | 켜짐 `sw_note_given` | — | `data/dialogues/sw_ain_camp.json:9` |
| 아이템을 지녀야 열리는 선택 | 별심장 조각을(를) 지니고 sw_madi/greet의 선택지를 고른다(아이템을 내준다) | `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`) | (별심장 조각을 내민다) 이거, 살래요? (금화 400) | 켜짐 `sw_shard_sold` | [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) → 사건 장부 `d_sw_shard_sold` | `data/dialogues/sw_madi.json:9` |

## 빛 없는 옥

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 로엔의 판결문을(를) 지니고 lg_bask/sell_full의 선택지를 고른다(아이템을 내준다) | — | (돈을 챙긴다) | 켜짐 `lg_dealt`, 켜짐 `lg_sold` | [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) → 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`)(막힘) 등 16곳<br>[`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) → 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md); 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md); 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1(막힘); 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2(막힘) 등 8곳 | `data/dialogues/lg_bask.json:41` |
