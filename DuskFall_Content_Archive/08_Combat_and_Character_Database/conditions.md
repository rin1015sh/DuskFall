# 상태

268개. 쓰는 곳은 데이터에서 id를 찾은 수다.

| 상태 | 갈래 | 설명(원본 메모) | 쓰는 곳 | 원본 |
|---|---|---|---|---|
| 실명 (`blinded`) | srd | 시야 원뿔 0(5단계). | 아이템 14, 표면 2, 몬스터 16, 주문 5, 무기 행동 4, 상태 4 | `data/rules/conditions.json:5` |
| 매혹 (`charmed`) | srd | 매혹한 자를 공격하거나 피해·마법 효과의 대상으로 삼을 수 없다. | 아이템 6, 몬스터 31, 상태 5, 주문 5, 무기 행동 1, 클래스 3 | `data/rules/conditions.json:34` |
| 공포 (`frightened`) | srd | BG3: 움직일 수 없고, 공격·능력 판정 불리(원인이 보이든 말든). | 아이템 10, 몬스터 40, 상태 6, 무기 행동 5, 클래스 3, 주문 1 | `data/rules/conditions.json:59` |
| 행동 불능 (`incapacitated`) | srd | BG3: 행동·보너스 행동·반응·이동 불가, 집중 깨짐. | 상태 14, 주문 2 | `data/rules/conditions.json:88` |
| 투명 (`invisible`) | srd | 숨기 성공도 이 상태로 나타낸다(원문 Hide, source 'hide'). 젖으면 풀린다(4단계 투명 행). 숨기로 얻은 투명이 젖음에 풀리는지는 5단계에서 다시 정한다. | 아이템 1, 상태 3, 몬스터 2, 주문 2 | `data/rules/conditions.json:106` |
| 마비 (`paralyzed`) | srd | BG3: 이동·행동·반응 불가, 받는 공격 유리, 3m(2칸) 안 공격은 치명타, 근력·민첩 내성 자동 실패. | 몬스터 26, 상태 2, 주문 2, 아이템 4 | `data/rules/conditions.json:137` |
| 석화 (`petrified`) | srd | — | 몬스터 27, 아이템 1 | `data/rules/conditions.json:168` |
| 중독 (`poisoned`) | srd | — | 아이템 11, 상태 10, 몬스터 84, 주문 4, 표면 1, 클래스 2 | `data/rules/conditions.json:208` |
| 넘어짐 (`prone`) | srd | BG3: 넘어진 동안 행동·보너스 행동·반응 불가(일어나면 이어서), 근력·민첩 내성 불리, 2칸(3m) 안 공격은 유리(원거리 불리 없음). 일어서기 = 남은 이동력 절반(턴 시작에 자동). 넘어지면 집중이 끊기고, 자기 턴이면 턴이 끝난다. | 몬스터 50, 표면 3, 주문 6, 아이템 12, 상태 4, 무기 행동 6, 클래스 1 | `data/rules/conditions.json:233` |
| 속박 (`restrained`) | srd | 거미줄과 몬스터 붙잡기 대체에도 쓴다(4단계). | 표면 1, 상태 8, 몬스터 27, 아이템 4, 주문 4, 무기 행동 1 | `data/rules/conditions.json:275` |
| 기절 (`stunned`) | srd | — | 아이템 4, 몬스터 3 | `data/rules/conditions.json:313` |
| 의식 불명 (`unconscious`) | srd | BG3 쓰러짐: 근접 공격은 거리와 상관없이(리치 무기 포함) 늘 치명타. 회복하면 일어선다(넘어짐도 풀림). | 상태 1, 몬스터 10 | `data/rules/conditions.json:341` |
| 젖음 (`wet`) | environment | 물에서 나온 뒤 2턴. 연소와 함께 있을 수 없다(4단계 중첩 규칙 5). | 아이템 1, 몬스터 4, 표면 4, 상태 1 | `data/rules/conditions.json:380` |
| 냉기 (`chilled`) | environment | BG3 냉기: 냉기 취약·화염 저항. 젖음과 만나면 빙결. 지속은 턴 시작에 준다(changes/4 2026-12-11). | 주문 3, 표면 1, 상태 1, 아이템 3 | `data/rules/conditions.json:421` |
| 빙결 (`frozen`) | environment | BG3 빙결(냉기 + 젖음): 무력화 1턴, 타격·천둥·역장 취약(맞으면 깨져 풀린다), 화염 저항, 연소 면역. 지속은 턴 끝에 줄어 한 턴을 잃는다. | 상태 2 | `data/rules/conditions.json:457` |
| 감전 (`electrocuted`) | environment | BG3 감전(전기 물): 턴 시작마다 번개 1d4, 지속도 턴 시작에 준다. | 아이템 2, 표면 1 | `data/rules/conditions.json:502` |
| 연소 (`burning`) | environment | 물·젖음으로 풀린다. | 상태 3, 아이템 11, 몬스터 2, 무기 행동 2, 표면 1 | `data/rules/conditions.json:525` |
| 산 (`acid`) | environment | 표면에서 나온 뒤 2턴. | 상태 12, 몬스터 21, 아이템 10, 클래스 4, 주문 7, 재주 1, 무기 행동 1, 표면 1 | `data/rules/conditions.json:548` |
| 무기 담금 (`coated_weapon`) | environment | 담근 표면에 따라 화염 또는 독. 상태를 걸 때 params.damage_type으로 정한다. 젖으면 풀린다. | 상태 1 | `data/rules/conditions.json:568` |
| 윤곽 (`outlined`) | spell | Faerie Fire 전용(주문 변환표: 윤곽 — 투명·은신 무효, 공격 유리). 룰북 4단계 상태 목록 밖, 주문 효과를 상태로 나타낸 것. | 아이템 2, 무기 행동 1, 주문 1 | `data/rules/conditions.json:591` |
| 기습당함 (`surprised`) | combat | 룰북 3단계 기습(BG3 방식): 전투 시작 때 상대를 감지하지 못한 생물은 첫 턴에 이동·행동·반응 불가. 첫 턴이 끝나면 풀린다. | 클래스 1, 상태 1 | `data/rules/conditions.json:615` |
| 둔화 (`slowed`) | spell | Slow 주문 표지(효과는 수정치). 반복 내성용. | 상태 1 | `data/rules/conditions.json:631` |
| 쇠약 (`enfeebled`) | spell | Ray of Enfeeblement 표지(효과는 수정치). 반복 내성용. | 코드 | `data/rules/conditions.json:643` |
| 성역 (`sanctuary_ward`) | spell | Sanctuary 표지: 공격·시전하면 끝(효과는 수정치). | 코드 | `data/rules/conditions.json:655` |
| 다리 부상 (`hamstrung`) | combat | 무기 액션 '다리 쏘기': 속도 절반. 회복하면 풀린다(BG3). | 무기 행동 1, 상태 1 | `data/rules/conditions.json:667` |
| 비틀거림 (`reeling`) | combat | 무기 액션 '울리는 일격·손잡이 치기': 지혜 내성 불리, 반응 불가, AC에 민첩 보너스 없음. 돕기로 풀린다(BG3). | 무기 행동 3, 아이템 1 | `data/rules/conditions.json:688` |
| 불구 (`crippled`) | combat | 무기 액션 '힘줄 끊기': 속도 0, 민첩 내성 불리. 회복하면 풀린다(BG3). | 무기 행동 2 | `data/rules/conditions.json:720` |
| 균형 잃음 (`off_balance`) | combat | 무기 액션 '현란한 손놀림·돌진 찌르기': 근력·민첩 판정 불리, 이 생물을 노린 공격 유리. 피해를 받거나 돕기로 풀린다(BG3). | 무기 행동 2 | `data/rules/conditions.json:748` |
| 숨 막힘 (`winded`) | combat | 무기 액션 '명치 치기': 건강 내성 불리, 턴마다 행동 하나 적음. 회복하면 풀린다(BG3). | 무기 행동 1 | `data/rules/conditions.json:781` |
| 출혈 (`bleeding`) | combat | 무기 액션 '찢어 베기': 턴 시작마다 참격 2, 건강 내성 불리. 회복하면 풀린다. 구조물·원소·식물·점액·언데드는 걸리지 않는다(BG3). | 아이템 7, 상태 2, 무기 행동 3 | `data/rules/conditions.json:809` |
| 벌어진 상처 (`open_wound`) | combat | 무기 액션 '꿰뚫기·관통 사격': 이 생물을 맞힌 공격은 관통 2 추가. 회복하면 풀린다(BG3). | 무기 행동 2 | `data/rules/conditions.json:850` |
| 힘 빠진 손 (`weak_grip`) | combat | 무기 액션 '손목 치기': 공격 굴림·근력 내성 불리. 돕기로 풀린다(BG3). | 몬스터 1, 무기 행동 1 | `data/rules/conditions.json:869` |
| 무기 놓침 (`disarmed`) | combat | 무기 액션 '무기 쳐내기': 다음 자기 턴이 끝날 때까지 무기 공격을 못 한다(무기를 줍는 데 턴을 쓴다 — BG3 무기 떨어뜨리기의 단순화). | 무기 행동 3, 클래스 1, 아이템 2 | `data/rules/conditions.json:900` |
| 비행 (`flying`) | spell | Fly·비행 생물: 높이·지형·바닥 표면을 무시하고 움직인다. 고도는 생물 값(altitude). | 아이템 1 | `data/rules/conditions.json:916` |
| 공중 부양 (`levitating`) | spell | Levitate: 떠 있어 스스로 걷지 못한다(벽·천장을 밀어야 함 — 1차 생략). | 코드 | `data/rules/conditions.json:932` |
| 에테르 (`ethereal`) | spell | Blink: 다른 차원에 있어 공격·범위의 대상이 되지 않는다. 자기 턴 시작에 돌아온다. | 상태 2 | `data/rules/conditions.json:947` |
| 거미 걸음 (`spider_climbing`) | spell | Spider Climb: 오르기 지점이 아닌 벽·높은 칸도 오르내린다. | 코드 | `data/rules/conditions.json:962` |
| 물 위 걷기 (`water_walking`) | spell | Water Walk: 물 표면의 효과를 받지 않는다. | 코드 | `data/rules/conditions.json:977` |
| 수중 호흡 (`water_breathing`) | spell | Water Breathing: 깊은 물 지형 페널티 없음(깊은 물은 1차 맵에 없음). | 주문 1 | `data/rules/conditions.json:992` |
| 수호의 결속 (`warded`) | spell | Warding Bond: AC +1, 모든 피해 저항(내성 +1은 스크립트), 받은 피해만큼 시전자도 받는다. | 코드 | `data/rules/conditions.json:1004` |
| 선악 보호 (`protected_from_types`) | spell | Protection from Evil and Good: 해당 종류 생물의 공격 굴림이 불리. | 코드 | `data/rules/conditions.json:1042` |
| 저주 (`cursed`) | spell | Bestow Curse: 효과는 시전 인스턴스(선택한 저주)가 붙인다. | 아이템 1 | `data/rules/conditions.json:1070` |
| 사냥꾼의 표식 (`hunters_marked`) | spell | Hunter's Mark(BG3): 건 시전자가 무기 공격으로 맞히면 +1d6(무기 피해 종류). 쓰러지면 18칸 안 가장 가까운 적에게 자동으로 옮긴다(사용자 결정). | 주문 1 | `data/rules/conditions.json:1082` |
| 속박의 일격 준비 (`ensnaring_ready`) | spell | Ensnaring Strike: 다음 무기 명중에 대상 근력 내성(큰 생물 유리), 실패하면 휘감김. 발동하면 사라진다. | 주문 1 | `data/rules/conditions.json:1108` |
| 휘감김 (`ensnared`) | spell | Ensnaring Strike: 속박 + 턴 시작마다 1d6 관통. 행동으로 근력(운동) 판정으로 풀린다(속박 풀기와 같다). | 아이템 4, 상태 1 | `data/rules/conditions.json:1138` |
| 나무껍질 피부 (`barkskin`) | spell | Barkskin: AC가 17보다 낮으면 17. | 주문 1, 클래스 3, 아이템 1 | `data/rules/conditions.json:1163` |
| 숙련 없는 갑옷 (`armor_unproficient`) | combat | BG3식: 숙련 없는 갑옷·방패를 입으면 공격·능력 판정·내성 불리, 주문 시전 불가(장비가 자동으로 건다). | 코드 | `data/rules/conditions.json:1182` |
| 짐 무거움 (`encumbered`) | combat | BG3식: 들고 있는 무게가 운반량(40 + 10 × 근력 kg)의 80%를 넘으면. 이동 2/3(이동 비용 1.5배), 도약 절반. | 코드 | `data/rules/conditions.json:1217` |
| 짐 매우 무거움 (`heavily_encumbered`) | combat | BG3식: 운반량(40 + 10 × 근력 kg)의 93.33%를 넘으면. 이동 1/3, 도약·오르기 불가, 공격·능력 판정·근력·민첩·건강 내성 불리. | 코드 | `data/rules/conditions.json:1242` |
| 신성한 강타 준비 (`divine_smite_ready`) | spell | Divine Smite: 다음 근접 무기·비무장 명중에 2d8 광휘(+슬롯마다 1d8, 악마·언데드 +1d8). 발동하면 사라진다. | 주문 1 | `data/rules/conditions.json:1289` |
| 작열의 강타 준비 (`searing_smite_ready`) | spell | Searing Smite: 다음 근접 명중에 1d6 화염(+슬롯마다 1d6), 대상은 타오름. | 주문 1 | `data/rules/conditions.json:1320` |
| 타오름 (`seared`) | spell | Searing Smite: 턴 시작마다 1d6 화염(올린 슬롯만큼 커짐), 턴 끝 건강 내성 성공하면 끝. | 상태 1 | `data/rules/conditions.json:1354` |
| 빛나는 강타 준비 (`shining_smite_ready`) | spell | Shining Smite: 다음 근접 명중에 2d6 광휘(+슬롯마다 1d6), 대상은 빛남(집중). | 주문 1 | `data/rules/conditions.json:1375` |
| 빛남 (`shining`) | spell | Shining Smite: 이 생물을 노리는 공격 유리. 빛 5피트·투명 불가는 1차 생략. | 상태 1 | `data/rules/conditions.json:1405` |
| 신의 은총 (`divine_favor`) | spell | Divine Favor: 무기 명중마다 1d4 광휘(1분, 집중 없음 — 2024). | 아이템 1, 클래스 2, 주문 1 | `data/rules/conditions.json:1425` |
| 영웅심 (`heroism`) | spell | Heroism: 공포 면역, 턴 시작마다 임시 HP = 시전자 주문 능력 수정치(최소 1). | 아이템 3, 클래스 2, 주문 1 | `data/rules/conditions.json:1446` |
| 격노 (`raging`) | combat | 바바리안 분노: 타격·관통·참격 저항, 근력 공격 피해 +2(1~8레벨), 근력 판정·내성 유리, 주문·집중 불가. 매 턴 공격·내성 강요·분노 연장으로 이어진다(원문, 최대 100턴). | 상태 20, 클래스 1 | `data/rules/conditions.json:1469` |
| 바드의 격려 (`bardic_inspiration`) | combat | 실패한 d20 시험(공격·능력 판정·내성)에 영감 주사위를 자동으로 굴려 더하고 사라진다(BG3식). 긴 휴식까지. | 클래스 1, 무기 행동 3, 아이템 1 | `data/rules/conditions.json:1518` |
| 조롱당함 (`mocked`) | spell | Vicious Mockery: 다음 공격 굴림 하나 불리(1턴 — BG3). | 주문 1, 무기 행동 1 | `data/rules/conditions.json:1530` |
| 뼈 시림 (`bone_chilled`) | spell | 냉기의 손길(BG3): HP를 회복할 수 없다. 언데드면 공격 굴림 불리. | 아이템 2, 주문 1 | `data/rules/conditions.json:1551` |
| 전염 중독 (`contagion_poisoned`) | spell | 질병(Contagion, BG3): 공격·능력 판정 불리. 턴 끝마다 건강 내성 — 3번 성공하면 낫고, 3번 실패하면 고른 질병에 걸린다. | 아이템 1 | `data/rules/conditions.json:1575` |
| 오물 열병 (`disease_filth_fever`) | spell | 질병(BG3): 근력 판정·내성·근력 공격 불리. 긴 휴식으로 낫지 않는다(하급 회복 등). | 아이템 1 | `data/rules/conditions.json:1602` |
| 살 썩음 (`disease_flesh_rot`) | spell | 질병(BG3): 매력 판정 불리, 모든 피해에 취약. | 아이템 1 | `data/rules/conditions.json:1644` |
| 점액 파멸 (`disease_slimy_doom`) | spell | 질병(BG3): 건강 판정·내성 불리. 맞을 때마다 기절은 1차 생략. | 아이템 1 | `data/rules/conditions.json:1675` |
| 발작 (`disease_seizure`) | spell | 질병(BG3): 민첩 판정·내성·민첩 공격 불리. | 아이템 1 | `data/rules/conditions.json:1708` |
| 정신의 불 (`disease_mindfire`) | spell | 질병(BG3): 지능 판정·내성 불리. 혼란(현혹)은 1차 생략. | 아이템 1 | `data/rules/conditions.json:1750` |
| 실명병 (`disease_blinding_sickness`) | spell | 질병(BG3): 지혜 판정·내성 불리, 실명. | 아이템 1 | `data/rules/conditions.json:1783` |
| 타고난 마법 (`innate_sorcery`) | spell | 소서러: 주문 DC +1, 주문 공격 유리(1분). | 코드 | `data/rules/conditions.json:1819` |
| 저주 (`hexed`) | spell | Hex: 시전자가 공격으로 맞힐 때마다 +1d6 사령. 대상이 쓰러지면 가장 가까운 적에게 자동으로 옮긴다(사냥꾼의 표식과 같음). 고른 능력 판정 불리는 1차 생략. | 주문 1 | `data/rules/conditions.json:1845` |
| 변신 (`wild_shaped`) | combat | 드루이드 야생 형상 중: 주문 시전 불가(집중은 유지). 짐승 능력치·공격은 wild_shape.gd. | 코드 | `data/rules/conditions.json:1869` |
| 신성한 감각에 드러남 (`divine_sensed`) | spell | 팔라딘 신성한 감각: 위치·종류가 드러났다(표시). 숨어도 감춰지지 않는다(신성한 감각이 숨기 투명을 지운다). | 코드 | `data/rules/conditions.json:1884` |
| 발이 묶임 (`hobbled`) | environment | 마름쇠: 속도 0(자기 다음 턴 시작까지 — 이번 턴 끝에 풀린다). | 몬스터 3, 표면 1 | `data/rules/conditions.json:1896` |
| 영웅적 영감 (`heroic_inspiration`) | combat | 실패한 d20 시험(공격·내성·능력 판정)을 한 번 자동으로 다시 굴리고 사라진다(BG3식 자동 — 원문은 아무 주사위나 다시 굴림). | 코드 | `data/rules/conditions.json:1912` |
| 추방 (`banished`) | spell | Banishment: 무해한 다른 차원 — 무력화, 공격·범위의 대상이 되지 않는다. 주문이 끝나면 돌아온다. | 상태 1, 주문 1, 무기 행동 1 | `data/rules/conditions.json:1927` |
| 죽음 방비 (`death_warded`) | spell | Death Ward: 처음 0 HP가 될 때 1 HP로 남고 끝난다. | 주문 1, 아이템 1 | `data/rules/conditions.json:1943` |
| 자유 이동 (`free_movement`) | spell | Freedom of Movement: 마비·속박 면역(걸려 있던 것도 풀린다 — 원문은 주문·마법 효과만). | 아이템 1, 주문 1 | `data/rules/conditions.json:1958` |
| 악몽 (`nightmare`) | spell | Phantasmal Killer: 공격·능력 판정 불리, 턴 시작마다 4d10 정신, 턴 끝 지혜 내성 성공하면 끝. | 주문 1, 몬스터 1 | `data/rules/conditions.json:1978` |
| 산성 화상 (`acid_burn`) | spell | Vitriolic Sphere: 다음 턴 시작에 5d4 산. | 주문 1 | `data/rules/conditions.json:2013` |
| 따뜻한 방패 (`fire_shield_warm`) | spell | Fire Shield: 냉기 저항, 1칸 안에서 근접 공격으로 맞힌 생물에게 2d8 화염. | 코드 | `data/rules/conditions.json:2034` |
| 차가운 방패 (`fire_shield_chill`) | spell | Fire Shield: 화염 저항, 1칸 안에서 근접 공격으로 맞힌 생물에게 2d8 냉기. | 코드 | `data/rules/conditions.json:2059` |
| 혼미 (`dazed`) | combat | 교묘한 일격 현혹: 다음 턴에 이동·행동·보너스 행동 중 하나만 — 1차는 행동만 남긴다. | 몬스터 1, 아이템 1, 상태 1 | `data/rules/conditions.json:2084` |
| 영웅의 연회 (`feasted`) | spell | Heroes' Feast: 독 저항, 중독·공포 면역 — 긴 휴식까지(최대 HP +11은 주문 효과로). | 주문 1 | `data/rules/conditions.json:2100` |
| 춤 (`dancing`) | spell | Irresistible Dance: 매혹, 제자리 춤(속도 0), 민첩 내성·공격 불리, 받는 공격 유리. | 주문 1 | `data/rules/conditions.json:2125` |
| 지옥의 상처 (`infernal_wound`) | combat | 뿔 악마 꼬리: 턴 시작마다 3d6(회복하면 닫힌다, 길어도 10턴). | 몬스터 2 | `data/rules/conditions.json:2166` |
| 반응 불가 (`reactionless`) | combat | 발로르 번개 칼날: 반응을 쓸 수 없다. | 주문 2, 아이템 1, 몬스터 1 | `data/rules/conditions.json:2187` |
| 구덩이 악마의 독 (`pit_fiend_poison`) | combat | 구덩이 악마 물기: 중독 + 턴 시작 6d6 독(회복 불가는 생략). | 몬스터 2, 아이템 1 | `data/rules/conditions.json:2205` |
| 주의 산만 (`distracted`) | combat | 기법 '주의 돌리기': 이 생물을 노린 다음 공격 하나가 유리(공격받으면 풀린다). | 무기 행동 1 | `data/rules/conditions.json:2229` |
| 도발당함 (`goaded`) | combat | 기법 '도발 공격': 공격 굴림이 불리(BG3 — 모든 공격). | 무기 행동 1 | `data/rules/conditions.json:2251` |
| 회피 발놀림 (`evasive_footwork`) | combat | 기법 '회피 발놀림': 이 생물을 노린 근접 공격이 불리. | 무기 행동 1 | `data/rules/conditions.json:2272` |
| 진형 이동 (`spurred`) | combat | 기법 '진형 공격': 속도 1.5배. | 무기 행동 1 | `data/rules/conditions.json:2294` |
| 무력함 (`feeble`) | combat | 비전 사격 '쇠약 화살': 근력 무기 공격 피해 절반(BG3). | 무기 행동 1 | `data/rules/conditions.json:2314` |
| 휘감김 (`thorn_bound`) | combat | 비전 사격 '가시덩굴 화살': 속도 −2칸, 움직이면(이동 한 번에) 참격 2d6. | 무기 행동 1, 아이템 2 | `data/rules/conditions.json:2334` |
| 허세에 홀림 (`panache_goaded`) | combat | 허세(스워시버클러형): 건 생물 아닌 생물을 노린 공격이 불리. 피해를 받으면 풀린다. | 코드 | `data/rules/conditions.json:2358` |
| 환영에 홀림 (`duplicity_distracted`) | combat | 분신 소환(기만 권역): 이 생물을 노린 공격 유리. | 코드 | `data/rules/conditions.json:2380` |
| 사기꾼의 축복 (`tricksters_blessing`) | spell | 사기꾼의 축복: 긴 휴식까지 은신 판정 유리. | 코드 | `data/rules/conditions.json:2401` |
| 최면 (`hypnotized`) | combat | 최면의 시선(환혹술): 매혹 + 무력화. 피해를 받으면 풀린다. | 아이템 2 | `data/rules/conditions.json:2424` |
| 변환술사의 돌: 속도 (`transmuters_stone_speed`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2443` |
| 변환술사의 돌: 산 (`transmuters_stone_acid`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2462` |
| 변환술사의 돌: 냉기 (`transmuters_stone_cold`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2483` |
| 변환술사의 돌: 화염 (`transmuters_stone_fire`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2504` |
| 변환술사의 돌: 번개 (`transmuters_stone_lightning`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2525` |
| 변환술사의 돌: 천둥 (`transmuters_stone_thunder`) | spell | 변환술사의 돌(변환술): 긴 휴식까지. | 코드 | `data/rules/conditions.json:2546` |
| 칼날노래 (`bladesong`) | combat | 칼날노래: AC·건강 내성 +2, 속도 +2칸, 곡예 유리. | 클래스 1 | `data/rules/conditions.json:2567` |
| 칼날노래(9레벨) (`bladesong_greater`) | combat | 칼날노래: AC·건강 내성 +4, 속도 +2칸, 곡예 유리. | 클래스 1 | `data/rules/conditions.json:2604` |
| 공생체 (`symbiotic_entity`) | spell | 공생체(포자의 회합): 무기·맨손 명중 사령 1d6. 임시 HP가 다 하면 끝. | 클래스 1 | `data/rules/conditions.json:2641` |
| 별의 형상: 궁수 (`starry_archer`) | spell | 보너스 행동 발광 화살. | 코드 | `data/rules/conditions.json:2663` |
| 별의 형상: 성배 (`starry_chalice`) | spell | 슬롯 회복 주문에 성배 회복. | 코드 | `data/rules/conditions.json:2675` |
| 별의 형상: 용 (`starry_dragon`) | spell | 집중 유지 내성 9 이하는 10, 보너스 행동 찬란한 숨결. | 코드 | `data/rules/conditions.json:2687` |
| 방어적 기만 공격 (`defensive_flourish`) | combat | AC +4(다음 내 턴까지). | 무기 행동 1 | `data/rules/conditions.json:2702` |
| 영감의 망토 (`mantle_of_inspiration`) | spell | 근접 공격으로 이 생물을 맞힌 생물은 1턴 매혹(긴 휴식까지). | 클래스 1 | `data/rules/conditions.json:2722` |
| 위엄의 망토 (`mantle_of_majesty`) | spell | 매 턴 보너스 행동으로 명령(슬롯 없이). | 클래스 1 | `data/rules/conditions.json:2738` |
| 광란 (`frenzy`) | combat | 광전사 분노(광란의 일격·분노의 투척). | 상태 1, 클래스 1 | `data/rules/conditions.json:2751` |
| 광란의 긴장 (`frenzied_strain`) | combat | 명중 −(층 수). 광란이 끝나면 사라진다(primal.attack_context). | 코드 | `data/rules/conditions.json:2764` |
| 격노: 곰의 심장 (`rage_bear_heart`) | combat | 정신 말고 모든 피해 저항. | 클래스 1 | `data/rules/conditions.json:2777` |
| 격노: 독수리의 심장 (`rage_eagle_heart`) | combat | 나를 노리는 기회 공격 불리, 질주 보너스 행동. | 클래스 1 | `data/rules/conditions.json:2810` |
| 격노: 엘크의 심장 (`rage_elk_heart`) | combat | 이동 +3칸. | 클래스 1 | `data/rules/conditions.json:2826` |
| 격노: 호랑이의 심장 (`rage_tiger_heart`) | combat | 도약 +3칸. | 클래스 1 | `data/rules/conditions.json:2846` |
| 격노: 늑대의 심장 (`rage_wolf_heart`) | combat | 아군이 내 1칸 안 적을 근접 공격하면 유리. | 클래스 1 | `data/rules/conditions.json:2866` |
| 선동됨 (`incited`) | combat | 이동 +2칸. | 코드 | `data/rules/conditions.json:2882` |
| 거인의 분노 (`giants_rage`) | combat | 던지기 분노 피해 두 배. | 클래스 1 | `data/rules/conditions.json:2902` |
| 야생 마법: 발광 화살 (`wm_bolt_of_light`) | spell | 매 턴 보너스 행동 발광 화살. | 클래스 1 | `data/rules/conditions.json:2918` |
| 야생 마법: 어둠의 덩굴손 (`wm_dark_tendrils`) | spell | 들어갈 때 6칸 안 적 건강 내성 실패 1d12 사령, 나 임시 HP 1d12. | 코드 | `data/rules/conditions.json:2931` |
| 야생 마법: 무형의 영혼 (`wm_intangible_spirit`) | spell | 매 턴 보너스 행동 정령 폭발. | 클래스 1 | `data/rules/conditions.json:2944` |
| 야생 마법: 마법 응징 (`wm_magic_retribution`) | spell | 나를 맞힌 적 1d6 역장(원거리 포함). | 코드 | `data/rules/conditions.json:2957` |
| 야생 마법: 보호의 빛 (`wm_protective_lights`) | spell | 나와 2칸 안 아군 AC +1. | 코드 | `data/rules/conditions.json:2975` |
| 야생 마법: 순간 이동 (`wm_teleport`) | spell | 매 턴 보너스 행동 12칸 순간 이동. | 클래스 1 | `data/rules/conditions.json:2991` |
| 야생 마법: 덩굴 자라기 (`wm_vine_growth`) | spell | 들어갈 때 3칸 반경 덩굴(어려운 지형, 10턴). [변형] 나도 어려운 지형. | 코드 | `data/rules/conditions.json:3004` |
| 야생 마법: 무기 주입 (`wm_weapon_infusion`) | spell | 무기 명중 +1d6 역장(가벼움·던지기 속성 생략). | 코드 | `data/rules/conditions.json:3017` |
| 마법 인지 (`magic_awareness`) | spell | 내성 +1d4. | 클래스 1 | `data/rules/conditions.json:3039` |
| 강화 마법 (`bolstering_boon`) | spell | 명중 +1d4. | 코드 | `data/rules/conditions.json:3059` |
| 원소 쪼개기: 산 (`elemental_cleaver_acid`) | combat | 무기 명중 +1d6 산. | 코드 | `data/rules/conditions.json:3079` |
| 원소 쪼개기: 냉기 (`elemental_cleaver_cold`) | combat | 무기 명중 +1d6 냉기. | 코드 | `data/rules/conditions.json:3101` |
| 원소 쪼개기: 화염 (`elemental_cleaver_fire`) | combat | 무기 명중 +1d6 화염. | 코드 | `data/rules/conditions.json:3123` |
| 원소 쪼개기: 번개 (`elemental_cleaver_lightning`) | combat | 무기 명중 +1d6 번개. | 코드 | `data/rules/conditions.json:3145` |
| 원소 쪼개기: 천둥 (`elemental_cleaver_thunder`) | combat | 무기 명중 +1d6 천둥. | 코드 | `data/rules/conditions.json:3167` |
| 완전함 (`wholeness`) | combat | 턴 시작마다 기 1, 보너스 행동 1 더. | 코드 | `data/rules/conditions.json:3189` |
| 기 공명 (`resonating_ki`) | combat | 공명시킨 몽크가 기의 공명: 폭발로 터뜨릴 수 있다. | 코드 | `data/rules/conditions.json:3214` |
| 지저분한 유리 (`dirty_advantage`) | combat | 지저분한 수법(스워시버클러, BG3): 다음 공격 굴림 하나 유리(2턴). | 무기 행동 3 | `data/rules/conditions.json:3227` |
| 그림자 걸음 (`shadow_stepped`) | combat | 다음 근접 공격 유리(1턴). | 코드 | `data/rules/conditions.json:3249` |
| 불 뱀의 송곳니 (`fire_snake_fangs`) | combat | 이번 턴 근접 무기·비무장 명중 +1d4 화염. | 코드 | `data/rules/conditions.json:3272` |
| 취함 (`drunk`) | combat | 민첩·매력 판정 불리. | 아이템 43, 클래스 1 | `data/rules/conditions.json:3295` |
| 연회의 주인공 (`life_of_the_party`) | combat | 취한 대상에게 명중 + 지혜, 취한 공격자에게 AC +1(primal.attack_context). | 클래스 1 | `data/rules/conditions.json:3320` |
| 신성한 질책 (`holy_rebuke`) | spell | 근접으로 맞힌 생물 1d4 광휘. | 클래스 1 | `data/rules/conditions.json:3333` |
| 치유의 광휘 (`healing_radiance`) | spell | 다음 턴 시작에 한 번 더 회복. | 클래스 1 | `data/rules/conditions.json:3349` |
| 자연의 분노 (`natures_wrath`) | spell | 속박(턴 끝 근력 내성). | 클래스 1 | `data/rules/conditions.json:3369` |
| 적 물리치기 (`abjured`) | spell | 공포 + 이동 불가. | 클래스 1 | `data/rules/conditions.json:3384` |
| 매혹 대항 (`countercharm`) | spell | BG3 매혹 대항(바드 6레벨 행동): 3턴 동안 매혹·공포 내성 유리. | 클래스 1 | `data/rules/conditions.json:3402` |
| 심문관의 힘 (`inquisitors_might`) | spell | 무기 명중 + 팔라딘 매력 광휘, 1턴 멍함. | 클래스 1 | `data/rules/conditions.json:3418` |
| 적대의 맹세 (`vow_of_enmity`) | spell | 맹세한 팔라딘이 이 생물을 공격하면 유리. | 클래스 1 | `data/rules/conditions.json:3445` |
| 적대의 맹세(자신) (`vow_of_enmity_self`) | spell | 모든 공격 유리. | 코드 | `data/rules/conditions.json:3466` |
| 끈질긴 복수자 (`relentless_avenger`) | combat | 이동 +3칸. | 클래스 1 | `data/rules/conditions.json:3486` |
| 올바른 명료함 (`righteous_clarity`) | spell | 명중 + 숙련 보너스(primal.attack_context). | 클래스 1 | `data/rules/conditions.json:3505` |
| 투사의 도전 (`champion_challenged`) | spell | 도전한 팔라딘 말고 다른 대상 공격 불리. | 코드 | `data/rules/conditions.json:3517` |
| 앙심 어린 고통 (`spiteful_suffering`) | spell | 매 턴 1d4 + 매력 사령, 공격받을 때 유리. | 클래스 1 | `data/rules/conditions.json:3538` |
| 혼돈의 물결 (`tides_of_chaos`) | spell | 다음 공격·판정·내성 유리(Resolver._tides). | 클래스 1 | `data/rules/conditions.json:3567` |
| 급증: 잔상 (`surge_blur`) | spell | 공격받을 때 불리. | 코드 | `data/rules/conditions.json:3579` |
| 급증: 방어막 (`surge_shield`) | spell | AC +5. | 코드 | `data/rules/conditions.json:3599` |
| 급증: 순간 이동 (`surge_teleport`) | spell | 보너스 행동 6칸 순간 이동. | 클래스 1 | `data/rules/conditions.json:3618` |
| 불길한 징조 (`ill_omen`) | spell | 내성 불리. | 코드 | `data/rules/conditions.json:3630` |
| 주술검사의 저주 (`hexblades_curse`) | spell | 저주한 워락의 피해 + 숙련, 치명타 범위 −1, 죽으면 워락 회복. | 클래스 1 | `data/rules/conditions.json:3650` |
| 신성한 감각 (`divine_sense_active`) | spell | 천상체·악마·언데드 공격 유리(primal.attack_context). | 코드 | `data/rules/conditions.json:3662` |
| 천둥 일격 준비 (`thunderclap_ready`) | spell | 천둥 일격: 근접 무기 명중에 2d6 천둥, 근력 내성 실패면 2칸 밀림·넘어짐. | 주문 1 | `data/rules/conditions.json:3675` |
| 분노 일격 준비 (`wrath_strike_ready`) | spell | 분노 일격: 근접 무기 명중에 1d6 정신, 지혜 내성 실패면 공포 2턴. | 주문 1 | `data/rules/conditions.json:3714` |
| 광휘 낙인 준비 (`radiant_brand_ready`) | spell | 광휘 낙인: 근접 무기 명중에 2d6 광휘(+1d6/슬롯), 대상 낙인(투명 불가). | 주문 1 | `data/rules/conditions.json:3750` |
| 낙인 (`branded`) | spell | 광휘 낙인: 투명해질 수 없다(주문 동안). | 상태 1 | `data/rules/conditions.json:3779` |
| 섬광 일격 준비 (`glare_strike_ready`) | spell | 섬광 일격: 근접 무기 명중에 3d8 광휘, 건강 내성 실패면 실명 10턴(턴 끝 건강 내성). | 주문 1 | `data/rules/conditions.json:3794` |
| 정신 충격 일격 준비 (`mind_jolt_ready`) | spell | 정신 충격 일격: 근접 무기 명중에 4d6 정신, 지혜 내성 실패면 흔들림 1턴. | 주문 1 | `data/rules/conditions.json:3833` |
| 흔들림 (`jolted`) | spell | 정신 충격 일격: 공격·능력 판정 불리, 반응 불가. | 상태 1 | `data/rules/conditions.json:3869` |
| 추방 일격 준비 (`exile_strike_ready`) | spell | 추방 일격: 근접 무기 명중에 5d10 역장, 맞은 뒤 HP 50 이하면 추방(주문 동안). | 주문 1 | `data/rules/conditions.json:3899` |
| 서리 갑주 (`rime_mantle`) | spell | 서리 갑주: 임시 HP가 남아 있으면 근접으로 맞힌 생물에게 냉기(5 × 슬롯). 임시 HP가 다 떨어지면 끝. | 아이템 2, 주문 1 | `data/rules/conditions.json:3928` |
| 결투 강요 (`challenged_duel`) | spell | 결투 강요: 건 생물 아닌 생물을 노린 공격 불리. | 무기 행동 1, 주문 1 | `data/rules/conditions.json:3945` |
| 광기 (`maddened`) | spell | 광기의 관: 자기 턴에 건 생물이 아닌 가장 가까운 생물을 근접 공격한다(AI). 인간형만. | 아이템 2, 주문 1 | `data/rules/conditions.json:3966` |
| 매료됨 (`enthralled`) | spell | 매료: 지혜 판정 불리(주변을 살피지 못함). | 아이템 2, 주문 1 | `data/rules/conditions.json:3993` |
| 환영 (`phantasm`) | spell | 환영력: 턴 시작마다 1d6 정신. | 주문 1 | `data/rules/conditions.json:4016` |
| 열성 (`zealous`) | spell | 열성의 망토: 무기 명중마다 +1d4 광휘. | 주문 1 | `data/rules/conditions.json:4037` |
| 죽은 듯한 잠 (`feigning_death`) | spell | 죽은 듯한 잠: 정신 외 모든 피해 저항, 중독 면역. | 주문 1 | `data/rules/conditions.json:4058` |
| 우레 울림 (`thunder_echo`) | spell | 우레 칼날: 스스로 움직이면 천둥 피해(건 쪽 레벨 주사위) 한 번 받고 끝. | 코드 | `data/rules/conditions.json:4094` |
| 달군 금속 (`heated`) | spell | 금속 가열: 공격·능력 판정 불리. | 코드 | `data/rules/conditions.json:4111` |
| 원소 무기화(화염) (`elemental_edge_fire`) | spell | 원소 무기화: 무기 명중 +1, 무기 명중마다 화염 1d4(5·6레벨 슬롯 2d4). | 코드 | `data/rules/conditions.json:4137` |
| 원소 무기화(냉기) (`elemental_edge_cold`) | spell | 원소 무기화: 무기 명중 +1, 무기 명중마다 냉기 1d4(5·6레벨 슬롯 2d4). | 코드 | `data/rules/conditions.json:4165` |
| 원소 무기화(번개) (`elemental_edge_lightning`) | spell | 원소 무기화: 무기 명중 +1, 무기 명중마다 번개 1d4(5·6레벨 슬롯 2d4). | 코드 | `data/rules/conditions.json:4193` |
| 원소 무기화(산) (`elemental_edge_acid`) | spell | 원소 무기화: 무기 명중 +1, 무기 명중마다 산 1d4(5·6레벨 슬롯 2d4). | 코드 | `data/rules/conditions.json:4221` |
| 원소 무기화(천둥) (`elemental_edge_thunder`) | spell | 원소 무기화: 무기 명중 +1, 무기 명중마다 천둥 1d4(5·6레벨 슬롯 2d4). | 코드 | `data/rules/conditions.json:4249` |
| 잠듦 (`asleep`) | spell | 수면(BG3 잠듦): 무의식(무력화·넘어짐, 근접 자동 치명타). 피해를 받거나 돕기로 깬다. | 주문 2, 아이템 1, 상태 1 | `data/rules/conditions.json:4277` |
| 경계 (`vigilant`) | combat | 경계의 영약(BG3): 기습당하지 않는다. 기습은 전투 시작 판정이 surprised 상태로 건다. | 아이템 1 | `data/rules/conditions.json:4298` |
| 회복 막힘 (`withered_healing`) | combat | 비탄의 화살(BG3): 1턴 동안 HP를 회복할 수 없다. | 아이템 1 | `data/rules/conditions.json:4313` |
| 재앙 (`baned`) | combat | 재앙의 기름(BG3 코팅): 명중·내성 −1d4 2턴. | 아이템 3, 상태 1 | `data/rules/conditions.json:4327` |
| 독소(d4) (`toxin_d4`) | combat | 독소 코팅(BG3): 다음 턴에 1d4 독 피해. | 상태 1 | `data/rules/conditions.json:4352` |
| 독소(d6) (`toxin_d6`) | combat | 독소 코팅(BG3): 다음 턴에 1d6 독 피해. | 상태 1 | `data/rules/conditions.json:4374` |
| 독소(d8) (`toxin_d8`) | combat | 독소 코팅(BG3): 다음 턴에 1d8 독 피해. | 상태 1 | `data/rules/conditions.json:4396` |
| 독소(d10) (`toxin_d10`) | combat | 독소 코팅(BG3): 다음 턴에 1d10 독 피해. | 상태 1 | `data/rules/conditions.json:4418` |
| 기본 독 바름 (`coat_basic_poison`) | combat | 무기 명중: 건강 DC 11 실패 시 중독 3턴(BG3는 성공할 때까지 — 3턴으로 줄임). | 아이템 1 | `data/rules/conditions.json:4440` |
| 기어다니는 자 점액 바름 (`coat_crawler_mucus`) | combat | 무기 명중: 건강 DC 13 실패 시 중독·마비 2턴. | 아이템 1 | `data/rules/conditions.json:4470` |
| 어둠 엘프 독 바름 (`coat_dark_elf_poison`) | combat | 무기 명중: 건강 DC 13 실패 시 중독·잠듦 3턴(피해 받으면 깬다). | 아이템 1 | `data/rules/conditions.json:4505` |
| 악의 바름 (`coat_malice`) | combat | 무기 명중: 건강 DC 15 실패 시 실명·중독 3턴. | 아이템 1 | `data/rules/conditions.json:4540` |
| 보라 벌레 독소 바름 (`coat_purple_worm_toxin`) | combat | 무기 명중: 건강 DC 19 실패 시 다음 턴 1d10 독. | 아이템 1 | `data/rules/conditions.json:4575` |
| 뱀 송곳니 독소 바름 (`coat_serpent_fang_toxin`) | combat | 무기 명중: 건강 DC 13 실패 시 다음 턴 1d6 독. | 아이템 1 | `data/rules/conditions.json:4605` |
| 간단한 독소 바름 (`coat_simple_toxin`) | combat | 무기 명중: 건강 DC 11 실패 시 다음 턴 1d4 독. | 아이템 1 | `data/rules/conditions.json:4635` |
| 와이번 독소 바름 (`coat_wyvern_toxin`) | combat | 무기 명중: 건강 DC 15 실패 시 다음 턴 1d8 독. | 아이템 1 | `data/rules/conditions.json:4665` |
| 재앙의 기름 바름 (`coat_oil_of_bane`) | combat | 무기 명중: 매력 DC 11 실패 시 재앙 2턴. | 아이템 1 | `data/rules/conditions.json:4695` |
| 정확의 기름 바름 (`coat_oil_of_accuracy`) | combat | 무기 명중 +2. | 아이템 1 | `data/rules/conditions.json:4725` |
| 묽은 예리함의 기름 바름 (`coat_diluted_oil_of_sharpness`) | combat | 무기 명중·피해 +1. | 아이템 1 | `data/rules/conditions.json:4744` |
| 비전 예리함 (`arcane_acuity`) | combat | BG3: 남은 턴마다 주문 명중·내성 DC +1(최대 10). 피해를 받을 때마다 2턴 준다. | 아이템 2 | `data/rules/conditions.json:4763` |
| 빛나는 구 (`radiating_orb`) | combat | BG3: 남은 턴마다 공격 굴림 −1(최대 10). 공격할 때마다 2턴 준다. | 무기 행동 1, 아이템 3 | `data/rules/conditions.json:4791` |
| 번개 충전 (`lightning_charges`) | combat | BG3: 명중 +1, 명중마다 번개 1. 5턴 넘게 쌓이면 다음 명중에 모두 풀려 번개 1d8. 턴 시작마다 1 준다. | 아이템 1 | `data/rules/conditions.json:4813` |
| 역장 전도 (`force_conduit`) | combat | BG3: 받는 베기·관통·타격 피해가 남은 턴만큼 준다(최대 7). 5턴 넘게 쌓였을 때 근접 공격에 맞으면 4칸 안 적에게 역장 1d4를 터뜨리고 사라진다. | 아이템 2 | `data/rules/conditions.json:4849` |
| 열기 (`built_heat`) | combat | BG3: 턴 시작마다 화염 1d4를 입는다(최대 7). 4턴 넘게 쌓이면 다음 무기 명중에 모두 풀어 남은 턴만큼 화염을 더한다(BG3의 따로 쓰는 '열 수렴'을 자동으로 — 자체). | 아이템 2 | `data/rules/conditions.json:4871` |
| 추진력 (`momentum`) | combat | BG3: 남은 턴마다 이동 1칸(1.5m) 증가. 넘어지거나 묶이면 사라진다(최대 5는 자체 값). | 아이템 2, 무기 행동 1 | `data/rules/conditions.json:4900` |
| 휘청임 (`unsteady`) | combat | 아다만틴 방어구에 부딪힌 충격: 남은 턴마다 공격 굴림 −1(BG3 '비틀거림'을 따른 값). | 아이템 3 | `data/rules/conditions.json:4929` |
| 침묵 (`silenced`) | combat | 목소리가 나오지 않아 음성 구성 요소가 있는 주문을 쓸 수 없다. | 아이템 3, 상태 1, 몬스터 1 | `data/rules/conditions.json:4949` |
| 파열 (`ruptured`) | combat | 한 칸 움직일 때마다 관통 2(자체 값). 회복하면 풀린다. | 아이템 1 | `data/rules/conditions.json:4964` |
| 어둠의 저주 (`shade_cursed`) | combat | 가려진 칸에 들어가거나 거기서 턴을 시작하면 사령 2d8(턴당 한 번). | 무기 행동 1 | `data/rules/conditions.json:4981` |
| 목 졸림 (`garroted`) | combat | 움직일 수 없고 말할 수 없으며 턴 시작마다 타격 1d6(자체 값). | 무기 행동 1 | `data/rules/conditions.json:4997` |
| 얼얼함 (`numbed`) | combat | 행동·보너스 행동·반응을 할 수 없다(BG3 이름, 풀이는 자체 — 무력화와 같다). | 무기 행동 2, 아이템 1 | `data/rules/conditions.json:5023` |
| 웃음 발작 (`laughing`) | combat | 넘어지고 웃느라 아무것도 못 한다. 피해를 받으면 풀린다. | 아이템 3, 무기 행동 1 | `data/rules/conditions.json:5038` |
| 바람 걸음의 일격 (`gale_step`) | combat | 다음 무기 명중에 역장 1d8. | 아이템 1 | `data/rules/conditions.json:5057` |
| 정신의 날 (`mind_edge`) | combat | 다음 근접 무기 명중에 정신 1d4. | 아이템 1 | `data/rules/conditions.json:5079` |
| 원소 흡수: 산 (`absorbed_acid`) | combat | 흡수한 원소: 다음 근접 무기 명중에 산 1d6. | 코드 | `data/rules/conditions.json:5102` |
| 원소 흡수: 냉기 (`absorbed_cold`) | combat | 흡수한 원소: 다음 근접 무기 명중에 냉기 1d6. | 코드 | `data/rules/conditions.json:5125` |
| 원소 흡수: 화염 (`absorbed_fire`) | combat | 흡수한 원소: 다음 근접 무기 명중에 화염 1d6. | 코드 | `data/rules/conditions.json:5148` |
| 원소 흡수: 번개 (`absorbed_lightning`) | combat | 흡수한 원소: 다음 근접 무기 명중에 번개 1d6. | 코드 | `data/rules/conditions.json:5171` |
| 원소 흡수: 천둥 (`absorbed_thunder`) | combat | 흡수한 원소: 다음 근접 무기 명중에 천둥 1d6. | 코드 | `data/rules/conditions.json:5194` |
| 회로 접속 (`clockwork_linked`) | combat | 구조물처럼: 무기 명중 유리, 번개 저항, 중독·매혹·공포에 걸리지 않는다. | 무기 행동 1 | `data/rules/conditions.json:5217` |
| 타오르는 방벽 (`ember_guard`) | combat | 방패 뒤에 웅크림: AC +1, 근접 공격이 빗나간 적에게 화염이 튄다. | 무기 행동 1 | `data/rules/conditions.json:5249` |
| 반사 껍질 (`mirror_shell`) | combat | 나를 맞힌 원거리 공격을 쏜 이에게 되돌린다. | 무기 행동 1 | `data/rules/conditions.json:5268` |
| 거인 모습 (`giant_form`) | combat | 무기 피해 +1d6, 근력 판정·내성 유리(BG3). | 무기 행동 1 | `data/rules/conditions.json:5283` |
| 치유의 향 (`incense_aura`) | combat | 2칸 안에서 턴을 시작하는 아군이 1d4 회복. | 무기 행동 1 | `data/rules/conditions.json:5324` |
| 비전 축전지 (`arcane_battery`) | combat | 다음에 쓰는 주문 하나는 슬롯을 쓰지 않는다(BG3). | 무기 행동 1 | `data/rules/conditions.json:5336` |
| 생명 정수 (`life_essence`) | combat | 다음에 쓰는 사령술 주문 하나는 슬롯을 쓰지 않는다(BG3). | 아이템 1 | `data/rules/conditions.json:5349` |
| 원소의 은총: 불꽃 (`favour_fire`) | combat | 그 원소에 저항하고, 내가 주는 그 원소 피해가 숙련 보너스만큼 는다. | 무기 행동 1 | `data/rules/conditions.json:5364` |
| 원소의 은총: 서리 (`favour_cold`) | combat | 그 원소에 저항하고, 내가 주는 그 원소 피해가 숙련 보너스만큼 는다. | 무기 행동 1 | `data/rules/conditions.json:5385` |
| 원소의 은총: 번개 (`favour_lightning`) | combat | 그 원소에 저항하고, 내가 주는 그 원소 피해가 숙련 보너스만큼 는다. | 무기 행동 1 | `data/rules/conditions.json:5406` |
| 비전 탄환 (`force_rounds`) | combat | 이번 턴 이 쇠뇌의 명중마다 역장 1d4. | 무기 행동 1 | `data/rules/conditions.json:5427` |
| 천상의 빛 화살 (`celestial_shot`) | combat | 이 활의 명중마다 광휘 1d4. | 무기 행동 1 | `data/rules/conditions.json:5439` |
| 천상의 가속 (`celestial_haste`) | combat | 이동 +6칸, AC +2, 민첩 내성 유리, 턴마다 행동 하나 더. 끝나도 무기력해지지 않는다. | 무기 행동 1 | `data/rules/conditions.json:5451` |
| 드러난 무기 (`weapon_revealed`) | combat | 보이지 않는 무기의 궤적이 드러났다: 유리를 잃는다. | 아이템 1 | `data/rules/conditions.json:5484` |
| 진홍의 보답 1 (`scarlet_1`) | combat | 적을 죽일 때마다: 명중·주문 DC·이 무기 피해 +1(BG3 — 최대 3, 긴 휴식까지). | 아이템 1, 상태 2 | `data/rules/conditions.json:5496` |
| 진홍의 보답 2 (`scarlet_2`) | combat | 적을 죽일 때마다: 명중·주문 DC·이 무기 피해 +2(BG3 — 최대 3, 긴 휴식까지). | 아이템 1, 상태 2 | `data/rules/conditions.json:5524` |
| 진홍의 보답 3 (`scarlet_3`) | combat | 적을 죽일 때마다: 명중·주문 DC·이 무기 피해 +3(BG3 — 최대 3, 긴 휴식까지). | 아이템 1, 무기 행동 1, 상태 2 | `data/rules/conditions.json:5552` |
| 이름을 빼앗김 (`name_taken`) | combat | 이름을 빼앗겼다(name_theft.gd). 행동할 수 없다. 아군이 보너스 행동 「이름 불러 주기」로 맞는 이야기를 부르면 바로 돌아온다. 아무도 부르지 못해도 3턴이면 풀린다. | 코드 | `data/rules/conditions.json:5580` |
| 되찾은 이름 (`name_held`) | combat | 이 싸움에서는 이름을 다시 빼앗기지 않는다(name_theft.gd). | 코드 | `data/rules/conditions.json:5595` |
| 수호막 (`boss_ward`) | combat | 우두머리 단계(boss.gd): 불러낸 부하가 살아 있는 동안 모든 피해에 저항. 부하를 다 쓰러뜨리면 풀린다. | 코드 | `data/rules/conditions.json:5607` |
| 물러설 곳 없음 (`oathless`) | combat | 우두머리 단계(boss.gd): 이동 +2칸·명중 +1, 대신 AC −1. | 몬스터 3 | `data/rules/conditions.json:5640` |
| 어둠에 익은 눈 (`lamp_oiled`) | combat | 우두머리 단계(boss.gd): 이동 +2칸. | 몬스터 1 | `data/rules/conditions.json:5669` |
| 함께 치기 (`vow_strike`) | combat | 마지막 밤의 약속: 두 사람의 공격 굴림 +1d4, 3턴. | 코드 | `data/rules/conditions.json:5688` |
| 대신 맞기 (`vow_shield`) | combat | 마지막 밤의 약속: 동료가 앞을 막아 준다. AC +2, 내성 +1d4, 3턴. | 코드 | `data/rules/conditions.json:5689` |
| 한 번 더 일어서기 (`vow_rise`) | combat | 마지막 밤의 약속: 처음 0 HP가 될 때 1 HP로 남고 끝난다. 그 싸움 동안. | 코드 | `data/rules/conditions.json:5690` |
| 곰팡이 물림 (`crawling_gnaw`) | combat | 이 상태로 죽으면 곰팡이 좀비를 부른 이의 새끼 좀비로 일어난다(summon_life.gd). | 몬스터 1 | `data/rules/conditions.json:5691` |
| 삼켜짐 (`swallowed`) | combat | 큰 괴물의 뱃속: 묶이고 눈이 먼 채 턴 시작마다 산 피해. 빠져나오거나 괴물이 한 번에 크게 다치거나 죽으면 풀린다. | 몬스터 2 | `data/rules/conditions.json:5703` |
| 물에 갇힘 (`whelmed`) | combat | 물의 정령 휘감기: 묶이고 턴 시작마다 2d8. 행동으로 빠져나온다. | 몬스터 1 | `data/rules/conditions.json:5704` |
| 얼어 굳음 (`frost_stiff`) | combat | 다음 턴 끝까지 이동 −4칸. | 몬스터 2 | `data/rules/conditions.json:5705` |
| 발이 무거움 (`heavy_step`) | combat | 다음 턴 끝까지 이동 −2칸. | 몬스터 1 | `data/rules/conditions.json:5706` |
| 독한 안개 (`miasma`) | combat | 다음 턴 끝까지 AC −2. | 몬스터 1 | `data/rules/conditions.json:5707` |
| 함성 (`war_cry`) | combat | 다음 턴 끝까지 공격 굴림이 유리. | 몬스터 2 | `data/rules/conditions.json:5708` |
| 느려짐 (`time_drag`) | combat | 이동 −3칸, AC −2, 반응 없음(느리게 주문과 같은 수치 — 주문이 아닌 감속). | 몬스터 6, 상태 1, 아이템 2 | `data/rules/conditions.json:5709` |
| 굳어 감 (`stiffening`) | combat | 살갗이 돌로 굳기 시작한다. 턴 끝 건강 내성에 성공하면 풀리고, 실패하면 석화된다. | 몬스터 3 | `data/rules/conditions.json:5710` |
| 피를 빨림 (`bled_dry`) | combat | 몸에 들러붙어 피를 빤다. 행동으로 떼어 내거나 곁에서 떼어 주거나 그것을 죽이면 풀린다. | 몬스터 1 | `data/rules/conditions.json:5711` |
| 노래에 홀림 (`lured`) | combat | 노래에 이끌려 아무것도 하지 못한다. 다치면 깨고, 턴 끝마다 지혜 내성을 다시 한다. | 몬스터 1 | `data/rules/conditions.json:5712` |
| 몸속에 갇힘 (`engulfed`) | combat | 무른 몸속에 갇혀 턴 시작마다 산 피해. 행동으로 빠져나온다. | 몬스터 2 | `data/rules/conditions.json:5713` |
| 녹슮 (`rusted`) | combat | 갑옷과 무기가 삭았다. AC −1, 무기 명중 −1. | 몬스터 1 | `data/rules/conditions.json:5714` |
| 독기에 뒤틀림 (`wracked`) | combat | 중독되고 턴 시작마다 독 피해. 턴 끝 건강 내성에 성공하면 풀린다. | 몬스터 1 | `data/rules/conditions.json:5715` |
| 힘이 빠져나감 (`sapped_strength`) | combat | 그림자가 힘을 훔쳐 갔다. 공격 굴림과 근력 내성이 불리. | 몬스터 1 | `data/rules/conditions.json:5716` |
| 썩는 저주 (`rotting_curse`) | combat | HP를 회복하지 못한다. | 몬스터 1 | `data/rules/conditions.json:5717` |
| 지배됨 (`dominated`) | spell | 지배한 자의 편으로 싸운다. 피해를 받을 때마다 다시 지혜 내성, 성공하면 풀린다. | 코드 | `data/rules/conditions.json:5718` |
| 혼란 (`confused`) | spell | 턴마다 멍하니 서 있거나 가까운 아무나 공격한다. 턴 끝 지혜 내성. | 주문 1 | `data/rules/conditions.json:5730` |
| 변신당함 (`polymorphed`) | spell | 작은 짐승이 되어 아무것도 하지 못한다. 짐승 HP가 0이 되면 원래 모습으로 돌아온다. | 코드 | `data/rules/conditions.json:5742` |
| 무적의 구체 (`globe_warded`) | spell | 구체 안에 있는 동안 어떤 피해도 받지 않는다. | 코드 | `data/rules/conditions.json:5758` |
| 탄력 구체 (`force_sphere`) | spell | 구체에 갇혀 서로 해칠 수 없다. | 주문 1 | `data/rules/conditions.json:5791` |
