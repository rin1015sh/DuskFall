# 종족·혈통·배경

## 종족

### 인간 (human)

어디에나 있는 다재다능한 사람들. 무기 훈련과 넉넉한 짐을 가진다. · 크기 보통 · 이동 6칸 · 어둠시야 0칸 · `data/content/species.json:5`

| 특성 | 설명 | 장치 |
|---|---|---|
| 시민 군사 훈련 (`civil_militia`) | BG3: 창·장창·미늘창·언월도, 경갑·방패 숙련. | 부여 |
| 인간의 다재다능 (`human_versatility`) | BG3: 기능 숙련 하나(skill_choice), 운반 무게 +25%. | 능력 태그 |


### 엘프 (elf)

오래 사는 숲과 별의 사람들. 어둠을 보고 매혹에 강하다. · 크기 보통 · 이동 6칸 · 어둠시야 8칸 · `data/content/species.json:70`

| 특성 | 설명 | 장치 |
|---|---|---|
| 예리한 감각 (`keen_senses`) | BG3: 지각 숙련. | 부여 |
| 엘프 무기 훈련 (`elven_weapon_training`) | BG3: 롱소드·숏소드·숏보우·롱보우. | 부여 |
| 요정 혈통 (`fey_ancestry`) | BG3: 매혹 내성 유리, 마법 수면 면역. | 능력 태그 |

- 혈통 **하이 엘프** (`elf_high`): 하이 엘프 소마법 — BG3: 위저드 소마법 하나(지능).
- 혈통 **우드 엘프** (`elf_wood`): 숲의 은신 — BG3: 은신 숙련, 이동 +1칸(1.5m).

### 드로우 (drow)

지하에서 온 엘프. 뛰어난 암시야와 타고난 마법을 지닌다. · 크기 보통 · 이동 6칸 · 어둠시야 16칸 · `data/content/species.json:146`

| 특성 | 설명 | 장치 |
|---|---|---|
| 예리한 감각 (`keen_senses`) | BG3: 지각 숙련. | 부여 |
| 드로우 무기 훈련 (`drow_weapon_training`) | BG3: 레이피어·숏소드·손 석궁. | 부여 |
| 요정 혈통 (`fey_ancestry`) | BG3: 매혹 내성 유리, 마법 수면 면역. | 능력 태그 |

- 혈통 **거미 서약 드로우** (`drow_spidersworn`): BG3 구조: 거미 여신을 섬기는 드로우(능력 같음, 대화 분기용).
- 혈통 **달빛 드로우** (`drow_moonlit`): BG3 구조: 지상의 신들을 따르는 드로우(능력 같음, 대화 분기용).

### 하프엘프 (half_elf)

두 혈통을 이어받은 사람들. 엘프의 감각과 사람의 재주를 함께 가진다. · 크기 보통 · 이동 6칸 · 어둠시야 8칸 · `data/content/species.json:236`

| 특성 | 설명 | 장치 |
|---|---|---|
| 시민 군사 훈련 (`civil_militia`) | BG3: 창·장창·미늘창·언월도, 경갑·방패 숙련. | 부여 |
| 요정 혈통 (`fey_ancestry`) | BG3: 매혹 내성 유리, 마법 수면 면역. | 능력 태그 |

- 혈통 **하이 하프 엘프** (`half_elf_high`): 하이 엘프 소마법 — BG3: 위저드 소마법 하나(지능).
- 혈통 **우드 하프 엘프** (`half_elf_wood`): 숲의 은신 — BG3: 은신 숙련, 이동 +1칸.
- 혈통 **드로우 하프 엘프** (`half_elf_drow`): BG3: 드로우 마법.

### 하프오크 (half_orc)

거친 힘을 지닌 혈통. 쓰러져도 버티고 치명타가 무겁다. · 크기 보통 · 이동 6칸 · 어둠시야 8칸 · `data/content/species.json:302`

| 특성 | 설명 | 장치 |
|---|---|---|
| 위협적 (`menacing`) | BG3: 위협 숙련. | 부여 |
| 끈질긴 인내 (`relentless_endurance`) | 즉사가 아니면 HP 1로 버틴다, 긴 휴식 1회. | 스크립트 `relentless_endurance` |
| 야만적인 공격 (`savage_attacks`) | BG3: 근접 무기 치명타에 무기 주사위 하나 더. | 능력 태그 |


### 하플링 (halfling)

작고 날랜 사람들. 운이 좋아 실수를 다시 굴린다. · 크기 작음 · 이동 5칸 · 어둠시야 0칸 · `data/content/species.json:375`

| 특성 | 설명 | 장치 |
|---|---|---|
| 하플링의 행운 (`halfling_luck`) | 공격·판정·내성에서 자연 1이면 다시 굴린다. | 능력 태그 |
| 용감함 (`brave`) | BG3: 공포 내성 유리. | 엔진 전용 처리 `save_advantage_vs frightened` |

- 혈통 **날쌘발 하플링** (`halfling_swiftfoot`): 타고난 은신 — BG3: 은신 판정 유리.
- 혈통 **스트롱하트 하플링** (`halfling_stoutheart`): 굳센심장의 강인함 — BG3: 독 저항, 중독 내성 유리.

### 드워프 (dwarf)

산과 돌의 사람들. 단단하고 독에 강하다. · 크기 보통 · 이동 5칸 · 어둠시야 8칸 · `data/content/species.json:430`

| 특성 | 설명 | 장치 |
|---|---|---|
| 드워프 전투 훈련 (`dwarven_combat_training`) | BG3: 전투도끼·손도끼·경량 망치·워해머. | 부여 |
| 드워프의 강인함 (`dwarven_resilience`) | BG3: 독 저항, 중독 내성 유리. | 엔진 전용 처리 `resistances·save_advantage_vs` |

- 혈통 **언덕 드워프** (`dwarf_hill`): 드워프의 끈기 — BG3: 최대 HP + 레벨.
- 혈통 **산악 드워프** (`dwarf_mountain`): 드워프 갑옷 훈련 — BG3: 경갑·중형 갑옷 숙련.
- 혈통 **회색 드워프** (`dwarf_gray`): 회색 드워프의 강인함 — BG3: 매혹·마비 내성 유리(환영 쪽은 생략).

### 노움 (gnome)

호기심 많은 작은 사람들. 마법에 대한 정신 내성이 좋다. · 크기 작음 · 이동 5칸 · 어둠시야 0칸 · `data/content/species.json:493`

| 특성 | 설명 | 장치 |
|---|---|---|
| 노움의 교활함 (`gnome_cunning`) | BG3: 지능·지혜·매력 내성 유리. | 엔진 전용 처리 `save_advantage_abilities` |

- 혈통 **바위 노움** (`gnome_rock`): 장인의 지식 — BG3: 역사 판정에 숙련 두 배(역사 숙련 + 전문화).
- 혈통 **숲 노움** (`gnome_forest`): 
- 혈통 **동굴 노움** (`gnome_cavern`): 바위 위장 — BG3: 은신 판정 유리(바위 지형 조건은 생략).

### 티플링 (tiefling)

이계의 피가 섞인 혈통. 불에 강하고 타고난 주문을 쓴다. · 크기 보통 · 이동 6칸 · 어둠시야 8칸 · `data/content/species.json:537`

| 특성 | 설명 | 장치 |
|---|---|---|
| 지옥의 저항 (`hellish_resistance`) | BG3: 화염 저항. | 엔진 전용 처리 `resistances` |

- 혈통 **지옥 계보** (`tiefling_infernal`): BG3: 불꽃 생성·지옥의 질책 3·어둠 5.
- 혈통 **비전 계보** (`tiefling_arcane`): BG3 마법사 군주 혈통 구조(자체 이름). 화염 칼날 → 작열 광선(SRD에 없음).
- 혈통 **투사 계보** (`tiefling_warlord`): BG3 전쟁 군주 혈통 구조(자체 이름). 낙인 강타 → 빛나는 강타(SRD에 없음).

### 아스트란 (astran)

별빛을 닮은 이주민. 타고난 정신 수련으로 마음을 지킨다. · 크기 보통 · 이동 6칸 · 어둠시야 0칸 · `data/content/species.json:581`

| 특성 | 설명 | 장치 |
|---|---|---|
| 별계의 지식 (`astral_knowledge`) | 능력 하나를 골라 그 능력의 모든 기능 숙련(BG3는 긴 휴식마다 바꿈 — 여기서는 레벨 업 때). | 고르기 |
| 무예의 천재 (`martial_prodigy`) | 경갑·중형 갑옷, 숏소드·롱소드·그레이트소드 숙련. | 부여 |


### 드래곤본 (dragonborn)

용의 피를 이은 혈통. 조상 원소의 숨결을 내뿜고 그 피해에 강하다. · 크기 보통 · 이동 6칸 · 어둠시야 0칸 · `data/content/species.json:701`

| 특성 | 설명 | 장치 |
|---|---|---|

- 혈통 **검은 드래곤본** (`dragonborn_black`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 6칸 직선 acid, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **푸른 드래곤본** (`dragonborn_blue`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 6칸 직선 lightning, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **놋쇠 드래곤본** (`dragonborn_brass`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 6칸 직선 fire, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **청동 드래곤본** (`dragonborn_bronze`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 6칸 직선 lightning, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **구리 드래곤본** (`dragonborn_copper`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 6칸 직선 acid, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **황금 드래곤본** (`dragonborn_gold`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 3칸 원뿔 fire, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **초록 드래곤본** (`dragonborn_green`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 3칸 원뿔 poison, con 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **붉은 드래곤본** (`dragonborn_red`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 3칸 원뿔 fire, dex 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **은빛 드래곤본** (`dragonborn_silver`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 3칸 원뿔 cold, con 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.
- 혈통 **하얀 드래곤본** (`dragonborn_white`): 용의 숨결 — BG3: 행동, 짧은 휴식 1회. 3칸 원뿔 cold, con 내성, 2d6(5레벨 3d6, 11레벨 4d6), DC 8 + 건강 + 숙련.

## 배경

| 배경 | 기술 | 장비 | 금화 | 영감 목표(이루면 영감 +1) | 원본 |
|---|---|---|---|---|---|
| 사제 수련생 (`acolyte`) | 통찰, 종교 | `holy_symbol`(정의되지 않은 아이템), `robe`(정의되지 않은 아이템) | 8 | `show_mercy` ⚠ 이루는 곳 못 찾음, `uphold_faith` ⚠ 이루는 곳 못 찾음, `destroy_undead` | `data/content/backgrounds.json:5` |
| 범죄자 (`criminal`) | 기만, 은신 | [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger), [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 16 | `pick_lock`, `steal_unseen`, `lie_successfully` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:27` |
| 현자 (`sage`) | 비전학, 역사 | [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff), `robe`(정의되지 않은 아이템) | 8 | `decipher_text`, `learn_secret` ⚠ 이루는 곳 못 찾음, `identify_magic` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:49` |
| 병사 (`soldier`) | 운동, 위협 | [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear), [단궁](../07_Item_and_Equipment_Database/basic_weapons_armor.md#shortbow), [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 14 | `protect_ally` ⚠ 이루는 곳 못 찾음, `intimidate_foe`, `hold_the_line` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:71` |
| 사기꾼 (`charlatan`) | 기만, 손재주 | [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 15 | `con_a_mark` ⚠ 이루는 곳 못 찾음, `talk_out_of_trouble` ⚠ 이루는 곳 못 찾음, `false_identity` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:94` |
| 예능인 (`entertainer`) | 곡예, 공연 | [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 15 | `perform_crowd` ⚠ 이루는 곳 못 찾음, `win_audience` ⚠ 이루는 곳 못 찾음, `daring_stunt` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:115` |
| 마을의 영웅 (`village_champion`) | 동물 조련, 생존 | [창](../07_Item_and_Equipment_Database/basic_weapons_armor.md#spear), [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 10 | `defend_commoners` ⚠ 이루는 곳 못 찾음, `stand_up_to_tyrant` ⚠ 이루는 곳 못 찾음, `calm_beast` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:136` |
| 길드 장인 (`guild_crafter`) | 통찰, 설득 | [경량 망치](../07_Item_and_Equipment_Database/basic_weapons_armor.md#light_hammer) | 15 | `strike_bargain` ⚠ 이루는 곳 못 찾음, `appraise_goods` ⚠ 이루는 곳 못 찾음, `honor_contract` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:158` |
| 귀족 (`noble`) | 역사, 설득 | [레이피어](../07_Item_and_Equipment_Database/basic_weapons_armor.md#rapier) | 25 | `command_respect` ⚠ 이루는 곳 못 찾음, `use_family_name` ⚠ 이루는 곳 못 찾음, `show_noblesse` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:179` |
| 이방인 (`outlander`) | 운동, 생존 | [육척봉](../07_Item_and_Equipment_Database/basic_weapons_armor.md#quarterstaff), [꿀 햄](../07_Item_and_Equipment_Database/item_food.md#honeyed_ham) | 10 | `track_quarry` ⚠ 이루는 곳 못 찾음, `forage_wilds` ⚠ 이루는 곳 못 찾음, `respect_nature` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:200` |
| 부랑아 (`urchin`) | 손재주, 은신 | [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger) | 10 | `steal_unseen`, `help_the_poor` ⚠ 이루는 곳 못 찾음, `escape_pursuit` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:222` |
| 시달리는 자 (`haunted`) | 의학, 위협 | [단검](../07_Item_and_Equipment_Database/basic_weapons_armor.md#dagger), [치유 물약](../07_Item_and_Equipment_Database/item_potion.md#potion_of_healing) | 5 | `face_the_dark` ⚠ 이루는 곳 못 찾음, `save_a_victim` ⚠ 이루는 곳 못 찾음, `resist_whispers` ⚠ 이루는 곳 못 찾음 | `data/content/backgrounds.json:243` |
