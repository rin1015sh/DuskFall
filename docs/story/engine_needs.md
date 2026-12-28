# engine_needs.md — 지금 엔진으로 안 되는 것

> 스토리보드(00~03, companions)를 지금 엔진(대화 `dialogue_v1`, 퀘스트 `quest_v1`, 맵 `flag_effects`·zones·examines)에 올리면서 막힌 곳을 모았다.
> 각 막 문서 끝의 "엔진 요구" 표를 합치고 중복을 지웠다. **우선**은 이야기가 깨지는 정도(높음 = 없으면 장면이 성립 안 함 / 중간 = 대안이 어색함 / 낮음 = 연출).
> "대안"은 엔진이 생기기 전까지 데이터로 버티는 방법 — 지금 쓴 JSON은 모두 대안 쪽으로 작성돼 있다.

---

## 1. 사용자 결정 대기

| 항목 | 상태 | 스토리보드의 처리 |
| --- | --- | --- |
| 동료 호감도 수치 | 결정 대기("간단한 이야기 진행부터") | 관계 플래그(`*_coerced`·`torvan_trusts_party` 등)·퀘스트 단계·캠프 대화로 설계. 호감도가 생기면 쓸 자리는 `companions.md` 각 동료 끝 **"호감도 생기면"** 메모(6곳) |
| E3를 둘로 나눌지(끝을 남긴 신 / 없앤 신) | 3막에서 나눠 둠 | `player_kept_endings` / `player_erased_endings` — 합치면 `last_bell`의 player 노드 하나로 |

---

## 2. 높음 — 없으면 장면이 성립하지 않음

| # | 필요 | 쓰는 곳 | 지금 대안 |
| --- | --- | --- | --- |
| H1 | **긴 휴식 때 대화 시작**(꿈·캠프 사건 — 휴식 순번·플래그 조건으로 어떤 대화를 띄울지) | 꿈 `dream_garden_1/3/4`, `eve_of_border`, `camp_last_night`, 동료 '그 밤' 노드 | 캠프에 '꿈'·'모닥불' 오브젝트를 두고 클릭 |
| H2 | **캠프의 영입 동료 클릭 → 그 동료의 막별 캠프 대화**(`camp_<이름>_act1~3` 중 현재 막) | 캠프 대화 17개 | 동료 자리 표식 오브젝트 클릭 |
| H3 | **`<이름>_in_party` 자동 태그 — 파티에 들면 켜지고 빠지면 꺼짐**(꺼짐 필수 — 지금 플래그는 끌 수 없음) | 동료 끼어들기 선택지 29곳 + `sayra_in_party`·`orso_in_party` | 없음(캠프 대기 동료 선택지가 그대로 보이는 문제) |
| H4 | **`leave_party`**(파티·캠프 명단에서 빠짐) | 토르방·브루나 악 루트 이탈, 티스·이세른 폭로/공범, 예비 닻, 토르방 관문, 이세른 도망, 이세른 각도 붙들기(`isern_holds_angle`) | 캠프에 남고 작별 노드만 — 파티 편성에서는 못 뺌 |
| H5 | **플래그로 스폰 등장·사라짐** | 티스 재등장, 사당 시체, 정착 고블린, 리네·페르(캠프 NPC), 세레이 이동, 보르스, 오드릭 | 처음부터 배치(어색함 감수) |
| H6 | **구역 진입 시 대화 시작** | [1-12] 매복, [1-20]·[2-20] 문턱, [2-11] 관문 광장, [2-19] 점등인, [3-03] 광장 | NPC·표지석 클릭 |
| H7 | **아이템 소모·요구**(`take_item` 효과, 선택지 `requires_item`) | **새벽 조각**(하나뿐), 고블린 식량 나누기, 나무 말 돌려주기, 회색귀 지도 | 조사 태그·플래그로 대신(지금 방식) — 새벽 조각은 대화가 하나뿐이라 실제 중복 사용은 안 생김 |
| H9 | **전투 결과로 플래그 켜기**(구역 정리·전투 승리 시 `set_flag` — `zone_rewards`에 플래그 효과) — 지금은 전투 시작 노드에서 결과 플래그(`act1_refugees_saved`·`goblins_slain`·`ashcloak_slain`·`act3_vesperon_fell` 등)를 미리 켠다. 전투에서 **도망치거나 중단**하면 실제와 다른 결과가 남는다(패배 = 게임 오버면 문제없음) | 헌납·움푹 땅·언덕길·쉼터·베스페론 | 도망·중단을 막는 '보스 전투' 표시, 또는 전투 승리 후 짧은 확인 대화에서 플래그를 켬 |
| H11 | **퇴장(M3)·도망 시 플래그 교체** — `on_retreat: {set: X, clear: Y}`. 전투를 여는 대화 노드는 결과를 미리 켜므로(예: `ashcloak_slain`), 살아서 달아나면 바꿔야 한다(`ashcloak_fled`). 플래그 지우기(`clear_flag`)가 함께 필요 | [1-12] 사이라 도주, 이후 M3를 쓰는 모든 퇴장 | 도망 바크를 쓰지 않는다 |
| H12 | **퀘스트 조건 `flag`가 대화 태그도 읽기**(대화 `requires`처럼) — 한 줄 수정으로 조사(태그)와 대화(플래그)가 같은 이름을 쓸 때의 이중 단계가 필요 없어짐 | `knows_seven_anchors`, `knows_dusk_handprint` | 지금처럼 tag 단계를 따로 둔다 |
| H13 | **(구현 패치 있음)** 이야기 인물 사망 플래그 — 스폰의 `story_id`가 죽으면 `dead_<id>`, `death_flags`도 함께. 대화 `requires`의 `!x`(부정), 퀘스트 조건 `not`, 퀘스트 `flag` 조건이 대화 태그도 읽기(H12 해결) | 아래 'story_id 지정표' | — |
| H10 | **루트 전용 동료 스폰·조건부 대화**(사이라 [1-19] 캠프 등장 — 플래그 스폰 H5, 꼭대기 `sayra_last` — 플래그 조건 대화 시작 H6, 오르소 [2-S02] `orso_given_to_house` 이탈 H4, [2-S07]·[3-01] 동행 시 구역/조사 대화) | `recruit_sayra`, `sayra_last`, `orso_toll`, `orso_mother`, `debt_collector` | 캠프 오브젝트·NPC 클릭 |
| H8 | **(구현됨 2026-12-24 — data/content/epilogue.json·scenes/ui/epilogue_screen.gd)** **에필로그 슬라이드 데이터·화면**(`epilogue_v1`: 조건부 슬라이드 목록, 위에서부터 첫 매치, 조건 형식 = 퀘스트 조건 재사용) | `03_act3.md` 7절 슬라이드 — 동료 슬라이드는 세계 상태 플래그(`world_sun_set`/`world_endless`)와 조합 | 마지막 종 각 노드 글에 세계 슬라이드 한 장만 |

---

## 3. 중간 — 대안이 어색함

| # | 필요 | 쓰는 곳 | 지금 대안 |
| --- | --- | --- | --- |
| M1 | 여러 세력 동시 적대(`hostile`이 지정 세력 목록을 받게) | [1-18] 헌납(바르탄 + 저녁의 집), [2-05] 쉼터 | 장면용 세력 하나로 묶기 |
| M3 | 쓰러지면 퇴장(죽지 않는 적) | 이렌(1막), 사이라, 오드릭, 세레이 | 기절 처리 |
| M4 | 파티 바크(걸을 때 두 줄, `requires` 두 동료) | 동료 사이 B02~B12 | 캠프 대화 안 노드로 |
| M5 | 동료 능력 잠금·해금 | 레오닉 계약 깨기, 이세른 기억 되찾기 | 주문서 아이템으로 대신 |
| M6 | 동료 전투 불가 상태(실명) | [2-10] 레오닉이 값을 치름 | 떠남으로 통일 |
| M7 | 맵 전체 빛 단계 변경(플래그) | [2-13] 하늘이 내려앉음, [3-13] 해넘이 | 연출 생략, 바크로 |
| M8 | 일괄 상태(놀람 — 1턴 행동 불가) | [2-05] 저녁 등불 깨기 | 생략 |
| M9 | 오브젝트 상호작용 횟수 → 플래그 | [3-06] 가로등 일곱, [3-11] 해시계 거울 넷, [2-10]·[2-12] 등잔·덧문 | 대화 선택지로 |
| M10 | 보스 전투 중 대화 재진입(조건 달성 → 대화) | [3-11] 베스페론(거울 넷) | 전투 승리 = `act3_vesperon_fell` |
| M11 | 조건부 대화 태도·DC 보정(플래그로 attitude 변경) | 니브(그루샥 약속), 사이라(잠입) | 별도 선택지로 낮은 DC(지금 방식) |

---

## 4. 낮음 — 연출·편의

| # | 필요 | 쓰는 곳 | 지금 대안 |
| --- | --- | --- | --- |
| L1 | 본 대화 노드 숨기기 | 캠프 대화 | 그대로 둠 |
| L2 | 새 표면 '느림'(이동 반) | [2-15] 정원 꽃잎 | 진흙 |
| L3 | 굳은 NPC = 부수면 안 되는 엄폐 + 중립 피해 바크 | 들판·왕도·칼레단 | 무적 오브젝트 |
| L4 | 전투 중 동료 특수 행동 | [3-06] 레오닉 등불, [3-11] 동료가 왕을 1턴 묶음 | 전투 전 대화 선택지 |
| L5 | 결말 하늘 연출(해 → 밤 → 별) | [3-13] | 컷 그림 한 장 |
| L6 | 화자 이름이 대화 중 바뀜(점쟁이 → 티스) | [1-09] | 처음부터 '점쟁이 티스' |
| L7 | 동물 상호작용(고기 던지기) | [1-S01] 늑대 | 생략 |

---

## 5. 퀘스트 조건에 없는 것 — 우회 규칙

엔진에 `not`·`any`(start 밖)·실패 퀘스트·플래그 끄기가 없다. 스토리보드는 다음 규칙으로 우회했다.

1. **분기는 늘 양의 플래그 둘 이상**(`act1_refugees_saved` / `_given` / `_blackmailed`). "안 함"을 읽어야 하는 곳은 없다.
2. **"놓치면" 기본값 규칙** — 장면을 안 하고 막을 넘기면, 다음 막은 그 장면의 플래그가 **하나도 없는 상태를 기본 갈래**로 쓴다(각 장면 카드 '놓치면'에 적음). 예: 리네를 안 깨우고 넘기면 3막은 `torvan_daughter_left` 쪽이 아니라 '플래그 없음' 쪽 — 슬라이드는 각 동료 표의 **"(그 밖)"** 줄.
3. **결말은 하나의 대화(`last_bell`)에서 하나의 플래그만 켠다** — `any` 없이 결말 판정이 된다.
4. **실패로 끝나는 퀘스트 없음** — 대신 "떠남"·"놓침"도 완료 단계(`completes`)로 적었다(예: `cq_torvan` left).
5. **"하나라도" 조건이 필요한 선택지**(예: `iren_turned` 또는 `iren_freed_kept`)는 같은 선택지를 조건별로 두 번 둔다(`camp_iren_act2`의 turned 두 줄).

있으면 좋을 것(낮음): 퀘스트 조건 `{"any": [...]}`, `{"not": ...}` — 위 우회가 줄어든다.

---

## 6. 새로 만들 데이터 (맵·몬스터·아이템·조사 지점)

### 6.1 새 맵 13개
| id | 크기 | 막 | 문서 |
| --- | --- | --- | --- |
| `ember_road` | 중간 | 1 | 01_act1 4절 — **만듦 2026-12-18**(80×80, 잿개울 동쪽 고갯길과 이어짐. 북동 바르탄 출구는 vartan_march 때) |
| `vartan_march` | 큰 | 1 | 01_act1 5절 — **만듦 2026-12-18**(160×140, 언덕길 북동과 이어짐. camp_night 밤 습격·하인 대화 manor_servant는 2026-12-28에 만듦) |
| `amber_fields` | 큰 | 2 | 02_act2 1절 — **1차 만듦 2026-12-18**(지형 전부·서/중/남/북 장면. 2차: 동쪽 왕도 — 꺼진 가로등·왕도 매복·점등인 언덕·칼레단 성문·페란, 출구 이동 칸, 새벽 조각 아이템) **2차 지형·구역 12-22**(가로등·매복·페란은 다음 단계) |
| `house_of_evening` | 큰 | 2 | 02_act2 2절 |
| `old_observatory` | 중간(3층) | 2 | 02_act2 5절 — **만듦 2026-12-23**(80×80, 호박 평원 협곡 길과 이어짐) |
| `seventh_gate` | 중간 | 2 | 02_act2 6절 — **만듦 2026-12-23**(80×80, 호박 평원 남동 길과 이어짐) |
| `olune_sanctum` | 중간 | 2 | 02_act2 7절 — **만듦 2026-12-24**(80×80, 호박 평원 북동 길과 이어짐) |
| `amber_garden` | 작은 | 2 | 02_act2 8절 — **만듦 2026-12-24**(40×40, 호박 평원 동쪽 끝과 이어짐 — `dream3_seen` 뒤) |
| `greyear_warren` | 중간 | 2(선택) | 02_act2 10절 |
| `calledan` | 큰 | 3 | 03_act3 1절 |
| `gnomon` | 중간(여러 층) | 3 | 03_act3 3절 |
| 기존 수정 `fallen_watch` | — | 1 | 스폰 교체(`comp_cleric`·`comp_wizard` → `comp_fighter` 토르방·`comp_wizard` 이세른), 조사 `caravan_packs`·`caravan_wreck`, 오브젝트 `wagon_wreck`×2 |
| 기존 수정 `ashbrook_vale` | — | 1 | 새 구역 `shrine`, 스폰 티스·브루나·브렉·니브, 조사 `farm_cellar`·`dusk_wolf_corpse` |

### 6.2 새 몬스터 (바탕은 기존 데이터)
| 이름 | CR | 바탕 | 막 |
| --- | --- | --- | --- |
| 재망토 기사 | 1/2 / 3 | bandit + 활 / bandit_captain | 1 / 2 — 1막판 `ashcloak_knight`(12-18, 시뮬로 CR 1 → 1/2)·2막판 `ashcloak_veteran`(CR 3 → 시뮬로 CR 2, SRD 노련한 전사) 만듦 |
| 사이라 벨 | 2 | bandit_captain | 1 — `sayra_bell` 만듦(12-18) |
| 늘어진 그림자 | 1/2~2 | ghoul + 은신, 빛에 약함 | 1~3 — 1/2판 `long_shadow` 만듦(12-18, 능력 태그 light_sensitivity) |
| 호박 망령 | 2~4 | zombie / wight — 그림자 구역에서만 움직임 | 1~3 — 1막판 `amber_wraith` 만듦(12-18, CR 2, 능력 태그 light_bound). 함께: `commoner`(SRD 평민)·`vartan_guard`·`odric_vartan` |
| 황혼 물든 마법사 / 궁정 마법사 | 3~5 / 6~7 | priest·cultist_fanatic — 같은 주문 반복 AI | 2~3 — CR 3판 `dusk_mage` 만듦(12-23), 함께 `dusk_hound`(황혼 사냥개 CR 3) |
| 부원장 오스렐 | 6 | 위저드 | 2 |
| 세레이 담 | 5 | priest | 2 |
| 재망토 단장 마로크 | 7 | bandit_captain + 팔라딘 주문 | 2 — `marok_els` 만듦(12-18, SRD 기사 바탕 공격 2회(시뮬로 3 → 2)·광휘·HP 110, 주문 없음) |
| 정원 수호자 | 4 | 돌 골렘 약화판 | 2 — `garden_keeper` 만듦(12-24, HP 50·AC 14·+5·1d6+4 두 번) |
| 종 지기 | 5 | wight | 2 |
| 점등인 카일렌 모르 | 9 | wight + 마법(빛 흡수·그림자 소환·사람을 등불로 굳힘) | 3 |
| 대사제 브루나 | 10 | 클레릭 Lv10 | 3 |
| 베스페론 | 12 | 위저드 왕(해의 칼·시간 멈춤·이름 부르기) | 3 |

### 6.3 새 아이템·상점
- `wooden_horse` 깎다 만 나무 말(1막), `dawn_shard` 새벽 조각(2막, 1회), `olunes_little_bell` 올루네의 작은 종(2막 선택 보상 — 브루나 장비, 만듦 12-24), 회색귀 지도(태그 `greyear_tunnel_map`로 대신 가능).
- 상점 `shop_mill`(선 루트 피난처), `shop_house`(악 루트 은신처 — 마비·수면 소모품).
- 캠프지기 이름 → **우르사**(하프오크, 기존 캠프지기 NPC 이름만 교체).

### 6.4 새 조사 지점(examines — `unlock` 태그)
`shrine_register`(`knows_dusk_handprint`), `caravan_wreck`, `caravan_packs`(`found_wooden_horse` + 아이템), `hamon_note`, `watch_inscription_stone`, `farm_cellar`, `dusk_wolf_corpse`(`saw_dusk_wolf`), `wreck_chest`(`wreck_calc_found`), `tithe_ledger`·`tithe_ledger_leonic`(`tithe_ledger_found`), `fallen_sunshard`(`has_dawn_shard` + 아이템), 천문관 닻 명부(`knows_seven_anchors`), 쉼터 명부, `greyear_map`(`greyear_tunnel_map`), 칼레단 읽을거리 넷, 이름의 책(태그 `read_book_of_names` — 3막 데이터 작업 때 `vesperon_last`에 선택지 추가하면서 flags.md에 등록).

---

## 7. 정리할 기존 데이터

| 파일·항목 | 처리 |
| --- | --- |
| `data/dialogues/recruit_cleric.json`, `recruit_wizard.json` | 삭제(브리엔·오렌 폐기) → `recruit_torvan`·`recruit_isern` 등으로 교체 |
| `data/dialogues/goblin_toll.json` | `docs/story/dialogues/goblin_toll.json` 개정판으로 교체(기존 플래그 `goblin_toll_passed`·`knows_cave_chest`·`goblin_bluffing`·`thoughts` 유지) |
| `data/dialogues/bandit_toll.json` | 유지(티스는 별도 대화). [1-09] 참고 |
| `data/dialogues/camp_keeper.json` | 화자 이름만 우르사로 |
| `data/content/quests.json` | `brien_shrine` 삭제. `fallen_watch_goblins`·`watch_inscription`·`ashbrook_toll`·`ashbrook_hollow`·`ashbrook_beasts`는 `quests_draft.json` 판으로 교체. 나머지 20개 추가 |
| 태그 `brien_guilt` | 사용처 없음 → 삭제 |
| `fallen_watch.json` 스폰 `comp_cleric`·`comp_wizard` | 6.1 표대로 |

---

## 8. 데이터 조정 메모 (엔진은 되지만 수치가 걸리는 곳)

- **니브(움푹 땅) 설득 DC:** 대화 태도가 hostile이라 +5 → 기본 설득이 실제 20. `goblins_fed_watch`면 태도를 낮추고 싶지만 조건부 태도가 없음(M11). → 대화 태도를 `indifferent`로 내리는 것을 권장(나머지 DC는 그대로 두면 15·11·10).
- **사이라(언덕길) 위협 DC 21:** 의도된 어려움(실패 = 전투). 유지.
- **베스페론 설득:** 한 번 실패하면 전투(엔진 구조상 재시도 없음) → 쉬운 선택지(14~16)를 여러 개 둔 것으로 균형. 테스트 플레이 후 조정.
- **종족·클래스·배경 자동 태그(`species_*`·`class_*`·`bg_*`):** 이번 스토리보드 대화에서는 **쓰지 않았다**(동료 태그만 씀). 쓰려면 엔진이 자동으로 켜 주는지 먼저 확인.


## story_id 지정표 (2026-12-15 — 맵을 만들 때 스폰에 넣는다)

동료는 넣지 않는다(파티는 사망 플래그를 켜지 않음 — 캠프 부활). 영입 전 동료 스폰(브루나 [1-14] 등)은 넣어도 되지만 지금 데이터는 읽지 않는다.

| 스폰 | 맵 | `story_id` | `death_flags` | 읽는 곳 |
| --- | --- | --- | --- | --- |
| 마로크 엘스 | amber_fields / ashcloak_camp | `marok` | — | `calledan_factions`, `camp_sayra_act3`, `mq_ashcloak`, [2-13] 바크 |
| 세레이 담 | house_of_evening | `serei` | — | `calledan_factions`, `mq_house_of_evening`, [2-14] 바크 |
| 오렐 수사 | vartan_march / outpost, 악 루트 거점 | `orel` | — | `calledan_factions` house_heir. 악 루트 거점 상점은 오렐이 죽으면 캠프지기 우르사로 |
| 오스렐 | old_observatory | `osrel` | — | `calledan_factions` osrel |
| 카스 엘스 | seventh_gate / 탑 꼭대기 | `kas` | `seventh_anchor_cut`, `knows_cut_hastens` | 끊은 것과 같은 결과 |
| 테반 루크 | calledan / west_tower | `teven` | — | `sq_first_anchor` |


## 2026-12-15 게임 데이터 반영 상태

| 항목 | 상태 |
| --- | --- |
| 대화 80개 → `data/dialogues/` | 들어감(데이터 검증 통과). 맵에 아직 안 놓인 인물의 대화는 맵을 만들 때 스폰 `dialogue`로 연결 |
| 퀘스트 28개 → `data/content/quests.json` | 들어감 |
| 긴 휴식 대화(꿈 3개·[1-19]·[2-10]·[3-05]) | **구현**: 대화 데이터 `on_long_rest` {requires, priority}. 순서는 tests/test_story_state.gd가 지킨다 |
| requires 문법 | **구현**: `!x`(없어야), `a|b`(둘 중 하나), `<이름>_in_party`(그 이름의 동료가 파티에 살아 있음 — 스폰 id가 이름) |
| 사망 플래그 | **구현**(H13) |
| 새벽 조각 아이템 | **구현**(12-23): `dawn_shard`(구덩이 조사·마로크 휴전). 쓸 때 사라지는 대화 효과 `take_item {item, count}`도 **구현**(12-23 — 파티 소지품, 없으면 보관함) |
| 동료에게 말 걸기(H2) | **구현**(12-15): 대화 데이터 `companion_talk {who, requires, priority}`, 캠프에서만, 대기 동료는 대화 안에서 교대 |
| 구역 진입 대화(H6) | **구현**(12-16): 대화 데이터 `on_enter {map, zone, requires, priority, npc, once}`. 아래 '구역 진입 지정표'의 구역 id로 맵을 만든다 |
| 플래그 스폰(H5) | **구현**(12-16): 맵 스폰 `when` — 맵 진입·플래그 변화 때 놓고 치움. 캠프 사이라·농가 고블린 넣음 |
| 동료 이탈(H4) | **구현**(12-16): 대화 효과 `leave_party {who, stay}` — 이탈 장면 13곳에 넣음 |
| 쓰러지면 퇴장·플래그 교체(M3·H11) | **구현**(12-16): 맵 스폰 `retreat {at_hp, set, clear, line, with_faction}`. 아래 '물러나는 적 지정표' |
| 전투 결과 플래그(H9) | **구현**(12-16): 대화 효과 `result_flags {flags, on: death\|defeat, who}` — 결과를 미리 켜던 6곳을 바꿈 |
| 오브젝트 횟수 → 플래그(M9) | **구현**(12-16): 레버·압력판 연결 `{"count": id, "need": N, "flag": 이름}` — 같은 id 장치가 N개 켜지면 플래그(남음). 거울·가로등·등잔은 그림만 바꾼 레버로 둔다. 맵이 없어 데이터는 아직 |
| **남은 엔진 기능** | 없음 — 다음은 새 맵·몬스터·아이템. 빛 내는 장치(가로등을 켜면 실제 빛)·거울 보스전 대화 다시 열기(M10)는 맵을 만들 때 |


## 구역 진입 지정표 (2026-12-16 — 맵을 만들 때 이 구역 id로 zones를 둔다)

| 대화 | 맵 / 구역 | 상대(스폰 id) | 조건 | 한 번 |
| --- | --- | --- | --- | --- |
| `ashcloak_ambush` [1-12] | `ember_road` / `ambush` | `sayra` | — | 예 |
| `border_threshold` [1-20] | `vartan_march` / `border` | — | `!act2_started`, B1-1 갈래 하나 | 아니오(기다리기) |
| `torvan_rine` [C-토르방-2] | `seventh_gate` / `square` | `torvan` | `torvan_in_party`, `act2_started`, 아직 안 깨움·안 기다림 — 닻을 끊었으면 한 번 더(`greet_cut`) | 갈래마다 |
| `torvan_faces` [2-11] | `seventh_gate` / `village_lane` | `torvan` | `torvan_in_party`, `!seventh_anchor_cut` | 예 |
| `sayra_gate` [C-사이라-2] | `seventh_gate` / `rine_spot` | `sayra` | `sayra_in_party`, `!sayra_let_go_revealed` | 예 |
| `sky_sinks` [2-13] | `seventh_gate` / `tower_foot` | — | `seventh_anchor_cut` | 예 |
| `cloister_song` [2-14] | `olune_sanctum` / `cloister_gate` | `bruna` | `bruna_in_party`, `!os_priests_rest` | 예 |
| `olune_last` [2-14] | `olune_sanctum` / `sanctum_heart` | —(figure `olune`) | 여신 결과 플래그 다섯이 모두 없음 | 아니오 |
| `lamplighter_bells` [2-19] | `amber_fields` / `hill` | — | — | 예 |
| `calledan_threshold` [2-20] | `amber_fields` / `calledan_gate` | — | `!act3_started` | 아니오 |
| `calledan_factions` [3-03] | `calledan` / `square` | — | — | 예 |
| `orso_toll` [C-오르소-2] | `amber_fields` / `feran` | `feran` | `orso_in_party` | 예 |

`sayra_last`는 해시계탑 꼭대기 순서(이렌 → 브루나 → 사이라)를 정할 때 붙인다.


## 물러나는 적 지정표 (2026-12-16 — 맵을 만들 때 스폰에 `retreat`)

| 스폰 | 맵 | `retreat` | 근거 |
| --- | --- | --- | --- |
| 사이라 벨 `sayra` | `ember_road` / ambush | `at_hp 0.5`, `with_faction`, `mercy`(무기를 내리고 자기 차례까지 머묾 — 그 사이 베면 `ashcloak_slain`), set `ashcloak_fled` · clear `ashcloak_slain`, line "…그만. 그만해!" | [1-12] |
| 이렌 `iren` | `vartan_march` / 헌납 | 0 HP, line(경계 안으로 물러남) — 2막 재등장 | [1-18] |
| 오드릭 `odric` | `vartan_march` / 헌납 | 0 HP, line "…그만. 데려가라. 일 년이다. 일 년 뒤엔 너희 몫이다." — 3막까지 살아야 함 | [1-18] |
| 세레이 담 `serei` | `house_of_evening` | 0 HP(항복) | [2-05] |

