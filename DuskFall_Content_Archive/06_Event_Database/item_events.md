# 아이템을 지녀야 열리는 일

61개. 원본 JSON: [events.json](events.json)

## 잿개울 골짜기

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_farm_wolves/greet의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (햄을 꺼내 던져 준다) | — | — | `data/dialogues/beast_farm_wolves.json:13` |
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_farm_wolves/speech의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (가진 햄을 내려놓는다) | — | — | `data/dialogues/beast_farm_wolves.json:18` |
| 아이템을 지녀야 열리는 선택 | 꿀 햄을(를) 지니고 beast_grove_spiders/greet의 선택지를 고른다(아이템을 내준다) | [소지품: honeyed_ham] | (가진 햄을 실 위에 올려놓는다) | — | — | `data/dialogues/beast_grove_spiders.json:13` |
| 아이템을 지녀야 열리는 선택 | 말린 소고기 소시지을(를) 지니고 sq_bean/bark의 선택지를 고른다(아이템을 내준다) | [소지품: dried_beef_sausage] | (먹을 것을 하나 던져 준다) | — | — | `data/dialogues/sq_bean.json:10` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/again의 선택지를 고른다(아이템을 내준다) | [소지품: left_boot] | (그 앞에서 장화의 뒤축을 비틀어 본다) | — | — | `data/dialogues/sq_felik.json:17` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/again의 선택지를 고른다(아이템을 내준다) | [소지품: left_boot] | (장화를 돌려준다) 여기, 찾았어요. | — | — | `data/dialogues/sq_felik.json:17` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/again의 선택지를 고른다 | [소지품: left_boot] | 장화는 내가 신기로 했어요. | — | — | `data/dialogues/sq_felik.json:17` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/lie의 선택지를 고른다(아이템을 내준다) | [소지품: left_boot] | 반지는 농가에 묻어 줘요. 장화는 가져가고. | — | — | `data/dialogues/sq_felik.json:19` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/lie의 선택지를 고른다(아이템을 내준다) | [소지품: left_boot] | (장화를 통째로 준다) 못 들은 걸로 하죠. | — | — | `data/dialogues/sq_felik.json:19` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/lie의 선택지를 고른다 | [소지품: left_boot] | 도둑질은 도둑질이에요. 둘 다 내가 갖죠. | — | — | `data/dialogues/sq_felik.json:19` |
| 아이템을 지녀야 열리는 선택 | 왼짝 장화을(를) 지니고 sq_felik/lie의 선택지를 고른다 | 꺼짐([소지품: left_boot]) | 장화를 찾으면 그때 얘기해요. | — | — | `data/dialogues/sq_felik.json:19` |
| 아이템을 지녀야 열리는 선택 | 까치 새끼을(를) 지니고 sq_magpie/peck의 선택지를 고른다(아이템을 내준다) | [소지품: magpie_chick] | (새끼를 빈자리에 내려놓는다) | — | — | `data/dialogues/sq_magpie.json:10` |
| 아이템을 지녀야 열리는 선택 | 까치 새끼을(를) 지니고 sq_midge/again의 선택지를 고른다 | 꺼짐(`bt_nest`) 그리고 꺼짐([소지품: magpie_chick]) | 그 새, 둥지에 데려다줄까? | — | — | `data/dialogues/sq_midge.json:11` |
| 아이템을 지녀야 열리는 선택 | 말린 소고기 소시지을(를) 지니고 sq_midge/again의 선택지를 고른다(아이템을 내준다) | [소지품: dried_beef_sausage] | (먹을 것을 내민다) 바꿀래? | — | — | `data/dialogues/sq_midge.json:11` |

## 언덕길

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 치유 물약을(를) 지니고 sq_rund/ask의 선택지를 고른다(아이템을 내준다) | [소지품: potion_of_healing] | (치유 물약을 건넨다) | — | — | `data/dialogues/sq_rund.json:10` |

## 바르탄 영지

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 치유 물약을(를) 지니고 hada_march/seal의 선택지를 고른다(아이템을 내준다) | — | 당신이 갖고 있어요. 여기도 다치는 사람이 있잖아요. | — | — | `data/dialogues/hada_march.json:14` |
| 아이템을 지녀야 열리는 선택 | 흰 빵을(를) 지니고 sq_well/down의 선택지를 고른다 | ([소지품: white_bread] 또는 [소지품: supply_pack]) | (빵과 마른 담요를 준다) 조금만 더 버텨. | — | — | `data/dialogues/sq_well.json:18` |
| 아이템을 지녀야 열리는 선택 | 보급 꾸러미을(를) 지니고 sq_well/down의 선택지를 고른다 | ([소지품: white_bread] 또는 [소지품: supply_pack]) | (빵과 마른 담요를 준다) 조금만 더 버텨. | — | — | `data/dialogues/sq_well.json:18` |

## 호박 평원

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 예순 해 된 간장독을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [소지품: soy_crock] | (독을 자리에 내려놓는다) | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 간장 한 국자을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | 깨졌어요. 제 잘못이에요. 이만큼 남았어요. | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 예순 해 된 간장독을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | 깨졌어요. 제 잘못이에요. 이만큼 남았어요. | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 간장 한 국자을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [주문 보유: mending] 그리고 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | (깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요. | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 예순 해 된 간장독을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [주문 보유: mending] 그리고 [소지품: soy_dregs] 그리고 꺼짐([소지품: soy_crock]) | (깨진 독을 이어 붙여 내놓는다) 한 번 깨졌었어요. | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 빈 독을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock]) | 여기요. 그 독이에요. (다른 독을 내민다) | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 예순 해 된 간장독을(를) 지니고 sq_denna/wait의 선택지를 고른다 | [소지품: plain_crock] 그리고 꺼짐([소지품: soy_crock]) | 여기요. 그 독이에요. (다른 독을 내민다) | — | — | `data/dialogues/sq_denna.json:17` |
| 아이템을 지녀야 열리는 선택 | 빈 독을(를) 지니고 sq_denna/honest의 선택지를 고른다 | [소지품: plain_crock] | 이 독이면 될까요? | — | — | `data/dialogues/sq_denna.json:20` |
| 아이템을 지녀야 열리는 선택 | 간장 한 국자을(를) 지니고 sq_denna/swap_no의 선택지를 고른다 | [소지품: soy_dregs] | 깨졌어요. 이만큼 남았어요. | — | — | `data/dialogues/sq_denna.json:25` |

## 왕도 칼레단

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 보급 꾸러미을(를) 지니고 calledan_halda/greet의 선택지를 고른다(아이템을 내준다) | [소지품: supply_pack] 그리고 꺼짐(`halda_fed`) | (가진 보급품을 나눈다) | — | — | `data/dialogues/calledan_halda.json:13` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 sq_feren/greet의 선택지를 고른다(아이템을 내준다) | [소지품: sealed_box] | (봉한 상자를 건넨다) 오데트가 보냈어요. | — | — | `data/dialogues/sq_feren.json:10` |
| 아이템을 지녀야 열리는 선택 | 오데트의 가느다란 반지을(를) 지니고 sq_feren/greet의 선택지를 고른다(아이템을 내준다) | [소지품: odette_ring] | (반지를 건넨다) 오데트가 보냈어요. | — | — | `data/dialogues/sq_feren.json:10` |

## 하루장터

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_salome/giveback의 선택지를 고른다(아이템을 내준다) | — | (받는다) | 켜짐 `lm_hall_pass`, 켜짐 `lm_heist_sold`, 켜짐 `lm_trick_gone` | [`lm_hall_pass`](../10_World_State_and_Flags/flags_klmn.md#lm_hall_pass) → 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 1(막힘); 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 2(막힘); 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 8(막힘); 대화 [lm_vello/greet](../04_Dialogue_Database/lm_vello.md#node-greet) 선택지 9(막힘) 등 7곳<br>[`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md)(막힘) 등 6곳<br>[`lm_trick_gone`](../10_World_State_and_Flags/flags_klmn.md#lm_trick_gone) → [하루장터](../02_World_and_Maps/lent_market.md)의 [거간꾼 트릭](../03_NPC_Database/trick.md)(`trick`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_0`)(막힘); [하루장터](../02_World_and_Maps/lent_market.md)의 [트릭의 칼잡이](../03_NPC_Database/lent_market__trick_knife_0.md)(`trick_knife_1`)(막힘); 퀘스트 [시간 금고](../05_Quest_Database/sq_vault.md) | `data/dialogues/lm_salome.json:55` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 lm_stall/a의 선택지를 고른다 | [소지품: sealed_box] | 이 상자, 얼마 쳐줘요? | — | — | `data/dialogues/lm_stall.json:9` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 lm_stall/p의 선택지를 고른다 | [소지품: sealed_box] | 이 상자, 얼마 쳐줘요? | — | — | `data/dialogues/lm_stall.json:10` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 lm_stall/morning의 선택지를 고른다(아이템을 내준다) | — | 팔게요. | 켜짐 `bx_sold` | [`bx_sold`](../10_World_State_and_Flags/flags_abc.md#bx_sold) → 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 4; 대화 [sq_odette/greet](../04_Dialogue_Database/sq_odette.md#node-greet) 선택지 5; 퀘스트 [열어 보지 마시오](../05_Quest_Database/sq_do_not_open.md) | `data/dialogues/lm_stall.json:11` |
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_trick/given의 선택지를 고른다(아이템을 내준다) | — | (골목을 떠난다) | 켜짐 `lm_heist_returned` | [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) 등 10곳 | `data/dialogues/lm_trick.json:18` |
| 아이템을 지녀야 열리는 선택 | 첫 시간을(를) 지니고 lm_trick/gift의 선택지를 고른다(아이템을 내준다) | — | (받는다) | 켜짐 `lm_heist_gift`, 켜짐 `lm_heist_returned` | [`lm_heist_gift`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_gift) → 동료끼리의 말 `banter_trick_vials`<br>[`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) → 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 3(막힘); 대화 [lm_salome/greet](../04_Dialogue_Database/lm_salome.md#node-greet) 선택지 4(막힘); 대화 [lm_salome/partner](../04_Dialogue_Database/lm_salome.md#node-partner) 선택지 2(막힘); 대화 [lm_trick](../04_Dialogue_Database/lm_trick.md) 등 10곳 | `data/dialogues/lm_trick.json:19` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_butter/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_butter.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_dozy/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_dozy.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_granny/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_granny.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_mittens/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_mittens.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_patch/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_patch.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_cat_soot/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 하나 내민다) | — | — | `data/dialogues/sq_cat_soot.json:10` |
| 아이템을 지녀야 열리는 선택 | 이름이 적힌 하루을(를) 지니고 sq_duncan/again의 선택지를 고른다(아이템을 내준다) | [소지품: wage_day] | (모래병을 건넨다) 당신 하루예요. | — | — | `data/dialogues/sq_duncan.json:15` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 sq_duncan/again의 선택지를 고른다(아이템을 내준다) | [소지품: sealed_box] 그리고 `rw_choice` | (봉한 상자를 건넨다) 당신 하루가 이 안에 섞여 있어요. | — | — | `data/dialogues/sq_duncan.json:15` |
| 아이템을 지녀야 열리는 선택 | 봉한 상자을(를) 지니고 sq_odette/greet의 선택지를 고른다 | [소지품: sealed_box] | (봉한 상자를 건넨다) 전령 룬드가 보냈어요. | — | — | `data/dialogues/sq_odette.json:10` |
| 아이템을 지녀야 열리는 선택 | 빈 상자을(를) 지니고 sq_odette/greet의 선택지를 고른다 | [소지품: empty_box] | (빈 상자를 건넨다) …열어 봤어요. | — | — | `data/dialogues/sq_odette.json:10` |
| 아이템을 지녀야 열리는 선택 | 빈 상자을(를) 지니고 sq_odette/greet의 선택지를 고른다 | [소지품: empty_box] | (빈 상자를 건넨다) 받을 때부터 비어 있었어요. | — | — | `data/dialogues/sq_odette.json:10` |
| 아이템을 지녀야 열리는 선택 | 물고기을(를) 지니고 sq_pepper/greet의 선택지를 고른다 | [소지품: fish] | (물고기를 내민다) | — | — | `data/dialogues/sq_pepper.json:10` |
| 아이템을 지녀야 열리는 선택 | 감독의 품삯 장부을(를) 지니고 sq_vasco/dun의 선택지를 고른다 | [소지품: foreman_ledger] | 장부에 적힌 서명이 전부 같은 글씨던데요. | — | — | `data/dialogues/sq_vasco.json:11` |

## 별배 무덤

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | star_rivet*5을(를) 지니고 sq_osk/wait의 선택지를 고른다 | [소지품: star_rivet*5] | 다섯 개 다 찾았어요. | — | — | `data/dialogues/sq_osk.json:15` |
| 아이템을 지녀야 열리는 선택 | 별쇠 못을(를) 지니고 sq_osk/wait의 선택지를 고른다 | [소지품: star_rivet] | 이거, 값이 꽤 나가던데요. | — | — | `data/dialogues/sq_osk.json:15` |
| 아이템을 지녀야 열리는 선택 | star_rivet*5을(를) 지니고 sq_osk/after_kept의 선택지를 고른다 | [소지품: star_rivet*5] | …이거, 가져가세요. | — | — | `data/dialogues/sq_osk.json:25` |
| 아이템을 지녀야 열리는 선택 | 이렌 콜의 쪽지을(를) 지니고 sw_ain_camp/greet의 선택지를 고른다(아이템을 내준다) | `sw_survivors` 그리고 꺼짐(`sw_note_given`) | (이렌의 쪽지를 건넨다) | 켜짐 `sw_note_given` | — | `data/dialogues/sw_ain_camp.json:9` |
| 아이템을 지녀야 열리는 선택 | 별심장 조각을(를) 지니고 sw_madi/greet의 선택지를 고른다(아이템을 내준다) | `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`) | (별심장 조각을 내민다) 이거, 살래요? (금화 400) | 켜짐 `sw_shard_sold` | [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) → 대화 [sw_madi](../04_Dialogue_Database/sw_madi.md)(막힘); 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1(막힘); 사건 장부 `d_sw_shard_sold` | `data/dialogues/sw_madi.json:51` |
| 아이템을 지녀야 열리는 선택 | 별심장 조각을(를) 지니고 sw_madi/waiting의 선택지를 고른다(아이템을 내준다) | `sw_heart_broken` 그리고 꺼짐(`sw_shard_sold`) | (별심장 조각을 내민다) 이거, 살래요? (금화 400) | 켜짐 `sw_shard_sold` | [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) → 대화 [sw_madi](../04_Dialogue_Database/sw_madi.md)(막힘); 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4(막힘); 사건 장부 `d_sw_shard_sold` | `data/dialogues/sw_madi.json:205` |

## 빛 없는 옥

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 로엔의 판결문을(를) 지니고 lg_bask/sell_full의 선택지를 고른다(아이템을 내준다) | — | (돈을 챙긴다) | 켜짐 `lg_dealt`, 켜짐 `lg_sold` | [`lg_dealt`](../10_World_State_and_Flags/flags_klmn.md#lg_dealt) → 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 [간수장 바스크](../03_NPC_Database/lg_bask.md)(`bask_chase`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_0`)(막힘); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md)의 등불 간수(`chase_1`)(막힘) 등 16곳<br>[`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) → 대화 [lg_bask](../04_Dialogue_Database/lg_bask.md); 대화 [lg_roen](../04_Dialogue_Database/lg_roen.md); 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 1(막힘); 대화 [vesperon_last/q2](../04_Dialogue_Database/vesperon_last.md#node-q2) 선택지 2(막힘) 등 8곳 | `data/dialogues/lg_bask.json:41` |

## 숯굽는 숲

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 보급 꾸러미을(를) 지니고 cw_ogre/greet의 선택지를 고른다(아이템을 내준다) | [소지품: supply_pack] | (보급품 한 꾸러미를 통째로 내민다) | — | — | `data/dialogues/cw_ogre.json:10` |
| 아이템을 지녀야 열리는 선택 | 보급 꾸러미을(를) 지니고 cw_ogre/why의 선택지를 고른다(아이템을 내준다) | [소지품: supply_pack] | (보급품 한 꾸러미를 내민다) | — | — | `data/dialogues/cw_ogre.json:12` |

## 얼어붙은 여울

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 숯 한 덩이을(를) 지니고 ff_mup/coal_no의 선택지를 고른다(아이템을 내준다) | [소지품: lump_of_coal] 그리고 꺼짐(`ff_gave_coal`) | (가진 숯을 불에 넣어 준다) | — | — | `data/dialogues/ff_mup.json:14` |

## 거인의 돌계단

| 종류 | 트리거 | 조건 | 내용 | 결과 | 뒤따르는 것 | 원본 |
|---|---|---|---|---|---|---|
| 아이템을 지녀야 열리는 선택 | 양배추을(를) 지니고 gs_chimera/goat의 선택지를 고른다(아이템을 내준다) | [소지품: cabbage] | (양배추를 내민다) | — | — | `data/dialogues/gs_chimera.json:16` |
| 아이템을 지녀야 열리는 선택 | 빨간 사과을(를) 지니고 gs_chimera/goat의 선택지를 고른다(아이템을 내준다) | [소지품: red_apple] | (사과를 내민다) | — | — | `data/dialogues/gs_chimera.json:16` |
