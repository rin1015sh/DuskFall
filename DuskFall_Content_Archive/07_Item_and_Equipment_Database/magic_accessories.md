# 마법 장신구(머리·망토·장갑·장화·목걸이·반지)

177개. 설명은 게임 카드에 실제로 보이는 줄(엔진 출력)이고, 「분위기 글」은 데이터의 flavor 원문이다. 얻는 곳의 시체·품 내용은 엔진이 굴린 실제 결과다(맵과 인물 이름으로 정해져 매번 같다).

### ring_of_protection

**보호의 반지** / Ring of Protection — 희귀 반지 · 구현 완료

- 설명: 방어도 +1 / 내성 +1
- 값 4000 gp · 무게 0.0 kg
- 얻는 곳: 대화 [ff_jost/gift](../04_Dialogue_Database/ff_jost.md#node-gift) · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#748(x=576,y=1104,48px)` · 원본 `data/content/items.json:409`

### cloak_of_protection

**보호의 망토** / Cloak of Protection — 고급 망토 · 구현 완료

- 설명: 방어도 +1 / 내성 +1
- 값 400 gp · 무게 0.45 kg
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 물체·상자 `lost_pack`; [언덕길](../02_World_and_Maps/ember_road.md): 물체·상자 `den_hoard` · 상점 무작위 진열 후보(캠프 보급관, 느린 해 여관 물건, 이름 없는 가게, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#171(x=528,y=240,48px)` · 원본 `data/content/items.json:428`

### headband_of_intellect

**지능의 머리띠** / Headband of Intellect — 고급 머리 · 구현 완료

- 설명: 지능 19
- 값 400 gp · 무게 0.1 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#523(x=528,y=768,48px)` · 원본 `data/content/items.json:447`

### bracers_of_defense

**방어의 팔찌** / Bracers of Defense — 희귀 hands · 구현 완료

- 설명: 방어도 +2 (갑옷·방패 없을 때)
- 값 4000 gp · 무게 0.45 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#133(x=240,y=192,48px)` · 원본 `data/content/items.json:467`

### gauntlets_of_creeping_shade

**스며드는 그늘의 건틀릿** / Gauntlets of Creeping Shade — 고급 hands · 구현 완료

- 설명: 근력 내성 +1 / 무기 명중: 1d4 사령 피해 추가
- 데이터 메모: 무기로 맞히면 사령 1d4 추가. 근력 내성 +1.
- 값 110 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 이름 있는 전리품 — 영지 경비 `tithe_guard_0` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#423(x=336,y=624,48px)` · 원본 `data/content/items.json:11785`

### gauntlets_of_the_haunting_dark

**따라붙는 어둠의 건틀릿** / Gauntlets of the Haunting Dark — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 무기 명중: 1d4 사령 피해 추가 / 행동 — 어둠의 저주: 12칸 안 적 하나: 3턴 동안 가려진 곳에 들어가거나 거기서 턴을 시작하면 사령 2d8. (짧은 휴식마다)
- 데이터 메모: 무기로 맞히면 사령 1d4 추가. 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#426(x=480,y=624,48px)` · 원본 `data/content/items.json:11819`

### gloves_of_weakening_blows

**기운 빼는 주먹 장갑** / Gloves of Weakening Blows — 고급 hands · 구현 완료

- 설명: 손재주 +1 / 무기 명중: 매력 내성 DC 11 실패 시 재앙 2턴
- 데이터 메모: 무기로 맞히면 대상이 매력 내성 DC 11, 실패하면 저주받음(명중·내성 −1d4) 2턴. 손재주 +1. 원작의 특정 표식 요구 조건은 뺐다.
- 값 90 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#466(x=864,y=672,48px)` · 원본 `data/content/items.json:11855`

### gloves_of_quiet_fingers

**조용한 손끝 장갑** / Gloves of Quiet Fingers — 고급 hands · 구현 완료

- 설명: 손재주 유리
- 데이터 메모: 손재주 판정 유리.
- 값 60 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `den_egg_cache`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#442(x=1248,y=624,48px)` · 원본 `data/content/items.json:11890`

### gloves_of_the_bramble_archer

**가시덤불 사수의 장갑** / Gloves of the Bramble Archer — 고급 hands · 구현 완료

- 설명: 주문: 가시 세례 (짧은 휴식마다 1회)
- 데이터 메모: 가시 세례(1레벨) 시전, 짧은 휴식마다 1회.
- 값 90 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 이름 있는 전리품 — 고블린 두목 `hollow_boss`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#447(x=1488,y=624,48px)` · 원본 `data/content/items.json:11920`

### lockrapper_gloves

**자물쇠 두드리는 장갑** / Lockrapper Gloves — 고급 hands · 구현 완료

- 설명: 손재주 +1 / 주문: 노크 (긴 휴식마다 1회)
- 데이터 메모: 개방(2레벨) 시전, 긴 휴식마다 1회. 손재주 +1.
- 값 90 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#598(x=1056,y=864,48px)` · 원본 `data/content/items.json:11946`

### cracked_ember_gloves

**금 간 잉걸불 장갑** / Cracked Ember Gloves — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 무기 명중: 1d4 화염 피해 추가 / 무기 명중: (맨손) 1d4 사령 피해 추가 / 맨손 명중: 건강 내성 DC 13 실패 시 출혈 2턴
- 데이터 메모: 무기로 맞히면 화염 1d4 추가, 맨손 공격은 사령 1d4 추가. 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#297(x=432,y=432,48px)` · 원본 `data/content/items.json:11974`

### gloves_of_searing_fists

**그을린 주먹 장갑** / Gloves of Searing Fists — 희귀 hands · 구현 완료

- 설명: 주문: 작열 광선 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 화염 피해 추가
- 데이터 메모: 작열 광선 시전(원작은 3레벨로 올려 시전), 긴 휴식마다 1회. 맨손 공격 화염 1d4 추가.
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#443(x=1296,y=624,48px)` · 원본 `data/content/items.json:12034`

### gloves_of_steadfast_will

**꺾이지 않는 의지의 장갑** / Gloves of Steadfast Will — 희귀 hands · 구현 완료

- 설명: 내성 +1 / 실명·마비·중독되면 저절로 풀린다(긴 휴식마다 1회)
- 데이터 메모: 모든 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#444(x=1344,y=624,48px)` · 원본 `data/content/items.json:12067`

### gloves_of_the_black_wing

**검은 날개의 장갑** / Gloves of the Black Wing — 희귀 hands · 구현 완료

- 설명: 주문: 소환수 찾기 (짧은 휴식마다 1회)
- 데이터 메모: 소환수 찾기 시전, 짧은 휴식마다 1회(원작은 부리로 실명시키는 까마귀 소환 — 소환수 찾기로 옮김).
- 값 160 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#445(x=1392,y=624,48px)` · 원본 `data/content/items.json:12116`

### gloves_of_the_radiant_fist

**빛나는 주먹 장갑** / Gloves of the Radiant Fist — 희귀 hands · 구현 완료

- 설명: 주문: 유도 화살 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 광휘 피해 추가
- 데이터 메모: 유도 화살 시전(원작은 4레벨로 올려 시전), 긴 휴식마다 1회. 맨손 공격 광휘 1d4 추가.
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#455(x=336,y=672,48px)` · 원본 `data/content/items.json:12141`

### gloves_of_dread_grip

**두려움 쥔 장갑** / Gloves of Dread Grip — 희귀 hands · 구현 완료

- 설명: 주문: 공포 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 역장 피해 추가
- 데이터 메모: 공포 시전(3레벨), 긴 휴식마다 1회. 맨손 공격 역장 1d4 추가.
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#438(x=1056,y=624,48px)` · 원본 `data/content/items.json:12174`

### frostknuckle_wraps

**서리 주먹 감개** / Frostknuckle Wraps — 희귀 hands · 구현 완료

- 설명: 주문: 얼음 칼 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 냉기 피해 추가
- 데이터 메모: 얼음 칼날 시전(원작은 3레벨로 올려 시전), 긴 휴식마다 1회. 맨손 공격 냉기 1d4 추가.
- 값 450 gp · 무게 0.5 kg
- 얻는 곳: 대화 [ff_mup/found](../04_Dialogue_Database/ff_mup.md#node-found) · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#410(x=1248,y=576,48px)` · 원본 `data/content/items.json:12207`

### gloves_of_the_wary_stalker

**경계하는 추적자의 장갑** / Gloves of the Wary Stalker — 희귀 hands · 구현 완료

- 설명: 이니셔티브 +1 / 근접 암습에 역장 1d4 추가
- 데이터 메모: 이니셔티브 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 400 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#465(x=816,y=672,48px)` · 원본 `data/content/items.json:12240`

### thunderclap_wraps

**천둥 손바닥 감개** / Thunderclap Wraps — 희귀 hands · 구현 완료

- 설명: 주문: 천둥파 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 천둥 피해 추가
- 데이터 메모: 천둥파 시전(원작은 3레벨로 올려 시전), 긴 휴식마다 1회. 맨손 공격 천둥 1d4 추가.
- 값 450 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1076(x=960,y=1584,48px)` · 원본 `data/content/items.json:12282`

### gloves_of_the_sure_hand

**확실한 손 장갑** / Gloves of the Sure Hand — 희귀 hands · 구현 완료

- 설명: 손재주 +1 / 명중 +1
- 데이터 메모: 모든 명중 +1. 손재주 +1.
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#462(x=672,y=672,48px)` · 원본 `data/content/items.json:12315`

### gloves_of_the_wandering_minstrel

**떠돌이 악사의 장갑** / Gloves of the Wandering Minstrel — 희귀 hands · 구현 완료

- 설명: 방어도 +1 / 바드의 격려 횟수 +1
- 데이터 메모: AC +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 정해진 상자 `river_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#464(x=768,y=672,48px)` · 원본 `data/content/items.json:12343`

### gloves_of_the_strangler

**교살자의 장갑** / Gloves of the Strangler — 매우 희귀 hands · 구현 완료

- 설명: 명중 +1 / 행동 — 그림자 올가미: 곁의 인간형: 근력 내성 실패 시 2턴 동안 목이 졸린다(이동·음성 불가, 턴마다 타격 1d6). (짧은 휴식마다)
- 데이터 메모: 모든 명중 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 540 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#461(x=624,y=672,48px)` · 원본 `data/content/items.json:12372`

### gauntlet_of_the_iron_decree

**강철 칙령의 건틀릿** / Gauntlet of the Iron Decree — 매우 희귀 hands · 구현 완료

- 설명: 주문 내성 DC +1 / 주문: 명령 (긴 휴식마다 1회) / 무기 명중: (맨손) 1d4 역장 피해 추가
- 데이터 메모: 명령 시전(원작은 3레벨로 올려 시전), 긴 휴식마다 1회. 주문 내성 DC +1. 맨손 공격 역장 1d4 추가.
- 값 300 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 등불 간수 `upper_a` — 조건: 꺼짐(`lg_riot`) 그리고 꺼짐(`lg_gate_up`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#422(x=288,y=624,48px)` · 원본 `data/content/items.json:12400`

### gauntlets_of_titan_grip

**거인 악력의 건틀릿** / Gauntlets of Titan Grip — 매우 희귀 hands · 구현 완료

- 설명: 근력 23 / 근력 내성 +1
- 데이터 메모: 근력이 23 미만이면 23이 된다. 근력 내성 +1.
- 값 540 gp · 무게 0.5 kg
- 얻는 곳: [거인의 돌계단](../02_World_and_Maps/giant_stair.md): 정해진 상자 `nest_hoard` · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#429(x=624,y=624,48px)` · 원본 `data/content/items.json:12441`

### gloves_of_the_deft_hand

**날랜 손의 장갑** / Gloves of the Deft Hand — 매우 희귀 hands · 구현 완료

- 설명: 민첩 18 / 명중 +1
- 데이터 메모: 민첩이 18 미만이면 18이 된다. 모든 명중 +1.
- 값 300 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#450(x=96,y=672,48px)` · 원본 `data/content/items.json:12470`

### gloves_of_the_infernal_dusk

**지옥 황혼의 장갑** / Gloves of the Infernal Dusk — 매우 희귀 hands · 구현 완료

- 설명: 주문 내성 DC +1 / 근력 내성 +1 / 주문 명중 +1 / 주문: 작열 광선 (짧은 휴식마다 1회) / 무기 명중: 1d6 화염 피해 추가 / 무기 명중: (맨손) 1d6 사령 피해 추가 / 맨손 명중: 건강 내성 DC 15 실패 시 출혈 2턴
- 데이터 메모: 무기로 맞히면 화염 1d6 추가, 맨손 공격은 사령 1d6 추가. 주문 명중 +1, 주문 내성 DC +1. 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 540 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#452(x=192,y=672,48px)` · 원본 `data/content/items.json:12498`

### gloves_of_the_spirit_fist

**혼 주먹 장갑** / Gloves of the Spirit Fist — 전설 hands · 구현 완료

- 설명: 건강 +2 (최대 20) / 무기 명중: (맨손) 1d10 역장 피해 추가 / 맨손 명중(턴당 1회): 체력이 절반 이하면 10 회복, 아니면 다음 턴까지 명중·내성 +5
- 데이터 메모: 건강 +2(상한 20). 맨손 공격 역장 1d10 추가. 턴당 1회 맨손 적중 시 회복·기세는 저절로 고른다.
- 값 960 gp · 무게 0.5 kg
- 얻는 곳: 대화 [trial_end/got_gloves_of_the_spirit_fist](../04_Dialogue_Database/trial_end.md#node-got_gloves_of_the_spirit_fist)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#459(x=528,y=672,48px)` · 원본 `data/content/items.json:12575`

### gauntlets_of_the_fallen_oath

**버린 맹세의 건틀릿** / Gauntlets of the Fallen Oath — 희귀 hands · 구현 완료

- 설명: 명중 +1 / 근력 내성 +1 / 주문: 상처 유발 (긴 휴식마다 1회)
- 데이터 메모: 모든 명중 +1. 상처 유발 시전(원작은 4레벨로 올려 시전), 긴 휴식마다 1회. 근력 내성 +1.
- 값 800 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#425(x=432,y=624,48px)` · 원본 `data/content/items.json:12665`

### forgotten_masterwork_gauntlets

**잊힌 명장의 건틀릿** / Forgotten Masterwork Gauntlets — 희귀 hands · 구현 완료

- 설명: 명중 +1 / 근력 내성 +1
- 데이터 메모: 모든 명중 +1. 근력 내성 +1.
- 값 300 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 재망토 복수조 `hunt_avenger_0` — 조건: `ashcloak_slain`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#400(x=768,y=576,48px)` · 원본 `data/content/items.json:12703`

### gauntlets_of_the_battle_captain

**전투 대장의 건틀릿** / Gauntlets of the Battle Captain — 매우 희귀 hands · 구현 완료

- 설명: 명중 +1 / 내 무기 액션·전투 기술의 내성에 상대가 불리
- 데이터 메모: 모든 명중 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 1600 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#424(x=384,y=624,48px)` · 원본 `data/content/items.json:12735`

### gauntlets_of_the_old_masters

**옛 장인들의 건틀릿** / Gauntlets of the Old Masters — 매우 희귀 hands · 구현 완료

- 설명: 무기 명중·피해 +2 / 근력 내성 +1
- 데이터 메모: 무기 명중·피해 +2. 근력 내성 +1.
- 값 570 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#427(x=528,y=624,48px)` · 원본 `data/content/items.json:12771`

### hands_of_returning_breath

**숨 돌려주는 손** / Hands of Returning Breath — 매우 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 주문: 생환 (긴 휴식마다 1회) / 치유한 동료는 다음 턴까지 베기·관통·타격 저항 / 되살린 동료에게 죽음 방비
- 데이터 메모: 소생 시전(3레벨), 긴 휴식마다 1회. 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 570 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [해시계탑](../02_World_and_Maps/gnomon.md): 정해진 상자 `gal_crate`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#516(x=192,y=768,48px)` · 원본 `data/content/items.json:12802`

### boots_of_the_acid_wader

**산성 늪 장화** / Boots of the Acid Wader — 고급 feet · 구현 완료

- 설명: 산 저항 / 특수: 산성 걸음
- 데이터 메모: 산성 저항. 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.55 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [종골](../02_World_and_Maps/drowned_bells.md): 이름 있는 전리품 — 물에 묻힌 종장이 하겐 `hagen_rote` — 조건: 꺼짐(`db_hagen_done`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#122(x=1248,y=144,48px)` · 원본 `data/content/items.json:12888`

### tumblers_slippers

**곡예꾼의 덧신** / Tumbler's Slippers — 희귀 feet · 구현 완료

- 설명: 곡예 +1 / 민첩 내성 유리
- 데이터 메모: 민첩 내성 유리. 곡예 +1.
- 값 35 gp · 무게 0.55 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 정해진 상자 `roof_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1091(x=144,y=1632,48px)` · 원본 `data/content/items.json:12915`

### sidestep_shoes

**비켜 딛는 신** / Sidestep Shoes — 희귀 feet · 구현 완료

- 설명: 방어도 +1 / 곡예 +1
- 데이터 메모: AC +1. 곡예 +1.
- 값 95 gp · 무게 0.55 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 재망토 복수조 `rr_ashcloak_0` — 조건: 꺼짐(`house_kept_freed`) 그리고 `ashcloak_slain` 그리고 꺼짐(`seen_ashcloak_hunt`) 그리고 꺼짐(`marok_forgave`) 그리고 꺼짐(`rr_house_done`) 그리고 꺼짐(`rr_hounds_done`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#805(x=240,y=1200,48px)` · 원본 `data/content/items.json:12948`

### boots_of_the_folded_step

**접힌 걸음 장화** / Boots of the Folded Step — 희귀 feet · 구현 완료

- 설명: 주문: 차원문 (긴 휴식마다 1회)
- 데이터 메모: 차원문 시전(4레벨), 긴 휴식마다 1회.
- 값 190 gp · 무게 0.55 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 점등인 카일렌 모르 `lamplighter`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#126(x=1440,y=144,48px)` · 원본 `data/content/items.json:12971`

### springheel_shoes

**용수철 굽 신** / Springheel Shoes — 희귀 feet · 구현 완료

- 설명: 곡예 +1 / 점프 거리 +1칸
- 데이터 메모: 도약 거리 +1칸(1.5m). 곡예 +1.
- 값 35 gp · 무게 0.55 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1022(x=1440,y=1488,48px)` · 원본 `data/content/items.json:12997`

### boots_of_the_bone_leaper

**뼈가시 도약 장화** / Boots of the Bone Leaper — 매우 희귀 feet · 구현 완료

- 설명: 점프 거리 +1칸 / 갑옷·방패가 없으면 AC·모든 내성 +1 / 행동 — 거친 도약: 4칸 안 적에게 뛰어들어 민첩 내성, 실패하면 넘어뜨린다(턴당 1회).
- 데이터 메모: 도약 거리 +1칸(1.5m). 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.55 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#123(x=1296,y=144,48px)` · 원본 `data/content/items.json:13025`

### crumbling_nightstriders

**바스러지는 밤걸음 장화** / Crumbling Nightstriders — 희귀 feet · 구현 완료

- 설명: 휘감김 면역 / 특수: 미끄러지지 않는 걸음 / 주문: 안개 걸음 (짧은 휴식마다 1회)
- 데이터 메모: 안개 걸음 시전, 짧은 휴식마다 1회. 옭아매기 면역. 원작 희귀도는 '이야기' 아이템이라 rare로 둠. 조건부 효과는 equip 데이터(2026-12-25).
- 값 360 gp · 무게 0.55 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#305(x=816,y=432,48px)` · 원본 `data/content/items.json:13069`

### greaves_of_the_long_march

**긴 행군의 정강이받이** / Greaves of the Long March — 희귀 feet · 구현 완료

- 설명: 운동 +1 / 이동 속도 +2칸
- 데이터 메모: 활보 상시: 속도 +2칸(3m). 운동 +1.
- 값 640 gp · 무게 2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 정해진 상자 `ashcloak_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#488(x=384,y=720,48px)` · 원본 `data/content/items.json:13102`

### boots_of_the_unbound_stride

**묶이지 않는 걸음의 장화** / Boots of the Unbound Stride — 매우 희귀 feet · 구현 완료

- 설명: 이동 속도 +2칸 / 민첩 내성 +1 / 마비, 속박 면역 / 특수: 험지 무시
- 데이터 메모: 자유 이동·활보 상시: 마비·속박 면역, 속도 +2칸(3m). 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 1300 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#129(x=48,y=192,48px)` · 원본 `data/content/items.json:13131`

### boots_of_the_mind_wind

**마음 바람의 장화** / Boots of the Mind Wind — 매우 희귀 feet · 구현 완료

- 설명: 민첩 내성 +1 / 주문: 비행 (긴 휴식마다 1회) / 아스트란이 비행을 쓰면 다음 근접 명중에 정신 1d4
- 데이터 메모: 비행 시전(3레벨), 긴 휴식마다 1회. 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 450 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#128(x=0,y=192,48px)` · 원본 `data/content/items.json:13171`

### gloves_of_the_steady_draw

**흔들림 없는 시위 장갑** / Gloves of the Steady Draw — 고급 hands · 구현 완료

- 설명: 무기 숙련: 장궁, 단궁 / 무기 명중: (원거리) 2 관통 피해 추가
- 데이터 메모: 장궁·단궁 숙련. 원거리 무기 공격 피해 +2(관통으로 둠 — 원작은 무기 피해 종류).
- 값 60 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [언덕길](../02_World_and_Maps/ember_road.md): 정해진 상자 `ledge_lookout_kit`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#460(x=576,y=672,48px)` · 원본 `data/content/items.json:13231`

### gloves_of_the_sworn_guard

**맹세한 수호자의 장갑** / Gloves of the Sworn Guard — 고급 hands · 구현 완료

- 설명: 근력 내성 +1 / 신성한 권능(서약)을 쓰면 3턴 영웅심
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 110 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#463(x=720,y=672,48px)` · 원본 `data/content/items.json:13264`

### gloves_of_the_cornered_beast

**몰린 짐승의 장갑** / Gloves of the Cornered Beast — 고급 hands · 구현 완료

- 설명: 근력 내성 +1 / 적 둘 이상과 붙어 있으면 근접 공격 유리
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 110 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#449(x=48,y=672,48px)` · 원본 `data/content/items.json:13312`

### gloves_of_the_mending_shield

**감싸는 치유의 장갑** / Gloves of the Mending Shield — 고급 hands · 구현 완료

- 설명: 근력 내성 +1 / 다른 생물을 치유하면 그 생물이 2턴 동안 베기·관통·타격 저항
- 분위기 글: 할다의 앞치마 끈을 풀어 감은 장갑. '밀가루 묻어도 돼.'
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 110 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「물방앗간 보급」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#453(x=240,y=672,48px)` · 원본 `data/content/items.json:13355`

### gloves_of_pale_glow

**희미한 빛의 장갑** / Gloves of Pale Glow — 고급 hands · 구현 완료

- 설명: 근력 내성 +1 / 광휘 피해를 주면 빛나는 구 2턴
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 110 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 정해진 상자 `ledge_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#441(x=1200,y=624,48px)` · 원본 `data/content/items.json:13413`

### gloves_of_the_hapless_pickpocket

**재수 없는 소매치기의 장갑** / Gloves of the Hapless Pickpocket — 고급 hands · 구현 완료

- 설명: 손재주 +2 / 훔칠 때마다 숯이 하나 생긴다. 스무 개가 모이면…
- 데이터 메모: 손재주 +2. 조건부 효과는 equip 데이터(2026-12-25).
- 값 1 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#451(x=144,y=672,48px)` · 원본 `data/content/items.json:13464`

### gloves_of_the_mind_fortress

**마음 요새의 장갑** / Gloves of the Mind Fortress — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 매혹·공포를 걸면 2턴 동안 명중·내성 +1d4
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#454(x=288,y=672,48px)` · 원본 `data/content/items.json:13520`

### gloves_of_crater_wounds

**패인 상처의 장갑** / Gloves of Crater Wounds — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 치명타 시 역장 1d6 추가
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#437(x=1008,y=624,48px)` · 원본 `data/content/items.json:13584`

### gloves_of_the_reckless_caster

**무모한 시전자의 장갑** / Gloves of the Reckless Caster — 희귀 hands · 구현 완료

- 설명: 주문 명중 +1 / 특수: 맞붙은 시전
- 데이터 메모: 주문 명중 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#456(x=384,y=672,48px)` · 원본 `data/content/items.json:13629`

### gloves_of_the_shadow_swap

**그림자 맞바꿈 장갑** / Gloves of the Shadow Swap — 희귀 hands · 구현 완료

- 설명: 손재주 +1 / 던지기 명중 +1, 맞은 적이 민첩 내성 DC 13 실패 시 나와 자리를 바꾼다
- 데이터 메모: 손재주 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#457(x=432,y=672,48px)` · 원본 `data/content/items.json:13659`

### gloves_of_the_spellblade

**주문검사의 장갑** / Gloves of the Spellblade — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 무기를 쓰는 주문으로 맞히면 비전 예리함 2턴
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [옛 천문관](../02_World_and_Maps/old_observatory.md): 정해진 상자 `calc_office_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#458(x=480,y=672,48px)` · 원본 `data/content/items.json:13715`

### gloves_of_heavy_knuckles

**무거운 주먹 장갑** / Gloves of Heavy Knuckles — 희귀 hands · 구현 완료

- 설명: 무기 명중: (맨손) 2 타격 피해 추가 / 맨손 명중 +1
- 데이터 메모: 맨손 공격 타격 피해 +2. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#439(x=1104,y=624,48px)` · 원본 `data/content/items.json:13767`

### gloves_of_the_clockwork_hand

**태엽 손 장갑** / Gloves of the Clockwork Hand — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 행동 — 회로 접속: 3턴 동안 구조물처럼: 무기 명중 유리, 번개 저항, 중독·매혹·공포 면역. (짧은 휴식마다)
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 290 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#448(x=0,y=672,48px)` · 원본 `data/content/items.json:13807`

### gloves_of_little_hands

**작은 손의 장갑** / Gloves of Little Hands — 희귀 hands · 구현 완료

- 설명: 손재주 +1 / 하플링·노움이 끼면 민첩 +2, 드워프는 +1
- 데이터 메모: 손재주 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#440(x=1152,y=624,48px)` · 원본 `data/content/items.json:13836`

### gloves_of_the_blade_adept

**검술 숙련자의 장갑** / Gloves of the Blade Adept — 희귀 hands · 구현 완료

- 설명: 무기 숙련: 소검, 장검, 대검 / 근접 명중 +1
- 데이터 메모: 소검·장검·대검 숙련. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#446(x=1440,y=624,48px)` · 원본 `data/content/items.json:13874`

### bracers_of_the_unseen_grip

**보이지 않는 손아귀 팔찌** / Bracers of the Unseen Grip — 매우 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 마법사의 손을 보너스 행동으로 쓴다 / 행동 — 보이지 않는 손아귀: 12칸 안 적: 근력 내성(주문 DC) 실패 시 4칸 내던지고 넘어뜨린다. (짧은 휴식마다)
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 540 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#134(x=288,y=192,48px)` · 원본 `data/content/items.json:13913`

### plain_steel_gauntlets

**수수한 강철 건틀릿** / Plain Steel Gauntlets — 일반 hands · 구현 완료

- 설명: 근력 내성 +1
- 데이터 메모: 근력 내성 +1. (원작의 같은 효과 금속 장갑 3종을 하나로)
- 값 40 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#688(x=768,y=1008,48px)` · 원본 `data/content/items.json:13953`

### gauntlets_of_the_surging_aim

**솟구치는 겨냥의 건틀릿** / Gauntlets of the Surging Aim — 희귀 hands · 구현 완료

- 설명: 근력 내성 +1 / 행동 연타를 쓰면 그 턴 명중 +1d4
- 데이터 메모: 근력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 300 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#428(x=576,y=624,48px)` · 원본 `data/content/items.json:13979`

### boots_of_drifting_descent

**사뿐한 낙하의 장화** / Boots of Drifting Descent — 고급 feet · 구현 완료

- 설명: 주문: 깃털 낙하 (마음대로)
- 데이터 메모: 깃털 낙하를 슬롯 없이 마음대로.
- 값 70 gp · 무게 0.55 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 이름 있는 전리품 — 벼랑의 푸른 어미 `wyvern_mother` — 조건: 꺼짐(`nh_bait_set`) 그리고 꺼짐(`nh_wyvern_left`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#121(x=1200,y=144,48px)` · 원본 `data/content/items.json:14031`

### boots_of_the_haughty_stride

**거만한 걸음의 장화** / Boots of the Haughty Stride — 고급 feet · 구현 완료

- 설명: 매력 내성 +1 / 매력 능력 판정 +1
- 데이터 메모: 매력 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 100 gp · 무게 0.55 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#127(x=1488,y=144,48px)` · 원본 `data/content/items.json:14055`

### hurling_shoes

**던지는 신발** / Hurling Shoes — 희귀 feet · 구현 완료

- 설명: 민첩 내성 +1 / 행동 — 신발 던지기: 6칸 안 적: 민첩 내성 실패 시 정신 2d4. 신발은 돌아온다.
- 데이터 메모: 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 35 gp · 무게 0.55 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#551(x=336,y=816,48px)` · 원본 `data/content/items.json:14087`

### boots_of_the_veiled_step

**가려진 걸음의 장화** / Boots of the Veiled Step — 희귀 feet · 구현 완료

- 설명: 민첩 내성 +1 / 주문: 안개 걸음 (짧은 휴식마다 1회) — 가려진 곳에서만
- 데이터 메모: 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#130(x=96,y=192,48px)` · 원본 `data/content/items.json:14116`

### plain_steel_sabatons

**수수한 강철 쇠신** / Plain Steel Sabatons — 일반 feet · 구현 완료

- 설명: 운동 +1
- 데이터 메모: 운동 +1. (원작의 같은 효과 금속 장화 여러 종을 하나로)
- 값 30 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#689(x=816,y=1008,48px)` · 원본 `data/content/items.json:14152`

### boots_of_the_elemental_surge

**원소 쇄도의 장화** / Boots of the Elemental Surge — 고급 feet · 구현 완료

- 설명: 운동 +1 / 주문으로 원소 피해를 주면 추진력 2턴(턴당 1회)
- 데이터 메모: 운동 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 90 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#124(x=1344,y=144,48px)` · 원본 `data/content/items.json:14173`

### boots_of_the_focused_march

**집중 행군의 장화** / Boots of the Focused March — 고급 feet · 구현 완료

- 설명: 운동 +1 / 집중 주문을 쓰면 추진력 2턴 / 집중하는 동안 넘어지거나 밀려나지 않는다
- 데이터 메모: 운동 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 90 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#125(x=1392,y=144,48px)` · 원본 `data/content/items.json:14224`

### sparkstep_sabatons

**불꽃 튀는 걸음 쇠신** / Sparkstep Sabatons — 희귀 feet · 구현 완료

- 설명: 운동 +1 / 질주하면 번개 충전 3턴
- 데이터 메모: 운동 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#831(x=1488,y=1200,48px)` · 원본 `data/content/items.json:14282`

### forgotten_masterwork_greaves

**잊힌 명장의 정강이받이** / Forgotten Masterwork Greaves — 희귀 feet · 구현 완료

- 설명: 운동 +1
- 데이터 메모: 운동 +1.
- 값 240 gp · 무게 2 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 조합 가게, 조합 가게(지분 가진 이), 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#401(x=816,y=576,48px)` · 원본 `data/content/items.json:14322`

### boots_of_the_vital_current

**생기 흐름의 장화** / Boots of the Vital Current — 희귀 feet · 구현 완료

- 설명: 운동 +1 / 집중 주문을 쓰면 임시 체력 8
- 데이터 메모: 운동 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [일곱째 관문](../02_World_and_Maps/seventh_gate.md): 정해진 상자 `wall_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#131(x=144,y=192,48px)` · 원본 `data/content/items.json:14343`

### dulled_band_of_thought

**무뎌진 사색의 머리띠** / Dulled Band of Thought — 고급 머리 · 구현 완료

- 설명: 지능 17
- 분위기 글: 쉼터에 누운 이가 벗어 둔 머리띠. 명부에는 '깨면 돌려줄 것'이라고 적혀 있다.
- 데이터 메모: 지능을 17로 만든다(원래 더 높으면 효과 없음).
- 값 250 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「저녁의 집 물품」 특별 물건(신뢰 60↑)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#339(x=912,y=480,48px)` · 원본 `data/content/items.json:14386`

### gravebone_crown

**무덤뼈 관** / Gravebone Crown — 희귀 머리 · 구현 완료

- 설명: 주문: 망자 조종 (긴 휴식마다 1회) / 4칸 안 아군 언데드가 베기·관통·타격 저항
- 분위기 글: 전 원장의 관. 아무도 쓰지 않으려 했다.
- 데이터 메모: 긴 휴식마다 1회 시체 되살리기(3레벨). 조건부 효과는 equip 데이터(2026-12-25).
- 값 240 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「저녁의 집 물품」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#475(x=1296,y=672,48px)` · 원본 `data/content/items.json:14412`

### searing_circlet

**작열의 관** / Searing Circlet — 희귀 머리 · 구현 완료

- 설명: 주문: 작열 광선 (긴 휴식마다 1회)
- 데이터 메모: 긴 휴식마다 1회 작열 광선(2레벨).
- 값 300 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#782(x=672,y=1152,48px)` · 원본 `data/content/items.json:14461`

### keen_scholars_cap

**예리한 학자의 모자** / Keen Scholar's Cap — 희귀 머리 · 구현 완료

- 설명: 주문 내성 DC +1 / 이니셔티브 +1
- 데이터 메모: 주문 내성 DC +1, 이니셔티브 +1.
- 값 60 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [옛 천문관](../02_World_and_Maps/old_observatory.md): 이름 있는 전리품 — 황혼 물든 마법사 `stacks_mage_0`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#571(x=1296,y=816,48px)` · 원본 `data/content/items.json:14486`

### cowl_of_the_silent_knife

**소리 없는 칼날의 두건** / Cowl of the Silent Knife — 매우 희귀 머리 · 구현 완료

- 설명: 이니셔티브 +2 / 암시야 2칸 / 주문: 투명체 감지 (짧은 휴식마다 1회)
- 분위기 글: '이건 안 파는 건데.' 하면서 값을 부른다.
- 데이터 메모: 짧은 휴식마다 1회 투명체 보기(2레벨). 암시야 3m(2칸), 이니셔티브 +2.
- 값 450 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「이름 없는 가게」 특별 물건(신뢰 60↑)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#294(x=288,y=432,48px)` · 원본 `data/content/items.json:14517`

### diadem_of_majesty

**위엄의 관** / Diadem of Majesty — 매우 희귀 머리 · 구현 완료

- 설명: 매력 +2 (최대 22)
- 데이터 메모: 매력 +2(BG3 상한 22). 조건부 효과는 equip 데이터(2026-12-25).
- 값 410 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 정원](../02_World_and_Maps/amber_garden.md): 정해진 상자 `last_room_box`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#324(x=192,y=480,48px)` · 원본 `data/content/items.json:14557`

### emberdark_helm

**잿불 어둠 투구** / Emberdark Helm — 매우 희귀 머리 · 구현 완료

- 설명: 주문에 대한 내성 +2 / 실명 면역 / 암시야 8칸 / 특수: 치명타 면역 / 특수: 마법 어둠 투시 / 행동 — 잿불 노려봄: 12칸 안 적: 지혜 내성(DC 15) 실패 시 2턴 동안 불타고 겁에 질린다. (짧은 휴식마다)
- 데이터 메모: 암시야 12m(8칸), 실명 면역, 치명타를 맞지 않음. 조건부 효과는 equip 데이터(2026-12-25).
- 값 570 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#370(x=864,y=528,48px)` · 원본 `data/content/items.json:14582`

### hood_of_spellweaving

**주문 엮기 두건** / Hood of Spellweaving — 매우 희귀 머리 · 구현 완료

- 설명: 주문 내성 DC +2 / 주문 명중 +2
- 데이터 메모: 주문 내성 DC +2, 주문 명중 +2.
- 값 1450 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 황혼 물든 마법사 `obs_mage_0` — 조건: 꺼짐(`observatory_calmed`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#546(x=96,y=816,48px)` · 원본 `data/content/items.json:14620`

### silver_tongue_hat

**은빛 혀의 모자** / Silver-Tongue Hat — 매우 희귀 머리 · 구현 완료

- 설명: 설득 유리 / 기만 유리
- 데이터 메모: 설득·기만 판정에 이점.
- 값 450 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 정해진 상자 `alley_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#808(x=384,y=1200,48px)` · 원본 `data/content/items.json:14651`

### mask_of_inner_sight

**속마음을 보는 가면** / Mask of Inner Sight — 매우 희귀 머리 · 구현 완료

- 설명: 지각 +2 / 명중 +2 / 이니셔티브 +2 / 주문: 생각 탐지 (짧은 휴식마다 1회)
- 데이터 메모: 짧은 휴식마다 1회 생각 탐지(2레벨). 명중 +2, 이니셔티브 +2, 지각 판정 +2.
- 값 1300 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#617(x=432,y=912,48px)` · 원본 `data/content/items.json:14690`

### helm_of_free_will

**자유 의지의 투구** / Helm of Free Will — 고급 머리 · 구현 완료

- 설명: 지혜 내성 숙련 / 경갑 숙련이 없으면 벌칙
- 데이터 메모: 지혜 내성 숙련. 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 정해진 상자 `gallery_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#533(x=1008,y=768,48px)` · 원본 `data/content/items.json:14730`

### clockwork_sentinel_helm

**태엽 파수꾼 투구** / Clockwork Sentinel Helm — 희귀 머리 · 구현 완료

- 설명: 건강 내성 유리 / 실명 면역 / 암시야 8칸 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성에 이점, 암시야 12m(8칸), 실명 면역. 조건부 효과는 equip 데이터(2026-12-25).
- 값 300 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#172(x=576,y=240,48px)` · 원본 `data/content/items.json:14755`

### horned_helm_of_dread

**공포의 뿔 투구** / Horned Helm of Dread — 매우 희귀 머리 · 구현 완료

- 설명: 치명타 범위 1 (눈 19 이상) / 공포, 매혹, 광기, 최면, 웃음 발작, 매료됨 면역 / 암시야 2칸 / 이미 암시야가 있으면 10칸까지 본다 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 치명타 눈 −1, 공포 면역, 암시야 3m(2칸). 조건부 효과는 equip 데이터(2026-12-25).
- 값 1600 gp · 무게 2.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#547(x=144,y=816,48px)` · 원본 `data/content/items.json:14791`

### helm_of_the_old_hero

**옛 영웅의 투구** / Helm of the Old Hero — 전설 머리 · 구현 완료

- 설명: 방어도 +1 / 내성 +1 / 기절 면역 / 특수: 치명타 면역 / 턴 시작마다 2 회복 / 평갑 숙련이 없으면 벌칙
- 분위기 글: 간수장이 압수품 가운데 하나만 자기 방에 두었다. 이 투구다.
- 데이터 메모: AC +1, 모든 내성 +1, 기절 면역, 치명타를 맞지 않음. 조건부 효과는 equip 데이터(2026-12-25).
- 값 760 gp · 무게 2.0 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask` — 조건: 꺼짐(`lg_gate_up`) 그리고 꺼짐(`dead_lg_bask`); [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 간수장 바스크 `bask_chase` — 조건: `lg_gate_up` 그리고 꺼짐(`lg_dealt`) 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_bask`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#535(x=1104,y=768,48px)` · 원본 `data/content/items.json:14835`

### forgefire_greathelm

**대장간 불꽃 대투구** / Forgefire Greathelm — 매우 희귀 머리 · 구현 완료

- 설명: 화염 저항 / 특수: 치명타 면역 / 주문: 사냥꾼의 표식 (긴 휴식마다 1회) / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 화염 저항, 긴 휴식마다 1회 사냥꾼의 표식, 치명타를 맞지 않음. 조건부 효과는 equip 데이터(2026-12-25).
- 값 570 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#399(x=720,y=576,48px)` · 원본 `data/content/items.json:14887`

### spellthread_cloak

**주문실 망토** / Spellthread Cloak — 매우 희귀 망토 · 구현 완료

- 설명: 주문 내성 DC +1 / 주문 명중 +1 / 원소 흡수(짧은 휴식마다 1회): 받는 원소 피해를 저절로 절반으로 줄이고 다음 근접 명중에 그 피해 1d6
- 데이터 메모: 주문 내성 DC +1, 주문 명중 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 300 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 이름 있는 전리품 — 황혼 물든 마법사 `block_mage_0` — 조건: `square_blocked` 그리고 꺼짐(`square_passed`) 그리고 꺼짐(`ashcloak_slain`) 그리고 꺼짐(`house_kept_freed`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1001(x=432,y=1488,48px)` · 원본 `data/content/items.json:14921`

### mantle_of_the_zealous_knight

**열성 기사의 망토** / Mantle of the Zealous Knight — 매우 희귀 망토 · 구현 완료

- 설명: 주문: 열성의 망토 (짧은 휴식마다 1회)
- 분위기 글: 광장에서 불타던 망토를 누가 건져 왔다.
- 데이터 메모: 짧은 휴식마다 1회 열성의 망토(3레벨).
- 값 630 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「느린 해 여관 물건」 특별 물건(신뢰 60↑)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#612(x=192,y=912,48px)` · 원본 `data/content/items.json:14981`

### padded_leather_cap

**덧댄 가죽 모자** / Padded Leather Cap — 일반 머리 · 구현 완료

- 설명: 민첩 내성 +1 / 경갑 숙련이 없으면 벌칙
- 데이터 메모: 민첩 내성 +1. (BG3 평범한 가벼운 투구 여러 종을 하나로 묶음) 조건부 효과는 equip 데이터(2026-12-25).
- 값 25 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#671(x=1488,y=960,48px)` · 원본 `data/content/items.json:15011`

### iron_half_helm

**쇠 반투구** / Iron Half Helm — 일반 머리 · 구현 완료

- 설명: 건강 내성 +1 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성 +1. (BG3 평범한 중간 투구 여러 종을 하나로 묶음) 조건부 효과는 equip 데이터(2026-12-25).
- 값 40 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#562(x=864,y=816,48px)` · 원본 `data/content/items.json:15038`

### stern_judges_mask

**엄한 심판자의 가면** / Stern Judge's Mask — 고급 머리 · 구현 완료

- 설명: 위협 +1
- 데이터 메모: 위협 판정 +1.
- 값 210 gp · 무게 0.3 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 이름 있는 전리품 — 원장 하룬 벨 `abbot_harun` — 조건: 꺼짐(`nh_harun_down`) 그리고 꺼짐(`dead_harun_vell`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1043(x=912,y=1536,48px)` · 원본 `data/content/items.json:15065`

### spined_bone_helm

**가시뼈 투구** / Spined Bone Helm — 매우 희귀 머리 · 구현 완료

- 설명: 위협 +2 / 격노하면 2칸 안 적이 지혜 내성, 실패 시 정신 2d4 / 행동 — 위협 공격: 근접 무기 공격(턴당 1회). 맞히면 지혜 내성 실패 시 2턴 공포.
- 데이터 메모: 위협 판정 +2. 조건부 효과는 equip 데이터(2026-12-25).
- 값 450 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1010(x=864,y=1488,48px)` · 원본 `data/content/items.json:15087`

### wildgrowth_hat

**야생 덩굴 모자** / Wildgrowth Hat — 매우 희귀 머리 · 구현 완료

- 설명: 자연 +1 / 야생 형상 횟수 +1
- 데이터 메모: 자연 판정 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 정원](../02_World_and_Maps/amber_garden.md): 정해진 상자 `arbor_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1139(x=912,y=1680,48px)` · 원본 `data/content/items.json:15140`

### shadowed_cowl

**그늘진 두건** / Shadowed Cowl — 고급 머리 · 구현 완료

- 설명: 민첩 내성 +1 / 가려진 동안 치명타 범위 +1 / 경갑 숙련이 없으면 벌칙
- 분위기 글: 물이 배지 않는다. 레나가 가라앉은 마을의 무늬로 짰다.
- 데이터 메모: 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「레나의 베틀 가게」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#788(x=960,y=1152,48px)` · 원본 `data/content/items.json:15171`

### helm_of_battle_focus

**전투 집중의 투구** / Helm of Battle Focus — 고급 머리 · 구현 완료

- 설명: 민첩 내성 +1 / 무기로 맞히면 비전 예리함 2턴 / 경갑 숙련이 없으면 벌칙
- 데이터 메모: 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 70 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 정해진 상자 `bridge_pack`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#532(x=960,y=768,48px)` · 원본 `data/content/items.json:15217`

### helm_of_last_breath

**마지막 숨결의 투구** / Helm of Last Breath — 매우 희귀 머리 · 구현 완료

- 설명: 민첩 내성 +1 / 체력이 절반 이하로 턴을 시작하면 보너스 행동 하나 더 / 경갑 숙련이 없으면 벌칙
- 데이터 메모: 민첩 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 360 gp · 무게 0.5 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#534(x=1056,y=768,48px)` · 원본 `data/content/items.json:15267`

### dusk_warden_helm

**황혼 파수 투구** / Dusk Warden Helm — 고급 머리 · 구현 완료

- 설명: 건강 내성 +1 / 가려진 동안 모든 내성 +1 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 115 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#342(x=1056,y=480,48px)` · 원본 `data/content/items.json:15318`

### helm_of_the_smiter

**강타자의 투구** / Helm of the Smiter — 고급 머리 · 구현 완료

- 설명: 건강 내성 +1 / 강타 주문으로 상태이상을 걸면 매력 수정치만큼 임시 체력 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 115 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#536(x=1152,y=768,48px)` · 원본 `data/content/items.json:15359`

### radiant_lancer_helm

**빛창 기사 투구** / Radiant Lancer Helm — 고급 머리 · 구현 완료

- 설명: 건강 내성 +1 / 나를 빗맞힌 적은 민첩 내성 DC 14, 실패 시 광휘 1d4 / 평갑 숙련이 없으면 벌칙
- 분위기 글: 순례자가 등불 대신 쓰고 다녔다.
- 데이터 메모: 건강 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 115 gp · 무게 1.0 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「처마 밑 보따리」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#724(x=960,y=1056,48px)` · 원본 `data/content/items.json:15407`

### cracked_emberdark_helm

**금 간 잿불 투구** / Cracked Emberdark Helm — 희귀 머리 · 구현 완료

- 설명: 건강 내성 +1 / 주문에 대한 내성 +2 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 300 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 처마 밑 보따리, 저녁의 집 물품, 레나의 베틀 가게)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#298(x=480,y=432,48px)` · 원본 `data/content/items.json:15465`

### nightfall_warden_helm

**해 진 파수 투구** / Nightfall Warden Helm — 매우 희귀 머리 · 구현 완료

- 설명: 건강 내성 +1 / 주문에 대한 내성 +1 / 가려진 동안 치명타 범위 +1 / 평갑 숙련이 없으면 벌칙
- 데이터 메모: 건강 내성 +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 1600 gp · 무게 1.0 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#645(x=240,y=960,48px)` · 원본 `data/content/items.json:15497`

### corroding_band

**부식의 띠** / Corroding Band — 고급 반지 · 구현 완료

- 설명: 무기 명중: 2 산 피해 추가
- 데이터 메모: 무기 공격이 맞으면 산성 피해 2를 더한다.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#290(x=96,y=432,48px)` · 원본 `data/content/items.json:15543`

### striders_band

**성큼걸음 반지** / Strider's Band — 고급 반지 · 구현 완료

- 설명: 이동 속도 +2칸
- 데이터 메모: 이동 속도 +3m(2칸). 성큼걸음 주문과 겹친다.
- 값 40 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [언덕길](../02_World_and_Maps/ember_road.md): 이름 있는 전리품 — 재망토 기사 `ashcloak_nw_a`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1049(x=1200,y=1536,48px)` · 원본 `data/content/items.json:15568`

### phantom_grip_ring

**유령 손 반지** / Phantom Grip Ring — 고급 반지 · 구현 완료

- 설명: 주문: 마법사의 손 (짧은 휴식마다 1회)
- 데이터 메모: 마법사의 손을 짧은 휴식마다 1회 쓴다.
- 값 65 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#679(x=336,y=1008,48px)` · 원본 `data/content/items.json:15590`

### clear_eye_ring

**맑은 눈 반지** / Clear-Eye Ring — 고급 반지 · 구현 완료

- 설명: 실명 면역
- 데이터 메모: 실명에 걸리지 않는다.
- 값 40 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 정해진 상자 `overlook_cache`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#168(x=384,y=240,48px)` · 원본 `data/content/items.json:15615`

### ring_of_rolling_thunder

**구르는 천둥 반지** / Ring of Rolling Thunder — 고급 반지 · 구현 완료

- 설명: 주문: 천둥파 (짧은 휴식마다 1회) / 내가 주는 천둥 피해 +1.0
- 데이터 메모: 천둥파(1레벨)를 짧은 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#750(x=672,y=1104,48px)` · 원본 `data/content/items.json:15639`

### ring_of_dazzling_hues

**현란한 빛깔 반지** / Ring of Dazzling Hues — 고급 반지 · 구현 완료

- 설명: 주문: 색채 분사 (짧은 휴식마다 1회)
- 데이터 메모: 색 분사(1레벨)를 짧은 휴식마다 1회.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#744(x=384,y=1104,48px)` · 원본 `data/content/items.json:15672`

### leapers_ring

**도약꾼의 반지** / Leaper's Ring — 고급 반지 · 구현 완료

- 설명: 주문: 도약 (짧은 휴식마다 1회)
- 데이터 메모: 도약(1레벨)을 짧은 휴식마다 1회.
- 값 55 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [언덕길](../02_World_and_Maps/ember_road.md): 정해진 상자 `gorge_strongbox`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#582(x=288,y=864,48px)` · 원본 `data/content/items.json:15697`

### hushstep_ring

**숨죽인 걸음 반지** / Hushstep Ring — 고급 반지 · 구현 완료

- 설명: 주문: 신출귀몰 (긴 휴식마다 1회)
- 데이터 메모: 신출귀몰을 긴 휴식마다 1회.
- 값 70 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#555(x=528,y=816,48px)` · 원본 `data/content/items.json:15723`

### gloomsteel_ring

**그늘쇠 반지** / Gloomsteel Ring — 고급 반지 · 구현 완료

- 설명: 주문: 그늘 칼날 (짧은 휴식마다 1회)
- 데이터 메모: 그늘 칼날(2레벨)을 짧은 휴식마다 1회.
- 값 105 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#436(x=960,y=624,48px)` · 원본 `data/content/items.json:15748`

### dusk_sight_ring

**땅거미 눈 반지** / Dusk-Sight Ring — 고급 반지 · 구현 완료

- 설명: 암시야 8칸
- 데이터 메모: 어둠 속에서 12m(8칸)까지 본다.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#341(x=1008,y=480,48px)` · 원본 `data/content/items.json:15773`

### stormguard_ring

**폭풍막이 반지** / Stormguard Ring — 고급 반지 · 구현 완료

- 설명: 번개 저항 / 감전 면역
- 데이터 메모: 번개 피해 저항. 조건부 효과는 equip 데이터(2026-12-25).
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1047(x=1104,y=1536,48px)` · 원본 `data/content/items.json:15794`

### ring_of_the_vanishing_thief

**사라지는 도둑의 반지** / Ring of the Vanishing Thief — 희귀 반지 · 구현 완료

- 설명: 주문: 투명화 (긴 휴식마다 1회)
- 분위기 글: 전 주인은 이걸 끼고 나가서 아직 안 돌아왔다. 그게 자랑이라고 한다.
- 데이터 메모: 투명화(2레벨)를 긴 휴식마다 1회.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「이름 없는 가게」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#752(x=768,y=1104,48px)` · 원본 `data/content/items.json:15820`

### flickering_ring

**깜박이는 반지** / Flickering Ring — 희귀 반지 · 구현 완료

- 설명: 주문: 점멸 (긴 휴식마다 1회)
- 데이터 메모: 점멸(3레벨)을 긴 휴식마다 1회.
- 값 190 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [해시계탑](../02_World_and_Maps/gnomon.md): 이름 있는 전리품 — 궁정 마법사 `court_mage_0`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#394(x=480,y=576,48px)` · 원본 `data/content/items.json:15850`

### unfettered_ring

**얽매이지 않는 반지** / Unfettered Ring — 희귀 반지 · 구현 완료

- 설명: 마비, 속박 면역 / 특수: 험지 무시
- 데이터 메모: 마비·포박에 걸리지 않는다. 조건부 효과는 equip 데이터(2026-12-25).
- 값 160 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1096(x=384,y=1632,48px)` · 원본 `data/content/items.json:15876`

### antivenom_band

**해독의 띠** / Antivenom Band — 희귀 반지 · 구현 완료

- 설명: 독 저항
- 데이터 메모: 독 피해 저항.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#62(x=1440,y=48,48px)` · 원본 `data/content/items.json:15903`

### warding_loop_ring

**수호 고리 반지** / Warding Loop Ring — 희귀 반지 · 구현 완료

- 설명: 방어도 +1 / 내성 +1
- 데이터 메모: AC +1, 모든 내성 +1.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 정해진 상자 `watch_locker`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1121(x=48,y=1680,48px)` · 원본 `data/content/items.json:15926`

### ring_of_keen_insight

**꿰뚫는 눈치의 반지** / Ring of Keen Insight — 희귀 반지 · 구현 완료

- 설명: 통찰 유리
- 데이터 메모: 통찰 판정에 이점.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 정해진 상자 `sift_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#747(x=528,y=1104,48px)` · 원본 `data/content/items.json:15947`

### gamblers_ring

**노름꾼의 반지** / Gambler's Ring — 희귀 반지 · 구현 완료

- 설명: 명중 유리 / 내성 불리
- 데이터 메모: 공격 굴림에 이점, 대신 내성 굴림에 불리.
- 값 190 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [하루장터](../02_World_and_Maps/lent_market.md): 이름 있는 전리품 — 조합장 살로메 바인 `salome_sift` — 조건: `lm_sand_burned` 그리고 꺼짐(`lm_market_freed`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#418(x=96,y=624,48px)` · 원본 `data/content/items.json:15977`

### ring_of_the_wavering_form

**일렁이는 몸의 반지** / Ring of the Wavering Form — 희귀 반지 · 구현 완료

- 설명: 주문: 투명화 (긴 휴식마다 1회) / 주문: 잔상 (긴 휴식마다 1회)
- 데이터 메모: 투명화(2레벨)와 흐릿함(2레벨)을 각각 긴 휴식마다 1회.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 와이번 `field_wyvern`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#753(x=816,y=1104,48px)` · 원본 `data/content/items.json:16010`

### vowkeeper_ring

**맹세지기 반지** / Vowkeeper Ring — 희귀 반지 · 구현 완료

- 설명: 주문: 희망의 등불 (긴 휴식마다 1회)
- 데이터 메모: 희망의 등불(3레벨)을 긴 휴식마다 1회.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [해시계탑](../02_World_and_Maps/gnomon.md): 이름 있는 전리품 — 저녁의 수사 `chapel_brother_0` — 조건: `bruna_voice_embraced`; [바르탄, 먹힌 뒤](../02_World_and_Maps/vartan_swallowed.md): 정해진 상자 `vs_cradle_box`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1111(x=1104,y=1632,48px)` · 원본 `data/content/items.json:16041`

### ring_of_wild_sparks

**들불꽃 반지** / Ring of Wild Sparks — 매우 희귀 반지 · 구현 완료

- 설명: 주문 내성 DC +1 / 혼돈의 물결이 걸린 채 주문을 쓰면 야생 마법이 터진다
- 데이터 메모: 주문 내성 DC +1. 조건부 효과는 equip 데이터(2026-12-25).
- 값 140 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 이름 없는 가게, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#754(x=864,y=1104,48px)` · 원본 `data/content/items.json:16067`

### wayfarers_ring

**나그네의 반지** / Wayfarer's Ring — 고급 반지 · 구현 완료

- 설명: 자연 +1 / 생존 +1
- 데이터 메모: 자연 +1, 생존 +1.
- 값 40 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [잿개울 골짜기](../02_World_and_Maps/ashbrook_vale.md): 이름 있는 전리품 — 산적 칼잡이 `toll_boss`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1129(x=432,y=1680,48px)` · 원본 `data/content/items.json:16115`

### hagglers_ring

**흥정꾼의 반지** / Haggler's Ring — 고급 반지 · 구현 완료

- 설명: 기만 +1
- 데이터 메모: 기만 +1.
- 값 40 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [바르탄 영지](../02_World_and_Maps/vartan_march.md): 이름 있는 전리품 — 오드릭 바르탄 `odric` — 조건: 꺼짐(`act1_refugees_saved`) 그리고 꺼짐(`act1_refugees_given`) 그리고 꺼짐(`act1_odric_blackmailed`)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#507(x=1296,y=720,48px)` · 원본 `data/content/items.json:16138`

### scholars_band

**학자의 띠** / Scholar's Band — 고급 반지 · 구현 완료

- 설명: 비전 +1 / 종교 +1
- 데이터 메모: 비전 +1, 종교 +1.
- 값 40 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [왕도 칼레단](../02_World_and_Maps/calledan.md): 물체·상자 `archive_strongbox`(잠김 DC 20)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#777(x=432,y=1152,48px)` · 원본 `data/content/items.json:16160`

### ring_of_easy_charm

**붙임성의 반지** / Ring of Easy Charm — 고급 반지 · 구현 완료

- 설명: 설득 +1 / 기만 +1
- 데이터 메모: 설득 +1, 기만 +1.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#745(x=432,y=1104,48px)` · 원본 `data/content/items.json:16183`

### ring_of_quiet_pockets

**조용한 주머니 반지** / Ring of Quiet Pockets — 고급 반지 · 구현 완료

- 설명: 매력 -1 / 은신 +2 / 손재주 +2
- 데이터 메모: 은신 +2, 손재주 +2, 대신 매력 −1.
- 값 40 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 이름 없는 가게, 저녁의 집 물품, 조합 가게, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#749(x=624,y=1104,48px)` · 원본 `data/content/items.json:16205`

### ring_of_false_luster

**거짓 광택의 반지** / Ring of False Luster — 고급 반지 · 구현 완료

- 설명: 매력 내성 +1 / 지혜 내성 -1
- 데이터 메모: 매력 내성 +1, 대신 지혜 내성 −1.
- 값 45 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#746(x=480,y=1104,48px)` · 원본 `data/content/items.json:16230`

### ring_of_the_guarded_will

**지켜진 의지의 반지** / Ring of the Guarded Will — 희귀 반지 · 구현 완료

- 설명: 매혹에 대한 내성 유리
- 분위기 글: 피난민이 맡기고 간 가보. '찾으러 올 거야. 안 오면 네가 가져.'
- 데이터 메모: 매혹에 맞서는 내성에 이점.
- 값 70 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「물방앗간 보급」 특별 물건(신뢰 60↑)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#751(x=720,y=1104,48px)` · 원본 `data/content/items.json:16263`

### braggarts_pendant

**허풍쟁이 펜던트** / Braggart's Pendant — 고급 목걸이 · 구현 완료

- 설명: 공연 +1 / 위협 -1
- 데이터 메모: 공연 +1, 대신 위협 −1.
- 값 45 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#135(x=336,y=192,48px)` · 원본 `data/content/items.json:16291`

### talisman_of_rallying

**결집의 부적** / Talisman of Rallying — 고급 목걸이 · 구현 완료

- 설명: 죽음 내성 유리 / 주문: 지원 (긴 휴식마다 1회)
- 데이터 메모: 원조(2레벨)를 긴 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 65 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1068(x=576,y=1584,48px)` · 원본 `data/content/items.json:16313`

### fogstep_pendant

**안개걸음 펜던트** / Fogstep Pendant — 고급 목걸이 · 구현 완료

- 설명: 주문: 안개 걸음 (짧은 휴식마다 1회)
- 데이터 메모: 안개 걸음(2레벨)을 짧은 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#396(x=576,y=576,48px)` · 원본 `data/content/items.json:16346`

### grovewarden_amulet

**숲지기 목걸이** / Grovewarden Amulet — 고급 목걸이 · 구현 완료

- 설명: 주문: 하급 회복 (짧은 휴식마다 1회)
- 데이터 메모: 하급 회복(2레벨)을 짧은 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [언덕길](../02_World_and_Maps/ember_road.md): 이름 있는 전리품 — 다이어 울프 `den_alpha`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#499(x=912,y=720,48px)` · 원본 `data/content/items.json:16371`

### rimeshard_amulet

**서리조각 목걸이** / Rimeshard Amulet — 고급 목걸이 · 구현 완료

- 설명: 주문: 얼음 칼 (긴 휴식마다 1회)
- 데이터 메모: 얼음 칼(1레벨)을 긴 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [얼어붙은 여울](../02_World_and_Maps/frozen_ford.md): 이름 있는 전리품 — 흰 이빨 이스킬 `iskil` — 조건: 꺼짐(`dead_iskil`); [종골](../02_World_and_Maps/drowned_bells.md): 정해진 상자 `quarry_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#741(x=240,y=1104,48px)` · 원본 `data/content/items.json:16397`

### mistveil_amulet

**안개장막 목걸이** / Mistveil Amulet — 고급 목걸이 · 구현 완료

- 설명: 주문: 안개 구름 (긴 휴식마다 1회)
- 데이터 메모: 안개 구름(1레벨)을 긴 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#628(x=960,y=912,48px)` · 원본 `data/content/items.json:16423`

### firefly_locket

**반딧불 로켓** / Firefly Locket — 고급 목걸이 · 구현 완료

- 설명: 주문: 춤추는 빛 (마음대로)
- 분위기 글: 유리 안에 별이 하나 들어 있다. 마디는 '아직 덜 죽은 놈'이라고 부른다.
- 데이터 메모: 춤추는 빛을 마음대로 쓴다.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 상점 「마디의 유리 자루」 특별 물건
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#385(x=48,y=576,48px)` · 원본 `data/content/items.json:16448`

### mindspark_pendant

**생각불꽃 펜던트** / Mindspark Pendant — 고급 목걸이 · 구현 완료

- 설명: 특수: 화살 하나 더 / 주문: 마력탄 (긴 휴식마다 1회)
- 데이터 메모: 마력탄(1레벨)을 긴 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 65 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#625(x=816,y=912,48px)` · 원본 `data/content/items.json:16476`

### velvet_whisper_amulet

**벨벳 속삭임 목걸이** / Velvet Whisper Amulet — 고급 목걸이 · 구현 완료

- 설명: 주문: 인간형 매혹 (짧은 휴식마다 1회)
- 데이터 메모: 인간형 매혹(1레벨)을 짧은 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 정해진 상자 `dorm_cellar_box`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1103(x=720,y=1632,48px)` · 원본 `data/content/items.json:16506`

### pendant_of_quiet_counsel

**조용한 조언의 펜던트** / Pendant of Quiet Counsel — 고급 목걸이 · 구현 완료

- 설명: 주문: 인도 (마음대로)
- 데이터 메모: 인도를 마음대로 쓴다.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 이름 있는 전리품 — 저녁의 집 수사 `shelter_brother_0`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#678(x=288,y=1008,48px)` · 원본 `data/content/items.json:16532`

### watchful_eye_charm

**지켜보는 눈 부적** / Watchful Eye Charm — 고급 목걸이 · 구현 완료

- 설명: 주문: 선악 보호 (짧은 휴식마다 1회)
- 데이터 메모: 선악 보호(1레벨)를 짧은 휴식마다 1회.
- 값 3 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1125(x=240,y=1680,48px)` · 원본 `data/content/items.json:16556`

### amulet_of_mending_words

**치유의 단어 목걸이** / Amulet of Mending Words — 희귀 목걸이 · 구현 완료

- 설명: 주문: 치유의 단어 (긴 휴식마다 1회) / 주문: 다중 치유의 단어 (긴 휴식마다 1회)
- 데이터 메모: 치유의 단어(1레벨)과 다중 치유의 단어(3레벨)을 각각 긴 휴식마다 1회.
- 값 160 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [호박 평원](../02_World_and_Maps/amber_fields.md): 이름 있는 전리품 — 수금 수사 페넬 `fenel` — 조건: `act1_odric_blackmailed`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#58(x=1248,y=48,48px)` · 원본 `data/content/items.json:16581`

### songweaver_amulet

**노래꾼의 목걸이** / Songweaver Amulet — 희귀 목걸이 · 구현 완료

- 설명: 지혜 내성 유리 / 주문: 방어막 (긴 휴식마다 1회)
- 데이터 메모: 지혜 내성에 이점. 방어막(1레벨)을 긴 휴식마다 1회.
- 값 125 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 정해진 상자 `ringer_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#821(x=1008,y=1200,48px)` · 원본 `data/content/items.json:16612`

### murmuring_spirit_pendant

**중얼대는 넋의 펜던트** / Murmuring Spirit Pendant — 희귀 목걸이 · 구현 완료

- 설명: 주문: 파쇄 (짧은 휴식마다 1회) / 깃든 넋이 싸움마다 말을 건다 / 행동 — 넋의 숨: 기 2점을 되찾는다. 대신 지혜 내성(DC 13)에 실패하면 1턴 동안 웃음을 터뜨린다. (긴 휴식마다)
- 데이터 메모: 산산조각(2레벨)을 짧은 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 125 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#641(x=48,y=960,48px)` · 원본 `data/content/items.json:16649`

### writhing_coil_amulet

**꿈틀대는 똬리 목걸이** / Writhing Coil Amulet — 희귀 목걸이 · 구현 완료

- 설명: 주문: 검은 촉수 (긴 휴식마다 1회)
- 데이터 메모: 검은 촉수(4레벨)를 긴 휴식마다 1회.
- 값 190 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 마디의 유리 자루, 처마 밑 보따리, 저녁의 집 물품, 조합 가게(지분 가진 이))
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1147(x=1296,y=1680,48px)` · 원본 `data/content/items.json:16708`

### amulet_of_silent_echoes

**고요한 메아리 목걸이** / Amulet of Silent Echoes — 희귀 목걸이 · 구현 완료

- 설명: 주문: 망자와 대화 (긴 휴식마다 1회)
- 데이터 메모: 죽은 자와 대화(3레벨)를 긴 휴식마다 1회.
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [저녁의 집 본원](../02_World_and_Maps/house_of_evening.md): 정해진 상자 `abbess_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#59(x=1296,y=48,48px)` · 원본 `data/content/items.json:16733`

### mindreaders_pendant

**마음읽기 펜던트** / Mindreader's Pendant — 희귀 목걸이 · 구현 완료

- 설명: 주문: 생각 탐지 (긴 휴식마다 1회)
- 데이터 메모: 생각 탐지(2레벨)를 긴 휴식마다 1회.
- 값 125 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [옛 천문관](../02_World_and_Maps/old_observatory.md): 정해진 상자 `ring_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#623(x=720,y=912,48px)` · 원본 `data/content/items.json:16759`

### amulet_of_iron_vigor

**무쇠 활력의 목걸이** / Amulet of Iron Vigor — 매우 희귀 목걸이 · 구현 완료

- 설명: 건강 23 / 건강 내성 유리
- 데이터 메모: 건강을 23으로 만든다(원래 더 높으면 효과 없음). 건강 내성에 이점.
- 값 210 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#57(x=1200,y=48,48px)` · 원본 `data/content/items.json:16785`

### pious_pendant

**독실한 펜던트** / Pious Pendant — 매우 희귀 목걸이 · 구현 완료

- 설명: 주문 내성 DC +2 / 신성한 권능 횟수 +1
- 데이터 메모: 주문 내성 DC +2. 조건부 효과는 equip 데이터(2026-12-25).
- 값 65 gp · 무게 0.05 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 정해진 상자 `crypt_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#684(x=576,y=1008,48px)` · 원본 `data/content/items.json:16817`

### raven_feather_token

**까마귀 깃털 부적** / Raven Feather Token — 매우 희귀 목걸이 · 구현 완료

- 설명: 점프 거리 +1칸 / 특수: 깃털 낙하 / 주문: 비행 (긴 휴식마다 1회) / 나는 동안 이동 +1칸
- 데이터 메모: 점프 거리 +1.5m(1칸). 조건부 효과는 equip 데이터(2026-12-25).
- 값 230 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#732(x=1344,y=1056,48px)` · 원본 `data/content/items.json:16852`

### amulet_of_the_glamoured_mind

**현혹된 마음의 목걸이** / Amulet of the Glamoured Mind — 매우 희귀 목걸이 · 구현 완료

- 설명: 지능, 지혜, 매력 내성 유리
- 데이터 메모: 지능·지혜·매력 내성에 이점.
- 값 210 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#60(x=1344,y=48,48px)` · 원본 `data/content/items.json:16903`

### heartbound_amulet

**마음 묶인 목걸이** / Heartbound Amulet — 매우 희귀 목걸이 · 구현 완료

- 설명: 지혜 +1 (최대 21) / 저주 면역 / 주문: 지원 3레벨로 (긴 휴식마다 1회)
- 데이터 메모: 지혜 +1. 원조를 긴 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 140 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#525(x=624,y=768,48px)` · 원본 `data/content/items.json:16934`

### wakened_spirit_pendant

**깨어난 넋의 펜던트** / Wakened Spirit Pendant — 매우 희귀 목걸이 · 구현 완료

- 설명: 주문: 파쇄 3레벨로 (긴 휴식마다 1회) / 행동 — 깨어난 숨: 기를 1d8점 되찾는다. (긴 휴식마다)
- 데이터 메모: 산산조각을 긴 휴식마다 1회. 조건부 효과는 equip 데이터(2026-12-25).
- 값 210 gp · 무게 0.05 kg
- 얻는 곳: 정해진 곳 없음 · 상점 무작위 진열 후보(캠프 보급관, 저녁의 집 물품)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1115(x=1296,y=1632,48px)` · 원본 `data/content/items.json:16971`

### olunes_little_bell

**올루네의 작은 종** / Olune's Little Bell — 희귀 목걸이 · 구현 완료

- 설명: 지혜 내성 +1 / 주문: 성역 (긴 휴식마다 1회) / 주문: 치유의 기도 (긴 휴식마다 1회)
- 데이터 메모: 지혜 내성 +1. 성역(1레벨)·치유의 기도(2레벨)를 긴 휴식마다 1회씩. 값은 같은 희귀도 목걸이(치유의 말 목걸이 160gp) 기준. 올루네 사원 종탑의 보상.
- 값 160 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [올루네 사원](../02_World_and_Maps/olune_sanctum.md): 물체·상자 `ringer_chest`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#663(x=1104,y=960,48px)` · 원본 `data/content/items.json:25068`

### left_boot

**왼짝 장화** / Left Boot — 일반 feet · 구현 완료

- 설명: 은신 -1 / 공연 +1 / 점프 거리 +1칸
- 분위기 글: 한 짝뿐이라 걸을 때마다 몸이 기운다. 까치가 좋아한 놋쇠 버클이 달려 있다.
- 데이터 메모: 작은 퀘스트 '왼짝 장화'. 도약 +1칸, 은신 -1, 공연 +1(절뚝이는 걸음이 우습다).
- 값 8 gp · 무게 0.7 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [sq_midge/trade](../04_Dialogue_Database/sq_midge.md#node-trade); 대화 [sq_midge/ankle](../04_Dialogue_Database/sq_midge.md#node-ankle); 대화 [sq_midge/hat](../04_Dialogue_Database/sq_midge.md#node-hat); 대화 [sq_midge/coin](../04_Dialogue_Database/sq_midge.md#node-coin); 대화 [sq_midge/food](../04_Dialogue_Database/sq_midge.md#node-food); 대화 [sq_midge/scare](../04_Dialogue_Database/sq_midge.md#node-scare)
- 쓰는 곳: 장비하면 효과; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 1; 선택하면 건넴 — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 2; 선택하면 건넴 — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/again](../04_Dialogue_Database/sq_felik.md#node-again) 선택지 4; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 1; 선택하면 건넴 — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 1; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 2; 선택하면 건넴 — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 2; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 3; 선택지 조건(지니고 있어야 보임) — 대화 [sq_felik/lie](../04_Dialogue_Database/sq_felik.md#node-lie) 선택지 4
- 아이콘 `assets/icons/items.png#586(x=480,y=864,48px)` · 원본 `data/content/items.json:25126`

### evening_bell_pendant

**저녁 종 목걸이** / Evening Bell Pendant — 희귀 목걸이 · 구현 완료

- 설명: 공포 면역 / 주문: 평정심 (긴 휴식마다 1회)
- 데이터 메모: 겁먹음에 면역. 감정 진정을 긴 휴식마다 1회. 종골의 종을 바로 세운 보상.
- 값 160 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [db_pim_bell/right](../04_Dialogue_Database/db_pim_bell.md#node-right) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#376(x=1152,y=528,48px)` · 원본 `data/content/regions/drowned_bells_items.json:6`

### drowned_ring

**쉰두 번째 반지** / The Fifty-Second Ring — 고급 반지 · 구현 완료

- 설명: 통찰 +1 / 암시야 8칸
- 데이터 메모: 암시야 +8칸, 통찰 +1. 아랫마을 궤짝.
- 값 60 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [종골](../02_World_and_Maps/drowned_bells.md): 물체·상자 `street_chest`(잠김 DC 15)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#337(x=816,y=480,48px)` · 원본 `data/content/regions/drowned_bells_items.json:10`

### dam_keepers_boots

**둑지기 장화** / Dam-Keeper's Boots — 고급 feet · 구현 완료

- 설명: 운동 +2 / 근력 내성 +1
- 데이터 메모: 운동 +2, 근력 내성 +1. 촌장의 비밀을 덮어 준 값.
- 값 70 gp · 무게 0.9 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [db_oda/confess](../04_Dialogue_Database/db_oda.md#node-confess) 선택지 1; 대화 [db_oda/cover](../04_Dialogue_Database/db_oda.md#node-cover) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#308(x=960,y=432,48px)` · 원본 `data/content/regions/drowned_bells_items.json:11`

### dreaming_cap

**꿈의 갓** / The Dreaming Cap — 희귀 머리 · 구현 완료

- 설명: 지혜 내성 +1 / 정신 저항 / 주문: 수면 (짧은 휴식마다 1회)
- 데이터 메모: 지혜 내성 +1, 정신 저항. 수면을 짧은 휴식마다 1회. 어미버섯을 살려 두고 꿈 하나를 준 값.
- 값 380 gp · 무게 0.4 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [gw_mother/spare](../04_Dialogue_Database/gw_mother.md#node-spare) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#332(x=576,y=480,48px)` · 원본 `data/content/regions/greyear_warren_items.json:6`

### spore_mask

**홀씨 방독면** / The Breather's Mask — 희귀 머리 · 구현 완료

- 설명: 독 저항 / 중독 면역
- 데이터 메모: 독 저항, 중독 면역. 숨구멍 갱도 끝까지 걸어간 이의 것.
- 값 340 gp · 무게 0.5 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `gallery_chest`(잠김 DC 10)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1020(x=1344,y=1488,48px)` · 원본 `data/content/regions/greyear_warren_items.json:7`

### greyear_charm

**회색 귀 부적** / Grey Ear Charm — 고급 목걸이 · 구현 완료

- 설명: 손재주 +1 / 은신 +1
- 데이터 메모: 손재주 +1, 은신 +1. 니브가 깎던 것. 뒷면에 이빨 셋(농담).
- 값 80 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [회색귀 옛 굴](../02_World_and_Maps/greyear_warren.md): 물체·상자 `well_box`(잠김 DC 15)
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#490(x=480,y=720,48px)` · 원본 `data/content/regions/greyear_warren_items.json:8`

### grushaks_grip

**그루샥의 악수** / Grushak's Handshake — 희귀 hands · 구현 완료

- 설명: 운동 +2 / 근력 내성 +1
- 데이터 메모: 근력 내성 +1, 운동 +2. 맨손과 근접 무기 피해 +1. 새끼들을 옮겨 준 이에게 두목이 벗어 주었다.
- 값 360 gp · 무게 0.4 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [gw_grushak_well/moved](../04_Dialogue_Database/gw_grushak_well.md#node-moved) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#502(x=1056,y=720,48px)` · 원본 `data/content/regions/greyear_warren_items.json:9`

### first_hour

**첫 시간** / The First Hour — 희귀 반지 · 구현 완료

- 설명: 이니셔티브 +2 / 주문: 가속 (긴 휴식마다 1회)
- 데이터 메모: 이니셔티브 +2, 가속을 긴 휴식마다 1회. 시간 금고에서 나온 반지.
- 값 420 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lm_ring_talk/start](../04_Dialogue_Database/lm_ring_talk.md#node-start) 선택지 1
- 쓰는 곳: 장비하면 효과; 선택하면 건넴 — 대화 [lm_salome/giveback](../04_Dialogue_Database/lm_salome.md#node-giveback) 선택지 1; 선택하면 건넴 — 대화 [lm_trick/given](../04_Dialogue_Database/lm_trick.md#node-given) 선택지 1; 선택하면 건넴 — 대화 [lm_trick/gift](../04_Dialogue_Database/lm_trick.md#node-gift) 선택지 1
- 아이콘 `assets/icons/items.png#386(x=96,y=576,48px)` · 원본 `data/content/regions/lent_market_items.json:7`

### sifters_gloves

**체질꾼의 장갑** / The Sifter's Gloves — 희귀 hands · 구현 완료

- 설명: 손재주 +1 / 주문: 둔화 (긴 휴식마다 1회) / 무기 명중: 1d4 사령 피해 추가
- 데이터 메모: 무기 타격에 괴사 1d4, 손재주 +1, 감속을 긴 휴식마다 1회. 장터가 조합 손을 떠나면 베른이 준다.
- 값 260 gp · 무게 0.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lm_bern/gloves](../04_Dialogue_Database/lm_bern.md#node-gloves) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#806(x=288,y=1200,48px)` · 원본 `data/content/regions/lent_market_items.json:8`

### guild_seal

**모래시계 조합 인장** / Seal of the Hourglass Guild — 희귀 목걸이 · 구현 완료

- 설명: 설득 +2 / 기만 +2 / 주문: 인간형 포박 (긴 휴식마다 1회)
- 데이터 메모: 설득·기만 +2, 인간형 붙들기를 긴 휴식마다 1회. 조합의 지분을 받은 값.
- 값 300 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lm_salome/share](../04_Dialogue_Database/lm_salome.md#node-share) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#504(x=1152,y=720,48px)` · 원본 `data/content/regions/lent_market_items.json:9`

### slowblade_boots

**느린 칼의 장화** / Slowblade Boots — 희귀 feet · 구현 완료

- 설명: 이니셔티브 +1 / 특수: 험지 무시
- 데이터 메모: 어려운 지형(느린 시간 자리 포함)에서 느려지지 않는다, 이니셔티브 +1. 모래 투기장 상품 셋 중 하나.
- 값 300 gp · 무게 0.9 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 2
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#814(x=672,y=1200,48px)` · 원본 `data/content/regions/lent_market_items.json:12`

### houndmasters_hood

**개 부리는 이의 두건** / Houndmaster's Hood — 희귀 머리 · 구현 완료

- 설명: 지각 +2 / 공포, 매혹에 대한 내성 유리
- 데이터 메모: 지각 +2, 겁먹음·매혹 내성 유리. 모래 투기장 상품 셋 중 하나.
- 값 280 gp · 무게 0.3 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lm_berge/prize](../04_Dialogue_Database/lm_berge.md#node-prize) 선택지 3
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#549(x=240,y=816,48px)` · 원본 `data/content/regions/lent_market_items.json:13`

### gaolers_ring

**간수의 고리** / The Gaoler's Ring — 희귀 반지 · 구현 완료

- 설명: 은신 +2 / 주문: 어둠 (긴 휴식마다 1회)
- 데이터 메모: 은신 +2, 암흑을 긴 휴식마다 1회. 열쇠를 꿰던 고리를 줄인 것 — 등불을 끄는 쪽이 끼게 되었다. 셋 이상 구한 보답.
- 값 310 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1; 대화 [lg_after/vera](../04_Dialogue_Database/lg_after.md#node-vera) 선택지 1; 대화 [lg_after/three](../04_Dialogue_Database/lg_after.md#node-three) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#420(x=192,y=624,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:6`

### patched_cloak

**여섯 번 기운 망토** / The Six-Patched Cloak — 희귀 망토 · 구현 완료

- 설명: 내성 +1 / 주문: 신출귀몰 (긴 휴식마다 1회)
- 데이터 메모: 모든 내성 +1, 흔적 없이 걷기를 긴 휴식마다 1회. 여섯 사람이 제 죄수복에서 한 조각씩 뗐다. 여섯을 모두 데려온 보답.
- 값 420 gp · 무게 1.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lg_after/six2](../04_Dialogue_Database/lg_after.md#node-six2) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#675(x=144,y=1008,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:7`

### roens_verdict

**로엔의 판결문** / Judge Roen's Verdict — 매우 희귀 목걸이 · 구현 완료

- 설명: 설득 +2 / 지혜 내성 +1 / 주문: 명령 (긴 휴식마다 1회)
- 데이터 메모: 품에 지니는 판결문. 지혜 내성 +1, 설득 +2, 명령을 긴 휴식마다 1회. 왕 앞에서 읽을 수 있다.
- 값 300 gp · 무게 0.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [lg_roen/stays](../04_Dialogue_Database/lg_roen.md#node-stays) 선택지 1
- 쓰는 곳: 장비하면 효과; 선택하면 건넴 — 대화 [lg_bask/sell_full](../04_Dialogue_Database/lg_bask.md#node-sell_full) 선택지 1
- 아이콘 `assets/icons/items.png#761(x=1200,y=1104,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:8`

### condemned_hood

**사형수의 두건** / The Condemned's Hood — 희귀 머리 · 구현 완료

- 설명: 위협 +2 / 공포 면역
- 데이터 메모: 겁먹음에 면역, 위협 +2. 눈구멍이 없는 두건인데, 쓰면 보인다.
- 값 260 gp · 무게 0.4 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [빛 없는 옥](../02_World_and_Maps/lightless_gaol.md): 이름 있는 전리품 — 형리 타울 `taul_wild` — 조건: `lg_taul_wild` 그리고 `lg_gate_up` 그리고 꺼짐(`lg_held`) 그리고 꺼짐(`lg_fled`) 그리고 꺼짐(`dead_lg_taul`); 대화 [lg_taul/oath](../04_Dialogue_Database/lg_taul.md#node-oath) 선택지 1; 대화 [lg_taul/ended](../04_Dialogue_Database/lg_taul.md#node-ended) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#180(x=960,y=240,48px)` · 원본 `data/content/regions/lightless_gaol_items.json:10`

### abbots_sun_gloves

**원장의 볕 장갑** / The Abbot's Sun Gloves — 희귀 hands · 구현 완료

- 설명: 주문: 작열 광선 (긴 휴식마다 1회) / 무기 명중: 1d4 화염 피해 추가
- 데이터 메모: 무기 타격에 화염 1d4, 타오르는 광선을 긴 휴식마다 1회. 하룬과 손잡은 값.
- 값 300 gp · 무게 0.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [nh_harun/deal_yol](../04_Dialogue_Database/nh_harun.md#node-deal_yol) 선택지 1; 대화 [nh_harun/deal](../04_Dialogue_Database/nh_harun.md#node-deal) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#48(x=768,y=48,48px)` · 원본 `data/content/regions/noonhold_items.json:7`

### blue_scale_cloak

**푸른 비늘 망토** / Blue-Scale Cloak — 희귀 망토 · 구현 완료

- 설명: 방어도 +1 / 독 저항
- 데이터 메모: 독 저항, AC +1. 게르트가 벼랑의 어미 비늘로 지었다.
- 값 300 gp · 무게 1.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [nh_gert/slain](../04_Dialogue_Database/nh_gert.md#node-slain) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#113(x=816,y=144,48px)` · 원본 `data/content/regions/noonhold_items.json:8`

### wing_charm

**날개의 부적** / Charm of the Wing — 희귀 목걸이 · 구현 완료

- 설명: 근력 내성 +1 / 주문: 깃털 낙하 (짧은 휴식마다 1회)
- 데이터 메모: 깃털 낙하를 짧은 휴식마다 1회, 근력 내성 +1. 와이번이 알 곁에 두고 간 앞니.
- 값 280 gp · 무게 0.1 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [nh_wyvern/calm](../04_Dialogue_Database/nh_wyvern.md#node-calm) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1141(x=1008,y=1680,48px)` · 원본 `data/content/regions/noonhold_items.json:9`

### thousand_step_sandals

**천 계단 샌들** / Thousand-Step Sandals — 고급 feet · 구현 완료

- 설명: 운동 +1
- 데이터 메모: 이동 +1칸, 운동 +1. 헤스타가 욜 몫으로 지어 둔 것.
- 값 90 gp · 무게 0.4 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [nh_hesta/home](../04_Dialogue_Database/nh_hesta.md#node-home) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1075(x=912,y=1584,48px)` · 원본 `data/content/regions/noonhold_items.json:10`

### noon_lens

**해를 세 든 렌즈** / The Rented Sun — 희귀 목걸이 · 구현 완료

- 설명: 지각 +1 / 주문: 햇빛 (긴 휴식마다 1회)
- 데이터 메모: 햇빛(주문)을 긴 휴식마다 1회, 지각 +1. 일곱 거울을 하루의 차례대로 맞춘 상.
- 값 310 gp · 무게 0.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [한낮 수도원](../02_World_and_Maps/noonhold.md): 물체·상자 `noon_coffer`
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#650(x=480,y=960,48px)` · 원본 `data/content/regions/noonhold_items.json:11`

### star_compass

**별빛 나침반** / Starlight Compass — 희귀 목걸이 · 구현 완료

- 설명: 지각 +2 / 이니셔티브 +2 / 주문: 안개 걸음 (긴 휴식마다 1회)
- 데이터 메모: 이니셔티브 +2, 지각 +2. 안개 걸음을 긴 휴식마다 1회. 바늘은 늘 집을 가리킨다 — 누구의 집인지는 말하지 않는다.
- 값 400 gp · 무게 0.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1; 대화 [sw_ain/ashore](../04_Dialogue_Database/sw_ain.md#node-ashore) 선택지 1; 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#1031(x=336,y=1536,48px)` · 원본 `data/content/regions/starwreck_items.json:5`

### navigators_coat

**항해사의 외투** / The Navigator's Coat — 희귀 망토 · 구현 완료

- 설명: 방어도 +1 / 민첩 내성 +1 / 광휘 저항
- 데이터 메모: AC +1, 민첩 내성 +1, 광휘 저항. 스무 해 동안 떨어진 외투. 어깨에 별자리가 수놓여 있다.
- 값 440 gp · 무게 1.2 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: 대화 [sw_ain/signal](../04_Dialogue_Database/sw_ain.md#node-signal) 선택지 1; 대화 [sw_ain_camp/note](../04_Dialogue_Database/sw_ain_camp.md#node-note) 선택지 1
- 쓰는 곳: 장비하면 효과
- 아이콘 `assets/icons/items.png#644(x=192,y=960,48px)` · 원본 `data/content/regions/starwreck_items.json:6`

### starheart_shard

**별심장 조각** / Starheart Shard — 희귀 반지 · 구현 완료

- 설명: 주문 명중 +1 / 주문: 유도 화살 (짧은 휴식마다 1회)
- 데이터 메모: 주문 명중 +1, 주문 내성 DC +1. 빛의 화살을 짧은 휴식마다 1회. 아직 따뜻하다.
- 값 520 gp · 무게 0.3 kg · 상점 무작위 진열에서 빠짐(unique)
- 얻는 곳: [별배 무덤](../02_World_and_Maps/starwreck.md): 물체·상자 `starheart`; 대화 [sw_ain/isern](../04_Dialogue_Database/sw_ain.md#node-isern) 선택지 1
- 쓰는 곳: 장비하면 효과; 선택하면 건넴 — 대화 [sw_madi/greet](../04_Dialogue_Database/sw_madi.md#node-greet) 선택지 4; 선택하면 건넴 — 대화 [sw_madi/waiting](../04_Dialogue_Database/sw_madi.md#node-waiting) 선택지 1
- 아이콘 `assets/icons/items.png#1040(x=768,y=1536,48px)` · 원본 `data/content/regions/starwreck_items.json:10`
