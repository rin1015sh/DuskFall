# 무리와 이름 없는 인물

대화 상대가 되는 개별 인물이 아닌 사람들이다. 같은 맵에서 이름·대화·세력이 같은 이들을 한 묶음으로 적었다.

## amber_fields.mill_refugee_0

**피난민** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 피난민 |
| 영어 이름 | Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 38,114 | `mill_refugee_0` | 중립 | `act1_refugees_saved` | — | `data/maps/amber_fields.json:577` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 버려진 물방앗간 | 12,110 | `mill_refugee_1` | 중립 | `act1_refugees_saved` | — | `data/maps/amber_fields.json:578` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

#### 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_amber_fields_4` | 항상 · 호박 평원 | 피난민: 오늘이 며칠째죠?<br>치유사 오세: 아직 첫날이에요. 여기서는. |
| `gossip_amber_fields_6` | `bell_3` · 호박 평원 | 피난민: 고요골 사람이 물을 얻으러 왔었는데, 아직 문간에 서 있어요.<br>치유사 오세: 담요를 덮어 줘요. 춥진 않겠지만. |

## amber_fields.house_monk_0

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 출장 수도원 예배당 > 출장 수도원 | 16,40 | `house_monk_0` | 중립 | `act1_refugees_given` | — | `data/maps/amber_fields.json:581` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 출장 수도원 | 26,42 | `house_monk_1` | 중립 | `act1_refugees_given` | — | `data/maps/amber_fields.json:582` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## amber_fields.ashcloak_camp_0

**재망토 기사** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak` — 공동체 잿빛 망토 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 74,12 | `ashcloak_camp_0` | 중립 | 항상 | — | `data/maps/amber_fields.json:584` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 90,14 | `ashcloak_camp_1` | 중립 | 항상 | — | `data/maps/amber_fields.json:585` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 78,24 | `ashcloak_camp_2` | 중립 | 항상 | — | `data/maps/amber_fields.json:586` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 재망토 야영지 | 88,26 | `ashcloak_camp_3` | 중립 | 항상 | — | `data/maps/amber_fields.json:587` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## amber_fields.crater_scout_0

**재망토 정찰병** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 정찰병 |
| 영어 이름 | Ashcloak Scout |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_scouts` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 100,30 | `crater_scout_0` | 적 | 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) | — | `data/maps/amber_fields.json:600` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 108,28 | `crater_scout_1` | 적 | 꺼짐(`ashcloak_truce`) 그리고 꺼짐(`ashcloak_allied`) | — | `data/maps/amber_fields.json:602` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## amber_fields.crater_ally_0

**재망토 정찰병** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 정찰병 |
| 영어 이름 | Ashcloak Scout |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_allies` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 100,30 | `crater_ally_0` | 중립 | (`ashcloak_truce` 또는 `ashcloak_allied`) | — | `data/maps/amber_fields.json:601` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 떨어진 해 구덩이 | 108,28 | `crater_ally_1` | 중립 | (`ashcloak_truce` 또는 `ashcloak_allied`) | — | `data/maps/amber_fields.json:603` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## amber_fields.stillvale_0

**고요골 사람** — 6명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고요골 사람 |
| 영어 이름 | Stillvale Villager |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 70,112 | `stillvale_0` | 중립 | 항상 | — | `data/maps/amber_fields.json:605` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 78,114 | `stillvale_1` | 중립 | 항상 | — | `data/maps/amber_fields.json:606` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 92,113 | `stillvale_2` | 중립 | 항상 | — | `data/maps/amber_fields.json:607` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 86,120 | `stillvale_3` | 중립 | 항상 | — | `data/maps/amber_fields.json:608` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 72,124 | `stillvale_4` | 중립 | 항상 | — | `data/maps/amber_fields.json:609` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 고요골 | 96,124 | `stillvale_5` | 중립 | 항상 | — | `data/maps/amber_fields.json:610` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

#### 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_amber_fields_7` | 항상 · 호박 평원 | 고요골 사람: 인사는 어제 했나?<br>고요골 사람: 지금 하고 있어요. |

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## amber_fields.debt_0

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_debt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 50,88 | `debt_0` | 중립 | `act1_odric_blackmailed` | — | `data/maps/amber_fields.json:612` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 50,93 | `debt_1` | 중립 | `act1_odric_blackmailed` | — | `data/maps/amber_fields.json:613` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## amber_fields.debt_2

**저녁의 집 경비** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 경비 |
| 영어 이름 | House Warden |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_debt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 46,87 | `debt_2` | 중립 | `act1_odric_blackmailed` | — | `data/maps/amber_fields.json:614` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `debt_ambush`) | 46,95 | `debt_3` | 중립 | `act1_odric_blackmailed` | — | `data/maps/amber_fields.json:615` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## amber_fields.field_wraith_a_2

**새참을 알리던 이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 새참을 알리던 이 |
| 영어 이름 | The One Who Rang for Supper |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `amber_dead` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [종 울리는 망자](../08_Combat_and_Character_Database/monsters.md#bell_crier) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | (이름 없는 구역 `field_wraiths_a`) | 140,97 | `field_wraith_a_2` | 적 | 항상 | — | `data/maps/amber_fields.json:618` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/wraith.webp`

## amber_fields.lamp_shade_2

**등불 끄던 이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 등불 끄던 이 |
| 영어 이름 | The Snuffer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `lamp_shades` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [종 울리는 망자](../08_Combat_and_Character_Database/monsters.md#bell_crier) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 꺼진 등불 길 | 110,75 | `lamp_shade_2` | 적 | 항상 | — | `data/maps/amber_fields.json:626` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/wraith.webp`

## amber_fields.rr_house_3

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_revenge` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest), [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 139,78 | `rr_house_3` | 적 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:632` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 130,80 | `rr_house_4` | 적 | `house_kept_freed` 그리고 꺼짐(`rr_ashcloak_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:633` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`, `res://assets/actors/monsters/coffin_bearer.webp`

## amber_fields.rr_ashcloak_1

**재망토 복수조** — 5명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 복수조 |
| 영어 이름 | Ashcloak Avenger |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_hunt` |
| 맵 | [호박 평원](../02_World_and_Maps/amber_fields.md) |
| 처음 태도 | 적 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 135,80 | `rr_ashcloak_1` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:635` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 137,75 | `rr_ashcloak_2` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:636` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 139,78 | `rr_ashcloak_3` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:637` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 130,80 | `rr_ashcloak_4` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:638` |
| [호박 평원](../02_World_and_Maps/amber_fields.md) | 멈춘 축제 행렬 | 134,70 | `rr_ashcloak_5` | 적 | 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`) | — | `data/maps/amber_fields.json:639` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## ashbrook_vale.farm_settler_a

**고블린 전사** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 고블린 전사 |
| 영어 이름 | Goblin Warrior |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `settled_goblins` — 공동체 회색귀 |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 전사](../08_Combat_and_Character_Database/monsters.md#goblin_warrior) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 불탄 농가 | 22,112 | `farm_settler_a` | 중립 | `goblins_resettled` | — | `data/maps/ashbrook_vale.json:88` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 불탄 농가 | 24,114 | `farm_settler_b` | 중립 | `goblins_resettled` | — | `data/maps/ashbrook_vale.json:89` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 불탄 농가 | 36,110 | `farm_settler_c` | 중립 | `goblins_resettled` | — | `data/maps/ashbrook_vale.json:90` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin_swordsman.webp`

#### 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_ashbrook_vale_1` | 항상 · 잿개울 골짜기 | 고블린 전사: 밀은 언제 익어?<br>고블린 전사: 해가 지면.<br>고블린 전사: …그럼 밀 말고. |

## ashbrook_vale.shrine_dead_a

**일어선 피난민** — 6명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 일어선 피난민 |
| 영어 이름 | Risen Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `restless_dead` |
| 맵 | [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) |
| 처음 태도 | 적 |
| 전투 능력 | [좀비](../08_Combat_and_Character_Database/monsters.md#zombie), [해골](../08_Combat_and_Character_Database/monsters.md#skeleton) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 75,105 | `shrine_dead_a` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:103` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 78,104 | `shrine_dead_b` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:104` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 81,106 | `shrine_dead_c` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:105` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 골짜기 남쪽 길목 > 길가 사당 | 75,114 | `shrine_dead_d` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:106` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 골짜기 남쪽 길목 > 길가 사당 | 78,115 | `shrine_dead_e` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:107` |
| [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md) | 길가 사당 | 81,113 | `shrine_dead_f` | 적 | `bruna_fight_together` 그리고 꺼짐(`bruna_recruited`) | — | `data/maps/ashbrook_vale.json:108` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/deadman.webp`, `res://assets/actors/monsters/skeleton_warrior.webp`

## calledan.fest_wraith_2

**축제 종지기**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 축제 종지기 |
| 영어 이름 | Festival Ringer |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ca_festival` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 적 |
| 전투 능력 | [종 울리는 망자](../08_Combat_and_Character_Database/monsters.md#bell_crier) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 오르소 케인 · 바드 · 하프오크 33 · 범죄자 · **기회주의 루트** [1-S06] 장원 지하실 · 어머니와 싸운 아침, 굳은 이들의 물건 · 축제 거리의 어머니 — 반지냐 노래냐 · `docs/story/00_overview.md:227`
- > 새 맵: `calledan` — 큰 160×140. 15년 전 '큰 해넘이제' 날 그대로 멈춘 수도. 서쪽 성문 → 축제 거리(꽃을 던지던 손, 웃던 입, 공중에 뜬 꽃잎과 색종이) → 중앙 **축제 광장**(세 무리) → 북쪽 **천문원 구역**(황혼 물든 마법사들의 본부, 왕립 서고) → 서쪽 끝 **서쪽 망루**(첫째 닻) → 남쪽 **하수로 입구**(회색귀 지도) → 동쪽 **해시계탑 정문 광장**(가장 큰 등, 점등인). 도시 한가운데에서 어디서나 해시계탑이 보이고, 그 그림자가 도시 전체를 동쪽으로 가로지른다(그림자 구역 = 해시계탑 그림자 — 호박 망령이 움직이는 곳). 전투 구역: `festival_street`, `square`, `observatory_quarter`, `west_tower`, `gate_square`, `sewer`. `docs/story/03_act3.md:75`
- 끝나지 못한 것:** 큰 해넘이제 날 아침, 칼레단. 어머니는 그가 올루네 성가대에서 노래하길 바랐고 그는 술집을 원했다. 싸우고 집을 나왔고, 그날 저녁 해가 멈췄다. 어머니는 축제 거리에서 흰 꽃을 든 채 굳어 있다. `docs/story/companions.md:577`
- · 3 · `calledan` · 새 맵(큰) · 수도. 멈춘 축제 날(큰 해넘이제 날이었다) · `docs/story/00_overview.md:340`
- 장소: `amber_fields` / royal_road 구역(왕도 중간 — 굳은 축제 행렬) `docs/story/02_act2.md:358`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 거리 | 24,76 | `fest_wraith_2` | 적 | 항상 | — | `data/maps/calledan.json:1434` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/wraith.webp`

## calledan.square_knight_0

**재망토 기사** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `ashcloak_square` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 62,68 | `square_knight_0` | 중립 | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1439` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 62,72 | `square_knight_1` | 중립 | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1440` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 64,73 | `square_knight_2` | 중립 | 꺼짐(`act3_with_ashcloak`) 그리고 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1441` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## calledan.square_brother_0

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_square` — 공동체 저녁의 집 |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 89,66 | `square_brother_0` | 중립 | 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1443` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 89,70 | `square_brother_1` | 중립 | 꺼짐(`act3_with_house`) 그리고 꺼짐(`square_blocked`) 그리고 꺼짐(`orel_letters_swapped`) | — | `data/maps/calledan.json:1444` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## calledan.square_mage_0

**황혼 물든 마법사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 물든 마법사 |
| 영어 이름 | Dusk-Stained Mage |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `mage_square` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [황혼 물든 마법사](../08_Combat_and_Character_Database/monsters.md#dusk_mage) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 72,77 | `square_mage_0` | 중립 | 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1446` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 80,76 | `square_mage_1` | 중립 | 꺼짐(`square_blocked`) | — | `data/maps/calledan.json:1447` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

## calledan.block_knight_0

**재망토 기사** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재망토 기사 |
| 영어 이름 | Ashcloak Knight |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `square_foes` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 적 |
| 전투 능력 | [재망토 고참 기사](../08_Combat_and_Character_Database/monsters.md#ashcloak_veteran) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 68,66 | `block_knight_0` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` | — | `data/maps/calledan.json:1448` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 82,66 | `block_knight_1` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` | — | `data/maps/calledan.json:1449` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 70,72 | `block_knight_2` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` | — | `data/maps/calledan.json:1450` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 80,72 | `block_knight_3` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 `ashcloak_slain` | — | `data/maps/calledan.json:1451` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_archer.webp`

## calledan.block_priest_0

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `square_foes` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 적 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 70,69 | `block_priest_0` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` | — | `data/maps/calledan.json:1453` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 81,69 | `block_priest_1` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 `house_kept_freed` | — | `data/maps/calledan.json:1454` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## calledan.block_mage_0

**황혼 물든 마법사** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 황혼 물든 마법사 |
| 영어 이름 | Dusk-Stained Mage |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `square_foes` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 적 |
| 전투 능력 | [황혼 물든 마법사](../08_Combat_and_Character_Database/monsters.md#dusk_mage) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 69,68 | `block_mage_0` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) | — | `data/maps/calledan.json:1455` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 82,68 | `block_mage_1` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) | — | `data/maps/calledan.json:1456` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | 축제 광장 | 75,73 | `block_mage_2` | 적 | `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`) | — | `data/maps/calledan.json:1457` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

## calledan.gate_shade_0

**늘어진 그림자** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늘어진 그림자 |
| 영어 이름 | Long Shadow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_lamp` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [늘어진 그림자](../08_Combat_and_Character_Database/monsters.md#long_shadow) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 125,69 | `gate_shade_0` | 중립 | 꺼짐(`gate_open`) | — | `data/maps/calledan.json:1467` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 127,74 | `gate_shade_1` | 중립 | 꺼짐(`gate_open`) | — | `data/maps/calledan.json:1468` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 138,74 | `gate_shade_2` | 중립 | 꺼짐(`gate_open`) | — | `data/maps/calledan.json:1469` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 141,69 | `gate_shade_3` | 중립 | 꺼짐(`gate_open`) | — | `data/maps/calledan.json:1470` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## calledan.gate_brother_0

**저녁의 집 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_gate` |
| 맵 | [왕도 칼레단](../02_World_and_Maps/calledan.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 138,60 | `gate_brother_0` | 중립 | 꺼짐(`act3_with_house`) | — | `data/maps/calledan.json:1472` |
| [왕도 칼레단](../02_World_and_Maps/calledan.md) | (이름 없는 구역 `lamp_front`) > 해시계탑 정문 광장 | 140,60 | `gate_brother_1` | 중립 | 꺼짐(`act3_with_house`) | — | `data/maps/calledan.json:1473` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## gnomon.chapel_brother_0

**저녁의 수사** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 수사 |
| 영어 이름 | Brother of Evening |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gn_chapel` |
| 맵 | [해시계탑](../02_World_and_Maps/gnomon.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `chapel`) > 4층 — 종 없는 예배당 | 144,9 | `chapel_brother_0` | 중립 | `bruna_voice_embraced` | — | `data/maps/gnomon.json:632` |
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `chapel`) > 4층 — 종 없는 예배당 | 150,9 | `chapel_brother_1` | 중립 | `bruna_voice_embraced` | — | `data/maps/gnomon.json:642` |
| [해시계탑](../02_World_and_Maps/gnomon.md) | (이름 없는 구역 `chapel`) > 4층 — 종 없는 예배당 | 152,10 | `chapel_brother_2` | 중립 | `bruna_voice_embraced` | — | `data/maps/gnomon.json:652` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`

## house_of_evening.cloister_warden_0

**경비 수사** — 6명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 경비 수사 |
| 영어 이름 | Warden Brother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제](../08_Combat_and_Character_Database/monsters.md#priest), [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 83,114 | `cloister_warden_0` | 중립 | 꺼짐(`house_wardens_away`) | — | `data/maps/house_of_evening.json:433` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 99,84 | `cloister_warden_1` | 중립 | 꺼짐(`house_wardens_away`) | — | `data/maps/house_of_evening.json:434` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 80,116 | `cloister_brother_0` | 중립 | 항상 | — | `data/maps/house_of_evening.json:435` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 86,116 | `cloister_brother_1` | 중립 | 항상 | — | `data/maps/house_of_evening.json:436` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 78,70 | `praying_warden_0` | 중립 | `house_wardens_away` | — | `data/maps/house_of_evening.json:475` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 83,70 | `praying_warden_1` | 중립 | `house_wardens_away` | — | `data/maps/house_of_evening.json:476` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/dried_pilgrim.webp`, `res://assets/actors/monsters/coffin_bearer.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## house_of_evening.shelter_brother_0

**저녁의 집 수사** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 79,38 | `shelter_brother_0` | 중립 | 항상 | — | `data/maps/house_of_evening.json:437` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 85,38 | `shelter_brother_1` | 중립 | 항상 | — | `data/maps/house_of_evening.json:438` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 104,49 | `shelter_brother_2` | 중립 | 항상 | — | `data/maps/house_of_evening.json:439` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 92,31 | `shelter_brother_3` | 중립 | 항상 | — | `data/maps/house_of_evening.json:440` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## house_of_evening.long_shadow_0

**늘어진 그림자** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 늘어진 그림자 |
| 영어 이름 | Long Shadow |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [늘어진 그림자](../08_Combat_and_Character_Database/monsters.md#long_shadow) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 73,30 | `long_shadow_0` | 중립 | 꺼짐(`evening_lamp_broken`) | — | `data/maps/house_of_evening.json:441` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 91,17 | `long_shadow_1` | 중립 | 꺼짐(`evening_lamp_broken`) | — | `data/maps/house_of_evening.json:442` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 지하 쉼터 | 91,45 | `long_shadow_2` | 중립 | 꺼짐(`evening_lamp_broken`) | — | `data/maps/house_of_evening.json:443` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## house_of_evening.gardener

**정원지기 수사**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 정원지기 수사 |
| 영어 이름 | Gardener Brother |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_lay` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- > 새 맵: `amber_garden` — 작은 40×40. 꿈의 정원 그대로. 공중에 멈춘 꽃잎(이동을 막지 않는 장식), 가운데 돌 의자, 둘레에 정원지기 석상 여섯(돌 골렘 — 평소 장식). 전투 구역 `garden`(거부 시). `docs/story/02_act2.md:314`
- 등장: 베스페론(인간 위저드 왕 — 이 장면에선 전투 불가 환영에 가까운 실체: 거부 시 사라짐), 정원지기 석상×6(돌 골렘 바탕 '정원 수호자' CR 4) `docs/story/02_act2.md:321`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 굳은 꽃 정원 | 50,70 | `gardener` | 중립 | 항상 | — | `data/maps/house_of_evening.json:465` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## house_of_evening.novice_0

**어린 수련자**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 어린 수련자 |
| 영어 이름 | Young Novice |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house_lay` — 공동체 저녁의 집 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 예배당 > (이름 없는 구역 `chapel`) | 71,70 | `novice_0` | 중립 | 항상 | — | `data/maps/house_of_evening.json:467` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

#### 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_house_of_evening_9` | 꺼짐(`house_truth_seen`) · 저녁의 집 본원 | 어린 수련자: 쉼터 문은 왜 밖에서 잠가?<br>의심하는 수련자 유트: 안에서는 아무도 안 잠가 달라고 해서 그렇대. |

## house_of_evening.pilgrim_0

**병든 순례자** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 병든 순례자 |
| 영어 이름 | Ailing Pilgrim |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `pilgrims` — 공동체 순례자들 |
| 맵 | [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 70,128 | `pilgrim_0` | 중립 | 항상 | — | `data/maps/house_of_evening.json:469` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 76,131 | `pilgrim_1` | 중립 | 항상 | — | `data/maps/house_of_evening.json:470` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 66,134 | `pilgrim_4` | 중립 | 항상 | — | `data/maps/house_of_evening.json:473` |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 순례자 들 | 104,133 | `pilgrim_5` | 중립 | 항상 | — | `data/maps/house_of_evening.json:474` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## noonhold.abbot_guard_0

**한낮의 파수 수사** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 한낮의 파수 수사 |
| 영어 이름 | Noon Warden |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_abbot` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 파수 수사](../08_Combat_and_Character_Database/monsters.md#noon_warden) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 171,32 | `abbot_guard_0` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | — | `data/maps/noonhold.json:271` |
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 177,32 | `abbot_guard_1` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | — | `data/maps/noonhold.json:272` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## noonhold.abbot_guard_2

**한낮의 수사**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 한낮의 수사 |
| 영어 이름 | Brother of the Noon |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `noon_abbot` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [한낮의 수사](../08_Combat_and_Character_Database/monsters.md#noon_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 정오의 방 > 정오의 방 | 168,37 | `abbot_guard_2` | 중립 | 꺼짐(`nh_harun_down`) 그리고 꺼짐(`nh_monks_told`) | — | `data/maps/noonhold.json:273` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## noonhold.gorge_ash_3

**재가 되라고 말하던 이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 재가 되라고 말하던 이 |
| 영어 이름 | The One Who Preached the Ash |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `nh_ash` |
| 맵 | [한낮 수도원](../02_World_and_Maps/noonhold.md) |
| 처음 태도 | 적 |
| 전투 능력 | [광신도 지도자](../08_Combat_and_Character_Database/monsters.md#cultist_fanatic) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 없애는 법(플레이어가 쫓는 목표):** 1막엔 "저녁의 집이 고친다", 2막엔 "닻을 끊으면 사라진다", 3막엔 "해가 지면 사라진다 — 단, 해가 질 때 낙인자는 통로가 된다". 진짜 답: 해가 질 때 **누구의 손에도 잡히지 않으면** 낙인은 재가 되어 떨어진다. `docs/story/00_overview.md:127`
- · E2 · **잿빛 새벽** (의식 파괴·왕국 소멸) · `act3_gnomon_shattered` · 해시계탑을 부숴 해를 강제로 떨어뜨림. 경계 안 모두가 한꺼번에 15년을 받는다 — 에셀모어는 재가 된다. 변경은 확실히 살아남는다. 가장 '안전하고' 가장 차가운 결말 · `docs/story/00_overview.md:275`
- · E2 · **잿빛 새벽** · `act3_gnomon_shattered` · 해를 강제로 떨어뜨린다. 에셀모어는 재가 되고 변경은 확실히 산다. · `docs/story/03_act3.md:295`
- 조사 `fallen_sunshard`: 지혜(지각) DC 14 — 성공 `unlock: ["has_dawn_shard"]`, `items: ["dawn_shard"]` 「유리 같은 흙 속에, 손바닥만 한 조각 하나가 아직 숨 쉬듯 깜빡인다. 집어 들자 손등의 반원이 그것을 알아본다.」 / "In the glassy soil, a palm-sized shard still blinks like breathing. When you pick it up, the half-circle on your hand recognises it." 실패 「조각들은 손대자마자 재가 된다.」(재시도 불가 — 마로크에게서 받을 수 있음) `docs/story/02_act2.md:113`
- 핵심 문장: (E1) "해가 진다. 15년 만에. 하늘이 보라에서 남색으로, 남색에서 검정으로. 그리고 별." / (E5) "해가 진다 — 천천히. 아주 천천히. 멈춰 있던 모든 사람에게 저녁 하나만큼의 시간을 남기며." / (E2) "굳어 있던 축제 인파가… 재가 된다." `docs/story/03_act3.md:262`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [한낮 수도원](../02_World_and_Maps/noonhold.md) | 마른 폭포 협곡 | 17,66 | `gorge_ash_3` | 적 | 항상 | — | `data/maps/noonhold.json:300` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/grave_keeper.webp`

## olune_sanctum.court_priest_0

**일어선 사제** — 6명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 일어선 사제 |
| 영어 이름 | Risen Priest |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `os_cloister` |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 처음 태도 | 적 |
| 전투 능력 | [호박 망령](../08_Combat_and_Character_Database/monsters.md#amber_wraith) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 35,38 | `court_priest_0` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:816` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 38,39 | `court_priest_1` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:826` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 43,39 | `court_priest_2` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:836` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 34,41 | `court_priest_3` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:846` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 38,42 | `court_priest_4` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:856` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | (이름 없는 구역 `cloister`) | 43,42 | `court_priest_5` | 적 | 꺼짐(`os_priests_rest`) | — | `data/maps/olune_sanctum.json:866` |

겉모습: 인형 설정 `{"accent": "#c8a868", "accent2": "#8a5a2a", "outfit_parts": ["stole"], "tunic": "#7d6a4a"}` · 그림 `res://assets/actors/monsters/wraith.webp`

## olune_sanctum.belfry_priest_0

**일어선 사제** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 일어선 사제 |
| 영어 이름 | Risen Priest |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `os_belfry` |
| 맵 | [올루네 사원](../02_World_and_Maps/olune_sanctum.md) |
| 처음 태도 | 적 |
| 전투 능력 | [호박 망령](../08_Combat_and_Character_Database/monsters.md#amber_wraith) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 종루 > 종루 | 160,6 | `belfry_priest_0` | 적 | 항상 | — | `data/maps/olune_sanctum.json:644` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 종루 > 종루 | 163,8 | `belfry_priest_1` | 적 | 항상 | — | `data/maps/olune_sanctum.json:653` |
| [올루네 사원](../02_World_and_Maps/olune_sanctum.md) | 종루 > 종루 | 168,6 | `belfry_priest_2` | 적 | 항상 | — | `data/maps/olune_sanctum.json:662` |

겉모습: 인형 설정 `{"accent": "#c8a868", "accent2": "#8a5a2a", "outfit_parts": ["stole"], "tunic": "#7d6a4a"}` · 그림 `res://assets/actors/monsters/wraith.webp`

## seventh_gate.square_wraith_4

**성문 밑에서 굶던 이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 성문 밑에서 굶던 이 |
| 영어 이름 | The One Who Starved Below the Gate |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `gate_dead` |
| 맵 | [일곱째 관문](../02_World_and_Maps/seventh_gate.md) |
| 처음 태도 | 적 |
| 전투 능력 | [구울](../08_Combat_and_Character_Database/monsters.md#ghoul) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- · 1 · 물 밑의 종 `sq_bell_below` · 종골 · 탐험·퍼즐·보스 · 밤마다 물 밑에서 울리는 종 · 물가의 젖은 시체 · 촌장 · 종을 깨뜨림 / 바로 세워 장례를 치름 / 인양꾼에게 팖 · 마을의 두 상태, 3막 종소리 · 종추 망치 / 저녁 종 목걸이 / 금과 상점 · `docs/content_expansion/DESIGN.md:66`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [일곱째 관문](../02_World_and_Maps/seventh_gate.md) | 일곱째 관문 광장 | 32,60 | `square_wraith_4` | 적 | 꺼짐(`seventh_anchor_cut`) | — | `data/maps/seventh_gate.json:795` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`

## tithe_cells.gaoler

**졸린 간수**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 졸린 간수 |
| 영어 이름 | Drowsy Gaoler |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_gaol` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | (이름 없는 구역 `cell_row`) > 초소 지하 | 20,8 | `gaoler` | 적 | 항상 | — | `data/maps/tithe_cells.json:23` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "head": {"color": "#4a4238", "shape": "hood"}, "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## tithe_cells.collector_a

**수금꾼** — 2명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 수금꾼 |
| 영어 이름 | Collector |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_guard` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 수금꾼의 방 > 초소 지하 | 32,7 | `collector_a` | 적 | 항상 | — | `data/maps/tithe_cells.json:32` |
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 수금꾼의 방 > 초소 지하 | 35,10 | `collector_b` | 적 | 항상 | — | `data/maps/tithe_cells.json:41` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## tithe_cells.carter

**짐꾼**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 짐꾼 |
| 영어 이름 | Carter |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_oil` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 기름 창고 > 초소 지하 | 30,18 | `carter` | 적 | 항상 | — | `data/maps/tithe_cells.json:50` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "hair": "#2a2420", "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## tithe_cells.lookout

**다락의 쇠뇌잡이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 다락의 쇠뇌잡이 |
| 영어 이름 | Loft Crossbowman |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_oil` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [산적](../08_Combat_and_Character_Database/monsters.md#bandit) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 기름 창고 > 초소 지하 | 42,18 | `lookout` | 적 | `tc_tis_joined` | — | `data/maps/tithe_cells.json:59` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## tithe_cells.foreman

**수금꾼 조장**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 수금꾼 조장 |
| 영어 이름 | Head Collector |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `tc_oil` |
| 맵 | [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) |
| 처음 태도 | 적 |
| 전투 능력 | [수금꾼](../08_Combat_and_Character_Database/monsters.md#tithe_collector) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 원하는 것:** 이 일을 끝내고 쉬기(양조장 '하루 끝'). **필요한 것:** 신이 없어도 자신이 사람들에게 해 온 일에 의미가 있었다고 믿기. `docs/story/companions.md:299`
- 대사제 브루나**(`bruna_voice_embraced` + 떠남): 해시계탑 4층에서 적으로 선다. [설득 18 / `bruna_told_brewery`면 "양조장 이름이 뭐였지?" 선택지로 15] → 그가 종을 떨어뜨린다: "…하루 끝. 하루 끝이었어요." → 전투 없이 물러남(`bruna_silenced_bell` 아님 — 플래그 없이 퇴장, 결말 '저녁의 사제' 변형: 끝내 사제복을 벗는다) `docs/story/companions.md:355`
- · **양조장** · E1·E1b·E2 + `bruna_rang_bell`(또는 `bruna_goddess_released`) · 사제복을 벗는다. 양조장 이름은 '하루 끝'. 장례 의뢰가 오면 투덜대며 간다. 쓴 술은 장례식 날만 판다. · `docs/story/companions.md:360`
- · **새 아버지** · E5 + `bruna_mantle_taken` · 끝맺음의 새 신이 된다. 원하지 않았던 자리. 첫 기적은 헤다의 꿈에 나타나 양조장 열쇠를 넘겨주는 것. · `docs/story/companions.md:361`
- E1·E1b: 토르방 "아버지로 늙어 감"(리네가 살아남으면) 또는 "관문지기의 죽음", 이렌 "별을 보는 죽음", 브루나 "양조장". `docs/story/00_overview.md:282`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [초소 지하 감방](../02_World_and_Maps/tithe_cells.md) | 기름 창고 > 초소 지하 | 36,18 | `foreman` | 적 | 항상 | — | `data/maps/tithe_cells.json:69` |

겉모습: 인형 설정 `{"accent": "#b8903a", "armor": "leather", "head": {"color": "#7a3a2a", "shape": "hood"}, "outfit_parts": ["scarf"], "tunic": "#6a5a3a"}` · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## vartan_march.refugee_0

**피난민** — 8명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 피난민 |
| 영어 이름 | Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `refugees` — 공동체 물방앗간 사람들 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 66,92 | `refugee_0` | 중립 | 항상 | — | `data/maps/vartan_march.json:338` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 74,93 | `refugee_1` | 중립 | 항상 | — | `data/maps/vartan_march.json:339` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 57,90 | `refugee_2` | 중립 | 항상 | — | `data/maps/vartan_march.json:340` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 80,95 | `refugee_3` | 중립 | 항상 | — | `data/maps/vartan_march.json:341` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 62,108 | `refugee_4` | 중립 | 항상 | — | `data/maps/vartan_march.json:342` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 88,88 | `refugee_5` | 중립 | 항상 | — | `data/maps/vartan_march.json:343` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 53,86 | `refugee_6` | 중립 | 항상 | — | `data/maps/vartan_march.json:344` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 피난민 캠프 | 77,112 | `refugee_7` | 중립 | 항상 | — | `data/maps/vartan_march.json:345` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

#### 길에서 나누는 말

| id | 조건 | 원문 |
|---|---|---|
| `gossip_vartan_march_2` | 꺼짐(`act1_refugees_saved`) · 바르탄 영지 | 피난민: 명단에 이름이 두 번 적힌 사람도 있대.<br>피난민: 그럼 두 번 가?<br>피난민: 밥은 한 번 주고. |
| `gossip_vartan_march_3` | `heard_house_rumor` · 바르탄 영지 | 피난민: 저녁의 집에 다녀온 사람을 봤어?<br>피난민: 다녀올 사람은 많이 봤지. |

## vartan_march.house_monk

**저녁의 집 수사**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `house` — 공동체 저녁의 집 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 저녁의 집 출장소 | 28,73 | `house_monk` | 중립 | 항상 | — | `data/maps/vartan_march.json:357` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | 저녁의 집 회랑 | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | chapel | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | abbess_hall | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |
| [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md) | dormitory | 손님이 아니시군요. 여긴 쉬는 분들의 집이에요 — 나가 주세요. |

## vartan_march.manor_guard_0

**영지 경비** — 6명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 영지 경비 |
| 영어 이름 | Estate Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan_manor` — 공동체 바르탄 저택 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | — | 65,48 | `manor_guard_0` | 중립 | 항상 | — | `data/maps/vartan_march.json:358` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | — | 71,48 | `manor_guard_1` | 중립 | 항상 | — | `data/maps/vartan_march.json:359` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 | 53,42 | `manor_guard_2` | 중립 | 항상 | — | `data/maps/vartan_march.json:360` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 | 84,30 | `manor_guard_3` | 중립 | 항상 | — | `data/maps/vartan_march.json:361` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 | 76,18 | `manor_guard_4` | 중립 | 항상 | — | `data/maps/vartan_march.json:362` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 본채 > 바르탄 장원 | 64,34 | `manor_guard_5` | 중립 | 항상 | — | `data/maps/vartan_march.json:363` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

#### 출입 제한 구역의 경고(같은 세력 공용)

| 맵 | 구역 | 원문 |
|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 장원 | 거기 서! 장원은 손님 아니면 못 들어온다. 당장 나가. |

## vartan_march.chained_greyear_0

**사슬에 묶인 회색귀** — 3명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 사슬에 묶인 회색귀 |
| 영어 이름 | Chained Greyear |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `greyears` — 공동체 회색귀 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [고블린 졸개](../08_Combat_and_Character_Database/monsters.md#goblin_minion) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 광산 | 102,22 | `chained_greyear_0` | 중립 | `goblins_sold` | — | `data/maps/vartan_march.json:374` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 광산 | 100,21 | `chained_greyear_1` | 중립 | `goblins_sold` | — | `data/maps/vartan_march.json:384` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 바르탄 광산 | 101,20 | `chained_greyear_2` | 중립 | `goblins_sold` | — | `data/maps/vartan_march.json:394` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/goblin.webp`

## vartan_march.tithe_monk_0

**저녁의 집 수사**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 저녁의 집 수사 |
| 영어 이름 | Brother of the House |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan` |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [사제 시종](../08_Combat_and_Character_Database/monsters.md#priest_acolyte) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 113,92 | `tithe_monk_0` | 중립 | 꺼짐(`iren_withdrew`) 그리고 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | — | `data/maps/vartan_march.json:416` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/coffin_bearer.webp`

## vartan_march.tithe_guard_0

**영지 경비** — 4명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 영지 경비 |
| 영어 이름 | Estate Guard |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `vartan` |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [영지 경비](../08_Combat_and_Character_Database/monsters.md#vartan_guard) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 105,90 | `tithe_guard_0` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | — | `data/maps/vartan_march.json:426` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 105,98 | `tithe_guard_1` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | — | `data/maps/vartan_march.json:435` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 111,89 | `tithe_guard_2` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | — | `data/maps/vartan_march.json:444` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 111,100 | `tithe_guard_3` | 중립 | 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`) | — | `data/maps/vartan_march.json:453` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/steel_hill_guard.webp`

## vartan_march.bound_refugee_0

**묶인 피난민** — 12명

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 묶인 피난민 |
| 영어 이름 | Bound Refugee |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `bound_refugees` — 공동체 물방앗간 사람들 |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 중립 |
| 전투 능력 | [평민](../08_Combat_and_Character_Database/monsters.md#commoner) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 119,87 | `bound_refugee_0` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:462` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 120,88 | `bound_refugee_1` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:472` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 119,89 | `bound_refugee_2` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:482` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 121,90 | `bound_refugee_3` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:492` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 119,92 | `bound_refugee_4` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:502` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 120,93 | `bound_refugee_5` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:512` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 121,95 | `bound_refugee_6` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:522` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 119,96 | `bound_refugee_7` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:532` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 120,98 | `bound_refugee_8` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:542` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 119,99 | `bound_refugee_9` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:552` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 121,100 | `bound_refugee_10` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:562` |
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | (이름 없는 구역 `tithe_gate`) | 120,101 | `bound_refugee_11` | 중립 | 꺼짐(`act1_refugees_given`) | — | `data/maps/vartan_march.json:572` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/raider_cutthroat.webp`

## vartan_march.amber_wraith_2

**돌아오지 못한 말몰이**

| 항목 | 내용 |
|---|---|
| 게임 화면 이름 | 돌아오지 못한 말몰이 |
| 영어 이름 | The Drover Who Never Came Back |
| 상태 | **구현 완료** |
| 한 사람으로 묶은 근거 | 맵·이름·대화·세력이 같음 |
| 소속(세력) | `amber_dead` |
| 맵 | [바르탄 영지](../02_World_and_Maps/vartan_march.md) |
| 처음 태도 | 적 |
| 전투 능력 | [구울](../08_Combat_and_Character_Database/monsters.md#ghoul) 수치 |
| 대화 | 불가(말 걸기 대화가 없음) |
| 거래 | 없음 |
| 죽을 수 있는가 | 생물로 배치되어 공격할 수 있다(중립이면 범죄로 처리 — `scripts/rules/law.gd`). 죽음을 기억하는 깃발은 없다. |
| 관련 퀘스트 | 없음 |
| 실행 확인 | 맵 짓기 확인 |

**기획 문서의 설정** (구현과 다를 수 있다 — 원문 인용)

- 이세른이 없으면(떠났다가 돌아오지 않았거나 [3-08]에서 닻이 됨): 마렌만 있다 — "그 사람이 올 줄 알았는데." 마렌은 내려간다(`maren_freed` 없음 — 결말 슬라이드 기본값). `docs/story/03_act3.md:200`
- · `act3_sun_set_free` + `seventh_anchor_cut` · 일곱째 관문 마을은 다른 곳보다 먼저 깨어 있었다. 그들은 해가 지는 밤, 관문을 활짝 열고 등을 켰다. 카스 엘스의 무덤은 관문 탑 아래에 있다. 마로크가 매일 그 앞까지 갔다가, 이제는 돌아오지 않고 머문다. · The Seventh Gate village woke earlier than the rest. On the night the sun set, they threw the gate wide and lit lamps. Kas Els lies buried beneath the gate tower. Marok used to climb to him and come back down; now he stays. · `docs/story/03_act3.md:329`

**놓인 자리와 등장 조건**

| 맵 | 장소 | 칸 | 배치 id | 태도 | 등장 조건 | 대화 | 원본 |
|---|---|---|---|---|---|---|---|
| [바르탄 영지](../02_World_and_Maps/vartan_march.md) | 버려진 초소 | 135,53 | `amber_wraith_2` | 적 | 항상 | — | `data/maps/vartan_march.json:583` |

겉모습: 몬스터·클래스 기본 인형 · 그림 `res://assets/actors/monsters/ghoul.webp`
