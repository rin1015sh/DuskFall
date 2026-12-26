# 전체 색인

게임 커밋 `3e4cc16`의 데이터다.

## 콘텐츠 수와 상태

| 종류 | 전체 | 구현 완료 | 부분 구현 | 미구현 | 사용되지 않음 | 확인 필요 |
|---|---|---|---|---|---|---|
| [맵](02_World_and_Maps/README.md) | 26 | 20 | — | — | 6 | — |
| [인물](03_NPC_Database/README.md) | 191 | 188 | 2 | — | 1 | — |
| [대화](04_Dialogue_Database/README.md) | 226 | 223 | 3 | — | — | — |
| [퀘스트](05_Quest_Database/README.md) | 48 | 48 | — | — | — | — |
| [이벤트](06_Event_Database/README.md) | 1014 | 1002 | — | — | 12 | — |
| [아이템](07_Item_and_Equipment_Database/README.md) | 1016 | 630 | — | — | 386 | — |
| [몬스터](08_Combat_and_Character_Database/monsters.md) | 123 | 94 | — | — | 29 | — |
| [주문](08_Combat_and_Character_Database/README.md) | 309 | 190 | — | — | 119 | — |
| [클래스 기능](08_Combat_and_Character_Database/README.md) | 375 | 367 | — | 8 | — | — |

대화는 노드 1,645개, 선택지 2,340개다. 고를 말이 둘 이상인 갈림길은 515곳, 조건이 붙은 선택지는 583개, 판정이 붙은 선택지는 201개다.

퀘스트는 단계 433개이고, 그 가운데 끝나는 단계(완료·실패)가 153개다.

깃발은 1,137개다. 켜는 곳과 읽는 곳이 모두 있는 것 966개, 켜지지만 읽는 곳이 없는 것 169개, 읽지만 켜는 곳이 없는 것 0개, 개발용 2개다.

## 맵

| 막 | 맵 | 인물 | 적 | 살펴보기 | 장치·물체 | 대화 | 상태 |
|---|---|---|---|---|---|---|---|
| 1막 | [잿개울 골짜기](02_World_and_Maps/ashbrook_vale.md) | 9 | 21 | 22 | 33 | 16 | 구현 완료 |
| 1막 | [언덕길](02_World_and_Maps/ember_road.md) | 3 | 13 | 13 | 18 | 5 | 구현 완료 |
| 1막 | [초소 지하 감방](02_World_and_Maps/tithe_cells.md) | 3 | 6 | 3 | 19 | 3 | 구현 완료 |
| 1막 | [바르탄 영지](02_World_and_Maps/vartan_march.md) | 46 | 3 | 19 | 31 | 14 | 구현 완료 |
| 2막 | [호박 평원](02_World_and_Maps/amber_fields.md) | 41 | 35 | 29 | 37 | 13 | 구현 완료 |
| 2막 | [호박 정원](02_World_and_Maps/amber_garden.md) | 0 | 6 | 16 | 2 | 1 | 구현 완료 |
| 2막 | [저녁의 집 본원](02_World_and_Maps/house_of_evening.md) | 27 | 0 | 14 | 19 | 8 | 구현 완료 |
| 2막 | [옛 천문관](02_World_and_Maps/old_observatory.md) | 0 | 7 | 9 | 12 | 3 | 구현 완료 |
| 2막 | [올루네 사원](02_World_and_Maps/olune_sanctum.md) | 1 | 10 | 8 | 8 | 3 | 구현 완료 |
| 2막 | [일곱째 관문](02_World_and_Maps/seventh_gate.md) | 6 | 9 | 15 | 13 | 7 | 구현 완료 |
| 3막 | [왕도 칼레단](02_World_and_Maps/calledan.md) | 49 | 33 | 25 | 37 | 27 | 구현 완료 |
| 3막 | [해시계탑](02_World_and_Maps/gnomon.md) | 6 | 10 | 15 | 13 | 9 | 구현 완료 |
| 공용 | [캠프](02_World_and_Maps/camp.md) | 5 | 0 | 0 | 0 | 5 | 구현 완료 |
| 곁가지 지역 | [종골](02_World_and_Maps/drowned_bells.md) | 12 | 12 | 9 | 20 | 11 | 구현 완료 |
| 곁가지 지역 | [회색귀 옛 굴](02_World_and_Maps/greyear_warren.md) | 4 | 14 | 6 | 18 | 5 | 구현 완료 |
| 곁가지 지역 | [하루장터](02_World_and_Maps/lent_market.md) | 27 | 28 | 8 | 31 | 23 | 구현 완료 |
| 곁가지 지역 | [빛 없는 옥](02_World_and_Maps/lightless_gaol.md) | 27 | 16 | 9 | 52 | 15 | 구현 완료 |
| 곁가지 지역 | [한낮 수도원](02_World_and_Maps/noonhold.md) | 26 | 9 | 12 | 28 | 12 | 구현 완료 |
| 곁가지 지역 | [별배 무덤](02_World_and_Maps/starwreck.md) | 4 | 13 | 9 | 15 | 6 | 구현 완료 |
| 곁가지 지역 | [바르탄, 먹힌 뒤](02_World_and_Maps/vartan_swallowed.md) | 1 | 10 | 13 | 13 | 2 | 구현 완료 |
| 개발·시범(본편과 이어지지 않음) | [숲 여울](02_World_and_Maps/forest_ford.md) | 0 | 4 | 0 | 0 | 0 | 사용되지 않음 |
| 개발·시범(본편과 이어지지 않음) | [바위 언덕길](02_World_and_Maps/hill_path.md) | 0 | 5 | 1 | 3 | 0 | 사용되지 않음 |
| 개발·시범(본편과 이어지지 않음) | [테스트 공간](02_World_and_Maps/sandbox.md) | 0 | 5 | 0 | 5 | 0 | 사용되지 않음 |
| 개발·시범(본편과 이어지지 않음) | [가라앉은 성소 협곡](02_World_and_Maps/sunken_ruin.md) | 0 | 3 | 0 | 0 | 0 | 사용되지 않음 |
| 개발·시범(본편과 이어지지 않음) | [지형 프리셋 모음](02_World_and_Maps/terrain_presets_demo.md) | 0 | 0 | 0 | 0 | 0 | 사용되지 않음 |
| 개발·시범(본편과 이어지지 않음) | [시험 동굴](02_World_and_Maps/test_arena.md) | 0 | 1 | 1 | 2 | 1 | 사용되지 않음 |

## 퀘스트

| 갈래 | 퀘스트 | 단계 | 끝나는 길 | 상태 |
|---|---|---|---|---|
| 메인 퀘스트 | [밀가루 열일곱 자루](05_Quest_Database/mq_cells.md) | 5 | 1 | 구현 완료 |
| 메인 퀘스트 | [반해 낙인](05_Quest_Database/mq_halfsun.md) | 24 | 6 | 구현 완료 |
| 메인 퀘스트 | [잿개울의 치유사](05_Quest_Database/mq_healer.md) | 3 | 2 | 구현 완료 |
| 메인 퀘스트 | [정원의 노인](05_Quest_Database/mq_dream_garden.md) | 14 | 3 | 구현 완료 |
| 메인 퀘스트 | [재 망토](05_Quest_Database/mq_ashcloak.md) | 11 | 4 | 구현 완료 |
| 메인 퀘스트 | [저녁의 집](05_Quest_Database/mq_house_of_evening.md) | 11 | 5 | 구현 완료 |
| 메인 퀘스트 | [바르탄의 헌납](05_Quest_Database/mq_vartan_tithe.md) | 5 | 3 | 구현 완료 |
| 메인 퀘스트 | [경계를 넘어](05_Quest_Database/mq_crossing.md) | 2 | 1 | 구현 완료 |
| 1막 퀘스트 | [남쪽 길의 고블린](05_Quest_Database/road_goblins.md) | 6 | 2 | 구현 완료 |
| 1막 퀘스트 | [떼어 간 석 줄](05_Quest_Database/watch_inscription.md) | 8 | 2 | 구현 완료 |
| 1막 퀘스트 | [열셋](05_Quest_Database/torvan_thirteen.md) | 5 | 1 | 구현 완료 |
| 1막 퀘스트 | [다리 통행소의 산적](05_Quest_Database/ashbrook_toll.md) | 10 | 1 | 구현 완료 |
| 1막 퀘스트 | [움푹 땅의 회색귀](05_Quest_Database/ashbrook_hollow.md) | 7 | 4 | 구현 완료 |
| 1막 퀘스트 | [잿개울 골짜기의 짐승들](05_Quest_Database/ashbrook_beasts.md) | 5 | 1 | 구현 완료 |
| 1막 퀘스트 | [사당의 무덤](05_Quest_Database/shrine_graves.md) | 4 | 3 | 구현 완료 |
| 1막 퀘스트 | [여섯 사람의 이름](05_Quest_Database/bruna_six.md) | 5 | 1 | 구현 완료 |
| 1막 퀘스트 | [점 찍힌 이름](05_Quest_Database/leonic_roll.md) | 5 | 1 | 구현 완료 |
| 메인 퀘스트 | [일곱 닻](05_Quest_Database/mq_seven_anchors.md) | 9 | 2 | 구현 완료 |
| 메인 퀘스트 | [일곱 번의 종](05_Quest_Database/mq_seven_bells.md) | 5 | 1 | 구현 완료 |
| 지역·곁가지 퀘스트 | [새벽 조각](05_Quest_Database/sq_dawn_shard.md) | 4 | 2 | 구현 완료 |
| 지역·곁가지 퀘스트 | [미뤄진 헌납](05_Quest_Database/sq_deferred_tithe.md) | 4 | 4 | 구현 완료 |
| 메인 퀘스트 | [해시계탑](05_Quest_Database/mq_gnomon.md) | 18 | 6 | 구현 완료 |
| 지역·곁가지 퀘스트 | [서쪽 망루의 닻](05_Quest_Database/sq_first_anchor.md) | 4 | 3 | 구현 완료 |
| 동료 퀘스트 | [일곱째 관문](05_Quest_Database/cq_torvan.md) | 15 | 3 | 구현 완료 |
| 동료 퀘스트 | [마지막 인사](05_Quest_Database/cq_tis.md) | 14 | 3 | 구현 완료 |
| 동료 퀘스트 | [부치지 못한 편지](05_Quest_Database/cq_isern.md) | 16 | 5 | 구현 완료 |
| 동료 퀘스트 | [하루를 닫는 노래](05_Quest_Database/cq_bruna.md) | 13 | 5 | 구현 완료 |
| 동료 퀘스트 | [등불 값](05_Quest_Database/cq_leonic.md) | 12 | 3 | 구현 완료 |
| 동료 퀘스트 | [멈춘 숨](05_Quest_Database/cq_iren.md) | 14 | 4 | 구현 완료 |
| 동료 퀘스트 | [놓은 손](05_Quest_Database/cq_sayra.md) | 18 | 5 | 구현 완료 |
| 동료 퀘스트 | [입장료](05_Quest_Database/cq_orso.md) | 12 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [등을 켜 둔 집](05_Quest_Database/sq_swallowed_vartan.md) | 5 | 1 | 구현 완료 |
| 지역·곁가지 퀘스트 | [물 밑의 종](05_Quest_Database/sq_bell_below.md) | 11 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [수문을 닫은 손](05_Quest_Database/sq_who_closed.md) | 8 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [건져 올린 몫](05_Quest_Database/sq_salvage.md) | 7 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [회색귀의 옛 굴](05_Quest_Database/sq_greyear_warren.md) | 9 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [어미버섯](05_Quest_Database/sq_mother_cap.md) | 8 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [빌린 하루](05_Quest_Database/sq_borrowed_day.md) | 11 | 7 | 구현 완료 |
| 지역·곁가지 퀘스트 | [시간 금고](05_Quest_Database/sq_vault.md) | 9 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [모래의 출처](05_Quest_Database/sq_sand_source.md) | 9 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [등불 없는 탈출](05_Quest_Database/sq_gaolbreak.md) | 11 | 5 | 구현 완료 |
| 지역·곁가지 퀘스트 | [왕을 재판한 사람](05_Quest_Database/sq_judge.md) | 7 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [마지막 형](05_Quest_Database/sq_last_sentence.md) | 8 | 5 | 구현 완료 |
| 지역·곁가지 퀘스트 | [사라진 순례자](05_Quest_Database/sq_pilgrims.md) | 12 | 4 | 구현 완료 |
| 지역·곁가지 퀘스트 | [벼랑의 그림자](05_Quest_Database/sq_wyvern.md) | 8 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [두 원장](05_Quest_Database/sq_two_abbots.md) | 8 | 3 | 구현 완료 |
| 지역·곁가지 퀘스트 | [스무 해째 추락](05_Quest_Database/sq_long_fall.md) | 7 | 2 | 구현 완료 |
| 지역·곁가지 퀘스트 | [마지막 항해사](05_Quest_Database/sq_navigator.md) | 7 | 4 | 구현 완료 |

## 다른 문서

- [흐름도 색인](09_Story_Flowcharts/README.md)
- [월드 상태와 깃발](10_World_State_and_Flags/README.md)
- [플레이테스트 계획](11_Playtest_Scenarios/README.md)
- [문제와 누락 감사](12_Issues_and_Validation/README.md)
- [기획만 있고 구현되지 않은 콘텐츠](12_Issues_and_Validation/planned_not_implemented.md)
- [검증 결과](12_Issues_and_Validation/validation.md)
