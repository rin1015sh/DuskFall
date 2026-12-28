# 규칙과 성장

## 레벨과 경험치

레벨 상한 12. 원본 `data/rules/progression.json`

| 레벨 | 필요 경험치 | 숙련 보너스 |
|---|---|---|
| 1 | 0 | +2 |
| 2 | 300 | +2 |
| 3 | 900 | +2 |
| 4 | 2700 | +2 |
| 5 | 6500 | +3 |
| 6 | 13000 | +3 |
| 7 | 21000 | +3 |
| 8 | 30000 | +3 |
| 9 | 42000 | +4 |
| 10 | 56000 | +4 |
| 11 | 76000 | +4 |
| 12 | 100000 | +4 |

### 적 처치 경험치

BG3 적 처치 경험치: 보상 레벨(적 레벨과 구역 레벨 중 큰 값, 13+는 12) × 보상 종류. 행 = 레벨 1~12, 열 = categories 순서(bg3.wiki Experience)

| 보상 레벨 | zero | civilian | pack | combatant | elite | miniboss | boss |
|---|---|---|---|---|---|---|---|
| 1 | 0 | 1 | 3 | 10 | 15 | 20 | 30 |
| 2 | 0 | 1 | 5 | 15 | 25 | 40 | 75 |
| 3 | 0 | 1 | 10 | 20 | 40 | 50 | 100 |
| 4 | 0 | 1 | 20 | 40 | 75 | 100 | 150 |
| 5 | 0 | 1 | 40 | 75 | 90 | 150 | 250 |
| 6 | 0 | 1 | 50 | 90 | 150 | 230 | 320 |
| 7 | 0 | 1 | 60 | 110 | 180 | 280 | 400 |
| 8 | 0 | 1 | 75 | 140 | 220 | 350 | 500 |
| 9 | 0 | 1 | 110 | 200 | 315 | 500 | 700 |
| 10 | 0 | 1 | 135 | 250 | 400 | 640 | 875 |
| 11 | 0 | 1 | 170 | 320 | 510 | 800 | 1120 |
| 12 | 0 | 1 | 210 | 400 | 640 | 1000 | 1400 |

### 맵별 권장 레벨과 경험치 배율

| 맵 | 레벨 | 바닥 레벨 | 경험치 배율 |
|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 2 | 2 | 1.3 |
| [언덕길](../02_World_and_Maps/ember_road.md) | 3 | 3 | 4.2 |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 4 | 4 | 4.8 |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 5 | 5 | 1.8 |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 6 | 5 | 4.5 |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | 7 | 6 | 3.5 |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 7 | 6 | 2.5 |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 8 | 7 | 2.0 |
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 8 | 7 | 4.0 |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 9 | 8 | 2.0 |
| [해시계탑](../02_World_and_Maps/gnomon.md) | 10 | 9 | 5.0 |
| [종골](../02_World_and_Maps/drowned_bells.md) | 3 | 3 | 1.0 |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 7 | 7 | 0.7 |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 4 | 4 | 0.9 |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 8 | 7 | 0.8 |
| [하루장터](../02_World_and_Maps/lent_market.md) | 6 | 6 | 0.6 |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 9 | 8 | 0.8 |
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 8 | 7 | 0.7 |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1 | 1 | 3.0 |
| [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | 8 | 8 | 1.0 |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 4 | 4 | 0.9 |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 9 | 8 | 0.8 |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 10 | 9 | 0.8 |
| [이름의 서고](../02_World_and_Maps/name_library.md) | 11 | 10 | 0.8 |
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 12 | 12 | 0.6 |
| [고갯길](../02_World_and_Maps/high_pass.md) | 7 | 6 | 0.8 |

## 휴식과 자원

- 짧은 휴식은 긴 휴식 사이에 2번(`scripts/rules/rest.gd:15`).
- 긴 휴식은 캠프 보급품을 쓴다. 보통 난이도 기본값은 40(`scripts/rules/rest.gd:16`), 난이도마다 다르다.
- 캠프에서 되살리기 200금화, 다시 배우기 100금화(`scripts/rules/rest.gd:5`).
- 영감은 파티 공용이고 최대 4점이다. 가득 차면 목표 달성 때 경험치 50을 받는다(`scripts/rules/goals.gd:5`).

## 난이도

| 난이도 | rank | foe_hp | foe_hit | waves | roles | focus | finish | legendary | supplies | shop |
|---|---|---|---|---|---|---|---|---|---|---|
| `story` | 0 | 0.7 | 0 | False | False | 0.0 | False | 0 | 40 | 0.5 |
| `normal` | 1 | 1.0 | 0 | True | True | 1.5 | False | 1 | 40 | 0.0 |
| `hard` | 2 | 1.2 | 2 | True | True | 2.0 | True | 2 | 80 | -0.5 |

## 범죄

| 범죄 | 무게 | 벌금 |
|---|---|---|
| 침입 (`trespass`) | 1 | 10 |
| 절도 (`theft`) | 2 | 10 |
| 소매치기 (`pickpocket`) | 1 | 10 |
| 파손 (`vandalism`) | 1 | 10 |
| 폭행 (`assault`) | 2 | 0 |
| 살인 (`murder`) | 4 | 0 |

## 공동체와 평판

평판은 −3~3이다. 이웃 공동체로 소문이 번진다(`scripts/rules/deeds.gd`, `scripts/rules/bells.gd:4`).

| 공동체 | 세력 | 이웃 | 법 | 설명 |
|---|---|---|---|---|
| 물방앗간 사람들 (`mill`) | `refugees`, `mill`, `mill_folk`, `bound_refugees` | 잿빛 망토, 하루장터 | fine | 피난민과 농부. 서로의 이름을 안다. |
| 저녁의 집 (`house`) | `house`, `house_lay`, `house_square` | 칼레단 사람들 | fine | 재우는 사람들. 벌금은 등잔 기름으로 간다. |
| 순례자들 (`pilgrims`) | `pilgrims` | 저녁의 집 | fine | 집에 자리를 얻으러 온 사람들. |
| 잿빛 망토 (`ember`) | `ashcloak` | 물방앗간 사람들 | fine | 진영의 규율이 법이다. |
| 바르탄 저택 (`manor`) | `vartan_manor` | 칼레단 사람들 | fine | 녹봉이 밀린 경비들. |
| 칼레단 사람들 (`calledan`) | `calledan_folk` | 저녁의 집, 하루장터 | fine | 멈춘 해 아래의 도시. |
| 하루장터 (`guild`) | `lm_guild`, `lm_folk`, `lm_debtors`, `lm_pit` | 칼레단 사람들, 물말뚝 마을 | fine | 모든 것에 값이 있다. 죄에도. |
| 물말뚝 마을 (`stilts`) | `stilts` | 하루장터 | fine | 물에 잠긴 종 위에 사는 사람들. |
| 처마 밑 (`eaves`) | `eaves` | 하루장터 | fine | 정오의 요새가 받아 주지 않은 사람들. |
| 별난파 해변 (`starwreck`) | `folk` | 물말뚝 마을 | fine | 배를 뜯어 지은 집들. |
| 회색귀 (`greyears`) | `greyears`, `settled_goblins` | 물방앗간 사람들 | none | 굶어 본 고블린들. 벌금이라는 말이 없다. |

## 사건 장부

깃발이 켜지면 한 번 헤아려 동료의 표식과 공동체 평판을 바꾼다.

| 깃발 | 글 | 표식 | 평판 |
|---|---|---|---|
| [`tc_freed_corin`](../10_World_State_and_Flags/flags_stuv.md#tc_freed_corin) | 무너지는 감옥에서 코린과 베사를 꺼냈다. | 자비, 자유 | — |
| [`tc_braced`](../10_World_State_and_Flags/flags_stuv.md#tc_braced) | 모르는 사람을 위해 들보를 등으로 받쳤다. | 희생 | — |
| [`goblins_resettled`](../10_World_State_and_Flags/flags_ghij.md#goblins_resettled) | 회색귀에게 농장을 내주었다. | 자비 | 회색귀 +2, 물방앗간 사람들 +1 |
| [`goblins_scattered`](../10_World_State_and_Flags/flags_ghij.md#goblins_scattered) | 회색귀를 흩어져 떠나게 했다. | 자비 | 회색귀 +1 |
| [`goblins_sold`](../10_World_State_and_Flags/flags_ghij.md#goblins_sold) | 회색귀를 바르탄에게 팔았다. | 잔혹, 욕심 | 회색귀 -3, 바르탄 저택 +1 |
| [`goblins_fed_watch`](../10_World_State_and_Flags/flags_ghij.md#goblins_fed_watch) | 굶던 파수병을 먹였다. | 자비 | 회색귀 +1 |
| [`vale_wolves_spared`](../10_World_State_and_Flags/flags_stuv.md#vale_wolves_spared) | 농장의 늑대를 살려 보냈다. | 자비 | — |
| [`grove_spiders_spared`](../10_World_State_and_Flags/flags_ghij.md#grove_spiders_spared) | 숲의 거미를 죽이지 않고 지났다. | 자비 | — |
| [`tower_stood_down`](../10_World_State_and_Flags/flags_stuv.md#tower_stood_down) | 고원 탑의 산적을 해산시켰다. | 질서, 자비 | 물방앗간 사람들 +1 |
| [`tower_paid_off`](../10_World_State_and_Flags/flags_stuv.md#tower_paid_off) | 고원 탑의 산적을 값을 치러 내보냈다. | 자비 | 물방앗간 사람들 +1 |
| [`tower_driven_off`](../10_World_State_and_Flags/flags_stuv.md#tower_driven_off) | 고원 탑의 산적을 겁주어 쫓았다. | 잔혹 | 물방앗간 사람들 +1 |
| [`act1_refugees_saved`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_saved) | 길 위의 피난민을 지켰다. | 희생, 자비 | 물방앗간 사람들 +3, 바르탄 저택 -2 |
| [`act1_refugees_given`](../10_World_State_and_Flags/flags_abc.md#act1_refugees_given) | 피난민을 바르탄에게 넘겼다. | 잔혹, 질서 | 물방앗간 사람들 -3, 바르탄 저택 +2 |
| [`act1_odric_blackmailed`](../10_World_State_and_Flags/flags_abc.md#act1_odric_blackmailed) | 오드릭의 약점을 쥐고 피난민을 빼냈다. | 기만, 자유 | 물방앗간 사람들 +2, 바르탄 저택 -1 |
| [`house_kept_freed`](../10_World_State_and_Flags/flags_ghij.md#house_kept_freed) | 집이 붙든 이들을 깨워 내보냈다. | 자유 | 저녁의 집 -2, 순례자들 +1 |
| [`house_protected`](../10_World_State_and_Flags/flags_ghij.md#house_protected) | 집의 문을 지켰다. | 질서, 자비 | 저녁의 집 +2, 잿빛 망토 -1 |
| [`house_seized`](../10_World_State_and_Flags/flags_ghij.md#house_seized) | 집을 빼앗았다. | 잔혹, 욕심 | 저녁의 집 -3 |
| [`evening_lamp_broken`](../10_World_State_and_Flags/flags_def.md#evening_lamp_broken) | 저녁 등불을 깨뜨렸다. | 자유 | 저녁의 집 -2 |
| [`db_oda_confessed`](../10_World_State_and_Flags/flags_def.md#db_oda_confessed) | 오다가 스스로 말하게 했다. | 정직 | 물말뚝 마을 +2 |
| [`db_oda_exposed`](../10_World_State_and_Flags/flags_def.md#db_oda_exposed) | 오다가 한 일을 마을 앞에 밝혔다. | 정직 | 물말뚝 마을 +1 |
| [`db_oda_covered`](../10_World_State_and_Flags/flags_def.md#db_oda_covered) | 오다가 한 일을 덮어 주었다. | 기만, 자비 | — |
| [`db_hagen_rests`](../10_World_State_and_Flags/flags_def.md#db_hagen_rests) | 물속의 하겐을 쉬게 했다. | 자비 | 물말뚝 마을 +1 |
| [`db_bell_sold`](../10_World_State_and_Flags/flags_def.md#db_bell_sold) | 건진 종을 팔았다. | 욕심 | 물말뚝 마을 -2, 하루장터 +1 |
| [`lm_dariya_paid`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_paid) | 다리야의 하루를 대신 치렀다. | 희생 | 하루장터 +1 |
| [`lm_dariya_stolen`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_stolen) | 다리야의 하루를 훔쳐 돌려주었다. | 기만, 자유 | — |
| [`lm_dariya_won`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_won) | 다리야의 하루를 되찾아 왔다. | 자유 | 하루장터 +1 |
| [`lm_dariya_lost`](../10_World_State_and_Flags/flags_klmn.md#lm_dariya_lost) | 다리야의 하루를 잃게 두었다. | 잔혹 | 하루장터 -1 |
| [`lm_market_freed`](../10_World_State_and_Flags/flags_klmn.md#lm_market_freed) | 하루장터의 장부를 비웠다. | 자유 | 하루장터 +2 |
| [`lm_heist_sold`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_sold) | 훔쳐 낸 하루들을 팔았다. | 욕심 | 하루장터 -1 |
| [`lm_heist_returned`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_returned) | 훔쳐 낸 하루들을 주인에게 돌려주었다. | 자비, 정직 | 하루장터 +2 |
| [`lm_heist_kept`](../10_World_State_and_Flags/flags_klmn.md#lm_heist_kept) | 훔쳐 낸 하루들을 가졌다. | 욕심 | 하루장터 -1 |
| [`nh_harun_kept`](../10_World_State_and_Flags/flags_klmn.md#nh_harun_kept) | 정오의 원장을 자리에 두었다. | 질서 | — |
| [`nh_yol_burned`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_burned) | 욜이 타도록 두었다. | 잔혹 | 처마 밑 -2 |
| [`nh_yol_free`](../10_World_State_and_Flags/flags_klmn.md#nh_yol_free) | 욜을 데리고 나왔다. | 자유, 자비 | 처마 밑 +2 |
| [`nh_hesta_truth`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_truth) | 헤스타에게 사실을 말했다. | 정직 | — |
| [`nh_hesta_lie`](../10_World_State_and_Flags/flags_klmn.md#nh_hesta_lie) | 헤스타에게 듣고 싶은 말을 해 주었다. | 기만, 자비 | — |
| [`sw_ain_ashore`](../10_World_State_and_Flags/flags_stuv.md#sw_ain_ashore) | 아인을 뭍으로 데려왔다. | 자비 | 별난파 해변 +2 |
| [`sw_shard_sold`](../10_World_State_and_Flags/flags_stuv.md#sw_shard_sold) | 별 조각을 팔았다. | 욕심 | — |
| [`lg_sold`](../10_World_State_and_Flags/flags_klmn.md#lg_sold) | 갇힌 이들을 간수장에게 팔았다. | 잔혹, 욕심 | — |
| [`lg_home`](../10_World_State_and_Flags/flags_klmn.md#lg_home) | 불 없는 감옥에서 갇힌 이들을 데리고 나왔다. | 자유, 희생 | — |
| [`gw_mother_spared`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_spared) | 회색귀의 어미를 살렸다. | 자비 | 회색귀 +1 |
| [`gw_mother_burned`](../10_World_State_and_Flags/flags_ghij.md#gw_mother_burned) | 회색귀의 어미를 태웠다. | 잔혹 | 회색귀 -2 |
| [`gw_kids_moved`](../10_World_State_and_Flags/flags_ghij.md#gw_kids_moved) | 회색귀 아이들을 옮겨 주었다. | 자비 | 회색귀 +2 |
| [`ashcloak_slain`](../10_World_State_and_Flags/flags_abc.md#ashcloak_slain) | 잿빛 망토를 쓰러뜨렸다. | 잔혹 | 잿빛 망토 -3 |
| [`ashcloak_truce`](../10_World_State_and_Flags/flags_abc.md#ashcloak_truce) | 잿빛 망토와 칼을 거두었다. | 자비, 정직 | 잿빛 망토 +2 |
| [`ashcloak_allied`](../10_World_State_and_Flags/flags_abc.md#ashcloak_allied) | 잿빛 망토와 손을 잡았다. | 질서 | 잿빛 망토 +2 |
| [`sayra_exiled`](../10_World_State_and_Flags/flags_stuv.md#sayra_exiled) | 사이라가 망토를 벗게 했다. | 자유 | — |
| [`seventh_anchor_kept`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_kept) | 일곱째 닻을 끊지 않았다. | 자비 | 칼레단 사람들 +1 |
| [`seventh_anchor_cut`](../10_World_State_and_Flags/flags_stuv.md#seventh_anchor_cut) | 일곱째 닻을 끊었다. | 희생 | — |
| [`torvan_daughter_woken`](../10_World_State_and_Flags/flags_stuv.md#torvan_daughter_woken) | 토르방의 딸을 깨웠다. | 자비, 희생 | — |
| [`tis_mother_exposed`](../10_World_State_and_Flags/flags_stuv.md#tis_mother_exposed) | 티스의 어머니 일을 밝혔다. | 정직 | — |
| [`leonic_stood_by_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_stood_by_father) | 레오닉의 아버지 편에 섰다. | 질서 | — |
| [`leonic_defied_father`](../10_World_State_and_Flags/flags_klmn.md#leonic_defied_father) | 레오닉이 아버지에게 맞서게 했다. | 자유 | — |
| [`bruna_goddess_released`](../10_World_State_and_Flags/flags_abc.md#bruna_goddess_released) | 브루나의 여신을 놓아주었다. | 자유, 자비 | — |
| [`olune_released`](../10_World_State_and_Flags/flags_opqr.md#olune_released) | 올루네를 놓아주었다. | 자유 | — |
| [`olune_given_to_king`](../10_World_State_and_Flags/flags_opqr.md#olune_given_to_king) | 올루네를 왕에게 넘겼다. | 질서, 잔혹 | — |
| [`vs_lamp_carried`](../10_World_State_and_Flags/flags_stuv.md#vs_lamp_carried) | 바르탄의 집사에게서 등을 넘겨받았다. | 자비 | 바르탄 저택 +1 |
| [`vs_lied_to_steward`](../10_World_State_and_Flags/flags_stuv.md#vs_lied_to_steward) | 집사에게 다 나갔다고 거짓말했다. | 기만 | — |
| [`odric_freed_ten`](../10_World_State_and_Flags/flags_opqr.md#odric_freed_ten) | 오드릭이 사슬에 묶인 열 사람의 이름을 불러 풀어 주게 했다. | 자유 | 칼레단 사람들 +1, 바르탄 저택 +1 |

### 동료마다 보는 표식

| 동료 | 좋게 봄 | 언짢게 봄 |
|---|---|---|
| [토르방 하르크](../03_NPC_Database/torvan.md) | 자비, 정직, 희생 | 잔혹, 기만 |
| [티스 마르로우](../03_NPC_Database/tis.md) | 기만, 자유, 자비 | 질서, 잔혹 |
| [이세른 몰라스](../03_NPC_Database/isern.md) | 정직, 질서, 자유 | 기만 |
| [브루나 오스케](../03_NPC_Database/bruna.md) | 자비, 희생 | 잔혹, 욕심 |
| [레오닉 바르탄](../03_NPC_Database/leonic.md) | 질서, 정직, 희생 | 욕심, 기만 |
| [이렌 콜](../03_NPC_Database/iren.md) | 자비, 질서 | 잔혹, 욕심 |
| [사이라 벨](../03_NPC_Database/sayra.md) | 자유, 정직, 희생 | 질서, 욕심 |
| [오르소 케인](../03_NPC_Database/orso.md) | 자유, 자비, 정직 | 잔혹, 질서 |

## 낙인의 힘

| 힘 | 얻는 깃발 | 설명 | 메모 |
|---|---|---|---|
| 멈춘 숨 (`held_breath`) | [`mark_spread_1`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_1) | 긴 휴식마다 한 번, 쓰러질 피해를 받아도 HP 1로 버틴다. 정원의 노인이 그 싸움을 안다. | 자체 수치. 즉사할 피해는 막지 못한다. |
| 저녁 걸음 (`evening_walk`) | [`mark_spread_2`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_2) | 보너스 행동. 짧은 휴식마다 한 번, 6칸 안의 밝지 않은 빈 칸으로 순간 이동한다. | 자체 수치. 도착 칸만 밝지 않으면 된다. |
| 호박 시선 (`amber_gaze`) | [`mark_spread_3`](../10_World_State_and_Flags/flags_klmn.md#mark_spread_3) | 보너스 행동. 긴 휴식마다 한 번, 12칸 안 적의 다음 한 턴을 빼앗는다(지혜 내성). | 자체 수치. DC = 8 + 숙련 + 지능·지혜·매력 중 높은 것. |
| 맑은 눈 (`clear_eyes`) | [`mark_refused_1`](../10_World_State_and_Flags/flags_klmn.md#mark_refused_1) | 정원의 손을 뿌리친 사람의 눈. 매혹과 공포에 버티는 내성 굴림이 유리하다. 한 번이라도 손을 잡으면 흐려진다. | 자체 수치. |
| 맡긴 눈 (`lent_eye`) | 조건 없음(항상) | 점등인에게 눈 하나를 맡겼다. 어둠 속을 보지 못하고 지각 판정에 −2. 돌려받으면 사라진다. | 점등인의 거래(brand.gd lend). 자체 수치. |

## 일곱 번의 종

| 종 | 울리는 조건 | 메모 | 소식 |
|---|---|---|---|
| 1 | 게임 시작 | 게임이 시작되는 밤 — 셋째 닻이 끊어졌다 | — |
| 2 | `act2_started` | 경계를 넘음 | 헌납 행렬에서 빠져나온 피난민들이 호박 평원의 낡은 방앗간에 자리를 잡았다. 바퀴는 안 돌지만 지붕은 있다고, 다들 같은 말을 한다. (`act1_refugees_saved`)<br>바르탄에서 다음 행렬의 명단을 적기 시작했다. 이번에는 빈칸부터 만들어 두었다. (`act1_refugees_given`)<br>오드릭 바르탄이 장부를 태웠다. 재를 센 사람이 있다고 한다. (`act1_odric_blackmailed`)<br>옛 농가에 굴뚝 연기가 난다. 회색귀들이 빵 굽는 법을 두고 싸운다. (`goblins_resettled`)<br>잿개울 언덕의 굴이 비었다. 지나는 사람마다 돌을 하나씩 얹어, 입구가 무덤처럼 보인다. ((`goblins_sold` 또는 `goblins_slain`)) |
| 3 | (`house_truth_seen` 또는 `house_protected` 또는 `house_seized` 또는 `house_kept_freed`) | 저녁의 집을 떠남 | 저녁의 집에서 풀려난 이들이 줄지어 동쪽으로 걷는다. 맨 앞의 사람은 자기 이름을 계속 중얼거린다. (`house_kept_freed`)<br>저녁의 집 굴뚝에서 다시 연기가 난다. 오늘은 순례자를 받지 않는다고 써 붙였다. 내일은 받는다고. (`house_protected`)<br>재망토들이 저녁의 집 지붕에 깃발을 꽂았다. 부엌에서는 아직 같은 수프를 끓인다. (`house_seized`)<br>고요골이 한 줄 더 굳었다. 어제 말하던 사람이 말하던 입 모양 그대로다. |
| 4 | (`seventh_anchor_cut` 또는 `seventh_anchor_kept`) | 관문의 닻 | 일곱째 관문에서 사람들이 깨어났다. 첫날 한 일은 밀린 빨래를 걷는 것이었다. (`seventh_anchor_cut`)<br>관문의 기사는 아직 해를 붙들고 있다. 순찰이 두 배로 늘었고, 아무도 까닭을 묻지 않는다. (꺼짐(`seventh_anchor_cut`) 그리고 `seventh_anchor_kept`)<br>해가 손가락 한 마디 내려앉았다. 호박 평원의 그림자가 도랑 하나를 더 건넜다. (`seventh_anchor_cut`)<br>첫 닻을 지키던 테반이 짐을 쌌다. 문은 잠그지 않았다. (꺼짐(`seventh_anchor_cut`) 그리고 `seventh_anchor_kept` 그리고 꺼짐(`dead_teven`) 그리고 `knows_teven_why`) |
| 5 | (`bruna_goddess_released` 또는 `bruna_mantle_taken` 또는 `bruna_voice_embraced` 또는 `olune_released` 또는 `olune_given_to_king` 또는 `act3_started`) | 올루네의 결말 | 바르탄이 경계에 먹혔다. 영지의 깃발은 펄럭이던 모양대로 멈췄다. 빠져나온 이들은 칼레단 쪽으로 걷는다.<br>신전마다 종이 저절로 한 번 울렸다. 어디서는 누가 처음으로 죽었고, 식구들은 울면서 고마워했다. ((`bruna_goddess_released` 또는 `olune_released`))<br>올루네의 신상들이 눈을 감았다. 깎은 사람들은 원래 뜨고 있었다고 한다. ((`olune_given_to_king` 또는 `bruna_voice_embraced`))<br>길에서 죽어 가던 사람들이 같은 꿈을 꾸었다. 브루나라는 사람이 손을 잡고 있었다고 한다. (`bruna_mantle_taken`) |
| 6 | `last_night_seen` | 마지막 야영 | 하루장터가 문을 닫았다. 빚꾼들이 마지막 모래를 나눠 갖고, 아무도 더 달라고 하지 않았다. (`lm_market_freed`)<br>하루장터가 하루를 통째로 문 닫았다. 저울을 광장으로 옮긴다고 한다. (꺼짐(`lm_market_freed`))<br>칼레단 광장에 사람이 찬다. 서로 어디서 왔는지는 묻는데, 얼마나 있을 건지는 묻지 않는다.<br>종골의 물이 빠진 자리에 누가 보리를 뿌렸다. 싹이 나려면 해가 져야 한다는 것을 아는 사람이다. ((`db_bell_right` 또는 `db_bell_broken`)) |
| 7 | (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat` 또는 `act3_walked_away`) | 해시계탑 꼭대기 | — |

## 동료의 약속(마지막 전투)

| 동료 | 상대 | 말 | 효과 | 원본 |
|---|---|---|---|---|
| [토르방 하르크](../03_NPC_Database/torvan.md) | vesperon | 뒤에 서라. 이번엔 안 닫는다. | `{"condition": "vow_shield", "give": "you", "turns": 3}` | `data/content/vows.json:5` |
| [티스 마르로우](../03_NPC_Database/tis.md) | vesperon | 신호 봤어. 내가 뒤에서. | `{"condition": "vow_strike", "give": "both", "turns": 3}` | `data/content/vows.json:19` |
| [이세른 몰라스](../03_NPC_Database/isern.md) | vesperon | 깨운다고 했죠. 계산에 넣어 뒀어요. | `{"condition": "vow_rise", "give": "me", "turns": 100}` | `data/content/vows.json:33` |
| [브루나 오스케](../03_NPC_Database/bruna.md) | vesperon | 오늘 장례 휴무예요. 전부 다요. | `{"condition": "vow_rise", "give": "me", "turns": 100}` | `data/content/vows.json:47` |
| [레오닉 바르탄](../03_NPC_Database/leonic.md) | vesperon | 제 뒤로 오십시오. 예의상이 아닙니다. | `{"condition": "vow_shield", "give": "you", "turns": 3}` | `data/content/vows.json:61` |
| [이렌 콜](../03_NPC_Database/iren.md) | vesperon | 손, 놓지 마세요. 한 번은 돌아올게요. | `{"condition": "vow_rise", "give": "me", "turns": 100}` | `data/content/vows.json:75` |
| [사이라 벨](../03_NPC_Database/sayra.md) | vesperon | 안 놔. 이번엔. | `{"condition": "vow_shield", "give": "you", "turns": 3}` | `data/content/vows.json:89` |
| [오르소 케인](../03_NPC_Database/orso.md) | vesperon | 네 박자에 들어간다. 하나, 둘— | `{"condition": "vow_strike", "give": "both", "turns": 3}` | `data/content/vows.json:103` |
