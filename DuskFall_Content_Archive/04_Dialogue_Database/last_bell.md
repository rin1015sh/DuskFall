# last_bell — 마지막 종

| 항목 | 내용 |
|---|---|
| 화자 | 마지막 종 / The Last Bell |
| 인물 | — (장소·장면 대화) |
| 상태 | **구현 완료** |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 태도 | indifferent |
| 규모 | 노드 9 · 선택지 9(조건 6, 판정 0) · 끝 7 |
| 실행 확인 | 엔진에서 선택지 9/9 실행, 줄거리 시뮬레이션이 노드 9/9 방문 |
| 원본 | `data/dialogues/last_bell.json` |
| 기획 메모(원본 note_ko) | [3-13] 마지막 종 — 결말 판정(B3-4). 고른 선택지 하나가 결말 플래그 하나를 켠다. |

## 여는 조건

| 방법 | 조건 | 원본 |
|---|---|---|
| 이어지는 장면(깃발이 켜지면 자동): [해시계탑](../02_World_and_Maps/gnomon.md) · 우선순위 10 | (`act3_vesperon_fell` 또는 `act3_vesperon_yielded` 또는 `act3_sided_with_vesperon` 또는 `act3_claimed_seat`) | `data/dialogues/last_bell.json:5` |

## 시작 노드

| 순서 | 조건(먼저 맞는 것) | 시작 노드 | 원본 |
|---|---|---|---|
| 기본 | 위 조건이 모두 맞지 않을 때 | [greet](#node-greet) | `data/dialogues/last_bell.json` |

## 분기 흐름도

```mermaid
flowchart TD
  S(["시작"]) --> n0
  n0["greet<br/>종이 웁니다. 일곱 번째입니다. 해가 지…"]
  n1(["free_fell<br/>해가 집니다. 15년 만입니다. 하늘이 …<br/>⚑act3_sun_set_free<br/>⚑world_sun_set"])
  class n1 fin
  n2(["free_yielded<br/>베스페론이 마지막 이름을 읽습니다. 자기…<br/>⚑act3_sun_set_free<br/>⚑world_sun_set"])
  class n2 fin
  n3["player<br/>해가 당신의 손바닥에 들어옵니다. 뜨겁지…<br/>⚑act3_player_caught_sun"]
  n4(["keep<br/>당신은 하루를 닫습니다. 잠든 사람이 깨…<br/>⚑player_kept_endings<br/>⚑world_sun_set"])
  class n4 fin
  n5(["erase<br/>당신은 손을 쥡니다. 그러자 해가 멈춥니…<br/>⚑player_erased_endings<br/>⚑world_endless"])
  class n5 fin
  n6(["vesperon<br/>당신과 왕이 함께 해를 당깁니다. 해는 …<br/>⚑act3_vesperon_caught_sun<br/>⚑world_endless"])
  class n6 fin
  n7(["rewritten<br/>해가 이세른이 계산한 대로 각도를 바꿉니…<br/>⚑act3_rite_rewritten<br/>⚑world_sun_set"])
  class n7 fin
  n8(["shatter<br/>바늘이 부러집니다. 붙들어 줄 것을 잃은…<br/>⚑act3_gnomon_shattered<br/>⚑world_sun_set"])
  class n8 fin
  n0 -->|"🔒1. (해가 지게 둔다)"| n1
  n0 -->|"🔒2. (해가 지게 둔다. 늙은 왕이 이…"| n2
  n0 -->|"🔒3. (해를 잡는다)"| n3
  n0 -->|"🔒4. (손을 뻗는다. 닿지 않는다. 해…"| n1
  n0 -->|"🔒5. (왕과 함께 당긴다)"| n6
  n0 -->|"🔒6. (이세른의 계산대로, 지는 해를 …"| n7
  n0 -->|"7. (해시계 바늘을 부순다. 해를 붙…"| n8
  n3 -->|"1. (손가락을 편다. 끝을 남긴다)"| n4
  n3 -->|"2. (손을 쥔다. 끝을 없앤다)"| n5
  classDef fight fill:#7a2f2f,color:#fff
  classDef fin fill:#2f4f3f,color:#fff
  classDef dead fill:#555,color:#ddd,stroke-dasharray:4
```

## 노드 전문

### node greet

`data/dialogues/last_bell.json:20` · 화자 마지막 종

> 종이 웁니다. [gold]일곱 번째입니다.[/gold] 해가 지평선 아래로 미끄러지기 시작합니다. 당신 손등의 낙인이 해를 향해 당겨집니다. [slow]손을 뻗으면 닿을 거리입니다.[/slow]

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (해가 지게 둔다) | `act3_vesperon_fell` | → [free_fell](#node-free_fell) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, min_fight, side_fight)* · 엔진 실행 | `27` |
| 2 | (해가 지게 둔다. 늙은 왕이 이름을 읽는다) | `act3_vesperon_yielded` | → [free_yielded](#node-free_yielded) | 구현 완료 — 줄거리 시뮬레이션(alt, solo, talk) · 엔진 실행 | `37` |
| 3 | (해를 잡는다) | `act3_claimed_seat` 그리고 `mark_spread_3` | → [player](#node-player) | 구현 완료 — 줄거리 시뮬레이션(black, seat, x_erase) · 엔진 실행 | `47` |
| 4 | (손을 뻗는다. 닿지 않는다. 해가 지게 둔다) | `act3_claimed_seat` 그리고 꺼짐(`mark_spread_3`) | → [free_fell](#node-free_fell) | 구현 완료 — 줄거리 시뮬레이션(dead, fight, min_fight, side_fight)* · 엔진 실행 | `58` |
| 5 | (왕과 함께 당긴다) | `act3_sided_with_vesperon` | → [vesperon](#node-vesperon) | 구현 완료 — 줄거리 시뮬레이션(king) · 엔진 실행 | `69` |
| 6 | (이세른의 계산대로, 지는 해를 브루나에게 보낸다) | `bruna_mantle_taken` 그리고 `isern_reversed_calc` | → [rewritten](#node-rewritten) | 구현 완료 — 줄거리 시뮬레이션(x_rite) · 엔진 실행 | `79` |
| 7 | (해시계 바늘을 부순다. 해를 붙든 것이 한꺼번에 풀리도록) | — | → [shatter](#node-shatter) | 구현 완료 — 줄거리 시뮬레이션(leave, min, side) · 엔진 실행 | `90` |

### node free_fell

`data/dialogues/last_bell.json:99` · 화자 마지막 종 · **대화 끝**

> 해가 집니다. 15년 만입니다. 하늘이 보라에서 남색으로, 남색에서 검정으로 넘어갑니다. 그리고 그 검은 하늘에, 별이 뜹니다.

도착 효과: 깃발 켬: [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) / 깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set)

### node free_yielded

`data/dialogues/last_bell.json:117` · 화자 마지막 종 · **대화 끝**

> 베스페론이 마지막 이름을 읽습니다. 자기 이름입니다. 그리고 해가 집니다. 늙은 왕은 고개를 젖혀 별을 올려다봅니다. 베스페론: 「[sad][slow]…이렇게 생겼었지.[/slow][/sad]」

도착 효과: 깃발 켬: [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) / 깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set)

### node player

`data/dialogues/last_bell.json:135` · 화자 마지막 종

> [gold]해[/gold]가 당신의 손바닥에 들어옵니다. 뜨겁지 않습니다. 세상의 모든 하루가 당신 손안에서 숨을 쉬고 있습니다. [slow]손가락을 펴면 저물고, 쥐면 멎습니다.[/slow]

도착 효과: 깃발 켬: [`act3_player_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_player_caught_sun)

| # | 선택지(원문) | 조건·판정 | 결과와 다음 | 상태 | 줄 |
|---|---|---|---|---|---|
| 1 | (손가락을 편다. 끝을 남긴다) | — | → [keep](#node-keep) | 구현 완료 — 줄거리 시뮬레이션(black, seat) · 엔진 실행 | `148` |
| 2 | (손을 쥔다. 끝을 없앤다) | — | → [erase](#node-erase) | 구현 완료 — 줄거리 시뮬레이션(x_erase) · 엔진 실행 | `155` |

### node keep

`data/dialogues/last_bell.json:164` · 화자 마지막 종 · **대화 끝**

> 당신은 하루를 닫습니다. 잠든 사람이 깨지 않게 문을 닫을 때처럼, 소리가 나지 않게 닫습니다. [slow]해가 집니다. 당신의 손으로.[/slow]

도착 효과: 깃발 켬: [`player_kept_endings`](../10_World_State_and_Flags/flags_opqr.md#player_kept_endings) / 깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set)

### node erase

`data/dialogues/last_bell.json:182` · 화자 마지막 종 · **대화 끝**

> 당신은 손을 쥡니다. 그러자 해가 멈춥니다. [drop]이번에는 영원히.[/drop] 당신의 손안에서 멈춥니다.

도착 효과: 깃발 켬: [`player_erased_endings`](../10_World_State_and_Flags/flags_opqr.md#player_erased_endings) / 깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless)

### node vesperon

`data/dialogues/last_bell.json:200` · 화자 마지막 종 · **대화 끝**

> 당신과 왕이 함께 해를 당깁니다. 해는 지평선 바로 위에서 멈추고, 다시는 움직이지 않습니다. 베스페론이 소리 내어 웃습니다. 머리는 여전히 하얗게 세어 있는데, [wave]웃음소리만은 젊은 사람 같습니다.[/wave]

도착 효과: 깃발 켬: [`act3_vesperon_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun) / 깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless)

### node rewritten

`data/dialogues/last_bell.json:218` · 화자 마지막 종 · **대화 끝**

> 해가 이세른이 계산한 대로 각도를 바꿉니다. 아래층 계산의 방에서 이세른이 그 각도를 붙들고 있습니다. 해는 꼭대기가 아니라 브루나의 손등을 향해 기웁니다. 브루나가 [gold]종[/gold]을 칩니다. 해가 천천히, 아주 천천히 집니다. 멈춰 있던 모든 사람에게 저녁 하나만큼의 시간을 남겨 주면서요.

도착 효과: 깃발 켬: [`act3_rite_rewritten`](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten) / 깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set)

### node shatter

`data/dialogues/last_bell.json:236` · 화자 마지막 종 · **대화 끝**

> 바늘이 부러집니다. 붙들어 줄 것을 잃은 해가 한순간에 떨어집니다. 칼레단 전체가 15년을 한꺼번에 받습니다. 꽃을 던지던 손도, 웃던 입도, [fade]모두 재가 됩니다.[/fade] 그날 밤에는 경계 밖 변경 땅에도 15년 만에 해가 집니다.

도착 효과: 깃발 켬: [`act3_gnomon_shattered`](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered) / 깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set)

## 끝나는 길

| 끝 노드 | 가장 짧은 길 | 이때 일어나는 일 |
|---|---|---|
| [free_fell](#node-free_fell) | greet「(해가 지게 둔다)」 | 깃발 켬: [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free)<br>깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) |
| [free_yielded](#node-free_yielded) | greet「(해가 지게 둔다. 늙은 왕이 이름을 읽는다)」 | 깃발 켬: [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free)<br>깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) |
| [keep](#node-keep) | greet「(해를 잡는다)」 → player「(손가락을 편다. 끝을 남긴다)」 | 깃발 켬: [`player_kept_endings`](../10_World_State_and_Flags/flags_opqr.md#player_kept_endings)<br>깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) |
| [erase](#node-erase) | greet「(해를 잡는다)」 → player「(손을 쥔다. 끝을 없앤다)」 | 깃발 켬: [`player_erased_endings`](../10_World_State_and_Flags/flags_opqr.md#player_erased_endings)<br>깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) |
| [vesperon](#node-vesperon) | greet「(왕과 함께 당긴다)」 | 깃발 켬: [`act3_vesperon_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun)<br>깃발 켬: [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) |
| [rewritten](#node-rewritten) | greet「(이세른의 계산대로, 지는 해를 브루나에게 보낸…」 | 깃발 켬: [`act3_rite_rewritten`](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten)<br>깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) |
| [shatter](#node-shatter) | greet「(해시계 바늘을 부순다. 해를 붙든 것이 한꺼번…」 | 깃발 켬: [`act3_gnomon_shattered`](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered)<br>깃발 켬: [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) |

## 이 대화가 바꾸는 월드

| 켜지는 깃발·태그 | 그 뒤 영향받는 콘텐츠 |
|---|---|
| [`act3_sun_set_free`](../10_World_State_and_Flags/flags_abc.md#act3_sun_set_free) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 free (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_free (완료)<br>에필로그 `world/names_read` — 에필로그 장면<br>에필로그 `world/sunset` — 에필로그 장면<br>에필로그 `regions/gate_village` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>에필로그 `regions/greyears_wake` — 에필로그 장면<br>에필로그 `regions/den_pup` — 에필로그 장면<br>에필로그 `regions/ashcloaks` — 에필로그 장면<br>에필로그 `byroads/grushak_home` — 에필로그 장면<br>에필로그 `byroads/mio_bell` — 에필로그 장면<br>에필로그 `byroads/db_bell` — 에필로그 장면<br>에필로그 `byroads/nh_dark` — 에필로그 장면<br>에필로그 `byroads/nh_bright` — 에필로그 장면<br>에필로그 `byroads/gw_kids_wake` — 에필로그 장면<br>에필로그 `byroads/gw_kids_worn` — 에필로그 장면<br>에필로그 `byroads/sw_line` — 에필로그 장면<br>에필로그 `byroads/sw_ashore` — 에필로그 장면<br>에필로그 `byroads/cw_receipt` — 에필로그 장면<br>에필로그 `byroads/cw_cold` — 에필로그 장면<br>에필로그 `byroads/ff_ferry` — 에필로그 장면<br>에필로그 `byroads/ff_name` — 에필로그 장면<br>에필로그 `byroads/ff_still` — 에필로그 장면<br>에필로그 `byroads/ff_wings` — 에필로그 장면<br>에필로그 `byroads/gs_sunrise` — 에필로그 장면<br>에필로그 `byroads/gs_empty_seat` — 에필로그 장면<br>에필로그 `byroads/gs_rested` — 에필로그 장면<br>에필로그 `byroads/gs_vote` — 에필로그 장면<br>에필로그 `byroads/nl_supper` — 에필로그 장면<br>에필로그 `byroads/nl_foreclosed` — 에필로그 장면 |
| [`world_sun_set`](../10_World_State_and_Flags/flags_wxyz.md#world_sun_set) | 컷신 `gnomon_last_light`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_set (완료)<br>에필로그 `regions/mill` — 에필로그 장면<br>에필로그 `byroads/fenel_mother` — 에필로그 장면<br>에필로그 `byroads/fenel_name` — 에필로그 장면<br>에필로그 `byroads/orel_beds` — 에필로그 장면<br>에필로그 `torvan/torvan_1` — 에필로그 장면<br>에필로그 `torvan/torvan_4` — 에필로그 장면<br>에필로그 `torvan/torvan_7` — 에필로그 장면<br>에필로그 `tis/tis_4` — 에필로그 장면<br>에필로그 `tis/tis_5` — 에필로그 장면<br>에필로그 `isern/isern_1` — 에필로그 장면<br>에필로그 `isern/isern_4` — 에필로그 장면<br>에필로그 `bruna/bruna_2` — 에필로그 장면<br>에필로그 `bruna/bruna_4` — 에필로그 장면<br>에필로그 `leonic/leonic_1` — 에필로그 장면<br>에필로그 `leonic/leonic_3` — 에필로그 장면<br>에필로그 `sayra/sayra_1` — 에필로그 장면<br>에필로그 `sayra/sayra_3` — 에필로그 장면<br>에필로그 `sayra/sayra_4` — 에필로그 장면<br>에필로그 `sayra/sayra_5` — 에필로그 장면<br>에필로그 `orso/orso_1` — 에필로그 장면<br>에필로그 `orso/orso_3` — 에필로그 장면<br>에필로그 `orso/orso_4` — 에필로그 장면<br>에필로그 `orso/orso_5` — 에필로그 장면<br>에필로그 `iren/iren_1` — 에필로그 장면<br>에필로그 `iren/iren_6_haskin` — 에필로그 장면<br>에필로그 `iren/iren_6` — 에필로그 장면<br>에필로그 `iren/iren_8` — 에필로그 장면<br>에필로그 `iren/iren_9` — 에필로그 장면<br>에필로그 `iren/iren_10` — 에필로그 장면<br>에필로그 `love_torvan/love_torvan_sun` — 에필로그 장면<br>에필로그 `love_tis/love_tis_sun` — 에필로그 장면<br>에필로그 `love_isern/love_isern_sun` — 에필로그 장면<br>에필로그 `love_bruna/love_bruna_sun` — 에필로그 장면<br>에필로그 `love_leonic/love_leonic_sun` — 에필로그 장면<br>에필로그 `love_iren/love_iren_sun` — 에필로그 장면<br>에필로그 `love_sayra/love_sayra_sun` — 에필로그 장면<br>에필로그 `love_orso/love_orso_sun` — 에필로그 장면<br>코드 `epilogue` — 에필로그 시작(엔진) |
| [`act3_player_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_player_caught_sun) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 caught (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_player (완료)<br>에필로그 `last/full` — 에필로그 장면 |
| [`player_kept_endings`](../10_World_State_and_Flags/flags_opqr.md#player_kept_endings) | 에필로그 `world/player_night` — 에필로그 장면 |
| [`player_erased_endings`](../10_World_State_and_Flags/flags_opqr.md#player_erased_endings) | 에필로그 `world/player_endless` — 에필로그 장면<br>에필로그 `iren/iren_4` — 에필로그 장면 |
| [`world_endless`](../10_World_State_and_Flags/flags_wxyz.md#world_endless) | 컷신 `gnomon_endless`([해시계탑](../02_World_and_Maps/gnomon.md)) — 컷신 조건<br>퀘스트 [놓은 손](../05_Quest_Database/cq_sayra.md) — 퀘스트 단계 end_oath_endless (완료)<br>에필로그 `regions/house_grows` — 에필로그 장면<br>에필로그 `regions/seventh_post` — 에필로그 장면(꺼져 있어야 함)<br>에필로그 `torvan/torvan_5` — 에필로그 장면<br>에필로그 `torvan/torvan_8` — 에필로그 장면<br>에필로그 `tis/tis_2` — 에필로그 장면<br>에필로그 `tis/tis_3` — 에필로그 장면<br>에필로그 `tis/tis_6` — 에필로그 장면<br>에필로그 `isern/isern_5` — 에필로그 장면<br>에필로그 `isern/isern_6` — 에필로그 장면<br>에필로그 `bruna/bruna_3` — 에필로그 장면<br>에필로그 `bruna/bruna_5` — 에필로그 장면<br>에필로그 `leonic/leonic_5` — 에필로그 장면<br>에필로그 `orso/orso_6` — 에필로그 장면<br>에필로그 `love_torvan/love_torvan_endless` — 에필로그 장면<br>에필로그 `love_tis/love_tis_endless` — 에필로그 장면<br>에필로그 `love_isern/love_isern_endless` — 에필로그 장면<br>에필로그 `love_bruna/love_bruna_endless` — 에필로그 장면<br>에필로그 `love_leonic/love_leonic_endless` — 에필로그 장면<br>에필로그 `love_iren/love_iren_endless` — 에필로그 장면<br>에필로그 `love_sayra/love_sayra_endless` — 에필로그 장면<br>에필로그 `love_orso/love_orso_endless` — 에필로그 장면<br>에필로그 `last/endless` — 에필로그 장면<br>코드 `epilogue` — 에필로그 시작(엔진) |
| [`act3_vesperon_caught_sun`](../10_World_State_and_Flags/flags_abc.md#act3_vesperon_caught_sun) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 king (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_king (완료)<br>에필로그 `world/king_god` — 에필로그 장면 |
| [`act3_rite_rewritten`](../10_World_State_and_Flags/flags_abc.md#act3_rite_rewritten) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 rewritten (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_rewrite (완료)<br>에필로그 `world/gentle` — 에필로그 장면<br>에필로그 `regions/gate_evening` — 에필로그 장면<br>에필로그 `regions/sanctuary` — 에필로그 장면<br>에필로그 `regions/den_pup` — 에필로그 장면<br>에필로그 `regions/ashcloaks` — 에필로그 장면<br>에필로그 `byroads/grushak_home` — 에필로그 장면<br>에필로그 `byroads/mio_bell` — 에필로그 장면<br>에필로그 `torvan/torvan_3` — 에필로그 장면<br>에필로그 `isern/isern_3` — 에필로그 장면<br>에필로그 `bruna/bruna_1` — 에필로그 장면 |
| [`act3_gnomon_shattered`](../10_World_State_and_Flags/flags_abc.md#act3_gnomon_shattered) | 퀘스트 [반해 낙인](../05_Quest_Database/mq_halfsun.md) — 퀘스트 단계 shattered (완료)<br>퀘스트 [해시계탑](../05_Quest_Database/mq_gnomon.md) — 퀘스트 단계 end_shatter (완료)<br>에필로그 `world/shattered` — 에필로그 장면<br>에필로그 `torvan/torvan_6` — 에필로그 장면 |
