# 월드와 맵

맵 41개(본편 35, 이어지지 않는 개발·시범 맵 6), 안의 장소 489곳.

파일: [maps.json](maps.json) · [maps.csv](maps.csv) · [places.csv](places.csv) · [map_contents.csv](map_contents.csv)

수는 엔진이 집 도면을 펴서 실제로 지은 맵에서 셌다. 맵 JSON에 바로 적힌 수보다 많다.

## 맵 연결도

점선은 조건이 있는 길이다. 양쪽이 서로 이어지면 겹화살표로 그렸다.

```mermaid
flowchart LR
  subgraph g0["1막"]
    tithe_cells["초소 지하 감방"]
    ashbrook_vale["잿개울 골짜기"]
    ember_road["언덕길"]
    vartan_march["바르탄 영지"]
  end
  subgraph g1["2막"]
    amber_fields["호박 평원"]
    house_of_evening["저녁의 집 본원"]
    old_observatory["옛 천문관"]
    high_pass["고갯길"]
    seventh_gate["일곱째 관문"]
    olune_sanctum["올루네 사원"]
    amber_garden["호박 정원"]
  end
  subgraph g2["3막"]
    calledan["왕도 칼레단"]
    gnomon["해시계탑"]
  end
  subgraph g3["곁가지 지역"]
    drowned_bells["종골"]
    noonhold["한낮 수도원"]
    lent_market["하루장터"]
    greyear_warren["회색귀 옛 굴"]
    starwreck["별배 무덤"]
    lightless_gaol["빛 없는 옥"]
    charcoal_wood["숯굽는 숲"]
    frozen_ford["얼어붙은 여울"]
    giant_stair["거인의 돌계단"]
    name_library["이름의 서고"]
    sunless_trial["해 없는 시험"]
    memory_arena["기억의 투기장"]
    vartan_swallowed["바르탄, 먹힌 뒤"]
  end
  subgraph g4["공용"]
    camp["숲속 캠프"]
    camp_amber["밀밭 가 캠프"]
    camp_march["무너진 담 밑 캠프"]
    camp_snow["눈막이 캠프"]
    camp_crag["옛 단 위의 캠프"]
    camp_ash["재 들판 캠프"]
    camp_marsh["갈대섬 캠프"]
    camp_city["성문 밖 여인숙 마당"]
    camp_cave["바위 밑 캠프"]
  end
  amber_fields -. "dream3_seen" .-> amber_garden
  amber_fields <--> olune_sanctum
  amber_fields <--> house_of_evening
  amber_fields <--> old_observatory
  amber_fields <--> high_pass
  amber_fields <--> greyear_warren
  amber_fields <--> starwreck
  amber_fields <--> lent_market
  amber_fields -. "bell_5" .-> vartan_swallowed
  amber_fields <--> frozen_ford
  amber_fields <--> giant_stair
  amber_fields -. "대화 calledan_threshold/cross" .-> calledan
  amber_garden --> amber_fields
  ashbrook_vale <--> ember_road
  ashbrook_vale <--> drowned_bells
  calledan -. "greyear_tunnel_map 또는 sewer_way_found; gate_open" .-> gnomon
  calledan --> lightless_gaol
  calledan <--> name_library
  charcoal_wood <--> ember_road
  ember_road <--> vartan_march
  ember_road <--> noonhold
  gnomon --> calledan
  high_pass <--> seventh_gate
  lightless_gaol <--> calledan
  memory_arena <--> name_library
  olune_sanctum <--> sunless_trial
  tithe_cells --> ashbrook_vale
  vartan_march -. "대화 border_threshold/cross" .-> amber_fields
  vartan_swallowed --> amber_fields
  camp <-. "긴 휴식: 캠프로 갔다가 떠난 맵으로 돌아옴" .-> anywhere(["떠나온 맵"])
```

## 1막

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 1.0 | 10 | 8 | 8 | 4 | 21 | 0 | 6 | 1 | 구현 완료 |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 2.0 | 19 | 20 | 39 | 32 | 40 | 5 | 26 | 3 | 구현 완료 |
| [언덕길](../02_World_and_Maps/ember_road.md) | 3.0 | 10 | 4 | 22 | 19 | 22 | 4 | 6 | 2 | 구현 완료 |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 4.0 | 28 | 52 | 32 | 31 | 44 | 2 | 48 | 3 | 구현 완료 |

## 2막

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 6.0 | 37 | 46 | 60 | 41 | 48 | 2 | 36 | 2 | 구현 완료 |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 6.0 | 19 | 27 | 6 | 16 | 21 | 1 | 26 | 3 | 구현 완료 |
| [옛 천문관](../02_World_and_Maps/old_observatory.md) | 7.0 | 20 | 0 | 22 | 15 | 18 | 0 | 3 | 2 | 구현 완료 |
| [고갯길](../02_World_and_Maps/high_pass.md) | 7.0 | 7 | 1 | 7 | 6 | 5 | 0 | 1 | 1 | 구현 완료 |
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 7.0 | 30 | 6 | 28 | 27 | 18 | 1 | 8 | 3 | 구현 완료 |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 8.0 | 22 | 1 | 18 | 12 | 12 | 1 | 4 | 5 | 구현 완료 |
| [호박 정원](../02_World_and_Maps/amber_garden.md) | 8.0 | 7 | 0 | 6 | 16 | 2 | 0 | 1 | 2 | 구현 완료 |

## 3막

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 10.0 | 57 | 67 | 51 | 54 | 60 | 2 | 59 | 2 | 구현 완료 |
| [해시계탑](../02_World_and_Maps/gnomon.md) | 11.0 | 20 | 6 | 10 | 15 | 13 | 0 | 12 | 7 | 구현 완료 |

## 곁가지 지역

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [종골](../02_World_and_Maps/drowned_bells.md) | 3.0 | 29 | 15 | 19 | 24 | 33 | 0 | 14 | 1 | 구현 완료 |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 4.0 | 18 | 26 | 16 | 14 | 30 | 2 | 15 | 1 | 구현 완료 |
| [하루장터](../02_World_and_Maps/lent_market.md) | 6.0 | 28 | 53 | 35 | 16 | 38 | 1 | 56 | 1 | 구현 완료 |
| [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md) | 7.0 | 8 | 4 | 15 | 7 | 18 | 5 | 5 | 1 | 구현 완료 |
| [별배 무덤](../02_World_and_Maps/starwreck.md) | 8.0 | 18 | 5 | 20 | 13 | 24 | 1 | 7 | 1 | 구현 완료 |
| [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md) | 9.0 | 22 | 27 | 16 | 9 | 52 | 1 | 15 | 1 | 구현 완료 |
| [숯굽는 숲](../02_World_and_Maps/charcoal_wood.md) | 4.0 | 8 | 15 | 7 | 8 | 13 | 0 | 14 | 1 | 구현 완료 |
| [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md) | 9.0 | 12 | 9 | 12 | 10 | 10 | 0 | 12 | 1 | 구현 완료 |
| [거인의 돌계단](../02_World_and_Maps/giant_stair.md) | 10.0 | 7 | 7 | 4 | 6 | 5 | 0 | 5 | 1 | 구현 완료 |
| [이름의 서고](../02_World_and_Maps/name_library.md) | 11.0 | 8 | 6 | 3 | 6 | 9 | 0 | 9 | 1 | 구현 완료 |
| [해 없는 시험](../02_World_and_Maps/sunless_trial.md) | 8.0 | 8 | 1 | 0 | 4 | 10 | 0 | 2 | 0 | 구현 완료 |
| [기억의 투기장](../02_World_and_Maps/memory_arena.md) | 12.0 | 2 | 1 | 9 | 2 | 1 | 0 | 1 | 1 | 구현 완료 |
| [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md) | 8.0 | 17 | 1 | 28 | 21 | 20 | 0 | 2 | 0 | 구현 완료 |

## 공용

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [숲속 캠프](../02_World_and_Maps/camp.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [밀밭 가 캠프](../02_World_and_Maps/camp_amber.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [무너진 담 밑 캠프](../02_World_and_Maps/camp_march.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [눈막이 캠프](../02_World_and_Maps/camp_snow.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [옛 단 위의 캠프](../02_World_and_Maps/camp_crag.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [재 들판 캠프](../02_World_and_Maps/camp_ash.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [갈대섬 캠프](../02_World_and_Maps/camp_marsh.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [성문 밖 여인숙 마당](../02_World_and_Maps/camp_city.md) | — | 3 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |
| [바위 밑 캠프](../02_World_and_Maps/camp_cave.md) | — | 1 | 5 | 0 | 0 | 0 | 0 | 5 | 0 | 구현 완료 |

## 개발·시범(본편과 이어지지 않음)

| 맵 | 레벨 | 장소 | 인물 | 적 | 살펴보기 | 장치·상자 | 함정 | 대화 | 컷신 | 상태 |
|---|---|---|---|---|---|---|---|---|---|---|
| [테스트 공간](../02_World_and_Maps/sandbox.md) | — | 1 | 0 | 5 | 0 | 5 | 0 | 0 | 0 | 사용되지 않음 |
| [시험 동굴](../02_World_and_Maps/test_arena.md) | — | 1 | 0 | 1 | 1 | 2 | 1 | 1 | 0 | 사용되지 않음 |
| [지형 프리셋 모음](../02_World_and_Maps/terrain_presets_demo.md) | — | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 사용되지 않음 |
| [숲 여울](../02_World_and_Maps/forest_ford.md) | 1.0 | 3 | 0 | 12 | 2 | 2 | 0 | 0 | 0 | 사용되지 않음 |
| [바위 언덕길](../02_World_and_Maps/hill_path.md) | 1.0 | 1 | 0 | 5 | 1 | 3 | 0 | 0 | 0 | 사용되지 않음 |
| [가라앉은 성소 협곡](../02_World_and_Maps/sunken_ruin.md) | 1.0 | 1 | 0 | 3 | 0 | 0 | 0 | 0 | 0 | 사용되지 않음 |
