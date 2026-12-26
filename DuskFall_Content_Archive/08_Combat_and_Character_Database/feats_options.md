# 재주와 선택지

## 재주

| 재주 | 갈래 | 설명 | 조건 | 장치 | 원본 |
|---|---|---|---|---|---|
| 능력 향상 (`ability_score_improvement`) | general | 능력치 하나 +2 또는 둘 +1(최대 20). | — | 능력치 증가 | `data/content/feats.json:5` |
| 배우 (`actor`) | general | 매력 +1(최대 20). 기만·공연 숙련과 전문화. | — | 부여 | `data/content/feats.json:22` |
| 경계 (`alert`) | general | 이니셔티브 +5, 기습당하지 않는다. | — | 부여 | `data/content/feats.json:49` |
| 운동선수 (`athlete`) | general | 근력 또는 민첩 +1(최대 20). 넘어졌을 때 일어서는 데 이동력 1칸만, 도약 거리 +50%. | — | 부여 | `data/content/feats.json:68` |
| 쇠뇌 전문가 (`crossbow_expert`) | general | 근접한 적이 있어도 석궁 공격이 불리하지 않다. 무기 액션 '관통 사격'의 벌어진 상처가 두 배로 오래 간다. | — | 부여 | `data/content/feats.json:95` |
| 쌍수 전문가 (`dual_wielder`) | general | 가볍지 않은 한 손 무기로도 보조 무기 공격을 한다(양손 무기 제외). 양손에 근접 무기를 쥐면 AC +1. | — | 부여 | `data/content/feats.json:114` |
| 던전 탐구자 (`dungeon_delver`) | general | 숨은 함정·물건을 찾는 지각 판정 유리, 함정을 피하는 내성 유리, 함정 피해 저항. | — | 부여 | `data/content/feats.json:133` |
| 불굴 (`durable`) | general | 건강 +1(최대 20). 짧은 휴식을 하면 HP를 전부 회복한다. | — | 부여 | `data/content/feats.json:151` |
| 원소 숙련: 산 (`elemental_adept_acid`) | general | 내 주문과 공격은 산 저항을 무시한다. 주문으로 산 피해를 줄 때 주사위 1은 2로 친다. | — | 부여 | `data/content/feats.json:173` |
| 원소 숙련: 냉기 (`elemental_adept_cold`) | general | 내 주문과 공격은 냉기 저항을 무시한다. 주문으로 냉기 피해를 줄 때 주사위 1은 2로 친다. | — | 부여 | `data/content/feats.json:189` |
| 원소 숙련: 화염 (`elemental_adept_fire`) | general | 내 주문과 공격은 화염 저항을 무시한다. 주문으로 화염 피해를 줄 때 주사위 1은 2로 친다. | — | 부여 | `data/content/feats.json:205` |
| 원소 숙련: 번개 (`elemental_adept_lightning`) | general | 내 주문과 공격은 번개 저항을 무시한다. 주문으로 번개 피해를 줄 때 주사위 1은 2로 친다. | — | 부여 | `data/content/feats.json:221` |
| 원소 숙련: 천둥 (`elemental_adept_thunder`) | general | 내 주문과 공격은 천둥 저항을 무시한다. 주문으로 천둥 피해를 줄 때 주사위 1은 2로 친다. | — | 부여 | `data/content/feats.json:237` |
| 중갑 무장 (`heavily_armoured`) | general | 근력 +1(최대 20). 중갑 숙련. 조건: 중형 갑옷 숙련. | {"armor_training": "medium"} | 부여 | `data/content/feats.json:253` |
| 중갑의 달인 (`heavy_armour_master`) | general | 근력 +1(최대 20). 중갑을 입으면 마법이 아닌 공격의 타격·관통·참격 피해 −3. 조건: 중갑 숙련. | {"armor_training": "heavy"} | 부여 | `data/content/feats.json:278` |
| 경갑 무장 (`lightly_armoured`) | general | 근력 또는 민첩 +1(최대 20). 경갑 숙련. | — | 부여 | `data/content/feats.json:303` |
| 평갑 무장 (`moderately_armoured`) | general | 근력 또는 민첩 +1(최대 20). 중형 갑옷·방패 숙련. 조건: 경갑 숙련. | {"armor_training": "light"} | 부여 | `data/content/feats.json:329` |
| 평갑의 달인 (`medium_armour_master`) | general | 중형 갑옷을 입어도 은신이 불리하지 않고, AC에 민첩 보너스를 +3까지 더한다. 조건: 중형 갑옷 숙련. | {"armor_training": "medium"} | 부여 | `data/content/feats.json:359` |
| 마법 입문: 바드 (`magic_initiate_bard`) | general | 바드 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 매력. | — | — | `data/content/feats.json:380` |
| 마법 입문: 클레릭 (`magic_initiate_cleric`) | general | 클레릭 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 지혜. | — | — | `data/content/feats.json:397` |
| 마법 입문: 드루이드 (`magic_initiate_druid`) | general | 드루이드 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 지혜. | — | — | `data/content/feats.json:414` |
| 마법 입문: 소서러 (`magic_initiate_sorcerer`) | general | 소서러 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 매력. | — | — | `data/content/feats.json:431` |
| 마법 입문: 워락 (`magic_initiate_warlock`) | general | 워락 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 매력. | — | — | `data/content/feats.json:448` |
| 마법 입문: 위저드 (`magic_initiate_wizard`) | general | 위저드 주문 목록에서 소마법 2개와 1레벨 주문 1개를 배운다. 1레벨 주문은 긴 휴식마다 1회. 시전 능력은 지능. | — | — | `data/content/feats.json:465` |
| 기동력 (`mobile`) | general | 속도 +2칸(3m). 질주하면 험지가 느리게 하지 않는다. 근접 공격한 대상은 이번 턴에 나에게 기회 공격을 하지 못한다. | — | 부여 | `data/content/feats.json:482` |
| 공연가 (`performer`) | general | 매력 +1(최대 20). (악기 숙련은 도구 숙련이 없어 뺐다.) | — | 부여 | `data/content/feats.json:502` |
| 저항력: 근력 (`resilient_str`) | general | 근력 +1(최대 20), 근력 내성 숙련. | — | 부여 | `data/content/feats.json:521` |
| 저항력: 민첩 (`resilient_dex`) | general | 민첩 +1(최대 20), 민첩 내성 숙련. | — | 부여 | `data/content/feats.json:543` |
| 저항력: 건강 (`resilient_con`) | general | 건강 +1(최대 20), 건강 내성 숙련. | — | 부여 | `data/content/feats.json:565` |
| 저항력: 지능 (`resilient_int`) | general | 지능 +1(최대 20), 지능 내성 숙련. | — | 부여 | `data/content/feats.json:587` |
| 저항력: 지혜 (`resilient_wis`) | general | 지혜 +1(최대 20), 지혜 내성 숙련. | — | 부여 | `data/content/feats.json:609` |
| 저항력: 매력 (`resilient_cha`) | general | 매력 +1(최대 20), 매력 내성 숙련. | — | 부여 | `data/content/feats.json:631` |
| 의식 시전자 (`ritual_caster`) | general | 망자와 대화·소환수 찾기·활보·도약·변장·동물과 대화 중 2개를 배워 슬롯 없이 쓴다. 시전 능력은 지능·지혜·매력 중 가장 높은 것(시전자면 그 능력). | — | — | `data/content/feats.json:653` |
| 맹렬한 공격자 (`savage_attacker`) | general | 근접 무기 공격의 피해 주사위를 매번 두 번 굴려 큰 쪽을 쓴다. | — | 부여 | `data/content/feats.json:678` |
| 숙련가 (`skilled`) | general | 기능 3개에 숙련. | — | — | `data/content/feats.json:696` |
| 주문 저격수 (`spell_sniper`) | general | 공격 소마법 하나를 배운다(냉기 손길·섬뜩한 파동·화염탄·서리 광선·전격 손길·별빛 탄). 주문 공격 치명타가 1 낮은 눈에서 난다(겹친다). | — | 부여 | `data/content/feats.json:713` |
| 술집 싸움꾼 (`tavern_brawler`) | general | 근력 또는 건강 +1(최대 20). 맨손 공격·던지기(물건·투척 무기)에 근력 수정치를 명중과 피해에 한 번 더 더한다. | — | 부여 | `data/content/feats.json:742` |
| 강골 (`tough`) | general | 최대 HP +2 × 레벨. | — | 부여 | `data/content/feats.json:768` |
| 무기의 달인 (`weapon_master`) | general | 근력 또는 민첩 +1(최대 20). 무기 4종에 숙련. | — | 능력치 증가 | `data/content/feats.json:784` |
| 궁술 (`archery`) | fighting_style | 원거리 무기 명중 +2. | — | — | `data/content/feats.json:809` |
| 방어술 (`defense`) | fighting_style | 갑옷을 입으면 AC +1. | — | — | `data/content/feats.json:825` |
| 결투술 (`dueling`) | fighting_style | 한 손에 두 손 무기가 아닌 근접 무기만 쥐고 다른 손이 비면 그 무기 피해 +2. | — | — | `data/content/feats.json:841` |
| 대형 무기 전투 (`great_weapon_fighting`) | fighting_style | 두 손 근접 무기(양용 무기를 두 손으로 포함) 피해 주사위가 1·2면 한 번 다시 굴린다. | — | — | `data/content/feats.json:857` |
| 쌍수 무기 전투술 (`two_weapon_fighting`) | fighting_style | 보조 무기 공격 피해에 능력 수정치를 더한다. | — | — | `data/content/feats.json:873` |
| 대형 무기의 달인 (`great_weapon_master`) | general | 강타(켜고 끔): 숙련한 무거운 근접 무기로 공격하면(BG3) 명중 −5, 피해 +10. 근접 무기로 치명타를 내거나 적을 쓰러뜨리면 이번 턴 보너스 행동으로 근접 무기 공격 1회. | — | 부여, 켜고 끄기 | `data/content/feats.json:889` |
| 명사수 (`sharpshooter`) | general | 조준(켜고 끔): 숙련한 원거리 무기 공격이 명중 −5, 피해 +10. 원거리 무기 공격은 낮은 곳에서 쏴도 불리하지 않다(높이 −2 없음). | — | 부여, 켜고 끄기 | `data/content/feats.json:933` |
| 장병기의 달인 (`polearm_master`) | general | 글레이브·핼버드·파이크·쿼터스태프·창으로 공격한 턴에 보너스 행동으로 자루 공격(1d4 타격 + 근력·민첩, 턴당 1회). 이 무기를 쥐면 적이 내 도달 안으로 들어올 때 반응으로 기회 공격. | — | 부여, 행동 | `data/content/feats.json:977` |
| 파수꾼 (`sentinel`) | general | 곁(도달 안)의 적이 다른 아군을 공격하면 반응으로 그 적에게 무기 공격(그 아군이 파수가 없을 때). 기회 공격이 유리하고, 기회 공격이 맞으면 대상은 이번 턴 더 움직이지 못한다. | — | 부여, 행동 | `data/content/feats.json:998` |
| 전쟁 시전자 (`war_caster`) | general | 집중 유지 내성 유리. 기회 공격 대신 반응으로 전격 손길을 쓸 수 있다(켜고 끔, 내 시전 능력). | — | 부여, 켜고 끄기 | `data/content/feats.json:1018` |
| 마법사 슬레이어 (`mage_slayer`) | general | 곁(1칸)에서 주문을 시전한 생물의 그 주문 내성에 유리, 반응으로 그 시전자에게 무기 공격. 내가 맞힌 적은 그 피해의 집중 유지 내성이 불리. | — | 부여, 행동 | `data/content/feats.json:1059` |
| 방어적인 결투가 (`defensive_duellist`) | general | 숙련한 교묘 무기를 주 무기로 쥐고 근접 공격에 맞으면, 반응으로 그 공격에 대해 AC + 숙련 보너스(빗나가게 할 수 있을 때만). | — | 행동 | `data/content/feats.json:1079` |
| 방패의 달인 (`shield_master`) | general | 방패를 들면 민첩 내성 +2. 민첩 내성을 요구하는 주문에 반응으로 몸을 가려 실패하면 피해 절반, 성공하면 피해 없음. | — | 부여, 행동 | `data/content/feats.json:1095` |
| 행운 (`lucky`) | general | 행운 점수 3(긴 휴식). 켜 두면 실패한 내 공격 굴림·능력 판정·내성을 다시 굴려 좋은 쪽을 쓰고(유리), 적의 공격이 나를 맞히면 다시 굴리게 한다. 한 번에 점수 1. | — | 부여, 켜고 끄기 | `data/content/feats.json:1115` |
| 돌격자 (`charger`) | general | 행동 + 보너스 행동: 곧게 6칸까지 기회 공격 없이 돌진해 처음 만나는 적에게 무기 공격(피해 +5, 추가 공격과 이어짐) 또는 밀치기. | — | 부여 | `data/content/feats.json:1166` |
| 엄호술 (`protection`) | fighting_style | 방패를 들고 있을 때, 내 곁(1칸)의 아군을 노린 보이는 적의 공격에 반응으로 불리를 준다. | — | 행동 | `data/content/feats.json:1184` |
| 무예 숙련 (`martial_adept`) | general | 기법 2개를 배우고 우월 주사위 1개(d6, 이미 있으면 그 크기)를 더 얻는다. 짧은 휴식에 회복. | — | 행동 | `data/content/feats.json:1200` |

## 클래스 선택지

| 묶음 | 선택지 | 설명 |
|---|---|---|
| bestial_heart | 곰의 심장 (`bear`) | 분노 중 정신 피해를 뺀 모든 피해에 저항. 굽히지 않는 흉포함: 분노마다 한 번 행동으로 1d8 + 건강 수정치만큼 회복. |
| bestial_heart | 독수리의 심장 (`eagle`) | 분노 중 나를 노리는 기회 공격이 불리, 질주를 보너스 행동으로. 급강하 일격: 낮은 곳의 적에게 뛰어내려 무기 공격 + 넘어짐. |
| bestial_heart | 엘크의 심장 (`elk`) | 분노 중 이동 +3칸. 원초의 쇄도: 6칸 돌진, 지나는 적마다 1d4 + 근력 피해, 근력 내성 실패 시 넘어짐. |
| bestial_heart | 호랑이의 심장 (`tiger`) | 분노 중 도약 거리 +3칸. 피의 갈망: 옆 적 3명까지 무기 피해 절반 + 출혈. |
| bestial_heart | 늑대의 심장 (`wolf`) | 분노 중 내 1칸 안의 적을 아군이 근접 공격하면 유리. 선동의 울부짖음: 6칸 안 아군의 다음 턴 이동 +2칸. |
| animal_aspect | 곰의 면모 (`bear`) | 근력 판정이 유리하다. |
| animal_aspect | 침팬지의 면모 (`chimpanzee`) | 낙하 피해에 저항. |
| animal_aspect | 악어의 면모 (`crocodile`) | 물·진흙 표면에서 턴을 시작하면 이동 +2칸. |
| animal_aspect | 독수리의 면모 (`eagle`) | 암시야 8칸(12m), 지각 판정 유리. |
| animal_aspect | 엘크의 면모 (`elk`) | 나와 12칸 안의 아군 이동 +1칸. |
| animal_aspect | 벌꿀오소리의 면모 (`honey_badger`) | 턴 시작에 중독·공포·매혹 상태면 50% 확률로 횟수를 쓰지 않고 분노. |
| animal_aspect | 종마의 면모 (`stallion`) | 질주하면 임시 HP = 바바리안 레벨 × 2. |
| animal_aspect | 호랑이의 면모 (`tiger`) | 출혈·중독 대상에게 명중하면 피해 + 근력 수정치. 생존 숙련. |
| animal_aspect | 늑대의 면모 (`wolf`) | 나와 12칸 안 아군의 은신 판정 + 내 민첩 수정치. |
| animal_aspect | 울버린의 면모 (`wolverine`) | 출혈·중독 대상을 공격하면 2턴 동안 불구. |
| circle_land_spells | 극지의 땅 (`arctic`) | 극지의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 해안의 땅 (`coast`) | 해안의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 사막의 땅 (`desert`) | 사막의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 숲의 땅 (`forest`) | 숲의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 초원의 땅 (`grassland`) | 초원의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 산의 땅 (`mountain`) | 산의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 늪의 땅 (`swamp`) | 늪의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| circle_land_spells | 지하의 땅 (`underdark`) | 지하의 땅에 맞는 주문을 3·5·7·9레벨에 항상 준비한다(준비 수에 들지 않음). |
| favoured_enemy | 현상금 사냥꾼 (`bounty_hunter`) | 조사 숙련. 내 옭아매는 일격의 내성 굴림이 불리. |
| favoured_enemy | 장막의 수호자 (`keeper_of_the_veil`) | 비전 숙련. 악과 선으로부터 보호를 항상 준비. |
| favoured_enemy | 마법 파괴자 (`mage_breaker`) | 비전 숙련. 진실의 일격을 자유롭게 시전. |
| favoured_enemy | 레인저 기사 (`ranger_knight`) | 역사 숙련. 중갑 숙련. |
| favoured_enemy | 성별된 추적자 (`sanctified_stalker`) | 종교 숙련. 신성한 불길을 자유롭게 시전. |
| natural_explorer | 짐승 조련사 (`beast_tamer`) | 소환수 찾기를 자유롭게 시전. |
| natural_explorer | 도시 추적자 (`urban_tracker`) | 손재주 숙련. |
| natural_explorer | 황무지 방랑자: 냉기 (`wasteland_cold`) | 냉기 피해 저항. |
| natural_explorer | 황무지 방랑자: 화염 (`wasteland_fire`) | 화염 피해 저항. |
| natural_explorer | 황무지 방랑자: 독 (`wasteland_poison`) | 독 피해 저항. |
| hunters_prey | 거상 학살자 (`colossus_slayer`) | 턴당 한 번, HP가 줄어든 대상에게 무기로 명중하면 피해 +1d8. |
| hunters_prey | 거인 사냥꾼 (`giant_killer`) | 큰 크기 이상의 생물이 1칸 안에서 나를 공격하면 반응으로 근접 공격. |
| hunters_prey | 무리 파괴자 (`horde_breaker`) | 턴당 한 번, 무기 공격 뒤 1칸 안의 다른 적에게 한 번 더 공격(자동). |
| defensive_tactics | 무리 탈출 (`escape_the_horde`) | 나를 노리는 기회 공격이 불리. |
| defensive_tactics | 강철 의지 (`steel_will`) | 공포 상태에 대한 내성 굴림이 유리. |
| defensive_tactics | 다중 공격 방어 (`multiattack_defense`) | 나를 공격한 적은 다음 턴 시작까지 나에게 하는 이후 공격이 −4. |
| gathered_swarm | 해파리 구름 (`jellyfish`) | 턴당 한 번 무기 명중 뒤 반응으로 1d6 번개 피해(사냥꾼의 표식 대상 +1d6). 건강 내성 실패 시 대상은 반응을 쓸 수 없다. |
| gathered_swarm | 나방 떼 (`moths`) | 턴당 한 번 무기 명중 뒤 반응으로 1d6 정신 피해(사냥꾼의 표식 대상 +1d6). 건강 내성 실패 시 1턴 실명. |
| gathered_swarm | 벌 군단 (`bees`) | 턴당 한 번 무기 명중 뒤 반응으로 1d6 관통 피해(사냥꾼의 표식 대상 +1d6). 근력 내성 실패 시 3칸 밀려난다. |
| metamagic | 이중 주문 (`twinned`) | 한 생물만 노리는 주문이 한 생물을 더 노린다. 마법 점수 = 슬롯 레벨(소마법 1). |
| metamagic | 신속 주문 (`quickened`) | 행동 주문을 보너스 행동으로 시전. 마법 점수 3. 3레벨부터. |
| metamagic | 원격 주문 (`distant`) | 주문 사거리 +50%, 접촉 주문은 6칸(9m). 마법 점수 1. |
| metamagic | 고양된 주문 (`heightened`) | 대상이 주문의 내성 굴림에 불리. 마법 점수 3. 3레벨부터. |
| metamagic | 연장 주문 (`extended`) | 지속 시간 2배(1분 이상인 주문). 마법 점수 1. |
| metamagic | 신중한 주문 (`careful`) | 범위 내성 주문에서 범위 안 아군 모두 내성에 자동 성공하고 피해를 받지 않는다. 마법 점수 1. |
| metamagic | 은밀 주문 (`subtle`) | 침묵 속에서도 시전한다(주문 방해는 받는다). 마법 점수 1. 3레벨부터. |
| draconic_ancestry | 검은 용(산) (`black`) | 검은 용의 피 — 용 혈통 기능의 피해 종류는 산. 기름칠을(를) 항상 준비한다. |
| draconic_ancestry | 푸른 용(번개) (`blue`) | 푸른 용의 피 — 용 혈통 기능의 피해 종류는 번개. 전격 손길을(를) 항상 준비한다. |
| draconic_ancestry | 놋쇠 용(화염) (`brass`) | 놋쇠 용의 피 — 용 혈통 기능의 피해 종류는 화염. 수면을(를) 항상 준비한다. |
| draconic_ancestry | 청동 용(번개) (`bronze`) | 청동 용의 피 — 용 혈통 기능의 피해 종류는 번개. 안개 구름을(를) 항상 준비한다. |
| draconic_ancestry | 구리 용(산) (`copper`) | 구리 용의 피 — 용 혈통 기능의 피해 종류는 산. 끔찍한 웃음을(를) 항상 준비한다. |
| draconic_ancestry | 황금 용(화염) (`gold`) | 황금 용의 피 — 용 혈통 기능의 피해 종류는 화염. 변장을(를) 항상 준비한다. |
| draconic_ancestry | 초록 용(독) (`green`) | 초록 용의 피 — 용 혈통 기능의 피해 종류는 독. 병약 광선을(를) 항상 준비한다. |
| draconic_ancestry | 붉은 용(화염) (`red`) | 붉은 용의 피 — 용 혈통 기능의 피해 종류는 화염. 불타는 손길을(를) 항상 준비한다. |
| draconic_ancestry | 은빛 용(냉기) (`silver`) | 은빛 용의 피 — 용 혈통 기능의 피해 종류는 냉기. 깃털 낙하을(를) 항상 준비한다. |
| draconic_ancestry | 하얀 용(냉기) (`white`) | 하얀 용의 피 — 용 혈통 기능의 피해 종류는 냉기. 서리 광선을(를) 항상 준비한다. |
| eldritch_invocations | 고통의 화살 (`agonizing_blast`) | 섬뜩한 파동 피해에 매력 수정치를 더한다. |
| eldritch_invocations | 밀어내는 화살 (`repelling_blast`) | 섬뜩한 파동이 명중하면 대상을 2칸 밀어낸다. |
| eldritch_invocations | 그림자 갑옷 (`armor_of_shadows`) | 마법 갑옷을 슬롯 없이 자유롭게 시전. |
| eldritch_invocations | 악마의 시야 (`devils_sight`) | 암시야 16칸(24m), 마법 어둠 속도 볼 수 있다. |
| eldritch_invocations | 악마의 활력 (`fiendish_vigor`) | 거짓 목숨을 슬롯 없이 자유롭게 시전. |
| eldritch_invocations | 이계의 도약 (`otherworldly_leap`) | 도약 강화를 슬롯 없이 자유롭게 시전. 9레벨부터. |
| eldritch_invocations | 천의 얼굴 (`mask_of_many_faces`) | 변장을 슬롯 없이 자유롭게 시전. |
| eldritch_invocations | 동물과 대화 (`beast_speech`) | 동물과 대화를 슬롯 없이 자유롭게 시전. |
| eldritch_invocations | 현혹하는 영향력 (`beguiling_influence`) | 기만·설득 숙련. |
| eldritch_invocations | 그림자 동행 (`one_with_shadows`) | 어둡거나 가려진 곳에서 행동으로 투명해진다(움직이거나 행동하면 풀림). |
| eldritch_invocations | 다섯 운명의 도둑 (`thief_of_five_fates`) | 약화를 긴 휴식마다 한 번 워락 슬롯으로 시전. |
| eldritch_invocations | 불길한 징조 (`sign_of_ill_omen`) | 저주 내리기를 긴 휴식마다 한 번 워락 슬롯으로 시전. 5레벨부터. |
| eldritch_invocations | 마음의 수렁 (`mire_the_mind`) | 둔화를 긴 휴식마다 한 번 워락 슬롯으로 시전. 5레벨부터. |
| eldritch_invocations | 고대 비밀의 책 (`book_of_ancient_secrets`) | 주문서의 의식 주문을 준비하지 않아도 탐험 중 의식으로 시전. 책의 계약 필요, 7레벨부터. |
| eldritch_invocations | 무덤의 속삭임 (`whispers_of_the_grave`) | 망자와 대화를 슬롯 없이 자유롭게 시전. 9레벨부터. |
| eldritch_invocations | 생명을 마시는 자 (`lifedrinker`) | 계약 무기로 명중하면 매력 수정치만큼 사령 피해를 더한다. 칼날의 계약 필요, 12레벨부터. |
| pact_boon | 칼날의 계약 (`blade`) | 계약 무기: 근접 무기 공격에 매력 수정치를 쓰고, 군용 무기 숙련을 얻는다. |
| pact_boon | 사슬의 계약 (`chain`) | 소환수 찾기를 슬롯 없이 시전한다. |
| pact_boon | 책의 계약 (`tome`) | 그림자 책: 인도·악의적 조롱·불꽃 생성 소마법을 얻는다. |
| deepened_pact | 깊어진 계약: 칼날 (`blade`) | 추가 공격 — 공격 행동 한 번에 두 번 공격한다. |
| deepened_pact | 깊어진 계약: 사슬 (`chain`) | 사역마가 더 강해진다(표시만 — 사역마 추가 공격은 아직). |
| deepened_pact | 깊어진 계약: 책 (`tome`) | 시체 되살리기·가속·번개 줄기를 긴 휴식마다 한 번씩 시전. |
